---
name: learning-log
description: "Capture bugs, gotchas, decisions, and concepts you learn into a searchable personal knowledge store (~/.newton-codes/learning-log), one markdown file per entry. Turns daily debugging into compounding interview prep and content backlog. Modes: add, search, review. Use when you just solved a tricky bug, learned something non-obvious, or say 'log this', 'add to my learning log', 'save this lesson', 'what have I learned about X', 'review my log'."
---

# Learning-Log Skill

A personal, cross-project knowledge store. Every non-obvious thing you learn — a bug that cost you
an hour, a gotcha, a decision, a concept that finally clicked — becomes one markdown file. Over
months it's your interview cheat sheet and a bottomless content backlog. Modeled on the one-file-
per-fact pattern (like Claude's memory), so it stays browsable and greppable.

Read by `interview-drill` (weak-spot topics), `weekly-review`, and `build-in-public`.

`SKILL_DIR` = the directory containing this SKILL.md.

---

## The store

```
~/.newton-codes/learning-log/
├── INDEX.md          # one line per entry, newest first
└── YYYY-MM-DD-<slug>.md
```

Create the directory on first use if it doesn't exist. Never overwrite an existing entry —
if a slug collides, append `-2`.

**Entry format:**

```markdown
---
date: 2026-07-04
type: bug            # bug | gotcha | decision | concept
tags: [virtual-threads, concurrency, jvm]
topic: Virtual thread pinning on synchronized
repo: job-board      # or "-" if not tied to a repo
---

**Problem:** <what went wrong / what was unclear — 1-3 lines>

**Cause / insight:** <the actual root cause or the thing that clicked>

**Fix / takeaway:** <what resolved it, or the durable lesson>

**Interview angle:** <how this could come up in a Big Tech interview — one line>
```

`INDEX.md` line format: `- 2026-07-04 · bug · [Virtual thread pinning on synchronized](2026-07-04-virtual-thread-pinning.md) — synchronized pins the carrier thread`

---

## Step 0 — Detect the mode

| Trigger | Mode |
|---------|------|
| "log this", "save this lesson", describing something just learned | `add` |
| "what have I learned about X", "find my note on Y" | `search` |
| "review my log", "what did I log this week" | `review` |

Default to `add` when the user is describing a lesson.

---

## Mode: add

1. Gather the raw material — free text, a stack trace, a diff, or the current conversation. If the
   user just solved a bug in this session, use that context; don't re-interrogate them.
2. Classify `type`, pick 2–4 `tags` (lowercase, kebab-case, reuse existing tags from INDEX where
   they fit — check first to avoid `virtual-thread` vs `virtual-threads` drift).
3. Detect `repo` from the current git repo name (`basename $(git rev-parse --show-toplevel)`), or `-`.
4. Write `~/.newton-codes/learning-log/YYYY-MM-DD-<slug>.md`, then prepend a line to `INDEX.md`.
5. Report: the file path + the one-line INDEX entry. Suggest `concept-explainer` if it's a concept
   worth a full teaching writeup, or `interview-drill` to test it later.

Keep entries tight — this is a log, not an essay. If a lesson is genuinely trivial, say it's not
worth logging rather than padding the store with noise.

---

## Mode: search

Grep the store and rank matches:

```bash
grep -ril --include=*.md '<term>' ~/.newton-codes/learning-log/
```

Search tags and topics first, then bodies. Return the matching entries as INDEX-style lines with a
one-line summary each, newest first. If nothing matches, say so and offer to `add` a new entry.

---

## Mode: review

Read `INDEX.md` and filter by the requested window or tag (e.g. "this week", "all concurrency").
Summarize: count by `type`, the tags that show up most, and the entries themselves as a list.
This is the raw material `weekly-review` and `interview-drill` build on — offer to hand off to either.
