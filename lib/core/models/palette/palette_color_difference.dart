// Third-party: ciede2000, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui' show Color;

/// A D65-referenced CIELAB colour.
typedef LabColor = ({double l, double a, double b});

/// Converts the RGB channels of an encoded sRGB [color] to D65 CIELAB.
/// Alpha does not enter the colour difference.
LabColor srgbToLab(Color color) {
  double linear(double v) =>
      v <= 0.04045 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  double labAxis(double v) => v > 216 / 24389
      ? math.pow(v, 1 / 3).toDouble()
      : (24389 / 27 * v + 16) / 116;

  final r = linear(color.r);
  final g = linear(color.g);
  final b = linear(color.b);
  final x = labAxis((0.4124564 * r + 0.3575761 * g + 0.1804375 * b) / 0.95047);
  final y = labAxis(0.2126729 * r + 0.7151522 * g + 0.0721750 * b);
  final z = labAxis((0.0193339 * r + 0.1191920 * g + 0.9503041 * b) / 1.08883);
  return (l: 116 * y - 16, a: 500 * (x - y), b: 200 * (y - z));
}

/// Perceptual distance ΔE00 with unit lightness, chroma and hue weights.
/// Independently implemented from Sharma, Wu and Dalal (2005), equations 2–22.
double deltaE2000(LabColor first, LabColor second) {
  double square(double x) => x * x;
  double chroma(double a, double b) => math.sqrt(square(a) + square(b));
  double chromaFactor(double c) {
    final c7 = math.pow(c, 7);
    return math.sqrt(c7 / (c7 + 6103515625)); // 25^7
  }

  const toRad = math.pi / 180;
  double hue(double a, double b) =>
      a == 0 && b == 0 ? 0 : (math.atan2(b, a) / toRad) % 360;
  double cos(double degrees) => math.cos(degrees * toRad);
  double sin(double degrees) => math.sin(degrees * toRad);

  final cMean = (chroma(first.a, first.b) + chroma(second.a, second.b)) / 2;
  final aScale = 1 + 0.5 * (1 - chromaFactor(cMean));
  final a1 = aScale * first.a;
  final a2 = aScale * second.a;
  final c1 = chroma(a1, first.b);
  final c2 = chroma(a2, second.b);
  final h1 = hue(a1, first.b);
  final h2 = hue(a2, second.b);
  final neutral = c1 == 0 || c2 == 0;
  final hDiff = h2 - h1;
  // Opposed hues lie on a branch cut at 180°; allow for round-off at equality.
  final oppositeArc = hDiff.abs() > 180 + 1e-12;
  final dh = neutral ? 0.0 : (oppositeArc ? hDiff - 360 * hDiff.sign : hDiff);
  final hueSum = h1 + h2;
  final meanHue = neutral
      ? hueSum
      : (oppositeArc ? hueSum + (hueSum < 360 ? 360 : -360) : hueSum) / 2;
  final hueWeight =
      1 -
      0.17 * cos(meanHue - 30) +
      0.24 * cos(2 * meanHue) +
      0.32 * cos(3 * meanHue + 6) -
      0.20 * cos(4 * meanHue - 63);

  final meanChroma = (c1 + c2) / 2;
  final lightnessOffsetSquared = square((first.l + second.l) / 2 - 50);
  final sl =
      1 +
      0.015 * lightnessOffsetSquared / math.sqrt(20 + lightnessOffsetSquared);
  final sc = 1 + 0.045 * meanChroma;
  final sh = 1 + 0.015 * meanChroma * hueWeight;
  final rotation =
      -2 *
      chromaFactor(meanChroma) *
      sin(60 * math.exp(-square((meanHue - 275) / 25)));
  final dl = (second.l - first.l) / sl;
  final dc = (c2 - c1) / sc;
  final dH = 2 * math.sqrt(c1 * c2) * sin(dh / 2) / sh;
  return math.sqrt(square(dl) + square(dc) + square(dH) + rotation * dc * dH);
}
