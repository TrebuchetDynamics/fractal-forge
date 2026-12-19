import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'support/family_probe_contract.dart';

void main() {
  test('both producers bind the fresh inputs and the exact report bytes', () {
    const links = {
      'coverage_sha256': 'coverage',
      'files_sha256': {'modules.json': 'modules'},
      'source_set_sha256': 'checkout',
    };
    final report = {...links};
    final probes = {...links, 'report_sha256': 'report'};
    void check() => checkFamilyLinks(links, report, probes, 'report');
    check();
    for (final document in [report, probes]) {
      for (final key in document.keys) {
        final original = document[key];
        document[key] = 'stale';
        expect(check, throwsStateError, reason: key);
        document[key] = original!;
      }
    }
  });

  test('asset and scope membership cannot be replaced at equal count', () {
    void check(List<String> ids, {String group = 'hidden'}) =>
        checkFamilyGroups(
          'scopes',
          {
            group: {'count': 2, 'ids': ids},
          },
          {
            'hidden': ['a', 'b'],
          },
        );
    check(['a', 'b']);
    expect(() => check(['a', 'b'], group: 'public'), throwsStateError);
    expect(() => check(['a', 'c']), throwsStateError);
    expect(() => check(['a', 'a']), throwsStateError);
  });

  test(
    'edits bind input and all words, including unused maze time and bailout',
    () {
      const input = {
        'case_id': 'maze_ca:edit',
        'module_id': 'maze_ca',
        'layout_key': 'cellular_bs',
        'params': {
          'iterations': 64,
          'bailout': 4.0,
          'colorScheme': 1,
          'birthMask': 8,
          'survivalMask': 12,
        },
        'camera': {'panX': 0.125, 'panY': -0.25, 'zoom': 1.5},
        'time': 0.25,
        'transparent': true,
        'width': 128,
        'height': 96,
      };
      final words = Float32List.fromList([
        0.25,
        128,
        96,
        0.125,
        -0.25,
        1.5,
        64,
        4,
        1,
        1,
        8,
        12,
      ]).buffer.asUint32List().toList();
      final packet = {...input, 'float_bits': words};
      void check(List<Map> packets) =>
          checkFamilyPackets({'maze_ca:edit': input}, packets);
      check([packet]);
      expect(() => check([]), throwsStateError);
      expect(() => check([packet, packet]), throwsStateError);
      for (final change in [
        {'case_id': 'maze_ca:default'},
        {'module_id': 'julia'},
        {'transparent': false},
        {
          'camera': {...input['camera'] as Map, 'zoom': 2},
        },
        for (final slot in [0, 7, 10])
          {
            'float_bits': [...words]..[slot] ^= 1,
          },
      ]) {
        expect(
          () => check([
            {...packet, ...change},
          ]),
          throwsStateError,
        );
      }
    },
  );

  test('exact RGBA includes alpha, counts pixels once and locates first', () {
    final a = Uint8List(16);
    final b = Uint8List(16)
      ..[7] = 1
      ..[8] = 255
      ..[9] = 12;
    expect(compareRgba(a, a, 2, 2), (changed: 0, maxDelta: 0, first: '-'));
    expect(compareRgba(a, b, 2, 2), (changed: 2, maxDelta: 255, first: '1,0'));
    expect(() => compareRgba(a, b, 2, 3), throwsStateError);
  });
}
