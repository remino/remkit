// Red-orange monochrome filter for Ghostty
// A hot, high-contrast warning-display phosphor tone.

const vec3 RED_ORANGE = vec3(1.0, 0.28, 0.06);
const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);
    float luminance = dot(original.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 color = mix(original.rgb, RED_ORANGE * luminance, INTENSITY);
    fragColor = vec4(color, original.a);
}
