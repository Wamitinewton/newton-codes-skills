---
name: code-to-content
description: "Turn a git diff, feature, or set of files into a full content package: LinkedIn post + thumbnail title suggestion + video outline stub. Use when you've just finished a feature and want to make content about it, or when asked to turn code into content, create content from a PR, or repurpose a feature as a video."
---

# Code to Content Skill

You just shipped something. This skill turns it into content — a LinkedIn post,
a thumbnail title, and a video outline stub — in one shot.

**Before writing any copy, read the shared voice profile** at `~/.newton-codes/voice-profile.md` and
apply its **universal voice** (stance, sentence mechanics, humor, metaphor bank, banned phrases) to the
prose parts. Do **not** apply the article-only rituals (`Dearest gentle readers,` / `Keep building.`
🧱) — those belong to the newsletter surface, not LinkedIn or thumbnails. If the profile is missing,
proceed with the format rules here.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `source` | Yes | `git diff`, file path(s), or description of what was built |
| `audience` | No | "Java devs new to Spring AI" (default: your usual audience) |
| `outputDir` | No | defaults to `~/content/code-to-content/<slug>/` |

If no source given, run `git diff main...HEAD` in the current repo automatically.

---

## Step 1 — Understand what was built

Read the source (diff or files). Extract:
- **What changed** — the feature/fix/concept in plain English
- **Why it matters** — the problem it solves
- **The most interesting technical detail** — the one thing a dev would find surprising or useful
- **The teachable angle** — what can someone learn from this that applies beyond this specific repo

If the diff is large, focus on the most impactful file changes. Ignore test boilerplate,
config formatting, and comment-only changes.

---

## Step 2 — Generate three outputs

### Output A — LinkedIn post

Follow the linkedin-post skill format. Use the `insight` or `tip` angle by default.

Lead with the teachable angle, not "I just built X."
The post should be valuable even to someone who never sees the code.

### Output B — Thumbnail title suggestion

Apply the youtube-thumbnail title splitting rules:
- 2–4 lines, Bebas Neue style
- Tech name → white
- Key concept word → accent2 (tech color)
- Suggest the `accentColor2` to use

Example output:
```
SPRING AI
MEMORY
EXPLAINED

SPRING AI → white, MEMORY → white, EXPLAINED → Spring green #6DB33F
```

### Output C — Video outline stub

A condensed outline (not full — that's the video-outline skill's job):
- Hook idea (1 sentence)
- What you'll learn (3 bullets)
- 3–5 section headings with one-line descriptions
- Demo idea
- Suggested length

This stub feeds directly into the video-outline skill for expansion.

---

## Step 3 — Save and report

Write all three to `<outputDir>/`:
- `linkedin-post.txt`
- `thumbnail-title.txt`
- `outline-stub.md`

Report:
- What the feature does (in one sentence — confirm your understanding)
- Paths to all three files
- Suggested next step: "Run video-outline on outline-stub.md to expand into a full outline"
