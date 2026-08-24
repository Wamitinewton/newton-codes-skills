---
name: backlog
description: "Manage a lightweight, human-readable backlog.md for your work — add, start, finish, block, and list tasks with tiny in-place edits instead of regenerating the file. State lives in section headers, metadata in inline tags. Feeds weekly-review's 'still open'. Use when tracking TODOs across sessions, or say 'add to backlog', 'what's on my backlog', 'what's ready to work on', 'start task X', 'mark X done', 'show my tasks'."
---

# Backlog Skill

A backlog you can read in a text editor and an agent can edit cheaply. It keeps all state in **one
markdown file** — `~/.newton-codes/backlog.md` — and every operation is a **surgical in-place edit**
(move one line, flip one tag), never a full rewrite. That keeps token cost near zero and the file's
git history readable.

State is the section a task sits in. Metadata is inline tags. No database, no JSON, no per-task
frontmatter. This is the source `weekly-review` reads for its "Still open / next week" section.

`BACKLOG` = `~/.newton-codes/backlog.md`. If it doesn't exist, create it with the three headers below.

---

## Step 0 — The file shape

```markdown
# Backlog

## In flight
- add-deadline-validation — reject past deadlines on job posts (repo: jobboard) (priority: 1) (since 2026-07-04)

## Queued
- rate-limit-login — add @ConcurrencyLimit to auth endpoint (repo: jobboard) (priority: 2)
- migrate-flyway-v3 — split V3 migration (repo: jobboard) (blocked-by: rate-limit-login)

## Done
- otel-wiring — wire spring-boot-starter-opentelemetry (repo: jobboard) (done 2026-07-02)
```

- **Id** is the first token: kebab-case, unique, stable. **Title** follows an em dash.
- **Tags** are `(key: value)` at end of line: `repo:`, `priority:` (0 highest–4 lowest),
  `blocked-by:` (another id), `since:` / `done:` (dates). Only include tags that apply.
- Order within a section = priority order (top = next).

---

## Step 1 — Do the operation

Parse the request to one operation. Always read `BACKLOG` first, edit the minimum, write it back.

| Op | Effect |
|----|--------|
| `add <id> "<title>"` | Append a line to **Queued** with any given tags. Reject a duplicate id (fail loud). |
| `start <id>` | Move the line to **In flight**, add `(since <today>)`. |
| `done <id>` | Move to **Done**, strip `since:`, add `(done <today>)`. |
| `block <id> --by <other>` | Add `(blocked-by: <other>)`. |
| `unblock <id>` | Remove the `blocked-by:` tag. |
| `list` | Show a section (default all). |
| `ready` | Show **Queued** tasks whose `blocked-by:` is empty or already **Done** — the actual next work. |
| `prune --keep N` | Keep the N most recent **Done** lines, archive the rest to `~/.newton-codes/backlog-archive.md`. Never delete. |

Dates are `date +%Y-%m-%d` (today: convert any relative date the user gives to absolute).

---

## Step 2 — Print the result

Lead with the verdict, pre-compute counts, end with `Next:`. Terse board — never echo the whole file
unless asked.

For a mutation:
```
✅ started · add-deadline-validation → In flight
In flight 1 · Queued 4 · Done 12
Next: run /backlog ready to see what's unblocked, or /ship-it when this one's done.
```

For `ready`:
```
━━━ READY (unblocked) ━━━━━━━━━━━━━━━━━━━━━
1  rate-limit-login   auth @ConcurrencyLimit        (jobboard, p2)
2  add-search-filter  filter jobs by tag            (jobboard, p3)
─────────────────────────────────────────
2 ready · 1 blocked · 4 queued total
Next: /backlog start rate-limit-login
```

For an empty state, say so definitively: `Backlog is empty; add the first task with /backlog add <id> "<title>".`

---

## Notes

- Never regenerate the file wholesale — edit in place so the diff is one or two lines.
- Never invent tasks. Only record what the user gives you.
- Truncate long task bodies in `list`; `show <id>` (if asked) prints the full line.
