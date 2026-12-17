import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('KIFS Snowflake folds towards its translate point and fits the view',
      () {
    final source = File(
      'shaders/ifs_and_geometric/raymarched_3d/kifs_snowflake_fold_gpu.frag',
    ).readAsStringSync();

    // The fold must keep the side of each mirror that holds the translate
    // point (1, 1, 1). With max() every orbit left that side and escaped, so
    // the solid was empty and the view showed only the backdrop.
    expect(source, contains('float k1 = min(0.0, dot(p.xy, n1));'));
    expect(source, contains('float k2 = min(0.0, dot(p.xy, n2));'));
    expect(source, isNot(contains('max(0.0, dot(p.xy, n')));

    // The solid is shrunk in the distance estimate, and the estimate is
    // scaled back, so the ray-march work for each pixel does not change.
    expect(source, contains('const float SOLID_SHRINK = 1.5;'));
    expect(source, contains('p *= SOLID_SHRINK;'));
    expect(source, contains('/ SOLID_SHRINK;'));
    expect(source, contains('for (int i = 0; i < 150; i++)'));
  });

  test('Hydrogen Orbital density and opacity make the cloud visible', () {
    final source = File(
      'shaders/3d_and_hypercomplex/raymarched_volumes/hydrogen_orbital_gpu.frag',
    ).readAsStringSync();

    expect(source, contains('const float OPACITY_GAIN = 6.0;'));
    expect(source, contains('const float DENSITY_BOOST = 40.0;'));
    expect(
      source,
      contains('psi * psi * 48.0 * DENSITY_BOOST * max(uDensityGain, 0.0)'),
    );
    expect(
      source,
      contains('sampleAlpha = clamp(sampleAlpha * OPACITY_GAIN, 0.0, 0.18);'),
    );
  });
}
