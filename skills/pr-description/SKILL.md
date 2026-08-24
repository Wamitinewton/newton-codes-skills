---
name: pr-description
description: "Generate a structured PR title and description from the current branch's git diff. Use when asked to write a PR description, PR body, pull request summary, or 'what should I put in this PR'. Never commits or pushes — just drafts the text."
---

# PR Description Skill

Reads the current branch diff and writes a PR title + body following your conventions.
Never touches git. Output is text to copy into GitHub.

---

## Step 0 — Read the diff

```bash
git diff main...HEAD
git log main...HEAD --oneline
git diff main...HEAD --stat
```

If `main` doesn't exist, try `master`. If the branch has no commits ahead, say so and stop.

---

## Step 1 — Understand the change

From the diff, extract:
- **What changed** — files/classes touched and how
- **Why** — the motivation (look for issue refs in commit messages, or infer from the code)
- **Scope** — is this a feature, fix, refactor, chore, or test addition?
- **Risk** — anything that could break existing behaviour (schema changes, API changes, config changes)
- **How to test** — what a reviewer would do to verify this works

Ignore: formatting-only changes, comment additions, import reordering.
Flag: any migration files, API contract changes, dependency bumps.

---

## Step 2 — Write the PR title

Follow conventional commit format:
```
type(scope): short description
```
- Max 70 characters
- Imperative mood, lowercase
- Scope = the feature slice or module affected

---

## Step 3 — Write the PR body

```markdown
## What changed
<1-3 bullet points. What was added/changed/removed. Technical but readable.>

## Why
<1-2 sentences. The motivation — what problem this solves or what was wrong before.>

## How to test
- [ ] <Step 1 — what to run or do>
- [ ] <Step 2 — what to observe>
- [ ] <Expected outcome>

## Notes
<Optional. Flag anything a reviewer should pay special attention to:
schema changes, config updates, known limitations, follow-up tickets.
Omit this section if nothing notable.>
```

**Rules:**
- No "this PR" — get to the point
- No passive voice ("was added") — use active ("adds", "removes", "fixes")
- The "how to test" section must be actionable — not "run the tests", but what specific test or
  scenario to exercise
- If there's a migration file, always flag it in Notes

---

## Step 4 — Output

Print the title and body to the terminal, ready to copy.
Do NOT write to a file unless asked.
Do NOT run `gh pr create` unless explicitly asked.

Format the output clearly:

```
━━━ PR TITLE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
feat(job): add application deadline validation

━━━ PR BODY ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
## What changed
...
```
