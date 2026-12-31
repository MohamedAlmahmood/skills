# Dynamic Theme & Color System Reference

## Palette-Agnostic Accent Architecture

- **Every app brings its own palette:** Define the app’s brand accent (and optional curated presets + custom color wheel) as input tokens, then derive the entire tonal palette dynamically rather than hardcoding colors in screens.
- **No unwanted Material tint:** Never fall back to muddy/default Material green or mismatched warm/cool neutrals when deriving tonal surfaces.
- **Custom Color Support:** When an app offers a custom color picker/wheel, derive complete Light, Dark, and Black tonal roles (surfaces, containers, borders, muted text, and AA-contrast `onPrimary`) automatically from the chosen hue.

## Three Appearances (`light`, `dark`, `black`)

| Role | Light | Dark | Black (AMOLED) |
| :--- | :--- | :--- | :--- |
| Screen / page canvas | Subtle theme-tinted off-white | Rich theme-tinted charcoal | Pure `#000000` |
| iOS card surface | Crisp `#FFFFFF` | Elevated tinted dark card | Subtle lifted dark card (no harsh outline) |
| Android card surface | `surfaceContainerLow` (harmonized tint) | `surfaceContainerLow` (harmonized dark) | Lifted dark container |
| Primary body ink | High-contrast near-black | Soft off-white | Soft off-white |
| Muted / subtitle ink | Theme-harmonized `onSurfaceVariant` | Theme-harmonized `onSurfaceVariant` | Theme-harmonized `onSurfaceVariant` |
| Dividers & card borders | Theme-harmonized `outlineVariant` / soft hairline | Theme-harmonized `outlineVariant` | Subtle dark rim |

## Full Propagation Rule

Apply the active accent palette centrally at the root theme provider (`ThemeContext` / `AppearanceProvider`) so **every** consumer inherits it automatically:

1. **Primary accents:** buttons, active tabs, switches, progress fills, badges, links, and active highlights.
2. **Neutrals & muted text:** subtitles, section hints, metadata labels, card borders, input tracks, and soft pill backgrounds must shift cleanly with the active theme (never leave stale neutral hues behind when switching themes).
3. **Content canvas & decorative elements:** main reading/content backgrounds (Light/Dark), ornamental banners/headers (recolored via GPU duotone matrix or themed SVG so fine linework stays crisp), markers, and medallions all harmonize with the active theme while keeping primary text maximally legible.
4. **Centralized theme picker:** Present presets and any color wheel inside one dedicated Theme / Appearance sheet in Settings; do not scatter inline color dots across individual feature screens.
