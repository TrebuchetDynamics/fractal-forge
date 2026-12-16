import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Compose the row fill over its card, sheet or scaffold, nearest layer first.
void expectPaintedContrast(WidgetTester tester, String label) {
  final rich = find.descendant(
    of: find.text(label),
    matching: find.byType(RichText),
  );
  final style = tester.widget<RichText>(rich).text.style!;
  final ink = style.foreground?.color ?? style.color!;
  var surface = Colors.transparent;
  tester.element(rich).visitAncestorElements((element) {
    final color = switch (element.widget) {
      DecoratedBox(decoration: BoxDecoration(:final color)) => color,
      PhysicalModel(:final color) => color,
      PhysicalShape(:final color) => color,
      ColoredBox(:final color) => color,
      _ => null,
    };
    if (color != null) surface = Color.alphaBlend(surface, color);
    return surface.a < 1;
  });
  expect(surface.a, 1, reason: 'Missing opaque backing for $label');
  final fg = Color.alphaBlend(ink, surface).computeLuminance();
  final bg = surface.computeLuminance();
  final ratio = fg > bg ? (fg + .05) / (bg + .05) : (bg + .05) / (fg + .05);
  expect(ratio, greaterThanOrEqualTo(4.5), reason: '$label ($ink on $surface)');
}
