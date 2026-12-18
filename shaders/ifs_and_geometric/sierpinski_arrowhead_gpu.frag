// Third-party: mathworld-sierpinski-arrowhead, iq-cosine-palette, see THIRD_PARTY_NOTICES.md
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

vec3 iqPalette(float t, vec3 a, vec3 b, vec3 c, vec3 d) { return a + b * cos(6.28318 * (c * t + d)); }
vec3 getPaletteColor(float t, int s) {
  t = fract(t);
  if (s == 0) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.00, 0.33, 0.67));
  if (s == 1) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.50, 0.30, 0.00));
  if (s == 2) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0,0.7,0.4), vec3(0.00, 0.15, 0.20));
  if (s == 3) return vec3(0.5 + 0.5 * cos(6.28318 * t));
  float fs = float(s);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0,2.0,3.0) * (0.37 * fs + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7,2.3,2.9) * (0.29 * fs + 0.2));
  vec3 c = 1.0 + 0.80 * sin(vec3(0.8,1.3,1.7) * (0.11 * fs + 0.3));
  vec3 d = fract(sin(vec3(12.9898,78.233,37.719) * (fs + 0.5)) * 43758.5453);
  return clamp(iqPalette(t, a, b, c, d), 0.0, 1.0);
}

// The first and last corners are the endpoints. The third is the apex.
// At each scale the path crosses the three half-size corner triangles,
// joining them at the midpoints of the two sloping sides.
float arrowheadDistance(vec2 p, int depth) {
  vec2 a = vec2(-0.5, 0.433012702);
  vec2 b = vec2( 0.5, 0.433012702);
  vec2 c = vec2( 0.0,-0.433012702);
  for (int i = 0; i < 6; i++) {
    if (i >= depth) break;
    vec2 ab = (a + b) * 0.5;
    vec2 ac = (a + c) * 0.5;
    vec2 bc = (b + c) * 0.5;
    float da = dot(p - a, p - a);
    float db = dot(p - b, p - b);
    float dc = dot(p - c, p - c);
    if (dc <= min(da, db)) {
      a = ac;
      b = bc;
    } else if (da < db) {
      b = ac;
      c = ab;
    } else {
      a = bc;
      c = ab;
    }
  }

  // Round caps on the finite leaf segment, including both endpoints.
  vec2 edge = b - a;
  float along = clamp(dot(p - a, edge) / dot(edge, edge), 0.0, 1.0);
  return length(p - a - along * edge);
}

void main() {
  float scale = max(1.0, min(uResolution.x, uResolution.y));
  float zoom = max(0.000001, uZoom);
  vec2 p = (FlutterFragCoord().xy - 0.5 * uResolution) / (scale * zoom) + uCenter;
  // Anchor the triangle to the catalog camera without changing stored views.
  vec2 local = (p - vec2(-0.4274509804, -0.0807843137)) / 0.96;

  // Keep the original iteration mapping up to six refinements. At 180
  // iterations the uncapped order 16 needs 43,046,721 segments. Order six
  // gives 729 steps, each 1/64 of a side (~9 px at 720), well resolved by
  // highp floats. A fragment follows just one branch, with no segment buffer.
  int depth = int(clamp(2.0 + 0.08 * uIterations, 2.0, 6.0));
  float distancePx = arrowheadDistance(local, depth) * (0.96 * scale * zoom);
  float coverage = 1.0 - smoothstep(0.8, 1.8, distancePx);
  float t = fract(0.45 - 0.65 * local.y + 0.2 * coverage + uTime * 0.0001);
  vec3 color = linearToSRGB(getPaletteColor(t, int(uColorScheme)));
  fragColor = vec4(color * coverage, uTransparentBg > 0.5 ? coverage : 1.0);
}
