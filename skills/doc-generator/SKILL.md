---
name: doc-generator
description: "Turn a topic and content brief into a polished, brand-styled document — rendered as a print-quality PDF, and optionally pushed to Google Docs. Generic: you specify what the document is about and what goes in it (interview prep guides, study plans, cheat sheets, reference handouts, one-pagers, proposals) and the skill structures and renders it. Use when asked to make a doc, PDF, handout, guide, prep document, cheat sheet, or 'a nice document about X'."
---

# Document Generator Skill

Produces a clean, professional document from a content brief. You describe what the
document is and what should be in it; the skill structures the content, styles it in
your brand (light/print theme with electric-blue accents), and renders a print-quality PDF.
Optionally pushes the same document to Google Docs when you want it editable or shareable.

This skill is **generic**. There is no baked-in template for any one document type —
interview prep, study plans, cheat sheets, and reference handouts are all just content
you ask for. The skill's job is structure + polish + rendering, not the subject matter.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `title` | Yes | "Mid-Level Java Backend Interview Prep" |
| `brief` | Yes | What the doc is for + what to include (topics, sections, audience, depth) |
| `eyebrow` | No | Kicker above the title — "Interview Prep", "Study Guide", "Cheat Sheet" (inferred if omitted) |
| `meta` | No | Small tag line — "Java · Spring Boot · Mid-level · July 2026" |
| `brand` | No | Footer signature: `newton-codes` (default, blue accent) |
| `company` | No | Target company for interview-prep docs — drives the title `Interview Prep for {Company}` |
| `format` | No | `pdf` (default) · `pdf+doc` · `doc` |
| `outputDir` | No | defaults to `~/content/docs/` |

If the brief is thin, ask **one** focused question about scope or depth — then proceed.
Don't interrogate. A good default is better than a stalled task.

---

## Step 1 — Structure the content

Before writing HTML, decide the document's spine: a short ordered list of sections that
takes the reader from context → substance → action. Match structure to the doc type:

- **Prep / study guide** → what to master · current-trend topics · likely questions · red flags · a study sequence
- **Cheat sheet / reference** → grouped tables and short code blocks, minimal prose
- **One-pager / proposal** → problem · approach · what changes · how to verify

Keep it tight. A great 3-page document beats a padded 8-page one. Every section earns
its place. When the subject is technical, lean on your stack (Java 25, Spring Boot 4,
the things you actually teach) and current trends — not generic advice.

See `references/document-guide.md` for quality bar, structure recipes, and worked
examples (including an interview-prep recipe).

---

## Step 2 — Author the HTML

Copy `templates/document.html` to `<outputDir>/<slug>.html`. It is a light, print-friendly
A4 layout with brand accents and a component library (cover, sections, checklists,
callouts, Q&A blocks, tables, code). Keep the `<head>` and CSS intact — replace only the
content between `BEGIN CONTENT` and `END CONTENT`.

- Replace the placeholders: `{{DOC_EYEBROW}}`, `{{DOC_TITLE}}`, `{{DOC_SUBTITLE}}`, `{{DOC_META}}`, `{{DATE}}`.
- **Brand** — footer `newton_codes` · `@newton_codes`; keep the blue accent (`#2563eb`).
- **Company interview-prep title** — when `company` is set, eyebrow `Interview Prep`, title
  `Interview Prep for {Company}`, meta e.g. `Backend · Java · Spring Boot · {Month Year}`. Follow
  the "Interview prep (by company)" recipe in `references/document-guide.md`.
- Build the body from the component blocks. Delete any component comments you don't use.
- **Long tables need `class="split"`.** The base `table` rule sets `page-break-inside: avoid`, so a
  table past ~15 rows gets pushed whole onto the next page and overruns the page budget.
- Use the `callout` labels meaningfully: "Red flag", "Pro tip", "Common mistake", "Trend".
- Keep code samples short and on-brand. Explain WHY in comments, never WHAT.
- Do not add external images or CDN scripts beyond the Google Fonts link already present.

---

## Step 3 — Render the PDF

```bash
bash <skillDir>/scripts/render.sh <outputDir>/<slug>.html <outputDir>/<slug>.pdf
```

First run installs playwright + Chromium (~120MB, one-time). The renderer honors the
`@page` CSS for A4 size and margins and prints backgrounds so brand colors survive.

---

## Step 4 — Google Docs (only when `format` includes `doc`)

When the user wants an editable/shareable Google Doc:

1. Load the Drive tool schema: `ToolSearch` with query `select:mcp__claude_ai_Google_Drive__create_file`.
2. Create the document with `create_file`. Prefer creating a native Google Doc
   (`application/vnd.google-apps.document`) by importing the HTML so formatting converts;
   if HTML import isn't supported by the tool, fall back to a Doc built from the
   structured text/markdown of the same content.
3. Return the Doc link.

Google Docs styling is necessarily simpler than the PDF — treat the PDF as the
pixel-perfect deliverable and the Doc as the collaborative/editable copy.

Pushing to Google Drive is an outward-facing action: confirm before creating the Doc
unless the user already asked for `doc`/`pdf+doc` in this request.

---

## Step 5 — Report

- Path to the `.pdf` (and `.html` source, so they can tweak and re-render).
- Google Doc link, if created.
- One line on the document's spine (the section order) so they can sanity-check structure
  at a glance.
- Offer a re-render command in case they edit the HTML by hand:
  `bash scripts/render.sh <slug>.html <slug>.pdf`
