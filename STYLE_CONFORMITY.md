# YO Teaches — Styling & Content Conformity Guide

This document defines the UI, copy, and formal-argument standards for **YO Teaches** (`https://yotalks.github.io`). Every layout change, new component, new argument, and edited article must conform to these rules.

---

## 1. UI & Visual Restraint Rules

Grounded in minimalist dark-theme design and anti-slop UI hygiene (referencing `@gkurttech`'s *How to unslop your UI* and `uprootnutrition.com`):

1. **No colored left borders**
   - Never put colored accent left-border strips (`border-left: 2px solid var(--accent)`, `border-left: 3px solid ...`) on cards, callouts, alerts, list rows, or blockquotes.
   - Use full subtle borders (`1px solid var(--border)`), quiet surface elevation (`var(--bg-elevated)`), or whitespace instead. Neutral 1px structural guide lines (e.g., sidebar tree indentation using `var(--border)`) are fine; colored accent strips are not.
2. **Delete extra explanatory text**
   - Never add redundant helper sentences, filler subtitles under headings, explanatory banners, or instructional hints that restate what is already obvious from the UI or content.
   - On **Argument pages**, do **not** add trailing explanatory essays, objection sections, or commentary blocks below the formal syllogism (`---`). Put background context, study breakdowns, and counter-objections in linked **Articles**, not inside argument files.
3. **Never nest modals**
   - Never open a modal dialog on top of another modal dialog.
   - The site has at most one top-level modal (`Search` via `/`). Any secondary choice, filter, or selection belongs inline or on its own route—never inside a stacked modal.
4. **Write plain copy**
   - Use direct, literal, unadorned prose everywhere in headings, buttons, empty states, and descriptions.
   - Avoid AI-style marketing slogans, dramatic taglines, exclamation marks, clever phrasing, and em-dash fluff (e.g., prefer `Arguments & Articles` over `Arguments & evidence, connected.`).
5. **Critique it, then delete more**
   - Before shipping any view, audit every eyebrow, subtitle, divider, stat block, and meta row and delete anything that does not directly help the reader navigate or evaluate a claim.
   - Prefer fewer surfaces and quieter chrome over dashboards, KPI strips, or redundant callouts.
6. **Badges are for exceptions**
   - Do not stamp pill badges onto every normal card, list row, or tag when grouping, breadcrumbs, or plain muted text already communicates the category.
   - Reserve bordered/tinted pills for actual exceptions, warnings, or interactive filter toggles (e.g., active area filter pills). Use plain monospace metadata for routine category/area labels.
7. **No layout shift**
   - Reserve predictable geometry for media, icons, and async containers (`width`/`height` attributes, stable card padding, no hover `translateY` jumps or content popping in without reserved height).
8. **Make the full row clickable**
   - Every list item, directory row, card, connection item, and framework node must be a single full-width clickable `<a>` or `<button>` target rather than a tiny link buried inside a row.
9. **Study real apps**
   - Favor proven, conventional reference layouts (clean sticky top nav, directory sidebar, crisp tables, predictable reading measure) over decorative "AI-generated" card gimmicks.
10. **Use one skeleton**
    - When async content loads (such as `site-data.json` or lazy article JSON), render a single unified skeleton block matching the container footprint rather than fragmented multi-part spinners or bare text placeholders.

---

## 2. Formal Argument Conformity Rules

All files in `src/content/arguments/*.md` must follow the `uprootnutrition.com`-inspired deductive standard:

1. **No trailing explanatory prose below frontmatter**
   - Argument markdown files must contain **only YAML frontmatter** (title, area, summary, confidence, definitions, premises, conclusion, optional `buildsOn`/`entails`/`relatedArticles`/`relatedArguments`) with **no markdown body** below the closing `---`.
   - Every substantive explanation, empirical breakdown, or rebuttal belongs in a linked article under `src/content/articles/*.md`, referenced via `premises[].links` (`↗`) or `relatedArticles`.
2. **Concise, plain `summary` (1–2 sentences)**
   - Keep `summary` short, plain, and strictly descriptive (used for cards, search snippets, and meta descriptions). Do not repeat every premise or pack citations/numbers into `summary`.
3. **Atomic, single-conclusion arguments**
   - One argument = one clear thesis and one formal conclusion. Never bolt two distinct claims or topics onto one page (e.g., keep `Anti Processed Meat` and `Anti Red Meat`, or `Anti Rewilding` and `Pro Displacing Nature`, as separate arguments).
4. **Direct, literal syllogisms**
   - Typically 2–3 premises (`P1`, `P2`, optional `P3`) leading cleanly to `C` via standard deductive forms (`P → Q, ¬Q ⊨ ¬P`, `P → ¬Q, P ⊨ ¬Q`, `∀x(A(x) → B(x))`).
   - Natural-language premises must mirror the `Definiens` table word-for-word without parenthetical tangents, em-dash asides, or contrived `X → (A ∨ B)` checklist shells.
5. **Zero inline study citations or statistics inside arguments**
   - Never put author–year citations, trial names, sample sizes, hazard ratios, relative risks, p-values, percentages, or multipliers in `summary`, `definitions`, `premises`, or `conclusion`.
   - Attach empirical evidence strictly via `premises[].links` (`↗`) pointing to the relevant article section or primary source.
6. **Crisp, non-prescriptive titles**
   - Use concise `Pro X` / `Anti X` titles for normative or general claims (`Pro Vaccines`, `Anti Saturated Fat`, `Pro Reparations`, `Anti Sex Binary`).
   - Where a health claim is distinct from YO's ethical stance, use descriptive non-prescriptive titles (`Healthy Fish`, `Vegan Bivalves`) rather than `Pro Fish`.
7. **Calibrated confidence (`1–10`) & clean header**
   - Reserve `10/10` for conceptual/deductive proofs; calibrate empirical claims honestly across `5–9/10`.
   - Do not render `proof` or `challenge` header links.

---

## 3. Article & Repository Rules

- **Articles (`src/content/articles/*.md`)**: Organize by Area → Subtopic (with `Muscles` as its own category using plain muscle names like `Biceps`, `Calves`, `Chest`). Include a plain `bottomLine` summary at the top and clean section headings (`##` / `###`) with linked primary sources.
- **Stack**: Pure **Elm (`0.19.3`)** `Browser.application` compiled via `scripts/build.mjs` to `dist/`, styled in `public/styles.css`.
- **Public privacy boundaries**: Never publish private notes (`Israel–Palestine`, `Best AAS cycles.md`, AAS ancillary/dosing sections) or local-only tooling (`studio/`, `Open YO Teaches Studio.bat`).
