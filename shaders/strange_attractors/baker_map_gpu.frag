// Third-party: baker-map, see THIRD_PARTY_NOTICES.md
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec2 uResolution;
uniform vec2 uPan;
uniform float uZoom;
uniform float uSteps;
uniform float uTransparentBg;

out vec4 fragColor;

void main() {
    vec2 delta = (FlutterFragCoord().xy - 0.5 * uResolution)
               / (min(uResolution.x, uResolution.y) * uZoom);
    vec2 p = vec2(0.5) + (delta + uPan) * vec2(1.0, -1.0);
    if (p.x < 0.0 || p.y < 0.0 || p.x >= 1.0 || p.y >= 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0 - uTransparentBg);
        return;
    }

    for (int i = 0; i < 12; ++i) {
        if (float(i) >= uSteps) break;
        float strip = floor(2.0 * p.x);
        p = vec2(2.0 * p.x - strip, 0.5 * (p.y + strip));
    }

    // Red and green retain both coordinates. Blue marks alternating eighths
    // of the final height, one band per input strip after three steps.
    float band = mod(floor(8.0 * p.y), 2.0);
    fragColor = vec4(p, mix(1.0, 0.18, band), 1.0);
}
