// Night-vision monochrome filter for Ghostty
// A darker, less saturated green for a military-display feel.

const vec3 NIGHT_VISION = vec3(0.18, 0.72, 0.12);
const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);
    float luminance = dot(original.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 color = mix(original.rgb, NIGHT_VISION * luminance, INTENSITY);
    fragColor = vec4(color, original.a);
}
