---
name: build-in-public
description: "Turn a window of git activity into content with almost no extra effort — reads recent commits (and your learning-log), surfaces the 1-2 most postable wins, and drafts them by chaining your existing content skills. Content as a byproduct of shipping. Use when asked to 'build in public', 'what should I post this week', 'make content from my recent work', 'turn my week into posts', or after finishing a feature."
---

# Build-In-Public Skill

Makes content a byproduct of shipping instead of a separate job. It reads what you actually built,
picks the 1–2 things worth an audience's attention, and drafts them — but it doesn't reinvent any
content engine. It's an **orchestrator**: it decides *what* is postable and hands the *how* to your
existing skills (`code-to-content`, `linkedin-post`, `youtube-thumbnail`, `video-outline`).

---

## Step 0 — Gather inputs

| Field | Required | Example / default |
|-------|----------|-------------------|
| `since` | No | default: last 7 days |
| `repo` | No | default: current repo |
| `format` | No | `linkedin` (default) · `thumbnail` · `video` · `auto` (let the win decide) |

If a `weekly-review` was just run, use its **Postable** section as the input instead of re-scanning.

---

## Step 1 — Find the postable wins

```bash
git log --since='7 days ago' --author="$(git config user.name)" --pretty='%h %s' --stat
```

Plus recent `learning-log` entries (a good bug story often beats a feature). Then filter hard —
most commits are not content. A win is postable if it has at least one of:
- a **non-obvious lesson** (a gotcha others will hit)
- a **before/after** worth showing (slow→fast, verbose→clean, broke→fixed)
- a **modern-stack angle** (Java 25 / Spring Boot 4 feature used in anger)
- a **decision** with a real tradeoff (pairs with an `adr`)

Rank candidates. Pick the top 1–2. Reject the rest out loud in one line each so the user sees the
judgment ("skipped the dependency bump — no story there").

---

## Step 2 — Route each win to the right skill

For each chosen win, pick the format and hand off with a concrete brief (don't just name the skill —
give it the angle, the hook, and the code/diff to work from):

| Win shape | Route to |
|-----------|----------|
| A lesson or opinion, text-first | `linkedin-post` |
| A feature/diff worth a full package | `code-to-content` |
| Needs a video | `video-outline` (→ `video-script`) |
| Needs a thumbnail | `youtube-thumbnail` |
| `auto` | choose based on the win: lesson→linkedin, feature→code-to-content |

Pass the commit/diff context and the identified hook into the downstream skill so it isn't starting cold.

The downstream content skills read the shared voice profile (`~/.newton-codes/voice-profile.md`)
themselves, so drafts come out in Newton's voice automatically — no need to restate voice in the brief.
Judge each returned draft against that profile before surfacing it; if one sounds off-voice, say so.

---

## Step 3 — Report

Summarize: which wins were chosen (and why), which were skipped, and what each was routed to. If a
downstream skill produced a draft, surface it. Keep the user in control — draft, don't publish.
Never post to any platform.
