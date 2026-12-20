// Subtle 4x4 ordered dithering for Ghostty
// Adds a low-resolution, period-corrected computer-display texture.

const float DITHER_STRENGTH = 0.18;
const float LEVELS = 32.0;

float bayer4(vec2 position) {
    int x = int(mod(position.x, 4.0));
    int y = int(mod(position.y, 4.0));
    int index = x + y * 4;

    if (index == 0) return 0.0;
    if (index == 1) return 8.0;
    if (index == 2) return 2.0;
    if (index == 3) return 10.0;
    if (index == 4) return 12.0;
    if (index == 5) return 4.0;
    if (index == 6) return 14.0;
    if (index == 7) return 6.0;
    if (index == 8) return 3.0;
    if (index == 9) return 11.0;
    if (index == 10) return 1.0;
    if (index == 11) return 9.0;
    if (index == 12) return 15.0;
    if (index == 13) return 7.0;
    if (index == 14) return 13.0;
    return 5.0;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float threshold = (bayer4(fragCoord) + 0.5) / 16.0 - 0.5;
    vec3 quantized = floor((original.rgb + threshold / LEVELS) * LEVELS) / LEVELS;
    vec3 color = mix(original.rgb, quantized, DITHER_STRENGTH);

    fragColor = vec4(color, original.a);
}
