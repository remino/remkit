// Subtle RGB aperture grille for Ghostty
// Suggests a CRT phosphor mask without adding screen curvature.

const float MASK_STRENGTH = 0.08;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 original = texture(iChannel0, uv);

    float stripe = mod(floor(fragCoord.x), 3.0);
    vec3 mask = stripe < 1.0
        ? vec3(1.0, 0.94, 0.94)
        : (stripe < 2.0 ? vec3(0.94, 1.0, 0.94) : vec3(0.94, 0.94, 1.0));

    vec3 color = original.rgb * mix(vec3(1.0), mask, MASK_STRENGTH);
    fragColor = vec4(color, original.a);
}
