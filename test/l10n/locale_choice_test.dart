import 'dart:async';
import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/app/startup.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/settings/settings_screen.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

const _links = MethodChannel('com.fractalforge/deeplink');

class _LocaleStore extends InMemorySharedPreferencesStore {
  _LocaleStore({String? saved})
    : super.withData({if (saved != null) 'flutter.app_locale': saved});

  final started = Completer<void>();
  final release = Completer<bool>();
  final writes = <Object>[];

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (key == 'flutter.app_locale') {
      writes.add(value);
      if (value == 'en') throw StateError('storage unavailable');
      if (writes.length == 1) {
        started.complete();
        if (!await release.future) return false;
      }
    }
    return super.setValue(valueType, key, value);
  }
}

const english = Locale('en');
const spanish = Locale('es');
const brazil = Locale('pt', 'BR');
const traditional = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
const approved = [
  english,
  spanish,
  brazil,
  Locale('hi'),
  Locale('id'),
  Locale('ru'),
  Locale('de'),
  Locale('fr'),
  Locale('ja'),
  Locale('tr'),
  Locale('ar'),
  Locale('vi'),
  Locale('ko'),
  Locale('it'),
  Locale('pl'),
  Locale('th'),
  Locale('bn'),
  Locale('ur'),
  Locale('fil'),
  traditional,
  Locale('uk'),
  Locale('fa'),
];

void main() {
  test('matches the first available language, not the first exact match', () {
    for (final locale in approved) {
      expect(
        resolveAppLocale([const Locale('xx'), locale, spanish], approved),
        locale,
      );
    }
    expect(
      resolveAppLocale(const [Locale('es', 'MX'), english], approved),
      spanish,
    );
    expect(
      resolveAppLocale(
        const [Locale('de'), brazil, traditional, spanish],
        const [english, spanish, Locale('pt'), Locale('zh')],
      ),
      spanish,
    );
    expect(
      resolveAppLocale(const [Locale('xx'), Locale('nl')], approved),
      english,
    );
    expect(resolveAppLocale([], approved.reversed), english);
    expect(
      resolveAppLocale(const [Locale('in')], approved),
      const Locale('id'),
    );
    expect(
      resolveAppLocale(const [Locale('tl')], approved),
      const Locale('fil'),
    );
    for (final region in [null, 'PT', 'BR', 'AO']) {
      expect(resolveAppLocale([Locale('pt', region)], approved), brazil);
    }
  });

  test(
    'Chinese respects explicit script and never infers Hant from bare zh or CN',
    () {
      const available = [...approved, Locale('zh'), Locale('pt')];
      for (final region in [null, 'TW', 'HK', 'MO', 'CN', 'SG']) {
        for (final script in [null, 'Hant', 'Hans', 'Latn']) {
          final locale = Locale.fromSubtags(
            languageCode: 'zh',
            scriptCode: script,
            countryCode: region,
          );
          final hant =
              script == 'Hant' ||
              (script == null && ['TW', 'HK', 'MO'].contains(region));
          expect(
            resolveAppLocale([locale, spanish], available),
            hant ? traditional : spanish,
            reason: locale.toString(),
          );
        }
      }
    },
  );

  test('only generated approved locales appear in the picker', () {
    expect(
      supportedAppLocales,
      approved.where(AppLocalizations.supportedLocales.contains),
    );
    expect(supportedAppLocales.toSet().length, supportedAppLocales.length);
    expect(nativeLanguageNames.keys, approved);
    expect(nativeLanguageNames.values.toSet(), hasLength(22));
    expect(nativeLanguageNames[brazil], 'Português (Brasil)');
    expect(nativeLanguageNames[const Locale('fil')], 'Filipino');
    expect(nativeLanguageNames[traditional], '繁體中文');
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => SharedPreferences.setMockInitialValues({}));

  test('only exact installed tags are saved overrides', () async {
    for (final value in [
      null,
      10,
      '',
      'xx',
      'es_MX',
      'es-invalid',
      'pt',
      'zh',
    ]) {
      SharedPreferences.setMockInitialValues({
        if (value != null) 'app_locale': value,
      });
      final preference = LocalePreference(
        await SharedPreferences.getInstance(),
      );
      expect(preference.choice, isNull, reason: '$value');
      preference.dispose();
    }
    for (final locale in supportedAppLocales) {
      SharedPreferences.setMockInitialValues({
        'app_locale': locale.toLanguageTag(),
      });
      final preference = LocalePreference(
        await SharedPreferences.getInstance(),
      );
      expect(preference.choice, locale);
      preference.dispose();
    }
  });

  test(
    'rapid choices commit in order, roll back to the last success and survive restart',
    () async {
      final store = _LocaleStore();
      SharedPreferencesStorePlatform.instance = store;
      final prefs = await SharedPreferences.getInstance();
      final preference = LocalePreference(prefs);
      addTearDown(preference.dispose);
      final changes = <Locale?>[];
      preference.addListener(() => changes.add(preference.choice));
      final first = preference.select(spanish);
      final last = preference.select(english);
      preference.select(english);
      await store.started.future;
      expect(changes, [spanish, english]);
      expect(store.writes, ['es']);
      store.release.complete(true);
      expect(await first, isTrue);
      expect(await last, isFalse);
      expect(changes, [spanish, english, spanish]);
      expect(prefs.get('app_locale'), 'es');
      await prefs.reload();
      final restored = LocalePreference(prefs);
      addTearDown(restored.dispose);
      expect(restored.choice, spanish);
      expect(await restored.select(null), isTrue);
      expect(prefs.containsKey('app_locale'), isFalse);
    },
  );

  test(
    'a stale failure cannot replace a newer choice or notify after disposal',
    () async {
      final store = _LocaleStore();
      SharedPreferencesStorePlatform.instance = store;
      final prefs = await SharedPreferences.getInstance();
      final preference = LocalePreference(prefs);
      final changes = <Locale?>[];
      preference.addListener(() => changes.add(preference.choice));
      final first = preference.select(spanish);
      await store.started.future;
      final next = preference.select(english);
      store.release.complete(false);
      await first;
      expect(preference.choice, english);
      preference.dispose();
      await next;
      expect(changes, [spanish, english]);
      expect(prefs.containsKey('app_locale'), isFalse);
    },
  );

  testWidgets(
    'both shells use the first preferences read, ignoring a timed-out read',
    (tester) async {
      final dispatcher = tester.binding.platformDispatcher;
      dispatcher.localesTestValue = const [
        Locale('xx'),
        Locale('es', 'MX'),
        english,
      ];
      addTearDown(dispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({'app_locale': 'es'});
      final stale = await SharedPreferences.getInstance();
      SharedPreferences.setMockInitialValues({'app_locale': 'en'});
      final current = await SharedPreferences.getInstance();
      // Other stores may obtain a different instance. Don't read that for locale.
      SharedPreferences.setMockInitialValues({});
      final delayed = Completer<SharedPreferences>();
      final link = Completer<String?>();
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        _links,
        (_) => link.future,
      );
      var reads = 0;
      await tester.pumpWidget(
        DeferredStartupApp(
          startupTimeout: const Duration(seconds: 1),
          getPreferences: () =>
              ++reads == 1 ? delayed.future : Future.value(current),
        ),
      );
      Locale shellLocale() =>
          Localizations.localeOf(tester.element(find.byType(Scaffold).first));
      expect(shellLocale(), spanish);
      final previous = FlutterError.onError;
      final errors = <FlutterErrorDetails>[];
      FlutterError.onError = errors.add;
      try {
        await tester.pump(const Duration(seconds: 1));
      } finally {
        FlutterError.onError = previous;
      }
      expect(errors.single.exception, isA<TimeoutException>());
      expect(find.text('Error de inicio'), findsOneWidget);
      await tester.tap(find.text('Reintentar'));
      await tester.pump();
      await tester.pump();
      expect(shellLocale(), english);
      link.complete(null);
      await tester.pumpAndSettle();
      delayed.complete(stale);
      await tester.pumpAndSettle();
      expect(reads, 2);
      expect(shellLocale(), english);
      expect(find.byTooltip('Settings'), findsOneWidget);
    },
  );

  testWidgets('switch language on an open view, restart, then follow System', (
    tester,
  ) async {
    final dispatcher = tester.binding.platformDispatcher;
    dispatcher.localesTestValue = const [Locale('xx'), Locale('en', 'GB')];
    addTearDown(dispatcher.clearLocalesTestValue);
    var requests = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _links,
      (_) async =>
          ++requests == 1 ? 'fractalforge://view?type=julia&zoom=7' : null,
    );
    await tester.pumpWidget(const DeferredStartupApp());
    await tester.pumpAndSettle();
    final viewer = find.byType(FractalViewerScreen, skipOffstage: false);
    final viewContext = tester.element(viewer);
    final controller = viewContext.read<FractalController>();
    final history = viewContext.read<HistoryProvider>();
    history.recordLocation(
      moduleId: controller.module.id,
      view: controller.view,
      params: controller.params,
      immediate: true,
    );
    final entries = history.history;
    expect(entries, isNotEmpty);
    final view = controller.view;
    expect(view.zoom, 7);
    Navigator.of(
      viewContext,
    ).push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
    await tester.pumpAndSettle();
    final settings = find.byType(SettingsScreen);
    final route = ModalRoute.of(tester.element(settings));
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    final options = find.descendant(
      of: find.byType(SimpleDialog),
      matching: find.byType(ListTile),
    );
    expect(
      tester
          .widgetList<ListTile>(options)
          .map((tile) => (tile.title as Text).data),
      [
        'System',
        for (final locale in supportedAppLocales) nativeLanguageNames[locale],
      ],
    );
    expect(
      tester
          .getSemantics(find.widgetWithText(ListTile, 'System'))
          .flagsCollection
          .isSelected,
      Tristate.isTrue,
    );
    final arabic = find.widgetWithText(ListTile, 'العربية');
    await tester.ensureVisible(arabic);
    await tester.pumpAndSettle();
    await tester.tap(arabic);
    await tester.pumpAndSettle();
    expect(Directionality.of(tester.element(settings)), TextDirection.rtl);
    expect(ModalRoute.of(tester.element(settings)), same(route));
    expect(tester.element(viewer).read<FractalController>(), same(controller));
    expect(controller.view.zoom, view.zoom);
    expect(history.history, entries);
    await tester.tap(find.text('اللغة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    expect(Directionality.of(tester.element(settings)), TextDirection.ltr);
    expect(find.text('Ajustes'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Idioma.*Español', dotAll: true)),
      findsOneWidget,
    );
    dispatcher.localesTestValue = const [Locale('es', 'MX')];
    await tester.pumpAndSettle();
    dispatcher.localesTestValue = const [english];
    await tester.pumpAndSettle();
    expect(find.text('Idioma'), findsOneWidget);
    expect(ModalRoute.of(tester.element(settings)), same(route));
    expect(route!.isCurrent, isTrue);
    expect(tester.element(viewer).read<FractalController>(), same(controller));
    expect(controller.view.pan, view.pan);
    expect(controller.view.zoom, view.zoom);
    expect(controller.view.rotation, view.rotation);
    expect(controller.module.id, 'julia');
    expect(tester.element(viewer).read<HistoryProvider>(), same(history));
    expect(history.history, entries);
    expect(requests, 1);
    await tester.pumpWidget(const SizedBox.shrink());
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    expect(prefs.get('app_locale'), 'es');
    await tester.pumpWidget(const DeferredStartupApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('homeSettingsButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Idioma'));
    await tester.pumpAndSettle();
    expect(
      tester
          .getSemantics(find.widgetWithText(ListTile, 'Español'))
          .flagsCollection
          .isSelected,
      Tristate.isTrue,
    );
    await tester.tap(find.text('Sistema'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    await prefs.reload();
    expect(prefs.containsKey('app_locale'), isFalse);
    dispatcher.localesTestValue = const [
      Locale('xx'),
      Locale('es', 'AR'),
      english,
    ];
    await tester.pumpAndSettle();
    expect(find.text('Idioma'), findsOneWidget);
    expect(find.text('Sistema'), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('a delayed save error is still visible after leaving Settings', (
    tester,
  ) async {
    final dispatcher = tester.binding.platformDispatcher;
    dispatcher.localesTestValue = const [english];
    addTearDown(dispatcher.clearLocalesTestValue);
    final store = _LocaleStore();
    SharedPreferencesStorePlatform.instance = store;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _links,
      (_) async => null,
    );
    await tester.pumpWidget(const DeferredStartupApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('homeSettingsButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    expect(store.writes, ['es']);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsNothing);
    store.release.complete(false);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Settings'), findsOneWidget);
    expect(
      find.text('Could not save the language. Try again.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'failed write restores Spanish and reports the error in Spanish',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      SharedPreferencesStorePlatform.instance = _LocaleStore(saved: 'es');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        _links,
        (_) async => null,
      );
      expect((await SharedPreferences.getInstance()).get('app_locale'), 'es');
      await tester.pumpWidget(const DeferredStartupApp());
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('homeSettingsButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Idioma'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Español'), findsOneWidget);
      expect(
        find.text('No se pudo guardar el idioma. Inténtalo de nuevo.'),
        findsOneWidget,
      );
    },
  );
}
