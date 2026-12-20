// 1-bit computer dithering for Ghostty
// Inspired by early monochrome home computers and terminals.

const float DITHER_STRENGTH = 1.0;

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
    float luminance = dot(original.rgb, vec3(0.2126, 0.7152, 0.0722));
    float threshold = (bayer4(fragCoord) + 0.5) / 16.0 - 0.5;
    float value = step(0.5, luminance + threshold * DITHER_STRENGTH);
    fragColor = vec4(vec3(value), original.a);
}
