import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/app/startup.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/batch_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/widgets/error_boundary.dart';
import 'package:flutter_fractals/features/export/batch_export_dialog.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/features/fourier/widgets/fourier_view_layout.dart';
import 'package:flutter_fractals/features/onboarding/splash_screen.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/shaders/shader_error_policy.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_session.dart';
import 'package:flutter_fractals/features/viewer/rendering/cpu_fallback_pane.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _UnavailableFolder extends ExportService {
  @override
  Future<bool> chooseLinuxExportDirectory() async =>
      throw UnsupportedError('private diagnostic');
}

void main() {
  for (final language in ['es', 'en']) {
    final locale = Locale(language);
    final es = language == 'es';
    final l10n = lookupAppLocalizations(locale);

    Widget app(Widget child) => MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

    testWidgets('$language: device language through failure, retry and Mix', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = [locale];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({
        'accessibility_reduced_motion': true,
      });
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.fractalforge/deeplink'),
        (_) async => null,
      );
      final first = Completer<Widget>();
      var attempts = 0;
      await tester.pumpWidget(
        DeferredStartupApp(
          fullAppLoader: () => ++attempts == 1
              ? first.future
              : Future.value(const DeferredStartupApp()),
        ),
      );
      expect(find.text(es ? 'Cargando...' : 'Loading...'), findsOneWidget);
      first.completeError(StateError('private diagnostic'));
      await tester.pump();
      expect(tester.takeException(), isA<StateError>());
      expect(
        find.text(es ? 'Error de inicio' : 'Startup failed'),
        findsOneWidget,
      );
      expect(
        find.textContaining(es ? 'Vuelve a intentarlo' : 'Try again'),
        findsOneWidget,
      );
      expect(find.textContaining('SAFE_MODE=1'), findsOneWidget);
      expect(find.textContaining('private diagnostic'), findsNothing);
      expect(find.bySemanticsLabel(l10n.actionRetry), findsOneWidget);
      await tester.tap(find.text(l10n.actionRetry));
      await tester.pumpAndSettle();
      expect(attempts, 2);
      final settings = find.byKey(const Key('homeSettingsButton'));
      expect(tester.getSemantics(settings).label, contains(l10n.tabSettings));
      await tester.tap(settings);
      await tester.pumpAndSettle();
      expect(find.text(l10n.settingsAccessibilitySubtitle), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const Key('catalogStartHereCard_core.mandelbrot')),
      );
      await tester.pumpAndSettle();
      final mix = find.byKey(const Key('viewerRandomFractalFab'));
      expect(
        tester.getSemantics(mix).label,
        contains(l10n.tooltipRandomFractal),
      );
      await tester.tap(mix);
      await tester.pump();
      expect(
        tester.takeAnnouncements(),
        contains(
          isAccessibilityAnnouncement(
            es ? 'Fractal aleatorio seleccionado' : 'Random fractal selected',
          ),
        ),
      );
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('$language: splash heading and formula guidance', (
      tester,
    ) async {
      var finished = false;
      await tester.pumpWidget(
        app(FractalSplashScreen(onFinished: () => finished = true)),
      );
      expect(
        find.bySemanticsLabel(RegExp(l10n.semanticSplashScreen)),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 3));
      expect(finished, isTrue);
      await tester.pumpWidget(app(const FrmFormulaScreen()));
      expect(find.text(l10n.settingsFormulaLab), findsOneWidget);
      expect(find.text(l10n.frmSyntaxHelp), findsOneWidget);
      await tester.enterText(find.byType(TextField), '!');
      await tester.ensureVisible(find.text(l10n.frmRender));
      await tester.tap(find.text(l10n.frmRender));
      await tester.pump();
      expect(find.text(l10n.frmSyntaxError(1)), findsOneWidget);
      expect(find.textContaining('Unexpected character'), findsNothing);
    });

    testWidgets('$language: export preset semantics and safe batch failure', (
      tester,
    ) async {
      await tester.pumpWidget(
        app(
          const ExportOptionsSheet(
            initialOptions: ExportPresets.socialShare,
            fractalType: 'mandelbrot',
          ),
        ),
      );
      final selected = l10n.exportPresetSelected(
        l10n.exportPresetSocial,
        l10n.exportPlan(l10n.exportFormatJpg, l10n.exportResolutionInstagram),
      );
      expect(
        find.bySemanticsLabel(RegExp(RegExp.escape(selected))),
        findsOneWidget,
      );
      expect(selected, contains(es ? 'seleccionado' : 'selected'));
      SharedPreferences.setMockInitialValues({});
      final controller = FractalController(ModuleRegistry());
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        app(
          MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: controller),
              Provider.value(value: await PresetStore.create()),
            ],
            child: BatchExportDialog(
              boundaryKey: GlobalKey(),
              exportService: _UnavailableFolder(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final failure = l10n.exportFailed(l10n.failureRetry);
      expect(find.text(failure), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp(RegExp.escape(failure))),
        findsOneWidget,
      );
      expect(find.textContaining('private diagnostic'), findsNothing);
      if (es) expect(find.textContaining('Export failed'), findsNothing);
    });

    testWidgets('$language: Fourier panes and renderer recovery', (
      tester,
    ) async {
      await tester.pumpWidget(
        app(const FourierViewLayout(spatial: SizedBox(), spectrum: SizedBox())),
      );
      expect(find.bySemanticsLabel(l10n.fourierSpatialView), findsOneWidget);
      expect(find.bySemanticsLabel(l10n.fourierMagnitude), findsOneWidget);
      await tester.pumpWidget(
        app(CpuFallbackBanner(onTryGpu: () {}, onReport: () {})),
      );
      expect(find.text(l10n.cpuFallbackTitle), findsOneWidget);
      expect(find.text(l10n.cpuFallbackTryGpu), findsOneWidget);
      const policy = ShaderErrorPolicy();
      final type = policy.categorize('GPU memory OOM');
      expect(policy.errorMessage(type, l10n), l10n.shaderMemory);
      expect(policy.tipFor(type, l10n), l10n.shaderMemoryTip);
      expect(
        ErrorBoundaryConfig.network.localizedMessage(l10n),
        l10n.errorNetworkRecovery,
      );
    });

    test('$language: progress, captions and nested plural forms', () {
      expect(
        batchExportStatus(const BatchExportingItem(2, 7, 'A&B'), l10n),
        es ? 'Exportando 2/7: A&B' : 'Exporting 2/7: A&B',
      );
      expect(
        batchExportStatus(const BatchBuildingSheet(), l10n),
        l10n.batchBuildingSheet,
      );
      expect(
        ViewerShareCaption.build(l10n: l10n, fractalName: 'Julia'),
        startsWith(es ? 'Julia en Fractal Forge.' : 'Julia in Fractal Forge.'),
      );
      for (final count in [0, 1, 3]) {
        final step = es ? 'paso' : 'step';
        final prime = es ? 'primo' : 'prime';
        final plural = count == 1 ? '' : 's';
        expect(
          l10n.gaussianPathState(count, count, ''),
          es
              ? 'Recorrido: $count $step$plural · componente: $count $prime$plural'
              : 'Path: $count $step$plural · component: $count $prime$plural',
        );
        expect(
          l10n.settingsExplorationReminderMinutes(count),
          es ? '$count minuto$plural' : '$count minute$plural',
        );
        expect(
          l10n.quaternionWalkState(
            count,
            3,
            -1,
            l10n.quaternionBoundaryContained,
          ),
          contains('$count $step$plural ·'),
        );
      }
    });
  }
}
