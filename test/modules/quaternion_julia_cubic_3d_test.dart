import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart' show GlobalKey;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Matrix3, Vector3, Vector4;

const _id = 'quaternion_julia_cubic_3d';
const _domain = 'quaternion_julia_3d';
// Independent Hamilton products, with the real coordinate first.
Vector4 _product(Vector4 a, Vector4 b) => Vector4(
  a.x * b.x - a.y * b.y - a.z * b.z - a.w * b.w,
  a.x * b.y + a.y * b.x + a.z * b.w - a.w * b.z,
  a.x * b.z - a.y * b.w + a.z * b.x + a.w * b.y,
  a.x * b.w + a.y * b.z - a.z * b.y + a.w * b.x,
);

bool _bounded(Vector4 q, Vector4 c, int count) {
  for (var i = 0; i < count; i++) {
    q = _product(_product(q, q), q) + c;
    if (q.length2 > 16) return false;
  }
  return true;
}

// Dense fixed-depth sampling, independent of shader sphere clipping and refinement.
List<bool> _reference(FractalPreset p) {
  final r = p.view.rotation;
  final basis = Matrix3.rotationX(-r.x)
    ..multiply(Matrix3.rotationY(-r.y))
    ..multiply(Matrix3.rotationZ(-r.z));
  final eye = basis * Vector3(0, 0, 3 / p.view.zoom) as Vector3;
  double read(String k) => (p.params[k] as num).toDouble();
  final c = Vector4(read('c0'), read('c1'), read('c2'), read('c3'));
  final slice = read('sliceW');
  final it = read('iterations').toInt();
  return List.generate(64 * 64, (i) {
    final d =
        basis * Vector3((i % 64 - 31.5) / 32, (i ~/ 64 - 31.5) / 32, -1.5)
            as Vector3;
    d.normalize();
    for (var j = 0; j <= 1024; j++) {
      final t = 1 + j / 256;
      final q = Vector4(
        eye.x + t * d.x,
        eye.y + t * d.y,
        eye.z + t * d.z,
        slice,
      );
      if (q.length2 <= 4 && _bounded(q, c, it)) return true;
    }
    return false;
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final renderer = FourierOffscreenRenderer();
  FractalModule map() => registry.byId(_id);

  Future<ui.Image> render(FractalPreset preset, int side) async {
    final image = await renderer.render(
      snapshot: FractalRenderSnapshot(
        module: registry.byId(preset.moduleId),
        state: FractalRenderState(
          params: preset.params,
          view: preset.view,
          transparentBackground: true,
        ),
        time: 0,
        glowEnabled: false,
        glowSigma: 1,
        glowIntensity: 0,
        kaleidoscopeEnabled: false,
        kaleidoscopeSectors: 8,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: 0,
        kaleidoscopeMirrorMode: 0,
      ),
      width: side,
      height: side,
    );
    addTearDown(image.dispose);
    return image;
  }

  Future<Uint8List> rgba(ui.Image image) async => (await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  ))!.buffer.asUint8List();

  test(
    'degree stays three, fixed c, real and imaginary axes and mixed cube',
    () {
      final m = map();
      expect(m.id, _id);
      expect(m.parameters.map((p) => p.id), isNot(contains('power')));
      final quadratic = registry.byId(_domain);
      expect(quadratic.defaultPreset.params['power'], 2.0);
      final square = File(quadratic.shaderAsset).readAsStringSync();
      expect(square, contains('zsq.x = z.x * z.x - dot(z.yzw, z.yzw);'));
      expect(square, contains('z = zsq + c;'));
      final code = File(m.shaderAsset).readAsStringSync();
      expect(code, contains('q = cube(q) + uJuliaC;'));
      expect(code, contains('a * (a * a - 3.0 * vv)'));
      expect(code, contains('(3.0 * a * a - vv) * q.yzw'));
      final real = Vector4(0.5, 0, 0, 0);
      expect(_product(real, real).x, 0.25);
      expect(_product(_product(real, real), real).x, 0.125);
      final i = Vector4(0, 1, 0, 0);
      expect(_product(_product(i, i), i), -i);
      final q = Vector4(.41, -.23, .55, .12);
      final v = Vector3(q.y, q.z, q.w);
      final w = q.x;
      final xyz = v * (3 * w * w - v.length2);
      expect(
        (_product(_product(q, q), q) -
                Vector4(w * (w * w - 3 * v.length2), xyz.x, xyz.y, xyz.z))
            .length,
        lessThan(1e-12),
      );
      expect(_bounded(Vector4.zero(), Vector4.zero(), 20), isTrue);
    },
  );

  test(
    'zero orbit stays visible with finite output at the iteration limit',
    () async {
      final p = map().defaultPreset;
      final bytes = await rgba(
        await render(
          p.copyWith(
            params: {
              ...p.params,
              'iterations': 20,
              'steps': 200,
              'colorScheme': 3, // Grayscale
              for (var j = 0; j < 4; j++) 'c$j': 0.0,
              'sliceW': 0.0,
            },
            view: p.view.copyWith(rotation: Vector3.zero()),
          ),
          65,
        ),
      );
      final center = (32 * 65 + 32) * 4;
      expect(bytes[center + 3], 255);
      expect(bytes[center], greaterThan(0));
      expect(bytes[center + 1], bytes[center]);
      expect(bytes[center + 2], bytes[center]);
      expect(bytes[3], 0);
    },
  );

  test(
    'pinching inside the set resolves the exit instead of a flat frame',
    () async {
      final p = map().defaultPreset;
      final inside = p.copyWith(
        view: p.view.copyWith(zoom: 6, rotation: Vector3.zero()),
        params: {...p.params, for (var j = 0; j < 4; j++) 'c$j': 0.0},
      );
      final bytes = await rgba(await render(inside, 33));
      final center = (16 * 33 + 16) * 4;
      expect(bytes[3], 255);
      expect(bytes[center + 3], 255);
      expect(bytes.sublist(0, 3), isNot(bytes.sublist(center, center + 3)));
    },
  );

  test(
    '64px GPU occupancy matches independent dense rays outside one contour pixel',
    () async {
      final p = map().defaultPreset;
      final masks = <List<bool>>[];
      for (final (angles, slice) in [
        (Vector3.zero(), 0.0),
        (Vector3(.41, -.63, .24), 0.0),
        (Vector3(.41, -.63, .24), .36),
      ]) {
        final scene = p.copyWith(
          view: p.view.copyWith(rotation: angles),
          params: {
            ...p.params,
            'c0': -.19,
            'c1': .32,
            'c2': -.12,
            'c3': .21,
            'sliceW': slice,
          },
        );
        final ref = _reference(scene);
        final bytes = await rgba(await render(scene, 64));
        final actual = List.generate(4096, (i) => bytes[i * 4 + 3] > 127);
        masks.add(actual);
        final hits = actual.where((b) => b).length;
        expect(hits, inInclusiveRange(100, 3900));
        int boundary = 0;
        for (var i = 0; i < 4096; i++) {
          if (actual[i] == ref[i]) continue;
          final x = i % 64, y = i ~/ 64;
          final neighbors = [
            for (int j = y - 1; j <= y + 1; j++)
              for (int k = x - 1; k <= x + 1; k++)
                if (k >= 0 && k < 64 && j >= 0 && j < 64) ref[j * 64 + k],
          ];
          expect(
            neighbors,
            contains(actual[i]),
            reason:
                'interior mismatch at ($x,$y), rotation $angles slice $slice',
          );
          boundary++;
        }
        printOnFailure('contour differences $boundary of 4096');
        // ignore: avoid_print
        print(
          'Cubic Julia 64x64, rotation $angles, slice $slice, hits $hits, contour differences $boundary',
        );
      }
      expect(masks[0], isNot(equals(masks[1])));
      expect(masks[1], isNot(equals(masks[2])));
    },
  );

  test(
    'edited view reopens from the store and exports the same pixels',
    () async {
      SharedPreferences.setMockInitialValues({});
      final controller = FractalController(registry)
        ..selectModule(map(), animate: false);
      addTearDown(controller.dispose);
      controller.updateParam('c2', 0.18);
      controller.updateParam('sliceW', 0.25);
      final angles = Vector3(.44, -.31, .2);
      controller.updateRotation(angles);
      controller.updateZoom(1.25);
      FractalPreset current() => map().defaultPreset.copyWith(
        id: 'slice',
        isBuiltIn: false,
        params: controller.params,
        view: controller.view,
      );
      const side = 64;
      final before = await rgba(await render(current(), side));
      final originalC = current().copyWith(
        params: {...controller.params, 'c2': map().defaultPreset.params['c2']!},
      );
      expect(await rgba(await render(originalC, side)), isNot(equals(before)));
      await (await PresetStore.create()).saveUserPreset(current());
      controller.selectModule(registry.byId(_domain), animate: false);
      controller.selectModule(map(), animate: false);
      final saved = (await (await PresetStore.create()).loadUserPresets(
        _id,
      )).single;
      await controller.applyPreset(saved);
      expect(controller.params['sliceW'], .25);
      expect(controller.params['c2'], .18);
      expect(controller.view.rotation, angles);
      expect(controller.view.zoom, 1.25);
      final reopened = await render(current(), side);
      expect(await rgba(reopened), before);
      final png = (await reopened.toByteData(
        format: ui.ImageByteFormat.png,
      ))!.buffer.asUint8List();
      final exported = await const ExportService()
          .withCapture((_) async => png)
          .captureWithOptions(
            GlobalKey(),
            options: const ExportOptions(
              format: ExportFormat.png,
              resolution: ExportResolution.custom,
              customWidth: side,
              customHeight: side,
              transparentBackground: true,
            ),
            screenWidth: side.toDouble(),
            screenHeight: side.toDouble(),
          );
      expect(
        img.decodePng(exported)!.getBytes(order: img.ChannelOrder.rgba),
        before,
      );
    },
  );
}
