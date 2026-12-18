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

// Steps that the orbit runs before it is drawn, and the longest drawn orbit.
const int WARMUP = 64;
const int MAX_ORBIT = 1000;

// One step of the tent map with slope mu.
float tentStep(float x, float mu) {
  return mu * min(x, 1.0 - x);
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);
  float zoom = max(0.000001, uZoom);
  vec2 p = uv / zoom + uCenter;

  // Orbit diagram: the slope mu runs from 0 to 2 along x, and the orbit
  // value runs from 0 at the bottom to 1 at the top.
  float mu = p.x;
  float y = 1.0 - p.y;
  float px = 1.0 / (max(1.0, scale) * zoom);
  float sigma = 2.0 * px;

  vec3 backdrop = vec3(0.012, 0.014, 0.022);
  bool inRange = mu >= 0.0 && mu <= 2.0 && y >= -3.0 * sigma && y <= 1.0 + 3.0 * sigma;
  float hits = 0.0;
  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  int orbit = 2 * target;
  if (inRange) {
    // The orbit of the critical point 0.5 visits the whole attractor.
    float x = 0.5;
    for (int i = 0; i < WARMUP; i++) {
      x = tentStep(x, mu);
    }
    for (int i = 0; i < MAX_ORBIT; i++) {
      if (i >= orbit) break;
      x = tentStep(x, mu);
      float d = (x - y) / sigma;
      hits += exp(-0.5 * d * d);
    }
  }

  // Orbit density for each unit of height: 1 when the orbit fills 0..1.
  float density = hits / (float(orbit) * sigma * 2.5066283);
  float light = 1.0 - exp(-1.4 * density);
  if (!inRange || light < 0.02) {
    fragColor = uTransparentBg > 0.5
        ? vec4(0.0)
        : vec4(linearToSRGB(backdrop), 1.0);
    return;
  }
  float t = fract(0.32 * mu + 0.18 * y + 0.10 + 0.00006 * uTime);
  vec3 color = getPaletteColor(t, int(uColorScheme));
  fragColor = uTransparentBg > 0.5
      ? vec4(linearToSRGB(color) * light, light)
      : vec4(linearToSRGB(mix(backdrop, color, light)), 1.0);
}
