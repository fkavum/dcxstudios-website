# Implementation: Portfolio White Mode

> Add a soft light ("white") mode to `../www/portfolio`, plus a theme toggle.
> Goal: LinkedIn-style off-white — warm grey page, slightly-off-white cards, never pure `#fff`.
> Comfortable in a dark room. Palette switching must be a one-place change.
> All paths relative to `dcxstudios-website/` root.

---

## 1. Design Decisions

- **Dark stays the default brand look.** Light mode is opt-in through the toggle, or picked up from the
  OS `prefers-color-scheme: light` when the visitor has never chosen a theme.
- **Theme = a set of CSS custom properties.** `:root` holds the dark palette; `:root[data-theme="light"]`
  overrides only the tokens. No component or page knows which theme is active.
- **Neon colors get darker light-mode variants.** `#00f2ff` / `#ffe100` / `#ff00ff` are unreadable on a
  light background, so the light palette uses deep teal / amber / magenta with ≥4.5:1 contrast on the page bg.
- **Tints use `color-mix()`** (e.g. `color-mix(in srgb, var(--accent) 10%, transparent)`) instead of
  hardcoded `rgba(255, 0, 255, 0.1)`. One token per hue, tints follow the theme automatically.
- **No new packages, no framework island.** The toggle is a plain `.astro` component with a tiny inline
  script; it only flips `data-theme` on `<html>` and stores the choice in `localStorage`.
- **No flash of wrong theme.** An `is:inline` script in `Layout.astro`'s `<head>` sets `data-theme`
  before first paint.

## 2. Palette

| Token | Dark (current) | Light (new) | Used for |
|---|---|---|---|
| `--bg` | `#0a0a12` | `#f3f2ef` | page background (LinkedIn-like warm grey) |
| `--card-bg` | `rgba(255,255,255,0.03)` | `#fbfaf8` | cards, blocks (name kept) |
| `--card-bg-hover` | `rgba(255,255,255,0.07)` | `#fefdfb` | card hover |
| `--text` | `#e0e0e0` | `#1f1f1f` | body text |
| `--text-soft` | `#cccccc` | `#333333` | article prose |
| `--text-dim` | `#888888` | `#666666` | `.dim`, meta |
| `--text-faint` | `#555555` | `#8a8a8a` | blog footer |
| `--border` | `#444444` | `#cfcac2` | dashed borders |
| `--primary` | `#00f2ff` | `#00727d` | neon blue → deep teal |
| `--secondary` | `#ffe100` | `#a35200` | arcade yellow → amber |
| `--accent` | `#ff00ff` | `#a3168f` | hot pink → deep magenta |
| `--nav-bg` | `rgba(10,10,18,0.95)` | `rgba(243,242,239,0.95)` | sticky nav |
| `--scanline` | `rgba(0,0,0,0.1)` | `rgba(0,0,0,0.025)` | body scanline effect |
| `--shadow` | `rgba(0,0,0,0.5)` | `rgba(0,0,0,0.12)` | social button drop shadow |
| `--code-bg` | `rgba(0,0,0,0.5)` | `#ebe8e2` | case-study code snippet |

`color-scheme` is also set per theme so native scrollbars/form controls match.

## 3. Files

| File | Change |
|---|---|
| `../www/portfolio/src/styles/global.css` | Expand tokens, add light palette block, replace every hardcoded color with a token / `color-mix` |
| `../www/portfolio/src/layouts/Layout.astro` | Inline pre-paint theme script in `<head>` |
| `../www/portfolio/src/components/ThemeToggle.astro` | **New.** `[ LIGHT ]` / `[ DARK ]` pixel-font button + click script |
| `../www/portfolio/src/components/Navigation.astro` | Render `<ThemeToggle />` next to the nav links |
| `../www/portfolio/src/layouts/BlogLayout.astro` | Replace `#ccc`, `#555`, cyan rgba with tokens |
| `../www/portfolio/src/pages/index.astro` | Replace `#444`, white/black/magenta rgba in `.social-btn` with tokens |
| `../www/portfolio/src/pages/case-studies/dcxstudios.astro` | Replace rgba colors in scoped styles with tokens |
| `../www/portfolio/src/components/Card.astro` | Case-study button yellow tints → `color-mix` |

**Out of scope:** `src/pages/examples/*`, `src/layouts/examples/*`, `src/layouts/core/Head.astro`,
`src/components/examples/*` (scratch/demo files, not linked from the site).

## 4. How to add / change a palette later

Edit only the two token blocks at the top of `global.css`. To add another theme (e.g. `"crt-green"`),
add a `:root[data-theme="crt-green"] { ... }` block and add the name to the toggle's cycle list.

## 5. Known limitations

- Markdown code blocks in blog posts keep Shiki's default dark theme in light mode (a dark code block
  on a light page is readable and conventional). Dual-theme Shiki could be added in `astro.config.mjs` later.
- The copy button in `logs/[slug].astro` keeps its fixed greys on purpose — it sits on the always-dark Shiki block.
- Social icons are full-color PNG/SVG and read fine on both backgrounds — no inversion needed.

## 6. Cross-site note

`../www/dcxstudiosv2` shares the brand palette. If it gets a light mode later, port the same token
structure + `ThemeToggle.astro` rather than re-inventing it.
