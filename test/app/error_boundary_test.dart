import 'package:flutter/material.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/widgets/error_boundary.dart';
import 'package:flutter_fractals/core/services/diagnostics/crash_reporter.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  setUpAll(() {
    // Initialize crash reporter for tests
    CrashReporter.install(maxEvents: 10);
  });

  tearDown(() {
    // Clear recorded events after each test
    CrashReporter.instance.clear();
  });

  group('ErrorBoundary', () {
    testWidgets('renders child when no error occurs', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ErrorBoundary(
              child: Text('Hello World'),
            ),
          ),
        ),
      );

      expect(find.text('Hello World'), findsOneWidget);
    });

  });

  group('ErrorBoundaryConfig', () {
    test('has correct defaults', () {
      const config = ErrorBoundaryConfig();

      expect(config.showRetry, isTrue);
      expect(config.showDetails, isTrue);
      expect(config.severity, ErrorSeverity.error);
      expect(config.title, isNull);
      expect(config.message, isNull);
      expect(config.icon, isNull);
      expect(config.actions, isNull);
    });

    test('shader config has correct values', () {
      const config = ErrorBoundaryConfig.shader;

      expect(config.localizedTitle(en), 'Shader Error');
      expect(config.showRetry, isTrue);
      expect(config.severity, ErrorSeverity.error);
      expect(config.icon, Icons.memory_rounded);
    });

    test('network config has correct values', () {
      const config = ErrorBoundaryConfig.network;

      expect(config.localizedTitle(en), 'Connection Error');
      expect(config.showRetry, isTrue);
      expect(config.showDetails, isFalse);
      expect(config.severity, ErrorSeverity.warning);
      expect(config.icon, Icons.wifi_off_rounded);
    });

    test('critical config has correct values', () {
      const config = ErrorBoundaryConfig.critical;

      expect(config.localizedTitle(en), 'Something Went Wrong');
      expect(config.showRetry, isFalse);
      expect(config.showDetails, isTrue);
      expect(config.severity, ErrorSeverity.critical);
      expect(config.icon, Icons.error_outline_rounded);
    });
  });

  group('ErrorAction', () {
    test('creates action with required parameters', () {
      var pressed = false;
      final action = ErrorAction(
        label: 'Test Action',
        onPressed: () => pressed = true,
      );

      expect(action.label, 'Test Action');
      expect(action.isPrimary, isFalse);
      expect(action.icon, isNull);

      action.onPressed();
      expect(pressed, isTrue);
    });

    test('creates primary action with icon', () {
      final action = ErrorAction(
        label: 'Primary',
        icon: Icons.check,
        isPrimary: true,
        onPressed: () {},
      );

      expect(action.label, 'Primary');
      expect(action.isPrimary, isTrue);
      expect(action.icon, Icons.check);
    });
  });

  group('ErrorSeverity', () {
    test('has all expected values', () {
      expect(ErrorSeverity.values, hasLength(3));
      expect(ErrorSeverity.values, contains(ErrorSeverity.warning));
      expect(ErrorSeverity.values, contains(ErrorSeverity.error));
      expect(ErrorSeverity.values, contains(ErrorSeverity.critical));
    });
  });

  group('ShaderErrorBoundary', () {
    testWidgets('renders child when no shader error occurs', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShaderErrorBoundary(
              child: Text('Shader Content'),
            ),
          ),
        ),
      );

      expect(find.text('Shader Content'), findsOneWidget);
    });

    for (final language in ['en', 'es']) {
      testWidgets('$language: shader recovery keeps diagnostics out of the UI',
          (tester) async {
        final locale = Locale(language);
        final l10n = lookupAppLocalizations(locale);
        await tester.pumpWidget(MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          // English also covers embedding the boundary in a plain MaterialApp.
          localizationsDelegates: language == 'en'
              ? null
              : AppLocalizations.localizationsDelegates,
          home: const Scaffold(
            body: ShaderErrorBoundary(maxRetries: 2, child: Text('Preview')),
          ),
        ));

        Future<void> reportFailure() async {
          final boundary =
              tester.widget<ErrorBoundary>(find.byType(ErrorBoundary));
          boundary.onError!(StateError('private shader diagnostic'), null);
          await tester.pumpAndSettle();
          expect(find.bySemanticsLabel(RegExp('private shader diagnostic')),
              findsNothing);
          expect(find.textContaining('private shader diagnostic'), findsNothing);
          expect(find.byType(SelectableText), findsNothing);
        }

        await reportFailure();
        expect(find.text(l10n.errorShaderAttempt(1, 2)), findsOneWidget);
        await tester.tap(find.text(l10n.actionRetry));
        await tester.pump();
        expect(find.text('Preview'), findsOneWidget);
        await reportFailure();
        expect(find.text(l10n.errorShaderPermanent), findsOneWidget);
        expect(find.text(l10n.errorShaderIncompatible), findsOneWidget);
        expect(find.text(l10n.actionRetry), findsNothing);
      });
    }

    testWidgets('accepts custom fallback widget', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShaderErrorBoundary(
              fallback: const Text('Custom Fallback'),
              child: const Text('Normal Content'),
            ),
          ),
        ),
      );

      expect(find.text('Normal Content'), findsOneWidget);
      expect(find.text('Custom Fallback'), findsNothing);
    });
  });

  group('ErrorBoundaryExtension', () {
    testWidgets('withErrorBoundary wraps widget', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: const Text('Test').withErrorBoundary(),
          ),
        ),
      );

      expect(find.text('Test'), findsOneWidget);
      expect(find.byType(ErrorBoundary), findsOneWidget);
    });

    testWidgets('withShaderErrorBoundary wraps widget', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: const Text('Test').withShaderErrorBoundary(),
          ),
        ),
      );

      expect(find.text('Test'), findsOneWidget);
      expect(find.byType(ShaderErrorBoundary), findsOneWidget);
    });

  });
}
