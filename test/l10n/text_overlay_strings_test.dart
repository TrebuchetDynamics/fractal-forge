import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every supported locale offers three distinct caption sizes', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final labels = lookupAppLocalizations(locale);
      final sizes = {
        labels.textOverlaySmall,
        labels.textOverlayStandard,
        labels.textOverlayLarge
      };
      expect(sizes, hasLength(3), reason: '$locale');
      expect(sizes.every((s) => s.trim().isNotEmpty), isTrue,
          reason: '$locale');
    }
  });

  test('text overlay subtitle is localized in English and Spanish', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final es = lookupAppLocalizations(const Locale('es'));

    expect(en.textOverlaySubtitle, isNotEmpty);
    expect(es.textOverlaySubtitle, isNotEmpty);
    expect(es.textOverlaySubtitle, isNot(en.textOverlaySubtitle));

    final source = File('lib/features/viewer/fractal_viewer_screen.dart')
        .readAsStringSync();
    expect(source, contains('Text(l10n.textOverlaySubtitle)'));
    expect(
      source,
      isNot(contains("'Add a short caption over the rendered image.'")),
    );
  });
}
