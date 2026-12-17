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

const int MAX_ORDER = 7;

// Cell of the curve at index d. Base-4 digits of d, lowest first: each digit
// places the earlier, smaller curve in one quadrant, turned so the ends meet.
vec2 hilbertCell(float d, int order) {
  vec2 c = vec2(0.0);
  float s = 1.0;
  for (int i = 0; i < MAX_ORDER; i++) {
    if (i >= order) break;
    float q = mod(d, 4.0);
    float rx = floor(q * 0.5);
    float ry = (q == 1.0 || q == 2.0) ? 1.0 : 0.0;
    if (ry == 0.0) {
      if (rx == 1.0) c = vec2(s - 1.0) - c;
      c = c.yx;
    }
    c += s * vec2(rx, ry);
    d = floor(d * 0.25);
    s *= 2.0;
  }
  return c;
}

// Inverse of hilbertCell: the index of a cell, highest digit first.
float hilbertIndex(vec2 c, int order) {
  float d = 0.0;
  float s = exp2(float(order - 1));
  for (int i = 0; i < MAX_ORDER; i++) {
    if (i >= order) break;
    float rx = step(s, c.x);
    float ry = step(s, c.y);
    float q = ry == 0.0 ? 3.0 * rx : 1.0 + rx;
    d += s * s * q;
    c -= s * vec2(rx, ry);
    if (ry == 0.0) {
      if (rx == 1.0) c = vec2(s - 1.0) - c;
      c = c.yx;
    }
    s *= 0.5;
  }
  return d;
}

// Distance from p to the segment from the origin to b.
float segmentDistance(vec2 p, vec2 b) {
  float h = clamp(dot(p, b) / dot(b, b), 0.0, 1.0);
  return length(p - b * h);
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution.xy) / max(1.0, scale);
  float zoom = max(uZoom, 0.000001);
  // The curve fills the unit square: at zoom 1 it spans the shorter screen
  // side. Screen y points down; the curve starts at the lower left.
  vec2 p = uv / zoom + uCenter;
  p = vec2(p.x + 0.5, 0.5 - p.y);

  // One pixel in figure units. Keep each cell at least six pixels wide, so
  // the line and the gaps between its turns stay separate.
  float px = 1.0 / (max(1.0, scale) * zoom);
  float fit = floor(log2(1.0 / (6.0 * px)));
  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  float requested = floor(log2(float(target + 1)));
  int order = int(clamp(min(requested, fit), 1.0, float(MAX_ORDER)));

  float n = exp2(float(order));
  vec2 g = p * n;
  vec2 cell = floor(g);
  bool inside = p.x >= 0.0 && p.x < 1.0 && p.y >= 0.0 && p.y < 1.0;

  // Inside a cell the curve is two half segments: from the cell centre
  // towards the cell before it and towards the cell after it.
  float dist = 1e9; // No segment, even if a pixel spans many cells.
  float index = 0.0;
  if (inside) {
    vec2 local = g - cell - 0.5;
    index = hilbertIndex(cell, order);
    dist = length(local);
    if (index > 0.5) {
      vec2 toPrev = hilbertCell(index - 1.0, order) - cell;
      dist = min(dist, segmentDistance(local, 0.5 * toPrev));
    }
    if (index < n * n - 1.5) {
      vec2 toNext = hilbertCell(index + 1.0, order) - cell;
      dist = min(dist, segmentDistance(local, 0.5 * toNext));
    }
  }

  // Colour runs along the curve, from its first cell to its last.
  float t = fract(0.85 * index / (n * n) + 0.08 + uTime * 0.0001);
  float edge = px * n;

  // Line half-width in cell units, with one pixel of soft edge.
  float line = 1.0 - smoothstep(0.17 - edge, 0.17 + edge, dist);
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
