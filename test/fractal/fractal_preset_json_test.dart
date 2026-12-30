import 'dart:convert';

import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';

void main() {
  for (final preset in [true, false]) {
    test('${preset ? "preset" : "history"} normalizes before one snapshot', () {
      Map<String, Object?> decode(Map<String, Object?> fields) {
        final input = <String, Object?>{
          'id': 'id',
          'moduleId': 'mandelbrot',
          'name': 'Saved',
          ...fields,
        };
        return preset
            ? FractalPreset.fromJson(input).toJson()
            : HistoryEntry.fromJson(input).toJson();
      }

      if (preset) {
        expect(() => decode({}), throwsA(isA<TypeError>()));
      } else {
        expect(decode({})['params'], isEmpty);
      }
      for (final bad in [
        {'rotY': false},
        {'panX': '0'},
        {'zoom': []},
      ]) {
        expect(
          () => decode({'params': {}, 'view': bad}),
          throwsA(isA<TypeError>()),
        );
      }
      expect(
        () => decode({
          'params': {},
          'view': {'trajectory': true},
        }),
        throwsFormatException,
      );

      final discarded = _CountingKey();
      final retained = _CountingKey();
      final nested = <Object?, Object?>{retained: 2, 3: null};
      final list = <Object?>[null, nested];
      final input = {
        null: 9,
        'stale': null,
        7: {discarded: 1},
        '7': list,
      };
      // The adapter hands off the original child to the constructor.
      expect(normalizeSavedParams(input)['7'], same(list));
      final record = decode({
        'params': input,
        'view': {'panY': 2, 'deepX': '1e0'},
      });
      expect(
        jsonEncode(record['view']),
        '{"panX":0.0,"panY":2.0,"zoom":1.0,"rotX":0.0,"rotY":0.0,"rotZ":0.0}',
      );
      nested.clear();
      list.clear();
      final params = record['params']! as Map;
      expect(jsonEncode(params), '{"7":[null,{"key":2,"3":null}]}');
      final saved = params['7'] as List;
      expect(params.clear, throwsUnsupportedError);
      expect(saved.clear, throwsUnsupportedError);
      expect((saved.last as Map).clear, throwsUnsupportedError);
      expect(retained.reads, 1);
      // The last normalized key wins before any nested values are copied.
      expect(discarded.reads, 0);
    });
  }

  test('legacy preset loads and writes byte-for-byte', () {
    const legacy =
        '[{"id":"p1","moduleId":"mandelbrot","name":"Saved",'
        '"params":{},"view":{"panX":-0.75,"panY":0.25,"zoom":2.0,'
        '"rotX":0.1,"rotY":0.2,"rotZ":0.3},'
        '"createdAt":"2026-01-01T00:00:00.000Z","isBuiltIn":false,'
        '"thumbnailPath":null}]';
    final presets = FractalPreset.listFromPrefs(legacy);
    expect(presets.single.view.pan, Vector2(-0.75, 0.25));
    expect(presets.single.view.zoom, 2);
    expect(presets.single.view.rotation, Vector3(0.1, 0.2, 0.3));
    expect(presets.single.view.deepAnchor, isNull);
    expect(FractalPreset.listToPrefs(presets), legacy);
  });

  test(
    'saved camera restores exact coordinates only on supported backends',
    () {
      const x = '-0.75000000000000000000000000000001';
      FractalViewState restore(bool gpu) => restoreSavedView(
        moduleId: 'mandelbrot',
        panX: 0,
        panY: 0,
        zoom: 1e29,
        deepX: x,
        deepY: '0.25',
        deepZoomBackend: gpu,
      );
      expect(
        restore(true).deepAnchor,
        DeepPoint.parse(x, '0.25', bits: DeepPoint.bitsForZoom(1e29)),
      );
      expect(restore(false).zoom, 1e12);
      expect(restore(false).pan, Vector2(-0.75, 0.25));
      expect(restore(false).deepAnchor, isNull);
    },
  );

  test('preset payload saves the exact effective deep centre', () {
    final anchor = DeepPoint.parse(
      '-1.7490251040983431437590214358213',
      '-0.0000000000000000000001',
      bits: 320,
    );
    final view = FractalViewState(
      deepAnchor: anchor,
      pan: Vector2(1 / (1e60 * 1024), 0),
      zoom: 1e60,
      rotation: Vector3(0.1, 0.2, 0.3),
    );
    final center = anchor.translate(1 / (1e60 * 1024), 0);
    final (x, y) = center.toDouble();
    final preset = FractalPreset(
      id: 'p1',
      moduleId: 'mandelbrot',
      name: 'Saved',
      params: const {},
      view: view,
      createdAt: DateTime.utc(2026),
    );
    final payload = FractalPreset.listToPrefs([preset]);
    final saved = (jsonDecode(payload) as List).single as Map<String, Object?>;
    final savedView = saved['view'] as Map<String, Object?>;
    expect(savedView['panX'], x);
    expect(savedView['panY'], y);
    final restored = FractalPreset.listFromPrefs(payload).single.view;
    final (dx, dy) = center.toDecimalStrings();
    expect(savedView['deepX'], dx);
    expect(savedView['deepY'], dy);
    expect(
      DeepPoint.parse(
        savedView['deepX'] as String,
        savedView['deepY'] as String,
        bits: center.bits,
      ),
      center,
    );
    expect(restored.centerAsDouble, Vector2(x, y));
    expect(restored.zoom, 1e60);
    expect(restored.rotation, view.rotation);
    expect(restored.deepAnchor, center);

    final before = AppLogger.instance.length;
    savedView['deepX'] = false;
    savedView['panX'] = -0.75;
    final fallback = FractalPreset.fromJson(saved).view;
    expect(fallback.pan, Vector2(-0.75, y));
    expect(fallback.zoom, view.zoom);
    expect(fallback.deepAnchor, isNull);
    expect(AppLogger.instance.entries.skip(before).map((e) => e.message), [
      'Ignored invalid saved deep centre; using legacy view',
    ]);
  });

  group('FractalPreset JSON', () {
    test('toJson/fromJson round-trips core fields', () {
      final preset = FractalPreset(
        id: 'p1',
        moduleId: 'mandelbrot',
        name: 'Test',
        params: const {
          'iterations': 123,
          'bailout': 4.5,
          'colorScheme': 2,
        },
        view: FractalViewState(
          pan: Vector2(1.25, -3.5),
          zoom: 2.0,
          rotation: Vector3(0.1, 0.2, 0.3),
        ),
        createdAt: DateTime(2026, 1, 2, 3, 4, 5),
        isBuiltIn: true,
        thumbnailPath: 'thumb.png',
      );

      final decoded = FractalPreset.fromJson(preset.toJson());

      expect(decoded.id, preset.id);
      expect(decoded.moduleId, preset.moduleId);
      expect(decoded.name, preset.name);
      expect(decoded.params, preset.params);
      expect(decoded.isBuiltIn, isTrue);
      expect(decoded.thumbnailPath, 'thumb.png');
      // JSON decoding can round-trip through 32-bit floats on some platforms/engines.
      // Keep tolerance slightly loose to avoid flaky CI failures.
      const eps = 1e-6;
      expect(decoded.view.pan.x, closeTo(1.25, eps));
      expect(decoded.view.pan.y, closeTo(-3.5, eps));
      expect(decoded.view.zoom, closeTo(2.0, eps));
      expect(decoded.view.rotation.x, closeTo(0.1, eps));
      expect(decoded.view.rotation.y, closeTo(0.2, eps));
      expect(decoded.view.rotation.z, closeTo(0.3, eps));
      expect(decoded.createdAt.toIso8601String(),
          preset.createdAt.toIso8601String());
    });

    test('fromJson tolerates missing view fields and invalid createdAt', () {
      final decoded = FractalPreset.fromJson({
        'id': 'p2',
        'moduleId': 'mandelbrot',
        'name': 'Broken',
        'params': <String, Object>{'iterations': 1},
        // view intentionally omitted
        'createdAt': 'not-a-date',
      });

      expect(decoded.view.zoom, 1.0);
      expect(decoded.view.pan, equals(Vector2.zero()));
      expect(decoded.view.rotation, equals(Vector3.zero()));
      // Should fall back to "now" and not throw.
      expect(decoded.createdAt, isA<DateTime>());
    });

    test('keeps preset when persisted params contain stale nulls', () {
      final decoded = FractalPreset.fromJson({
        'id': 'stale-null-param',
        'moduleId': 'mandelbrot',
        'name': 'Stale Null Param',
        'params': <String, Object?>{
          'iterations': 120,
          'staleNull': null,
          'colorStops': <Object?>[
            0.0,
            null,
            <String, Object?>{'position': null},
          ],
        },
        'view': <String, Object?>{
          'panX': 0,
          'panY': 0,
          'zoom': 1,
          'rotX': 0,
          'rotY': 0,
          'rotZ': 0,
        },
        'createdAt': '2026-01-01T00:00:00.000Z',
      });

      expect(decoded.id, 'stale-null-param');
      expect(decoded.params, {
        'iterations': 120,
        'colorStops': [
          0.0,
          null,
          {'position': null},
        ],
      });
    });

    test('copyWith can explicitly clear an optional thumbnail path', () {
      final preset = FractalPreset(
        id: 'p1',
        moduleId: 'mandelbrot',
        name: 'With thumbnail',
        params: const {},
        view: FractalViewState.initial(),
        createdAt: DateTime(2026, 1, 1),
        thumbnailPath: 'thumb.png',
      );

      final copied = preset.copyWith(clearThumbnailPath: true);

      expect(copied.thumbnailPath, isNull);
      expect(copied.id, preset.id);
      expect(copied.moduleId, preset.moduleId);
    });

    test('snapshots mutable view vectors and nested params', () {
      final pan = Vector2(1, 2);
      final rotation = Vector3(3, 4, 5);
      final colorStops = <Object?>[
        0.0,
        <Object, Object?>{
          1: 'one',
          'rgb': <Object?>[32, 64, 128],
        },
      ];
      final params = <String, Object>{'colorStops': colorStops};

      final preset = FractalPreset(
        id: 'p1',
        moduleId: 'mandelbrot',
        name: 'Snapshot',
        params: params,
        view: FractalViewState(pan: pan, zoom: 6, rotation: rotation),
        createdAt: DateTime(2026, 1, 1),
      );

      pan.setValues(7, 8);
      rotation.setValues(9, 10, 11);
      ((colorStops[1] as Map<Object, Object?>)['rgb'] as List<Object?>)[0] =
          255;
      (colorStops[1] as Map<Object, Object?>)[2] = 'two';
      colorStops.add(1.0);

      expect(preset.view.pan.x, 1);
      expect(preset.view.pan.y, 2);
      expect(preset.view.rotation.x, 3);
      expect(preset.view.rotation.y, 4);
      expect(preset.view.rotation.z, 5);
      expect(preset.params, {
        'colorStops': [
          0.0,
          {
            '1': 'one',
            'rgb': [32, 64, 128],
          },
        ],
      });
      expect(
        () => (preset.params['colorStops'] as List<Object?>).add(1.0),
        throwsUnsupportedError,
      );
      expect(
        () => ((preset.params['colorStops'] as List<Object?>)[1]
            as Map<String, Object?>)['rgb'] = <Object?>[],
        throwsUnsupportedError,
      );
    });

    test('listToPrefs/listFromPrefs round-trip and handle empty payload', () {
      expect(FractalPreset.listFromPrefs(null), isEmpty);
      expect(FractalPreset.listFromPrefs(''), isEmpty);

      final presets = [
        FractalPreset(
          id: 'a',
          moduleId: 'mandelbrot',
          name: 'A',
          params: const {'iterations': 120},
          view: FractalViewState.initial(),
          createdAt: DateTime(2026, 1, 1),
        ),
        FractalPreset(
          id: 'b',
          moduleId: 'mandelbrot',
          name: 'B',
          params: const {'iterations': 200},
          view: FractalViewState.initial(),
          createdAt: DateTime(2026, 1, 2),
        ),
      ];

      final payload = FractalPreset.listToPrefs(presets);
      final decoded = FractalPreset.listFromPrefs(payload);

      expect(decoded.map((p) => p.id).toList(), ['a', 'b']);
      expect(decoded[1].params['iterations'], 200);
    });
  });
}

class _CountingKey {
  int reads = 0;

  @override
  String toString() {
    reads++;
    return 'key';
  }
}
