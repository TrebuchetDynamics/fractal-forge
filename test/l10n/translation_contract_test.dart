import 'dart:convert';
import 'dart:io';

import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Directory _temporary() {
  final root = Directory.systemTemp.createTempSync('locale-contract-');
  addTearDown(() => root.deleteSync(recursive: true));
  return root;
}

ProcessResult _validate(String path) => Process.runSync('timeout', [
  '30',
  'python3',
  'tool/check_translations.py',
  path,
]);

void main() {
  test('every installed dictionary matches the English contract', () {
    final result = _validate('lib/l10n');
    expect(result.exitCode, 0, reason: result.stderr as String);
  });

  test('reject broken translations before Flutter can fall back', () {
    final dir = _temporary().path;
    const source =
        '{n, plural, one{One} other{{n} things}} {who} {kind, select, star{Star} other{Planet}}';
    const valid =
        '{n, plural, one{Uno} many{{n} cosas} other{{n} cosas}} {who} {kind, select, star{Estrella} other{Planeta}}';
    File(
      '$dir/app_en.arb',
    ).writeAsStringSync(jsonEncode({'@@locale': 'en', 'label': source}));
    ProcessResult check(String entries) {
      File('$dir/app_es.arb').writeAsStringSync('{"@@locale":"es"$entries}');
      return _validate(dir);
    }

    for (final entries in [
      '',
      ',"label":" "',
      ',"label":"$valid","label":"$valid"',
      ',"label":"$valid","labelOld":"viejo"',
      ',"label":"$source"',
      ',"label":"$source","@label":{"description":"Invariant: "}',
      for (final broken in [
        valid.replaceFirst('{who}', '{whom}'),
        valid.replaceFirst('star{', 'estrella{'),
        valid.replaceFirst('one{Uno}', ''),
        valid.replaceFirst('many{', 'some{'),
        valid.replaceFirst('many{', '=99{'),
        valid.replaceFirst('many{', '=1{'),
        valid.replaceFirst('many{{n} cosas}', 'many{cosas}'),
        valid.replaceFirst('other{{n} cosas}', 'other{cosas}'),
        valid.replaceFirst('other{{n} cosas}', ''),
        valid.replaceFirst('one{Uno}', 'one{}'),
        valid.replaceFirst('plural,', 'select,'),
        valid.replaceFirst('{who}', '{who'),
      ])
        ',"label":"$broken"',
    ]) {
      final bad = check(entries);
      expect(bad.exitCode, isNonZero, reason: entries);
      expect(bad.stderr, allOf(contains('app_es.arb'), contains('label')));
    }
    expect(check(',"label":"$valid"').exitCode, 0);
    final inflected = valid.replaceFirst('one{Uno}', 'one{{n} cosa}');
    expect(check(',"label":"$inflected"').exitCode, 0);
    expect(
      check(
        ',"label":"$source","@label":{"description":"Invariant: Official name"}',
      ).exitCode,
      0,
    );
  });

  test('require escaped, balanced bidi isolates within each ICU branch', () {
    final dir = _temporary().path;
    File('$dir/app_en.arb').writeAsStringSync(
      '{"@@locale":"en","label":"{n, plural, one{One} other{{n} items}}"}',
    );
    ProcessResult check(String cases) {
      File(
        '$dir/app_es.arb',
      ).writeAsStringSync('{"@@locale":"es","label":"{n, plural, $cases}"}');
      return _validate(dir);
    }

    expect(check(r'one{Uno} other{\u2066{n}\u2069 cosas}').exitCode, 0);
    for (final invalid in [
      'one{Uno} other{\u2066{n}\u2069 cosas}', // raw controls in the ARB
      r'one{Uno} other{\u202e{n}\u202c cosas}',
      r'one{Uno} other{\u2069{n}\u2066 cosas}',
      r'one{\u2068Uno} other{{n}\u2069 cosas}',
    ]) {
      final result = check(invalid);
      expect(result.exitCode, isNonZero, reason: invalid);
      expect(result.stderr, contains('bidi'));
    }
  });

  test('variants inherit only absent messages from a complete parent', () {
    final dir = _temporary().path;
    void write(String tag, Map<String, Object> entries) {
      File(
        '$dir/app_$tag.arb',
      ).writeAsStringSync(jsonEncode({'@@locale': tag, ...entries}));
    }

    write('en', {'label': 'Language'});
    write('es', {'label': 'Idioma'});
    write('es_MX', {});
    expect(_validate(dir).exitCode, 0);

    write('es_MX', {'label': 'Lengua'});
    expect(_validate(dir).exitCode, 0);
    for (final invalid in [' ', 'Language', 'Idioma {extra}']) {
      write('es_MX', {'label': invalid});
      final bad = _validate(dir);
      expect(bad.exitCode, isNonZero, reason: invalid);
      expect(bad.stderr, contains('app_es_MX.arb: label:'));
    }

    write('es_MX', {});
    write('es', {});
    final missing = _validate(dir);
    expect(missing.exitCode, isNonZero);
    expect(
      missing.stderr,
      contains('app_es_MX.arb: label: missing translation'),
    );
  });

  test('require the singular only where the locale uses it', () {
    final dir = _temporary().path;
    void write(String locale, String cases) {
      File('$dir/app_$locale.arb').writeAsStringSync(
        jsonEncode({'@@locale': locale, 'result': '{n, plural, $cases}'}),
      );
    }

    write('en', 'one{One result} other{{n} results}');
    write('es', 'one{Un resultado} other{{n} resultados}');
    write('ja', 'other{{n}件}');
    expect(_validate(dir).exitCode, 0);
    write('de', 'other{{n} Ergebnisse}');
    final missing = _validate(dir);
    expect(missing.exitCode, isNonZero);
    expect(missing.stderr, contains('app_de.arb: result: missing plural one'));
    write('de', '=1{Ein Ergebnis} other{{n} Ergebnisse}');
    expect(_validate(dir).exitCode, 0);
  });

  test('generated dictionaries reach the picker without English fallback', () {
    final installed = supportedAppLocales.map((l) => l.toLanguageTag());
    expect(installed, containsAll(['en', 'es']));
    for (final file in Directory('lib/l10n').listSync()) {
      final match = RegExp(
        r'^app_(.+)\.arb$',
      ).firstMatch(file.uri.pathSegments.last);
      if (match == null) continue;
      final tag = match[1]!.replaceAll('_', '-');
      // gen-l10n also requires a base ARB for regional/script variants.
      expect(
        installed.any((l) => l == tag || l.startsWith('$tag-')),
        isTrue,
        reason: '$tag not activated in the picker',
      );
    }

    Map<String, dynamic> readArb(String tag) =>
        jsonDecode(File('lib/l10n/app_$tag.arb').readAsStringSync())
            as Map<String, dynamic>;

    for (final locale in supportedAppLocales) {
      final messages = lookupAppLocalizations(locale);
      expect(messages.localeName, locale.toString());
      expect(resolveAppLocale([locale], supportedAppLocales), locale);
      final arb = {
        if (locale.toString() != locale.languageCode)
          ...readArb(locale.languageCode),
        ...readArb(locale.toString()),
      };
      expect(
        messages.settingsLanguage,
        arb['settingsLanguage'],
        reason: '$locale: settingsLanguage',
      );
      expect(
        messages.semanticSectionHeader('X17', 27),
        contains('X17'),
        reason: '$locale: semanticSectionHeader',
      );
      expect(
        messages.viewerZoomPower('⁷'),
        contains('⁷'),
        reason: '$locale: viewerZoomPower',
      );
      expect(
        messages.viewerZoomSizeComparison('metre'),
        isNot(messages.viewerZoomSizeComparison('unknown')),
        reason: '$locale: viewerZoomSizeComparison',
      );
      for (final n in [0, 1, 2, 5, 11, 21, 101]) {
        final rendered = messages.catalogResultsCount(n);
        final unit = switch (locale.languageCode) {
          'en' => n == 1 ? 'result' : 'results',
          'es' => n == 1 ? 'resultado' : 'resultados',
          _ => null,
        };
        expect(
          rendered,
          unit == null ? isNotEmpty : '$n $unit',
          reason: '$locale: catalogResultsCount($n)',
        );
        expect(rendered, isNot(contains('{count}')));
        if (n > 2)
          expect(
            rendered,
            contains('$n'),
            reason: '$locale: catalogResultsCount($n)',
          );
      }
    }
  });
}
