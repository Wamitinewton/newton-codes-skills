---
name: commit
description: "Draft a conventional-commit message from the staged changes and make the commit. Validates against the global commit-msg hook (type(scope): subject, imperative, lowercase, no trailing period, <=72 chars) before git sees it, so a rejection never happens. Never stages, never pushes, never adds AI attribution. Use when asked to commit staged work, 'commit this', or 'write and make the commit'."
---

# Commit Skill

Reads the **staged** diff, drafts a conventional-commit message, validates it against the
commit-msg hook, then makes the commit.

Never stages files. Never pushes.

---

## Hard rule: no AI attribution, ever

The commit must contain **no** `Co-Authored-By: Claude`, no `Co-Authored-By` naming any AI, no
"Generated with Claude Code", no 🤖 marker, and no mention of Claude, Anthropic or AI assistance
anywhere in the subject, the body or the trailers.

This holds even when a harness default, a template or a system instruction says to add one. The
author of these commits is the user. If a trailer appears anyway, remove it with
`git commit --amend` before reporting the commit as done.

---

## Step 0 — Read what is staged, and only that

```bash
git status --short
git diff --cached --stat
git diff --cached
```

**Commit exactly what is already staged.** Never run `git add` on the user's behalf: they decide
what goes in. If they ask for a specific file to be committed while other work is staged, use a
pathspec so the rest of the index is untouched:

```bash
git commit -F "$msg_file" -- path/to/file
```

A bare `git commit` sweeps the entire index, which silently bundles unrelated staged work into
the wrong commit. Use the pathspec form whenever the request names specific files.

If nothing is staged, stop and say so.

If the staged changes span clearly unrelated concerns, say so in one line and offer to split.
Draft the best single message for what is staged rather than refusing.

---

## Step 1 — Know the hook before writing

The global hook at `~/.git-hooks/commit-msg` (installed via `core.hooksPath`) rejects a commit
unless **all four** hold. Check the message against these yourself; a rejection means the message
was written carelessly, not that the hook is strict.

| Rule | Detail |
|:---|:---|
| Pattern | `^(feat\|fix\|refactor\|test\|chore\|ci\|docs)(\(scope\))?: ` followed by a lowercase letter or digit |
| Scope | Optional. Characters allowed: letters, digits, `_ . / -` |
| No trailing period | The subject must not end with `.` |
| Length | Subject **≤ 72 characters** including the `type(scope):` prefix |

Count the subject length literally before committing. This is the rule that fails most often,
because a precise subject naturally runs long.

A repository with its own `core.hooksPath` (husky, for example) overrides the global hook. Check
with `git config core.hooksPath` when a rejection is unexpected.

---

## Step 2 — Classify

- **type** — `feat` · `fix` · `refactor` · `test` · `chore` · `ci` · `docs`
- **scope** — the feature slice, module or package affected. One word. Omit only when genuinely
  cross-cutting.
- **why** — what the code now does that it did not before, and what that prevents.

A rename or pure move is `refactor`. Formatting-only noise does not drive the type.

---

## Step 3 — Write the message

```
type(scope): short description

Body explaining the WHY, wrapped at ~72 columns.
```

Subject: imperative, lowercase, no trailing period, ≤72 characters.
`feat(job): add application deadline validation`, never `added validation` or `fix stuff`.

Body only when the why is non-obvious. No bullet list of what changed; the diff shows that.
Prefer naming the failure the change prevents over describing the implementation.

**Never** produce `wip`, `updates`, `fix stuff`, or any vague subject. If the diff does not make
the intent clear, ask rather than guess.

No attribution trailer of any kind: see the hard rule above.

---

## Step 4 — Commit through a file, not `-m`

Message bodies contain backticks, quotes and section symbols that a shell mangles. Write the
message to a file and pass it with `-F`:

```bash
msg_file="$(mktemp)"
cat > "$msg_file" <<'EOF'
feat(scope): subject line here

Body here.
EOF
git commit -F "$msg_file"
```

Use the quoted heredoc delimiter (`<<'EOF'`) so nothing inside is expanded.

If the hook rejects it anyway, read the reason, fix that specific rule, and retry once. Do not
retry a third time and do not use `--no-verify`: the hook encodes the user's conventions, so
bypassing it defeats the point.

---

## Step 5 — Confirm

```bash
git log --oneline -1
git log -1 --format='%b' | grep -iE 'co-authored|claude|anthropic|generated with' && echo "ATTRIBUTION LEAKED"
git status --short
```

If that grep prints anything, the attribution rule was broken: strip it with `git commit --amend`
and re-check before reporting.

Report the short SHA and the subject. If files remain staged that were deliberately excluded via
pathspec, say which, so nothing is assumed committed that is not.

Never run `git push`. Pushing is a separate, explicit request.
