import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/features/controls/module_control_sections.dart';
import 'package:flutter_fractals/features/controls/param_control_plan.dart';
import 'package:flutter_fractals/features/controls/widgets/number_wall_prime_control.dart';
import 'package:flutter_fractals/features/controls/widgets/langton_ant_rule_control.dart';
import 'package:flutter_fractals/features/controls/widgets/number_wall_style_controls.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart'
    show GpuIterationPolicy;
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/utils/bidi.dart';
import 'package:flutter_fractals/shared/widgets/fractal_math_summary.dart';
import 'package:flutter_fractals/shared/widgets/app_tool_button.dart';

import 'viewer_panel.dart';
import 'viewer_tools.dart';

/// The live GPU scales the iteration uniform before the shader applies its
/// own ceiling. Keep the catalog preset and the editable control unchanged.
Map<String, Object> viewerFormulaParams(FractalController controller) {
  final params = controller.params;
  final iterations = params['iterations'];
  final shader = controller.module.shaderAsset;
  final useGpuCap = FractalMathematics.reviewedCellularShaders.contains(shader) ||
      FractalMathematics.reviewedGeometryShaders.contains(shader);
  if (iterations is! num ||
      (!useGpuCap &&
          shader != FractalMathematics.aizawaShader &&
          !FractalMathematics.reviewedRayMarchedShaders.contains(shader))) {
    return params;
  }
  final scaled = const PrecisionLadderPolicy().scaledGpuIterations(
    baseIterations: iterations.toInt(),
    zoom: controller.view.zoom,
  );
  return {
    ...params,
    'iterations': useGpuCap
        ? GpuIterationPolicy.effectiveGpuIterations(
            scaledIterations: scaled,
            isWeb: kIsWeb,
            isMobile: defaultTargetPlatform == TargetPlatform.android ||
                defaultTargetPlatform == TargetPlatform.iOS,
            playwrightSmoke: RuntimeModeService.playwrightCatalogSmoke,
            playwrightSmokeMaxGpuIterations:
                RuntimeModeService.playwrightCatalogSmokeMaxGpuIterations,
          )
        : scaled,
  };
}

/// Height arithmetic shared by the HUD and the hosts that position it.
///
/// The viewer switches to a compact header when the HUD cannot fit at
/// normal height. Keeping the header
/// padding, the divider and the trailing gap in one value type stops a host
/// from re-deriving them and drifting away from the widget it positions.
@immutable
class ControlsHudMetrics {
  const ControlsHudMetrics({
    required this.headerHeight,
    required this.bottomInset,
    required this.touchTarget,
  });

  /// Measures the ambient theme, media insets and accessibility state.
  factory ControlsHudMetrics.of(BuildContext context) {
    final media = MediaQuery.of(context);
    final theme = Theme.of(context);
    final touchTarget = AccessibleSizing.touchTargetSize(
        largeTargets:
            context.watch<AccessibilityService?>()?.largeTargetsEnabled ==
                true);
    return ControlsHudMetrics(
      // The header row paints one touch target plus 8 px of padding; the extra
      // 8 keeps the short-viewport threshold conservative, as the pre-metric
      // viewer formula did. A desktop capture measured the painted header at
      // 56 logical for this 64.
      headerHeight: math.max(
              touchTarget,
              media.textScaler
                      .scale(theme.textTheme.titleSmall?.fontSize ?? 14) *
                  (theme.textTheme.titleSmall?.height ?? 1)) +
          16,
      bottomInset: math.max(
        math.max(media.padding.bottom, media.viewPadding.bottom),
        media.systemGestureInsets.bottom,
      ),
      touchTarget: touchTarget,
    );
  }

  /// Upper bound for the drag handle and title row height.
  ///
  /// The painted row is one touch target plus 8 px of padding, so this bound
  /// carries 8 px of slack that keeps the short-viewport threshold conservative.
  final double headerHeight;

  /// Bottom safe-area inset the HUD pads with.
  final double bottomInset;

  /// Interactive target size used by the header buttons and the body controls.
  final double touchTarget;

  /// Smallest height that still keeps the header above one body row.
  double get minimumUsableHeight =>
      headerHeight + 1 + bottomInset + touchTarget + 16;

  /// Whether a HUD given [availableHeight] must scroll its header with the body.
  bool headerScrolls(double availableHeight) =>
      availableHeight < minimumUsableHeight;
}

/// Game-like HUD overlay for fractal parameter controls.
///
/// Replaces the modal bottom sheet with a semi-transparent overlay that
/// appears at the bottom of the fractal view. The fractal remains visible
/// and updating behind the controls, giving an immersive "game HUD" feel.
///
/// Features:
/// - Glass-morphism background (BackdropFilter blur)
/// - Compact horizontal sliders for core params
/// - Chip-based color scheme selector
/// - Collapsible kaleidoscope section
/// - Quick action buttons (reset, randomize)
/// - Animated slide-in/out
class FractalControlsHud extends StatefulWidget {
  final VoidCallback? onClose;
  final VoidCallback? onResetView;

  /// Optional floating owner. Standalone controls keep their own safe area.
  final ViewerPanel? panel;

  /// Open the existing preset chooser instead of the panel.
  final VoidCallback? onPresets;
  final Widget? content;
  final Widget? leading;

  const FractalControlsHud({
    super.key,
    this.onClose,
    this.onResetView,
    this.panel,
    this.onPresets,
    this.content,
    this.leading,
  });

  @override
  State<FractalControlsHud> createState() => _FractalControlsHudState();
}

class _FractalControlsHudState extends State<FractalControlsHud> {
  static const double _dragSnapThreshold = 24;

  bool _isCollapsed = false;
  String? _selectedParameterId;
  bool _dragSnapCommitted = false;
  double _dragOffset = 0;

  // The viewer already owns focus when Shift+Enter opens the panel. An
  // autofocus request alone would leave Tab cycling through the toolbar.
  late final FocusNode? _closeFocus =
      widget.panel == null ? null : (FocusNode()..requestFocus());

  @override
  void dispose() {
    _closeFocus?.dispose();
    super.dispose();
  }

  void _collapse() {
    if (widget.panel?.expanded == true) {
      widget.panel!.setExpanded(false);
    } else {
      setState(() => _isCollapsed = !_isCollapsed);
    }
  }

  void _onHandleDragStart(DragStartDetails details) {
    _dragOffset = 0;
    _dragSnapCommitted = false;
  }

  void _onHandleDragUpdate(DragUpdateDetails details) {
    if (_dragSnapCommitted) return;

    _dragOffset += details.delta.dy;
    final shouldCollapse = !_isCollapsed && _dragOffset >= _dragSnapThreshold;
    final shouldExpand = _dragOffset <= -_dragSnapThreshold &&
        (_isCollapsed || widget.panel?.expanded == false);
    if (shouldCollapse || shouldExpand) {
      _dragSnapCommitted = true;
      if (shouldExpand && !_isCollapsed) {
        widget.panel!.setExpanded(true);
      } else {
        _collapse();
      }
    }
  }

  void _onHandleDragEnd(DragEndDetails details) => _resetHandleDrag();

  void _onHandleDragCancel() => _resetHandleDrag();

  void _resetHandleDrag() {
    _dragOffset = 0;
    _dragSnapCommitted = false;
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<FractalController>();
    final l10n = AppLocalizations.of(context)!;

    final metrics = ControlsHudMetrics.of(context);
    final theme = Theme.of(context);
    final media = MediaQuery.of(context);
    final accessibility = context.watch<AccessibilityService?>();
    final reduceMotion =
        media.disableAnimations || accessibility?.reducedMotionEnabled == true;
    final panel = widget.panel;
    final phoneChooser =
        widget.content == null &&
        media.size.width < 768 &&
        panel?.expanded != true;
    final expand = panel != null && !panel.expanded && !_isCollapsed
        ? AppToolButton(
            icon: Icons.open_in_full_rounded,
            tooltip: l10n.viewerAllControls,
            onPressed: () => panel.setExpanded(true),
          )
        : null;
    final sequence = controller.params['sequence'];
    final showRateC = sequence == 3 || sequence == 4;
    final parameters = controller.module.parameters.where(
      (p) =>
          p.showInControls &&
          (p.id != 'rateC' || showRateC) &&
          (p.id != 'traceBands' || controller.view.trajectory != null),
    );
    // Keep core rows first, then module-specific rows. The phone editor steps
    // through exactly the slider rows from this same list.
    final hudParameters = [
      ...parameters.where((p) => p.id == 'iterations' || p.id == 'bailout'),
      ...parameters.where((p) =>
          p.id != 'iterations' &&
          p.id != 'bailout' &&
          p.id != 'colorScheme' &&
          p.id != 'randomSeed'),
    ];
    final sliderParameters = hudParameters
        .where((p) => p.resolvedControl == FractalParamControl.slider);
    final selectedParameter =
        sliderParameters.where((p) => p.id == _selectedParameterId).firstOrNull;
    // Selection belongs to this viewer, never to saved parameter state. Drop
    // stale IDs immediately so returning to a previous module cannot revive one.
    if (selectedParameter == null) _selectedParameterId = null;
    final singleSlider =
        !_isCollapsed && phoneChooser && selectedParameter != null;
    final close = AppToolButton(
      key: panel == null ? null : const Key('viewerPanelClose'),
      focusNode: _closeFocus,
      icon: Icons.close_rounded,
      tooltip: l10n.semanticCloseButton,
      onPressed: widget.onClose ?? () => Navigator.of(context).pop(),
    );
    Widget header = GestureDetector(
      key: const ValueKey('controlsHudDragHandle'),
      behavior: HitTestBehavior.opaque,
      onVerticalDragStart: _onHandleDragStart,
      onVerticalDragUpdate: _onHandleDragUpdate,
      onVerticalDragEnd: _onHandleDragEnd,
      onVerticalDragCancel: _onHandleDragCancel,
      child: Stack(
        children: [
          Positioned(
            top: 4,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 4, 2),
            child: Row(
              children: [
                if (widget.leading != null) widget.leading!,
                Expanded(
                  child: Text(
                    l10n.controlsTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: _isCollapsed ? null : theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (expand != null) expand,
                AppToolButton(
                  icon: _isCollapsed
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  tooltip:
                      _isCollapsed ? l10n.tooltipExpand : l10n.tooltipCollapse,
                  onPressed: _collapse,
                ),
                if (widget.onClose != null || widget.content == null)
                  close,
              ],
            ),
          ),
        ],
      ),
    );
    if (singleSlider) {
      header = Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 4, 0),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // A full-height HUD owns navigation too. Give its chooser a whole
          // row so large text cannot be squeezed between Back and Close.
          if (widget.leading != null)
            Row(children: [widget.leading!, const Spacer(), close]),
          Row(children: [
            Expanded(
              child: TextButton.icon(
                key: const ValueKey('controlsHudParameterChooser'),
                style: TextButton.styleFrom(
                  minimumSize: Size(metrics.touchTarget, metrics.touchTarget),
                  alignment: AlignmentDirectional.centerStart,
                ),
                onPressed: () => setState(() => _selectedParameterId = null),
                icon: const Icon(Icons.tune_rounded),
                label: FittedBox(
                    fit: BoxFit.scaleDown, child: Text(l10n.controlsTitle)),
              ),
            ),
            if (expand != null) expand,
            if (widget.leading == null) close,
          ]),
        ]),
      );
    }
    final controlsFirst = media.size.height < 480;
    late final mathSummary = FractalMathSummary(
      key: const ValueKey('controlsHudMathSummary'),
      module: controller.module,
      params: viewerFormulaParams(controller),
      collapsible: true,
    );
    Widget content = widget.content ??
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Controller-state hygiene, not a control declaration: a number
              // wall computation can finish after the viewer switched modules,
              // and its result must not be announced over another fractal.
              if (controller.module.id != 'number_wall' &&
                  (controller.numberWallPending ||
                      controller.numberWallStatus != null))
                Semantics(
                    liveRegion: true,
                    child: Text(
                        controller.numberWallPending
                            ? l10n.numberWallComputing
                            : l10n.numberWallRetainedInvalid,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface))),
              if (!controlsFirst) mathSummary,
              ...hudParameters.map((param) {
                final value = controller.params[param.id] ?? param.defaultValue;
                return _buildExtraParamControl(
                  context,
                  controller,
                  param,
                  value,
                  l10n,
                  chooseSlider: phoneChooser,
                );
              }),

              const SizedBox(height: 2),

              // Effect toggles stay one compact row each; the palette picker
              // lives in the viewer tools, not here. The module declares when
              // its own parameters replace them.
              //
              // The viewer never paints a transparent fractal: the live overlay
              // is glass, and transparent output belongs to the export options,
              // which set it only for the duration of an export.
              if (!controller.module.hidesEffectControls)
                _KaleidoscopeSection(controller: controller, l10n: l10n),

              const SizedBox(height: 4),

              // Module-specific sections are widgets, so they live in the
              // feature layer instead of the module declaration.
              if (moduleControlSections[controller.module.id] case final build?)
                Provider<ValueChanged<BuildContext?>?>.value(
                  value: panel?.isolateSlider,
                  child: Builder(builder: build),
                ),
              if (controlsFirst) mathSummary,
              if (widget.onPresets != null)
                TextButton.icon(
                  style: TextButton.styleFrom(
                    minimumSize: Size.square(metrics.touchTarget),
                    // Compact desktop density would shrink the 48 dp target.
                    visualDensity: VisualDensity.standard,
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 16, 12),
                    alignment: AlignmentDirectional.centerStart,
                  ),
                  onPressed: widget.onPresets,
                  icon: const Icon(Icons.bookmarks_outlined),
                  label: Text(l10n.presetsTitle),
                ),
              // Quick action buttons row
              _ActionButtonsRow(
                onResetView: widget.onResetView ?? controller.resetView,
                onResetParams: controller.resetParams,
                onRandomize: () {
                  HapticFeedback.mediumImpact();
                  controller.randomizeEditParams();
                },
              ),
            ],
          ),
        );

    if (singleSlider) {
      final sliders = sliderParameters.toList();
      final index = sliders.indexOf(selectedParameter);
      void step(int direction) {
        setState(() => _selectedParameterId =
            sliders[(index + direction) % sliders.length].id);
      }

      final stepButtons = <Widget>[
        if (sliders.length > 1) ...[
          AppToolButton(
            icon: Icons.chevron_left_rounded,
            tooltip: l10n.tooltipPreviousParameter,
            onPressed: () => step(-1),
          ),
          AppToolButton(
            icon: Icons.chevron_right_rounded,
            tooltip: l10n.tooltipNextParameter,
            onPressed: () => step(1),
          ),
        ],
      ];
      content = Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
        child: _buildExtraParamControl(
          context,
          controller,
          selectedParameter,
          controller.params[selectedParameter.id] ??
              selectedParameter.defaultValue,
          l10n,
          stepButtons: stepButtons,
        ),
      );
    }

    // Only the material surface paints and receives input. In a short body,
    // scroll the header too, rather than reserving a header taller than the
    // remaining viewport. The OS navigation area stays outside that viewport.
    return LayoutBuilder(builder: (context, constraints) {
      final scrollHeader = metrics.headerScrolls(constraints.maxHeight);
      final children = <Widget>[
        header,
        if (!_isCollapsed) const Divider(height: 1),
        if (!_isCollapsed)
          if (scrollHeader)
            content
          else
            Flexible(
                child: widget.content ?? SingleChildScrollView(child: content)),
      ];
      final column = Column(mainAxisSize: MainAxisSize.min, children: children);
      // The overlay is glass, not an opaque sheet: the fractal stays visible
      // through the blurred backdrop. At 0.86 alpha the body labels still reach
      // 5.8:1 against a pure white backdrop, so translucency cannot drop
      // readability below the 4.5:1 floor.
      final radius = panel == null
          ? const BorderRadius.vertical(top: Radius.circular(20))
          : BorderRadius.circular(18);
      final surface = ClipRRect(
        key: panel == null ? null : const Key('viewerPanel'),
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Material(
            key: const ValueKey('controlsHudSurface'),
            color: theme.colorScheme.surface.withValues(
                alpha: media.highContrast ||
                        accessibility?.highContrastEnabled == true
                    ? 1
                    : 0.86),
            elevation: 12,
            borderRadius: radius,
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: panel != null
                  ? EdgeInsets.zero
                  : EdgeInsets.only(
                left: math.max(
                    math.max(media.padding.left, media.viewPadding.left),
                    media.systemGestureInsets.left),
                right: math.max(
                    math.max(media.padding.right, media.viewPadding.right),
                    media.systemGestureInsets.right),
                bottom: metrics.bottomInset,
              ),
              child:
                  scrollHeader ? SingleChildScrollView(child: column) : column,
            ),
          ),
        ),
      );
      return Align(
        alignment: panel?.header == true
            ? Alignment.topCenter
            : Alignment.bottomCenter,
        // Duration.zero still runs RenderAnimatedSize's layout state machine.
        child: reduceMotion || panel != null
            ? surface
            : AnimatedSize(
                duration: AppAnimations.fast,
                alignment: Alignment.bottomCenter,
                child: surface,
              ),
      );
    });
  }

  Widget _buildExtraParamControl(
    BuildContext context,
    FractalController controller,
    FractalParameter param,
    Object value,
    AppLocalizations l10n, {
    bool chooseSlider = false,
    List<Widget> stepButtons = const [],
  }) {
    switch (param.resolvedControl) {
      case FractalParamControl.color:
        return NumberWallColorControl(
            param: param,
            value: value,
            onChanged: (v) => controller.updateParam(param.id, v));

      case FractalParamControl.slider:
        final plan = NumericParamControlPlan.fromParam(
          param: param,
          value: value,
        );
        if (chooseSlider) {
          return SizedBox(
            width: double.infinity,
            child: TextButton(
              style: TextButton.styleFrom(
                minimumSize:
                    Size.square(ControlsHudMetrics.of(context).touchTarget),
                // Large Targets adds horizontal padding even at zero start.
                visualDensity:
                    Theme.of(context).visualDensity.copyWith(horizontal: 0),
                padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 16, 12),
                alignment: AlignmentDirectional.centerStart,
              ),
              onPressed: () => setState(() {
                _selectedParameterId = param.id;
                _isCollapsed = false;
              }),
              child: Wrap(
                spacing: 12,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(param.label(l10n),
                        style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w500)),
                  ),
                  Text(plan.valueLabel, textDirection: TextDirection.ltr),
                  const Icon(Icons.chevron_right_rounded, size: 18),
                ],
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: _CompactHudSliderRow(
            // End an in-flight drag when stepping; keep the buttons mounted
            // so their keyboard focus survives the selection change.
            sliderKey: stepButtons.isEmpty ? null : ValueKey(param.id),
            label: param.label(l10n),
            value: plan.value,
            min: plan.min,
            max: plan.max,
            divisions: plan.divisions,
            valueLabel: plan.valueLabel,
            semanticLabel: param.label(l10n),
            stepButtons: stepButtons,
            onChanged: (v) => controller.updateParam(
                param.id, plan.valueForSliderPosition(v)),
          ),
        );

      case FractalParamControl.chips:
        // Show as compact chips
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                param.label(l10n),
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: param.options
                      .map((option) => Padding(
                            padding: const EdgeInsetsDirectional.only(end: 4),
                            child: _HudChip(
                              label: option.label(l10n),
                              selected: option.value == value,
                              onTap: () => controller.updateParam(
                                  param.id, option.value),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );

      case FractalParamControl.turnRule:
        return LangtonAntRuleControl(
          rule: value as String,
          onApplied: (rule) => controller.updateParam(param.id, rule),
        );

      case FractalParamControl.prime:
        return const NumberWallPrimeControl();

      case FractalParamControl.toggle:
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: _HudToggleRow(
            label: param.label(l10n),
            value: value == true,
            onChanged: (v) => controller.updateParam(param.id, v),
          ),
        );
    }
  }
}

/// A compact HUD slider row with a leading label and trailing value.
class _CompactHudSliderRow extends StatelessWidget {
  final Key? sliderKey;
  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final String valueLabel;
  final String semanticLabel;
  final List<Widget> stepButtons;
  final ValueChanged<double> onChanged;

  const _CompactHudSliderRow({
    this.sliderKey,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    this.divisions,
    required this.valueLabel,
    required this.semanticLabel,
    this.stepButtons = const [],
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final panel =
        context.findAncestorWidgetOfExactType<ViewerPanelSurface>()?.panel;
    // Without the merge the Slider's thumb is its own node, carrying the
    // adjust actions and the percentage but none of the name — so the
    // control announces "69%" and never says which parameter it is.
    Widget slider(BuildContext row) => MergeSemantics(
      child: Semantics(
        label: semanticLabel,
        value: isolateLtr(context, valueLabel),
        hint: l10n.semanticSliderAdjust(
            isolateLtr(context, '$min'), isolateLtr(context, '$max')),
        slider: true,
        child: SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTickMarkColor: Colors.transparent,
            inactiveTickMarkColor: Colors.transparent,
            trackHeight: 3,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            activeTrackColor: colors.secondary,
            inactiveTrackColor: colors.onSurface.withValues(alpha: 0.15),
            thumbColor: colors.onSurface,
            valueIndicatorColor: colors.secondary,
            valueIndicatorTextStyle: TextStyle(
              color: colors.onSecondary,
              fontSize: 12,
            ),
          ),
          // The compact theme (3px track, radius-12 overlay) sizes the
          // Slider's box to 24, so the draggable strip was half the
          // minimum. A tight height grows the hit area without touching
          // the track, thumb or overlay, which stay centred in it.
          child: SizedBox(
            height: ControlsHudMetrics.of(context).touchTarget,
            // Numeric axes increase to the right regardless of chrome order.
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Slider(
                key: sliderKey,
                value: value.clamp(min, max),
                min: min,
                max: max,
                divisions: divisions,
                onChangeStart: (_) => panel?.isolateSlider(row),
                onChanged: (value) {
                  if (panel == null || panel.isCurrent) onChanged(value);
                },
                onChangeEnd: (v) {
                  panel?.isolateSlider(null);
                  HapticFeedback.lightImpact();
                },
              ),
            ),
          ),
        ),
      ),
    );
    // At large text sizes, put the buttons alongside the slider track so
    // the label and value can use the whole width. Neither adds a row.
    final besideTrack = MediaQuery.textScalerOf(context).scale(14) >= 28;
    Widget withStepButtons(Widget child) => stepButtons.isEmpty
        ? child
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final button in stepButtons)
                Visibility(
                  visible: panel?.isolatingSlider != true,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: button,
                ),
              Expanded(child: child),
            ],
          );
    final content = Builder(
      builder: (row) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The Semantics below already carries this label and value, so reading
          // the visible copy too would announce each slider three times.
          ExcludeSemantics(
            child: Row(
              children: [
                Expanded(
                  flex: stepButtons.isNotEmpty && !besideTrack ? 3 : 1,
                  child: Text(
                    label,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        valueLabel,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: colors.secondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          besideTrack ? withStepButtons(slider(row)) : slider(row),
        ],
      ),
    );
    return besideTrack ? content : withStepButtons(content);
  }
}

/// Open the small effect editor for the controller that owns this toolbar.
void showKaleidoscopePanel(
  BuildContext context,
  ViewerPanelHost panels,
  FractalController controller,
) {
  panels.show(
    tool: ViewerTool.kaleidoscope,
    trigger: panels.trigger(ViewerTool.kaleidoscope),
    title: AppLocalizations.of(context)!.kaleidoscopeOptionsTitle,
    preferredSize: const Size(320, 420),
    builder: (context, panel) => ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context)!;
        final modes = [
          l10n.kaleidoscopeMirrorAlternate,
          l10n.kaleidoscopeMirrorDouble,
          l10n.kaleidoscopeMirrorTriple,
          l10n.kaleidoscopeMirrorNone,
        ];
        final scale = MediaQuery.textScalerOf(context).scale(12) / 12;
        final target = ControlsHudMetrics.of(context).touchTarget;
        final colors = Theme.of(context).colorScheme;
        final selectedLabel = AppTypography.labelMedium.copyWith(
          color: colors.onSecondaryContainer,
          fontWeight: FontWeight.bold,
        );
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                controller.kaleidoscopeForced
                    ? l10n.kaleidoscopeAlwaysOn
                    : controller.kaleidoscopeEnabled
                    ? l10n.tooltipKaleidoscopeOn
                    : l10n.tooltipKaleidoscopeOff,
              ),
              Text(
                l10n.kaleidoscopeWedgeCount,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.sm),
              GridView(
                // The panel already clears system insets.
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: scale > 1.5 ? 2 : 4,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: math.max(24 * scale, target),
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (var sectors = 4; sectors <= 16; sectors += 2)
                    ChoiceChip(
                      label: SizedBox(
                        width: double.infinity,
                        child: Text('$sectors', textAlign: TextAlign.center),
                      ),
                      showCheckmark: false,
                      selected: controller.kaleidoscopeSectors == sectors,
                      selectedColor: colors.secondaryContainer,
                      labelStyle: controller.kaleidoscopeSectors == sectors
                          ? selectedLabel
                          : null,
                      onSelected: (_) {
                        if (panel.isCurrent) {
                          controller.setKaleidoscopeSectors(sectors);
                        }
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _kaleidoscopeRotation(controller, l10n),
              SwitchListTile.adaptive(
                key: const Key('viewerMirrorWedges'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.kaleidoscopeMirrorWedges),
                subtitle: Text(l10n.kaleidoscopeMirrorWedgesDescription),
                value: controller.kaleidoscopeMirror,
                onChanged: (value) {
                  if (panel.isCurrent) controller.setKaleidoscopeMirror(value);
                },
              ),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final (mode, name) in modes.indexed)
                    ChoiceChip(
                      label: Text(name),
                      selected: controller.kaleidoscopeMirrorMode == mode,
                      materialTapTargetSize: MaterialTapTargetSize.padded,
                      selectedColor: colors.secondaryContainer,
                      checkmarkColor: colors.onSecondaryContainer,
                      labelStyle: controller.kaleidoscopeMirrorMode == mode &&
                              controller.kaleidoscopeMirror
                          ? selectedLabel
                          : null,
                      onSelected: !controller.kaleidoscopeMirror
                          ? null
                          : (_) {
                              if (panel.isCurrent) {
                                controller.setKaleidoscopeMirrorMode(mode);
                              }
                            },
                    ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget _kaleidoscopeRotation(
  FractalController controller,
  AppLocalizations l10n,
) => _CompactHudSliderRow(
  label: l10n.hudRotation,
  value: controller.kaleidoscopeRotation,
  min: 0,
  max: 6.28,
  divisions: 62,
  valueLabel: controller.kaleidoscopeRotation.toStringAsFixed(2),
  semanticLabel: l10n.hudSemanticKaleidoscopeRotation,
  onChanged: controller.setKaleidoscopeRotation,
);

/// Kaleidoscope toggle and compact controls section.
class _KaleidoscopeSection extends StatelessWidget {
  final FractalController controller;
  final AppLocalizations l10n;

  const _KaleidoscopeSection({
    required this.controller,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Toggle row
        _HudToggleRow(
          label: l10n.hudKaleidoscope,
          value: controller.kaleidoscopeEnabled,
          onChanged: controller.kaleidoscopeForced
              ? null
              : controller.setKaleidoscopeEnabled,
        ),
        if (controller.kaleidoscopeEnabled) ...[
          const SizedBox(height: 2),
          Row(
            children: [
              Expanded(
                child: _CompactHudSliderRow(
                  label: l10n.kaleidoscopeSectors,
                  value: controller.kaleidoscopeSectors.toDouble(),
                  min: 4,
                  max: 16,
                  // Even-only stops (4,6,…,16), matching the full controls
                  // panel: setKaleidoscopeSectors snaps odd values down, so a
                  // step of 1 would make half the detents land nowhere.
                  divisions: 6,
                  valueLabel: controller.kaleidoscopeSectors.toString(),
                  semanticLabel: l10n.hudSemanticKaleidoscopeSectors,
                  onChanged: (v) =>
                      controller.setKaleidoscopeSectors(v.round()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          _kaleidoscopeRotation(controller, l10n),
        ],
      ],
    );
  }
}

/// Quick action buttons row (reset view, reset params, randomize).
class _ActionButtonsRow extends StatelessWidget {
  final VoidCallback onResetView;
  final VoidCallback onResetParams;
  final VoidCallback onRandomize;

  const _ActionButtonsRow({
    required this.onResetView,
    required this.onResetParams,
    required this.onRandomize,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const gap = 8.0;
    final actions = [
      _HudActionButton(
        icon: Icons.center_focus_strong_rounded,
        label: l10n.hudResetViewLabel,
        tooltip: l10n.hudResetViewLabel,
        onPressed: onResetView,
      ),
      _HudActionButton(
        icon: Icons.settings_backup_restore_rounded,
        label: l10n.hudResetParamsLabel,
        tooltip: l10n.hudResetParamsLabel,
        onPressed: onResetParams,
      ),
      _HudActionButton(
        icon: Icons.shuffle_rounded,
        label: l10n.randomize,
        tooltip: l10n.hudRandomizeTooltip,
        onPressed: onRandomize,
        isPrimary: true,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final third = (constraints.maxWidth - 2 * gap) / 3;
        final half = (constraints.maxWidth - gap) / 2;
        final padding = _HudActionButton.padding.horizontal;
        const iconWidth = _HudActionButton.iconSize + _HudActionButton.iconGap;
        var width = third;
        final painter = TextPainter(
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.localeOf(context),
        );
        for (final action in actions) {
          painter.text = TextSpan(
            text: action.label,
            style: _HudActionButton.labelStyle,
          );
          painter.layout();
          // In two columns the icon can wrap above the label, but a word
          // must still fit between the button's horizontal insets.
          if (painter.minIntrinsicWidth + padding > half) {
            width = constraints.maxWidth;
            break;
          }
          if (painter.maxIntrinsicWidth + padding + iconWidth > third) {
            width = half;
          }
        }
        painter.dispose();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final action in actions) SizedBox(width: width, child: action),
          ],
        );
      },
    );
  }
}

/// Compact chip for options/palettes in the HUD.
class _HudChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _HudChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ChoiceChip(
      visualDensity:
          context.watch<AccessibilityService?>()?.largeTargetsEnabled == true
              ? const VisualDensity(vertical: 4)
              : VisualDensity.standard,
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      showCheckmark: true,
      checkmarkColor: colors.secondary,
      backgroundColor: colors.onSurface.withValues(alpha: 0.08),
      selectedColor: colors.secondary.withValues(alpha: 0.25),
      side: BorderSide(
          color: selected
              ? colors.secondary.withValues(alpha: 0.6)
              : colors.onSurface.withValues(alpha: 0.15)),
      labelStyle: TextStyle(
        color: selected ? colors.secondary : AppColors.textSecondary,
        fontSize: 12,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }
}

/// Toggle row for boolean controls in the HUD.
class _HudToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const _HudToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final target = ControlsHudMetrics.of(context).touchTarget;
    final colors = Theme.of(context).colorScheme;
    return Material(
      type: MaterialType.transparency,
      child: SwitchListTile(
        contentPadding: const EdgeInsetsDirectional.only(end: 4),
        dense: true,
        minTileHeight: target,
        title: Text(label,
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            )),
        value: value,
        activeThumbColor: colors.secondary,
        activeTrackColor: colors.secondary.withValues(alpha: 0.28),
        inactiveThumbColor: AppColors.textSecondary,
        inactiveTrackColor: AppColors.surfaceVariant,
        onChanged: onChanged == null ? null : (next) {
          HapticFeedback.selectionClick();
          onChanged!(next);
        },
      ),
    );
  }
}

/// Action button for the HUD (compact, horizontal).
class _HudActionButton extends StatelessWidget {
  static const padding = EdgeInsets.symmetric(horizontal: 10, vertical: 8);
  static const iconSize = 18.0;
  static const iconGap = 8.0;
  static const labelStyle = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  final IconData icon;
  final String label;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool isPrimary;

  const _HudActionButton({
    required this.icon,
    required this.label,
    required this.tooltip,
    this.onPressed,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = FilledButton.styleFrom(
      minimumSize: Size.square(ControlsHudMetrics.of(context).touchTarget),
      padding: padding,
      foregroundColor: isPrimary ? colors.onPrimary : colors.onSurfaceVariant,
      backgroundColor: isPrimary ? colors.primary : colors.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      textStyle: labelStyle,
    );
    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: FilledButton(
        style: style,
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: iconGap,
          runSpacing: 4,
          children: [
            Icon(icon, size: iconSize),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(label,
                  semanticsLabel: tooltip, textAlign: TextAlign.center),
            ),
          ],
        ),
        onPressed: onPressed == null
            ? null
            : () {
                HapticFeedback.mediumImpact();
                onPressed!();
              },
      ),
    );
  }
}
