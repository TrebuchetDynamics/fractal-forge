import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';

/// The phone-landscape breakpoint shared by the catalog and viewer.
bool isShortLandscape(Size viewport) =>
    viewport.width > viewport.height && viewport.height < 500;

/// Where one viewer control surface is drawn, or that it is not drawn.
enum ViewerChromeSlot {
  /// The surface is not drawn.
  hidden,

  /// The surface is drawn at a fixed offset in the viewer stack.
  fixed,

  /// The surface is drawn inside the shared scroll column, below the header.
  ///
  /// Only the tools region uses this slot. When it does, it also draws the
  /// header at the top of its own column, because the header cannot stay fixed
  /// on a viewport that short.
  scrolled,
}

/// One computed layout for the viewer's control surfaces.
///
/// The viewer used to combine five flags inline across thirteen stacked
/// regions. This value type owns that arithmetic, so the short-viewport rules
/// can be asserted as data instead of by pumping a whole viewer at every size.
@immutable
final class ViewerChromeLayout {
  const ViewerChromeLayout({
    required this.header,
    required this.tools,
    required this.hudVisible,
    this.reportInHeader = false,
    required this.hudHeight,
    required this.hudFullHeight,
  });

  /// Space between the safe edge and the square toolbar targets.
  static const toolbarMargin = 8.0;

  /// Keep the upper canvas usable for recording keyframes. The shared panel
  /// scales preferred heights at large text; Play scrolls or expands instead.
  static Size playPanelSize(TextScaler scaler) =>
      Size(400, 370 / math.max(1, scaler.scale(12) / 12));

  /// Computes the layout from the viewer's current inputs.
  ///
  /// [usesCoreChrome] is the catalog-family gate. [showsCoreChrome] is the same
  /// gate with fullscreen-unobtrusive removed. [canPop] allows a back header for
  /// other families and for routes that capture instead of navigating.
  factory ViewerChromeLayout.compute({
    required double viewportHeight,
    required double topInset,
    required double bottomInset,
    required double overlayTop,
    required double normalHudHeight,
    required double minimumUsableHudHeight,
    required double compactRowHeight,
    double? railMinimumHeight,
    double toolbarWidth = double.infinity,
    double debugReportTarget = 0,
    double autoExplorePillHeight = 0,
    required bool usesCoreChrome,
    required bool showsCoreChrome,
    bool hasZoomReadout = false,
    required bool controlsVisible,
    required bool hasTools,
    required bool canPop,
    required bool captureMode,
  }) {
    final hudFullHeight = normalHudHeight < minimumUsableHudHeight;
    final hudHeight = hudFullHeight
        ? math.max(0.0, viewportHeight - topInset)
        : normalHudHeight;

    // The rail needs one scrolling target, plus room for Report in debug mode.
    final minimumToolsHeight = (railMinimumHeight == null
            ? compactRowHeight
            : railMinimumHeight + debugReportTarget) +
        ViewerOverlaySlots.statusExtent(autoExplorePillHeight);
    final availableHeight = viewportHeight - overlayTop - bottomInset;
    final toolsScrolled = availableHeight < minimumToolsHeight;

    // A full-height HUD owns the viewport, and a scrolled tools column draws the
    // header itself, so neither may also place a fixed header.
    final headerHidden = (controlsVisible && hudFullHeight) ||
        (toolsScrolled && showsCoreChrome && !controlsVisible);
    final headerShown =
        showsCoreChrome || hasZoomReadout || (!captureMode && canPop);
    final toolsShown = showsCoreChrome && !controlsVisible && hasTools;

    return ViewerChromeLayout(
      header: !headerShown || headerHidden
          ? ViewerChromeSlot.hidden
          : ViewerChromeSlot.fixed,
      tools: !toolsShown
          ? ViewerChromeSlot.hidden
          : (toolsScrolled
              ? ViewerChromeSlot.scrolled
              : ViewerChromeSlot.fixed),
      // Prefer the header if pinning Report would leave fewer than two
      // targets in the scrollable strip.
      reportInHeader: toolsShown &&
          debugReportTarget > 0 &&
          (railMinimumHeight == null
              ? toolbarWidth < 3 * debugReportTarget
              : availableHeight < minimumToolsHeight + debugReportTarget),
      hudVisible: usesCoreChrome && controlsVisible,
      hudHeight: hudHeight,
      hudFullHeight: hudFullHeight,
    );
  }

  /// Placement of the viewer header.
  final ViewerChromeSlot header;

  /// Placement of the tools region.
  final ViewerChromeSlot tools;

  /// Whether Report needs its own header slot instead of a pinned rail cell.
  final bool reportInHeader;

  /// Whether the controls HUD is drawn.
  final bool hudVisible;

  /// Height of the HUD region, before it builds itself.
  final double hudHeight;

  /// Whether the HUD takes the viewport because it cannot fit its minimum.
  final bool hudFullHeight;

  /// Whether the tools region scrolls with the header.
  bool get toolsScrolled => tools == ViewerChromeSlot.scrolled;
}

/// Named placements for the viewer's overlay layers.
///
/// Each layer used to re-derive its own anchor from the safe insets. This value
/// type owns the anchors, so a new overlay names a slot and the order of the
/// layers stays visible in one place.
@immutable
final class ViewerOverlaySlots {
  const ViewerOverlaySlots({
    required this.insets,
    required this.overlayTop,
    required this.bottomPadding,
  });

  final EdgeInsets insets;

  /// First usable line below the header; banners and status chips start here.
  final double overlayTop;
  final double bottomPadding;

  static const statusPadding = 12.0;

  static double statusExtent(double height) =>
      height == 0 ? 0 : height + 2 * statusPadding;

  /// Full-width layer under the system status bar. Used by the header.
  Widget topFullWidth(Widget child) => Positioned(
        top: insets.top + 8,
        left: insets.left + 12,
        right: insets.right + 12,
        child: child,
      );

  /// Narrow trailing layer below the header. Used by banners and chips.
  Widget topTrailing(Widget child, {double? maxWidth = 240}) =>
      PositionedDirectional(
        top: overlayTop,
        end: 12,
        child: Padding(
          padding: insets.copyWith(top: 0, bottom: 0),
          child: maxWidth == null
              ? child
              : ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: child,
                ),
        ),
      );

  /// Status pill on the canvas above the tools rail, away from the exit action.
  Widget bottomLeading(
    Widget child, {
    required double toolsClearance,
    double trailingButtonWidth = 0,
  }) =>
      PositionedDirectional(
        bottom: insets.bottom + toolsClearance,
        start: 0,
        end: trailingButtonWidth == 0 ? 0 : AppSpacing.lg + trailingButtonWidth,
        child: leadingStatus(child),
      );

  /// A canvas row next to chrome that owns its own vertical space.
  Widget leadingStatus(Widget child) => Padding(
        padding: EdgeInsets.fromLTRB(insets.left + statusPadding, statusPadding,
            insets.right + statusPadding, statusPadding),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: child,
          ),
        ),
      );

  /// Bottom trailing floating action. Used by the fullscreen exit control.
  Widget bottomTrailing(Widget child) => PositionedDirectional(
        end: AppSpacing.lg,
        bottom: bottomPadding + AppSpacing.xl,
        child: Padding(
          padding: insets.copyWith(top: 0, bottom: 0),
          child: child,
        ),
      );
}
