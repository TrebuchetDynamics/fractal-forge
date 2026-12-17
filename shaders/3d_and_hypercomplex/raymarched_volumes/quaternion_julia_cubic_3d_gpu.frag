// Third-party: norton-quaternion-julia, see THIRD_PARTY_NOTICES.md
// Third-party: iq-cosine-palette, see THIRD_PARTY_NOTICES.md
#include <flutter/runtime_effect.glsl>

precision highp float;

// Cubic Julia finite-resolution occupancy in the (real, i, j, k) basis.
// Keep the shared 3D uniform layout. Degree and escape radius are fixed.
uniform float uTime;          // 0
uniform vec2  uResolution;    // 1-2
uniform vec2  uMousePos;      // 3-4, pan target
uniform float uZoom;          // 5
uniform vec3  uRotation;      // 6-8
uniform float uPower;         // 9
uniform float uIterations;    // 10
uniform float uSteps;         // 11
uniform float uBailout;       // 12
uniform float uColorScheme;   // 13
uniform float uFractalType;   // 14
uniform float uTransparentBg; // 15
uniform vec4  uJuliaC;        // 16-19
uniform float uSliceW;        // 20

out vec4 fragColor;

mat3 rotationMatrix(vec3 angles) {
    float cx = cos(angles.x), sx = sin(angles.x);
    float cy = cos(angles.y), sy = sin(angles.y);
    float cz = cos(angles.z), sz = sin(angles.z);
    return mat3(
        cy * cz, sx * sy * cz - cx * sz, cx * sy * cz + sx * sz,
        cy * sz, sx * sy * sz + cx * cz, cx * sy * sz - sx * cz,
        -sy,     sx * cy,                cx * cy
    );
}

// Expanding the Hamilton product q*q*q cancels the vector cross terms.
vec4 cube(vec4 q) {
    float a = q.x;
    float vv = dot(q.yzw, q.yzw);
    return vec4(a * (a * a - 3.0 * vv), (3.0 * a * a - vv) * q.yzw);
}

bool occupied(vec3 p) {
    vec4 q = vec4(p, uSliceW);
    for (int i = 0; i < 20; i++) {
        if (float(i) >= uIterations) break;
        q = cube(q) + uJuliaC;
        if (dot(q, q) > 16.0) return false;
    }
    return true;
}

// |c| <= 2. For |q| >= 2, |q^3+c| >= 6. Only sample the chord inside
// this sphere. Refine the first occupancy change by bisection, including
// the first exit if zoom places the eye inside. Thin features may be missed.
float firstHit(vec3 eye, vec3 dir) {
    float center = -dot(eye, dir);
    float disc = center * center + 4.0 - uSliceW * uSliceW - dot(eye, eye);
    if (disc < 0.0) return -1.0;
    float halfChord = sqrt(disc);
    float start = max(0.0, center - halfChord);
    float end = center + halfChord;
    if (end < start) return -1.0;
    float count = clamp(uSteps, 20.0, 200.0);
    float stepSize = (end - start) / count;
    bool inside = start == 0.0 && occupied(eye);
    for (int i = 1; i <= 200; i++) {
        if (float(i) > count) break;
        float hi = start + float(i) * stepSize;
        if (occupied(eye + hi * dir) == inside) continue;
        float lo = hi - stepSize;
        for (int j = 0; j < 6; j++) {
            float mid = (lo + hi) * 0.5;
            if (occupied(eye + mid * dir) != inside) {
                hi = mid;
            } else {
                lo = mid;
            }
        }
        return hi;
    }
    return -1.0;
}

void main() {
    vec2 fragCoord = FlutterFragCoord().xy;
    vec2 uv = (fragCoord - 0.5 * uResolution) * 2.0 / uResolution.y;

    mat3 rot = rotationMatrix(uRotation);
    vec3 target = vec3(uMousePos, 0.0);
    vec3 camPos = target + rot * vec3(0.0, 0.0, 3.0 / max(uZoom, 0.1));
    vec3 rayDir = normalize(rot * vec3(uv.x, uv.y, -1.5));

    float t = firstHit(camPos, rayDir);
    if (t < 0.0) {
        fragColor = uTransparentBg > 0.5 ? vec4(0.0) : vec4(0.03, 0.04, 0.09, 1.0);
        return;
    }

    vec3 p = camPos + t * rayDir;
    float rim = clamp(0.5 + 0.5 * dot(p, normalize(vec3(-1.0, 1.5, 1.0))), 0.0, 1.0);
    float hue = 0.48 * t + 0.13 * p.y;
    float level = 0.55 + 0.42 * cos(6.2831853 * hue);
    vec3 pigment;
    if (uColorScheme < 0.5) {
        pigment = mix(vec3(0.42, 0.04, 0.02), vec3(1.0, 0.83, 0.26), level);
    } else if (uColorScheme < 1.5) {
        pigment = mix(vec3(0.02, 0.12, 0.41), vec3(0.32, 0.96, 1.0), level);
    } else if (uColorScheme < 2.5) {
        pigment = 0.55 + 0.42 * cos(6.2831853 * (hue + vec3(0.0, 0.17, 0.35)));
    } else {
        pigment = vec3(level);
    }
    fragColor = vec4(pigment * (0.48 + 0.52 * rim), 1.0);
}
