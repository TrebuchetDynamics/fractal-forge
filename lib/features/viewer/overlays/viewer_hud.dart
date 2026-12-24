part of '../fractal_viewer_screen.dart';

class _ViewerAutoExplorePill extends StatelessWidget {
  const _ViewerAutoExplorePill(
      {required this.service, required this.touchTarget});

  final AutoExploreService service;
  final double touchTarget;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Material(
      key: const Key('viewerAutoExplorePill'),
      color: colors.surface,
      elevation: 3,
      shape: const StadiumBorder(),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Semantics(
                container: true,
                liveRegion: true,
                child: Text(
                  l10n.statusExploring,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: colors.onSurface),
                ),
              ),
            ),
            Tooltip(
              message: l10n.tooltipPauseExplore,
              excludeFromSemantics: true,
              child: IconButton(
                key: const Key('viewerAutoExploreStopButton'),
                style: IconButton.styleFrom(
                  foregroundColor: colors.onSurface,
                  fixedSize: Size.square(touchTarget),
                  visualDensity: VisualDensity.standard,
                ),
                icon: Icon(Icons.pause_rounded,
                    semanticLabel: l10n.tooltipPauseExplore),
                onPressed: () {
                  service.pause();
                  AccessibilityService.announce(context, l10n.tooltipPauseExplore);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _viewerBuildTopFab({
  required IconData icon,
  required String tooltip,
  required VoidCallback? onPressed,
}) {
  // Reuse the custom FloatingActionButtonWidget so the top control matches the
  // press animation, sizing, and accessibility behavior of the bottom FAB
  // column instead of being a stock Material FAB.
  return FloatingActionButtonWidget(
    icon: icon,
    tooltip: tooltip,
    onPressed: onPressed,
    isCompact: true,
  );
}

Widget _viewerBuildViewerTitleChip(
  BuildContext context,
  FractalController controller, {
  required bool compact,
}) {
  final l10n = AppLocalizations.of(context)!;
  final colors = Theme.of(context).colorScheme;
  final name = controller.module.displayName(l10n);
  final radius = BorderRadius.circular(12);
  return ClipRRect(
    key: const Key('viewerTitleChip'),
    borderRadius: radius,
    child: Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: radius,
        border: Border.all(
            color:
                Theme.of(context).dividerTheme.color ?? colors.outlineVariant),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: colors.onSurface,
          minimumSize: const Size.square(48),
          visualDensity: VisualDensity.standard,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
        onPressed: () {
          final entry = CatalogRepository.entryForModule(
            controller.module,
            family: CatalogFamily.core,
          );
          showFractalMathDetails(
            context,
            module: entry.module,
            category: entry.category,
            catalogId: entry.catalogId,
            params: viewerFormulaParams(controller),
          );
        },
        child: Semantics(
          label: l10n.viewerShowFormulaAndLimits(name),
          excludeSemantics: true,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    name,
                    key: const Key('viewerTitleChipText'),
                    textAlign: TextAlign.center,
                    maxLines: compact ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelMedium.copyWith(
                      color: colors.onSurface,
                      fontSize: 14,
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.info_outline_rounded, size: 16),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

({Widget widget, double height}) _viewerBuildZoomReadout(
  BuildContext context,
  ({int exponent, ZoomScaleComparison comparison}) scale, {
  required double maxWidth,
  required bool interacting,
  required bool showComparison,
}) {
  final l10n = AppLocalizations.of(context)!;
  const superscript = '⁰¹²³⁴⁵⁶⁷⁸⁹';
  final digits = scale.exponent
      .toString()
      .split('')
      .map((digit) => superscript[int.parse(digit)])
      .join();
  final power = l10n.viewerZoomPower(digits);
  final spoken = l10n.viewerZoomPowerSpoken(scale.exponent);
  final comparison = showComparison
      ? l10n.viewerZoomSizeComparison(scale.comparison.name)
      : null;
  final text = comparison == null ? power : '$power\n$comparison';
  final colors = Theme.of(context).colorScheme;
  final style = Theme.of(context).textTheme.labelSmall!.copyWith(
        color: colors.onSurface,
        height: 1.25,
      );
  const padding = EdgeInsets.symmetric(horizontal: 8, vertical: 4);
  // Keep the inline power together: wrapping it can move the toolbar
  // anchor offscreen when Reset removes the readout on short layouts.
  // Reserve the same wrapped height used by the header so the comparison
  // never overlaps banners, rails or controls on narrow/large-text layouts.
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: showComparison ? null : 1,
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  )..layout(maxWidth: math.max(0, maxWidth - padding.horizontal));
  final height = painter.height.ceilToDouble() + padding.vertical;
  painter.dispose();
  return (
    height: height,
    widget: IgnorePointer(
      child: Opacity(
        opacity: interacting ? 0 : 1,
        // Keep the previous live-region label until the renderer reports
        // the end of the gesture (including momentum).
        alwaysIncludeSemantics: true,
        child: Semantics(
          key: const Key('viewerZoomScale'),
          container: true,
          liveRegion: true,
          excludeSemantics: true,
          label: comparison == null
              ? spoken
              : l10n.viewerZoomComparisonSpoken(spoken, comparison),
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            padding: padding,
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: showComparison
                ? Text(text, style: style)
                : FittedBox(fit: BoxFit.scaleDown, child: Text(text, style: style)),
          ),
        ),
      ),
    ),
  );
}

Widget _viewerBuildChromeHeader(
  BuildContext context,
  FractalController controller, {
  required bool showTitle,
  required bool compact,
  required bool showBack,
  required VoidCallback? onBack,
  required FocusNode catalogFocus,
  required VoidCallback? onHistory,
  required String? favoriteCatalogId,
  required bool canFavorite,
  Widget? extra,
  Widget? trailing,
  Widget? debugReport,
  Widget? controls,
  Widget? share,
  required bool stackTitle,
  required bool stackActions,
  Widget? below,
}) {
  final favorite = showTitle && favoriteCatalogId != null
      ? _viewerBuildFavoriteButton(context, favoriteCatalogId, canFavorite)
      : null;
  final title = showTitle
      ? _viewerBuildViewerTitleChip(context, controller, compact: compact)
      : null;
  final titleGroup = title == null
      ? null
      : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            title,
            if (extra != null) ...[const SizedBox(height: 8), extra],
          ],
        );
  final row = Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (showBack)
        _viewerBuildBackButton(
          context,
          focusNode: catalogFocus,
          onPressed: onBack,
          onHistory: onHistory,
        ),
      if (showBack && showTitle && !stackTitle) const SizedBox(width: 12),
      if (titleGroup != null && !stackTitle)
        Expanded(child: titleGroup)
      else if (share != null)
        const Spacer(),
      if (!stackActions && favorite != null) ...[
        const SizedBox(width: 8),
        favorite,
      ],
      if (!stackActions && trailing != null) ...[
        const SizedBox(width: 8),
        trailing,
      ],
      if (!stackActions && controls != null) controls,
      if (!stackActions && debugReport != null) ...[
        const SizedBox(width: 8),
        debugReport,
      ],
      if (share != null) ...[const SizedBox(width: 8), share],
    ],
  );
  if (!stackActions && below == null) return row;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      row,
      if (stackTitle && titleGroup != null) Center(child: titleGroup),
      if (stackActions)
        Wrap(
          spacing: 8,
          children: [
            if (favorite != null) favorite,
            if (trailing != null) trailing,
            if (controls != null) controls,
            if (debugReport != null) debugReport,
          ],
        ),
      if (below != null) below,
    ],
  );
}

Widget? _viewerBuildFavoriteButton(
  BuildContext context,
  String catalogId,
  bool enabled,
) {
  final store = context.watch<CatalogFavoritesStore?>();
  if (store == null) return null;
  final l10n = AppLocalizations.of(context)!;
  final colors = Theme.of(context).colorScheme;
  final isFavorite = store.contains(catalogId);
  final largeTargets =
      context.watch<AccessibilityService?>()?.largeTargetsEnabled == true;
  final label =
      isFavorite ? l10n.viewerRemoveFromFavorites : l10n.viewerAddToFavorites;

  Future<void> toggleFavorite() async {
    final added = await store.toggle(catalogId);
    if (!context.mounted) return;
    final message = switch (added) {
      true => l10n.viewerAddedToFavorites,
      false => l10n.viewerRemovedFromFavorites,
      null => l10n.catalogFavoriteSaveFailed,
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
          appFeedbackSnackBar(message: message, success: added != null));
    AccessibilityService.announce(context, message);
  }

  return MergeSemantics(
    child: Semantics(
      label: label,
      toggled: isFavorite,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: IconButton(
          key: const Key('viewerFavoriteButton'),
          style: IconButton.styleFrom(
            visualDensity: VisualDensity.standard,
            foregroundColor: isFavorite ? colors.primary : colors.onSurface,
            backgroundColor: colors.surface,
            shape: const CircleBorder(),
            side: BorderSide(
              color:
                  Theme.of(context).dividerTheme.color ?? colors.outlineVariant,
            ),
            padding: EdgeInsets.zero,
            fixedSize: Size.square(largeTargets ? 56 : 48),
          ),
          onPressed: enabled ? toggleFavorite : null,
          icon: Icon(
            isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
          ),
        ),
      ),
    ),
  );
}

Widget _viewerBuildBackButton(
  BuildContext context, {
  required FocusNode focusNode,
  required VoidCallback? onPressed,
  required VoidCallback? onHistory,
}) {
  final l10n = AppLocalizations.of(context)!;
  final colors = Theme.of(context).colorScheme;
  final largeTargets =
      context.watch<AccessibilityService?>()?.largeTargetsEnabled == true;
  final touch = !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);
  final button = IconButton(
    key: _FractalViewerScreenState._catalogHeader,
    focusNode: focusNode,
    onLongPress: onHistory,
    tooltip: l10n.viewerBackToCatalog,
    style: IconButton.styleFrom(
      visualDensity: VisualDensity.standard,
      foregroundColor: colors.onSurface,
      backgroundColor: Colors.transparent,
      shape: const CircleBorder(),
      padding: EdgeInsets.zero,
      fixedSize: Size.square(largeTargets ? 56 : 48),
    ),
    onPressed: onPressed,
    icon: Center(
      child: Container(
        width: largeTargets ? 40 : 36,
        height: largeTargets ? 40 : 36,
        decoration: BoxDecoration(
          color: colors.surface,
          shape: BoxShape.circle,
          border: Border.all(
            color:
                Theme.of(context).dividerTheme.color ?? colors.outlineVariant,
          ),
        ),
        child: Semantics(
          label: l10n.viewerBackToCatalog,
          hint: onHistory == null
              ? null
              : touch ? l10n.viewerHistoryTouchHint : l10n.viewerHistoryHint,
          child: Icon(Icons.menu_rounded, size: largeTargets ? 24 : 20),
        ),
      ),
    ),
  );
  if (onHistory == null) return button;
  return CallbackShortcuts(
    bindings: {
      const SingleActivator(LogicalKeyboardKey.enter, shift: true): onHistory,
    },
    child: button,
  );
}
