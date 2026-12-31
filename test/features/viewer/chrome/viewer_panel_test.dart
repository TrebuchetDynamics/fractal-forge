import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';
import 'package:flutter_fractals/features/viewer/rendering/compare_renderer.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/viewer_test_app.dart';

void main() {
  final panel = find.byKey(const Key('viewerPanel'));
  Future<void> openPhoneTool(
    WidgetTester tester,
    String key, {
    bool reduced = false,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'accessibility_reduced_motion': reduced,
    });
    await tester.pumpWidget(
      await viewerTestApp(
        theme: await viewerPhoneTheme(tester),
        home: const FractalViewerScreen(),
      ),
    );
    await tester.pumpAndSettle();
    final tool = find.byKey(ValueKey(key));
    await tester.ensureVisible(tool);
    await tester.pumpAndSettle();
    if (key == 'viewerExportButton') {
      await tester.tap(tool);
    } else {
      await tester.longPress(tool);
    }
  }

  for (final share in [false, true]) {
    testWidgets(
      'expanded ${share ? 'Share' : 'Kaleidoscope'} ends at its controls',
      (tester) async {
        await openPhoneTool(
          tester,
          share ? 'viewerExportButton' : 'viewerKaleidoscopeFab',
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Expand'));
        await tester.pumpAndSettle();
        final last = share
            ? find.byKey(const Key('exportWallpaperButton'))
            : find.byType(ChoiceChip).last;
        final bounds = tester.getRect(panel);
        expect(
          bounds.bottom - tester.getRect(last).bottom,
          inInclusiveRange(0, 24),
        );
        final pointer = find.byKey(const Key('viewerPanelPointer'));
        expect(
          tester.getCenter(pointer).dy,
          share ? bounds.top : bounds.bottom,
        );
      },
    );
  }

  testWidgets('expanded Random leaves the unused slot to the canvas', (
    tester,
  ) async {
    await openPhoneTool(tester, 'viewerRandomFractalFab');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Expand'));
    await tester.pumpAndSettle();
    final point = tester.getRect(panel).topCenter - const Offset(0, 40);
    final canvas = find.byType(FractalRenderer);
    final rect = tester.getRect(canvas);
    final alignment = Alignment(0, 2 * (point.dy - rect.top) / rect.height - 1);
    expect(canvas.hitTestable(at: alignment), findsOneWidget);
    await tester.tapAt(point);
    await tester.pumpAndSettle();
    expect(panel, findsNothing);
  });

  testWidgets(
    'reduced motion shows Random at final height on the first frame',
    (tester) async {
      await openPhoneTool(tester, 'viewerRandomFractalFab', reduced: true);
      await tester.pump();
      final initial = tester.getRect(panel);
      final fade = find.ancestor(of: panel, matching: find.byType(Opacity));
      expect(tester.widget<Opacity>(fade.first).opacity, 1);
      final last = find.byKey(const Key('randomOption_categories'));
      expect(
        initial.bottom - tester.getRect(last).bottom,
        inInclusiveRange(0, 24),
      );
      await tester.pumpAndSettle();
      expect(tester.getRect(panel), initial);
    },
  );

  testWidgets('one panel: replace, resize, scroll, expand and change pane', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 600);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final paneB = FractalController(ModuleRegistry());
    addTearDown(paneB.dispose);
    final first = FocusNode(), second = FocusNode();
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    var pane = 0;
    late StateSetter rebuild;
    final host = ViewerPanelHost(
      owner: () => pane,
      changed: () => rebuild(() {}),
    );
    addTearDown(host.dispose);
    final reasons = <ViewerPanelClose>[];
    var quick = 0;
    Widget trigger(String id, FocusNode node) => GestureDetector(
          key: ValueKey(id),
          behavior: HitTestBehavior.opaque,
          onTap: () => quick++,
          onLongPress: () => host.show(
            tool: id,
            header: true,
            title: id,
            trigger: node,
            preferredSize: const Size(320, 180),
            onClose: reasons.add,
            builder: (_, panel) =>
                const SizedBox(height: 900, child: Text('Scrollable')),
          ),
          child: Focus(
            focusNode: node,
            child: const SizedBox.square(dimension: 56),
          ),
        );
    final a = GlobalKey(), b = GlobalKey();
    await tester.pumpWidget(
      await viewerTestApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            rebuild = setState;
            return Scaffold(
              body: Stack(
                children: [
                  const SizedBox.expand(),
                  Positioned.fill(
                    child: CompareRenderer(
                      keyA: a,
                      keyB: b,
                      controllerB: paneB,
                      sliderMode: false,
                      divider: .5,
                      activePane: pane,
                      onPanelTap: host.active?.canvasTap,
                      onDividerChanged: (_) {},
                      onActivePaneChanged: (value) =>
                          setState(() => pane = value),
                      onOpenControls: () {},
                      onOpenPresets: () {},
                      onOpenExport: () {},
                      freezeFrame: true,
                    ),
                  ),
                  Row(
                    children: [
                      trigger('first', first),
                      trigger('second', second),
                    ],
                  ),
                  if (host.active case final panel?)
                    Positioned.fill(child: ViewerPanelSurface(panel: panel)),
                ],
              ),
            );
          },
        ),
      ),
    );
    await tester.longPress(find.byKey(const Key('first')));
    await tester.pumpAndSettle();
    final old = host.active!;
    final surface = find.byKey(const Key('viewerPanel'));
    expect(tester.getRect(surface).top, greaterThan(56));
    expect(
      tester.getCenter(find.byKey(const Key('viewerPanelPointer'))).dy,
      lessThanOrEqualTo(tester.getRect(surface).top),
    );
    final delayed = host.bind(() => quick++);
    await tester.longPress(find.byKey(const Key('second')));
    await tester.pumpAndSettle();
    await Future.microtask(delayed);
    expect(quick, 0);
    expect(surface, findsOneWidget);
    expect(reasons, [ViewerPanelClose.replaced]);
    old.close();
    expect(host.active!.tool, 'second');
    final handle = find.byKey(const Key('viewerPanelHandle'));
    await tester.drag(handle, const Offset(0, -60));
    await tester.pumpAndSettle();
    expect(host.active!.expanded, isTrue);
    final close = tester.getRect(find.byTooltip('Close'));
    final scroll = tester.state<ScrollableState>(
        find.descendant(of: surface, matching: find.byType(Scrollable)));
    await tester.dragFrom(tester.getCenter(surface), const Offset(0, -150));
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byTooltip('Close')), close);
    expect(scroll.position.pixels, greaterThan(0));
    await tester.drag(handle, const Offset(0, 60));
    await tester.pumpAndSettle();
    expect(host.active!.expanded, isFalse);
    await tester.tap(find.byTooltip('Expand'));
    await tester.pumpAndSettle();
    expect(host.active!.expanded, isTrue);
    tester.view.viewInsets = const FakeViewPadding(bottom: 210);
    await tester.pumpAndSettle();
    expect(tester.getRect(surface).bottom, lessThanOrEqualTo(390));
    await tester.tapAt(const Offset(700, 260));
    await tester.pumpAndSettle();
    expect(pane, 0, reason: 'a dismissal tap cannot also activate B');
    expect(surface, findsNothing);
    expect(reasons.last, ViewerPanelClose.outside);
    await tester.longPress(find.byKey(const Key('second')));
    await tester.pumpAndSettle();
    final current = host.active!;
    tester
        .widget<CompareRenderer>(find.byType(CompareRenderer))
        .onActivePaneChanged(1);
    await tester.pumpAndSettle();
    expect(pane, 1);
    expect(current.isCurrent, isFalse);
    expect(surface, findsNothing);
    expect(reasons.last, ViewerPanelClose.detached);

    host.show(
        tool: 'keyboard',
        title: 'Keyboard',
        trigger: null,
        preferredSize: const Size(520, 400),
        builder: (_, panel) => const Text('Keyboard entry'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('viewerPanelPointer')), findsNothing);
    expect(tester.getRect(surface).bottom, lessThanOrEqualTo(390));
    final dismissed = host.active!;
    final afterDispose = host.bind(() => quick++);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(dismissed.isCurrent, isFalse);
    host.dispose();
    afterDispose();
    expect(quick, 0);
  });
}
