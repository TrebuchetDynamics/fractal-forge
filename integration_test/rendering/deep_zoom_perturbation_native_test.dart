import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../../test/fractal/deep_zoom_perturbation_gpu.dart';
import '../../test/helpers/deep_zoom_oracle.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('native Julia at 1e20 matches the deep oracle', (tester) async {
    await tester.runAsync(() => expectDeepJuliaFrame(deepJuliaZoom));
  });

  testWidgets('native Mandelbrot at 1e29 matches the deep oracle', (
    tester,
  ) async {
    await tester.runAsync(() => expectDeepMandelbrotFrame(1e29));
  });

  testWidgets('native Burning Ship at 1e20 matches the deep oracle', (
    tester,
  ) async {
    await tester.runAsync(() => expectDeepBurningShipFrame(1e20));
  });
  for (final zoom in [1e20, ...scaledZooms]) {
    testWidgets('native Mandelbrot at $zoom', (tester) async {
      await tester.runAsync(() => expectDeepMandelbrotFrame(zoom));
    });
    if (zoom == 1e20) continue;
    testWidgets('native Julia at $zoom', (tester) async {
      await tester.runAsync(() => expectDeepJuliaFrame(zoom));
    });
    testWidgets('native Burning Ship at $zoom', (tester) async {
      await tester.runAsync(() => expectDeepBurningShipFrame(zoom));
    });
  }

  // Exercise the switch with a warm perturbation shader and a cold standalone
  // program. Warming both first can mask procedural palette discontinuities.
  for (final id in multibrotBoundaries.keys) {
    testWidgets('native $id opening matches the integer power oracle', (
      tester,
    ) async {
      await tester.runAsync(() => expectMultibrotFrames(id));
    });
  }

  testWidgets('native Multibrot edits switch degree and relief shading', (
    tester,
  ) async {
    await tester.runAsync(expectMultibrotPowerEdit);
  });

  for (final id in juliaBoundaries.keys) {
    testWidgets('native $id opening matches the periodic oracle', (
      tester,
    ) async {
      await tester.runAsync(() => expectJuliaPresetFrames(id));
    });
  }

  for (final fixture in familyBoundaries) {
    testWidgets('native ${fixture.id} shallow overlap', (tester) async {
      await tester.runAsync(() => expectStandaloneOverlap(fixture));
    });
    for (final zoom in familyZooms) {
      testWidgets('native ${fixture.id} at $zoom', (tester) async {
        await tester.runAsync(() => expectFamilyFrame(fixture, zoom));
      });
    }
  }

  for (final id in [...kPerturbableEscapeTimeIds, ...kJuliaVariantSpecs.keys]) {
    testWidgets('native $id viewer exports its exact deep frame', (
      tester,
    ) async {
      await expectDeepViewerExport(tester, id);
    });
  }

  testWidgets('native Phoenix rebases both states', (tester) async {
    await tester.runAsync(expectPhoenixRebase);
  });
  testWidgets('native Buffalo crosses a tiny fold', (tester) async {
    await tester.runAsync(() => expectFamilyFrame(buffaloFold, 1e60));
  });
  testWidgets('native Ship crosses a tiny fold', (tester) async {
    await tester.runAsync(expectTinyShipFold);
  });
  testWidgets('native Julia rebases on the critical orbit', (tester) async {
    await tester.runAsync(expectJuliaRebase);
  });
}
