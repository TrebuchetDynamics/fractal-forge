#!/usr/bin/python3
"""Check custody, then pass the exact verified JSON bytes to catalog_audit."""

import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[2]
FIXTURE = 'test/fixtures/animation_capability_inventory.json'
BASELINE = 'migration/baseline/modules.json'
KINDS = ('modules', 'parameters', 'presets', 'capabilities', 'shader-contracts')


def digest(data):
    return hashlib.sha256(data).hexdigest()


def unique(pairs):
    result = {}
    for key, value in pairs:
        if key in result or key.startswith('$serde_json::private::'):
            raise ValueError(f'duplicate or reserved key: {key}')
        result[key] = value
    return result


def read(root, name):
    path = root
    for part in name.split('/'):
        path = path / part
        if not part or part.startswith('.') or '\\' in part or path.is_symlink():
            raise ValueError(f'unsafe path: {name}')
    if not path.is_file():
        raise ValueError(f'missing file: {name}')
    return path.read_bytes()


def check_set(record, label):
    canonical = json.dumps(record['sources'], sort_keys=True, ensure_ascii=False, indent=2) + '\n'
    if digest(canonical.encode()) != record['source_set_sha256']:
        raise ValueError(f'{label}: source_set_sha256 mismatch')


def check_pairs(records, reviewed, asset, label):
    pairs = [(r.get('id'), r.get(asset)) for r in records]
    if pairs != reviewed:
        for actual, expected in zip(pairs, reviewed):
            if actual != expected:
                raise ValueError(f'{label}: {actual} != reviewed fixture {expected}')
        raise ValueError(f'{label}: reviewed fixture mismatch: {pairs[len(reviewed):] or reviewed[len(pairs):]}')


def decode(raw, name):
    try:
        return json.loads(raw, object_pairs_hook=unique)
    except ValueError as error:
        raise ValueError(f'{name}.json: {error}') from error


def check(directory):
    directory = directory.resolve(strict=True)
    if directory.is_relative_to(ROOT) or not directory.is_dir():
        raise ValueError('expected an external inventory directory')
    raw = {'coverage': read(directory, 'coverage.json')}
    coverage = decode(raw['coverage'], 'coverage')
    hashes = coverage['files_sha256']
    for kind in KINDS:
        name = kind + '.json'
        raw[kind] = read(directory, name)
        if digest(raw[kind]) != hashes.get(name):
            raise ValueError(f'{name}: SHA-256 mismatch')
    if len(hashes) != len(KINDS):
        raise ValueError('unexpected coverage.json files_sha256 entry')

    reviewed = [(r['id'], r['shaderAsset']) for r in json.loads(read(ROOT, FIXTURE))]
    check_pairs(coverage['rows'], reviewed, 'shader_asset', 'coverage.json')
    sources = coverage['sources']
    provenance = None
    for kind in KINDS:
        doc = decode(raw[kind], kind)
        if doc['schema'] != 1 or doc['kind'] != kind:
            raise ValueError(f'{kind}: expected schema 1 and matching kind')
        if kind == 'modules':
            check_pairs(doc['payload']['records'], reviewed, 'shader_asset', kind)
            provenance = doc['provenance']
            check_set(provenance, kind)
            if provenance['hash_algorithm'] != 'sha256':
                raise ValueError('modules: invalid hash_algorithm')
            for name, expected in provenance['sources'].items():
                if sources.get(name) != expected:
                    raise ValueError(f'modules: unbound source {name}')
        elif doc['provenance'] != provenance:
            raise ValueError(f'{kind}: inconsistent provenance')

    for name in (FIXTURE, BASELINE, 'test/migration/support/all_fractal_inventory.dart',
                 'test/migration/support/baseline_inventory.dart', 'lib/core/modules/module_registry.dart',
                 'lib/features/renderer/widgets/renderer/fractal_renderer.dart', 'pubspec.yaml'):
        if name not in sources:
            raise ValueError(f'missing source: {name}')
    for name, expected in sources.items():
        # The producer uses this logical include for SDK bytes. Compare its
        # reviewed pin; never resolve an export path against an external SDK.
        if name == 'flutter/runtime_effect.glsl':
            actual = json.loads(read(ROOT, BASELINE))['provenance']['sources'][name]
        else:
            actual = digest(read(ROOT, name))
        if actual != expected:
            raise ValueError(f'{name}: source SHA-256 mismatch')
    check_set(coverage, 'coverage.json')
    raw['coverage_sha256'] = json.dumps(digest(raw['coverage'])).encode()
    # Do not round-trip numbers through Python or reopen files after validation.
    return b'{' + b','.join(json.dumps(k).encode() + b':' + v for k, v in raw.items()) + b'}'


if __name__ == '__main__':
    try:
        sys.stdout.buffer.write(check(Path(sys.argv[1])))
    except (OSError, ValueError, TypeError, KeyError, AttributeError, IndexError) as error:
        sys.exit(f'catalog preflight: {error}')
