# Implementation: DCX Studios Redesign (3 mockup variations)

> Audit of `../www/dcxstudios` and three plain-HTML mockups to pick a direction from.
> All paths relative to `dcxstudios-website/` root.

---

## Why

The current site reads as AI-generated and is hard on the eyes:

**Color**
- Pure saturated yellow `#ffdb2d` on near-black `#181811` glares. The yellow glow blobs (`bg-primary/20` + `blur-[100px]`) turn the dark background olive-brown.
- The headline gradient (`from-primary to-primary/40`) fades "inner genius." into muddy olive on dark; the last word is the least readable thing on the page.
- The logo is **red** + black. Red appears nowhere on the site. The yellow brand color is not the brand.
- The game page letter wheel still uses indigo `#6366f1` (leftover from the Nuxt site).

**Titles / readability**
- Every heading is `font-black` at 4xl–5xl. No hierarchy; everything shouts.
- Body copy is `white/60`–`white/70` on dark and `dark-surface/60` on light, i.e. deliberately low contrast.
- Hero is forced to `100svh`. On tall screens it's a mostly empty black box with the content floating in the middle; on short screens the phone shrinks to a thumbnail.

**AI-generated tells (pattern, not just copy)**
- Pill badge with pulsing dot above every heading ("New Release", "About Us", "Our Games", "Featured Game", "Join the Community").
- Four generic value cards with icons: Innovation / Passion / Community / Quality.
- Copy: "Unleash your inner genius", "Crafting Games That Matter", "Games We've Created", "crafted with passion, innovation, and a commitment to delivering unforgettable experiences", "Be Part of the Journey", "Made with ❤️ for gamers". None of it says anything specific about this studio.
- `rounded-3xl` cards that lift on hover, gradient text, blur glows, `backdrop-blur` on everything.
- Contact appears twice (Contact section + footer "Get in Touch").

**Wrong / placeholder data**
- Hero copy still describes a daily puzzle ("daily ritual for your brain", "infinite procedural levels"). Crossle is real-time PvP.
- Stats bar "Growing / Downloads" is a placeholder; the JS actually fills it with the App Store *rating count*, which is not downloads.
- `src/data/galleries/crossle.json` descriptions ("daily puzzle", "Daily Challenge", "active streak") describe the old game concept.
- About says "Founded in 2022" in copy but the company values are fiction.

---

## The three mockups

Open any of them directly in a browser (double-click). They are plain HTML with inline CSS, system fonts, no build step. Each has a grey bar at the top to switch between them. Images are loaded from `../www/dcxstudios/public/` by relative path.

| File | Direction | Palette | When to pick it |
|------|-----------|---------|-----------------|
| `mockup-a-paper.html` | **Paper & Ink.** Light, editorial, serif headlines, hairline rules, one red accent. Reads like a small studio's own page, not a template. | off-white `#f6f4ee`, ink `#15140f`, logo red `#c4262b` | You want the calmest, most readable option and don't mind dropping the dark look. |
| `mockup-b-studio-dark.html` | **Studio Dark.** Keeps a dark site but fixes it: neutral charcoal (no olive tint), warm off-white text, yellow only as a small accent, one light section so the page breathes. Full-bleed screenshot band. | charcoal `#141416`, text `#ebe8e1`, yellow `#e9c84a` (desaturated), light `#f3f1ea` | You like the current dark identity and just want it to stop hurting. Least disruptive migration. |
| `mockup-c-red-poster.html` | **Red Poster.** Bold, playful, uses the logo's red as the main color. Black 2px borders, hard offset shadows, sticker labels, marquee rail, red About block. Game-like without AI gloss. | cream `#fbf7ee`, black `#111`, red `#d9262e`, yellow only in tiny highlights | You want personality and a page that matches the red logo. Most "game studio", least "SaaS". |

All three share the same structure and the same copy:

1. **Header** — logo, 3 links, optional "Get Crossle" button.
2. **Hero** — a studio sentence, not a game tagline. Phone screenshot, not rotated (A/B) or in a frame (C). No `100svh`; natural height.
3. **Fact strip** — 4 real facts: App Store rating (live), founded 2022, one developer, iOS + Android. No "downloads".
4. **Crossle** — plain description of what the game is, a definition-list of features (no icons), screenshots, store buttons.
5. **About** — first-person founder text + real photo (`developer.jpeg`) + 3-line CV from the portfolio's resume. Replaces the four value cards.
6. **Contact** — one sentence + email / Discord / LinkedIn. Footer only has legal links.

### Copy rules used in the mockups (keep these when implementing)
- First person for About. The studio is one person; say so.
- Concrete nouns over adjectives: "Unity client, .NET servers, deployment", not "cutting-edge technology".
- No "unleash", "crafting", "journey", "passion", "experiences", "redefine".
- One idea per sentence. Short sentences are fine.
- Numbers only when real and sourced: 4.8 (App Store API), 2022 (founding), 50M+ (Zynga, from resume), 7 years (2018–2025 from resume).
- No pill badges, no pulsing dots, no gradient text, no blur glows.

### Contrast checked
Body text ≥ 7:1 and secondary text ≥ 6:1 on every background in all three. Red-on-cream (`#c4262b` / `#d9262e`) is ≥ 5:1, so it's safe for link text and white-on-red buttons. Yellow is never used as text on light backgrounds.

---

## What to decide

1. Pick A, B, or C (or "B layout with C colors" etc.; they share structure so mixing is cheap).
2. Photo: keep `developer.jpeg` or swap for another real one.
3. Keep the 3-line CV in About, or drop it to a single sentence.
4. Keep the interactive letter wheel on the game page? If yes, recolor it to the chosen palette (it's indigo now).

---

## Implementation sequence (after a mockup is chosen)

1. `src/styles/global.css` — replace the `@theme` tokens with the chosen palette; delete the olive `--color-background-dark`; recolor `.letter-button.selected` / `.letter-chip` / `#connection-path`.
2. `src/layouts/Layout.astro` — fix the default `description` meta (still says "daily word puzzle").
3. `src/components/home/Hero.astro` — remove `100svh` wrapper, blur blobs, badge, gradient text; new copy; keep the App Store rating fetch, drop the fake downloads.
4. `src/components/home/About.astro` — replace value cards with founder block + photo (+ optional CV list from a new `src/data/founder.ts`).
5. `src/components/home/OurGames.astro` + `Gallery.astro` — merge into one Crossle section per the mockup; remove the "Coming Soon" dashed card.
6. `src/components/home/Contact.astro` — simplify to the list; remove the badge; keep the Discord count fetch if wanted.
7. `src/components/Footer.astro` — drop "Get in Touch" column and "Made with ❤️".
8. `src/data/galleries/crossle.json` — rewrite the 4 descriptions for PvP.
9. `src/pages/games/[slug].astro` — same palette and copy pass; remove pill badges.
10. Build, screenshot desktop + mobile, compare against the mockup.

This supersedes `implementations/dcxstudios-identity/` (hero + about rework). Fold that folder into this one once a mockup is chosen.
