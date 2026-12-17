// Third-party: par-threeply, see THIRD_PARTY_NOTICES.md
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform float uTime;
uniform vec2 uResolution;
uniform vec2 uCenter;
uniform float uZoom;
uniform float uIterations;
uniform float uBailout;
uniform float uColorScheme;
uniform float uTransparentBg;
uniform float uA;
uniform float uB;
uniform float uC;

out vec4 fragColor;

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
  if (scheme == 3) { float g = 0.5 + 0.5 * cos(6.28318 * t); return vec3(g); }

  float s = float(scheme);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0, 2.0, 3.0) * (0.37 * s + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7, 2.3, 2.9) * (0.29 * s + 0.2));
  vec3 c = 1.0  + 0.80 * sin(vec3(0.8, 1.3, 1.7) * (0.11 * s + 0.3));
  vec3 d = fract(sin(vec3(12.9898, 78.233, 37.719) * (s + 0.5)) * 43758.5453);
  return clamp(iqPalette(t, a, b, c, d), 0.0, 1.0);
}

void main() {
  // One camera unit spans 100 map units. Every pixel sees the same orbit.
  vec2 uv = (FlutterFragCoord().xy - 0.5 * uResolution) / min(uResolution.x, uResolution.y);
  vec2 pixel = 100.0 * (uCenter + uv / uZoom);
  float weight = cos(uB);
  float slope = sin(uA + uB + uC);
  vec2 p = vec2(0.1, 0.0);
  float nearestSq = 1e8;
  int samples = int(clamp(uIterations, 20.0, 256.0));
  for (int i = 0; i < 306; i++) {
    if (i >= samples + 50) break;
    float offset = abs(sin(p.x) * weight + uC - p.x * slope);
    p = vec2(p.y - sign(p.x) * offset, uA - p.x);
    if (i >= 50) {
      vec2 delta = p - pixel;
      nearestSq = min(nearestSq, dot(delta, delta));
    }
  }

  float distanceToOrbit = sqrt(nearestSq);
  float intensity = exp(-0.35 * distanceToOrbit);
  vec3 color = getPaletteColor(0.55 + 0.09 * distanceToOrbit, int(uColorScheme));
  float alpha = uTransparentBg > 0.5 ? intensity : 1.0;
  fragColor = vec4(linearToSRGB(color * intensity) * alpha, alpha);
}
