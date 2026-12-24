import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';

/// The viewer-local panel slot for tests that mount only the toolbar.
class ToolbarPanelHarness extends StatefulWidget {
  const ToolbarPanelHarness(this.builder, {super.key, this.withShare = false});
  final bool withShare;
  final FractalViewControls Function(ViewerPanelHost host) builder;

  @override
  State<ToolbarPanelHarness> createState() => _ToolbarPanelHarnessState();
}

class _ToolbarPanelHarnessState extends State<ToolbarPanelHarness> {
  late final host = ViewerPanelHost(
    owner: () => this,
    changed: () => setState(() {}),
  );

  @override
  void dispose() {
    host.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tools = widget.builder(host);
    return Stack(
      children: [
        tools,
        if (widget.withShare)
          PositionedDirectional(
            top: 0,
            end: 0,
            child: tools.buildShareButton(context),
          ),
        if (host.active case final panel?)
          Positioned.fill(child: ViewerPanelSurface(panel: panel)),
      ],
    );
  }
}
