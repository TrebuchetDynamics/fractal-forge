import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_feedback_snack_bar.dart';
import 'package:provider/provider.dart';

/// Scope save failures to this page. Keep the outer Scaffold available for
/// app-wide messages (such as language changes) that follow navigation.
Widget preferenceSaveBody(Widget Function(ValueChanged<Future<bool>> save) body) {
  return ScaffoldMessenger(
    child: Builder(builder: (context) {
      Future<void> save(Future<bool> result) async {
        final messenger = ScaffoldMessenger.of(context);
        messenger.removeCurrentSnackBar();
        if (await result ||
            !context.mounted ||
            ModalRoute.of(context)?.isCurrent != true) {
          return;
        }
        // Concurrent keys or successive slider ticks must not queue errors.
        messenger
          ..removeCurrentSnackBar()
          ..showSnackBar(appFeedbackSnackBar(
            message: AppLocalizations.of(context)!.settingsPreferenceSaveFailed,
            success: false,
          ));
      }

      return Scaffold(
        primary: false,
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: body(save),
      );
    }),
  );
}

class ControlsSettingsScreen extends StatelessWidget {
  const ControlsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<RendererSettingsService>();
    final target = AccessibleSizing.touchTargetSize(
      largeTargets: context.select<AccessibilityService, bool>(
        (service) => service.largeTargetsEnabled,
      ),
    );
    final toolbarSize = target < kToolbarHeight ? kToolbarHeight : target;
    final order = settings.viewerToolOrder;
    final restoring = settings.restoringToolbar;
    final buttonStyle = TextButton.styleFrom(
      minimumSize: Size.square(target),
      // Desktop's compact density would shrink the configured hit target.
      visualDensity: VisualDensity.standard,
    );
    final textTheme = Theme.of(context).textTheme;

    Future<bool> moveTool(int from, int to) {
      final reordered = order.toList();
      reordered.insert(to, reordered.removeAt(from));
      return settings.setViewerToolOrder(reordered);
    }

    Future<void> confirmRestore(ValueChanged<Future<bool>> save) async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          scrollable: true,
          insetPadding: const EdgeInsets.all(AppSpacing.md),
          content: Text(l10n.controlsRestoreToolbarConfirm),
          actions: [
            TextButton(
              style: buttonStyle,
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.actionCancel),
            ),
            TextButton(
              style: buttonStyle,
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.controlsRestoreToolbar),
            ),
          ],
        ),
      );
      if (confirmed == true && context.mounted) {
        save(settings.restoreViewerToolbar());
      }
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: toolbarSize,
        leadingWidth: toolbarSize,
        title: Text(l10n.controlsTitle),
        leading: IconButton(
          icon: const BackButtonIcon(),
          tooltip: l10n.semanticBackButton,
          onPressed: () => Navigator.of(context).pop(),
          style: IconButton.styleFrom(
            minimumSize: Size.square(target),
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
        ),
      ),
      body: preferenceSaveBody((save) => SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ExcludeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.controlsDragSensitivity,
                            style: textTheme.titleMedium),
                        Text(l10n.controlsDragSensitivityValue(
                            settings.dragSensitivity)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: target,
                    // Merge the fixed 48px thumb semantics into the full hit area.
                    child: MergeSemantics(
                      child: Slider(
                        value: settings.dragSensitivity,
                        min: RendererSettingsService.minDragSensitivity,
                        max: RendererSettingsService.maxDragSensitivity,
                        divisions: 15,
                        label: l10n.controlsDragSensitivity,
                        showValueIndicator: ShowValueIndicator.never,
                        semanticFormatterCallback:
                            l10n.controlsDragSensitivityValue,
                        onChanged: (value) =>
                            save(settings.setDragSensitivity(value)),
                      ),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    minTileHeight: target,
                    title: Text(l10n.controlsDoubleTapZoom),
                    value: settings.doubleTapZoomEnabled,
                    onChanged: (value) =>
                        save(settings.setDoubleTapZoomEnabled(value)),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.controlsViewerToolbar,
                          style: textTheme.titleMedium,
                        ),
                      ),
                      TextButton(
                        style: buttonStyle,
                        onPressed: restoring || !settings.toolbarCustomized
                            ? null
                            : () => confirmRestore(save),
                        child: Text(l10n.controlsRestoreToolbar),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    minTileHeight: target,
                    title: Text(l10n.controlsShowShare),
                    value: !settings.hiddenViewerTools.contains(ViewerTool.saveShare),
                    onChanged: restoring
                        ? null
                        : (visible) => save(settings.setViewerToolVisible(
                            ViewerTool.saveShare, visible)),
                  ),
                  for (final (index, tool) in order.indexed)
                    _ViewerToolSetting(
                      key: ValueKey(tool),
                      tool: tool,
                      target: target,
                      visible: !settings.hiddenViewerTools.contains(tool),
                      onVisibilityChanged: restoring
                          ? null
                          : (visible) => save(
                              settings.setViewerToolVisible(tool, visible),
                            ),
                      moveUp: restoring || index == 0
                          ? null
                          : () => save(moveTool(index, index - 1)),
                      moveDown: restoring || index == order.length - 1
                          ? null
                          : () => save(moveTool(index, index + 1)),
                    ),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}

class _ViewerToolSetting extends StatelessWidget {
  const _ViewerToolSetting({
    super.key,
    required this.tool,
    required this.target,
    required this.visible,
    required this.onVisibilityChanged,
    required this.moveUp,
    required this.moveDown,
  });

  final ViewerTool tool;
  final double target;
  final bool visible;
  final ValueChanged<bool>? onVisibilityChanged;
  final VoidCallback? moveUp;
  final VoidCallback? moveDown;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final label = switch (tool) {
      ViewerTool.previous => l10n.viewerUndo,
      ViewerTool.play => l10n.viewerPlayCompact,
      ViewerTool.controls => l10n.viewerEditCompact,
      ViewerTool.palette => l10n.viewerColorCompact,
      ViewerTool.randomFractal => l10n.viewerMixCompact,
      ViewerTool.fullscreen => l10n.tooltipFullscreen,
      ViewerTool.kaleidoscope => l10n.hudKaleidoscope,
      ViewerTool.fourier => l10n.viewerActionSettingsFourierCompactTitle,
      ViewerTool.textOverlay => l10n.viewerActionSettingsTextCompactTitle,
      ViewerTool.saveShare || ViewerTool.report => throw ArgumentError.value(tool, 'tool'),
    };
    final moveButtonStyle = IconButton.styleFrom(
      minimumSize: Size.square(target),
    );
    final toggle = SwitchListTile(
      contentPadding: const EdgeInsetsDirectional.only(end: 4),
      minTileHeight: target,
      title: Text(label),
      value: visible,
      onChanged: onVisibilityChanged,
    );
    final moves = Wrap(
      children: [
        IconButton(
          tooltip: l10n.controlsMoveToolUp(label),
          onPressed: moveUp,
          icon: const Icon(Icons.arrow_upward_rounded),
          style: moveButtonStyle,
        ),
        IconButton(
          tooltip: l10n.controlsMoveToolDown(label),
          onPressed: moveDown,
          icon: const Icon(Icons.arrow_downward_rounded),
          style: moveButtonStyle,
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // Leave room for the switch, its gap and a short scaled tool name.
        final labelWidth = MediaQuery.textScalerOf(context).scale(16) * 8;
        if (constraints.maxWidth < 2 * target + 80 + labelWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [toggle, moves],
          );
        }
        return Row(children: [Expanded(child: toggle), moves]);
      },
    );
  }
}
