import 'dart:io';

import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/app/startup.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_filter.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/catalog_labels.dart';
import 'package:flutter_fractals/l10n/messages.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final tags =
      'en es pt-BR hi id ru de fr ja tr ar vi ko it pl th bn ur fil zh-Hant uk fa'
          .split(' ');
  test('picker and Apple bundles expose only the 22 public languages', () {
    expect(supportedAppLocales.map((l) => l.toLanguageTag()), tags);
    expect(
      AppLocalizations.supportedLocales.map((l) => l.toLanguageTag()),
      unorderedEquals([...tags, 'pt', 'zh']),
    );
    for (final platform in ['ios', 'macos']) {
      final result = Process.runSync('timeout', [
        '10',
        'python3',
        '-c',
        'import plistlib,sys; print(*plistlib.load(open(sys.argv[1], "rb"))["CFBundleLocalizations"])',
        '$platform/Runner/Info.plist',
      ]);
      expect(result.exitCode, 0, reason: '$platform: ${result.stderr}');
      expect(
        (result.stdout as String).trim().split(' '),
        unorderedEquals(tags),
      );
    }
  });

  test(
    'all registered delegates load and local and technical search agree',
    () async {
      final repo = CatalogRepository.fromRegistry(ModuleRegistry());
      final entry = repo.byCatalogId('core.sierpinski_triangle');
      for (final locale in supportedAppLocales) {
        final delegates = AppLocalizations.localizationsDelegates;
        expect(
          delegates.map((d) => d.type),
          unorderedEquals([
            AppLocalizations,
            MaterialLocalizations,
            WidgetsLocalizations,
            CupertinoLocalizations,
          ]),
        );
        for (final delegate in delegates) {
          expect(
            delegate.isSupported(locale),
            isTrue,
            reason: '$delegate: $locale',
          );
          final value = await delegate.load(locale);
          expect(value, isNotNull, reason: '$delegate: $locale');
          if (value is AppLocalizations)
            expect(value.localeName, locale.toString());
        }
        final l = lookupAppLocalizations(locale);
        for (final query in [
          entry.module.displayName(l),
          catalogCategory(l, entry.category),
          'Sierpiński Triangle',
          'core.sierpinski_triangle',
        ]) {
          expect(
            CatalogSearchQuery.fromText(query).matches(entry, l),
            isTrue,
            reason: '$locale: $query',
          );
        }
      }
    },
  );

  testWidgets('embedded widgets use the public fallback policy too', (
    tester,
  ) async {
    for (final (locale, expected) in const [
      (Locale('nl'), 'en'),
      (Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'), 'en'),
      (Locale('zh', 'TW'), 'zh_Hant'),
      (Locale('pt'), 'pt_BR'),
    ]) {
      await tester.pumpWidget(
        Localizations(
          locale: locale,
          delegates: const [DefaultWidgetsLocalizations.delegate],
          child: const SizedBox(),
        ),
      );
      expect(
        messagesOf(tester.element(find.byType(SizedBox))).localeName,
        expected,
      );
    }
  });

  testWidgets(
    'device list, saved override, restart and System use the public tags',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.fractalforge/deeplink'),
        (_) async => null,
      );
      final device = tester.platformDispatcher;
      addTearDown(device.clearLocalesTestValue);
      const hans = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
        countryCode: 'TW',
      );
      device.localesTestValue = const [hans, Locale('pt', 'PT'), Locale('es')];
      Future<void> launch() async {
        await tester.pumpWidget(const DeferredStartupApp());
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('homeSettingsButton')));
        await tester.pumpAndSettle();
      }

      AppLocalizations check(String tag) {
        final context = tester.element(find.byType(Scaffold).last);
        expect(Localizations.localeOf(context).toLanguageTag(), tag);
        expect(
          Directionality.of(context),
          ['ar', 'fa', 'ur'].contains(tag)
              ? TextDirection.rtl
              : TextDirection.ltr,
        );
        final l = AppLocalizations.of(context)!;
        expect(find.text(l.settingsLanguage), findsOneWidget);
        return l;
      }

      Future<void> choose(AppLocalizations l, String name) async {
        await tester.tap(find.text(l.settingsLanguage));
        await tester.pumpAndSettle();
        final tile = find.widgetWithText(ListTile, name);
        await tester.ensureVisible(tile);
        await tester.pumpAndSettle();
        await tester.tap(tile);
        await tester.pumpAndSettle();
      }

      await launch();
      await choose(check('pt-BR'), '繁體中文');
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(const SizedBox.shrink());
      await prefs.reload();
      expect(prefs.getString('app_locale'), 'zh-Hant');
      device.localesTestValue = const [Locale('ar', 'EG')];
      await launch();
      final traditional = check('zh-Hant');
      await choose(traditional, traditional.settingsLanguageSystem);
      check('ar');
      await prefs.reload();
      expect(prefs.containsKey('app_locale'), isFalse);
      for (final (preferences, tag) in const [
        ([Locale('ur')], 'ur'),
        ([Locale('fa')], 'fa'),
        ([Locale('zh', 'HK')], 'zh-Hant'),
        ([hans, Locale('es', 'MX')], 'es'),
        ([hans, Locale('zh')], 'en'),
      ]) {
        device.localesTestValue = preferences;
        await tester.pumpAndSettle();
        check(tag);
      }
    },
  );
}
