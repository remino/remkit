// Gentle CRT brightness flicker for Ghostty
// Enable custom-shader-animation for the animation to run.

const float FLICKER_STRENGTH = 0.012;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float slow = sin(iTime * 2.1) * 0.65;
    float fast = sin(iTime * 11.0) * 0.35;
    float brightness = 1.0 + FLICKER_STRENGTH * (slow + fast);

    fragColor = vec4(original.rgb * brightness, original.a);
}
