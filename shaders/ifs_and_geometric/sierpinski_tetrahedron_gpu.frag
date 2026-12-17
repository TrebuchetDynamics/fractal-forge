#include <flutter/runtime_effect.glsl>

precision highp float;

uniform float uTime;          // 0
uniform vec2  uResolution;    // 1-2
uniform vec2  uCenter;        // 3-4
uniform float uZoom;          // 5
uniform float uIterations;    // 6
uniform float uBailout;       // 7
uniform float uColorScheme;   // 8
uniform float uTransparentBg; // 9

out vec4 fragColor;

// IEC 61966-2-1 sRGB transfer function (linear → display-encoded).
vec3 linearToSRGB(vec3 lin) {
  lin = clamp(lin, 0.0, 1.0);
  bvec3 cutoff = lessThan(lin, vec3(0.0031308));
  vec3 hi = 1.055 * pow(max(lin, vec3(0.0031308)), vec3(1.0 / 2.4)) - 0.055;
  vec3 lo = lin * 12.92;
  return mix(hi, lo, vec3(cutoff));
}

vec3 palette(float t, int scheme) {
  if (scheme == 0) {
    return vec3(0.5 + 0.5 * cos(6.28318 * (t + 0.0)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.4)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.7)));
  } else if (scheme == 1) {
    return vec3(0.5 + 0.5 * cos(6.28318 * (t + 0.5)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.3)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.0)));
  } else if (scheme == 2) {
    return vec3(0.5 + 0.5 * cos(6.28318 * (t + 0.0)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.33)),
                0.5 + 0.5 * cos(6.28318 * (t + 0.67)));
  } else if (scheme == 3) {
    float g = 0.5 + 0.5 * cos(6.28318 * t);
    return vec3(g);
  }

  float s = float(scheme);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0, 2.0, 3.0) * (0.37 * s + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7, 2.3, 2.9) * (0.29 * s + 0.2));
  vec3 c4 = 1.0 + 0.80 * sin(vec3(0.8, 1.3, 1.7) * (0.11 * s + 0.3));
  vec3 d = fract(sin(vec3(12.9898, 78.233, 37.719) * (s + 0.5)) * 43758.5453);
  return clamp(a + b * cos(6.28318 * (c4 * t + d)), 0.0, 1.0);
}

vec2 cmul(vec2 a, vec2 b) { return vec2(a.x*b.x - a.y*b.y, a.x*b.y + a.y*b.x); }
vec2 cdiv(vec2 a, vec2 b) {
  float d = dot(b,b);
  if (d < 1e-20) return vec2(1e10);
  return vec2(a.x*b.x + a.y*b.y, a.y*b.x - a.x*b.y) / d;
}


// Signed area test: is p inside the triangle a, b, c (counter-clockwise)?
bool inTriangle(vec2 p, vec2 a, vec2 b, vec2 c) {
  float e0 = (b.x - a.x) * (p.y - a.y) - (b.y - a.y) * (p.x - a.x);
  float e1 = (c.x - b.x) * (p.y - b.y) - (c.y - b.y) * (p.x - b.x);
  float e2 = (a.x - c.x) * (p.y - c.y) - (a.y - c.y) * (p.x - c.x);
  return min(min(e0, e1), e2) >= 0.0;
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);
  float zoom = max(0.000001, uZoom);

  // Screen y points down; the apex is drawn up. The outline is 1.73 units
  // wide.
  vec2 p = (uv / zoom + uCenter) * 2.2;
  vec2 q = vec2(p.x, 0.25 - p.y);

  // Parallel projection of a tetrahedron: three corners form the outline and
  // the fourth corner projects to a point inside it.
  vec2 v0 = vec2(0.0, 1.0);
  vec2 v1 = vec2(-0.8660254, -0.5);
  vec2 v2 = vec2(0.8660254, -0.5);
  vec2 v3 = vec2(0.22, -0.12);

  const int MAX_ITERS = 500;
  int target = int(clamp(uIterations, 1.0, float(MAX_ITERS)));
  // The four projected copies overlap, so every address is tested: 4^depth
  // candidates. Depth 4 (256 candidates) bounds the work for each pixel.
  float px = 2.2 / (max(1.0, scale) * zoom);
  float fit = floor(log(1.7320508 / (3.0 * px)) / log(2.0));
  float depthF = clamp(min(float(target / 24 + 1), fit), 1.0, 4.0);
  int depth = int(depthF);
  float total = pow(4.0, depthF);

  bool hit = false;
  float branch = 0.0;
  vec2 local = vec2(0.0);
  if (inTriangle(q, v0, v1, v2)) {
    for (int n = 0; n < 256; n++) {
      if (float(n) >= total) break;
      vec2 z = q;
      float code = float(n);
      // Each base-4 digit selects the corner whose half-scale copy holds z.
      for (int j = 0; j < 4; j++) {
        if (j >= depth) break;
        float k = mod(code, 4.0);
        code = floor(code / 4.0);
        vec2 v = k < 0.5 ? v0 : (k < 1.5 ? v1 : (k < 2.5 ? v2 : v3));
        z = 2.0 * z - v;
      }
      if (inTriangle(z, v0, v1, v2)) {
        hit = true;
        branch = mod(float(n), 4.0);
        local = z;
        break;
      }
    }
  }

  if (!hit) {
    if (uTransparentBg > 0.5) {
      fragColor = vec4(0.0);
    } else {
      // Plain backdrop: the figure is the only structure in the frame.
      fragColor = vec4(linearToSRGB(vec3(0.012, 0.014, 0.022)), 1.0);
    }
    return;
  }

  // The first digit names one of the four half-size tetrahedra.
  float t = fract(0.21 * branch + 0.10 * (local.y + 0.5) + uTime * 0.0001);
  vec3 color = palette(t, int(uColorScheme));
  fragColor = vec4(linearToSRGB(color * (0.65 + 0.35 * (local.y + 0.5) / 1.5)), 1.0);
}
