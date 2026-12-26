import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/coupled_logistic_lattice.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/l10n/messages.dart';

import '../../cpu/cpu_fractal_renderer.dart';

/// Freeze numeric controls and camera before asynchronous capture.
LatticeFrame latticeFrameFor(FractalRenderState state) {
  final pan = state.view.pan;
  return LatticeFrame(state.params, pan.x, pan.y, state.view.zoom);
}

/// Both the viewer and exports freeze the same finite fields. A null result
/// leaves the selected module on its usual shader path.
LatticeRaster? latticeRasterFor(
  FractalModule module,
  FractalRenderState state,
) {
  if (module.id == coupledLogisticId) return latticeFrameFor(state);
  if (usesElementaryCaGrid(
    module.id,
    state.params,
    shaderAsset: module.shaderAsset,
  )) {
    return ElementaryCaFrame.fromState(state);
  }
  return null;
}

/// Rasterize large captures away from the UI isolate on native platforms.
extension LatticeCapture on LatticeRaster {
  /// The caller owns the returned image.
  Future<ui.Image> image(int width, int height) async {
    final bytes = width * height > 512 * 512
        ? await compute(_raster, (this, width, height))
        : rgba(width, height);
    return CpuRenderFrame(rgba: bytes, width: width, height: height).toImage();
  }

  /// Rerender at the requested resolution, never resize a mutable screenshot.
  Future<Uint8List> png(int width, int height) async {
    final rendered = await image(width, height);
    try {
      return Uint8List.sublistView(
        (await rendered.toByteData(format: ui.ImageByteFormat.png))!,
      );
    } finally {
      rendered.dispose();
    }
  }
}

Uint8List _raster((LatticeRaster, int, int) job) => job.$1.rgba(job.$2, job.$3);

/// A render boundary exists only for the currently requested lattice image.
class LatticeView extends StatelessWidget {
  const LatticeView({
    super.key,
    required this.frame,
    this.boundaryKey,
    this.render,
  });
  final LatticeRaster frame;
  final GlobalKey? boundaryKey;

  /// Lets widget tests deliver decoded images out of order.
  @visibleForTesting
  final Future<ui.Image> Function(int width, int height)? render;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final w = constraints.maxWidth.round(), h = constraints.maxHeight.round();
      if (w <= 0 || h <= 0) return const SizedBox.shrink();
      // Changing any input retires the old owner, including on resize. Unrelated
      // controller notifications reuse the decoded image.
      return _LatticeImage(
        key: ValueKey((frame.renderKey, w, h)),
        view: this,
        width: w,
        height: h,
      );
    },
  );
}

class _LatticeImage extends StatefulWidget {
  const _LatticeImage({
    super.key,
    required this.view,
    required this.width,
    required this.height,
  });
  final LatticeView view;
  final int width, height;

  @override
  State<_LatticeImage> createState() => _LatticeImageState();
}

class _LatticeImageState extends State<_LatticeImage> {
  ui.Image? _image;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    final render = widget.view.render ?? widget.view.frame.image;
    render(widget.width, widget.height).then(
      (image) {
        if (!mounted) {
          image.dispose();
          return;
        }
        setState(() => _image = image);
      },
      onError: (Object error, StackTrace stack) {
        if (!mounted) return;
        AppLogger.instance.error(
          'render',
          'Lattice rendering failed',
          data: {'error': error.toString(), 'stack': stack.toString()},
        );
        setState(() => _failed = true);
      },
    );
  }

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _failed
      ? Center(child: Text(messagesOf(context).cpuRenderFailed))
      : _image == null
      ? const SizedBox.expand()
      : RepaintBoundary(
          key: widget.view.boundaryKey,
          child: RawImage(
            image: _image,
            fit: BoxFit.fill,
            filterQuality: FilterQuality.none,
          ),
        );
}
