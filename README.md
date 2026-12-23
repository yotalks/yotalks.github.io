# YO Teaches

Minimalist dark-theme static site built with **Astro** for interconnected arguments and evidence-based articles across exercise science, nutrition, and ethics.

Live site: https://yotalks.github.io

## Structure

- `src/content/arguments/*.md` — Structured arguments (`P1/P2/C`, confidence ratings, optional definitions, and premise-level links to supporting articles).
- `src/content/articles/*.md` — Citation-backed articles grouped by subject area with a top `bottomLine` summary callout.
- `src/lib/graph.ts` — Builds outgoing links, backlinks (`Referenced by`), and local/global knowledge graphs at compile time.

## Commands

```bash
npm install
npm run dev
npm run build
npm run deploy
```
