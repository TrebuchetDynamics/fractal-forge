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
const float PI = 3.14159265359;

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

// A regular pentagon with circumradius 1 and a vertex on the +y axis.
bool inPentagon(vec2 z) {
  vec2 a = vec2(abs(z.x), z.y);
  float e1 = dot(a, vec2(0.58778525, 0.80901699));
  float e2 = dot(a, vec2(0.95105652, -0.30901699));
  return max(max(e1, e2), -z.y) <= 0.80901699;
}

vec2 pentagonVertex(int i) {
  float a = (float(i) / 5.0) * 6.28318530718 + PI * 0.5;
  return vec2(cos(a), sin(a));
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);
  float zoom = max(0.000001, uZoom);

  // Screen y points down; the pentagon is drawn with a vertex up, centred on
  // its bounding box.
  vec2 p = (uv / zoom + uCenter) * 2.2;
  vec2 z = vec2(p.x, 0.0955 - p.y);

  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  // Stop subdividing when a cell would be smaller than three pixels, so the
  // figure keeps visible area. Zooming in reveals the deeper levels.
  float px = 2.2 / (max(1.0, scale) * zoom);
  float fit = floor(log(1.9 / (3.0 * px)) / log(2.618034));
  float depthF = clamp(min(float(target / 18 + 1), fit), 1.0, 16.0);
  int depth = int(depthF);

  // Five copies, each the parent scaled by R = 1 / (1 + golden ratio) and
  // fixed at one vertex v: f(z) = R * z + (1 - R) * v. The inverse is
  // z = 2.618034 * z - 1.618034 * v. There is no copy in the middle.
  bool inside = inPentagon(z);
  float survived = 0.0;
  float address = 0.0;
  if (inside) {
    for (int i = 0; i < 16; i++) {
      if (i >= depth) break;
      vec2 w = z;
      bool found = false;
      for (int k = 0; k < 5; k++) {
        if (found) break;
        w = 2.618034 * z - 1.618034 * pentagonVertex(k);
        found = inPentagon(w);
        if (found) address = address * 0.5 + float(k) / 5.0;
      }
      if (!found) break;
      survived += 1.0;
      z = w;
    }
  }

  // Draw the last two approximations: the deepest one bright, the one
  // before it dim. Everything removed earlier is backdrop.
  if (!inside || survived < max(depthF - 1.0, 1.0)) {
    if (uTransparentBg > 0.5) {
      fragColor = vec4(0.0);
    } else {
      // Plain backdrop: the figure is the only structure in the frame.
      fragColor = vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    }
    return;
  }

  // Colour by the copy that holds the pixel, so the five arms differ.
  float full = step(depthF, survived);
  float t = fract(0.55 * address + 0.10 * length(z) + 0.12 + uTime * 0.0001);
  vec3 color = getPaletteColor(t, int(uColorScheme)) * mix(0.40, 1.0, full);
  fragColor = vec4(linearToSRGB(color), 1.0);
}
