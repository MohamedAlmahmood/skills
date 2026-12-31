# Dynamic Theme & Color System Reference

## Default & Curated Accent Presets

- **Default:** Warm Gold (`dawn` — dot `#C97A18`, light primary `#8A5616`, dark/black primary `#E5B472`).
- **Curated presets:** Warm Gold, Original Green (`#00723F` light / `#5FCF92` dark), Fajr Sky Blue (`#3B6BB0`), Warm Clay (`#B85937`), Teal (`#1B7A7E`), Violet (`#6E4FA0`), Rose (`#B8436B`), Crimson (`#9E3440`), Olive (`#637328`), Indigo (`#3F4FA6`), Coral (`#C95B42`), Slate (`#58636E`).
- **Custom Color Wheel:** Allows picking any custom hex color smoothly; automatically derives full Light, Dark, and Black tonal roles (surfaces, containers, borders, muted text, and accessible `onPrimary` contrast) from the chosen hue.

## Three Appearances (`light`, `dark`, `black`)

| Role | Light | Dark | Black (AMOLED) |
| :--- | :--- | :--- | :--- |
| Screen / page canvas | Subtle theme-tinted paper (e.g. `#FAF7F0` Warm Gold, `#F4F9F5` Green, `#F3F9F9` Teal) | Rich theme-tinted charcoal (e.g. `#181511`, `#101813`, `#10191A`) | Pure `#000000` |
| iOS card surface | Crisp `#FFFFFF` | Elevated tinted dark card | Subtle lifted dark card (no harsh outline) |
| Android card surface | `surfaceContainerLow` (harmonized tint) | `surfaceContainerLow` (harmonized dark) | Lifted dark container |
| Primary body ink | High-contrast near-black | Soft warm/neutral off-white | Soft off-white |
| Muted / subtitle ink | Theme-harmonized `onSurfaceVariant` | Theme-harmonized `onSurfaceVariant` | Theme-harmonized `onSurfaceVariant` |
| Dividers & card borders | Theme-harmonized `outlineVariant` / soft hairline | Theme-harmonized `outlineVariant` | Subtle dark rim |

## Full Propagation Rule

Apply the active accent palette centrally at the root theme provider (`ThemeContext` / `AppearanceProvider`) so **every** consumer inherits it automatically:

1. **Primary accents:** buttons, active tabs, switches, progress fills, badges, links, and active recitation/reading highlights.
2. **Neutrals & muted text:** subtitles, section hints, metadata labels, card borders, input tracks, and soft pill backgrounds must shift cleanly with the chosen theme (never leave warm brown/taupe subtitles or beige borders behind when the user picks Teal, Blue, Green, or Rose!).
3. **Reading canvas & ornaments:** main content paper background (Light/Dark), ornamental banners/headers (recolored via GPU duotone matrix or themed SVG so fine linework stays razor-sharp), verse/section markers, and page-number medallions all harmonize with the chosen theme while preserving high legibility for the text itself.
4. **Centralized theme picker:** Present presets + interactive color wheel inside one dedicated Theme Color sheet in Settings; do not add redundant color swatch dots to individual feature screens.
