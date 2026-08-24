---
name: article
description: "Write a long-form technical article in Newton's voice — Substack newsletter, dev.to, Medium, or Hashnode — grounded in a real feature, concept, devops/networking topic, or learning-log entry, rendered as a formatted .docx for review. Two voice modes: 'Foundations Series' (devops/networking/infra, documentation-grade) and 'Boot & Build' (Java/Spring, personal newsletter with locked rituals). Every piece has a title and a subtitle. Reads the shared voice profile so it sounds like you, not an LLM. Never publishes. Use when asked to write an article, blog post, newsletter, dev.to/Medium/Hashnode piece, 'turn this feature into an article', 'write up X as a post', or 'write an article about <devops/networking/systems topic>'. Not short-form (that's linkedin-post), not spoken (video-script), not a generic PDF (doc-generator)."
---

# Article Skill

Writes a full long-form article that reads like **you wrote it** — because it's authored to your
recorded voice and grounded in work or knowledge you actually have. Substance in (a feature, a
concept, a learning-log entry, a devops/networking topic), a publish-ready `.docx` draft out.

It never invents your experience or your technical claims, and never publishes — it drafts for
your review. This is the long-form written sibling of the content suite: `concept-explainer` gives
you *understanding*, `video-script` gives you *spoken*, `linkedin-post` gives you *short*. This one
owns the written article. Pair it with `article-image-prompts` for the cover image and any
inline diagrams — that skill writes the AI-image-generation prompts; you run them yourself and
drop the results in.

`SKILL_DIR` = the directory containing this SKILL.md.

**Before drafting, always load both:**
1. `~/.newton-codes/voice-profile.md` — how Newton sounds, in both modes (the locked rituals and
   the mode-selection rule live here). If it's missing, say so and stop — the whole point is the
   voice; don't fake it.
2. `SKILL_DIR/references/article-craft.md` — how the article is structured, grounded, and rendered
   to a file (including the content-spec schema `render_docx.py` expects).

---

## Step 0 — Gather inputs

| Field | Required | Example / default |
|-------|----------|-------------------|
| `source` | Yes | what it's about + where the substance comes from — a feature/diff, a devops/networking/systems concept, a `learning-log` entry, a talk, or a raw idea |
| `mode` | No | `foundations` · `boot-and-build` — inferred from the topic if omitted (see voice profile) |
| `platform` | No | `substack` (default) · `dev.to` · `medium` · `hashnode` |
| `series` | No | Foundations only — the series name for the kicker, e.g. "Kubernetes Foundations Series". Reuse the existing name if this continues one; ask once if it's a new series with no name yet |
| `angle` | No | the specific take/hook; inferred from the source if omitted |
| `length` | No | default: a complete piece, sized to the substance (see length guidance in the craft guide) |

If the source is a raw idea with no real grounding, ask **one** focused question to anchor it in
something real — then proceed. Don't interrogate, and don't fabricate a story or a technical claim
to fill the gap.

---

## Step 1 — Get the real substance

Never write from thin air. Pull the concrete material first:

- Feature/diff (Boot & Build) → read the code and `git log` for what actually shipped and why.
- Devops/networking/systems concept (Foundations) → make sure you actually understand the
  mechanism precisely enough to state it as a spec — run a `concept-explainer` pass first if not.
- Learning-log → read the entry at `~/.newton-codes/learning-log/`.
- Talk/event/project → use only details the user gives; invent nothing.

Extract the real worked example, the real trade-off, the real rule or mechanism — and for
Foundations pieces, verify the technical claims are actually correct before writing them as
confident declaratives. Authenticity and accuracy are the product.

---

## Step 2 — Pick the mode, load the voice, design the spine

Infer the mode from the source topic (devops/networking/infra/systems → Foundations Series;
Java/Spring feature or personal moment → Boot & Build; ask if genuinely ambiguous). Load the voice
profile and `article-craft.md`, then lay out the beats from that mode's spine.

- **Foundations:** kicker → title/subtitle → byline → Introduction → numbered Parts → Closing →
  "what to read next." Rules/mechanisms use the `rule_item` pattern; callouts break up the prose at
  natural beats.
- **Boot & Build:** ritual open (`Let's get into it.` + a **fresh** check-in — never reused) →
  reframe/stakes → vivid problem → build (brute-force-first) → code → payoff → homework → ritual
  close (`Now go ship it.`).

---

## Step 3 — Draft as a content spec, then render

1. Author the full piece as a **content-spec JSON** matching the schema in `article-craft.md`
   (`kicker`/`title`/`subtitle`/`byline` + an ordered `blocks[]` array). Write every word of actual
   prose into the spec — this is the draft, not a summary of it.
2. Save it to `~/content/articles/<slug>.spec.json` (create the dir if needed) unless the user
   names another path.
3. Render:
   ```bash
   python3 SKILL_DIR/scripts/render_docx.py ~/content/articles/<slug>.spec.json ~/content/articles/<slug>.docx
   ```
   If it reports `python-docx` is missing, tell the user to run `pip install python-docx` once —
   don't loop retrying.

Non-negotiables, both modes:
- Title + subtitle always present, in that order, before the byline.
- Never invent experience, metrics, or (for Foundations) technical claims that aren't true of the
  system being described.
- Foundations: em dashes allowed sparingly; no homework/CTA beat; every `image` block you add
  becomes both an inline callout and an entry in the auto-generated Image Appendix — don't
  hand-write the appendix yourself.
- Boot & Build: no em dashes or en dashes anywhere; closes with the locked sign-off.

---

## Step 4 — Self-check and report

Run the self-check from `article-craft.md` against the spec before/after rendering. Then report,
leading with the verdict (Newton Output Contract):

```
━━━ ARTICLE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Title ............ "The Kubernetes Networking Model"
Subtitle ......... Four rules. One flat network. Here's the contract every CNI plugin has to honor.
Mode ............. foundations (Kubernetes Foundations Series)
Platform ......... substack
Grounded in ...... concept-explainer pass on CNI / pod networking
Length ........... ~2,100 words
Voice check ...... kicker+title+subtitle+byline ✓ · rule_item pattern ✓ · callouts correctly styled ✓
                   image appendix auto-built (4 images) ✓ · no homework beat ✓ · "what to read next" ✓
Saved ............ ~/content/articles/kubernetes-networking-model.{spec.json,docx}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
VERDICT: ✅ Draft ready for review

Next: open the .docx, read top to bottom for voice, then paste into substack yourself. Want
      article-image-prompts to write the cover/diagram prompts, or a linkedin-post to promote it?
```

Never publish or post. The draft is yours to review, tweak, and ship. If the voice profile was
missing or the source couldn't be grounded in anything real, say so plainly instead of papering
over it.
