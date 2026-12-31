# iOS Design Reference — Apple HIG & Liquid Glass

## Visual Foundations

- **Canvas background:** Subtle theme-tinted off-white in Light (Warm Gold default `#FAF7F0`), rich tinted charcoal in Dark (`#181511`), pure `#000000` in Black (AMOLED).
- **Cards & grouped lists:** Crisp `#FFFFFF` in Light (elevated dark surface in Dark/Black), `borderRadius: 20` with `borderCurve: "continuous"`, `StyleSheet.hairlineWidth` themed border, and subtle soft shadow (`0 5px 18px rgba(40, 26, 10, 0.045)`).
- **Dividers:** Inset hairline dividers inside one unified card container (inset past the leading icon/badge, never full-bleed across the badge).
- **Liquid Glass floating controls:** Navigation circular buttons (`38–44pt`, `borderRadius: 999`), floating bottom toolbars, audio/action pills, and bottom sheets use native Liquid Glass / translucent blur material with crisp thin rim highlights.

## Component Patterns

- **Segmented controls:** Capsule track (`borderRadius: 999`, subtle accent-tinted translucent fill) with a sliding white/elevated capsule thumb driven by a smooth spring (`damping: 34, stiffness: 280`).
- **List rows:** Minimum `52–66pt` height, circular leading badges (`borderRadius: 999`), concise title + 1-line muted subtitle, and soft pill trailing metadata (`borderRadius: 999`).
- **Active row styling:** Keep the exact same card background as all sibling rows. Distinguish the active item with a filled `primary` circular badge, a small `6px` accent dot beside the title, and a soft accent-tinted trailing pill.
- **Footer actions:** When a screen or sheet has two bottom actions, place them as two balanced side-by-side pills (`borderRadius: 999`), matching the clarity of the Android bar.
- **Expandable sections & sheets:** Expand smoothly with spring height/opacity transitions and complete outer rounded corners — never leave clipped borders, unfinished seams, or decorative side bars.
- **System integrations:** Use native iOS components whenever Apple provides one (e.g., native `AVRoutePickerView` for AirPlay/Cast, native `Switch` tinted with `primary`, native haptics on selection and completion).

## Motion & Feel

- **Sheets:** Spring in (`damping: 36, stiffness: 280, overshootClamping: true`), swipe-to-dismiss attached strictly to the sheet header so scrolling or dragging interactive controls inside the body never drags the sheet.
- **Press feedback:** Gentle tactile scale (`0.92` on circular primary buttons, `0.985` on cards/rows) with quick spring release.
- **Completion moments:** Pair success haptic feedback with an animated celebratory sheet (progress ring, check mark, concise summary, and one clear primary return CTA).
