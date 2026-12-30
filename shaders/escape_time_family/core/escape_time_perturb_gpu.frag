// Third-party: deep-orbit-perturbation, deep-orbit-rebasing,
// deep-zoom-practice, iq-cosine-palette, iq-bas-relief.
// See THIRD_PARTY_NOTICES.md.
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform float uTime;
uniform vec2  uResolution;
uniform vec2  uCenter;
uniform float uInvZoom; // mantissa of 1/zoom
uniform float uIterations;
uniform float uBailout;
uniform float uTransparentBg;
uniform float uFormula;
uniform float uExtra0;
uniform float uExtra1;
uniform float uExtra2;
uniform float uOrbitLength; // total sample count, including the critical orbit
uniform float uCritOffset;  // 0 when the main orbit starts at the critical point
uniform vec2  uRefDelta; // viewport units
uniform float uColorScheme;
uniform vec2  uAbsoluteCenter;
uniform float uInvZoomExponent;
uniform sampler2D uPalette;
uniform sampler2D uOrbit;

out vec4 fragColor;

// IEC 61966-2-1 sRGB transfer function (linear → display-encoded).
vec3 linearToSRGB(vec3 lin) {
  lin = clamp(lin, 0.0, 1.0);
  bvec3 cutoff = lessThan(lin, vec3(0.0031308));
  vec3 hi = 1.055 * pow(max(lin, vec3(0.0031308)), vec3(1.0 / 2.4)) - 0.055;
  vec3 lo = lin * 12.92;
  return mix(hi, lo, vec3(cutoff));
}

// See encodeOrbitFloat32 in perturb_orbit_texture.dart. Avoid bit ops so
// the decode also works on the runtime-effect shader backends.
float decodeOrbitComponent(vec4 bytes) {
  float e = mod(bytes.w, 128.0) * 2.0 + floor(bytes.z / 128.0);
  if (e == 0.0) return 0.0;
  float m = mod(bytes.z, 128.0) * 65536.0 + bytes.y * 256.0 + bytes.x;
  float signValue = bytes.w >= 128.0 ? -1.0 : 1.0;
  return signValue * (1.0 + m / 8388608.0) * exp2(e - 127.0);
}

vec4 fetchOrbit(int n) {
  const int SAMPLES_PER_ROW = 341;
  int row = n / SAMPLES_PER_ROW;
  int col = (n - row * SAMPLES_PER_ROW) * 3;
  float height = ceil(uOrbitLength / float(SAMPLES_PER_ROW));
  vec2 uv = (vec2(float(col), float(row)) + 0.5) / vec2(1023.0, height);
  vec2 texel = vec2(1.0 / 1023.0, 0.0);
  vec3 a = floor(texture(uOrbit, uv).rgb * 255.0 + 0.5);
  vec3 b = floor(texture(uOrbit, uv + texel).rgb * 255.0 + 0.5);
  vec3 c = floor(texture(uOrbit, uv + 2.0 * texel).rgb * 255.0 + 0.5);
  // Independent component exponents preserve a tiny signed Ship fold
  // coordinate even when the other coordinate is of order one.
  return vec4(decodeOrbitComponent(vec4(a, b.r)),
              decodeOrbitComponent(vec4(b.gb, c.rg)),
              -96.0 * vec2(mod(c.b, 16.0), floor(c.b / 16.0)));
}

vec3 samplePalette(float t) {
  return texture(uPalette, vec2(clamp(t, 0.0, 1.0), 0.5)).rgb;
}

vec2 cmul(vec2 a, vec2 b) {
  return vec2(a.x * b.x - a.y * b.y, a.x * b.y + a.y * b.x);
}

// Shared with mandelbrot_df2.frag and julia_gpu.frag.
vec3 mandelbrotPalette(float t, int scheme) {
  if (scheme == 0) {
    return vec3(
      0.5 + 0.5 * cos(6.28318 * (t + 0.0)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.4)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.7))
    );
  } else if (scheme == 1) {
    return vec3(
      0.5 + 0.5 * cos(6.28318 * (t + 0.5)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.3)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.0))
    );
  } else if (scheme == 2) {
    return vec3(
      0.5 + 0.5 * cos(6.28318 * (t + 0.0)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.33)),
      0.5 + 0.5 * cos(6.28318 * (t + 0.67))
    );
  } else if (scheme == 3) {
    float g = 0.5 + 0.5 * cos(6.28318 * t);
    return vec3(g);
  }
  float s = float(scheme);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0, 2.0, 3.0) * (0.37 * s + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7, 2.3, 2.9) * (0.29 * s + 0.2));
  vec3 c = 1.0  + 0.80 * sin(vec3(0.8, 1.3, 1.7) * (0.11 * s + 0.3));
  vec3 d = fract(sin(vec3(12.9898, 78.233, 37.719) * (s + 0.5)) * 43758.5453);
  vec3 col = a + b * cos(6.28318 * (c * t + d));
  return clamp(col, 0.0, 1.0);
}

// A scaled complex value represents xy * 2^z. Keep a broad normal band
// so long stretches of the orbit don't need a log or rescale per step.
vec3 scaled(vec2 v, float e) {
  float m = max(abs(v.x), abs(v.y));
  if (m == 0.0) return vec3(0.0);
  if (m > 4096.0 || m < 0.000244140625) {
    float shift = floor(log2(m));
    return vec3(v * exp2(-shift), e + shift);
  }
  return vec3(v, e);
}

// Only convert to a common scale for addition, never to absolute units.
// Terms more than 120 bits below the larger scale cannot affect its sum.
float down(float shift) {
  return shift < -120.0 ? 0.0 : exp2(shift);
}

vec3 addScaled(vec3 a, vec3 b) {
  if (a.xy == vec2(0.0)) return b;
  if (b.xy == vec2(0.0)) return a;
  float e = max(a.z, b.z);
  return scaled(a.xy * down(a.z - e) + b.xy * down(b.z - e), e);
}

vec3 reference(vec4 z) {
  if (z.z == z.w) return scaled(z.xy, z.z);
  return addScaled(scaled(vec2(z.x, 0.0), z.z), scaled(vec2(0.0, z.y), z.w));
}

bool nearerZero(vec3 a, vec3 b) {
  if (b.xy == vec2(0.0)) return false;
  if (a.xy == vec2(0.0)) return true;
  // Nonzero mantissas are within 2^±12, so widely separated scales
  // decide the comparison before any (possibly underflowing) square.
  if (abs(a.z - b.z) > 26.0) return a.z < b.z;
  float e = max(a.z, b.z);
  vec2 x = a.xy * down(a.z - e), y = b.xy * down(b.z - e);
  return dot(x, x) < dot(y, y);
}

// DF2 normal z / (dz/dc). Outside this exponent range the unnormalised
// normal rounds away (including DF2's denominator floor for small der).
vec2 mandelbrotReliefNormal(vec2 z, vec3 der) {
  if (abs(der.z) > 100.0) return vec2(0.0);
  float d2 = dot(der.xy, der.xy);
  vec2 normal = cmul(z, vec2(der.x, -der.y));
  float weight = min(exp2(der.z) * 1e12, exp2(-der.z) / max(d2, 1e-12));
  float nLen = length(normal);
  return nLen * weight > 1e-6 ? normal / nLen : normal * weight;
}

vec2 deltaMandelbrot(vec2 Zn, vec2 dz, vec2 dc) {
  return 2.0 * cmul(Zn, dz) + cmul(dz, dz) + dc;
}

// |c + d| - |c| without cancellation, including when the fold is crossed.
float diffabs(float c, float d) {
  return c >= 0.0 ? (c + d >= 0.0 ? d : -(2.0 * c + d))
                  : (c + d > 0.0 ? 2.0 * c + d : -d);
}

// Express the reference in delta units for diffabs. Beyond this range
// only its sign matters: nonzero stored components are at least 2^-64.
float foldDelta(float c, float shift, float d) {
  if (shift > 80.0 && c != 0.0) return c < 0.0 ? -d : d;
  return diffabs(c * down(min(shift, 80.0)), d);
}

vec2 deltaBuffalo(vec2 Zn, vec2 dz, vec2 dc) {
  // Fold both components of Z squared.
  vec2 Z2 = cmul(Zn, Zn);
  vec2 dZ2 = deltaMandelbrot(Zn, dz, vec2(0.0));
  return vec2(diffabs(Z2.x, dZ2.x), diffabs(Z2.y, dZ2.y)) + dc;
}

vec2 deltaTricorn(vec2 Zn, vec2 dz, vec2 dc) {
  vec2 conjZ = vec2(Zn.x, -Zn.y);
  vec2 conjDz = vec2(dz.x, -dz.y);
  return 2.0 * cmul(conjZ, conjDz) + cmul(conjDz, conjDz) + dc;
}

vec2 deltaCeltic(vec2 Zn, vec2 dz, vec2 dc) {
  // Fold only the real component of Z squared.
  float Zr2 = Zn.x * Zn.x - Zn.y * Zn.y;
  vec2 dZ2 = deltaMandelbrot(Zn, dz, vec2(0.0));
  return vec2(diffabs(Zr2, dZ2.x), dZ2.y) + dc;
}

vec2 deltaMultibrot3(vec2 Zn, vec2 dz, vec2 dc) {
  vec2 Z2 = cmul(Zn, Zn);
  return 3.0 * cmul(Z2, dz) + 3.0 * cmul(Zn, cmul(dz, dz)) + cmul(cmul(dz, dz), dz) + dc;
}

vec2 deltaMultibrot4(vec2 Zn, vec2 dz, vec2 dc) {
  vec2 Z2 = cmul(Zn, Zn);
  vec2 Z3 = cmul(Z2, Zn);
  vec2 dz2 = cmul(dz, dz);
  return 4.0 * cmul(Z3, dz) + 6.0 * cmul(Z2, dz2) + 4.0 * cmul(Zn, cmul(dz2, dz)) + cmul(dz2, dz2) + dc;
}

vec2 deltaMultibrot5(vec2 Zn, vec2 dz, vec2 dc) {
  vec2 Z2 = cmul(Zn, Zn);
  vec2 Z3 = cmul(Z2, Zn);
  vec2 Z4 = cmul(Z3, Zn);
  vec2 dz2 = cmul(dz, dz);
  vec2 dz3 = cmul(dz2, dz);
  vec2 dz4 = cmul(dz3, dz);
  vec2 dz5 = cmul(dz4, dz);

  return 5.0 * cmul(Z4, dz) +
      10.0 * cmul(Z3, dz2) +
      10.0 * cmul(Z2, dz3) +
      5.0 * cmul(Zn, dz4) +
      dz5 +
      dc;
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  float scale = min(uResolution.x, uResolution.y);
  vec2 uv = (fragCoord - 0.5 * uResolution) / max(1.0, scale);

  int formula = int(uFormula + 0.5);
  float bailoutSq = uBailout * uBailout;
  const int MAX_ITERS = 10000;
  int maxIter = int(clamp(uIterations, 4.0, float(MAX_ITERS)));
  bool mandelbrot = formula == 10;
  int scheme = int(uColorScheme);
  bool sharedJulia = uExtra2 > 1.5;
  bool relief = (mandelbrot || sharedJulia) && scheme >= 50 && scheme <= 63;
  vec3 der = sharedJulia ? vec3(1.0, 0.0, 0.0) : vec3(0.0);
  float minDistSq = 1e9;
  float crossDist = 1e9;
  bool quadratic = mandelbrot || formula <= 2;

  // Julia mode (uExtra2 > 0.5): c is constant, so the dc source term is
  // zero and the pixel offset enters through the initial delta instead
  // (z0 = center + offset vs reference z0 = center => dz0 = offset).
  // Burning Ship's parameter plane has +Y up. The reference and its
  // offset are already in mathematical coordinates; flip only the pixel.
  if (formula == 2 && uExtra2 < 0.5) uv.y = -uv.y;
  vec3 source = scaled((uv + uRefDelta) * uInvZoom, uInvZoomExponent);
  vec3 delta = vec3(0.0);
  if (uExtra2 > 0.5) {
    delta = source;
    source = vec3(0.0);
  }
  // Other polynomial families retain their ordinary binary32 recurrence.
  vec2 dc = source.xy * down(source.z);
  vec2 dzPrev = vec2(0.0);
  int it = 0;
  float finalMag2 = 0.0;

  bool canRebase = mandelbrot || (formula >= 0 && formula <= 8);
  int critOffset = int(uCritOffset);
  int end = critOffset > 0 ? critOffset : int(uOrbitLength);
  int index = 0;
  vec4 sampleZ = fetchOrbit(index);
  vec3 ref = reference(sampleZ);
  vec3 full = addScaled(ref, delta);
  vec2 fullZ = vec2(0.0);

  for (int n = 0; n < MAX_ITERS; n++) {
    if (n >= maxIter) {
      it = maxIter;
      break;
    }

    // Zhuoran's critical-point rebasing: keep the full state but change
    // reference to Z_0 = 0, either on cancellation or at the orbit's end.
    if (canRebase && (index + 1 == end || nearerZero(full, delta))) {
      delta = full;
      index = critOffset;
      end = int(uOrbitLength);
      ref = vec3(0.0);
      sampleZ = vec4(0.0);
    }

    if (relief) {
      // Differentiate by z0 for Julia, by c for Mandelbrot.
      der = scaled(2.0 * cmul(full.xy, der.xy), full.z + der.z);
      if (mandelbrot) der = addScaled(der, vec3(1.0, 0.0, 0.0));
    }

    if (quadratic) {
      vec2 d = delta.xy;
      vec2 z = ref.xy;
      if (formula == 2) {
        d = vec2(foldDelta(sampleZ.x, sampleZ.z - delta.z, d.x),
                 foldDelta(sampleZ.y, sampleZ.w - delta.z, d.y));
        z = abs(z);
      }
      vec3 linear = scaled(2.0 * cmul(z, d), ref.z + delta.z);
      vec3 square = scaled(cmul(d, d), 2.0 * delta.z);
      delta = addScaled(addScaled(linear, square), source);
    } else {
      vec2 Zn = ref.xy * down(ref.z);
      vec2 dz = delta.xy * down(delta.z);
      vec2 dzNew;
      if (formula == 3) {
        dzNew = deltaBuffalo(Zn, dz, dc);
      } else if (formula == 4) {
        dzNew = deltaTricorn(Zn, dz, dc);
      } else if (formula == 5) {
        dzNew = deltaCeltic(Zn, dz, dc);
      } else if (formula == 6) {
        dzNew = deltaMultibrot3(Zn, dz, dc);
      } else if (formula == 7) {
        dzNew = deltaMultibrot4(Zn, dz, dc);
      } else if (formula == 8) {
        dzNew = deltaMultibrot5(Zn, dz, dc);
      } else {
        float p = uExtra0;
        dzNew = 2.0 * cmul(Zn, dz) + cmul(dz, dz) + p * dzPrev + dc;
      }

      // Preserve the legacy heuristic for Phoenix.
      if (!canRebase && dot(dzNew, dzNew) > dot(Zn, Zn) * 1e12) {
        dzNew = Zn + dzNew;
      }

      dzPrev = dz;
      delta = scaled(dzNew, 0.0);
    }
    if (index + 1 < end) index++;
    sampleZ = fetchOrbit(index);
    vec3 nextZ = reference(sampleZ);
    full = addScaled(canRebase ? nextZ : ref, delta);
    ref = nextZ;
    fullZ = full.xy * down(full.z);
    float mag2 = dot(fullZ, fullZ);
    if (sharedJulia) {
      minDistSq = min(minDistSq, mag2);
      crossDist = min(crossDist, min(abs(fullZ.x), abs(fullZ.y)));
    }
    if (mag2 > bailoutSq) {
      it = n;
      finalMag2 = mag2;
      break;
    }
    it = n + 1;
  }

  float contour = 0.0;
  float phase = uTime * 0.0001;
  if (mandelbrot) {
    // The absolute effective centre is for colour only, never for iteration.
    vec2 c = uAbsoluteCenter + uv * uInvZoom * down(uInvZoomExponent);
    contour = 0.18 * sin(12.0 * c.x + 7.0 * c.y) +
        0.12 * cos(23.0 * length(c));
  }

  // Match the opening Julia shader, including orbit traps and interior glow.
  if (sharedJulia && (scheme == 10 || scheme == 11)) {
    float trap = scheme == 10 ? 3.0 * clamp(sqrt(minDistSq) / uBailout, 0.0, 1.0)
                              : 2.0 * clamp(crossDist * 4.0, 0.0, 1.0);
    fragColor = vec4(linearToSRGB(mandelbrotPalette(fract(trap + phase), scheme - 10)), 1.0);
    return;
  }
  if (sharedJulia && it >= maxIter) {
    float glow = exp(-8.0 * sqrt(minDistSq)) + exp(-10.0 * crossDist);
    float t = fract(0.20 * glow + 0.05 * atan(fullZ.y, fullZ.x) + phase);
    vec3 color = mandelbrotPalette(t, scheme) * (0.45 + 0.35 * clamp(glow, 0.0, 1.0));
    fragColor = vec4(linearToSRGB(color), uTransparentBg > 0.5 ? 0.85 : 1.0);
    return;
  }

  if (it >= maxIter) {
    if (uTransparentBg > 0.5) {
      fragColor = vec4(0.0);
    } else if (mandelbrot) {
      vec3 interior = 0.72 * mandelbrotPalette(fract(contour + phase), scheme);
      fragColor = vec4(linearToSRGB(interior), 1.0);
    } else {
      fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
    return;
  }

  float smoothVal = float(it) - log2(log2(max(1e-12, finalMag2))) + 4.0;
  if (mandelbrot || sharedJulia) {
    float t = fract(smoothVal / 64.0);
    vec3 color;
    if (relief) {
      int reliefIndex = scheme - 50;
      float angle = float(reliefIndex) * (3.14159265 / 13.0);
      vec2 lightDir = vec2(cos(angle), sin(angle));
      vec2 normal = mandelbrotReliefNormal(fullZ, der);
      float light = pow(clamp((dot(normal, lightDir) + 0.5) / 1.5, 0.0, 1.0),
                        1.0 / 1.8);
      int basePalette = reliefIndex - (reliefIndex / 4) * 4;
      color = mandelbrotPalette(fract(t + phase), basePalette) * light;
    } else {
      color = mandelbrotPalette(fract(t + contour + phase), scheme);
    }
    fragColor = vec4(linearToSRGB(color), 1.0);
    return;
  }

  // uExtra1 = color cycle speed (cycles/sec). 0 = static, ~0.1 = gentle cycle.
  float t = fract(smoothVal / 64.0 + uTime * uExtra1);
  fragColor = vec4(linearToSRGB(samplePalette(t)), 1.0);
}
