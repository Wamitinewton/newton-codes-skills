---
name: youtube-thumbnail
description: "Generate a captivating YouTube thumbnail (1280×720 PNG) in the dark-split style — bold condensed title on a dark left panel, your photo on the right, brand colors throughout — PLUS a matching content pack (catchy YouTube title options, a YouTube description, and a LinkedIn caption with the video link). Use when the user asks to create a thumbnail, YouTube thumbnail, video thumbnail, or says things like 'make a thumbnail for my video about X', 'thumbnail for episode N', 'thumbnail for a video on Kafka / Spring / Docker / etc'. Always reads brand.json for colors and fonts before generating."
---

# YouTube Thumbnail Skill

Generates a 1280×720 PNG YouTube thumbnail using the dark-split layout (bold Bebas Neue title on a dark left panel, photo on the right), **plus a matching content pack** — catchy YouTube title options, a YouTube description, and a LinkedIn caption. Reads all brand values from `brand.json`.

Every thumbnail request produces **three deliverables** in `<output.dir>/<slug>/`:
1. `thumbnail.png` — the 1280×720 image
2. `content.txt` — catchy YouTube title options + YouTube description + LinkedIn caption (plain text, ready to paste)
3. (`thumbnail.html` — the source used to render the PNG)

`SKILL_DIR` = directory containing this SKILL.md file.

---

## Step 0 — Load brand config

Look for `brand.json`:
1. `./brand.json` (current directory)
2. `~/.config/tech-animation/brand.json` (global)

If not found: tell the user to run `bash SKILL_DIR/../tech-animation/scripts/init.sh` (the shared init wizard also sets thumbnail fields), then stop.

From `brand.json`, read:
- All `colors.*` tokens
- `fonts._googleFontsUrl`
- `thumbnail.author` — name shown bottom-left
- `thumbnail.photo` — default photo path (overridden if user specifies one)
- `output.dir` — where to write the HTML + PNG

---

## Step 1 — Gather inputs

Collect from the user's request (ask only for what's missing):

| Field | Required | Example |
|-------|----------|---------|
| `title` | Yes | "Prompt Templates, Advisors & Memory" |
| `series` | No | "Spring AI Series" |
| `episode` | No | "06" |
| `season` | No | "01" (defaults to "01" if episode given) |
| `topics` | No | ["Prompts", "Advisors", "Memory"] |
| `category` | No | "TUTORIAL" / "EXPLAINED" / "SERIES" / "GUIDE" |
| `photo` | No | path to photo (uses `brand.thumbnail.photo` if omitted) |
| `accentColor2` | No | tech-native color for middle title line(s) |
| `youtubeLink` | No | the video URL, if it already exists — otherwise a placeholder is used in the content pack |

**Title splitting rules** (Bebas Neue, 124px, left panel 720px wide):
- Split title into 2–4 lines by concept, not arbitrary wrapping
- Last line = the key concept/action word → `data-color="accent2"` (tech color) if a tech is named, otherwise `data-color="accent"` (brand color)
- Tech name lines → **always `data-color="white"`** — tech colors are often too dark to read on a dark background; white is always safe and still bold
- Prepositions / connectors ("AND", "VS", "&") → `data-color="muted"`
- Everything else → `data-color="white"`
- If title has a number stat ("5 Tips", "100%") → first line, `class="tl num"`, `data-color="accent"`

**Common accent2 colors (tech-native — for concept/action words, never for the tech name itself):**
```
Spring Boot  #6DB33F    Docker      #2496ED    Kafka    #E05D2D
Kubernetes   #326CE5    Redis       #FF4438    Java     #F89820
PostgreSQL   #4169E1    AWS         #FF9900    Go       #00ACD7
RabbitMQ     #FF6600    Gradle      #02303A    Maven    #C71A36
```

---

## Step 2 — Author the HTML

1. Copy `SKILL_DIR/templates/dark-split.html` to `<output.dir>/<slug>/thumbnail.html`
   - `slug` = kebab-case title, e.g. `how-kafka-works-ep06`
2. Substitute every `{{brand.*}}` and `{{thumb.*}}` placeholder
3. Build the Google Fonts URL — the template uses `{{brand.fonts._googleFontsUrl}}` but this skill adds extra fonts. Replace that placeholder with:
   ```
   https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Inter:wght@400;500;600;700&family=Archivo+Black&family=JetBrains+Mono:wght@400;500&display=swap
   ```
   (Always use this fixed URL for thumbnails — the font stack is Bebas Neue + Inter + Archivo Black + JetBrains Mono regardless of what's in brand.json)
4. Write the title lines with correct `data-color` attributes
5. If `accentColor2` is set, add `data-accent2="<hex>"` to the `<body>` tag
6. If no series/episode: remove the `series-row` div and `topics` div and `<hr>`; set title font-size to `144px`
7. **Tech logo** — if the title references a known technology, look for a logo PNG at:
   - `<thumbnail.logoDir>/<tech-lowercase>.png` (from `brand.json`, if `thumbnail.logoDir` is set)
   - `~/.config/tech-animation/logos/<tech-lowercase>.png` (global fallback)
   If found, add a `.logo-row` div as the **first child** of `.left` (above the title-block):
   ```html
   <div class="logo-row">
     <img src="file:///absolute/path/to/logo.png" alt="TechName">
   </div>
   ```
   Style it with `display:flex; justify-content:flex-end; margin-bottom:8px` and the img at `height:48px; width:auto; opacity:0.9`. If no logo found, omit the block entirely.
8. Photo path: use `file:///` + absolute path. If user gives relative path, resolve it from CWD.
9. Verify: no `{{...}}` placeholders remain in the file

---

## Step 3 — Render to PNG

```bash
bash SKILL_DIR/scripts/render.sh \
  <output.dir>/<slug>/thumbnail.html \
  <output.dir>/<slug>/thumbnail.png
```

On first run this installs playwright + Chromium (~120MB, one-time). Subsequent runs are fast (~2s).

---

## Step 4 — Generate the content pack

Write `<output.dir>/<slug>/content.txt` (plain text — no markdown syntax, ready to paste
straight into YouTube / LinkedIn), then also print the sections inline in the reply so the
user can copy without opening the file.

Voice: first person, for a developer audience, in the same hook → value → CTA style as
the `linkedin-post` skill. Catchy but honest — no clickbait that the video doesn't deliver.

**The video link.** If `youtubeLink` was provided, use it verbatim everywhere below.
Otherwise use the literal placeholder `👉 [PASTE YOUTUBE LINK]` so it's obvious what to
swap before posting.

`content.txt` layout (plain text — use hyphens for bullets, no `#` headers, no backticks):

```text
<TITLE> — CONTENT PACK
========================================

YOUTUBE TITLE (pick one)
------------------------
1. <catchy option 1>   [recommended]
2. <catchy option 2>
3. <catchy option 3>

(Thumbnail text stays short — the 2–4 words on the image. These titles are the
longer, searchable, click-driven version and don't have to match word-for-word.)


YOUTUBE DESCRIPTION
-------------------
<1–2 line hook that restates the payoff>

In this video:
- <takeaway 1>
- <takeaway 2>
- <takeaway 3>

<optional: one line on who it's for / prerequisites>

Watch: <link or placeholder>

Chapters:
00:00  <intro>   [fill in real timestamps after editing]
...

#<tech> #<tech> #<general>   (3–6 relevant tags)


LINKEDIN CAPTION
----------------
<scroll-stopping hook line — a tension, mistake, or question>

<2–4 short lines of value: what the video teaches and why it matters>

<CTA line pointing to the video>
👉 <link or placeholder>

#<3–5 hashtags>
```

Rules of thumb:
- **YouTube title:** 3 options, mark one recommended. Front-load the keyword (the tech name).
  Keep under ~60 chars so it isn't truncated in search.
- **YouTube description:** hook first, then a scannable bullet list of takeaways, then the
  link, then a chapters stub (real timestamps are filled after editing), then hashtags.
- **LinkedIn caption:** hook on its own line, short paragraphs, one clear CTA with the link,
  a few hashtags. No walls of text.

---

## Step 5 — Report

Tell the user:
- Path to `thumbnail.png` + file size
- Path to `content.txt`
- The YouTube title options, YouTube description, and LinkedIn caption inline
- If no link was provided: remind them to replace `👉 [PASTE YOUTUBE LINK]` after upload
- What to tweak if they want changes (title colors, font size, photo crop, or caption tone)

---

## Quick examples

**Series episode:**
> "Thumbnail for Spring AI Series episode 6 — Prompt Templates, Advisors & Memory"
→ Title split: `PROMPT` (white) / `TEMPLATES,` (white) / `ADVISORS` (white) / `& MEMORY` (accent2=Spring green #6DB33F)
→ Logo: check for `spring-boot.png`, add top-right if found

**Standalone concept:**
> "Thumbnail for a video explaining Kafka"
→ No series badge. Title: `HOW` (white) / `KAFKA` (white) / `WORKS` (accent2=Kafka orange #E05D2D)
→ Logo: check for `kafka.png`, add top-right if found

**Stat-led:**
> "Thumbnail: 5 Java tips that will make you a better developer"
→ Title: `5 TIPS` (num, accent) / `THAT MAKE YOU` (white) / `A BETTER` (white) / `JAVA DEV` (accent2=Java orange #F89820)
→ Logo: check for `java.png`, add top-right if found
