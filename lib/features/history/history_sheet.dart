import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/widgets/animated_widgets.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
import 'package:intl/intl.dart';

/// Browses recent and saved views in a modal sheet or the viewer panel.
///
/// Provides:
/// - Back/forward navigation buttons
/// - List of visited locations (history)
/// - List of saved favorites
/// - Ability to save current location as favorite
///
/// {@category Widgets}
class HistorySheet extends StatefulWidget {
  /// Standalone modal with its own close and navigation controls.
  const HistorySheet({super.key})
      : scrollingHeader = null,
        shouldCommit = null,
        onSelected = null;

  /// Use the viewer's bounded panel and close control instead of a modal route.
  const HistorySheet.panel({
    super.key,
    this.scrollingHeader,
    required this.shouldCommit,
    required this.onSelected,
  });

  /// The host's close and expand controls when there is no room to pin them.
  final Widget? scrollingHeader;

  /// Whether the original panel still owns its controller and pane.
  final bool Function()? shouldCommit;

  /// Dismiss only the opening whose selection succeeded.
  final VoidCallback? onSelected;

  @override
  State<HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<HistorySheet>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selection = 0;
  HistoryEntry? _failedEntry;
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.onSelected != null) return _browser(context, l10n, null);
    return AppDraggableBottomSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      childrenBuilder: (context, scrollController) => [
        Expanded(child: _browser(context, l10n, scrollController)),
      ],
    );
  }

  Widget _browser(
    BuildContext context,
    AppLocalizations l10n,
    ScrollController? scrollController,
  ) {
    return FocusTraversalGroup(
      policy: WidgetOrderTraversalPolicy(
        // Tab can wrap from the list back to an offscreen header.
        requestFocusCallback: (node,
            {alignmentPolicy, alignment, duration, curve}) {
          node.requestFocus();
          Scrollable.ensureVisible(node.context!, alignment: 0.5);
        },
      ),
      // Keep wrap-around traversal under this reveal policy, rather
      // than the modal route's directional keep-visible policy.
      child: FocusScope(
        child: NestedScrollView(
          controller: scrollController,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  if (widget.scrollingHeader case final header?) header,
                  if (widget.onSelected == null) ...[
                    _buildHeader(context, l10n),
                    const SizedBox(height: AppSpacing.md),
                    _buildTabBar(l10n),
                  ] else
                    Row(
                      children: [
                        Expanded(child: _buildTabBar(l10n)),
                        Consumer<HistoryProvider>(
                          builder: (context, history, _) => _SaveFavoriteButton(
                            isFavorite: history.isCurrentFavorite(),
                            onSave: () =>
                                _showSaveFavoriteDialog(context, history),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ),
            ),
          ],
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildHistoryList(context, l10n),
              _buildFavoritesList(context, l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.historyTitle,
                        style: AppTypography.headlineMedium,
                      ),
                      if (history.historyCount > 0)
                        Text(
                          l10n.historyPosition(
                            history.currentPosition,
                            history.historyCount,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodySmall,
                        ),
                    ],
                  ),
                ),
                IconButton(
                  constraints:
                      const BoxConstraints.tightFor(width: 48, height: 48),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ]),
              // Keep full-size actions on their own wrapping row. The title and
              // tabs scroll with the lists instead of consuming their viewport.
              Wrap(
                alignment: WrapAlignment.end,
                spacing: AppSpacing.sm,
                children: [
                  _NavigationButton(
                    icon: Icons.arrow_back_rounded,
                    onPressed: history.canGoBack
                        ? () => _navigateBack(context, history)
                        : null,
                    tooltip: l10n.historyGoBack,
                  ),
                  _NavigationButton(
                    icon: Icons.arrow_forward_rounded,
                    onPressed: history.canGoForward
                        ? () => _navigateForward(context, history)
                        : null,
                    tooltip: l10n.historyGoForward,
                  ),

                  // Save as favorite button
                  _SaveFavoriteButton(
                    isFavorite: history.isCurrentFavorite(),
                    onSave: () => _showSaveFavoriteDialog(context, history),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabBar(AppLocalizations l10n) {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal:
                widget.onSelected == null ? AppSpacing.lg : AppSpacing.xs,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              labelPadding: widget.onSelected == null
                  ? null
                  : const EdgeInsets.symmetric(horizontal: 4),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textSecondary,
              labelStyle: AppTypography.labelLarge,
              dividerHeight: 0,
              padding: const EdgeInsets.all(4),
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.onSelected == null) ...[
                        const Icon(Icons.history_rounded, size: 18),
                        const SizedBox(width: 6),
                      ],
                      // Flexible: the tab label sits in a bounded Row beside an
                      // icon and a count badge, and overflowed by 21-23px at
                      // 1.0x on a 360-wide screen before this.
                      Flexible(
                        child: Text(
                          l10n.historyTabHistory,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (history.historyCount > 0) ...[
                        const SizedBox(width: 4),
                        _CountBadge(count: history.historyCount),
                      ],
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.onSelected == null) ...[
                        const Icon(Icons.star_rounded, size: 18),
                        const SizedBox(width: 6),
                      ],
                      // Flexible: the tab label sits in a bounded Row beside an
                      // icon and a count badge, and overflowed by 21-23px at
                      // 1.0x on a 360-wide screen before this.
                      Flexible(
                        child: Text(
                          l10n.historyTabFavorites,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (history.favoritesCount > 0) ...[
                        const SizedBox(width: 4),
                        _CountBadge(count: history.favoritesCount),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoryList(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        if (history.historyCount == 0) {
          return _EmptyState(
            icon: Icons.explore_outlined,
            title: l10n.historyEmptyTitle,
            subtitle: l10n.historyEmptySubtitle,
          );
        }

        // Reverse to show newest first
        final entries = history.history.reversed.toList();
        final currentId = history.currentEntry?.id;

        return ListView.builder(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          itemCount: entries.length,
          itemBuilder: (context, index) {
            final entry = entries[index];
            final isCurrent = entry.id == currentId;
            return _entry(
              entry,
              index,
              child: _HistoryEntryTile(
                entry: entry,
                isCurrent: isCurrent,
                onTap: () => _select(history, entry, favorite: false),
                onSaveAsFavorite: () => _showSaveFavoriteDialog(
                  context,
                  history,
                  entry: entry,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFavoritesList(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        if (history.favoritesCount == 0) {
          return _EmptyState(
            icon: Icons.star_outline_rounded,
            title: l10n.favoritesEmptyTitle,
            subtitle: l10n.favoritesEmptySubtitle,
          );
        }

        final favorites = history.favorites.reversed.toList();

        return ListView.builder(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final entry = favorites[index];
            return _entry(
              entry,
              index,
              child: _FavoriteEntryTile(
                entry: entry,
                onTap: () => _select(history, entry, favorite: true),
                onRename: () =>
                    _showRenameFavoriteDialog(context, history, entry),
                onDelete: () => _confirmDeleteFavorite(context, history, entry),
              ),
            );
          },
        );
      },
    );
  }

  Widget _entry(HistoryEntry entry, int index, {required Widget child}) {
    if (widget.onSelected == null) {
      return FadeIn(delay: Duration(milliseconds: index * 30), child: child);
    }
    // Scrolling the panel must not leave later rows invisible but tappable
    // for several seconds while their index-based sheet animation waits.
    return Column(children: [
      child,
      if (identical(entry, _failedEntry))
        Semantics(
          liveRegion: true,
          child: Text(AppLocalizations.of(context)!.historyReplayFailed),
        ),
    ]);
  }

  bool _ownsController(FractalController controller) =>
      mounted &&
      (ModalRoute.of(context)?.isCurrent ?? true) &&
      identical(context.read<FractalController>(), controller);

  Future<bool> _navigateBack(BuildContext context, HistoryProvider history) {
    final controller = context.read<FractalController>();
    return history.replayBack(controller,
        shouldCommit: () => _ownsController(controller));
  }

  Future<bool> _navigateForward(BuildContext context, HistoryProvider history) {
    final controller = context.read<FractalController>();
    return history.replayForward(controller,
        shouldCommit: () => _ownsController(controller));
  }

  Future<void> _select(
    HistoryProvider history,
    HistoryEntry entry, {
    required bool favorite,
  }) async {
    final controller = context.read<FractalController>();
    final selection = ++_selection;
    bool ownsSelection() =>
        selection == _selection &&
        _ownsController(controller) &&
        identical(context.read<HistoryProvider>(), history) &&
        (widget.shouldCommit?.call() ?? true);
    if (!ownsSelection()) return;
    // The floating panel leaves the canvas interactive. Refresh its opening
    // baseline before replayFavorite cancels any debounced pan or zoom. Do
    // not repopulate cleared history or change the cursor for a recent jump.
    if (favorite && widget.onSelected != null && history.currentEntry != null) {
      history.recordLocation(
        moduleId: controller.module.id,
        view: controller.view,
        params: controller.params,
        immediate: true,
      );
    }
    bool accepted;
    try {
      final replay = favorite ? history.replayFavorite : history.replayEntry;
      accepted = await replay(entry, controller, shouldCommit: ownsSelection);
    } on Exception {
      if (widget.onSelected == null) rethrow;
      accepted = false;
    }
    // A successful replay may itself change the panel owner's module.
    if (!mounted || selection != _selection) return;
    if (accepted) {
      widget.onSelected?.call();
    } else if (widget.onSelected != null && ownsSelection()) {
      setState(() => _failedEntry = entry);
    }
  }

  void _showSaveFavoriteDialog(
    BuildContext context,
    HistoryProvider history, {
    HistoryEntry? entry,
  }) {
    final l10n = AppLocalizations.of(context)!;
    _nameController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) => AppDialog(
        icon: Icons.star_rounded,
        title: l10n.saveFavoriteTitle,
        content: TextField(
          controller: _nameController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l10n.favoritePlaceholder,
            prefixIcon: const Icon(Icons.star_rounded),
          ),
          onSubmitted: (_) => _saveFavorite(dialogContext, history, entry),
        ),
        cancelLabel: l10n.buttonCancel,
        onCancel: () => Navigator.pop(dialogContext),
        confirmLabel: l10n.buttonSave,
        onConfirm: () => _saveFavorite(dialogContext, history, entry),
      ),
    );
  }

  void _saveFavorite(
    BuildContext context,
    HistoryProvider history,
    HistoryEntry? entry,
  ) {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    if (entry != null) {
      history.saveAsFavorite(entry, name);
    } else {
      history.saveCurrentAsFavorite(
        name,
        controller: widget.onSelected == null
            ? null
            : this.context.read<FractalController>(),
      );
    }

    Navigator.pop(context);
  }

  void _showRenameFavoriteDialog(
    BuildContext context,
    HistoryProvider history,
    HistoryEntry entry,
  ) {
    final l10n = AppLocalizations.of(context)!;
    _nameController.text = entry.name ?? '';

    showDialog(
      context: context,
      builder: (dialogContext) => AppDialog(
        icon: Icons.edit_rounded,
        title: l10n.renameFavoriteTitle,
        content: TextField(
          controller: _nameController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l10n.favoritePlaceholder,
            prefixIcon: const Icon(Icons.edit_rounded),
          ),
          onSubmitted: (_) {
            final newName = _nameController.text.trim();
            if (newName.isNotEmpty) {
              history.renameFavorite(entry.id, newName);
            }
            Navigator.pop(dialogContext);
          },
        ),
        cancelLabel: l10n.buttonCancel,
        onCancel: () => Navigator.pop(dialogContext),
        confirmLabel: l10n.buttonSave,
        onConfirm: () {
          final newName = _nameController.text.trim();
          if (newName.isNotEmpty) {
            history.renameFavorite(entry.id, newName);
          }
          Navigator.pop(dialogContext);
        },
      ),
    );
  }

  void _confirmDeleteFavorite(
    BuildContext context,
    HistoryProvider history,
    HistoryEntry entry,
  ) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AppDialog(
        icon: Icons.delete_rounded,
        iconGradient: const LinearGradient(
          colors: [AppColors.error, AppColors.warning],
        ),
        title: l10n.deleteFavoriteTitle,
        content: Text(l10n.deleteFavoriteMessage(entry.name ?? '')),
        cancelLabel: l10n.buttonCancel,
        onCancel: () => Navigator.pop(dialogContext),
        confirmLabel: l10n.buttonDelete,
        destructiveConfirm: true,
        onConfirm: () {
          history.removeFavorite(entry.id);
          Navigator.pop(dialogContext);
        },
      ),
    );
  }
}

/// Navigation button for back/forward.
class _NavigationButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;

  const _NavigationButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return _SheetIconButton(
      tooltip: tooltip,
      onTap: onPressed,
      backgroundColor: onPressed != null
          ? AppColors.surfaceVariant
          : AppColors.surfaceVariant.withValues(alpha: 0.5),
      icon: icon,
      iconColor: onPressed != null
          ? AppColors.textPrimary
          : AppColors.textMuted.withValues(alpha: 0.5),
    );
  }
}

/// Save as favorite button.
class _SaveFavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onSave;

  const _SaveFavoriteButton({
    required this.isFavorite,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _SheetIconButton(
      tooltip: isFavorite ? l10n.alreadyFavorite : l10n.saveAsFavorite,
      onTap: isFavorite ? null : onSave,
      backgroundColor: isFavorite
          ? AppColors.primary.withValues(alpha: 0.2)
          : AppColors.surfaceVariant,
      icon: isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
      iconColor: isFavorite ? AppColors.primary : AppColors.textSecondary,
    );
  }
}

/// Shared 40×40 rounded icon button shell used by the history header buttons.
///
/// The chrome (tooltip, Material + InkWell with radius 10, centered 20px icon)
/// is identical across buttons; callers supply the colors, icon, tooltip, and
/// tap handler.
class _SheetIconButton extends StatelessWidget {
  final String tooltip;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final IconData icon;
  final Color iconColor;

  const _SheetIconButton({
    required this.tooltip,
    required this.backgroundColor,
    required this.onTap,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final targetSize = AccessibleSizing.minTouchTarget +
        Theme.of(context).visualDensity.baseSizeAdjustment.dx.clamp(0, 8);
    // The tappable area is 48 while the coloured pill stays 40, so the chrome is
    // unchanged. It was a flat 40x40 before, which failed the minimum target —
    // and went unnoticed because the earlier audit caught these buttons in their
    // disabled state, where they carry no tap semantics for a guideline to check.
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(targetSize / 2),
          child: SizedBox.square(
            dimension: targetSize,
            child: Center(
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small count badge.
class _CountBadge extends StatelessWidget {
  final int count;

  const _CountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        // The selected tab itself uses primary. Keep its count visible.
        color: Colors.black38,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count.toString(),
        style: AppTypography.labelSmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Empty state placeholder.
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    // Centred when it fits, scrollable when it does not: the 64px icon plus two
    // lines of copy overflowed the tab body by up to 68px on a short screen.
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 64,
                    color: AppColors.textMuted.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    title,
                    style: AppTypography.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _moduleName(BuildContext context, String moduleId) {
  final registry = context.read<FractalController>().registry;
  final module = registry.modules.where((m) => m.id == moduleId).firstOrNull;
  return module?.displayName(AppLocalizations.of(context)!) ?? moduleId;
}

// Only unnamed labels start with the stored ID. Keep the model's zoom format.
String _entryLabel(HistoryEntry entry, String moduleName) =>
    entry.name ?? entry.displayLabel.replaceFirst(entry.moduleId, moduleName);

/// History entry list tile.
class _HistoryEntryTile extends StatelessWidget {
  final HistoryEntry entry;
  final bool isCurrent;
  final VoidCallback onTap;
  final VoidCallback onSaveAsFavorite;

  const _HistoryEntryTile({
    required this.entry,
    required this.isCurrent,
    required this.onTap,
    required this.onSaveAsFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final timeFormat =
        DateFormat.Hm(Localizations.localeOf(context).languageCode);
    final dateFormat =
        DateFormat.MMMd(Localizations.localeOf(context).languageCode);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: isCurrent
            ? AppColors.primary.withValues(alpha: 0.15)
            : AppColors.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: isCurrent
            ? Border.all(color: AppColors.primary.withValues(alpha: 0.5))
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                // Module icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? AppColors.primary.withValues(alpha: 0.2)
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _getModuleIcon(entry.moduleId),
                    size: 20,
                    color:
                        isCurrent ? AppColors.primary : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _entryLabel(entry, _moduleName(context, entry.moduleId)),
                        style: AppTypography.titleMedium.copyWith(
                          color: isCurrent
                              ? AppColors.primary
                              : AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${dateFormat.format(entry.visitedAt)} ${timeFormat.format(entry.visitedAt)}',
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),

                // Current indicator or save button
                if (isCurrent)
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.historyCurrentLocation,
                        style: AppTypography.labelSmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                else
                  Builder(
                    builder: (context) {
                      final l10n = AppLocalizations.of(context)!;
                      return IconButton(
                        icon: const Icon(Icons.star_outline_rounded, size: 20),
                        color: AppColors.textMuted,
                        onPressed: onSaveAsFavorite,
                        tooltip: l10n.historySaveAsFavorite,
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getModuleIcon(String moduleId) {
    switch (moduleId) {
      case 'mandelbrot':
        return Icons.blur_circular_rounded;
      case 'julia':
        return Icons.auto_awesome;
      case 'mandelbulb':
        return Icons.view_in_ar_rounded;
      case 'burning_ship':
        return Icons.local_fire_department_rounded;
      case 'phoenix':
        return Icons.whatshot_rounded;
      default:
        return Icons.grain_rounded;
    }
  }
}

/// Favorite entry list tile.
class _FavoriteEntryTile extends StatelessWidget {
  final HistoryEntry entry;
  final VoidCallback onTap;
  final VoidCallback onRename;
  final VoidCallback onDelete;

  const _FavoriteEntryTile({
    required this.entry,
    required this.onTap,
    required this.onRename,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final moduleName = _moduleName(context, entry.moduleId);
    final date = DateFormat.yMMMd(Localizations.localeOf(context).languageCode)
        .format(entry.visitedAt);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                // Star icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.star_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _entryLabel(entry, moduleName),
                        style: AppTypography.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        entry.name == null ? date : '$moduleName • $date',
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),

                // Actions
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert_rounded,
                    size: 20,
                    color: AppColors.textMuted,
                  ),
                  itemBuilder: (context) {
                    final l10n = AppLocalizations.of(context)!;
                    return [
                      PopupMenuItem(
                        value: 'rename',
                        child: Row(
                          children: [
                            const Icon(Icons.edit_rounded, size: 18),
                            const SizedBox(width: 8),
                            Text(l10n.historyRename),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            const Icon(Icons.delete_rounded,
                                size: 18, color: AppColors.error),
                            const SizedBox(width: 8),
                            Text(l10n.historyDelete,
                                style: const TextStyle(color: AppColors.error)),
                          ],
                        ),
                      ),
                    ];
                  },
                  onSelected: (value) {
                    if (value == 'rename') {
                      onRename();
                    } else if (value == 'delete') {
                      onDelete();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
