// Simulated phosphor persistence for Ghostty
// Adds a restrained spatial afterglow around bright terminal text.
// This is an approximation: Ghostty does not expose a previous-frame buffer.

const float PERSISTENCE = 0.16;
const float HALO = 1.75;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec2 pixel = 1.0 / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    vec3 halo = vec3(0.0);
    halo += texture(iChannel0, uv + vec2(pixel.x * HALO, 0.0)).rgb;
    halo += texture(iChannel0, uv - vec2(pixel.x * HALO, 0.0)).rgb;
    halo += texture(iChannel0, uv + vec2(0.0, pixel.y * HALO)).rgb;
    halo += texture(iChannel0, uv - vec2(0.0, pixel.y * HALO)).rgb;
    halo *= 0.25;

    vec3 color = mix(original.rgb, max(original.rgb, halo), PERSISTENCE);
    fragColor = vec4(color, original.a);
}
