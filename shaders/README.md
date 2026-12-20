# Shaders

I basically made most of them with Codex for Ghostty. Some examples below.

## Ghostty

The monochrome colour shaders are mutually exclusive: choose one in your Ghostty
config, then layer the optional CRT effects around it.

Available phosphor colours:

- `amber.glsl` — classic amber
- `grayscale.glsl` — neutral monochrome
- `green.glsl` — DEC/green-screen phosphor
- `cool-white.glsl` — late CRT or monochrome LCD
- `warm-white.glsl` — ivory CRT phosphor
- `cyan.glsl` — cool early-80s phosphor
- `red.glsl` — red phosphor / cyberpunk
- `blue.glsl` — icy sci-fi display
- `tobacco.glsl` — muted brown-orange phosphor
- `sepia.glsl` — soft paper-like vintage tone
- `dos-blue.glsl` — blue-and-white command-line display
- `magenta.glsl` — vivid cyberpunk phosphor
- `red-orange.glsl` — hot warning-display phosphor
- `night-vision.glsl` — darker military-display green

Optional retro display effects:

- `persistence.glsl` — simulated phosphor afterglow
- `scanlines.glsl` — subtle horizontal scanlines
- `aperture-grille.glsl` — RGB phosphor-mask texture
- `flicker.glsl` — gentle animated brightness variation
- `dither.glsl` — restrained ordered dithering
- `dither-1bit.glsl` — black-and-white early-computer dithering
- `dither-cga.glsl` — four-colour CGA-style dithering
- `dither-ega.glsl` — eight-colour EGA-style dithering
- `dither-amber.glsl` — four-level amber-terminal dithering
- `text-ghosting.glsl` — subtle offset glyph echo
- `signal-artifacts.glsl` — occasional tearing, dropouts, and brightness bands

### Glowing Amber

```ini
custom-shader = ~/.config/ghostty/shaders/horizontal-jitter.glsl
custom-shader = ~/.config/ghostty/shaders/noise.glsl
custom-shader = ~/.config/ghostty/shaders/amber.glsl
custom-shader = ~/.config/ghostty/shaders/phosphor-saturation.glsl
custom-shader = ~/.config/ghostty/shaders/softness.glsl
custom-shader = ~/.config/ghostty/shaders/bleeding.glsl
custom-shader = ~/.config/ghostty/shaders/glow.glsl
custom-shader = ~/.config/ghostty/shaders/phosphor.glsl
custom-shader = ~/.config/ghostty/shaders/uneven-brightness.glsl
custom-shader = ~/.config/ghostty/shaders/shadow-mask.glsl

custom-shader-animation = true
```

To use another colour, replace the `amber.glsl` line with one of the presets,
for example:

```ini
custom-shader = ~/.config/ghostty/shaders/green.glsl
```

For a restrained green CRT look, layer the effects after the colour shader:

```ini
custom-shader = ~/.config/ghostty/shaders/green.glsl
custom-shader = ~/.config/ghostty/shaders/persistence.glsl
custom-shader = ~/.config/ghostty/shaders/scanlines.glsl
custom-shader = ~/.config/ghostty/shaders/glow.glsl
custom-shader = ~/.config/ghostty/shaders/aperture-grille.glsl
custom-shader = ~/.config/ghostty/shaders/flicker.glsl

custom-shader-animation = true
```

### CRT

```ini
custom-shader = ~/.config/ghostty/shaders/horizontal-jitter.glsl
custom-shader = ~/.config/ghostty/shaders/noise.glsl
custom-shader = ~/.config/ghostty/shaders/fringing.glsl
custom-shader = ~/.config/ghostty/shaders/softness.glsl
custom-shader = ~/.config/ghostty/shaders/bleeding.glsl
custom-shader = ~/.config/ghostty/shaders/glow.glsl
custom-shader = ~/.config/ghostty/shaders/phosphor.glsl
custom-shader = ~/.config/ghostty/shaders/uneven-brightness.glsl
custom-shader = ~/.config/ghostty/shaders/shadow-mask.glsl

custom-shader-animation = true
```
