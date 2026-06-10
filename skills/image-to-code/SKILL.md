---
name: image-to-code
description: For visual frontend tasks, generate or request references first, analyze them deeply, then implement faithful code.
---

# Image To Code

Use this skill when the task is visual: website sections, landing pages, app screens, redesigns from screenshots, art-directed UI, or implementation from generated references.

The core rule is simple: do not begin coding a visual interface until there is a visual source to follow or a deliberate reason to proceed without one.

## Required Workflow

1. Infer page sections.
2. Generate or request visual references.
3. Deeply analyze the references.
4. Extract typography, layout, color, spacing, and components.
5. Implement code faithfully.

If the user already supplied screenshots, inspect them closely. If no reference exists and the task is visual, create references first when image generation is available, or ask for a reference when generation is not available.

## Step 1: Infer Page Sections

List the sections or screens needed before generating images:

- Landing page: hero, proof, feature narrative, product detail, testimonials, pricing, CTA, footer.
- Portfolio: intro, selected work, case study cards, process, biography, contact.
- SaaS app: nav, dashboard, object detail, table/list, settings, empty state, error state.
- Ecommerce: product hero, gallery, specs, reviews, cross-sell, checkout cue.
- Mobile app: onboarding, home, detail, creation/editing, confirmation, settings.

Do not force all sections into one image. If the page has multiple different jobs, create multiple references.

## Step 2: Generate Or Request References

For generated references:

- Create one image per section when fidelity matters.
- Keep each reference readable at normal viewing size.
- Include realistic copy and UI density.
- Use a consistent art direction across references.
- Regenerate unclear sections instead of interpreting blur as permission to invent.

For user-supplied references:

- Ask for missing views only if the layout cannot be inferred safely.
- Do not crop an old reference and treat the crop as the main source.
- If multiple screenshots conflict, identify which one controls the implementation.

## Step 3: Deep Analysis

Analyze each reference before writing code. Extract:

- Page role: what the section or screen is trying to accomplish.
- Composition: grid, columns, alignment, section height, visible hierarchy.
- Typography: type mood, approximate scale, weight, line-height, label treatment.
- Color: background, surface, text, muted text, border, accent, status colors.
- Spacing: section padding, card padding, grid gaps, button gaps, list rhythm.
- Components: nav, buttons, cards, tables, forms, tabs, accordions, media, badges.
- Assets: image type, crop, aspect ratio, icon style, illustration style, product mockups.
- Motion implications: which elements would benefit from transitions or reveal timing.
- Responsive implications: what collapses, stacks, hides, or changes priority on mobile.
- States: loading, empty, error, selected, disabled, hover, focus, active.

Write a short analysis summary before implementation when the task is complex.

## Step 4: Extract Implementation Tokens

Turn visual analysis into buildable values:

- Type scale: exact or approximate rem values.
- Spacing scale: reusable tokens, not one-off pixel guesses.
- Radius: consistent values for buttons, cards, inputs, and media.
- Border and shadow: specific roles and intensities.
- Color tokens: named roles and hex/HSL values.
- Breakpoints: where columns collapse or navigation changes.
- Component inventory: which reusable components are needed.
- Asset plan: local assets, generated images, gradients, icons, or placeholders only if clearly marked as temporary during work.

## Step 5: Implement Faithfully

Implement the interface in the existing stack. Check dependencies before importing. Preserve routes, behavior, and content when working inside an existing project.

Faithful does not mean pixel-perfect at the expense of accessibility or responsiveness. It means the final code preserves the reference's hierarchy, density, rhythm, and visual intent while functioning in real browser conditions.

## Rules

- Do not start coding first when the task is visual.
- Do not compress too many sections into one tiny unreadable image.
- Create one reference per section when needed.
- Do not crop old references as the main source.
- Regenerate unclear sections.
- Do not invent a new visual direction halfway through implementation.
- Do not use generated text artifacts from images as final copy when readable copy is available elsewhere.
- Do not implement broken or nonsensical chart labels just because a reference contains decorative chart shapes.
- Do not ignore mobile behavior.
- Do not leave image-derived UI as static screenshots if the user asked for working code.

## Analysis Checklist

Before coding, confirm:

1. Each needed section or screen has a source reference or a stated assumption.
2. The layout grid and responsive behavior are understood.
3. Typography hierarchy is translated into concrete sizes and weights.
4. Color roles are mapped to tokens.
5. Spacing and radius decisions are reusable.
6. Components and interaction states are identified.
7. Assets have a source or generation plan.
8. Accessibility risks in the reference are corrected during implementation.

## Implementation Checklist

Before finishing, verify:

1. The implemented layout matches the reference's hierarchy and section rhythm.
2. Text remains readable at mobile and desktop sizes.
3. Images or generated assets render correctly with stable aspect ratios.
4. Buttons, links, forms, tabs, menus, and other controls are real interactive elements.
5. Hover, focus, active, disabled, loading, empty, and error states exist where relevant.
6. The implementation uses existing project dependencies or documented additions.
7. The final result is not a static image masquerading as an app.
8. Any deliberate deviation from the reference is explained.
