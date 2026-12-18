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

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);
  float zoom = max(0.000001, uZoom);

  // The figure fills the unit square: at zoom 1 it spans the shorter screen side.
  vec2 p = uv / zoom + uCenter + 0.5;

  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  // Stop subdividing when a cell would be smaller than three pixels, so the
  // figure keeps visible area. Zooming in reveals the deeper levels.
  float px = 1.0 / (max(1.0, scale) * zoom);
  float fit = floor(log(1.0 / (3.0 * px)) / log(3.0));
  float depthF = clamp(min(float(target / 15 + 1), fit), 1.0, 18.0);
  int depth = int(depthF);

  bool inside = p.x >= 0.0 && p.x <= 1.0 && p.y >= 0.0 && p.y <= 1.0;
  float survived = 0.0;
  vec2 c = p;
  if (inside) {
    for (int i = 0; i < 18; i++) {
      if (i >= depth) break;
      // Split the cell into a 3x3 grid; d is the sub-cell index (0, 1 or 2).
      vec2 t3 = c * 3.0;
      vec2 d = min(floor(t3), vec2(2.0));
      // Cantor dust keeps the four corner cells.
      if (d.x == 1.0 || d.y == 1.0) break;
      survived += 1.0;
      c = t3 - d;
    }
  }

  // Draw the last three approximations: the deepest one bright, the two
  // before it dimmer, so the sparse dust keeps its context. Everything
  // removed earlier is backdrop.
  if (!inside || survived < max(depthF - 2.0, 1.0)) {
    if (uTransparentBg > 0.5) {
      fragColor = vec4(0.0);
    } else {
      // Plain backdrop: the figure is the only structure in the frame.
      fragColor = vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    }
    return;
  }

  float full = step(depthF, survived);
  float t = fract(0.11 * survived + 0.30 * full + 0.07 * (c.x + c.y) + uTime * 0.0001);
  float dim = survived >= depthF - 1.0 ? 0.40 : 0.16;
  vec3 color = getPaletteColor(t, int(uColorScheme)) * mix(dim, 1.0, full);
  fragColor = vec4(linearToSRGB(color), 1.0);
}
