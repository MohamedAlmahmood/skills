---
name: mobile-dual-platform-design
description: >-
  Opinionated dual-platform mobile design system for iOS (Apple Liquid Glass)
  and Android (Material 3 Expressive) with shared silky spring motion,
  app-wide dynamic theming (Light / Dark / Black + full accent propagation),
  zero-flicker controls, and interactive preview-first workflow. Use when
  designing, redesigning, auditing, polishing, or implementing mobile UI
  screens and components for iOS and Android.
---

# Mobile Dual-Platform Design Language (iOS Liquid Glass + Android M3 Expressive)

Build mobile apps that feel **unmistakably native on each OS** while sharing one cohesive visual soul, smooth spring motion, and app-wide dynamic theme system.

## Core Non-Negotiable Rules

1. **Strict platform separation — never mix iOS and Android UI.**
   - **iOS (`Platform.OS !== "android"`):** Apple Human Interface Guidelines + Liquid Glass translucency, crisp pure-white elevated cards (`#FFFFFF` in light), hairline borders, subtle shadows, circular pill buttons, and native iOS controls/sheets.
   - **Android (`Platform.OS === "android"`):** Material 3 Expressive (M3E) tonal surface hierarchy, borderless tonal cards, `3px`-gapped segmented stacks (`20px` outer / `8px` inner radii), squircle icons that morph toward pills, expressive FABs, and M3 switches.
   - Never render Android M3E segmented stacks or tonal cards on iOS, and never render iOS Liquid Glass or hairline-bordered white cards on Android.

2. **Equal, silky-smooth spring animations on BOTH iOS and Android.**
   - Android must have the **exact same level of fluid motion** as iOS — never leave Android static or stiff while iOS animates smoothly.
   - Use responsive, overshoot-clamped springs for sheets, tab switches, and list reveals (`damping: 34–37, stiffness: 260–300, overshootClamping: true`) and crisp press feedback (`scale: 0.92–0.985`).
   - Respect Reduce Motion everywhere.

3. **App-wide dynamic theming with zero leftover colors.**
   - Respect each app’s own chosen brand/accent palette (and optional user-selected presets or custom color wheel). Never force an unrequested muddy green tint on Android or leave hardcoded fallback colors behind.
   - Support **Light**, **Dark**, and **Black (true `#000000` AMOLED)** looks across the app’s theme palette and any custom color selection.
   - Every element follows the active theme: primary buttons, switches, active indicators, badges, highlights, **muted subtitles & captions**, card borders/tints, and decorative accents — while keeping primary reading ink high-contrast and effortless on the eyes.
   - Keep theme picking centralized in one Appearance / Theme Color sheet; do not scatter inline color dots on individual feature screens.

4. **Uniform card backgrounds & finished geometry.**
   - Active/current rows inside a grouped list keep the **same background surface** as sibling rows; mark the active row cleanly with a filled accent badge, dot, and tinted pill instead of tinting the entire row background.
   - Expandable cards, accordions, and modals must look completely finished at rest and while expanded (clean alignment, zero stray side lines or awkward half-borders).
   - Footer bars with two primary actions use clean side-by-side pills on both platforms.

5. **Zero visual blink and clean gesture ownership.**
   - Never flash spinners, dimmed disabled styles, or `"Loading…"` copy during quick (<350ms) background warm-ups or tab switches. Keep taps safely guarded while delaying visual loading chrome (`showOnMount: false`, `delay: 350ms`).
   - Interactive controls inside scrollable sheets (color wheels, sliders, scrubbers) must claim touches natively (`minDistance(0)`) and pause parent scroll so dragging the control never scrolls or dismisses the sheet.
   - Never duplicate a native system picker (such as AirPlay / Cast) with a custom extra button or sheet — wire everything cleanly behind the single native control.

6. **Preview-first workflow for new screens and major redesigns.**
   - Before writing app code for a new screen or redesign, present interactive phone-sized previews for **both iOS and Android** with working animations so the user can experience the motion and confirm the direction first.
   - Preserve unrelated working widgets and screens untouched, merge redundant screens when an interactive control replaces a separate page, and prefer real-world user labels (e.g., actual book page numbers instead of internal offsets).

## Detailed Platform References

Read the relevant reference when implementing or auditing a specific layer:

- **iOS Apple Liquid Glass rules & tokens:** [ios-liquid-glass.md](./references/ios-liquid-glass.md)
- **Android Material 3 Expressive rules & tokens:** [android-m3-expressive.md](./references/android-m3-expressive.md)
- **App-wide dynamic theme & Light/Dark/Black system:** [theme-and-color-system.md](./references/theme-and-color-system.md)

## Pre-Delivery Checklist

Before finishing any UI task, verify every item:

- [ ] iOS uses Apple Liquid Glass + crisp grouped cards; Android uses M3 Expressive tonal surfaces + segmented stacks (zero cross-platform bleed).
- [ ] Animations are smooth, spring-driven, and present on **both** iOS and Android (and respect Reduce Motion).
- [ ] Switching theme colors updates buttons, switches, muted subtitles, card borders, surfaces, highlights, and ornaments everywhere — in Light, Dark, and Black modes.
- [ ] Active list rows match sibling row backgrounds and stay clearly marked via badge/dot/pill.
- [ ] Quick navigation returns and tab switches produce zero dimming/spinner/text blinks.
- [ ] Draggable controls inside sheets never scroll or dismiss their parent sheet.
