import 'package:flutter_fractals/core/services/engine/rust_state_session_adapter.dart'
    show StateView;

/// Frozen migration/oracles/randomization.json, checked by stage_d_inputs_test.
const randomizationSha256 =
    '3c82155a721e193b12fbf73915cd1760423ba0449bead6546723461beec95db1';

/// Both numberWalls cases use the same seed.
const wallSeed = 42;

/// Compiled oracle projection for native targets without checkout access.
typedef WallState = ({
  Map<String, Object> params,
  Map<String, Object> grid,
  StateView view,
  bool transparent,
});

/// Undo restores the initial frame but keeps the edits to the current view.
WallState wallState(
  bool optIn, {
  bool randomized = false,
  bool edited = false,
}) {
  final prime = randomized && optIn ? '5' : '97';
  final source = randomized ? 'rook' : 'signedPagoda';
  final rows = !randomized
      ? _initial
      : optIn
      ? _rook5
      : _rook97;
  return (
    params: {
      'backgroundColor': randomized ? 1331076 : 592658,
      'colorMode': 0,
      'colorScheme': randomized ? 46 : 0,
      'columnStart': 3,
      'columns': 16,
      'foregroundColor': randomized ? 16750685 : 2107451,
      'prime': prime,
      'randomSeed': randomized ? 42 : 0,
      'randomizeModulus': optIn,
      'rows': 4,
      'showGrid': false,
      'source': source,
      'zeroColor': randomized ? 10850229 : 16042333,
    },
    grid: {
      'cells': [for (final row in rows) row.split(' ')],
      'columnStart': 3,
      'columns': 16,
      'prime': prime,
      'rows': 4,
      'sequence': source,
      'support': randomized
          ? {'start': 0, 'end': 21}
          : {'start': -1, 'end': 22},
    },
    view: edited
        ? const StateView(
            zoom: 3,
            panX: 0.25,
            panY: -0.5,
            rotX: 0.1,
            rotY: 0.2,
            rotZ: 0.3,
          )
        : const StateView(zoom: 1, panX: 0, panY: 0, rotX: 0, rotY: 0, rotZ: 0),
    transparent: edited,
  );
}

const _initial = [
  '0 96 1 1 96 96 0 1 1 96 0 1 96 96 0 1',
  '1 1 2 2 2 1 1 1 2 1 1 1 2 1 1 1',
  '1 1 2 0 95 1 0 96 3 1 0 96 94 1 96 0',
  '1 96 2 2 2 1 1 1 5 1 1 1 5 95 1 1',
];

const _rook97 = [
  '1 0 0 1 1 0 0 0 1 1 0 1 1 0 0 0',
  '1 0 0 1 1 0 0 0 1 1 96 1 1 0 0 0',
  '1 1 1 1 1 0 0 0 1 2 2 2 1 0 0 0',
  '1 96 1 0 1 96 1 96 1 2 0 2 1 96 1 96',
];

const _rook5 = [
  '1 0 0 1 1 0 0 0 1 1 0 1 1 0 0 0',
  '1 0 0 1 1 0 0 0 1 1 4 1 1 0 0 0',
  '1 1 1 1 1 0 0 0 1 2 2 2 1 0 0 0',
  '1 4 1 0 1 4 1 4 1 2 0 2 1 4 1 4',
];
