// Subtle scanlines for Ghostty
// Keeps the effect restrained so small terminal text stays readable.

const float SCANLINE_STRENGTH = 0.035;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float scanline = 1.0 - SCANLINE_STRENGTH *
        (0.5 + 0.5 * cos(fragCoord.y * 3.14159265));

    fragColor = vec4(original.rgb * scanline, original.a);
}
