import 'dart:typed_data';
import 'dart:ui' as ui;

// Existing locked test dependency.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

import 'palette_frame.dart';

String _digest(ByteData pixels) =>
    sha256.convert(Uint8List.sublistView(pixels)).toString();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final id in [...selectedPaletteModules, 'cantor_set']) {
    test('selected palette recolors $id without changing coverage', () async {
      final module = ModuleRegistry().byId(id);
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final original = await openingFrame(module, program, 0);
      final mask = await openingFrame(module, program, 0, transparent: true);
      final frames = {_digest(original)};
      final unchanged = <int>[];
      var coloredGrays = 0;
      var changedMask = 0;
      var firstChanged = 0;
      for (var scheme = 1; scheme < 64; scheme++) {
        final pixels = await openingFrame(module, program, scheme);
        final transparent =
            await openingFrame(module, program, scheme, transparent: true);
        frames.add(_digest(pixels));
        if (changedForeground(original, pixels) == 0) unchanged.add(scheme);
        if (scheme == 1) firstChanged = changedForeground(mask, transparent);
        for (var i = 0; i < mask.lengthInBytes; i += 4) {
          if (mask.getUint8(i + 3) != transparent.getUint8(i + 3)) changedMask++;
          if (scheme == 3 && transparent.getUint8(i + 3) != 0) {
            final r = transparent.getUint8(i);
            if (r != transparent.getUint8(i + 1) ||
                r != transparent.getUint8(i + 2)) coloredGrays++;
          }
        }
      }
      print('$id default=${_digest(original)} distinct=${frames.length} '
          'foreground=$firstChanged mask=$changedMask nonGray=$coloredGrays');
      expect(firstChanged, greaterThan(100));
      expect(unchanged, isEmpty);
      expect(frames.length, 64);
      expect(coloredGrays, 0);
      expect(changedMask, 0);
    }, timeout: const Timeout(Duration(minutes: 5)));
  }
}
