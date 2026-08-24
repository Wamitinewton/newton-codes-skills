---
name: article-image-prompts
description: "Write high-quality AI-image-generation prompts for an article's cover image and inline explainer diagrams — a consistent two-register visual system (dark cinematic cover, white-background infographic diagrams), navy/teal palette, 16:9, plus a Search note when a real/official diagram beats an AI illustration. Outputs prompts only — you paste them into whatever image tool you use (ChatGPT, Midjourney, etc.) and drop the results into the article yourself. Modeled on kubernetes_networking_model.docx's Image Appendix. Use when asked for image prompts, a cover image prompt, diagram prompts for an article, 'write me prompts for this article's images', or as part of drafting an article with the article skill."
---

# Article Image Prompts Skill

Writes the image prompts, not the images. This is the companion to `article` — after (or while)
drafting the piece, this skill decides what deserves an image, where, and writes a prompt good
enough that an AI image generator's first attempt is usable. Nothing here renders an image; you
run the prompt yourself in whatever tool you use and drop the PNG into the article.

`SKILL_DIR` = the directory containing this SKILL.md.

**Always load `SKILL_DIR/references/prompt-craft.md` before writing a single prompt** — it has the
exact two-register formula (cover vs. diagram), the fixed style-tag clauses, and four worked
examples pulled straight from Newton's own reference article. Don't freelance a new visual style;
match it.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `source` | Yes | the article itself (a draft, a `.spec.json` from `article`, or just the topic/outline) |
| `count` | No | how many images — inferred from the piece's actual content (see craft guide's "choosing what to illustrate"); don't pad to a fixed number |
| `palette` | No | defaults to navy/teal per the craft guide; override only if the article's brand explicitly differs |

If given a bare topic with no real article yet, ask what the piece actually covers before writing
prompts — a good prompt has to be grounded in the article's real content, not a guess at what a
Kubernetes/devops piece "probably" discusses.

---

## Step 1 — Decide what earns an image

Read the source and pick images by the craft guide's priority order: the central mechanism first,
then any distinction that's genuinely easier to show than tell, then a before/after contrast if the
piece has one, then always a cover. Name each one, and pin down exactly where in the article it
belongs (`used_at`) — tie it to a real section/beat, not "somewhere in the middle."

---

## Step 2 — Write each prompt

For every image: pick its register (cover = dark/cinematic, diagram = white/infographic), write
60-120 words specific to what *this* article actually explains — real values, real component
names, not generic clip-art description — and close with that register's fixed style-tag clause
from the craft guide. Add a `Search` note for any diagram with a plausible real/official
counterpart; the prompt still gets written as a fallback.

---

## Step 3 — Output

Print every image as one block, in article order, cover last-considered-first-listed (cover at the
top, matching the sample):

```
🖼️  IMAGE: Cover Image
Used at: Top of article
<prompt>

🖼️  IMAGE: Two-Node, Four-Pod Network Diagram
Used at: After the four rules
Search: kubernetes pod network model two node diagram
<prompt>
```

If this is running **alongside `article`** (the common case): hand these back as `image` blocks
matching that skill's content-spec schema (`id`, `name`, `used_at`, `search`, `prompt`) so they can
be spliced straight into the `.spec.json` — `render_docx.py` already turns them into inline
callouts plus an auto-built Image Appendix, no extra work needed.

If run **standalone**: also save the prompt sheet to `~/content/articles/<slug>-image-prompts.txt`
(plain text, ready to copy) unless the user names another path.

---

## Step 4 — Report

```
━━━ IMAGE PROMPTS ━━━━━━━━━━━━━━━━━━━━━━━━━
Article ........... The Kubernetes Networking Model
Images ............ 4 (1 cover, 3 diagrams)
Search notes ...... 3 of 3 diagrams have a Search fallback
Saved ............. ~/content/articles/kubernetes-networking-model-image-prompts.txt
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
VERDICT: ✅ Prompts ready to run

Next: paste each prompt into your image tool, drop the PNGs next to the article, then re-run
      `article` (or hand-edit the .spec.json) to point the image blocks at the real files.
```

Never generate the actual image yourself and never claim a prompt is "done" until you've checked
it against the craft guide's register rules — a diagram prompt with a dark background, or a cover
prompt asking for embedded text, is a craft-guide violation, not a stylistic choice.
