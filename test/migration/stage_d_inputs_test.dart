import 'dart:convert';
import 'dart:io';

// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/migration/stage_d_inputs.dart';

void main() {
  test('compiled Stage D wall inputs and all five reads match numberWalls', () {
    final bytes = File(
      'migration/oracles/randomization.json',
    ).readAsBytesSync();
    expect(sha256.convert(bytes).toString(), randomizationSha256);
    final cases = jsonDecode(utf8.decode(bytes))['numberWalls'] as List;
    for (final optIn in [false, true]) {
      final id = 'number_wall/$optIn/42';
      final row = cases.singleWhere((c) => c['id'] == id);
      final before = wallState(optIn);
      final edited = wallState(optIn, randomized: true, edited: true);
      Map<String, Object> view(WallState state) => {
        'zoom': state.view.zoom,
        'pan': [state.view.panX, state.view.panY],
        'rotation': [state.view.rotX, state.view.rotY, state.view.rotZ],
      };
      expect(row['input'], {
        'module': 'number_wall',
        'seed': wallSeed,
        'randomizeModulus': optIn,
        'initialParams': before.params,
        'actions': [
          'randomizeNumberWall',
          {'updateView': view(edited)},
          {'transparentBackground': edited.transparent},
          'undoNumberWallRandomization',
          'undoNumberWallRandomization',
        ],
      }, reason: id);
      final restored = wallState(optIn, edited: true);
      for (final (step, state, canUndo) in [
        ('before', before, false),
        ('randomized', wallState(optIn, randomized: true), true),
        ('edited', edited, true),
        ('afterUndo', restored, false),
        ('afterSecondUndo', restored, false),
      ]) {
        expect(row['expected'][step], {
          'module': 'number_wall',
          'params': state.params,
          'paramKinds': state.params.map(
            (k, v) => MapEntry(k, v.runtimeType.toString()),
          ),
          'grid': state.grid,
          'view': view(state),
          'transparentBackground': state.transparent,
          'canUndo': canUndo,
          'pending': false,
          'status': 'verifiedPrime',
        }, reason: '$id $step');
      }
    }
  });
}
