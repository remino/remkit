// DOS blue monochrome filter for Ghostty
// Inspired by blue-and-white command-line displays.

const vec3 DOS_BLUE = vec3(0.28, 0.58, 1.0);
const float INTENSITY = 1.0;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);
    float luminance = dot(original.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 color = mix(original.rgb, DOS_BLUE * luminance, INTENSITY);
    fragColor = vec4(color, original.a);
}
