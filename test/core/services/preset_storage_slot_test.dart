import 'dart:convert';

import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/services/storage/preset_storage_slot.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const slot = PresetStorageSlot('mandelbrot');
  final first = FractalPreset(
    id: 'first',
    moduleId: slot.moduleId,
    name: 'First',
    params: {'iterations': 100},
    view: FractalViewState.initial(),
    createdAt: DateTime.utc(2026),
  );
  final second = first.copyWith(id: 'second', name: 'Second');
  final foreign = first.copyWith(id: 'other', moduleId: 'julia');

  group('PresetStorageSlot', () {
    test('uses a distinct preference key per module', () {
      expect(slot.key, 'user_presets_mandelbrot');
      expect(const PresetStorageSlot('julia').key, 'user_presets_julia');
    });

    test('decode keeps only matching presets in stored order', () {
      final payload = FractalPreset.listToPrefs([first, foreign, second]);
      expect(slot.decode(payload).map((preset) => preset.id), [
        'first',
        'second',
      ]);
    });

    test('decode treats missing and empty preferences as empty slots', () {
      expect(slot.decode(null), isEmpty);
      expect(slot.decode(''), isEmpty);
    });

    test('encode replaces readable presets and retains unreadable entries', () {
      const unreadable = [
        {
          'id': 'future',
          'version': 99,
          'data': [1, 2],
        },
        'legacy',
      ];
      final previous = FractalPreset.listToPrefs([
        first,
        foreign,
      ], unreadable: unreadable);
      expect(FractalPreset.unreadableFromPrefs(previous), unreadable);

      final saved = slot.encode([second], previousPayload: previous);
      expect(jsonDecode(saved), [second.toJson(), ...unreadable]);
    });

    test('encode asserts if any preset belongs to a different module', () {
      expect(() => slot.encode([first, foreign]), throwsAssertionError);
    });
  });
}
