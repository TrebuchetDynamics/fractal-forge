// Third-party: mathworld-terdragon, iq-cosine-palette, see THIRD_PARTY_NOTICES.md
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

// Triangular lattice basis 1 and w = exp(2 pi i / 3). Expanding a step d
// produces d, w*d, d, so the parent lattice is multiplied by 2+w.
// Its vertices have x+y divisible by three. The residue at the start of
// a directed edge identifies exactly which of the three children it is.
bool belongsToCurve(vec2 a, vec2 d, int depth) {
  for (int i = 0; i < 6; i++) {
    if (i >= depth) break;
    float child = mod(a.x + a.y + 0.5, 3.0);
    if (child > 2.0) {
      a -= d + vec2(-d.y, d.x - d.y);
    } else if (child > 1.0) {
      d = vec2(d.y - d.x, -d.x);
      a -= d;
    }
    // Divide the recovered parent start by 2+w, keeping integral sites.
    a = floor(vec2(a.x + a.y, 2.0 * a.y - a.x) / 3.0 + 0.5);
  }
  return dot(a, a) < 0.5 && d.x > 0.5;
}

vec2 cartesian(vec2 site) {
  return vec2(site.x - 0.5 * site.y, 0.866025404 * site.y);
}

// Round to the closest vertex by comparing the two nearest lattice rows.
vec2 nearestSite(vec2 p) {
  float y = floor(p.y / 0.866025404);
  vec2 a = vec2(floor(p.x + 0.5 * y + 0.5), y);
  vec2 b = vec2(floor(p.x + 0.5 * y + 1.0), y + 1.0);
  return length(p - cartesian(a)) < length(p - cartesian(b)) ? a : b;
}

void main() {
  float scale = max(1.0, min(uResolution.x, uResolution.y));
  float unitPx = scale * max(0.000001, uZoom);
  vec2 p = (FlutterFragCoord().xy - 0.5 * uResolution) / unitPx + uCenter;
  // Place the midpoint of the unit chord at the existing opening camera.
  vec2 local = p - vec2(-0.77843137255, 0.09333333333);
  vec2 q = local + vec2(0.5, 0.0);
  // One fold per low iteration. Cap at 729 segments and avoid subdividing
  // below seven pixels per step, where adjacent strokes would coalesce.
  int depth = 0;
  for (int i = 0; i < 6; i++) {
    if (i > 0 && (float(i) >= uIterations || unitPx < 12.124356)) break;
    q = vec2(1.5 * q.x - 0.866025404 * q.y,
             0.866025404 * q.x + 1.5 * q.y);
    unitPx /= 1.732050808;
    depth++;
  }

  // Inside the narrow stroke, a nearest vertex is a segment endpoint.
  // Examine its six incident edges, oriented along 1, w or w squared.
  vec2 site = nearestSite(q);
  vec2 offset = q - cartesian(site);
  float distancePx = 1.8;
  vec2 d = vec2(1.0, 0.0);
  for (int i = 0; i < 3; i++) {
    vec2 edge = cartesian(d);
    float along = dot(offset, edge);
    float forward = length(offset - edge * clamp(along, 0.0, 1.0)) * unitPx;
    float backward = length(offset - edge * clamp(along, -1.0, 0.0)) * unitPx;
    if (forward < distancePx && belongsToCurve(site, d, depth)) distancePx = forward;
    if (backward < distancePx && belongsToCurve(site - d, d, depth)) distancePx = backward;
    d = vec2(-d.y, d.x - d.y);
  }

  float coverage = 1.0 - smoothstep(0.8, 1.8, distancePx);
  float t = fract(0.5 + local.x + 0.25 * local.y + uTime * 0.00012);
  vec3 color = linearToSRGB(getPaletteColor(t, int(uColorScheme)));
  fragColor = vec4(color * coverage, uTransparentBg > 0.5 ? coverage : 1.0);
}
