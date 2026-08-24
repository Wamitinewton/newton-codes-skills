---
name: explain-back
description: "Explain your own diff back to you before you commit — cluster by cluster, stating the WHY of each change. Any change whose intent can't be justified is flagged so you catch mistakes before they ship. Doubles as raw notes for content. Use when asked to 'explain my changes', 'review my own diff', 'walk me through what I did', 'explain-back', or as a self-check before committing."
---

# Explain-Back Skill

Reads your diff and explains it back to you as if teaching it on camera — grouped into logical
clusters, each with the **why** behind it. The point is catching your own mistakes: if a change
can't be explained, that's the signal to look again. Never touches git beyond reading.

This is a self-check, not a house-convention review (`spring-boot-reviewer`) or an adversarial
break-it pass (`red-team`). It answers one question per change: *do you actually know why this is here?*

---

## Step 0 — Read the diff

```bash
git diff main...HEAD          # whole branch (default)
git diff --cached             # only staged, if asked "before I commit"
```

If `main` doesn't exist, try `master`. If there's no diff, say so and stop.
Pick `--cached` when the user says "before I commit"; otherwise explain the whole branch.

---

## Step 1 — Cluster the changes

Group the diff into logical units of intent, not by file. A single cluster might span several
files (an entity change + its migration + its test). Aim for 3–8 clusters for a normal branch.

For each cluster identify: which files/hunks it covers, and what it accomplishes as one idea.

---

## Step 2 — Explain each cluster

For every cluster, write:

**What** — one line: the change, in plain terms.
**Why** — the motivation. What problem this solves, what was wrong before, what forced this
approach. This is the load-bearing part — be specific, not "improves the code."
**Ripple** — anything downstream this touches: a contract other code depends on, a migration
that must run, a config that must change, a test that now must pass.

If you genuinely cannot construct a solid *why* for a cluster — the change looks incidental,
unrelated to the branch's purpose, or like leftover debugging — flag it:

> ⚠ **unclear intent** — `<file:line>` — <what looks off>. Confirm this is meant to be here.

Do not invent a rationale to avoid flagging. A flag is the whole value of this skill.

---

## Step 3 — Output

Print to the terminal (don't write a file unless asked):

```
━━━ EXPLAIN-BACK ━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. <cluster title>
   What:   ...
   Why:    ...
   Ripple: ...

2. <cluster title>
   ...

⚠ FLAGS
- unclear intent — src/.../Foo.java:42 — stray System.out left in a service method
```

End with a one-line verdict:
- `✅ Every change has a clear why.` — or —
- `⚠ N change(s) need a second look before you commit.`

If there were no flags, omit the FLAGS block. If the user is about to make content, note that the
per-cluster *why* lines are ready-made talking points.
