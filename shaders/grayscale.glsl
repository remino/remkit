// Grayscale filter for Ghostty
// Converts the terminal to neutral luminance while preserving alpha.

const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float luminance = dot(
        original.rgb,
        vec3(0.2126, 0.7152, 0.0722)
    );

    vec3 grayscale = vec3(luminance);
    vec3 color = mix(original.rgb, grayscale, INTENSITY);

    fragColor = vec4(color, original.a);
}
