---
name: redesign-audit
description: Improve an existing frontend without breaking routes, behavior, copy, analytics, forms, brand assets, or user workflows.
---

# Redesign Audit

Use this skill when the project already exists and the task is to improve, modernize, polish, or redesign it. The priority is to raise quality while preserving function.

Do not treat a redesign as permission to replace the product. Existing routes, copy, analytics labels, forms, events, data loading, brand assets, permissions, and user workflows remain binding unless the user explicitly asks to change them.

## Workflow: Scan -> Diagnose -> Fix

### 1. Scan

Inspect the current app before editing:

- File structure, framework, styling approach, component library, and routing.
- `package.json` and lockfiles before adding imports or dependencies.
- Existing design tokens, global CSS, Tailwind config, theme providers, and component primitives.
- Key pages and components involved in the task.
- Current copy, form fields, tracking labels, test IDs, ARIA labels, and data attributes.
- Screenshots or browser state if the app can run locally.

Record what must be preserved.

### 2. Diagnose

Identify quality issues by category. Be specific. Avoid taste-only criticism.

- Typography: weak hierarchy, inconsistent scale, poor line-height, illegible labels, crowded headings.
- Color: inconsistent roles, low contrast, too many accents, unclear state colors, unsupported brand drift.
- Layout: weak alignment, unstable grids, stretched content, crowded sections, excessive card nesting.
- Spacing: inconsistent tokens, cramped controls, random gaps, poor section rhythm.
- Components: duplicate variants, unstyled states, mismatched radius, inconsistent borders, invented one-off controls.
- Content: vague headlines, duplicated claims, missing proof, filler copy, unclear CTAs.
- Accessibility: broken heading order, unlabeled controls, weak focus states, contrast problems, non-semantic interactions.
- Performance: heavy imports, unoptimized images, layout shift, unnecessary client code, expensive scroll effects.
- Mobile responsiveness: overflow, clipped controls, unreadable type, broken nav, tap targets too small.
- States: missing loading, empty, error, disabled, selected, active, focus, and success states.

### 3. Fix

Make focused improvements that preserve behavior. Prefer incremental repair over a dramatic rewrite.

- Keep public routes stable.
- Keep form names, submission behavior, validation, and analytics metadata stable.
- Keep meaningful copy unless improving wording is part of the task.
- Keep brand assets unless the user requests replacement.
- Keep tests passing or update tests only when behavior intentionally changes.
- Reuse existing components and tokens before creating new ones.
- If a dependency is needed, justify it and check existing packages first.

## Fix Priority

Apply fixes in this order unless the user asks otherwise:

1. Typography
2. Spacing
3. Color consistency
4. Component cleanup
5. Interaction states
6. Motion
7. Final polish

Typography and spacing usually produce the largest quality gain with the least risk. Motion comes late because it can mask structural problems and introduce performance or accessibility regressions.

## Preservation Rules

Preserve by default:

- Routes and route parameters.
- Navigation destinations.
- Form fields, names, labels, validation, submission endpoints, and success/error handling.
- Analytics event names, data attributes, tracking IDs, and test IDs.
- Authentication and authorization gates.
- Existing brand marks, product names, legal text, customer names, and compliance language.
- API contracts, loading behavior, cache behavior, and error boundaries.
- Keyboard shortcuts and accessibility labels.

If a visual improvement requires changing one of these, pause and state the tradeoff.

## Redesign Moves That Are Usually Safe

- Normalize type scale and line-height.
- Align grids and content edges.
- Replace random spacing with a small token set.
- Clarify primary and secondary actions.
- Add missing hover, focus, active, disabled, loading, empty, and error states.
- Improve contrast while staying within brand colors.
- Reduce nested cards and visual noise.
- Consolidate duplicate component variants.
- Improve responsive wrapping and touch targets.
- Add subtle transitions where state changes feel abrupt.

## Redesign Moves That Need Permission

- Changing routes, slugs, or URL structure.
- Rewriting the design system from scratch.
- Replacing brand colors, logo, name, or illustration style.
- Removing content, pricing details, legal copy, disclaimers, or customer proof.
- Changing analytics labels, test IDs, form names, or API payloads.
- Adding a component library, animation library, font service, or charting package.
- Turning a functional app into a static mockup.
- Replacing real data with fake data.

## Banned Behavior

Do not:

- Perform a full rewrite without permission.
- Change routes silently.
- Replace the brand blindly.
- Add dependencies without checking `package.json`.
- Break existing functionality to improve appearance.
- Remove loading, empty, error, or disabled states.
- Delete accessibility attributes because they seem visually irrelevant.
- Convert semantic controls into clickable non-controls.
- Hide broken behavior behind a prettier layout.
- Present mock data as if it is the real app.

## Audit Report Format

When reporting findings before or after implementation, use concise evidence:

```text
Design Audit:
- Typography: heading scale jumps from 16px to 56px with no intermediate level; cards feel unrelated.
- Spacing: page uses 12px, 18px, 22px, 37px, and 64px gaps without a pattern.
- Mobile: pricing cards overflow at 390px width.
- States: submit button has no loading or disabled state.

Fix Plan:
1. Normalize type scale and spacing tokens.
2. Rework cards using existing Button and Input components.
3. Add missing loading, error, and empty states.
4. Verify desktop and mobile.
```

## Final Verification

Before finishing:

1. Existing routes still work.
2. Existing copy, forms, analytics labels, and brand assets were preserved or intentionally changed.
3. No dependency was imported without checking availability.
4. Typography, spacing, color, components, states, and responsiveness were improved.
5. Keyboard and screen-reader basics were not degraded.
6. Loading, empty, error, disabled, hover, active, and focus states are still present where relevant.
7. The final response distinguishes visual changes from behavior changes.
