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


// The curve is a prefix of one infinite path, so every count of segments
// keeps the same place and scale: 610 segments span 69 x 29 unit steps.
const int MAX_SEGMENTS = 610;
const float PHI = 1.6180339887;
const vec2 FIGURE_CENTRE = vec2(34.5, -14.5);
const float FIGURE_UNIT = 1.2 / 69.0;

// Digit n (n from 1) of the infinite Fibonacci word 0100101001001...
float fibWordDigit(float n) {
  return 2.0 + floor(n * PHI) - floor((n + 1.0) * PHI);
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);
  float zoom = max(0.000001, uZoom);
  vec2 p = uv / zoom + uCenter;
  // Screen y points down; the path starts at the upper left and goes down.
  vec2 q = vec2(p.x, -p.y) / FIGURE_UNIT + FIGURE_CENTRE;
  // One pixel in unit steps.
  float px = 1.0 / (max(1.0, scale) * zoom * FIGURE_UNIT);

  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  int segments = int(clamp(4.0 * float(target), 34.0, float(MAX_SEGMENTS)));

  // Odd-even drawing rule: draw one unit segment for each digit. After a
  // digit 0, turn left when its position is even and right when it is odd.
  vec2 pos = vec2(0.0);
  vec2 dir = vec2(1.0, 0.0);
  float even = 0.0;
  float dist = 1e9;
  float nearest = 0.0;
  for (int i = 0; i < MAX_SEGMENTS; i++) {
    if (i >= segments) break;
    float n = float(i + 1);
    vec2 d = q - pos;
    float along = clamp(dot(d, dir), 0.0, 1.0);
    float segmentDist = length(d - along * dir);
    if (segmentDist < dist) {
      dist = segmentDist;
      nearest = n;
    }
    pos += dir;
    if (fibWordDigit(n) < 0.5) {
      dir = even > 0.5 ? vec2(-dir.y, dir.x) : vec2(dir.y, -dir.x);
    }
    even = 1.0 - even;
  }

  // Line half-width in unit steps, at least one pixel, with a soft edge.
  float halfWidth = max(0.32, px);
  float line = 1.0 - smoothstep(halfWidth - px, halfWidth + px, dist);
  if (line <= 0.0) {
    fragColor = uTransparentBg > 0.5
        ? vec4(0.0)
        : vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    return;
  }
  // Colour runs along the path, from its first segment to its last.
  float t = fract(0.85 * nearest / float(MAX_SEGMENTS) + 0.08 + uTime * 0.00008);
  vec3 color = getPaletteColor(t, int(uColorScheme));
  fragColor = uTransparentBg > 0.5
      ? vec4(linearToSRGB(color) * line, line)
      : vec4(linearToSRGB(mix(vec3(0.012, 0.014, 0.022), color, line)), 1.0);
}
