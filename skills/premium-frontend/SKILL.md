---
name: premium-frontend
description: Build polished, non-generic frontend interfaces with concrete design rules, complete implementation habits, and final quality checks.
---

# Premium Frontend

Use this skill for landing pages, portfolios, marketing sites, product pages, editorial pages, and polished web interfaces where visual quality matters.

The goal is not decoration. The goal is an interface that clearly belongs to its product, speaks to a specific audience, and feels finished across desktop, tablet, mobile, loading states, error states, and interaction states.

## Inference Protocol

Before designing, infer the working context from the prompt and repository:

1. Product category: marketing site, SaaS, portfolio, marketplace, internal tool, documentation, ecommerce, community, finance, healthcare, education, creative work, or another specific type.
2. Primary audience: buyer, user, developer, operator, executive, student, patient, creator, fan, or visitor.
3. Conversion or task: sign up, request demo, buy, browse, learn, compare, contact, configure, monitor, publish, or return daily.
4. Trust posture: playful, premium, technical, regulated, institutional, experimental, editorial, or utility-first.
5. Existing constraints: framework, design system, brand assets, copy, routes, analytics names, package availability, accessibility needs, and performance budget.

If the prompt is underspecified, make a reasonable call and state it briefly. Do not wait for perfect information unless the missing detail changes the product category or legal meaning.

## Required Design Read

Before coding, write one line:

```text
Design Read: <category> for <audience>; posture=<brand posture>; density=<low|medium|high>; system=<chosen system or custom>; risk=<main risk to avoid>.
```

Example:

```text
Design Read: compliance landing page for finance operators; posture=calm authority; density=medium; system=custom with Radix primitives; risk=looking like a crypto template.
```

## Dials

Honor these dials when the user provides them. If omitted, choose defaults from the context.

`DESIGN_RANGE: 1-10`

- `1-3`: conventional, familiar, conservative. Use established patterns, low novelty, and straightforward layouts.
- `4-6`: differentiated but accessible. Add a distinct grid, type rhythm, content treatment, or image direction.
- `7-8`: premium art direction. Stronger composition, more expressive type scale, memorable sections, custom details.
- `9-10`: highly distinctive. Use only when the brand, audience, and product can support unusual layout or motion without harming clarity.

`MOTION_LEVEL: 1-10`

- `1-2`: state changes only.
- `3-5`: subtle transitions, hover feedback, restrained reveal timing.
- `6-8`: choreographed section entrances, meaningful microinteractions, animated product moments.
- `9-10`: immersive motion systems. Use sparingly and respect reduced-motion preferences.

`CONTENT_DENSITY: 1-10`

- `1-3`: spacious editorial pacing, short sections, high whitespace.
- `4-6`: balanced marketing or product interface density.
- `7-8`: comparison-friendly, detail-rich, dashboard-adjacent surfaces.
- `9-10`: operational interfaces. Prioritize scanning, alignment, tables, filters, and keyboard efficiency.

`BRAND_STRICTNESS: 1-10`

- `1-3`: broad reinterpretation allowed.
- `4-6`: preserve recognizable assets and tone while improving structure.
- `7-8`: keep brand colors, voice, and visual language close to existing usage.
- `9-10`: treat brand assets, copy tone, color, spacing, and component conventions as binding unless explicitly changed.

## Design System Selection

Use official systems when they truly fit the product, platform, and existing codebase:

- Material for Android-adjacent products, Google ecosystem expectations, or broad consumer apps.
- Fluent for Microsoft ecosystem products and enterprise tools.
- Carbon for IBM-style enterprise data products and complex operational workflows.
- Polaris for Shopify admin or commerce operations.
- Atlassian for collaboration, planning, support, and team productivity tools.
- Primer for GitHub-like developer workflows.
- GOV.UK or USWDS for public service and government experiences.
- Radix for accessible unstyled primitives when building a custom visual system.
- shadcn when the project already uses it or wants a composed Tailwind/Radix interface.

Do not fake official systems. If the package, tokens, or components are not installed, either install them with permission or use a custom system inspired by the product needs without claiming official compliance.

Before importing any UI library, check `package.json`, lockfiles, local component directories, and existing imports.

## Default Stack

When the repo does not dictate otherwise, assume:

- React or Next.js for component structure.
- Tailwind for styling if already available or explicitly requested.
- CSS transitions or Motion for animation, after checking dependencies.
- Semantic HTML first, component library second.
- Local assets or reliable generated assets rather than broken remote URLs.

Do not add dependencies for one minor effect. Prefer native CSS for simple transitions, layout, and responsive behavior.

## Typography Rules

- Choose typography based on product posture, not trend memory.
- Use one primary type family and one optional secondary family. More families require a clear reason.
- Make the type scale intentional: define display, heading, body, caption, and UI label sizes.
- Avoid giant headings inside cramped cards, sidebars, dashboards, and tool panels.
- Keep letter spacing at `0` unless a specific uppercase label treatment needs a small positive value.
- Do not scale text directly with viewport width. Use responsive steps or clamp only when it preserves readability.
- Body text should be comfortable on mobile. Avoid thin weights below `400` for paragraph text.
- Line length should usually stay between 55 and 80 characters for reading surfaces.
- Use real copy from the prompt or infer plausible production copy. Do not use filler text.

## Color Rules

- Build a palette with roles: background, surface, text, muted text, border, accent, accent-hover, success, warning, danger, focus.
- Avoid one-note palettes where every surface is a tint of the same hue.
- Avoid random AI gradients. A gradient needs a purpose: depth, material, brand signal, state, or atmosphere.
- Keep contrast accessible for text, controls, and focus rings.
- Use accent color sparingly. If everything is accented, nothing is.
- For premium interfaces, color restraint often reads better than saturation.
- For operational tools, color should encode meaning and hierarchy before mood.

## Layout Rules

- Start with the user journey, then choose the grid.
- Give every section a job: explain, prove, compare, demonstrate, convert, reassure, or navigate.
- Avoid stacking unrelated cards just to fill space.
- Do not put cards inside cards unless the existing design system already does it and the hierarchy remains clear.
- Use consistent spacing tokens across sections, components, and breakpoints.
- Desktop layouts should not be mobile layouts stretched wide.
- Mobile layouts should not be desktop layouts squeezed narrow.
- Preserve predictable scan paths: strong left edges, aligned controls, stable card heights where comparison matters.
- For dense interfaces, reduce decoration and increase alignment quality.

## Hero Rules

- The hero must identify the product or offer quickly.
- The headline should carry the main promise, not a vague mood phrase.
- Show the actual product, artifact, environment, workflow, or outcome whenever possible.
- If a visual is decorative, it must still strengthen the brand posture.
- Keep the first viewport useful. Include primary action, secondary action when relevant, and proof or context.
- Do not hide the whole page behind a full-height hero if the next section matters.
- Avoid the default split hero unless it is clearly the best composition.
- Do not use fake dashboard screenshots made from random rectangles. If a dashboard is shown, make its data, labels, and hierarchy credible.

## CTA Rules

- Every primary CTA must say what happens next: "Book demo", "Start free", "View plans", "Download kit", "Open builder".
- Avoid vague labels like "Get started" when a more precise action exists.
- Primary and secondary CTAs should not compete visually.
- Repeat CTAs only when the surrounding section adds new motivation.
- Ensure all interactive elements have hover, focus, active, disabled, and loading states when applicable.
- Do not create buttons with no reachable behavior in an implemented app. If a destination is unknown, use a safe route, modal, mail link, or explain the assumption.

## Image And Asset Rules

- Prefer real product screenshots, generated reference imagery, local assets, or carefully chosen public assets with stable URLs.
- Do not ship broken image URLs.
- Do not use unrelated stock imagery to create a false brand.
- Add `alt` text that describes the content or marks decorative images appropriately.
- Use responsive image sizing, aspect ratios, and object positioning that preserve the subject.
- Avoid dark, blurred, over-cropped visuals when the user needs to inspect a product.
- If generating assets, keep them consistent across sections: lighting, perspective, device style, palette, and subject matter.

## Motion Rules

- Motion must communicate hierarchy, feedback, causality, or state.
- Respect `prefers-reduced-motion`.
- Avoid scroll handlers that write every scroll position into React state. Use CSS, IntersectionObserver, Motion values, or throttled logic only when needed.
- Keep entrance animations short enough that repeated navigation does not feel slow.
- Do not animate layout in ways that cause text overlap or measurable instability.
- Hover motion should feel responsive, not theatrical.
- Avoid animated backgrounds that hurt readability or battery life.

## Accessibility Rules

- Use semantic landmarks, headings in order, accessible names, and keyboard-reachable controls.
- Buttons perform actions; links navigate. Do not use clickable `div` elements for controls.
- Provide visible focus states with sufficient contrast.
- Maintain readable text contrast in every section, including gradients, overlays, and disabled states.
- Ensure form fields have labels, errors, descriptions, and autocomplete where useful.
- Keep hit targets comfortable on touch devices.
- Test reduced motion when adding animation.
- Never rely on color alone to communicate status.

## Performance Rules

- Avoid heavy animation libraries unless the interaction value justifies them and the package is already present or approved.
- Do not import large charting, icon, or UI libraries for one small component.
- Use CSS for layout and simple transitions.
- Avoid loading many remote fonts. One family with multiple weights is often enough.
- Optimize images with explicit dimensions, responsive sources, lazy loading below the fold, and stable aspect ratios.
- Keep client components small in Next.js. Do not push static marketing sections into client code without need.
- Avoid layout shift from late-loading media, icons, or dynamic counters.

## Anti-Patterns

Do not ship:

- Generic three-card feature rows with interchangeable copy.
- Random AI gradients unrelated to the brand or product.
- Fake dashboards made from meaningless divs and numbers.
- Placeholder company names unless the user requested fictional branding.
- Lorem ipsum or filler copy.
- Unverified imports.
- Broken image URLs.
- Scroll handlers that store raw scroll position in React state for routine effects.
- Inaccessible buttons, links without destinations, or controls without labels.
- Hero sections that say nothing specific about the product.
- Decorative blobs, floating orbs, or confetti-like effects used as a substitute for composition.
- Mobile layouts with clipped text, overlapping controls, or horizontal overflow.
- Pricing tables with impossible plans, invented compliance claims, or fake customer logos.

## Final Pre-Flight Checklist

Before finishing:

1. The design read matches the implementation.
2. Skill dials, if provided, are reflected in type, layout, density, motion, and brand adherence.
3. `package.json` was checked before imports were added or assumed.
4. The page uses concrete copy, credible content, and no filler.
5. Responsive states are handled for mobile, tablet, and desktop.
6. Primary actions are labeled clearly and wired to plausible destinations or behavior.
7. Images load, have stable dimensions, and have useful `alt` text.
8. Interactive controls have hover, focus, active, disabled, loading, empty, and error states where relevant.
9. Accessibility basics are present: semantic HTML, contrast, keyboard access, focus visibility, labels.
10. Motion is purposeful and respects reduced-motion preferences.
11. No anti-pattern above appears in the final output.
12. The final answer names what was built and how it was verified.
