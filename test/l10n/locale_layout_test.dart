import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/app/startup.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/features/onboarding/splash_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../a11y/semantics/interactive_name_audit.dart' show semanticsRoot;
import '../helpers/localized_material_app.dart';
import '../helpers/overflow_guard.dart';
import '../helpers/ui_overlay_capture_harness.dart'
    show loadOverlayCaptureFonts;

final _output = Platform.environment['LOCALE_EVIDENCE'];

void _visible(WidgetTester tester, Finder finder) {
  final rect = tester.getRect(finder);
  final viewport =
      Offset.zero & (tester.view.physicalSize / tester.view.devicePixelRatio);
  final box = tester.renderObject<RenderBox>(finder);
  var visible = viewport;
  for (RenderObject child = box; child.parent != null; child = child.parent!) {
    final parent = child.parent!;
    final clip = parent.describeApproximatePaintClip(child);
    if (clip != null) {
      visible = visible.intersect(
        MatrixUtils.transformRect(parent.getTransformTo(null), clip),
      );
    }
  }
  if (rect.isEmpty ||
      !visible.inflate(.1).contains(rect.topLeft) ||
      !visible.inflate(.1).contains(rect.bottomRight)) {
    fail('$finder clipped: $rect outside $visible (${box.constraints})');
  }
  if (box is RenderParagraph &&
      (box.didExceedMaxLines ||
          (!box.softWrap &&
              box.getMaxIntrinsicWidth(double.infinity) >
                  box.size.width + .1) ||
          box.getMaxIntrinsicHeight(box.size.width) > box.size.height + .1)) {
    fail('Clipped $finder: ${box.constraints} -> ${box.size}');
  }
}

void _action(WidgetTester tester, Finder finder, String label) {
  _visible(tester, finder);
  expect(finder.hitTestable(), findsOneWidget, reason: 'Blocked $label');
  final node = tester.getSemantics(finder);
  expect(node.label, contains(label));
  expect(
    node.getSemanticsData().hasAction(ui.SemanticsAction.tap),
    isTrue,
    reason: 'No tap action for $label',
  );
}

Future<void> _capture(WidgetTester tester, GlobalKey key, String name) async {
  if (_output == null) return;
  final boundary =
      key.currentContext!.findRenderObject() as RenderRepaintBoundary;
  final root = semanticsRoot(tester);
  File('$_output/$name.txt').writeAsStringSync(root.toStringDeep());
  await tester.runAsync(() async {
    final image = await boundary.toImage().timeout(const Duration(seconds: 10));
    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$_output/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    } finally {
      image.dispose();
    }
  });
}

// Compare ink, not advance width: real CJK glyphs can also be one em wide.
Future<Uint8List> _ink(String sample, String family) async {
  final recorder = ui.PictureRecorder();
  final painter = TextPainter(
    text: TextSpan(
      text: sample,
      style: TextStyle(fontFamily: family, fontSize: 24),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  painter.paint(Canvas(recorder), const Offset(0, 8));
  painter.dispose();
  final picture = recorder.endRecording();
  final image = await picture.toImage(512, 64);
  picture.dispose();
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}

// Flutter keeps the first matching face for an alias for this entire process.
// Select a face for the picker before registering Roboto, not after it.
String? _scriptFont(String characters) {
  final charset = characters.runes
      .toSet()
      .map((r) => r.toRadixString(16))
      .join(' ');
  List<String> fonts(String command) {
    // flutter_tester supplies an isolated fontconfig file. Query host fonts
    // without changing the engine's own configuration.
    final result = Process.runSync('timeout', [
      '10',
      'env',
      '-u',
      'FONTCONFIG_FILE',
      command,
      '-f',
      '%{file}\n',
      ':charset=$charset',
    ]);
    return result.exitCode == 0
        ? (result.stdout as String)
              .split('\n')
              .where((f) => f.isNotEmpty)
              .toList()
        : [];
  }

  // fc-match alone can return a fallback missing the requested characters.
  final files = fonts('fc-list');
  final preferred = fonts('fc-match').firstOrNull;
  return files.contains(preferred) ? preferred : files.firstOrNull;
}

Future<void> _settleFormulaRender(WidgetTester tester) async {
  await tester.pump();
  await tester.runAsync(() async {
    for (var attempt = 0;
        attempt < 1500 &&
            (find.byType(RawImage).evaluate().isEmpty ||
                find.byType(CircularProgressIndicator).evaluate().isNotEmpty);
        attempt++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await tester.pump();
    }
  });
  await tester.pump();
  expect(find.byType(RawImage), findsOneWidget);
  expect(find.byType(CircularProgressIndicator), findsNothing);
}

bool _loaded = false;
Future<void> _fonts(WidgetTester tester) async {
  final labels = {
    for (final locale in supportedAppLocales)
      locale.toLanguageTag(): nativeLanguageNames[locale]!,
  };
  final characters = labels.values.join();
  final needsScript = characters.runes.any((r) => r > 0x024f);
  final font = needsScript ? _scriptFont(characters) : null;
  if (font == null) {
    await loadOverlayCaptureFonts(tester);
  } else {
    final bytes = ByteData.sublistView(File(font).readAsBytesSync());
    await tester.runAsync(() async {
      for (final family in [
        'Roboto',
        AppTypography.bodyFont,
        AppTypography.titleFont,
        AppTypography.monoFont,
        'monospace',
      ]) {
        await (FontLoader(family)..addFont(Future.value(bytes))).load();
      }
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
    });
  }
  for (final entry in labels.entries) {
    final tag = entry.key;
    final sample = entry.value;
    var report = font ?? 'SDK Roboto';
    if (font == null && sample.runes.any((r) => r > 0x024f)) {
      report =
          'NO SCRIPT FONT: install fontconfig and a face covering $characters; layout only, no glyph evidence';
    } else {
      final ink = await tester.runAsync(
        () => _ink(sample, AppTypography.bodyFont),
      );
      final fallback = await tester.runAsync(() => _ink(sample, 'Ahem'));
      expect(ink, isNotNull);
      expect(
        ink,
        isNot(equals(fallback)),
        reason: '$tag: $report rendered like Ahem; check the font installation',
      );
      if (_output != null)
        File('$_output/$tag-font.png').writeAsBytesSync(ink!);
    }
    debugPrint('$tag test font: $report');
    if (_output != null)
      File('$_output/$tag-font.txt').writeAsStringSync(report);
  }
  _loaded = true;
}

void main() {
  testWidgets('guard rejects ellipsis and a covered action', (tester) async {
    await tester.pumpWidget(
      localizedMaterialApp(
        home: Stack(
          children: [
            const SizedBox(
              width: 20,
              child: Text(
                'Essential copy',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(
              width: 20,
              child: Text('Unwrapped copy', softWrap: false),
            ),
            const Center(
              child: ClipRect(
                child: SizedBox(
                  width: 40,
                  child: OverflowBox(
                    maxWidth: 300,
                    child: Text('Outside clip'),
                  ),
                ),
              ),
            ),
            Center(
              child: FilledButton(onPressed: () {}, child: const Text('Save')),
            ),
            const Positioned.fill(child: ModalBarrier(dismissible: false)),
          ],
        ),
      ),
    );
    expect(
      () => _visible(tester, find.text('Essential copy')),
      throwsA(isA<TestFailure>()),
    );
    expect(
      () => _visible(tester, find.text('Unwrapped copy')),
      throwsA(isA<TestFailure>()),
    );
    expect(
      () => _visible(tester, find.text('Outside clip')),
      throwsA(isA<TestFailure>()),
    );
    expect(
      () => _action(tester, find.text('Save'), 'Save'),
      throwsA(isA<TestFailure>()),
    );
  });

  for (final locale in supportedAppLocales) {
    final tag = locale.toLanguageTag();
    final l = lookupAppLocalizations(locale);
    for (final (size, scale) in const [
      (Size(360, 800), 1.0),
      (Size(360, 800), 2.0),
      (Size(1024, 768), 1.0),
    ]) {
      final id =
          '$tag-${size.width.toInt()}x${size.height.toInt()}-${scale.toInt()}x';
      testWidgets(id, (tester) async {
        if (!_loaded) await _fonts(tester);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        tester.platformDispatcher.localesTestValue = [locale];
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearLocalesTestValue);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        SharedPreferences.setMockInitialValues({
          'accessibility_reduced_motion': true,
        });
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('com.fractalforge/deeplink'),
          (_) async => null,
        );
        final key = GlobalKey();
        Finder byKey(String name) => find.byKey(Key(name));
        Future<void> screen(String name, Finder anchor) async {
          debugPrint('$id / $name');
          final context = tester.element(anchor);
          expect(Localizations.localeOf(context), locale);
          expect(AppLocalizations.of(context)!.localeName, locale.toString());
          expect(
            Directionality.of(context),
            ['ar', 'fa', 'ur'].contains(locale.languageCode)
                ? TextDirection.rtl
                : TextDirection.ltr,
          );
          expect(
            MediaQuery.textScalerOf(
              tester.element(find.byType(Scaffold).first),
            ).scale(10),
            10 * scale,
          );
          await _capture(tester, key, '$id-$name');
          _visible(tester, anchor);
        }

        Future<void> tap(Finder action, String label, {Finder? caption}) async {
          await tester.ensureVisible(action);
          await tester.pumpAndSettle();
          _action(tester, action, label);
          if (caption != null) _visible(tester, caption);
          await tester.tap(action);
          await tester.pumpAndSettle();
        }

        await expectNoOverflow(() async {
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: localizedMaterialApp(
                locale: locale,
                home: Scaffold(body: FractalSplashScreen(onFinished: () {})),
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await screen('splash', find.text('FRACTAL FORGE'));
          expect(
            find.bySemanticsLabel(
              RegExp(RegExp.escape(l.semanticSplashScreen)),
            ),
            findsOneWidget,
          );
          await tester.pump(const Duration(seconds: 3));
          final first = Completer<Widget>();
          var attempts = 0;
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: DeferredStartupApp(
                fullAppLoader: () => ++attempts == 1
                    ? first.future
                    : Future.value(const DeferredStartupApp()),
              ),
            ),
          );
          await screen('launch', find.text(l.startupLoading));
          first.completeError(StateError('test startup failure'));
          await tester.pump();
          expect(tester.takeException(), isA<StateError>());
          await tester.pumpAndSettle();
          await screen('error', find.text(l.startupRecovery));
          _visible(tester, find.text(l.startupFailed));
          await tap(find.text(l.actionRetry), l.actionRetry);
          final settings = byKey('homeSettingsButton');
          await screen('explore', settings);
          _visible(tester, find.text(l.appTitle));
          _visible(tester, find.text(l.tabExplore));
          _visible(tester, find.text(l.catalogStartHere));
          _action(
            tester,
            byKey('catalogSearchToggleButton'),
            l.catalogSearchHint,
          );
          await tap(settings, l.tabSettings);
          await screen('settings', find.text(l.tabSettings));
          await tap(find.text(l.settingsLanguage), l.settingsLanguage);
          final native = nativeLanguageNames[locale]!;
          final choice = find.widgetWithText(ListTile, native);
          await tester.ensureVisible(choice);
          await tester.pumpAndSettle();
          await screen('picker', choice);
          await tap(
            choice,
            native,
            caption: find.descendant(of: choice, matching: find.text(native)),
          );
          expect(
            (await SharedPreferences.getInstance()).getString('app_locale'),
            tag,
          );
          expect(find.byType(SimpleDialog), findsNothing);
          // A picker override must survive a device locale change. Otherwise
          // following the system could look like a successful selection.
          tester.platformDispatcher.localesTestValue = [
            locale.languageCode == 'en'
                ? const Locale('es')
                : const Locale('en'),
          ];
          await tester.pumpAndSettle();
          await screen('selected', find.text(l.settingsLanguage));
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          final card = byKey('catalogStartHereCard_core.mandelbrot');
          await tap(
            card,
            l.moduleMandelbrot,
            caption: find.descendant(
              of: card,
              matching: find.text(l.moduleMandelbrot),
            ),
          );
          final fullscreen = byKey('viewerFullscreenButton');
          await tester.ensureVisible(fullscreen);
          await tester.pumpAndSettle();
          await screen('viewer', fullscreen);
          await tap(
              byKey('viewerSaveShareButton'), l.tooltipQuickSaveWithOptions);
          await screen('share', find.text(l.shareViewLinkCopy));
          final save = byKey('exportSaveButton');
          await screen('save', save);
          _action(tester, save, l.buttonSave);
          _action(tester, byKey('exportShareButton'), l.actionShare);
          // Cover the real draft without writing an image during a locale audit.
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: localizedMaterialApp(
                locale: locale,
                theme: AppTheme.dark,
                home: const FrmFormulaScreen(),
              ),
            ),
          );
          await _settleFormulaRender(tester);
          final help = find.text(l.frmSyntaxHelp);
          final scroll = Scrollable.of(tester.element(help)).position;
          await tester.drag(
            find.byType(SingleChildScrollView),
            Offset(0, -size.height),
          );
          await tester.pumpAndSettle();
          expect(scroll.pixels, greaterThan(0));
          await tester.ensureVisible(help);
          await tester.pumpAndSettle();
          await screen('help', help);
          final field = find.byType(TextField);
          await tester.ensureVisible(field);
          await tester.pumpAndSettle();
          final source = tester.semantics
              .simulatedAccessibilityTraversal()
              .singleWhere((node) => node.flagsCollection.isTextField)
              .getSemanticsData();
          expect(source.textDirection, TextDirection.ltr);
          expect(source.label, contains(l.frmFormulaFieldLabel));
          expect(source.value, contains('z = z*z + c'));
          await tester.enterText(field, '!');
          await tap(find.text(l.frmRender), l.frmRender);
          final error = find.text(l.frmSyntaxError(1));
          await tester.ensureVisible(error);
          await tester.pumpAndSettle();
          await screen('formula-error', error);
          await tester.pumpWidget(const SizedBox.shrink());
        }, reason: id);
      });
    }
  }
}
