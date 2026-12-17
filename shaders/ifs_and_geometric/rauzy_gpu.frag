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

// Tribonacci number system: every count n is a sum of the numbers 1, 2, 4,
// 7, 13, ... with no three neighbours used together. The point of n is the
// same sum with the number at place k replaced by ALPHA^k, where ALPHA is
// the complex root of x^3 = x^2 + x + 1 inside the unit circle. The closure
// of these points is the Rauzy fractal. Counting up by one moves the point
// by one of three fixed steps, chosen by how many ones end the digits of n.
// That count is also the letter of the Tribonacci word at n: it names the
// part of the tile that holds the point.
const vec2 STEP_NONE = vec2(1.0, 0.0);                  // 1
const vec2 STEP_ONE = vec2(-1.41964338, 0.60629073);    // ALPHA - 1
const vec2 STEP_TWO = vec2(-0.77184451, -1.11514251);   // ALPHA^2 - ALPHA - 1
const vec2 TILE_CENTER = vec2(0.296, 0.119);
const float TILE_AREA = 3.4;

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution.xy) / max(1.0, scale);
  float zoom = max(uZoom, 0.000001);
  // The tile is 2.6 units wide and 1.9 high. Screen y points down.
  vec2 p = uv / zoom + uCenter;
  vec2 q = vec2(p.x, -p.y) * 3.0 + TILE_CENTER;

  int count = int(clamp(uIterations, 20.0, float(MAX_ITERS)));
  // Each point owns an equal share of the tile. A disc a little wider than
  // that share closes the gaps between neighbours.
  float radius = 0.68 * sqrt(TILE_AREA / float(count));

  float best = 1e18; // Squared distance outside the tile.
  float letter = 0.0;
  vec2 fromCenter = abs(q - TILE_CENTER);
  if (fromCenter.x < 1.45 && fromCenter.y < 1.1) {
    vec2 point = vec2(0.0);
    float digits = 0.0; // The digits of n, packed as a binary number.
    for (int i = 0; i < MAX_ITERS; i++) {
      if (i >= count) break;
      float ones = 0.0;
      if (mod(digits, 2.0) > 0.5) {
        ones = mod(floor(digits * 0.5), 2.0) > 0.5 ? 2.0 : 1.0;
      }
      vec2 delta = q - point;
      float d2 = dot(delta, delta);
      if (d2 < best) {
        best = d2;
        letter = ones;
      }
      point += ones < 0.5 ? STEP_NONE : (ones < 1.5 ? STEP_ONE : STEP_TWO);
      // Add one, then carry: three ones in a row become a one at the next
      // place, because each number is the sum of the three before it.
      digits += 1.0;
      float place = ones < 0.5 ? 1.0 : (ones < 1.5 ? 2.0 : 4.0);
      for (int k = 0; k < 4; k++) {
        if (mod(floor(digits / (2.0 * place)), 4.0) > 2.5) {
          digits += place;
          place *= 8.0;
        }
      }
    }
  }

  float dist = sqrt(best);
  float edge = 3.0 / (max(1.0, scale) * zoom);
  float fill = 1.0 - smoothstep(radius - edge, radius + edge, dist);
  if (fill <= 0.0) {
    fragColor = uTransparentBg > 0.5
        ? vec4(0.0)
        : vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    return;
  }
  // One colour for each of the three parts; each disc is darker at its rim.
  float t = fract(0.10 + 0.31 * letter + uTime * 0.0001);
  vec3 color = getPaletteColor(t, int(uColorScheme));
  color *= mix(1.0, 0.62, clamp(dist / radius, 0.0, 1.0));
  fragColor = uTransparentBg > 0.5
      ? vec4(linearToSRGB(color) * fill, fill)
      : vec4(linearToSRGB(mix(vec3(0.012, 0.014, 0.022), color, fill)), 1.0);
}
