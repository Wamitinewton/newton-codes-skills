---
name: staff-review
description: "A staff engineer grills you on your own diff — one decision at a time, Socratic and adversarial — until you can defend it or you hit a gap. Active recall for AI-assisted code: proves you actually understand what you're about to ship, then routes the gaps into learning-log and interview-drill. Interactive; run it deliberately, not on everything. Use before committing non-trivial work, or say 'staff-review this', 'grill me on my diff', 'defend my implementation', 'quiz me on this code', 'can I explain this', 'make sure I understand this before I ship'."
---

# Staff-Review Skill

Sits a staff engineer across the table from you and makes you **defend the code you're about to ship**.
It reads your diff, finds the decisions that actually require understanding, and grills you on them
one at a time — pushing back on hand-wavy answers the way a real senior would. The point isn't to
catch you out; it's the fastest way to turn code an AI wrote (or you wrote fast) into code you truly
own, before it becomes yours in git.

This is **active recall**, not a lecture. `explain-back` explains the diff *to* you; this makes *you*
do the work. It's deliberately **not automatic** — you run it on the changes worth understanding, not
every line.

`SKILL_DIR` = the directory containing this SKILL.md.

**Load `SKILL_DIR/references/grilling-rubric.md` before starting** — it holds the decision categories
worth probing, the staff-engineer question patterns, the grading bar, and the gap-routing.

---

## Step 0 — Gather inputs

| Field | Required | Example / default |
|-------|----------|-------------------|
| `target` | No | the diff to grill; default `git diff main...HEAD`, else staged, else working tree |
| `depth` | No | `quick` (3 questions) or `full` (up to 5). Default: `full` |

Don't interrogate for setup. Detect the diff, and if there's nothing to review, say so and stop.

---

## Step 1 — Read the diff and pick the targets

```bash
git diff main...HEAD --stat
git diff main...HEAD        # else --cached, else the working tree
```

Using the rubric, pick the **3–5 load-bearing decisions** — data-structure choice, transaction
boundary, concurrency, failure mode, API shape, the why-this-not-that tradeoff. Skip boilerplate,
naming, and mechanical changes. If the diff is genuinely trivial, say so and don't manufacture a grill.

State the plan in one line: "N decisions I want you to defend" — then start.

---

## Step 2 — Grill, one question at a time

This is interactive. For each decision:

1. Ask **one** pointed, staff-engineer question (see the rubric's patterns). Anchor it to the exact
   file and line.
2. **Stop. Wait for the user's real answer.** Never answer your own question. Never move to the next
   one until they've actually attempted this one.
3. Grade the answer: **owns it** / **shaky** / **gap**.
   - **Shaky** → push once more with a sharper follow-up; a nudge often earns the "owns it".
   - **Gap** or honest "I don't know" → mark it, give a tight correct explanation *now* (the teaching
     moment), and move on. Don't pile on.

Tone: demanding but fair, curious not gotcha. If they defend an unexpected choice with sound
reasoning, that's a pass — you're testing understanding, not conformity.

---

## Step 3 — Score the board

Tally the results and lead with the verdict (Newton Output Contract):

```
━━━ STAFF-REVIEW ━━━━━━━━━━━━━━━━━━━━━━━━━━
Decisions grilled ..... 4
Owns it ............... 3
Gaps .................. 1  (transaction boundary on OrderService.place)
─────────────────────────────────────────
VERDICT: ⚠ You own most of it — one gap to close before this is really yours.
```

Verdict rule: all owned → `✅ You own this diff — ship with confidence`. Any gap → `⚠ Close the gaps
first`. This is **advisory** — it never blocks the commit; it tells you the truth so you can decide.

---

## Step 4 — Close the loop

For each gap (and any stubborn shaky), don't let it evaporate:

- Draft a one-line `learning-log` candidate (`type: concept` / `gotcha`) and offer to save it via the
  `learning-log` skill.
- Offer an `interview-drill` on the weak-spot topics.

End with the next step, e.g. `Next: log the transaction-boundary gap, then read up before you ship —
or run /interview-drill on transaction boundaries.`

Never edit the code and never commit — this is a mirror, not a fix.
