---
name: carousel
description: "Generate a branded LinkedIn / Instagram carousel (PNG slides + upload-ready PDF) in the newton_codes dark + electric-blue style, with Spring-green code accents and an auto-appended photo outro. Use when asked to create a carousel, slide deck, carousel post, 'make slides', a Monday Deep Dive, or to turn a topic/thread into swipeable slides. For a standalone text post use linkedin-post instead."
---

# Carousel Skill

Turns a topic + a list of slide ideas into a finished, on-brand carousel: crisp
1080×1350 PNGs plus a single `carousel.pdf` for LinkedIn document upload. Styling,
brand fonts, the photo outro, footers and page numbers are all handled — you only
write the slide content.

Canvas is **1080×1350 (4:5)**, rendered at **2×** (2160×2700). Works for LinkedIn
carousels, Instagram carousels, and X image posts.

---

## Step 0 — Gather inputs

| Field | Required | Default |
|-------|----------|---------|
| `topic` / hook | Yes | — |
| slide list (the actual content) | Yes | — |
| `slug` (output folder name) | No | kebab of topic |
| `outro` headline | No | `Found this useful?` |

Colours/fonts come from `~/.config/tech-animation/brand.json` and are already baked
into `templates/slides/carousel.css`. If the brand changes, update the `:root` tokens
there (and re-embed fonts into `assets/fonts.css` if the typefaces change).

If the copy isn't written yet, draft it first (or hand off to `linkedin-post` for the
accompanying caption). Keep slide text tight — slides are read at a glance.

---

## Step 1 — Author the slides

1. Copy the template to a scratch build file (kept out of git):
   ```bash
   cp templates/slides/template.html templates/slides/_build.html
   ```
2. Set the `<body>` attributes: `data-handle`, `data-photo`, `data-outro`
   (HTML allowed in `data-outro`; use `&#39;` for apostrophes inside if needed).
3. Between the `SLIDES START` / `SLIDES END` markers, add one
   `<section class="slide" data-n="N"><div class="frame"><main> … </main></div></section>`
   per slide, numbered `1..N`. **Do not write `<footer>` and do not write the outro** —
   `engine.js` appends the photo outro as slide `N+1` and injects every footer
   (progress bar + `NN / TT`) so numbering can't drift.

Slide types (full snippets live in `templates/slides/template.html` and
`references/slide-types.md`): **cover · statement · feature · list/recap · cta**.

Code blocks use the editor-window component. Syntax classes:
`a` = annotations (Spring green) · `k` = keywords/types (blue) · `s` = strings/values
(gold) · `c` = comments (muted). Give each window a real filename in `.win-file`.

**Tech icons** (monochrome, recolourable): `<i class="ticon i-docker"></i>`, plus
`.blue` / `.green` / `.muted` / `.white`. Layout helpers: `.icon-row`, `.icon-grid`
(with `.icon-cell` + `.lab`), `.icon-chip`. ~35 logos in `assets/tech_icons/`
(docker, kubernetes, apachekafka, spring, springboot, redis, postgresql, rabbitmq,
openjdk, python, go, opentelemetry, anthropic, …). Add more from simple-icons and
run `scripts/gen-icons.sh` to rebuild `icons.css`. Full snippets in
`references/slide-types.md`.

Design guardrails (house style):
- Blue `#2563eb` = brand + the *old* thing being deleted. Spring green `#6DB33F` = the
  *new / Spring* way (the `USE` chip, annotations, recap's new column).
- No accent rails on cards. No emoji. One idea per slide.

---

## Step 2 — Render

Finished carousels always live in `~/tech-animations/<slug>-carousel/` (the `output.dir`
in brand.json), alongside every other content asset — **never** in the skill's own folder.

```bash
cd scripts
node render.mjs ../templates/slides/_build.html ~/tech-animations/<slug>-carousel
```

Outputs `~/tech-animations/<slug>-carousel/slide-01.png … slide-NN.png` + `carousel.pdf`.
Needs Playwright (installed in `scripts/node_modules`) and ImageMagick `convert`
for the PDF (PNGs still render without it).

---

## Step 3 — Caption

A carousel ships with the post text that carries it. Route to the **`linkedin-post`**
skill (it reads `~/.newton-codes/voice-profile.md` for the newton_codes voice) with the
carousel's topic, angle, and slide list as the brief. Keep the caption aligned with the
deck: same hook, a short middle that teases the payoff without repeating every slide, and
one CTA question that matches the deck's closing slide. Save it next to the slides as
`~/tech-animations/<slug>-carousel/caption.txt` — plain text, no markdown (LinkedIn strips
it). Also offer an X-thread variant if the deck maps cleanly to one.

## Step 4 — Verify & report

Read back the cover, one code slide, and the outro to confirm fonts loaded and nothing
overflows. Then report the output path and posting guidance:
- **LinkedIn** → "Add a document" → upload `carousel.pdf`.
- **Instagram** → upload the PNGs (4:5 fits natively).
- **X** → lead with `slide-01.png`, or attach the strongest few.

Draft, don't publish. Never post to any platform.
