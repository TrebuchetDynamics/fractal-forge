import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('section header label pluralizes in English', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.semanticSectionHeader('Julia', 1), 'Julia section, 1 fractal');
    expect(l10n.semanticSectionHeader('Julia', 5), 'Julia section, 5 fractals');
  });

  test('section semantics keep counts that share the one category', () {
    // gen-l10n maps =1 to Intl's one branch, which also handles other
    // numbers in Filipino and zero in Hindi and Persian.
    final fil = lookupAppLocalizations(const Locale('fil'));
    for (final count in [0, 1, 2, 3, 5, 27]) {
      expect(
        fil.semanticSectionHeader('Julia', count),
        'Seksyong Julia, $count fractal',
      );
    }
    for (final language in ['hi', 'fa']) {
      final l10n = lookupAppLocalizations(Locale(language));
      expect(l10n.semanticSectionHeader('Julia', 0), contains('0'));
    }
  });

  test('section header label pluralizes in Spanish', () {
    final l10n = lookupAppLocalizations(const Locale('es'));
    expect(l10n.semanticSectionHeader('Julia', 1), 'Sección Julia, 1 fractal');
    expect(
      l10n.semanticSectionHeader('Julia', 5),
      'Sección Julia, 5 fractales',
    );
  });
}
