// Text ghosting effect for Ghostty
// Adds a restrained offset echo around bright glyphs.
// This is spatial ghosting, not a true previous-frame trail.

const float GHOST_STRENGTH = 0.18;
const float GHOST_OFFSET = 1.25;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec2 pixel = 1.0 / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    vec3 echo = texture(
        iChannel0,
        uv - vec2(pixel.x * GHOST_OFFSET, pixel.y * GHOST_OFFSET)
    ).rgb;

    vec3 color = max(original.rgb, echo * GHOST_STRENGTH);
    fragColor = vec4(color, original.a);
}
