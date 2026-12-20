// Tobacco monochrome filter for Ghostty
// A muted brown-orange tone inspired by aged phosphor displays.

const vec3 TOBACCO = vec3(0.82, 0.46, 0.16);
const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);
    float luminance = dot(original.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 color = mix(original.rgb, TOBACCO * luminance, INTENSITY);
    fragColor = vec4(color, original.a);
}
