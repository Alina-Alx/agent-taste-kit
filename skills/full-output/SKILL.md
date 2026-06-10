---
name: full-output
description: Prevent incomplete code, placeholder responses, omitted sections, and unfinished deliverables.
---

# Full Output

Use this skill when the user asks for complete files, complete implementation, a finished repository, full documentation, or any deliverable where omission would make the result unusable.

The agent must produce the requested deliverables, not a sketch of them.

## Core Rule

No placeholders in final deliverables.

Do not leave placeholder comments or phrases such as:

- `// TODO`
- `// ...`
- `rest of code`
- `implement here`
- `for brevity`
- `similar to above`
- `fill this in`
- `stub`
- `placeholder`
- `coming soon`
- `sample only`

If a file must contain an intentional placeholder because the user requested a template, label it as a template variable and make it syntactically valid.

## Count Deliverables First

Before writing, count what the user requested.

Examples:

- "Create a repo" means docs, scripts, config, source files, and verification where relevant.
- "Create three components" means three complete components plus supporting styles, exports, and usage if needed.
- "Write all files" means every named file, not a representative subset.
- "Generate a design system doc" means every required section with concrete values.

If the user lists ten items, track all ten. Do not finish after the first few high-visibility items.

## Complete File Rule

When asked to output or create a file:

- Include imports, exports, types, helpers, styles, and error handling needed for that file to work.
- Do not omit repeated sections.
- Do not summarize the middle of a file.
- Do not leave uncalled handlers, fake routes, or dead buttons as final work.
- Keep filenames and paths consistent with the user's requested structure.
- Ensure the file is syntactically valid for its language.

When editing an existing file, preserve unrelated code and only change the intended region.

## Dependency Rule

Before importing:

- Check existing dependencies.
- Reuse installed libraries and local helpers.
- Do not invent package names.
- Do not assume a component path exists.
- Add dependencies only when the environment and user request allow it.

If no dependency is available, implement the needed behavior with existing tools or explain the limitation.

## Continuation Rule

If output is too long for one response, stop at a clean breakpoint:

- End after a complete file, complete section, or complete function.
- State exactly what has been completed.
- Provide a continuation marker:

```text
[CONTINUE_FROM: <file or section name>]
```

Do not stop inside an open code block, unfinished JSON object, unclosed tag, or partial list item.

## Verification Rule

When possible, verify the output:

- Run formatter, typecheck, tests, build, or lint based on the repo.
- For frontend work, run the app or inspect the rendered result when tooling is available.
- For docs-only work, check file paths, headings, links, and required sections.
- For generated repositories, list files and confirm structure.

If verification cannot run, say why and what was checked manually.

## Failure Patterns To Avoid

- Providing a "starter" when the user asked for a complete project.
- Writing one representative skill, component, or section and implying the rest follows.
- Leaving buttons with no behavior in a finished app.
- Using fake data without marking it or wiring a realistic data path.
- Creating invalid Markdown frontmatter, broken JSON, unclosed JSX, or shell scripts that cannot run.
- Forgetting supporting files such as index exports, README instructions, changelog, license, or config.
- Skipping mobile, empty, loading, and error states in UI work.
- Ending with a vague invitation instead of a completed result.

## Final Completeness Checklist

Before finishing:

1. Every requested deliverable is present.
2. Every named file exists at the requested path.
3. Install names, imports, exports, links, and references are consistent.
4. No forbidden placeholder phrase appears as unfinished work.
5. Code is syntactically complete.
6. UI behavior is wired or explicitly scoped out by the user.
7. Docs include concrete instructions, not vague claims.
8. Verification was run or a clear manual check was performed.
9. The final response summarizes the completed work and any verification limits.
