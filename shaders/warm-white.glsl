// Warm white monochrome filter for Ghostty
// Inspired by warm CRT phosphors and aged terminal displays.

const vec3 WARM_WHITE = vec3(1.0, 0.86, 0.66);
const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float luminance = dot(
        original.rgb,
        vec3(0.2126, 0.7152, 0.0722)
    );

    vec3 warmWhite = WARM_WHITE * luminance;
    vec3 color = mix(original.rgb, warmWhite, INTENSITY);

    fragColor = vec4(color, original.a);
}
