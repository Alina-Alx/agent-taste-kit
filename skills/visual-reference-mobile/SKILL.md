---
name: visual-reference-mobile
description: Generate image references for mobile app screens and flows using native platform conventions, with no code output.
---

# Visual Reference Mobile

Use this skill when the output should be mobile app screen references, not code. The goal is to create enough screens for a real flow, with platform-appropriate navigation, safe areas, density, and interaction patterns.

No code output. No implementation snippets. The deliverable is visual reference imagery and, when useful, short labels explaining each screen's role.

## Platform Mode

Choose one platform mode before generating screens:

- `iOS-native`: iOS navigation bars, tab bars, sheets, rounded grouped lists, safe areas, native control rhythm.
- `Android-native`: Material-style top app bars, navigation bars, FABs when appropriate, Material surfaces, Android spacing and control patterns.
- `cross-platform`: custom product UI that still respects mobile ergonomics, safe areas, touch targets, and platform-neutral navigation.

Do not mix platform conventions randomly. A screen can be custom, but it still needs coherent mobile behavior.

## Flow Planning

Generate enough screens for the flow. A single home screen is rarely enough when the task involves an app experience.

Common flow sets:

- Onboarding: welcome, permissions, preference selection, completion.
- Consumer app: home, list, detail, create/edit, confirmation.
- Productivity app: dashboard, object list, object detail, composer, settings.
- Commerce app: browse, product detail, cart, checkout, order confirmation.
- Finance app: overview, transaction detail, transfer, verification, receipt.
- Health app: today view, log entry, trends, coaching, settings.

Each screen should have a clear job and a visible next action.

## Mobile Composition Rules

- Respect safe areas at top and bottom.
- Keep text readable on phone-size screens.
- Use app-native navigation: tab bars, stack navigation, drawers, sheets, or top bars based on platform mode.
- Preserve touch target size. Primary controls should feel tappable.
- Use vertical rhythm. Mobile screens fail quickly when spacing is random.
- Avoid desktop cards squeezed into phone width.
- Use bottom sheets and segmented controls only when they fit the platform.
- Keep charts, tables, and timelines simplified enough to read on a phone.
- Show status and feedback where relevant: selected item, active tab, loading, empty, error, success.

## Visual Rules

- Avoid phone-sized websites. Mobile app screens need app structure, not a narrow landing page.
- Avoid random dashboards and fake charts. If a chart appears, labels and values should be meaningful.
- Use realistic content density for the app type.
- Keep icon style consistent.
- Use one navigation model per flow unless the product genuinely needs a modal or sheet transition.
- Do not overuse gradients, glow, or glass effects. Mobile UI benefits from clarity.
- Do not hide primary actions below unsafe or unreachable areas.
- Do not place tiny text inside chart labels, maps, or cards where it cannot be read.

## Screen Reference Prompt Shape

When generating, include:

- App category and audience.
- Platform mode.
- Flow name.
- Screen role.
- Navigation pattern.
- Key components.
- Density.
- Palette and typography direction.
- Required state, such as empty, loading, selected, or success.

Example:

```text
Create an iOS-native mobile app reference screen for a personal finance app. Screen role: transaction detail after a flagged subscription renewal. Use an iOS navigation bar, grouped sections, readable SF-style typography, calm white and graphite palette with one amber warning accent, clear merchant row, timeline, dispute button, and bottom safe area. No fake charts, no website hero layout.
```

## Minimum Flow Completeness

For any flow, include:

1. Entry screen.
2. Main working screen.
3. Detail or editing screen.
4. Confirmation, result, or state screen.

For complex flows, add permission, error, empty, or settings screens when they affect the user experience.

## Do Not

- Output code.
- Create only one screen for a multi-step flow.
- Mix iOS and Android conventions without a stated cross-platform reason.
- Use web nav bars inside phone screens.
- Fill screens with generic chart cards.
- Use decorative fake data that cannot guide implementation.
- Ignore safe areas.
- Make critical actions too small or unreachable.
- Crop screens so navigation or bottom actions are missing.

## Final Check

Before delivering references:

1. Platform mode is clear.
2. The number of screens supports the flow.
3. Safe areas and navigation are respected.
4. Text is readable at phone size.
5. Controls look tappable.
6. Charts and data, if present, are meaningful.
7. No code has been output.
