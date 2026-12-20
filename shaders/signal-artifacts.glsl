// Subtle analogue signal artifacts for Ghostty
// Combines occasional horizontal tearing, dropout bands, and brightness bands.
// Enable custom-shader-animation for the artifacts to animate.

const float ARTIFACT_STRENGTH = 0.35;

float hash(float value) {
    return fract(sin(value * 127.1) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    float frame = floor(iTime * 3.0);
    float row = floor(fragCoord.y);

    float event = step(0.84, hash(frame));
    float bandCenter = hash(frame + 1.0);
    float bandHeight = mix(0.008, 0.055, hash(frame + 2.0));
    float band = (1.0 - smoothstep(
        0.0,
        bandHeight,
        abs(uv.y - bandCenter)
    )) * event;

    float rowNoise = hash(row + frame * 19.0) - 0.5;
    float tear = rowNoise * 0.006 * band * ARTIFACT_STRENGTH;
    vec2 shiftedUv = clamp(uv + vec2(tear, 0.0), 0.0, 1.0);
    vec4 original = texture(iChannel0, uv);
    vec3 color = texture(iChannel0, shiftedUv).rgb;

    float dropout = step(0.94, hash(frame + 3.0)) * band;
    float brightness = 1.0 + band * (hash(frame + 4.0) - 0.5) * 0.45;

    color = mix(original.rgb, color, ARTIFACT_STRENGTH * band);
    color *= brightness;
    color *= 1.0 - dropout * 0.65;

    fragColor = vec4(color, original.a);
}
