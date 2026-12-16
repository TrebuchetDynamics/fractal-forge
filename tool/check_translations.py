#!/usr/bin/env python3
"""Check ARB sources before Flutter can silently substitute template messages."""

import json
from pathlib import Path
import re
import sys


def unique(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f'{key}: duplicate key')
        result[key] = value
    return result


def signature(text):
    """Read Flutter's simple arguments and balanced plural/select branches."""
    if not isinstance(text, str) or not text.strip():
        raise ValueError('empty or non-string message')
    arguments = {}
    isolates = 0
    pos = 0
    while pos < len(text):
        if text[pos] == '}':
            raise ValueError('unexpected }')
        # Each recursive call checks one real ICU branch. An isolate must
        # not be closed by a different plural/select case or paragraph.
        char = text[pos]
        if '\u202a' <= char <= '\u202e':
            raise ValueError('use bidi isolates instead of embeddings or overrides')
        if '\u2066' <= char <= '\u2068':
            isolates += 1
        elif char == '\u2069':
            isolates -= 1
        if isolates < 0 or (isolates and char in '\n\r'):
            raise ValueError('unbalanced bidi isolate')
        if char != '{':
            pos += 1
            continue
        match = re.match(r'\{\s*(\w+)\s*(?:\}|,\s*(select|plural)\s*,\s*)', text[pos:])
        if not match:
            raise ValueError('invalid placeholder')
        name, kind = match.groups()
        pos += match.end()
        branches = {}
        if kind:
            while pos < len(text) and text[pos] != '}':
                label = re.match(r'(=\d+|\w+)\s*\{', text[pos:])
                if not label or label[1] in branches:
                    raise ValueError(f'invalid or duplicate {kind} label')
                start = pos = pos + label.end()
                depth = 1
                while pos < len(text) and depth:
                    depth += (text[pos] == '{') - (text[pos] == '}')
                    pos += 1
                branches[label[1]] = signature(text[start:pos - 1])
                while pos < len(text) and text[pos].isspace():
                    pos += 1
            if pos == len(text) or 'other' not in branches:
                raise ValueError(f'unclosed {kind} or missing other')
            pos += 1
            if kind == 'plural':
                for category in branches:
                    if not re.fullmatch(r'zero|one|two|few|many|other|=[012]', category):
                        raise ValueError(f'invalid plural category {category}')
                # gen-l10n maps each pair to the same Intl.pluralLogic
                # argument, dropping the first case with only a warning.
                for number, word in enumerate(('zero', 'one', 'two')):
                    if f'={number}' in branches and word in branches:
                        raise ValueError(f'duplicate plural cases ={number} and {word}')
        if kind and (name, kind) in arguments:
            raise ValueError(f'duplicate {kind} for {name}')
        arguments[name, kind] = branches
    if isolates:
        raise ValueError('unbalanced bidi isolate')
    return arguments


def compare(source, target, language):
    if source.keys() != target.keys():
        raise ValueError(f'placeholder mismatch: expected {list(source)}, got {list(target)}')
    for arg, expected in source.items():
        actual = target[arg]
        if arg[1] == 'select' and expected.keys() != actual.keys():
            raise ValueError(f'select labels differ: {expected.keys() ^ actual.keys()}')
        if arg[1] == 'plural':
            # Among the approved picker languages these have only 'other'
            # in the pinned intl cardinal rules. Don't require English 'one'
            # there, or let its deletion pass for e.g. German.
            other_only = language in ('id', 'ja', 'ko', 'th', 'vi', 'zh')
            if 'one' in expected and '=1' in actual:
                actual = actual.copy()
                actual['one'] = actual.pop('=1')
            for label in expected.keys() - actual.keys():
                if (label.startswith('=') or language in ('en', 'es')
                        or (label == 'one' and not other_only)):
                    raise ValueError(f'missing plural {label}')
        for label, branch in actual.items():
            if label in expected:
                # Some languages use 'one' for 21 too. Allow the count in
                # place of the template's literal 1, but not a renamed variable.
                if (arg[1] == 'plural' and not expected[label]
                        and branch == {(arg[0], None): {}}):
                    continue
                compare(expected[label], branch, language)
            else:
                # Additional categories must retain the other branch's
                # variables. A fixed quantity can express the count in words.
                required = expected['other'].copy()
                if label in ('zero', 'one', 'two', '=0', '=1', '=2'):
                    required.pop((arg[0], None), None)
                    branch = branch.copy()
                    branch.pop((arg[0], None), None)
                compare(required, branch, language)


def read(path):
    tag = path.stem[4:]
    try:
        source = path.read_text(encoding='utf-8')
        if re.search(r'[\u202a-\u202e\u2066-\u2069]', source):
            raise ValueError('write bidi controls as Unicode escapes in ARB')
        data = json.loads(source, object_pairs_hook=unique)
        if not isinstance(data, dict) or data.get('@@locale') != tag:
            raise ValueError(f'@@locale: expected {tag}')
        return data
    except (ValueError, OSError) as error:
        sys.exit(f'{path}: {error}')


def check(directory):
    template = read(directory / 'app_en.arb')
    paths = sorted(directory.glob('app_*.arb'))
    if directory / 'app_es.arb' not in paths:
        sys.exit('es: missing app_es.arb')
    errors = []
    keys = {key for key in template if not key.startswith('@')}
    for path in paths:
        data = read(path)
        language, _, variant = path.stem[4:].partition('_')
        parent = read(directory / f'app_{language}.arb') if variant else {}
        for key in sorted(keys | {k.lstrip('@') for k in data if not k.startswith('@@')}):
            try:
                if key not in keys:
                    raise ValueError('stale key')
                if key not in data:
                    # The parent is checked in full. Never use its metadata to
                    # excuse an invalid override or an orphaned @key.
                    if key in parent and '@' + key not in data:
                        continue
                    raise ValueError('missing translation')
                text = data[key]
                args = signature(text)
                meta = data.get('@' + key, {})
                if not isinstance(meta, dict):
                    raise ValueError('invalid metadata')
                if 'placeholders' in meta:
                    variables = meta['placeholders']
                    if set(variables) != {name for name, _ in args}:
                        raise ValueError('placeholder metadata does not match message')
                    for name, value in variables.items():
                        original = template.get('@' + key, {}).get('placeholders', {}).get(name, {})
                        if value.get('type') != original.get('type'):
                            raise ValueError(f'wrong placeholder type for {name}')
                if path.stem == 'app_en':
                    continue
                compare(signature(template[key]), args, language)
                if text.strip() == template[key].strip() and not re.match(
                        r'^Invariant:\s*\S', meta.get('description', '')):
                    raise ValueError('copied English; translate or explain with Invariant:')
            except (ValueError, AttributeError, TypeError) as error:
                errors.append(f'{path.name}: {key}: {error}')
    if errors:
        sys.exit('\n'.join(errors))


if __name__ == '__main__':
    check(Path(sys.argv[1] if len(sys.argv) > 1 else 'lib/l10n'))
