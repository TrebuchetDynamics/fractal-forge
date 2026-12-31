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
uniform float uExtra0; // Phoenix memory or integer Multibrot degree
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
  // Keep the Multibrot hash per fragment. A driver can otherwise fold sin
  // differently in a warmed program, changing the palette at the switch.
  // t is in [0,1), so this recovers the same integer even after rounding.
  if (uFormula == 11.0) s = floor(s + 0.5 * t);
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

// Factor out one d so even a sub-binary32 displacement survives. The
// remaining homogeneous polynomial can share a scale; its largest term
// is at most degree four in mantissas bounded by 2^12.
vec3 binomialDelta(vec3 ref, vec3 delta, int degree) {
  if (delta.xy == vec2(0.0)) return delta;
  float e = ref.xy == vec2(0.0) ? delta.z : max(ref.z, delta.z);
  vec2 z = ref.xy * down(min(0.0, ref.z - e));
  vec2 d = delta.xy * down(delta.z - e);
  vec2 zz = cmul(z, z), dd = cmul(d, d), zd = cmul(z, d);
  vec2 factor;
  if (degree == 3) {
    factor = 3.0 * (zz + zd) + dd;
  } else if (degree == 4) {
    factor = cmul(z, 4.0 * zz + 6.0 * zd) + cmul(dd, 4.0 * z + d);
  } else {
    factor = cmul(zz, 5.0 * zz + 10.0 * zd + 10.0 * dd)
           + cmul(dd, 5.0 * zd + dd);
  }
  return scaled(cmul(delta.xy, factor), delta.z + float(degree - 1) * e);
}

vec3 product(vec3 a, vec3 b) {
  return scaled(cmul(a.xy, b.xy), a.z + b.z);
}

// Multiply pairs (A, da) and (B, db) without subtracting close powers.
vec3 productDelta(vec3 a, vec3 da, vec3 b, vec3 db) {
  return addScaled(addScaled(product(a, db), product(b, da)), product(da, db));
}

// Five binary digits cover degrees 6..20. Keep both parts scaled, even
// when the reference is zero after a critical-point rebase.
vec3 powerDelta(vec3 z, vec3 d, int power, out vec3 fullPower) {
  vec3 a = vec3(1.0, 0.0, 0.0), da = vec3(0.0);
  for (int bit = 0; bit < 5; bit++) {
    int next = power / 2;
    if (power != 2 * next) {
      da = productDelta(a, da, z, d);
      a = product(a, z);
    }
    if (next == 0) break;
    d = productDelta(z, d, z, d);
    z = product(z, z);
    power = next;
  }
  fullPower = addScaled(a, da);
  return da;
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
  bool multibrot = formula == 11;
  float trapDistance = 1e9, orbitGlow = 0.0;
  int scheme = int(uColorScheme);
  // Mode 2 preserves the shared presets. Only Ocean opts core Julia (3)
  // into julia_gpu.frag's procedural exterior and bounded trap detail.
  bool coreJuliaOcean = uExtra2 == 3.0 && scheme == 1;
  bool sharedJulia = uExtra2 == 2.0 || coreJuliaOcean;
  bool relief = (mandelbrot || sharedJulia || multibrot) && scheme >= 50 && scheme <= 63;
  vec3 der = sharedJulia ? vec3(1.0, 0.0, 0.0) : vec3(0.0);
  float minDistSq = 1e9;
  float crossDist = 1e9;
  bool phoenix = formula == 9;
  int stride = (formula == 3 || formula == 5) ? 2 : 1;

  // Julia mode (uExtra2 > 0.5): c is constant, so the dc source term is
  // zero and the pixel offset enters through the initial delta instead
  // (z0 = center + offset vs reference z0 = center => dz0 = offset).
  // Both Burning Ship planes have +Y up. The reference and its
  // offset are already in mathematical coordinates; flip only the pixel.
  if (formula == 2) uv.y = -uv.y;
  vec3 source = scaled((uv + uRefDelta) * uInvZoom, uInvZoomExponent);
  vec3 delta = vec3(0.0);
  if (uExtra2 > 0.5) {
    delta = source;
    source = vec3(0.0);
  }
  vec3 previousDelta = vec3(0.0);
  vec3 previousFull = vec3(0.0);
  int it = 0;
  float finalMag2 = 0.0;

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
    // Phoenix restarts against the pair (0,0), not just the current Z.
    // Never discard a tiny memory difference for a large previous state.
    if (index + stride == end || (nearerZero(full, delta) &&
        (!phoenix || !nearerZero(previousDelta, previousFull)))) {
      if (phoenix) previousDelta = previousFull;
      delta = full;
      index = critOffset;
      end = int(uOrbitLength);
      ref = vec3(0.0);
      sampleZ = vec4(0.0);
    }

    if (relief && !multibrot) {
      // Differentiate by z0 for Julia, by c for Mandelbrot.
      der = scaled(2.0 * cmul(full.xy, der.xy), full.z + der.z);
      if (mandelbrot) der = addScaled(der, vec3(1.0, 0.0, 0.0));
    }

    if (multibrot) {
      vec3 zp;
      delta = addScaled(powerDelta(ref, delta, int(uExtra0), zp), source);
      if (relief) {
        // p*z^(p-1) = p*z^p/z, as in multibrot3_gpu.frag.
        vec2 z = full.xy * down(full.z);
        if (dot(z, z) < 1e-12) {
          der = vec3(1.0, 0.0, 0.0);
        } else {
          vec2 inverse = vec2(full.x, -full.y) / dot(full.xy, full.xy);
          vec3 factor = scaled(uExtra0 * cmul(zp.xy, inverse), zp.z - full.z);
          der = addScaled(product(factor, der), vec3(1.0, 0.0, 0.0));
        }
      }
    } else if (formula >= 6 && formula <= 8) {
      delta = addScaled(binomialDelta(ref, delta, formula - 3), source);
    } else {
      vec2 d = delta.xy;
      vec2 z = ref.xy;
      if (formula == 2) {
        d = vec2(foldDelta(sampleZ.x, sampleZ.z - delta.z, d.x),
                 foldDelta(sampleZ.y, sampleZ.w - delta.z, d.y));
        z = abs(z);
      }
      vec3 linear = scaled(2.0 * cmul(z, d), ref.z + delta.z);
      vec3 square = scaled(cmul(d, d), 2.0 * delta.z);
      vec3 change = addScaled(linear, square);
      if (formula == 4) change.y = -change.y; // conjugate the whole square
      if (stride == 2) {
        // Fold the square before adding c. Its components were computed on
        // the integer grid, so even a subpixel diagonal crossing is signed.
        vec4 z2 = fetchOrbit(index + 1);
        change.x = foldDelta(z2.x, z2.z - change.z, change.x);
        if (formula == 3) change.y = foldDelta(z2.y, z2.w - change.z, change.y);
      }
      if (phoenix) {
        change = addScaled(change, scaled(uExtra0 * previousDelta.xy, previousDelta.z));
        previousDelta = delta;
        previousFull = full;
      }
      delta = addScaled(change, source);
    }
    index += stride;
    sampleZ = fetchOrbit(index);
    vec3 nextZ = reference(sampleZ);
    full = addScaled(nextZ, delta);
    ref = nextZ;
    fullZ = full.xy * down(full.z);
    float mag2 = dot(fullZ, fullZ);
    if (multibrot) {
      trapDistance = min(trapDistance, abs(sqrt(mag2) - 0.75));
      orbitGlow += exp(-4.0 * mag2);
    }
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
    } else if (multibrot) {
      float t = fract(-log(max(1e-8, trapDistance)) * 0.18 + orbitGlow * 0.07 + uExtra0 * 0.013);
      vec3 interior = mandelbrotPalette(t, scheme) * (0.35 + 0.45 * t);
      fragColor = vec4(linearToSRGB(interior), 1.0);
    } else if (mandelbrot) {
      vec3 interior = 0.72 * mandelbrotPalette(fract(contour + phase), scheme);
      fragColor = vec4(linearToSRGB(interior), 1.0);
    } else {
      fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
    return;
  }

  float smoothVal = float(it) - log2(log2(max(1e-12, finalMag2))) + 4.0;
  if (multibrot) {
    smoothVal = float(it) + 1.0 - log(max(1e-12, 0.5 * log(finalMag2))) / log(uExtra0);
  }
  if (mandelbrot || sharedJulia || multibrot) {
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
