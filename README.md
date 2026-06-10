# Agent Taste Kit

Portable Agent Skills for sharper frontend judgment, complete implementation, and visual work that feels intentional instead of generic.

Agent Taste Kit is a public-ready collection of Markdown-based Agent Skills. Each skill is a self-contained `SKILL.md` file with YAML frontmatter that coding and design agents can install, read, and apply during a task.

This is not a React app, not a component library, and not an npm design system. The product is the instruction layer: practical, strict guidance that helps agents make better design decisions, preserve existing functionality, and ship complete outputs.

## Install

Install every skill:

```bash
npx skills add https://github.com/OWNER/agent-taste-kit
```

Install one skill by name:

```bash
npx skills add https://github.com/OWNER/agent-taste-kit premium-frontend
```

You can also source local aliases while developing this repository:

```bash
source ./skill.sh premium-frontend
```

## Skills

| Folder | Install name | Description |
| --- | --- | --- |
| `skills/premium-frontend` | `premium-frontend` | Main skill for polished websites, landing pages, portfolios, and high-quality web UI. |
| `skills/redesign-audit` | `redesign-audit` | Upgrade an existing project while preserving routes, behavior, assets, and intent. |
| `skills/image-to-code` | `image-to-code` | Generate or request visual references, analyze them, then implement faithful frontend code. |
| `skills/visual-reference-web` | `visual-reference-web` | Generate website section references only, one clear horizontal image per section. |
| `skills/visual-reference-mobile` | `visual-reference-mobile` | Generate mobile app screen references and flows for iOS, Android, or cross-platform apps. |
| `skills/brand-system` | `brand-system` | Create a premium brand identity board with strategy, logo logic, type, color, and applications. |
| `skills/full-output` | `full-output` | Prevent partial code, placeholder responses, and missing deliverables. |
| `skills/minimalist-interface` | `minimalist-interface` | Build clean, editorial, restrained interfaces with high precision and low decoration. |
| `skills/brutalist-interface` | `brutalist-interface` | Build raw Swiss, industrial, or terminal-style interfaces with strict grids and strong contrast. |
| `skills/design-system-md` | `design-system-md` | Produce a precise `DESIGN.md` file for a project, useful to agents and humans. |

## Which skill should I use?

Use `premium-frontend` when the task is to create a new polished website, marketing surface, landing page, portfolio, product page, or public-facing web interface.

Use `redesign-audit` when a project already exists and the agent should improve the interface without changing behavior, routes, forms, analytics labels, or brand assets unless asked.

Use `image-to-code` when the outcome is visual and fidelity matters. It forces the agent to generate or request visual references before coding, then extract concrete implementation details.

Use `visual-reference-web` when you only want image references for website sections and no code.

Use `visual-reference-mobile` when you only want image references for mobile app screens or flows and no code.

Use `brand-system` when you need an identity board: logo direction, palette, typography, mockups, applications, and construction logic.

Use `full-output` with any coding skill when the agent has a habit of leaving stubs, summaries, or abbreviated files.

Use `minimalist-interface` when the desired direction is calm, editorial, monochrome, precise, and content-led.

Use `brutalist-interface` when the desired direction is raw, technical, grid-heavy, terminal-like, Swiss, industrial, or intentionally severe.

Use `design-system-md` when a project needs a durable design reference file that future agents can follow.

## How these skills work

Each skill is a Markdown file with YAML frontmatter:

```md
---
name: premium-frontend
description: Build polished, non-generic frontend interfaces with concrete design rules and implementation checks.
---
```

Agents read the selected skill before acting. The skills define workflows, hard constraints, quality bars, implementation checks, and failure patterns. They are intentionally portable: they can guide a local coding agent, a design agent, a repository assistant, or any tool that supports Markdown-based skills.

The skills favor concrete decisions over taste adjectives. They ask agents to infer product context, choose a design system honestly, check dependencies before importing, preserve behavior during redesigns, and verify that the final output is complete.

## Settings / Dials

Some skills support optional dials. If a prompt includes a dial, the agent should treat it as a constraint.

`DESIGN_RANGE` controls visual distinctiveness from `1` to `10`.
`1` means conventional, low-risk, familiar UI. `10` means highly distinctive composition, typography, and art direction while still usable.

`MOTION_LEVEL` controls movement from `1` to `10`.
`1` means almost static with basic state transitions. `10` means expressive motion, staged entrances, animated scenes, and carefully timed interaction feedback.

`CONTENT_DENSITY` controls information packing from `1` to `10`.
`1` means spacious editorial pacing. `10` means dense operational UI with tables, panels, controls, and comparison-friendly layouts.

`BRAND_STRICTNESS` controls adherence to an existing brand from `1` to `10`.
`1` allows broad reinterpretation. `10` preserves brand assets, colors, copy tone, spacing conventions, and component language unless the user explicitly authorizes changes.

Example:

```text
Use premium-frontend. DESIGN_RANGE=8 MOTION_LEVEL=4 CONTENT_DENSITY=6 BRAND_STRICTNESS=7.
```

## Examples

Example prompts, generated references, and before/after notes belong in [`examples/`](examples/README.md). The directory currently documents the intended format so contributors can add reproducible examples without mixing them into the skills themselves.

Research notes and source-neutral design observations belong in [`research/`](research/README.md).

Asset guidance and optional visual materials belong in [`assets/`](assets/README.md).

## Contributing

Contributions should improve agent behavior in measurable ways. Prefer clear rules, short examples, failure patterns, and final checks over broad inspiration.

Before opening a pull request:

1. Keep all skill names consistent between frontmatter, folder names, `skills/llms.txt`, `skill.sh`, and this README.
2. Avoid brand claims, copied wording, or instructions that depend on private tools.
3. Do not add placeholder examples as finished work.
4. Test that the local alias script points to the correct `SKILL.md` file.
5. Keep guidance practical enough for an agent to execute during one task.

## Disclaimer

Agent Taste Kit has no token, coin, financial product, investment product, paid yield mechanism, or trading instrument. It is a repository of text instructions for AI agents.

## License

MIT License. See [`LICENSE`](LICENSE).
