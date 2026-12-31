# Android Design Reference — Material 3 Expressive (M3E)

## Visual Foundations

- **No default muddy green:** Derive neutral tonal surfaces cleanly from the app’s active theme hue — subtle tinted surfaces in Light, rich tinted charcoal in Dark, true `#000000` in Black — rather than generic Material green/sage.
- **Tonal elevation over borders:** Build visual hierarchy using M3 surface container roles (`surface` -> `surfaceContainerLow` -> `surfaceContainer` -> `surfaceContainerHigh` -> `surfaceContainerHighest`) rather than iOS hairline borders or drop shadows.
- **Expressive shape hierarchy:**
  - Hero / summary cards: `borderRadius: 24–28`
  - Segmented group outer corners: `borderRadius: 20–22`
  - Segmented group inner corners: `borderRadius: 8` with `3px` vertical gap between tiles
  - Leading icon containers: `borderRadius: 12–16` squircles
  - Active/selected shapes & pills: morph smoothly to `borderRadius: 999`

## Component Patterns

- **Segmented button groups / tabs:** Connected pill/squircle group (`gap: 4px`, outer pills `20px`, inner corners `10px`) where the selected segment morphs smoothly to a full pill (`999`) filled with `primary` and `onPrimary`.
- **Stacked list groups:** Each row is a `surfaceContainerLow` tile separated by `3px` gap (first tile rounds top corners `20–22px`, last tile rounds bottom corners `20–22px`, middle corners `8px`).
- **Active row styling:** Keep the active tile's background `surfaceContainerLow` (matching sibling tiles). Highlight it via a filled `primary` circular/squircle badge, accent dot, and `primaryContainer` trailing pill.
- **FABs & Floating Toolbars:** Expressive squircle FAB (`borderRadius: 16`) that morphs smoothly into a circle (`height / 2`) when active/recording, paired with tonal icon buttons (`secondaryContainer` when selected).
- **Switches & controls:** Material 3 switches with themed `primary` track, `onPrimary` thumb when checked, and `surfaceContainerHigh` / `outlineVariant` when unchecked.

## Motion Parity with iOS (CRITICAL)

- **Never ship static Android screens.** Every spring glide, tab transition, card press scale (`0.985`), button press bounce (`0.92`), sheet entrance, shape morph (squircle <-> pill), and completion celebration that exists on iOS must feel equally smooth and responsive on Android.
- Use Reanimated UI-thread springs (`damping: 34–37, stiffness: 260–300, overshootClamping: true`) and layout transitions, honoring Reduce Motion.
- Avoid Android-specific visual artifacts like `needsOffscreenAlphaCompositing` glitches or sudden opacity pops during tab switches.
