# YO Teaches

Minimalist dark-theme static site built with **Elm (`0.19.3`)** for structured formal arguments and evidence-based articles across exercise science, nutrition, and ethics.

Live site: https://yotalks.github.io

## Structure

- `src/content/arguments/*.md` — Formal deductive arguments (`Definiendum`/`Definiens`, `P1..C`, confidence ratings, and premise-level links to supporting articles).
- `src/content/articles/*.md` — Citation-backed articles grouped by subject area and subtopic with a top `bottomLine` summary.
- `src/elm/` — Pure Elm `Browser.application` SPA styled with `mdgriffith/elm-ui` (`Main.elm`, `Theme.elm`, `Route.elm`, `Decoders.elm`, `Views/*`).
- `scripts/build.mjs` — Compiles Elm (`--optimize`), parses Markdown content, computes bidirectional links/backlinks, writes JSON data + static HTML route shells, and outputs `dist/`.
- `public/styles.css` — Minimal base (`color-scheme`, native `<select>`) and rendered Markdown `.prose` stylesheet.
- [`STYLE_CONFORMITY.md`](./STYLE_CONFORMITY.md) — UI, copy, and formal-argument conformity guidelines.

## Commands

```bash
npm install
npm run build
npm run preview
npm run deploy
```
