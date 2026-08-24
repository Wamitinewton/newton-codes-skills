---
name: weekly-review
description: "Run a Friday retro from the week's git activity and learning-log: what shipped, what you learned, what's worth posting, what's still open. Feeds build-in-public and interview-drill. Use on Fridays or when asked to 'do my weekly review', 'weekly retro', 'what did I ship this week', 'summarize my week', 'end-of-week review'."
---

# Weekly-Review Skill

The Friday retro from your study plan. Pulls the week's real activity — commits across your repos
plus new `learning-log` entries — into one honest snapshot: what you shipped, what you learned,
what's postable, and what's still open. It's the hub that feeds `build-in-public` (content) and
`interview-drill` (prep from your own gaps).

---

## Step 0 — Gather inputs

| Field | Required | Example / default |
|-------|----------|-------------------|
| `since` | No | default: last 7 days (`--since='7 days ago'`) |
| `repos` | No | repo paths to scan; default: current repo + any listed in `~/.newton-codes/repos.txt` |
| `outputDir` | No | defaults to `~/.newton-codes/reviews/` |

If `~/.newton-codes/repos.txt` doesn't exist, review just the current repo and mention the user can
list repo paths there (one per line) to widen the scan.

---

## Step 1 — Collect the week's activity

For each repo:

```bash
git -C <repo> log --since='7 days ago' --author="$(git config user.name)" \
    --pretty='%h %s' --stat
```

And the week's learnings:

```bash
grep -l "$(date -d '7 days ago' +%Y-%m)" ~/.newton-codes/learning-log/*.md 2>/dev/null
# then read INDEX.md and filter entries dated within the window
```

Group commits by conventional-commit type (feat/fix/refactor/…) and by repo. Ignore trivial churn
(formatting, dependency lockfile bumps) when summarizing.

---

## Step 2 — Write the retro

Write to `<outputDir>/YYYY-Www.md`:

```markdown
# Weekly Review — YYYY-Www (week of <Mon date>)

## Shipped
- <repo> · feat: <human summary, not the raw commit subject>
- ...

## Learned
- <topic> — <one-line takeaway>   (from learning-log)
- ...

## Postable
<The 1-3 things from Shipped/Learned with a real content angle. For each: the hook in one line.>

## Still open / next week
- <unfinished thread, flaky test, decision not yet made>

## Prep signal
<Weak spots surfaced this week worth an interview-drill — pulled from bug/gotcha log entries.>
```

Be honest in "Shipped" — summarize impact, not commit count. A week with two solid features beats a
week with forty commits, and the review should read that way.

---

## Step 3 — Report and hand off

Report the file path and a one-line summary of the week. Then offer:
- `build-in-public` — draft posts from the **Postable** section
- `interview-drill --source weak-spots` — practice the **Prep signal** gaps
- `linkedin-post` — if there's one clear standout worth posting now
