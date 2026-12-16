import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog results count pluralizes in English', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.catalogResultsCount(1), '1 result');
    expect(l10n.catalogResultsCount(5), '5 results');
  });

  test('catalog results count pluralizes in Spanish', () {
    final l10n = lookupAppLocalizations(const Locale('es'));
    expect(l10n.catalogResultsCount(1), '1 resultado');
    expect(l10n.catalogResultsCount(5), '5 resultados');
  });

  test('Arabic zero, dual, few, many and other forms reach the catalog', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect([0, 1, 2, 3, 11, 100].map(ar.catalogResultsCount), [
      'لا نتائج',
      'نتيجة واحدة',
      'نتيجتان',
      '3 نتائج',
      '11 نتيجة',
      '100 نتيجة',
    ]);
  });

  test('plural rules follow the selected locale, not the system', () {
    final ru = lookupAppLocalizations(const Locale('ru'));
    final pl = lookupAppLocalizations(const Locale('pl'));
    final pt = lookupAppLocalizations(const Locale('pt', 'BR'));
    expect(ru.catalogResultsCount(21), '21 результат');
    expect(pl.catalogResultsCount(21), '21 wyników');
    expect(pl.catalogResultsCount(22), '22 wyniki');
    expect(pt.catalogResultsCount(0), '0 resultados');
    expect(pt.catalogResultsCount(1), '1 resultado');
  });
}
