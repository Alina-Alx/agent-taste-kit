---
name: design-system-md
description: Generate a precise DESIGN.md file for a project with tokens, components, layout, motion, accessibility, and anti-patterns.
---

# Design System MD

Use this skill when the user asks for a `DESIGN.md`, design system document, style guide, UI rules file, or agent-readable design reference for a project.

The output should be useful to humans and AI agents. It must contain precise values, enforceable rules, and examples of correct usage. Avoid vague mood words without implementation detail.

## Required Output Format

Generate a `DESIGN.md` with these sections:

1. Visual atmosphere
2. Color tokens
3. Typography
4. Layout principles
5. Components
6. Motion
7. Accessibility
8. Anti-patterns

Use Markdown headings and tables where they improve scanning.

## 1. Visual Atmosphere

Describe the product's visual posture in operational terms:

- Audience and trust posture.
- Density level.
- Primary layout rhythm.
- Surface treatment.
- Brand strictness.
- What the interface must never resemble.

Weak:

```text
Modern, clean, beautiful, premium.
```

Strong:

```text
Calm operational interface for finance teams. Medium-high density, strong table alignment, low decoration, white and graphite surfaces, restrained green accent for progress and approval. It must not resemble a consumer banking app or speculative trading dashboard.
```

## 2. Color Tokens

Provide exact values and roles. Include at minimum:

- `--color-bg`
- `--color-surface`
- `--color-surface-raised`
- `--color-text`
- `--color-text-muted`
- `--color-border`
- `--color-accent`
- `--color-accent-hover`
- `--color-focus`
- `--color-success`
- `--color-warning`
- `--color-danger`

For each token, specify usage and contrast notes.

Example:

```md
| Token | Value | Usage |
| --- | --- | --- |
| `--color-bg` | `#f8f7f2` | Page background. Do not use inside cards. |
| `--color-accent` | `#116b5d` | Primary actions and selected states only. |
```

## 3. Typography

Define:

- Font families or acceptable fallbacks.
- Type scale with values.
- Line heights.
- Weights.
- Label treatment.
- Numeral or mono usage.
- Maximum line lengths.

Example:

```md
| Role | Size | Line-height | Weight | Usage |
| --- | --- | --- | --- | --- |
| Display | `4rem` | `1.0` | `650` | First-page hero only. |
| H1 | `2.5rem` | `1.08` | `650` | Page titles. |
| Body | `1rem` | `1.65` | `400` | Long-form content. |
| Label | `0.75rem` | `1.2` | `600` | Form labels and metadata. |
```

## 4. Layout Principles

Define:

- Page max widths.
- Grid columns.
- Section spacing.
- Container padding.
- Card padding.
- Breakpoints.
- Mobile collapse behavior.
- Rules for cards, panels, tables, and forms.

Use numbers:

```md
- Main content max width: `1180px`.
- Desktop grid: 12 columns, `24px` gap.
- Section padding: `96px 0` desktop, `56px 0` mobile.
- Card padding: `24px` desktop, `18px` mobile.
- Mobile breakpoint: stack at `768px`.
```

## 5. Components

Document expected components:

- Buttons.
- Links.
- Inputs.
- Selects.
- Cards or panels.
- Navigation.
- Tables or lists.
- Modals, drawers, or sheets.
- Alerts and toasts.
- Empty, loading, and error states.

For each component, include:

- Purpose.
- Variants.
- States.
- Sizing.
- Accessibility requirements.
- Usage limits.

Example:

```md
### Button

- Variants: `primary`, `secondary`, `ghost`, `danger`.
- Height: `40px` default, `32px` compact, `48px` large.
- Radius: `6px`.
- Primary buttons use `--color-accent`; only one primary button per decision area.
- Required states: hover, focus, active, disabled, loading.
```

## 6. Motion

Define:

- Motion level.
- Duration scale.
- Easing.
- Allowed properties.
- Disallowed effects.
- Reduced-motion behavior.

Example:

```md
- Motion level: restrained.
- Durations: `120ms` hover, `180ms` small state change, `240ms` drawer/sheet.
- Easing: `cubic-bezier(0.2, 0, 0, 1)`.
- Animate opacity, transform, background-color, and border-color.
- Do not animate layout height for long content.
- Respect `prefers-reduced-motion`.
```

## 7. Accessibility

Include project-specific accessibility rules:

- Heading order.
- Landmark usage.
- Focus style.
- Contrast minimums.
- Form labels and errors.
- Keyboard navigation.
- Touch targets.
- Reduced motion.
- Color-independent status.
- Screen-reader text expectations.

Use measurable statements:

```md
- Focus ring: `2px` solid `--color-focus` with `2px` offset.
- Minimum touch target: `44px` by `44px`.
- Error text appears next to the field and is referenced with `aria-describedby`.
```

## 8. Anti-Patterns

List what future agents must avoid:

- Generic feature card rows.
- Unverified imports.
- Placeholder text as final copy.
- Broken image URLs.
- Inconsistent radius or shadow systems.
- Inaccessible clickable divs.
- Motion that ignores reduced-motion preferences.
- New brand colors outside the token set.
- Dense tables without mobile behavior.

Make anti-patterns project-specific when possible.

## Precision Rules

- Include exact values.
- Name tokens consistently.
- Prefer tables for token and type scales.
- Include component states, not just component names.
- Explain when to use a pattern and when not to use it.
- Keep the document concise enough for agents to read during implementation.

## Final Check

Before delivering `DESIGN.md`:

1. All eight required sections are present.
2. Color tokens have exact values and roles.
3. Typography has exact sizes, weights, and line heights.
4. Layout rules include widths, spacing, breakpoints, and collapse behavior.
5. Components include variants and states.
6. Motion rules include durations, easing, allowed properties, and reduced-motion behavior.
7. Accessibility rules are measurable.
8. Anti-patterns are concrete and enforceable.
