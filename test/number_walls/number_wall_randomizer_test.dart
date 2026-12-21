import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/number_wall_model.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<FractalController> certifiedWall() async {
    final controller = FractalController(ModuleRegistry());
    addTearDown(controller.dispose);
    final module = controller.registry.byId('number_wall');
    await controller.loadState(
        module: module,
        params: {
          ...module.defaultPreset.params,
          'prime': '97',
          'rows': 4,
          'columns': 16,
        },
        view: module.defaultPreset.view);
    expect(
        await controller.applyNumberWallPrime('1000000000039',
            maxTrialDivisions: 600000),
        NumberWallPrimeStatus.verifiedPrime);
    return controller;
  }

  test(
    'batch restores a Continue-certified wall after committing modulus 2',
    () async {
      final controller = await certifiedWall();
      final restore = controller.captureBatchRestore();
      final grid = controller.numberWallGrid;
      final params = controller.params;
      final view = controller.view;
      await controller.applyPreset(controller.module.builtInPresets.last);
      expect(controller.numberWallGrid!.prime, BigInt.two);
      // The replay payload alone cannot certify the displaced prime.
      expect(await controller.loadState(params: params, view: view), isFalse);
      expect(controller.numberWallStatus, NumberWallPrimeStatus.unverified);

      final lateResult = controller.applyNumberWallPrime('97');
      expect(controller.numberWallPending, isTrue);
      expect(await restore(), isTrue);
      expect(controller.numberWallPending, isFalse);
      expect(await lateResult, NumberWallPrimeStatus.cancelled);
      expect(controller.numberWallGrid, same(grid));
      expect(controller.numberWallStatus, NumberWallPrimeStatus.verifiedPrime);
      expect(controller.params, params);
      expect(await restore(), isFalse);
    },
  );

  test(
    'a superseded or disposed batch cannot restore over a newer session',
    () async {
      final controller = FractalController(ModuleRegistry());
      final module = controller.registry.byId('number_wall');
      await controller.loadState(
        module: module,
        params: module.defaultPreset.params,
        view: module.defaultPreset.view,
      );
      final superseded = controller.captureBatchRestore();
      await controller.applyPreset(module.builtInPresets[1]);
      final latest = controller.captureBatchRestore();
      expect(await superseded(), isFalse);
      expect(controller.numberWallGrid!.prime, BigInt.from(3));
      controller.dispose();
      expect(await latest(), isFalse);
    },
  );

  test('seeded manual randomization materializes, replays and undoes settings',
      () async {
    final controller = await certifiedWall();
    final before = Map<String, Object>.from(controller.params);
    final grid = controller.numberWallGrid;
    expect(await controller.randomizeNumberWall(seed: 42), isTrue);
    final randomized = Map<String, Object>.from(controller.params);
    expect(randomized['prime'], '1000000000039');
    expect(randomized['randomSeed'], 42);
    for (final id in ['rows', 'columns', 'columnStart']) {
      expect(randomized[id], before[id]);
    }
    expect(controller.undoNumberWallRandomization(), isTrue);
    expect(controller.params, before);
    expect(controller.numberWallGrid, same(grid));
    await controller.randomizeNumberWall(seed: 42);
    expect(controller.params, randomized);
    expect(
        await controller.loadState(params: randomized, view: controller.view),
        isTrue);
    expect(controller.params, randomized);
    controller.updateParam('randomizeModulus', true);
    await Future<void>.delayed(Duration.zero);
    for (var seed = 0; seed < 6; seed++) {
      await controller.randomizeNumberWall(seed: seed);
      final prime = controller.params['prime'] as String;
      expect(['2', '3', '5', '7', '11', '13'], contains(prime));
      expect((await NumberWallPrimeValidator.validate(prime)).status,
          NumberWallPrimeStatus.verifiedPrime);
    }
  });
}
