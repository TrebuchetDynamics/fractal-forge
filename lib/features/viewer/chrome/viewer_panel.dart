import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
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
  ViewerPanelHost({required this.owner, required this.changed});

  /// Read the current editing destination, including after asynchronous work.
  final Object Function() owner;

  /// Rebuild the viewer's existing overlay stack.
  final VoidCallback changed;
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
  /// omit it for keyboard commands without a visible source.
  void show({
    required Object tool,
    required String title,
    required FocusNode? trigger,
    required Size preferredSize,
    bool header = false,
    required Widget Function(BuildContext, ViewerPanel) builder,
    ValueChanged<ViewerPanelClose>? onClose,
  }) {
    if (_disposed) return;
    final old = _active;
    _generation++;
    _active = ViewerPanel._(
      this,
      owner(),
      tool,
      title,
      trigger,
      preferredSize,
      header,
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
    this._builder,
    this._onClose,
  );
  final ViewerPanelHost _host;
  final Object _owner;
  final String _title;
  final FocusNode? _trigger;
  final Size _size;
  final bool _header;
  final Widget Function(BuildContext, ViewerPanel) _builder;
  final ValueChanged<ViewerPanelClose>? _onClose;

  /// Stable identity used by toolbar highlights.
  final Object tool;

  /// Check before applying any asynchronous result or controller edit.
  bool get isCurrent => _host.active == this && _host.owner() == _owner;

  /// Whether the user requested the taller scrolling layout.
  bool get expanded => _expanded;
  bool _expanded = false;

  Rect? _slider;

  /// Clip to a slider row during a drag without moving its input target. Pass
  /// the row's context on start and null on end (including cancellation).
  void isolateSlider(BuildContext? row) {
    if (!isCurrent) return;
    if (row == null) {
      _slider = null;
    } else {
      final surface = row.findAncestorStateOfType<_ViewerPanelSurfaceState>()!;
      final box = row.findRenderObject()! as RenderBox;
      _slider = box.localToGlobal(Offset.zero,
              ancestor: surface.context.findRenderObject()) &
          box.size;
    }
    _host.changed();
  }

  void _expand(bool value) {
    if (!isCurrent || _expanded == value) return;
    _expanded = value;
    _host.changed();
  }

  /// Dismiss only this opening. Explicit dismissal returns keyboard focus.
  void close([ViewerPanelClose reason = ViewerPanelClose.close]) {
    if (_host.active != this) return;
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

  void _inside(PointerDownEvent event) => _insidePointer = event.pointer;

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

class _SliderClip extends CustomClipper<Rect> {
  const _SliderClip(this.bounds);
  final Rect bounds;

  @override
  Rect getClip(Size size) => bounds;

  @override
  bool shouldReclip(_SliderClip oldClipper) => oldClipper.bounds != bounds;
}

/// Paint inside a Positioned.fill in the viewer Stack. Only the panel hits.
class ViewerPanelSurface extends StatefulWidget {
  /// Each opening gets independent focus, animation and scroll state.
  ViewerPanelSurface({required this.panel}) : super(key: ObjectKey(panel));

  /// Editor owned by this surface.
  final ViewerPanel panel;

  @override
  State<ViewerPanelSurface> createState() => _ViewerPanelSurfaceState();
}

class _ViewerPanelSurfaceState extends State<ViewerPanelSurface> {
  ViewerPanel get panel => widget.panel;
  Rect? _anchor;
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
      var visible = origin & context.size!;
      // The short layout may nest a scrolling rail inside a scrolling header.
      for (var parent = box.parent; parent != null; parent = parent.parent) {
        if (parent is RenderBox && parent is RenderAbstractViewport) {
          visible = visible.intersect(
            parent.localToGlobal(Offset.zero) & parent.size,
          );
        }
      }
      if (!bounds.overlaps(visible))
        return panel.close(ViewerPanelClose.detached);
      final local = bounds.shift(-origin);
      final centerVisible = visible.contains(bounds.center);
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
        final safe = insets.deflateRect(Offset.zero & size).deflate(8);
        if (safe.isEmpty) return const SizedBox.expand();
        final side = !panel._header && isShortLandscape(size);
        final (cap, fraction) = switch (panel._size.width) {
          <= 320 => (320.0, .35),
          <= 400 => (400.0, .5),
          _ => (520.0, .65),
        };
        final scale = media.textScaler.scale(12) / 12;
        final compact = !panel.expanded && scale <= 1;
        var width = math.min(safe.width, math.min(cap, panel._size.width));
        var height = panel.expanded
            ? safe.height
            : math.min(
                safe.height,
                compact
                    ? math.min(
                        panel._size.height,
                        math.max(124.0, safe.height * fraction),
                      )
                    : panel._size.height * scale,
              );
        const gap = 10.0;
        var left = safe.center.dx - width / 2;
        var top = safe.bottom - height;
        Offset? pointer;
        if (anchor != null && side) {
          final right = anchor.center.dx < safe.center.dx;
          final edge = right ? anchor.right + gap : anchor.left - gap;
          final available = right ? safe.right - edge : edge - safe.left;
          if (available >= math.min(width, 220)) {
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
          final below = safe.bottom - anchor.bottom - gap;
          final up = panel._header
              ? below < target + 56 && above > below
              : above >= target + 56 || above >= below;
          final edge = up ? anchor.top - gap : anchor.bottom + gap;
          final limit = up && compact && cap == 320 && size.height > size.width
              ? math.max(safe.top, size.height * .64)
              : safe.top;
          final available = up ? edge - limit : below;
          // Preserve the toolbar and pointer when possible. Otherwise use the
          // safe edge, not a tiny list hidden behind a pinned title.
          if (available >= target + 56 &&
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
        final title = GestureDetector(
          key: const Key('viewerPanelHandle'),
          behavior: HitTestBehavior.opaque,
          onVerticalDragStart: (_) => _drag = 0,
          onVerticalDragUpdate: (d) => _drag += d.delta.dy,
          onVerticalDragEnd: (_) {
            if (_drag.abs() >= 12) panel._expand(_drag < 0);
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
          autofocus: true,
          constraints: BoxConstraints.tightFor(width: target, height: target),
          icon: const Icon(Icons.close_rounded),
          onPressed: panel.close,
        );
        final body = Material(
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
            children: [
              SizedBox(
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
                        onPressed: () => panel._expand(!panel.expanded),
                      ),
                    if (width > target) Expanded(child: title),
                    Flexible(flex: width > target ? 0 : 1, child: close),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  primary: false,
                  child: panel._builder(context, panel),
                ),
              ),
            ],
          ),
        );
        return ClipRect(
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
                  left: left,
                  top: top,
                  width: width,
                  height: height,
                  child: Listener(
                    behavior: HitTestBehavior.opaque,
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
              ],
            ));
      },
    );
  }
}
