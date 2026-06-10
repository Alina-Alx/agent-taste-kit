---
name: visual-reference-web
description: Generate image references for website sections only, with clear readable compositions and no code output.
---

# Visual Reference Web

Use this skill when the output should be website visual references, not code. Produce section-level images that an agent or designer can later analyze and implement.

No code output. No component snippets. No implementation plan unless the user asks for written notes alongside the references.

## Output Rule

Generate one horizontal image per section.

Do not create one giant full-page board unless the user explicitly asks for it. Full-page boards usually make typography unreadable and flatten section differences. Section references should be clear enough to guide implementation.

## Section Variety

Choose only the sections needed for the prompt. Use variety in composition so the page does not become a sequence of repeated blocks.

Common section types:

- Hero: product or offer, primary action, visual anchor, proof cue.
- Trust/proof: logos, metrics, certifications, customer quotes, usage evidence.
- Feature: one product capability with concrete UI or workflow context.
- Product/story: how the product works, why it exists, or what changes for the user.
- Testimonials: credible quotes, named roles, restrained portrait or company treatment.
- Pricing: clear plans, comparison, billing toggle, constraints, primary plan emphasis.
- CTA: final conversion moment with specific next action.
- Footer: navigation, contact, legal links, social proof, secondary brand signal.

Avoid repeated left-text/right-image sections. Vary scale, alignment, media treatment, background, and content density while keeping the brand consistent.

## Composition Rules

- Design at a realistic website section aspect ratio, usually wide horizontal.
- Make text large and sharp enough to read in the image.
- Use believable navigation, buttons, labels, cards, product UI, and content.
- Create clear section boundaries without relying on arbitrary colored bands.
- Use whitespace intentionally. Empty space should frame hierarchy, not hide missing content.
- Align elements to a visible grid.
- Include enough content to reveal hierarchy, but not so much that everything becomes miniature.
- Show real website behavior cues: active nav item, focused CTA, product screenshot, pricing comparison, or quote attribution where useful.
- Keep visual language consistent across all generated sections.

## Typography Rules

- Use a clear hierarchy: display, section heading, body, label, button, caption.
- Avoid tiny pseudo-text and illegible fake paragraphs.
- Use realistic line lengths.
- Avoid excessive all-caps. Reserve it for labels or structural markers.
- Do not use distorted, fantasy, novelty, or unreadable type unless the brand specifically demands it.

## Color And Material Rules

- Use a palette with roles, not random decorative colors.
- Keep text contrast high.
- Avoid generic blue-purple AI gradients unless the brand direction explicitly calls for that palette.
- Use shadows, borders, glass effects, and blur only when they reinforce hierarchy or material logic.
- Do not overuse glow effects.
- If using dark mode, ensure surfaces are separated by contrast, border, elevation, or spacing.

## Website Credibility Rules

- Product screenshots should look functional, not like random rectangles.
- Metrics should be plausible and context-specific.
- Logos should be abstract or generic marks unless the user provided real brands.
- Pricing should include real plan structure, not decorative numbers.
- Forms should show real labels and fields.
- Testimonials should include name, role, and relevant detail.

## Prompt Shape

When generating a reference, include:

- Product category and audience.
- Section type and job.
- Visual posture.
- Layout composition.
- Typography direction.
- Palette direction.
- Asset direction.
- Density and motion implications, if relevant.

Example prompt structure:

```text
Create a horizontal website hero reference for a compliance automation product used by finance operations teams. Calm authority, dense but readable, editorial grid, large precise headline, product workflow screenshot as the visual anchor, restrained palette with ivory background, ink text, graphite borders, one green accent, realistic CTA buttons, proof metric row, no decorative blobs, no fake brand logos, readable typography.
```

## Do Not

- Output code.
- Output one giant full-page board unless explicitly asked.
- Repeat the same split layout across every section.
- Use unreadable microtext.
- Use fake dashboard shapes without meaningful labels.
- Use unrelated stock imagery as the main product proof.
- Make every section the same height, density, or composition.
- Generate phone app screens for a web reference task unless requested.
- Include browser chrome unless it helps communicate the section.

## Final Check

Before delivering references:

1. Each image corresponds to one section.
2. Text is readable.
3. The section job is obvious.
4. The design direction is consistent across references.
5. There is compositional variety.
6. The references contain enough implementation detail to guide code later.
7. No code has been output.
