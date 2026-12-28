import 'dart:math';
import 'dart:typed_data';

const _rgbThreshold = 24;
const _discardedColorBits = 3;

/// Fractions of pixels changed and in the most frequent five-bit RGB bin.
typedef EditPixels = ({double changed, double dominant});

/// Compare equally sized raw RGBA frames without counting alpha changes.
EditPixels editPixels(Uint8List base, Uint8List draw) {
  var changed = 0;
  final colors = <int, int>{};
  for (var i = 0; i < draw.length; i += 4) {
    final delta =
        (base[i] - draw[i]).abs() +
        (base[i + 1] - draw[i + 1]).abs() +
        (base[i + 2] - draw[i + 2]).abs();
    if (delta > _rgbThreshold) changed++;
    // Group nearly identical colors into 5-bit bins per channel, ignoring alpha.
    final color =
        (draw[i] >> _discardedColorBits) << 10 |
        (draw[i + 1] >> _discardedColorBits) << 5 |
        (draw[i + 2] >> _discardedColorBits);
    colors[color] = (colors[color] ?? 0) + 1;
  }
  final count = draw.length ~/ 4;
  return (
    changed: changed / count,
    dominant: colors.values.reduce(max) / count,
  );
}
