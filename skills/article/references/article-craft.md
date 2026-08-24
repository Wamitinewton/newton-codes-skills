# Article Craft Guide

How to build a long-form article in Newton's voice. Load this together with
`~/.newton-codes/voice-profile.md` before drafting. The voice profile owns *how it sounds and which
mode to use*; this guide owns *how it's structured, grounded, and rendered to a file*.

An article is not a video script (spoken), not a LinkedIn post (short), not a concept explainer
(understanding), and not a generic PDF (that's `doc-generator`). It is a published, long-form
written piece — Substack newsletter, dev.to, Medium, Hashnode.

---

## Two modes, one skill

The voice profile defines **Foundations Series** (devops/networking/infra, documentation-grade)
and **Boot & Build** (Java/Spring, personal newsletter). Pick the mode from the source topic before
laying out beats — see the voice profile's "Which mode" note. The spine, callout vocabulary, and
closing ritual differ by mode; both are fully specified in the voice profile. This guide's
structural notes below apply to both unless marked mode-specific.

---

## Ground it in something real

Never invent experience. Pull the substance from one of:
- a **feature or diff** he actually shipped (read the code / `git log`) — Boot & Build,
- a **concept he's mastered precisely enough to specify** — usually Foundations Series; run or
  read a `concept-explainer` pass first if the technical spine needs firming up,
- a **`learning-log` entry** (`~/.newton-codes/learning-log/`),
- a **real talk / event / project**.

If the source is thin, ask one focused question about the angle — don't fabricate a war story, a
metric, or a rule that isn't actually true of the system being described. Authenticity is the
whole point; a made-up anecdote or a wrong technical claim breaks the reader's trust and Newton's.

---

## Platform notes

| Platform | Shape |
|----------|-------|
| **Substack** (default) | Full personal warmth (Boot & Build) or full documentation confidence (Foundations). Newsletter cadence. |
| **dev.to / Hashnode** | Same voice, but the line right after the opening beat must carry the search hook hard (cold traffic). Add a short intro line for tags/canonical if asked. |
| **Medium** | As dev.to; slightly more formal subheads are fine. |

---

## Length

Default to a **complete piece**, not a teaser — substantial (1,200–2,500 words for Boot & Build;
Foundations pieces can run longer, 1,800–3,500 words, since they're documentation-grade and often
cover several mechanisms). Every paragraph earns its place; a tight piece beats a padded one.
Match length to the substance, not a word target.

---

## Output: a real `.docx`, not plain text

Newton drafts, reviews, and reads from `.docx` — he copies from it straight into Substack as he
writes, and it's the format `kubernetes_networking_model.docx` (the reference sample) is in.
**Never** write markdown or a `.txt` file for the final draft.

Rendering is two steps, same pattern as the visual skills in this repo (author a structured
intermediate, then run a script that renders it deterministically):

1. Write a **content spec** as JSON to `<outputDir>/<slug>.spec.json` — see schema below.
2. Render it:
   ```bash
   python3 SKILL_DIR/scripts/render_docx.py <outputDir>/<slug>.spec.json <outputDir>/<slug>.docx
   ```
   Requires `python-docx` (`pip install python-docx` if the render script reports it's missing —
   tell the user once, don't silently retry in a loop).

Keep the `.spec.json` file alongside the `.docx` — it's the editable source if the user wants a
tweak re-rendered rather than hand-edited in Word.

### Content spec schema

```json
{
  "kicker": "KUBERNETES FOUNDATIONS SERIES · NETWORKING",   // Foundations only; omit for Boot & Build
  "title": "The Kubernetes Networking Model",
  "subtitle": "Four rules. One flat network. Here's the contract every CNI plugin has to honor.",
  "byline": "By Newton Wamiti",
  "blocks": [
    { "type": "heading1", "text": "Introduction" },
    { "type": "heading2", "text": "Why Kubernetes Needed Its Own Network Model" },
    { "type": "paragraph", "text": "Plain prose paragraph." },

    { "type": "rule_item", "number": 1, "title": "Every pod gets its own IP — no port mapping",
      "lines": ["Supporting line one.", "Supporting line two.", "Supporting line three."] },

    { "type": "callout", "style": "tldr", "text": "2-4 sentence summary of the whole piece." },
    { "type": "callout", "style": "quote", "text": "A one-line pull-quote in the author's voice." },
    { "type": "callout", "style": "insight", "label": "Why flat is the whole point",
      "text": "The payoff aside." },
    { "type": "callout", "style": "warning", "label": "The quiet dependency",
      "text": "The gotcha." },
    { "type": "callout", "style": "link", "label": "The layering, precisely",
      "text": "How this depends on / sits on top of another concept." },
    { "type": "callout", "style": "nextread", "label": "What to read next",
      "text": "\"Next piece title\" — one line on what it covers." },

    { "type": "code", "language": "bash", "code": "kubectl get pod my-app -o jsonpath='{.status.podIP}'" },

    { "type": "table", "header": ["", "Pod IP", "What's needed instead"],
      "rows": [["Lifetime", "Tied to one pod instance", "Stable for the app's lifetime"]] },

    { "type": "image", "id": 1, "name": "Cover Image", "used_at": "Top of article",
      "search": null, "prompt": "Full AI-image-generation prompt — see article-image-prompts." },

    { "type": "signoff", "text": "Thanks for reading. See you in the next one.", "byline": "— Newton" }
  ]
}
```

Block types:

| `type` | Fields | Notes |
|---|---|---|
| `heading1` / `heading2` | `text` | Section structure. Foundations uses `Part One`/`Part Two`... plus a heading2 subtitle under each; Boot & Build uses plain topical headings sparingly (it reads more like a letter than a doc). |
| `paragraph` | `text` | Plain prose. |
| `rule_item` | `number`, `title`, `lines[]` | The numbered-rule/mechanism pattern — bold lead line, short flat supporting lines. Foundations-mode default for "here are the N guarantees/steps" content. |
| `callout` | `style`, `label` (optional), `text` | `style` ∈ `tldr`, `quote`, `insight`, `warning`, `link`, `nextread` — renderer maps each to its emoji + box treatment per the voice profile's callout vocabulary. `quote` ignores `label`. |
| `code` | `language`, `code` | Monospace block. Comments explain WHY, kept short. |
| `table` | `header[]`, `rows[][]` | Plain comparison table, header row bold/shaded. |
| `image` | `id`, `name`, `used_at`, `search` (optional), `prompt` | Renders as an inline 🖼️ callout **and** is collected into an "Image Appendix" section automatically appended at the end, numbered in order of appearance — mirrors the reference sample exactly. Don't hand-write the appendix; the renderer builds it from every `image` block. **Don't freelance the prompt text** — run `article-image-prompts` (or load its `references/prompt-craft.md` directly) for the two-register formula (dark cinematic cover vs. white-background infographic diagram) and the fixed style-tag clauses. `search` and `prompt` commonly coexist: search first for a real/official diagram, prompt as the generation fallback. |
| `signoff` | `text`, `byline` | Foundations: plain, per voice profile. Boot & Build: include the locked "Now go ship it." line in `text` and the ⚙️ if wanted. |

Skip fields that don't apply to a mode (no `kicker` for Boot & Build; Boot & Build rarely uses
`rule_item` or the technical callout styles, but nothing stops it if the content calls for one).

Save both files to `~/content/articles/<slug>.{spec.json,docx}` (create the dir if needed) unless
the user names another path.

---

## Self-check before shipping

- [ ] Has a title, subtitle, and (Foundations only) kicker before the byline
- [ ] Mode matches the source topic (Foundations for devops/networking/infra, Boot & Build for
      Java/Spring/personal) — rituals from the two modes are never mixed
- [ ] Grounded in something real, no invented experience, metrics, or technical claims
- [ ] Foundations: numbered rules/mechanisms use the `rule_item` pattern; callouts use the correct
      emoji/style; every `image` block appears in the auto-generated Image Appendix; closes with
      "what to read next," not homework
- [ ] Boot & Build: opens with the locked `Let's get into it.` ritual + a **fresh** check-in
      (never reused); brute-force-first teaching arc; closes with the locked sign-off + "Now go
      ship it."; no em/en dashes anywhere
- [ ] Rendered via `render_docx.py` to a real `.docx` — never a `.txt` or raw markdown file
- [ ] `.spec.json` saved alongside the `.docx` as the editable source
- [ ] No banned phrases (see voice profile), no decorative emoji outside callout markers
