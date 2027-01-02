import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/formulas/frm/frm_engine.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

/// The screen reads AppLocalizations, so the delegates are required. Supplying
/// the app's theme as well means these render what the app renders rather than
/// the default light Material one.
Widget _app({
  Locale locale = const Locale('en'),
  ThemeData? theme,
}) =>
    MaterialApp(
      theme: theme ?? AppTheme.dark,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const FrmFormulaScreen(),
    );

void _phone(WidgetTester tester) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(384, 832);
  tester.view.viewPadding = const FakeViewPadding(top: 49, bottom: 48);
  tester.view.padding = tester.view.viewPadding;
  addTearDown(tester.view.reset);
}

final _largeTargetsTheme = AppTheme.dark.copyWith(
  visualDensity: const VisualDensity(
    horizontal: VisualDensity.maximumDensity,
    vertical: VisualDensity.maximumDensity,
  ),
  materialTapTargetSize: MaterialTapTargetSize.padded,
  iconButtonTheme: const IconButtonThemeData(
    style: ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size.square(56)),
      tapTargetSize: MaterialTapTargetSize.padded,
    ),
  ),
);

/// Waits for the background isolate and image decode to settle. Call inside
/// [WidgetTester.runAsync] so real isolate messages can complete.
Future<void> _waitForImage(WidgetTester tester) async {
  for (var attempt = 0;
      attempt < 1500 &&
          (find.byType(RawImage).evaluate().isEmpty ||
              find.byType(CircularProgressIndicator).evaluate().isNotEmpty);
      attempt++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await tester.pump();
  }
  expect(find.byType(RawImage), findsOneWidget);
  expect(find.byType(CircularProgressIndicator), findsNothing);
}

Future<Uint8List> _imageBytes(WidgetTester tester) async {
  final image = tester.widget<RawImage>(find.byType(RawImage)).image!;
  final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  return data!.buffer.asUint8List();
}

const _juliaSource =
    'Julia {\n  z = pixel\n  c = (-0.8, 0.156)\n:\n  z = z*z + c\n}\n';

void main() {
  testWidgets('Formula Lab shows its controls', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      await _waitForImage(tester);

      expect(find.text('Formula Lab'), findsOneWidget);
      expect(find.text('Render'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.widgetWithText(ActionChip, 'Mandelbrot'), findsOneWidget);
      expect(find.widgetWithText(ActionChip, 'Julia'), findsOneWidget);
    });
  });

  testWidgets('opens with one rendered image without a tap', (tester) async {
    _phone(tester);
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      await _waitForImage(tester);

      expect(find.byType(RawImage), findsOneWidget);
      expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);
      expect(tester.takeException(), isNull);
    });
  });

  for (final largeTargets in const [false, true]) {
    testWidgets(
        'Render stays above the visible edge on a 384x832 phone '
        'with ${largeTargets ? 'large' : 'normal'} targets', (tester) async {
      _phone(tester);
      await tester.runAsync(() async {
        await tester.pumpWidget(_app(
          theme: largeTargets ? _largeTargetsTheme : AppTheme.dark,
        ));
        await tester.pump();

        final render = find.widgetWithText(FilledButton, 'Render');
        expect(render, findsOneWidget);
        final rect = tester.getRect(render);
        expect(rect.bottom, lessThanOrEqualTo(784));
        expect(render.hitTestable(), findsOneWidget);
        expect(
          Scrollable.of(tester.element(render)).position.pixels,
          0,
        );

        await _waitForImage(tester);
        expect(tester.getRect(render).bottom, lessThanOrEqualTo(784));
      });
    });
  }

  testWidgets('leaving while the first render runs keeps no image or error',
      (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 1200));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.byType(RawImage), findsNothing);
    });
  });

  testWidgets('tapping Julia during the first render shows Julia', (
    tester,
  ) async {
    _phone(tester);
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.tap(find.widgetWithText(ActionChip, 'Julia'));
      await _waitForImage(tester);

      final actual = await _imageBytes(tester);
      final expected = renderFrmImageBytes(const FrmRenderRequest(
        source: _juliaSource,
        panX: -0.5,
        panY: 0.0,
        zoom: 0.4,
        width: 320,
        height: 320,
        iterations: 160,
        bailout: 2.0,
      ));
      expect(listEquals(actual, expected), isTrue,
          reason: 'the final preview must be the Julia render');
    });
  });

  testWidgets('keeps the valid preview when evaluation fails', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      await _waitForImage(tester);

      await tester.ensureVisible(find.byType(TextField));
      await tester.enterText(
        find.byType(TextField),
        'Broken {\n  z=unknown\n:\n  z=z*z\n}\n',
      );
      await tester.ensureVisible(find.text('Render'));
      await tester.tap(find.text('Render'));
      for (var attempt = 0;
          attempt < 100 &&
              find.textContaining('Unknown var: unknown').evaluate().isEmpty;
          attempt++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }

      expect(find.textContaining('Unknown var: unknown'), findsOneWidget);
      expect(find.byType(RawImage), findsOneWidget);
    });
  });

  testWidgets('shows a parse error for an invalid formula', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(_app());
      await tester.pump();
      await _waitForImage(tester);

      // Invalid source: the parse runs on the main thread (before the isolate
      // render), so the error surfaces deterministically.
      await tester.ensureVisible(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'not a valid formula');
      await tester.ensureVisible(find.text('Render'));
      await tester.tap(find.text('Render'));
      await tester.pump();
      await tester.pump();

      expect(find.textContaining('Expected'), findsOneWidget);
    });
  });
}
