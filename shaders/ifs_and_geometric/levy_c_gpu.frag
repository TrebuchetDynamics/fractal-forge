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

// In each local frame the endpoints are (-.5, 0) and (.5, 0). Replace
// their chord with the two legs through (0, .5). Both legs must be
// considered near a fold, where the two subcurves can overlap.
float curveDistance(vec2 q, float span, int depth) {
  float nearest = 1.6;
  int node = 1;
  int level = 0;
  bool returning = false;
  // At depth ten there are at most 1024 leaves and 1023 internal
  // nodes, visited once on entry and once on return from the right.
  for (int visit = 0; visit < 3070; visit++) {
    if (!returning) {
      // These bounds contain the chord and close under both child maps.
      // Include the stroke radius to retain round caps at the joins.
      float pad = nearest / span;
      float x = abs(q.x);
      if (x <= 1.0 + pad && q.y >= -0.25 - pad && q.y <= 1.0 + pad &&
          q.y + x <= 1.5 + 1.415 * pad && q.y - x >= -1.0 - 1.415 * pad) {
        if (level < depth) {
          // Enter the left leg in its own rotated coordinate frame.
          q = vec2(q.x + q.y, q.y - q.x - 0.5);
          span *= 0.7071067812;
          node *= 2;
          level++;
          continue;
        }
        nearest = min(nearest, span * length(vec2(max(x - 0.5, 0.0), q.y)));
        if (nearest <= 0.8) break;
      }
    }
    if (node == 1) break;
    int parent = node / 2;
    if (node == 2 * parent) {
      // Move directly from the left leg to its right sibling.
      q = vec2(-q.y - 0.5, q.x - 0.5);
      node++;
      returning = false;
    } else {
      // Undo the right leg transform. The parent is now complete.
      q = 0.5 * vec2(q.x + q.y + 0.5, q.y - q.x + 0.5);
      span *= 1.4142135624;
      node = parent;
      level--;
      returning = true;
    }
  }
  return nearest;
}

void main() {
  float scale = max(1.0, min(uResolution.x, uResolution.y));
  float zoom = max(0.000001, uZoom);
  vec2 p = (FlutterFragCoord().xy - 0.5 * uResolution) / (scale * zoom) + uCenter;
  // Center the curve's [-1,1] by [-.25,1] envelope at the existing camera.
  vec2 q = (p - vec2(-0.649019608, -0.135686275)) / 0.28;
  q.y = 0.375 - q.y;
  int depth = int(clamp(floor(uIterations / 16.0) + 1.0, 1.0, 10.0));
  float distancePx = curveDistance(q, 0.28 * scale * zoom, depth);
  float coverage = 1.0 - smoothstep(0.8, 1.6, distancePx);
  float t = fract(0.45 + 0.35 * q.x + 0.2 * q.y + uTime * 0.0001);
  vec3 color = linearToSRGB(getPaletteColor(t, int(uColorScheme)));
  fragColor = vec4(color * coverage, uTransparentBg > 0.5 ? coverage : 1.0);
}
