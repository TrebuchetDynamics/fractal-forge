import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import 'viewer_chrome_layout.dart';

/// Why a viewer-local editor lost ownership.
enum ViewerPanelClose {
  close,
  back,
  escape,
  outside,
  action,
  replaced,
  detached,
}

/// The single editor slot of a viewer. [owner] identifies its current pane,
/// controller and module. No route or full-screen gesture recognizer is added.
class ViewerPanelHost {
  /// Notify the viewer when its Back policy or visible editor changes.
  ViewerPanelHost({
    required this.owner,
    required this.changed,
    this.onSliderBoundary,
  });

  /// Read the current editing destination, including after asynchronous work.
  final Object Function() owner;

  /// Rebuild the viewer's existing overlay stack.
  final VoidCallback changed;

  /// Commit the current value before and after one pointer adjustment.
  final VoidCallback? onSliderBoundary;
  ViewerPanel? _active;
  bool _disposed = false;
  int _generation = 0;

  final _triggers = <Object, FocusNode>{};

  /// Stable anchors across rebuilds, reordering and toolbar scrolling.
  FocusNode trigger(Object tool) =>
      _triggers.putIfAbsent(tool, () => FocusNode(debugLabel: '$tool'));

  /// Bind a command to this viewer and destination before a menu dispatches it.
  VoidCallback bind(VoidCallback action) {
    final generation = _generation;
    final destination = owner();
    return () {
      if (!_disposed && _generation == generation && owner() == destination) {
        action();
      }
    };
  }

  /// The only panel allowed to act on the viewer.
  ViewerPanel? get active => _active;

  /// Replace in one rebuild. The trigger's live render bounds anchor the panel;
  /// omit it for keyboard commands without a visible source. Use [ownSurface]
  /// for editors with their own scrolling header and collapse controls.
  /// Supply [boundedBuilder] instead of [builder] for a body that owns its
  /// scroll views. On short screens include its header in the scroll content.
  void show({
    required Object tool,
    required String title,
    required FocusNode? trigger,
    required Size preferredSize,
    bool header = false,
    bool ownSurface = false,
    Widget Function(BuildContext, ViewerPanel)? builder,
    Widget Function(BuildContext, ViewerPanel, Widget? header)? boundedBuilder,
    ValueChanged<ViewerPanelClose>? onClose,
  }) {
    assert((builder == null) != (boundedBuilder == null));
    assert(!ownSurface || builder != null);
    if (_disposed) return;
    final old = _active;
    old?._finishSlider();
    _generation++;
    _active = ViewerPanel._(
      this,
      owner(),
      tool,
      title,
      trigger,
      preferredSize,
      header,
      ownSurface,
      boundedBuilder,
      builder,
      onClose,
    );
    old?._onClose?.call(ViewerPanelClose.replaced);
    changed();
  }

  /// Invalidate outstanding work before disposing the viewer's controllers.
  void dispose() {
    _disposed = true;
    for (final trigger in _triggers.values) {
      trigger.dispose();
    }
    _triggers.clear();
    final old = _active;
    _active = null;
    old?._onClose?.call(ViewerPanelClose.detached);
  }
}

/// One opening, not just a tool ID. Capture this object in delayed callbacks.
class ViewerPanel {
  ViewerPanel._(
    this._host,
    this._owner,
    this.tool,
    this._title,
    this._trigger,
    this._size,
    this._header,
    this._ownSurface,
    this._boundedBuilder,
    this._builder,
    this._onClose,
  );
  final ViewerPanelHost _host;
  final Object _owner;
  final String _title;
  final FocusNode? _trigger;
  final Size _size;
  final bool _header;
  final bool _ownSurface;
  final Widget Function(BuildContext, ViewerPanel, Widget?)? _boundedBuilder;
  final Widget Function(BuildContext, ViewerPanel)? _builder;
  final ValueChanged<ViewerPanelClose>? _onClose;

  /// Stable identity used by toolbar highlights.
  final Object tool;

  /// Check before applying any asynchronous result or controller edit.
  bool get isCurrent => _host.active == this && _host.owner() == _owner;

  /// Whether the user requested the taller scrolling layout.
  bool get expanded => _expanded;
  bool _expanded = false;

  BuildContext? _row;
  PointerDownEvent? _press;
  bool _dragging = false;
  Rect? _slider;

  /// True from the first slider input through release, even during pauses.
  bool get adjustingSlider => _row != null;

  /// Only the live slider row is painted during a horizontal drag.
  bool get isolatingSlider => _slider != null;

  /// Whether the trigger is in the header rather than the toolbar.
  bool get header => _header;

  /// Pair with Slider.onChangeStart/End. Only a horizontal pointer drag
  /// isolates the row, not a track tap, keyboard step or semantics action.
  void isolateSlider(BuildContext? row) {
    if (!isCurrent) return;
    if (row == null) {
      _finishSlider();
    } else if (_press != null && _row == null) {
      _host.onSliderBoundary?.call();
      _row = row;
      _clipSlider();
    }
  }

  void _clipSlider() {
    final row = _row;
    if (!_dragging || row == null) return;
    if (!row.mounted) return _finishSlider();
    final surface = row.findAncestorStateOfType<_ViewerPanelSurfaceState>()!;
    final box = row.findRenderObject()! as RenderBox;
    final bounds =
        box.localToGlobal(
          Offset.zero,
          ancestor: surface.context.findRenderObject(),
        ) &
        box.size;
    if (bounds == _slider) return;
    _slider = bounds;
    _host.changed();
  }

  void _finishSlider() {
    if (_row == null) return;
    _row = null;
    if (isCurrent) _host.onSliderBoundary?.call();
    if (_slider != null) {
      _slider = null;
      _host.changed();
    }
  }

  /// Expand or restore an editor that supplies its own header.
  void setExpanded(bool value) {
    if (!isCurrent || _expanded == value) return;
    _expanded = value;
    _host.changed();
  }

  /// Dismiss only this opening. Explicit dismissal returns keyboard focus.
  void close([ViewerPanelClose reason = ViewerPanelClose.close]) {
    if (_host.active != this) return;
    _finishSlider();
    _host._active = null;
    // An action can itself dispatch a bound command.
    if (reason != ViewerPanelClose.action) _host._generation++;
    if ((reason == ViewerPanelClose.close ||
            reason == ViewerPanelClose.back ||
            reason == ViewerPanelClose.escape) &&
        _trigger?.context?.mounted == true &&
        _trigger!.canRequestFocus) {
      _trigger.requestFocus();
    }
    _onClose?.call(reason);
    _host.changed();
  }

  final _pointers = <int>{};
  int? _insidePointer;
  PointerDownEvent? _tap;

  void _inside(PointerDownEvent event) {
    _insidePointer = event.pointer;
    _press ??= event;
  }

  /// Semantic activation may arrive without a pointer sequence. For physical
  /// taps the bubbling listener owns dismissal, including wheel cancellation.
  void canvasTap() {
    if (_pointers.isEmpty) close(ViewerPanelClose.outside);
  }

  /// A scale recognizer or wheel has claimed this sequence.
  void cancelTap() => _tap = null;

  /// Observe bubbling events after the surface, without entering the canvas
  /// gesture arena. Only a single completed, stationary outside press dismisses.
  void pointer(PointerEvent event) {
    final press = _press;
    if (press != null && press.pointer == event.pointer) {
      if (event is PointerMoveEvent &&
          !_dragging &&
          (event.position.dx - press.position.dx).abs() >
              computeHitSlop(event.kind, null)) {
        _dragging = true;
        _clipSlider();
      } else if (event is PointerCancelEvent || event is PointerUpEvent) {
        _press = null;
        _dragging = false;
        _finishSlider();
      }
    }
    if (event is PointerDownEvent) {
      _tap = _pointers.isEmpty && event.pointer != _insidePointer
          ? event
          : null;
      _insidePointer = null;
      _pointers.add(event.pointer);
    } else if (event is PointerCancelEvent || event is PointerUpEvent) {
      final down = _tap;
      _tap = null;
      // Keep the pointer registered through gesture resolution. Otherwise the
      // renderer's onTap could dismiss even after a wheel or second pointer
      // claimed the press. Toolbar actions and Back also get first refusal.
      scheduleMicrotask(() {
        _pointers.remove(event.pointer);
        if (down?.pointer == event.pointer && event is PointerUpEvent) {
          close(ViewerPanelClose.outside);
        }
      });
    } else if (event is PointerMoveEvent &&
        _tap != null &&
        (event.position - _tap!.position).distance >
            computeHitSlop(event.kind, null)) {
      cancelTap();
    } else if (event is PointerSignalEvent) {
      cancelTap();
    }
  }

  /// Re-read the source after a scroll notification has finished layout.
  void reposition() => _measure?.call();
  VoidCallback? _measure;
}

// Center on the trigger, clamping to the top or bottom of the slot for
// header and toolbar pointers respectively.
class _PanelHeightLayout extends SingleChildLayoutDelegate {
  const _PanelHeightLayout(this.anchorY);

  final double? anchorY;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.copyWith(minHeight: 0);

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final space = size.height - childSize.height;
    final center = anchorY;
    return Offset(
      0,
      center == null ? space : (center - childSize.height / 2).clamp(0.0, space),
    );
  }

  @override
  bool shouldRelayout(_PanelHeightLayout oldDelegate) =>
      anchorY != oldDelegate.anchorY;
}

class _SliderClip extends CustomClipper<RRect> {
  const _SliderClip(this.bounds);
  final Rect bounds;

  @override
  RRect getClip(Size size) =>
      RRect.fromRectAndRadius(bounds.inflate(4), const Radius.circular(10));

  @override
  bool shouldReclip(_SliderClip oldClipper) => oldClipper.bounds != bounds;
}

/// Paint inside a Positioned.fill in the viewer Stack. Only the panel hits.
class ViewerPanelSurface extends StatefulWidget {
  /// Each opening gets independent focus, animation and scroll state.
  ViewerPanelSurface({
    required this.panel,
    this.preview,
    this.chromeClearance = EdgeInsets.zero,
  }) : super(key: ObjectKey(panel));

  /// Non-interactive artwork preview in the space left by this editor.
  final Widget? preview;

  /// Keep the catalog action and toolbar reachable even on expansion.
  final EdgeInsets chromeClearance;

  /// Editor owned by this surface.
  final ViewerPanel panel;

  @override
  State<ViewerPanelSurface> createState() => _ViewerPanelSurfaceState();
}

class _ViewerPanelSurfaceState extends State<ViewerPanelSurface> {
  ViewerPanel get panel => widget.panel;
  Rect? _anchor;
  Size? _measuredSize;
  bool _centerVisible = false;
  bool _scheduled = false;
  double _drag = 0;

  @override
  void initState() {
    super.initState();
    panel._measure = _scheduleMeasure;
  }

  @override
  void dispose() {
    panel._measure = null;
    super.dispose();
  }

  void _scheduleMeasure() {
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!mounted) return;
      if (!panel.isCurrent) return panel.close(ViewerPanelClose.detached);
      // A resize can move the row or replace the compact editor entirely.
      panel._clipSlider();
      final trigger = panel._trigger;
      if (trigger == null) return;
      final source = trigger.context;
      final box = source?.mounted == true ? source!.findRenderObject() : null;
      if (box is! RenderBox || !box.attached || !box.hasSize) {
        return panel.close(ViewerPanelClose.detached);
      }
      final origin = (context.findRenderObject()! as RenderBox).localToGlobal(
        Offset.zero,
      );
      final bounds = box.localToGlobal(Offset.zero) & box.size;
      final size = context.size!;
      final resized = _measuredSize != null && _measuredSize != size;
      _measuredSize = size;
      var visible = origin & size;
      // The short layout may nest a scrolling rail inside a scrolling header.
      for (var parent = box.parent; parent != null; parent = parent.parent) {
        if (parent is RenderBox && parent is RenderAbstractViewport) {
          visible = visible.intersect(
            parent.localToGlobal(Offset.zero) & parent.size,
          );
        }
      }
      final centerVisible = visible.contains(bounds.center);
      // Rotation can change the toolbar axis and the IME can shorten its
      // viewport. Reveal Text once per resize instead of losing the draft.
      if (resized && widget.preview != null && !centerVisible) {
        unawaited(Scrollable.ensureVisible(source!, alignment: .5));
        _scheduleMeasure();
        return;
      }
      if (!bounds.overlaps(visible)) {
        return panel.close(ViewerPanelClose.detached);
      }
      final local = bounds.shift(-origin);
      if (local != _anchor || centerVisible != _centerVisible) {
        setState(() {
          _anchor = local;
          _centerVisible = centerVisible;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _scheduleMeasure();
    final anchor = _anchor;
    final media = MediaQuery.of(context);
    final accessibility = context.watch<AccessibilityService?>();
    final target = AccessibleSizing.touchTargetSize(
      largeTargets: accessibility?.largeTargetsEnabled == true,
    );
    final reduced =
        media.disableAnimations || accessibility?.reducedMotionEnabled == true;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!panel.isCurrent || (anchor == null && panel._trigger != null)) {
          return const SizedBox.expand();
        }
        final size = constraints.biggest;
        var insets = EdgeInsets.zero;
        for (final inset in [
          media.viewInsets,
          media.viewPadding,
          media.padding,
          media.systemGestureInsets,
        ]) {
          insets = EdgeInsets.fromLTRB(
            math.max(insets.left, inset.left),
            math.max(insets.top, inset.top),
            math.max(insets.right, inset.right),
            math.max(insets.bottom, inset.bottom),
          );
        }
        final viewport = insets.deflateRect(Offset.zero & size).deflate(8);
        if (viewport.isEmpty) return const SizedBox.expand();
        final side = !panel._header && isShortLandscape(size);
        // Side anchors already clear the rail. For a header anchor reserve
        // its width too, and include the optional zoom row on phones.
        final interior = widget.chromeClearance.deflateRect(viewport);
        final preview = widget.preview;
        // A bounded browser can scroll its header and tabs together. Keep
        // the full header clearance unless that costs the last usable row.
        final Rect artwork;
        if (panel._boundedBuilder != null) {
          final top = math.min(widget.chromeClearance.top,
              math.max(0.0, viewport.height - target));
          artwork = EdgeInsets.only(top: top).deflateRect(viewport);
        } else {
          artwork = (!side || preview != null) &&
                  interior.width >= target * 3 + 16 &&
                  interior.height >= math.min(viewport.height, target + 56)
              ? interior
              : viewport;
        }
        // An IME can leave a portrait phone with a short, wide viewport.
        // Don't try to show the draft in the narrow strip under the tool rail.
        final beside = side && artwork.width >= panel._size.width + 4 * target;
        final safe = preview != null && !beside
            ? EdgeInsets.only(top: math.min(artwork.height / 4, target))
                .deflateRect(artwork)
            : artwork;
        final (cap, fraction) = switch (panel._size.width) {
          <= 320 => (320.0, .35),
          <= 400 => (400.0, .5),
          _ => (520.0, .65),
        };
        final scale = media.textScaler.scale(12) / 12;
        final compact = !panel.expanded && scale <= 1;
        // Keep the header and one wedge row at target size, plus two lines
        // for the status and label and the 8 dp gap before the grid.
        final wedges = panel.tool == ViewerTool.kaleidoscope;
        final random = panel.tool == ViewerTool.randomFractal;
        final palette = panel.tool == ViewerTool.palette;
        final largeTargets = accessibility?.largeTargetsEnabled == true;
        final compactMinimum = wedges ? 2 * target + 56 : 124.0;
        var width = math.min(safe.width, math.min(cap, panel._size.width));
        var height = safe.height;
        if (!panel.expanded) {
          final preferred = compact
              ? math.min(
                  panel._size.height,
                  math.max(compactMinimum, viewport.height * fraction),
                )
              : panel._size.height * scale;
          height = math.min(height, random ? viewport.height * .6 : preferred);
        }
        const gap = 10.0;
        var left = safe.center.dx - width / 2;
        var top = safe.bottom - height;
        Offset? pointer;
        if (anchor != null && side) {
          final right = anchor.center.dx < safe.center.dx;
          final edge = right ? anchor.right + gap : anchor.left - gap;
          final available = right ? safe.right - edge : edge - safe.left;
          if (available >= math.min(width, target * 3 + 16)) {
            width = math.min(width, available);
            left = right ? edge : edge - width;
            top = (anchor.center.dy - height / 2).clamp(
              safe.top,
              math.max(safe.top, safe.bottom - height),
            );
            if (anchor.center.dy >= top + 20 &&
                anchor.center.dy <= top + height - 20) {
              pointer = Offset(edge, anchor.center.dy);
            }
          }
        } else if (anchor != null) {
          left = (anchor.center.dx - width / 2).clamp(
            safe.left,
            math.max(safe.left, safe.right - width),
          );
          final above = anchor.top - gap - safe.top;
          // A header can have a second row below the trigger (zoom or actions).
          final belowEdge = panel._header
              ? math.max(safe.top, anchor.bottom + gap)
              : anchor.bottom + gap;
          final below = safe.bottom - belowEdge;
          final up = panel._header
              ? below < target + 56 && above > below
              : above >= target + 56 || above >= below;
          final edge = up ? anchor.top - gap : belowEdge;
          // Random uses 60% of the inset viewport. Other narrow menus keep
          // 64% for artwork unless that would push them over the toolbar;
          // Color gives up 4% when Large Touch Targets enlarge its controls.
          final artLimit = wedges
              ? math.min(size.height * .64, edge - compactMinimum)
              : size.height * (palette && largeTargets ? .60 : .64);
          final limit = up && compact && !random && cap == 320 &&
                  size.height > size.width &&
                  (widget.chromeClearance == EdgeInsets.zero ||
                      edge - artLimit >= target + 56)
              ? math.max(safe.top, artLimit)
              : safe.top;
          final available = up ? edge - limit : below;
          // Preserve the toolbar and pointer when possible. Otherwise use the
          // safe edge, not a tiny list hidden behind a pinned title.
          if ((available >= target + 56 ||
                  (panel.header && !up && available >= target)) &&
              edge >= safe.top &&
              edge <= safe.bottom) {
            height = math.min(height, available);
            top = up ? edge - height : edge;
            if (anchor.center.dx >= left + 20 &&
                anchor.center.dx <= left + width - 20) {
              pointer = Offset(anchor.center.dx, edge);
            }
          } else if (compact && up) {
            height = math.min(
              height,
              math.max(target + 56, safe.bottom - limit),
            );
            top = safe.bottom - height;
          }
        }
        final space = beside
            ? (left > safe.center.dx - width / 2
                ? Rect.fromLTRB(safe.left, safe.top, left, safe.bottom)
                : Rect.fromLTRB(
                    left + width, safe.top, safe.right, safe.bottom))
            : Rect.fromLTRB(artwork.left, artwork.top, artwork.right, top);
        final title = GestureDetector(
          key: const Key('viewerPanelHandle'),
          behavior: HitTestBehavior.opaque,
          onVerticalDragStart: (_) => _drag = 0,
          onVerticalDragUpdate: (d) => _drag += d.delta.dy,
          onVerticalDragEnd: (_) {
            if (_drag.abs() >= 12) panel.setExpanded(_drag < 0);
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: 4,
                child: Container(
                  width: 32,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.onSurfaceVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Semantics(
                      container: true,
                      header: true,
                      child: Text(
                        panel._title,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                      )),
                ),
              ),
            ],
          ),
        );
        final close = IconButton(
          key: const Key('viewerPanelClose'),
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          autofocus: preview == null,
          constraints: BoxConstraints.tightFor(width: target, height: target),
          icon: const Icon(Icons.close_rounded),
          onPressed: panel.close,
        );
        // On short landscape screens the keyboard can leave less than two
        // targets. Let the title scroll too so an entire action stays usable.
        final scrollHeader = (preview != null || panel.header) && height < 2 * target;
        Widget header() => SizedBox(
          height: math.min(target, height),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (width >= target * 3)
                IconButton(
                  tooltip: panel.expanded
                      ? l10n.tooltipCollapse
                      : l10n.tooltipExpand,
                  constraints: BoxConstraints.tightFor(width: target),
                  icon: Icon(
                    panel.expanded
                        ? Icons.expand_more
                        : Icons.expand_less,
                  ),
                  onPressed: () => panel.setExpanded(!panel.expanded),
                ),
              if (width > target) Expanded(child: title),
              Flexible(flex: width > target ? 0 : 1, child: close),
            ],
          ),
        );
        // Controls owns its surface and search needs a bounded viewport.
        final fitHeight = !panel._ownSurface && panel._builder != null;
        Widget standardSurface() => Material(
          key: const Key('viewerPanel'),
          color: colors.surface,
          elevation: 6,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: theme.dividerTheme.color ?? colors.outlineVariant,
            ),
          ),
          child: Column(
            mainAxisSize: fitHeight ? MainAxisSize.min : MainAxisSize.max,
            children: [
              if (!scrollHeader) header(),
              Flexible(
                fit: fitHeight ? FlexFit.loose : FlexFit.tight,
                child: panel._boundedBuilder?.call(
                      context, panel, scrollHeader ? header() : null,
                    ) ??
                    SingleChildScrollView(
                      primary: false,
                      // Keep the editor under the same parent when the keyboard
                      // moves the header into or out of the scrolling content.
                      child: !panel.header && preview == null
                          ? panel._builder!(context, panel)
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (scrollHeader) header(),
                                panel._builder!(context, panel),
                              ],
                            ),
                    ),
              ),
            ],
          ),
        );
        Widget body = panel._ownSurface
            ? panel._builder!(context, panel)
            : standardSurface();
        // Keep the same subtree (including focus and scroll position) when
        // toggling. The loose scroll view only fills the slot on overflow.
        if (fitHeight) {
          body = CustomSingleChildLayout(
            delegate: _PanelHeightLayout(
              pointer == null ? null : pointer.dy - top,
            ),
            child: body,
          );
        }
        return ClipRRect(
            clipper: panel._slider == null ? null : _SliderClip(panel._slider!),
            child: Stack(
              children: [
                if (pointer != null && _centerVisible)
                  Positioned(
                    left: pointer.dx - 6,
                    top: pointer.dy - 6,
                    child: Listener(
                        onPointerDown: panel._inside,
                        child: Transform.rotate(
                          angle: math.pi / 4,
                          child: ColoredBox(
                            key: const Key('viewerPanelPointer'),
                            color: colors.surface,
                            child: const SizedBox.square(dimension: 12),
                          ),
                        )),
                  ),
                Positioned(
                  // Keep the editor and its IME connection when the pointer
                  // disappears or returns during a resize.
                  key: ObjectKey(panel),
                  left: left,
                  top: top,
                  width: width,
                  height: height,
                  child: Listener(
                    behavior: panel._ownSurface || fitHeight
                        ? HitTestBehavior.deferToChild
                        : HitTestBehavior.opaque,
                    onPointerDown: panel._inside,
                    child: TweenAnimationBuilder<double>(
                      duration: reduced ? Duration.zero : AppAnimations.fast,
                      tween: Tween(begin: 0, end: 1),
                      builder: (_, value, child) =>
                          Opacity(opacity: value, child: child),
                      child: FocusScope(autofocus: true, child: body),
                    ),
                  ),
                ),
                if (preview != null && !space.isEmpty)
                  Positioned.fromRect(rect: space, child: preview),
              ],
            ));
      },
    );
  }
}
