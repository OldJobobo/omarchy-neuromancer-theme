# Omarchy Neuromancer Theme

Cold bio-mechanical noir built from surgical teal, warm ivory, blue steel, and restrained flesh-toned signal colors. Ships six Chromoth-filtered wallpapers, a matching CRT signal-lock boot intro, and three seamless animated loops for Omarchy 4.5+.

## Preview

![Neuromancer desktop preview — Neovim, btop, ANSI swatches, terminal status, and Case Awakening wallpaper](preview.png)

*Captured on Omarchy 4 using `backgrounds/01-case-awakening.jpg`. Window layout and applications are for preview only; the theme does not change your window layout.*

## Palette

![Neuromancer Base24 palette card — all 24 slots across surgical teal, warm ivory, blue steel, and flesh rose](palette-card.png)

`colors.toml` is the canonical runtime palette, mirrored in `neuromancer-base24.yaml`. Primary ivory (`#fee9e3`) holds 11.7:1 contrast on `#053632`, muted text (`#9aafa9`) stays at 6.4:1, and `#375c59` keeps selections readable across terminals, editors, and single-token apps.

## Install

For **Omarchy 4.5+**, install directly from GitHub:

```bash
omarchy theme install https://github.com/OldJobobo/omarchy-neuromancer-theme
```

Switch to it later with:

```bash
omarchy theme set neuromancer
```

## Wallpapers, Boot Intro & Loops

![Neuromancer wallpaper contact sheet — six Chromoth-filtered stills with intro and seamless loop badges](wallpaper-contact-sheet.jpg)

Six 2560×1440 stills in `backgrounds/` (`10.8 MiB`), one matching 5-second CRT boot intro in `backgrounds/intros/` (`14.4 MiB`), and three 6-second seamless CRT glitch loops in `backgrounds/loops/` (`20.5 MiB`), all synced to `colors.toml`.

| File | Title | Treatment | Motion Assets |
| :--- | :--- | :--- | :--- |
| `backgrounds/01-case-awakening.jpg` | Case Awakening *(default)* | Staggered CRT shadow mask + circuit glyphs + mint corona | Boot intro (`intros/01-case-awakening.mp4`) · Glitch loop (`loops/01-case-awakening.mp4`) |
| `backgrounds/02-wintermute-whisper.jpg` | Wintermute Whisper | Obsidian 3-drum Risograph + ink bleed + copyscan | Still |
| `backgrounds/03-chiba-scar.jpg` | Chiba Scar | Contour edge dither + hex overlay + Chromoth CV HUD v2 tactical socket lock | Still |
| `backgrounds/04-chiba-triptych.jpg` | Chiba Triptych | Bar-safe 3-monitor surveillance wall (CRT shadow, dimmed Bayer CCTV, phosphor VHS) with NanoDet/OCR CV HUD v2 & unifying Chromoth pass | Async 3-monitor glitch loop (`loops/04-chiba-triptych.mp4`) |
| `backgrounds/05-chatsubo-gibson.jpg` | Chatsubo (William Gibson) | CRT shadow mask + warm coral-amber lamp bloom + YuNet 5-point Face-ID & Location-ID HUD | Glitch loop (`loops/05-chatsubo-gibson.mp4`) |
| `backgrounds/06-ono-sendai-dossier.jpg` | Ono-Sendai Dossier | 4-feed surveillance composite + Obsidian Riso + YuNet dual Face-ID & NanoDet Location-ID HUD | Still |

## Boot Unlock Screen

![Neuromancer Plymouth boot unlock screen — circuit-trace Neuromancer wordmark over surgical teal with warm ivory passphrase prompt](preview-unlock.png)

Ships `unlock.png` and `preview-unlock.png` for Omarchy's boot unlock switcher (`Appearance → Unlock`), or apply directly:

```bash
omarchy plymouth set-by-theme neuromancer
```

## What's Included

- **Authored Omarchy shell (`shell.toml`):** Clinical `#053632` bar, `#0f4642` popup/menu/launcher cards, `#8fb2c8 → #bee0d6 → #b79bb4` gradient borders, and directional accent rules for hover, focus, and selection.
- **Authored Hyprland styling (`hyprland.lua`):** 3px corners, three-stop active borders, textured grain blur pass, custom groupbar chrome, and four Bezier motion curves (`neuromancerLink`, `neuromancerDrift`, `neuromancerCut`, `neuromancerPulse`).
- **Animated media & boot unlock:** Native Omarchy `backgrounds/intros/` boot intro, `backgrounds/loops/` seamless H.264 desktop loops (2560×1440, 24fps, `yuv420p`), and `unlock.png` / `preview-unlock.png` Plymouth boot-unlock assets.
- **Custom app themes:** `btop.theme`, `zellij.kdl`, offline vendored `vencord.theme.css`, and `neuromancer-base24.yaml`.
- **Optional overrides:** `gtk.css`, Chromium tint (`chromium.theme`), keyboard backlight (`keyboard.rgb`), and `Yaru-prussiangreen-dark` icons (`icons.theme`).

## Compatibility and Notes

- **Omarchy 4.5+ target:** Shell surfaces (`shell.toml`), `btop.theme`, wallpapers/intros/loops, and generated terminal/editor palettes derive from `colors.toml`.
- **Git installs vs. local working copies:** `omarchy theme install` ignores theme-supplied `*.lua` files and generates Hyprland borders from `colors.toml`. Neuromancer declares `hyprland_active_border` and `hyprland_inactive_border` in `colors.toml` so Git installs preserve the three-stop border gradient; corners, blur texture, groupbar styling, and custom animations in `hyprland.lua` apply only from a local working copy (or via [theme-link](https://github.com/ministry-of-taste/theme-link) for trusted sources).
- Legacy Omarchy 3.8 files (Waybar, Walker, Mako, SwayOSD, Hyprlock) and redundant generated terminal/editor configs are omitted.
- `gtk.css`, `vencord.theme.css`, and `zellij.kdl` apply only when loaded by your setup.

## Attribution

- **Theme palette, shell styling, Hyprland motion, and Chromoth treatments:** OldJobobo (processed with [Chromoth](https://github.com/OldJobobo/chromoth))
- **Source imagery:** Adapted from Apple TV+ *Neuromancer* promotional artwork and teaser stills carrying Apple TV+ branding.
- **Vendored Discord base:** Derived from [imbypass/base16-Discord](https://github.com/imbypass/base16-Discord) by `@bypass_`.
