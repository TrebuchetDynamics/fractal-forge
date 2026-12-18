// Third-party: pythagoras-tree, iq-cosine-palette, see THIRD_PARTY_NOTICES.md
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

// Work in trunk units, with the trunk base centered at (0, 0).
// The two hypotenuse legs are the child bases. Their vectors are
// (1/2, ±1/2), so inverting the rotation and scaling needs only sums.
vec2 rightChild(vec2 p) {
  return vec2(p.x - p.y + 1.0, p.x + p.y - 1.5);
}

void squareAt(vec2 p, float pixels, float level, inout vec2 hit) {
  float d = (max(abs(p.x), abs(p.y - 0.5)) - 0.5) * pixels;
  if (d < hit.x) hit = vec2(d, level);
}

// The last four generations fit within their respective half planes.
// Higher in the tree the crowns overlap, so visit both sides explicitly.
void crown(vec2 p, float pixels, int levels, inout vec2 hit) {
  for (int i = 0; i <= 4; i++) {
    if (i + 2 > levels) break;
    squareAt(p, pixels, float(i + 2), hit);
    p = rightChild(vec2(abs(p.x), p.y));
    pixels *= 0.70710678;
  }
}

void branch(vec2 p, float pixels, int levels, inout vec2 hit) {
  squareAt(p, pixels * 0.70710678, 1.0, hit);
  crown(rightChild(p), pixels * 0.5, levels, hit);
  crown(rightChild(vec2(-p.x, p.y)), pixels * 0.5, levels, hit);
}

void main() {
  float scale = max(1.0, min(uResolution.x, uResolution.y));
  float zoom = max(0.000001, uZoom);
  vec2 uv = (FlutterFragCoord().xy - 0.5 * uResolution) / scale;
  vec2 p = (uv / zoom + uCenter) / 0.4;
  // At order six the 127 squares span y = 0 to 3.625 trunk lengths.
  p.y = 1.8125 - p.y;
  float pixels = scale * zoom * 0.4;
  int levels = int(clamp(uIterations / 30.0, 2.0, 6.0));
  vec2 hit = vec2(1e9, 0.0);
  squareAt(p, pixels, 0.0, hit);
  branch(rightChild(p), pixels, levels, hit);
  branch(rightChild(vec2(-p.x, p.y)), pixels, levels, hit);

  float coverage = 1.0 - smoothstep(-0.6, 0.6, hit.x);
  float t = hit.y / 10.0 + uTime * 0.0001;
  vec3 color = getPaletteColor(t, int(uColorScheme));
  float border = smoothstep(-1.6, -0.5, hit.x);
  color = mix(color * 0.78, vec3(1.0), 0.45 * border);
  fragColor = vec4(linearToSRGB(color) * coverage,
                   uTransparentBg > 0.5 ? coverage : 1.0);
}
