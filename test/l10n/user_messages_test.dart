import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_fractals/app/startup.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/attractor_trajectory.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/services/diagnostics/performance_service.dart';
import 'package:flutter_fractals/core/services/export/batch_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/widgets/accessibility_widgets.dart';
import 'package:flutter_fractals/core/widgets/error_boundary.dart';
import 'package:flutter_fractals/features/debug/log_viewer_screen.dart';
import 'package:flutter_fractals/features/debug/performance_overlay.dart';
import 'package:flutter_fractals/features/debug/shader_lab_screen.dart';
import 'package:flutter_fractals/features/export/batch_export_dialog.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/features/fourier/lab/fractal_uncertainty_lab_screen.dart';
import 'package:flutter_fractals/features/fourier/widgets/fourier_view_layout.dart';
import 'package:flutter_fractals/features/onboarding/splash_screen.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/shaders/shader_error_policy.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_session.dart';
import 'package:flutter_fractals/features/viewer/prime_norm_quaternion_slice.dart';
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

// Guidance and failure routes (#639), including the adjacent consumer suites:
// • Launch: loading → recovery / Retry → Home; splash, safe mode, catalog
//   previews, link / session recovery, Settings, reminders, FRM help and errors.
// • Viewer: selection, fullscreen, auto-explore, secondary actions, zoom,
//   sliders, Number Walls, prime walks, epicycles, tesseract, Fourier and masks.
// • Rendering: CPU / GPU fallback, shader retries, unsafe trajectories,
//   error boundaries, Shader Lab, performance and diagnostic log sharing.
// • Save: preset storage, image size / folder / busy errors, batch progress,
//   cancellation, gallery and restore warnings, GIF / video, wallpaper,
//   clipboard, sharing and reports (see also test/a11y, test/share, test/fractal).
// Mathematical names and examples, hardware and format abbreviations, units,
// product names, diagnostic data, paths and user-provided names stay literal.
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
      final category = find.byKey(
        const Key('catalogCategoryChip_number_theory'),
      );
      // Reveal the chip without scrolling the catalog past Start here.
      await Scrollable.of(
        tester.element(category),
        axis: Axis.horizontal,
      ).position.ensureVisible(tester.renderObject(category));
      await tester.pumpAndSettle();
      final family = es ? 'Teoría de números' : 'Number Theory';
      expect(find.text(family), findsWidgets);
      expect(tester.getSemantics(category).label, contains(family));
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
      // Keep Mix deterministic and verify the single committed announcement.
      final context = tester.element(mix);
      final controller = context.read<FractalController>();
      context.read<ModuleRegistry>().modules.removeWhere(
        (module) => module.id != 'mandelbrot' && module.id != 'julia',
      );
      tester.takeAnnouncements();
      await tester.tap(mix);
      await tester.pumpAndSettle();
      expect(controller.module.id, 'julia');
      expect(
        tester.takeAnnouncements().single,
        isAccessibilityAnnouncement(
          l10n.announceFractalLoaded(controller.module.displayName(l10n)),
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
      await _settleFormulaRender(tester);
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
      await tester.ensureVisible(find.text(l10n.shareImageSettings));
      await tester.tap(find.text(l10n.shareImageSettings));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(l10n.exportPresetSocial));
      await tester.pumpAndSettle();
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
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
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
      final failure = l10n.exportFailed(l10n.failureUnsupported);
      expect(find.text(failure), findsOneWidget);
      final paragraph = tester.renderObject<RenderParagraph>(
        find.text(failure),
      );
      expect(paragraph.didExceedMaxLines, isFalse);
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

    testWidgets(
      '$language: unsafe trajectory offers recovery without the diagnostic',
      (tester) async {
        final settings = OrbitTrajectorySettings.defaultsFor(
          'lorenz_2d',
        ).copyWith(seed: const OrbitPoint(1e20, 1e20, 1e20));
        await tester.pumpWidget(
          app(
            AttractorTrajectoryCanvas(
              settings: settings,
              view: FractalViewState.initial(),
              colorScheme: 0,
              transparentBackground: false,
            ),
          ),
        );
        await tester.pump();
        expect(find.text(l10n.trajectoryRenderFailed), findsOneWidget);
        expect(
          find.bySemanticsLabel(l10n.trajectoryRenderFailed),
          findsOneWidget,
        );
        expect(find.textContaining('Bad state'), findsNothing);
        expect(find.textContaining('finite safety bounds'), findsNothing);
      },
    );

    testWidgets(
      '$language: uncertainty mask measurements and accessible counts',
      (tester) async {
        await tester.pumpWidget(
          app(const FractalUncertaintyLabScreen(runInline: true)),
        );
        expect(find.text(l10n.uncertaintyDepthValue(2)), findsOneWidget);
        expect(find.text(l10n.uncertaintyGridValue(9)), findsOneWidget);
        expect(
          find.bySemanticsLabel(
            l10n.uncertaintyMaskValue(l10n.uncertaintySpatialMask, 16, 81),
          ),
          findsOneWidget,
        );
        final run = find.byKey(const ValueKey('runUncertaintyExperiment'));
        await tester.scrollUntilVisible(run, 220, maxScrolls: 5);
        await tester.pumpAndSettle();
        await tester.tap(run);
        await tester.pumpAndSettle();
        await tester.drag(find.byType(ListView), const Offset(0, -400));
        await tester.pumpAndSettle();
        expect(
          find.textContaining(l10n.uncertaintyConvergenceResidual),
          findsOneWidget,
        );
      },
    );

    testWidgets('$language: performance labels and spoken slider units', (
      tester,
    ) async {
      final performance = PerformanceService();
      addTearDown(performance.dispose);
      await tester.pumpWidget(
        app(FractalPerformanceOverlay(service: performance)),
      );
      expect(find.text(l10n.performanceTitle), findsOneWidget);
      expect(find.text(l10n.performanceBuild), findsOneWidget);
      expect(find.text(l10n.performanceUnavailable), findsOneWidget);
      await tester.pumpWidget(
        app(AccessibleSlider(value: 1, min: 0, max: 4, label: l10n.speedLabel)),
      );
      expect(
        tester.getSemantics(find.byType(AccessibleSlider)).value,
        contains(l10n.screenReaderSliderValue('1.00', 25)),
      );
    });

    testWidgets('$language: shader lab and log export counts', (tester) async {
      await tester.pumpWidget(app(const ShaderLabScreen()));
      expect(find.text(l10n.shaderLabRun), findsOneWidget);
      expect(
        find.text(l10n.shaderLabRatio(l10n.shaderLabSolid, '—')),
        findsOneWidget,
      );
      await tester.pump(const Duration(milliseconds: 450));
      final logger = AppLogger.instance..clear();
      addTearDown(logger.clear);
      await tester.pumpWidget(app(const LogViewerScreen()));
      for (final count in [0, 1, 3]) {
        for (var i = logger.length; i < count; ++i) {
          logger.info('test', 'sample');
        }
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.file_upload_outlined));
        await tester.pumpAndSettle();
        final title = l10n.logExportTitle(count);
        expect(find.text(title), findsOneWidget);
        expect(
          title,
          contains(
            es
                ? (count == 1 ? '1 entrada)' : '$count entradas)')
                : (count == 1 ? '1 entry)' : '$count entries)'),
          ),
        );
        await tester.binding.handlePopRoute();
      }
      await tester.pumpAndSettle();
    });

    testWidgets('$language: quaternion walk announces zero and one step', (
      tester,
    ) async {
      await tester.pumpWidget(app(PrimeNormQuaternionSliceView(onBack: () {})));
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final target = find.text(label);
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      expect(
        find.textContaining(es ? 'Recorrido: 0 pasos ·' : 'Walk: 0 steps ·'),
        findsOneWidget,
      );
      await tap(l10n.quaternionCoordinateList);
      await tap('(-6, -5, -6, 0) · N=97');
      await tap(l10n.quaternionStep);
      final status = l10n.quaternionWalkState(
        1,
        3,
        0,
        l10n.quaternionBoundaryMayContinue,
      );
      expect(status, startsWith(es ? 'Recorrido: 1 paso ·' : 'Walk: 1 step ·'));
      await tester.ensureVisible(find.text(status));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel(status), findsOneWidget);
    });

    test('$language: progress, captions and nested plural forms', () {
      final preset = ModuleRegistry().byId('mandelbrot').builtInPresets.first;
      final classic = preset.copyWith(name: 'Classic', isBuiltIn: true);
      expect(
        batchExportStatus(BatchExportingItem(1, 7, classic), l10n),
        l10n.batchExportItem(1, 7, l10n.presetClassic),
      );
      for (final name in ['A&B', 'Classic']) {
        final user = preset.copyWith(name: name, isBuiltIn: false);
        expect(
          batchExportStatus(BatchExportingItem(2, 7, user), l10n),
          es ? 'Exportando 2/7: $name' : 'Exporting 2/7: $name',
        );
      }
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
