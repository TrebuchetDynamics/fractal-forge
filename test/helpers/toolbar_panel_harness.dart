import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';

/// The viewer-local panel slot for tests that mount only the toolbar.
class ToolbarPanelHarness extends StatefulWidget {
  const ToolbarPanelHarness(this.builder, {super.key});
  final Widget Function(ViewerPanelHost host) builder;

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
  Widget build(BuildContext context) => Stack(
        children: [
          widget.builder(host),
          if (host.active case final panel?)
            Positioned.fill(child: ViewerPanelSurface(panel: panel)),
        ],
      );
}
