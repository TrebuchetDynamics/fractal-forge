part of '../fractal_viewer_screen.dart';

HistoryEntry? _viewerRecordHistory(
  BuildContext context, {
  required bool immediate,
  HistoryEntry? replace,
}) {
  final controller = context.read<FractalController>();
  return context.read<HistoryProvider?>()?.recordLocation(
        moduleId: controller.module.id,
        view: controller.view,
        params: controller.params,
        immediate: immediate,
        replace: replace,
      );
}

void _viewerRandomizeParams(BuildContext context, FractalController controller,
    {bool primaryEdit = false}) {
  HapticFeedback.mediumImpact();
  final history = context.read<HistoryProvider?>();
  if (primaryEdit && history != null && controller.module.id != 'number_wall') {
    history.startEdit(controller);
  } else {
    controller.randomizeEditParams();
  }
}
