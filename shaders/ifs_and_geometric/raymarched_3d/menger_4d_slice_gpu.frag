// Third-party: menger-sponge, see THIRD_PARTY_NOTICES.md
// Independent four-axis construction. Each level keeps 48 of 81 children.
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform float uTime;
uniform vec2 uResolution;
uniform vec2 uMousePos;
uniform float uZoom;
uniform vec3 uRotation;
uniform float uPower;
uniform float uIterations;
uniform float uSteps;
uniform float uBailout;
uniform float uColorScheme;
uniform float uFractalType;
uniform float uTransparentBg;
uniform float uSliceIndex;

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

// All four indices are integers below 81. Read least significant trits first.
bool survives(vec4 cell, float depth) {
    for (int level = 0; level < 4; level++) {
        if (float(level) >= depth) break;
        vec4 digit = mod(cell, 3.0);
        vec4 middle = 1.0 - abs(digit - 1.0);
        if (dot(middle, vec4(1.0)) > 1.5) return false;
        cell = floor(cell / 3.0);
    }
    return true;
}

vec3 tint(float height) {
    if (uColorScheme < 0.5) return mix(vec3(0.79,0.23,0.12), vec3(1.0,0.89,0.49), height);
    if (uColorScheme < 1.5) return mix(vec3(0.12,0.43,0.72), vec3(0.58,0.98,0.91), height);
    if (uColorScheme < 2.5) return mix(vec3(0.38,0.22,0.72), vec3(0.99,0.70,0.88), height);
    return vec3(0.52 + 0.45 * height);
}

void main() {
    vec2 uv = (FlutterFragCoord().xy - 0.5 * uResolution)
            * (1.5 / (min(uResolution.x, uResolution.y) * max(uZoom, 0.001)));
    mat3 camera = rotationMatrix(uRotation);
    vec3 origin = vec3(uMousePos, 0.0) + camera * vec3(uv, 0.0);
    vec3 dir = camera * vec3(0.0, 0.0, -1.0);
    fragColor = uTransparentBg > 0.5 ? vec4(0.0) : vec4(0.025,0.041,0.075,1.0);

    // The camera plane through the cube center keeps ray parameters small.
    // Parallel rays can only hit when the fixed coordinate belongs to [0,1).
    vec3 moving = step(vec3(1e-6), abs(dir));
    vec3 motion = sign(dir) * moving;
    vec3 inverse = 1.0 / max(abs(dir), vec3(1e-6));
    if (moving.x == 0.0 && (origin.x < -0.5 || origin.x >= 0.5)) return;
    if (moving.y == 0.0 && (origin.y < -0.5 || origin.y >= 0.5)) return;
    if (moving.z == 0.0 && (origin.z < -0.5 || origin.z >= 0.5)) return;
    vec3 nearT = (-0.5 - origin * motion) * inverse;
    vec3 farT = (0.5 - origin * motion) * inverse;
    float t = max(nearT.x, max(nearT.y, nearT.z));
    float end = min(farT.x, min(farT.y, farT.z));
    if (t >= end) return;
    vec3 face = step(vec3(t), nearT);

    float depth = clamp(floor(uIterations + 0.5), 1.0, 4.0);
    float n = depth < 1.5 ? 3.0 : (depth < 2.5 ? 9.0 : (depth < 3.5 ? 27.0 : 81.0));
    float w = (clamp(floor(uSliceIndex + 0.5), 0.0, 80.0) + 0.5) / 81.0;
    float section = floor(w * n);
    // Scale around the center before translating to preserve exact thirds
    // on axis-aligned views, e.g. (0.5 - 1/6) * 3 can round below 1.
    vec3 start = (origin + dir * t) * n + 0.5 * n;
    vec3 cell = clamp(floor(start), vec3(0.0), vec3(n - 1.0));
    vec3 interval = inverse / n;
    vec3 edge = cell + max(motion, vec3(0.0));
    vec3 nextT = vec3(t) + abs(edge - start) * interval;
    nextT = mix(vec3(1e5), nextT, moving);
    // Each axis can cross at most 80 internal planes. Advance all tied
    // axes at edges/corners, skipping cells touched for zero distance.
    for (int i = 0; i < 244; i++) {
        float leave = min(nextT.x, min(nextT.y, nextT.z));
        if (leave > t && survives(vec4(cell, section), depth)) {
            vec3 normal = normalize(-motion * face + 0.00001 * (-dir));
            float light = 0.57 + 0.43 * dot(normal, vec3(-0.42, -0.52, 0.74));
            float shade = clamp(0.79 - 0.43 * t, 0.45, 1.0);
            fragColor = vec4(tint((cell.y + 0.5) / n) * light * shade, 1.0);
            return;
        }
        if (leave >= end) return;
        t = leave;
        face = step(nextT, vec3(leave));
        cell += motion * face;
        if (any(lessThan(cell, vec3(0.0))) || any(greaterThanEqual(cell, vec3(n)))) return;
        nextT += interval * face;
    }
}
