import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

const moduleBarSizes = [
  (Size(390, 844), false),
  (Size(360, 800), false),
  (Size(430, 932), false),
  (Size(844, 390), false),
  (Size(1280, 800), false),
  (Size(390, 844), true),
];

void expectBarBelowHeader(
  WidgetTester tester,
  Finder bar,
  Size size, {
  bool feedback = false,
}) {
  final rect = tester.getRect(bar);
  expect(rect.intersect(Offset.zero & size), rect);
  for (final key in [
    'viewerBackToCatalogButton',
    'viewerTitleChip',
    'viewerSaveShareButton',
    'viewerFavoriteButton',
    'viewerEditParametersAction',
    if (!feedback) 'viewerZoomScale',
    if (feedback) 'viewerDebugReportButton',
  ]) {
    final control = tester.getRect(find.byKey(Key(key)));
    expect(rect.overlaps(control), isFalse, reason: '$key $control vs $rect');
  }
  // The status indicator shares the viewer's screen-relative overlay anchor.
  final renderer = tester.widget<FractalRenderer>(find.byType(FractalRenderer));
  expect(rect.top, renderer.indicatorOffset!.dy);
}
