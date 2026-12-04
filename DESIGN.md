# Neuromancer — Design Notes

Neuromancer pairs cold bio-mechanical noir surfaces with surgical teal, warm ivory text, steel-blue focus cues, and restrained flesh-toned signal colors.

## Palette Architecture

- **Surfaces:** `#053632` primary surgical teal (`base00`), `#0f4642` raised clinical panels (`base01`), `#375c59` muted teal selection and inactive borders (`base02`), with `#032824` (`base10`) and `#011b18` (`base11`) for deep recessed chrome.
- **Text:** `#fee9e3` warm ivory foreground (`base05`, 11.7:1 on `#053632`), `#fff0eb` light foreground (`base06`), `#fbfbfb` clinical white (`base07`), `#a6bab4` dark foreground (`base04`), and `#9aafa9` readable muted text (`base03`, 6.4:1 on `#053632`).
- **Accents:** `#8fb2c8` steel blue (`accent`/`blue`) and `#b4cfdf` bright blue for primary focus; `#9bc8c4` / `#bee0d6` surgical mint for active states and hints; `#86b8a8` / `#a0cfbf` bio seafoam for success; `#c5b77c` / `#dccd91` tarnished brass for warnings; `#d89a99` / `#f0b1ae` flesh rose and `#d8897f` scar coral for errors; `#b79bb4` / `#d8b9d5` neural lilac for secondary syntax.

## Shell, Motion & Media Pipeline

- **`shell.toml`:** Hard-edged clinical geometry with opaque `#053632` bar, `#0f4642` popup/launcher/menu cards, `#8fb2c8 → #bee0d6 → #b79bb4` gradient active borders, and distinct bottom/left accent rules for hover, focus, and selected states.
- **`hyprland.lua`:** 3px corners, crisp 1px texture-pass blur with heavy film grain (`noise = 0.77`), subtle `#011b18` shadows, custom tab groupbar chrome, and four Bezier motion curves (`neuromancerLink`, `neuromancerDrift`, `neuromancerCut`, `neuromancerPulse`).
- **Chromoth media pipeline:** All six stills, the 5-second CRT signal-lock boot intro (`backgrounds/intros/01-case-awakening.mp4`), and all three 6-second seamless desktop loops (`backgrounds/loops/*.mp4`) were processed through [Chromoth](https://github.com/OldJobobo/chromoth) synced directly to `colors.toml`. Sub-4K teaser stills were composited into 4K multi-feed dossiers (`04-chiba-triptych.jpg` and `06-ono-sendai-dossier.jpg`) before filtering.
- **Git-install fallback:** `colors.toml` mirrors `hyprland_active_border` and `hyprland_inactive_border` so `omarchy theme install` preserves the three-stop border gradient even when theme-supplied Lua is skipped.
