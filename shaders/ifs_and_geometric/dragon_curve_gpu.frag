#include <flutter/runtime_effect.glsl>

precision highp float;

uniform float uTime;
uniform vec2  uResolution;
uniform vec2  uCenter;
uniform float uZoom;
uniform float uIterations;
uniform float uBailout;
uniform float uColorScheme;
uniform float uTransparentBg;

out vec4 fragColor;

// IEC 61966-2-1 sRGB transfer function (linear → display-encoded).
vec3 linearToSRGB(vec3 lin) {
  lin = clamp(lin, 0.0, 1.0);
  bvec3 cutoff = lessThan(lin, vec3(0.0031308));
  vec3 hi = 1.055 * pow(max(lin, vec3(0.0031308)), vec3(1.0 / 2.4)) - 0.055;
  vec3 lo = lin * 12.92;
  return mix(hi, lo, vec3(cutoff));
}

const int MAX_ITERS = 500;

vec3 iqPalette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
  return a + b * cos(6.28318 * (c * t + d));
}

vec3 getPaletteColor(float t, int scheme) {
  t = fract(t);
  if (scheme == 0) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.00, 0.33, 0.67));
  if (scheme == 1) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.50, 0.30, 0.00));
  if (scheme == 2) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0, 0.7, 0.4), vec3(0.00, 0.15, 0.20));
  if (scheme == 3) {
    float g = 0.5 + 0.5 * cos(6.28318 * t);
    return vec3(g);
  }

  float s = float(scheme);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0, 2.0, 3.0) * (0.37 * s + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7, 2.3, 2.9) * (0.29 * s + 0.2));
  vec3 c = 1.0  + 0.80 * sin(vec3(0.8, 1.3, 1.7) * (0.11 * s + 0.3));
  vec3 d = fract(sin(vec3(12.9898, 78.233, 37.719) * (s + 0.5)) * 43758.5453);
  return clamp(iqPalette(t, a, b, c, d), 0.0, 1.0);
}

const int MAX_ORDER = 14;

// Folds a unit edge of the square lattice back to the segment it came from.
// The dragon doubles by replacing each segment with two shorter ones that
// meet at a right angle: on the right of an even segment and on the left of
// an odd one. Seen from the lattice of the longer segments, the even end P
// of the edge is one of their vertices and the odd end Q is the new corner.
// Only one of the two segments that could own the corner has it on the
// correct side. After `order` folds, an edge of the curve is the first
// segment, (0,0) to (1,0). `index` receives the edge's position on the curve.
bool dragonEdge(vec2 a, vec2 b, int order, out float index) {
  index = 0.0;
  float bit = 1.0;
  for (int i = 0; i < MAX_ORDER; i++) {
    if (i >= order) break;
    bool aEven = mod(a.x + a.y, 2.0) < 0.5;
    vec2 P = aEven ? a : b;
    vec2 Q = aEven ? b : a;
    vec2 v = Q - P;
    vec2 u = 0.5 * vec2(P.x + P.y, P.y - P.x); // P / (1 + i)
    bool found = false;
    vec2 nextA = u;
    vec2 nextB = u;
    float nextBit = 0.0;
    for (int side = 0; side < 2; side++) {
      float sgn = side == 0 ? 1.0 : -1.0;
      vec2 P2 = Q + sgn * vec2(-v.y, v.x);
      vec2 w = 0.5 * vec2(P2.x + P2.y, P2.y - P2.x);
      // Even segments are horizontal and start on an even vertex.
      float odd = abs(u.y - w.y) < 0.5 ? 0.0 : 1.0;
      bool startsAtU = abs(mod(u.x + u.y, 2.0) - odd) < 0.5;
      vec2 S = startsAtU ? P : P2;
      vec2 E = startsAtU ? P2 : P;
      float cross = (E.x - S.x) * (Q.y - S.y) - (E.y - S.y) * (Q.x - S.x);
      if ((cross < 0.0) == (odd < 0.5)) {
        found = true;
        nextA = u;
        nextB = w;
        nextBit = startsAtU ? 0.0 : 1.0;
      }
    }
    if (!found) return false;
    index += nextBit * bit;
    bit *= 2.0;
    a = nextA;
    b = nextB;
  }
  vec2 lo = min(a, b);
  vec2 hi = max(a, b);
  return abs(lo.x) + abs(lo.y) < 0.5 && abs(hi.x - 1.0) + abs(hi.y) < 0.5;
}
// Distance from p to the segment from the origin to b.
float segmentDistance(vec2 p, vec2 b) {
  float h = clamp(dot(p, b) / dot(b, b), 0.0, 1.0);
  return length(p - b * h);
}

// Distance to the curve's loose end on an edge: the half segment from the
// end vertex `tip` to the edge's middle.
float capDistance(vec2 f, vec2 a, vec2 b, vec2 tip) {
  vec2 from = length(a - tip) < 0.5 ? a : b;
  return segmentDistance(f - from, 0.5 * (a + b) - from);
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution.xy) / max(1.0, scale);
  float zoom = max(uZoom, 0.000001);
  // With its ends at (0,0) and (1,0) the dragon lies in x from -1/3 to 7/6
  // and y from -2/3 to 1/3. Screen y points down. Centre that box.
  vec2 p = uv / zoom + uCenter;
  vec2 z = vec2(p.x, -p.y) * 1.55 + vec2(5.0 / 12.0, -1.0 / 6.0);

  // Each doubling shortens the segments by sqrt(2). Keep them at least
  // five pixels long.
  float unitPx = max(1.0, scale) * zoom / 1.55;
  float fit = floor(2.0 * log2(unitPx / 5.0));
  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  float requested = floor(float(target) / 14.0);
  int order = int(clamp(min(requested, fit), 1.0, float(MAX_ORDER)));

  // Lattice coordinates: multiply by (1 + i) once for each doubling, so the
  // segments are the unit edges of the square lattice.
  vec2 w = z;
  vec2 tip = vec2(1.0, 0.0);
  float last = 1.0;
  for (int i = 0; i < MAX_ORDER; i++) {
    if (i >= order) break;
    w = vec2(w.x - w.y, w.x + w.y);
    tip = vec2(tip.x - tip.y, tip.x + tip.y);
    last *= 2.0;
  }
  last -= 1.0;

  vec2 cell = floor(w);
  vec2 f = w - cell;
  vec2 c00 = cell;
  vec2 c10 = cell + vec2(1.0, 0.0);
  vec2 c01 = cell + vec2(0.0, 1.0);
  vec2 c11 = cell + vec2(1.0, 1.0);
  float iBottom, iTop, iLeft, iRight;
  bool bottom = dragonEdge(c00, c10, order, iBottom);
  bool top = dragonEdge(c01, c11, order, iTop);
  bool left = dragonEdge(c00, c01, order, iLeft);
  bool right = dragonEdge(c10, c11, order, iRight);

  // The curve turns at every vertex. Draw each turn as a quarter circle
  // between the middles of two edges that follow each other on the curve,
  // so the curve never touches itself where it visits a vertex twice.
  float dist = 1e9; // No segment, even if a pixel spans many cells.
  float index = 0.0;
  if (bottom && left && abs(iBottom - iLeft) < 1.5) {
    float d = abs(length(f) - 0.5);
    if (d < dist) { dist = d; index = min(iBottom, iLeft); }
  }
  if (bottom && right && abs(iBottom - iRight) < 1.5) {
    float d = abs(length(f - vec2(1.0, 0.0)) - 0.5);
    if (d < dist) { dist = d; index = min(iBottom, iRight); }
  }
  if (top && left && abs(iTop - iLeft) < 1.5) {
    float d = abs(length(f - vec2(0.0, 1.0)) - 0.5);
    if (d < dist) { dist = d; index = min(iTop, iLeft); }
  }
  if (top && right && abs(iTop - iRight) < 1.5) {
    float d = abs(length(f - vec2(1.0, 1.0)) - 0.5);
    if (d < dist) { dist = d; index = min(iTop, iRight); }
  }
  // The first and the last segment each have one loose half.
  vec2 origin = -cell;
  vec2 end = tip - cell;
  if (bottom && iBottom < 0.5) dist = min(dist, capDistance(f, vec2(0.0, 0.0), vec2(1.0, 0.0), origin));
  if (top && iTop < 0.5) dist = min(dist, capDistance(f, vec2(0.0, 1.0), vec2(1.0, 1.0), origin));
  if (bottom && iBottom > last - 0.5) { float d = capDistance(f, vec2(0.0, 0.0), vec2(1.0, 0.0), end); if (d < dist) { dist = d; index = last; } }
  if (top && iTop > last - 0.5) { float d = capDistance(f, vec2(0.0, 1.0), vec2(1.0, 1.0), end); if (d < dist) { dist = d; index = last; } }
  if (left && iLeft > last - 0.5) { float d = capDistance(f, vec2(0.0, 0.0), vec2(0.0, 1.0), end); if (d < dist) { dist = d; index = last; } }
  if (right && iRight > last - 0.5) { float d = capDistance(f, vec2(1.0, 0.0), vec2(1.0, 1.0), end); if (d < dist) { dist = d; index = last; } }

  // Colour runs along the curve, from its first segment to its last.
  float t = fract(0.85 * index / (last + 1.0) + 0.08 + uTime * 0.0001);
  float edge = sqrt(last + 1.0) / unitPx;

  // Line half-width in lattice units, at most six pixels, with one pixel of
  // soft edge.
  float halfWidth = min(0.24, 6.0 * edge);
  float line = 1.0 - smoothstep(halfWidth - edge, halfWidth + edge, dist);
  if (line <= 0.0) {
    fragColor = uTransparentBg > 0.5
        ? vec4(0.0)
        : vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    return;
  }
  vec3 color = getPaletteColor(t, int(uColorScheme));
  fragColor = uTransparentBg > 0.5
      ? vec4(linearToSRGB(color) * line, line)
      : vec4(linearToSRGB(mix(vec3(0.012, 0.014, 0.022), color, line)), 1.0);
}
