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
    if not isinstance(records, list):
        raise ValueError(f'{label}: expected a list of records')
    for i, row in enumerate(records):
        if not isinstance(row, dict):
            raise ValueError(f'{label} record {i}: expected an object')
        actual = (row.get('id'), row.get(asset))
        expected = reviewed[i] if i < len(reviewed) else None
        if actual != expected:
            raise ValueError(f'{label} record {i}: {actual} != reviewed fixture {expected}')
    if len(records) < len(reviewed):
        raise ValueError(f'{label}: missing reviewed fixture entry {reviewed[len(records)]}')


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
            if provenance['flutter_version'] != read(ROOT, 'fdroid/flutter.version').decode().strip():
                raise ValueError('modules: flutter_version differs from checkout pin')
            for name in ('test/migration/support/baseline_inventory.dart', 'pubspec.yaml',
                         'pubspec.lock', 'fdroid/flutter.version', 'lib/core/modules/module_registry.dart',
                         'lib/core/modules/builders/uniform_layout.dart', 'lib/core/modules/burning_ship_degrees.dart',
                         'lib/features/catalog/data/catalog_repository.dart',
                         'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
                         'lib/features/renderer/policy/precision_ladder_policy.dart'):
                if name not in provenance['sources']:
                    raise ValueError(f'modules: missing source: {name}')
            for name, expected in provenance['sources'].items():
                if sources.get(name) != expected:
                    raise ValueError(f'modules: unbound source {name}')
        elif doc['provenance'] != provenance:
            raise ValueError(f'{kind}: inconsistent provenance')

    # Fixed inputs added by buildAllFractalInventory, beyond the five
    # envelopes. The Rust join checks the row-dependent renderer/owner paths.
    for name in (FIXTURE, BASELINE, 'test/migration/support/all_fractal_inventory.dart',
                 'test/migration/all_fractal_inventory_test.dart',
                 'test/migration/support/provenance_transition.dart',
                 'test/migration/support/visual_presentation_evolution.dart',
                 'lib/core/controllers/fractal_controller.dart',
                 'lib/core/modules/fractals/number_wall_frame.dart',
                 'lib/features/number_walls/number_wall_presentation.dart',
                 'packages/fractal_engine_bridge/lib/fractal_engine_bridge.dart',
                 'rust/crates/fractal-bridge/src/api.rs', 'rust/Cargo.lock',
                 'test/helpers/production_catalog.dart', 'lib/core/services/storage/preset_store.dart',
                 'research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart',
                 'lib/features/renderer/widgets/renderer/fractal_renderer.dart', 'lib/features/home/home_screen.dart'):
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
