# Session Progress — Portfolio White Mode

## Status: ✅ Done (pending user review + commit)

## Tasks
- [x] Tokenize all colors in `global.css` and add light palette block
- [x] Pre-paint theme script in `Layout.astro`
- [x] `ThemeToggle.astro` component + add to `Navigation.astro`
- [x] Replace hardcoded colors in `BlogLayout.astro`, `index.astro`, `case-studies/dcxstudios.astro`, `Card.astro`
- [x] Build passes (`npm run build`, 10 pages)
- [x] Visual check both themes (home, logs list, case study) via headless Chrome

## Notes
- Theme resolution: saved choice (`localStorage.theme`) > OS `prefers-color-scheme` > dark.
- The root `.gitignore` rule `logs` was silently ignoring `src/pages/logs/`. Fixed by renaming the route
  to `src/pages/devlogs/` (URLs now `/devlogs` and `/devlogs/{slug}`); links updated in `Navigation.astro`,
  `BlogCard.astro` and `devlogs/[slug].astro`. Gitignore left unchanged.
- Follow-up idea: dual-theme Shiki (`github-light` / `github-dark`) in `astro.config.mjs` so blog code blocks follow the theme.
- Cross-site: if `../www/dcxstudiosv2` gets a light mode, port the token blocks + `ThemeToggle.astro`.
