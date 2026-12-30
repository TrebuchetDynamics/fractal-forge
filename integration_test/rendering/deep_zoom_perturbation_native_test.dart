import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../../test/fractal/deep_zoom_perturbation_gpu.dart';
import '../../test/helpers/deep_zoom_oracle.dart'
    show juliaBoundaries, scaledZooms;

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

  for (final id in juliaBoundaries.keys) {
    testWidgets('native $id opening matches the periodic oracle', (
      tester,
    ) async {
      await tester.runAsync(() => expectJuliaPresetFrames(id));
    });
  }

  for (final id in [
    'mandelbrot',
    'julia',
    'burning_ship',
    ...juliaBoundaries.keys,
  ]) {
    testWidgets('native $id viewer exports its exact 1e60 frame', (
      tester,
    ) async {
      await expectDeepViewerExport(tester, id);
    });
  }

  testWidgets('native Ship crosses a tiny fold', (tester) async {
    await tester.runAsync(expectTinyShipFold);
  });
  testWidgets('native Julia rebases on the critical orbit', (tester) async {
    await tester.runAsync(expectJuliaRebase);
  });
}
