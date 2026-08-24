---
name: ship-it
description: "Run the full pre-PR gauntlet as one gated pipeline: ship-check → red-team → spring-boot-reviewer → commit draft → PR draft. Stops at the first red gate and never proceeds on a failing build, test, or blocking issue. Ends at copy-ready commit + PR drafts — never commits, never pushes. Use when a feature is finished and you want it PR-ready, or say 'ship it', 'ship-it', 'make this PR-ready', 'run the full gauntlet', 'take this to a PR'."
---

# Ship-It Skill

The orchestrator that turns a finished branch into a clean PR. It runs the checks you already own —
`ship-check`, `red-team`, the `spring-boot-reviewer` agent — as **one gated pipeline**, then, only if
the gates are green, drafts the commit message and PR body. It is the single command between "I think
this is done" and "this is ready to open."

It never edits code, never commits, never pushes. Like every gate in this repo it **reports and
drafts** — fixing and committing stay your call. The gate discipline is borrowed from a push-proxy
model: nothing downstream runs until everything upstream is green.

---

## Step 0 — Pre-flight

```bash
git rev-parse --abbrev-ref HEAD          # current branch
git diff main...HEAD --stat              # is there anything to ship?
git status --short                        # uncommitted work?
```

Hard stops (fail loud, name the fix — do not continue):
- On `main`/`master` → `Not on a feature branch; branch first (git switch -c feat/…).`
- No diff vs `main` → `Nothing to ship; branch has no commits ahead of main.`
- If `main` doesn't exist, try `master` before giving up.

Uncommitted changes are fine — note them; they'll fold into the commit draft at the end.

---

## Step 1 — Gate 1: ship-check (build · tests · static sweep)

Invoke the **ship-check** skill. This is the cheap, broad gate.

- **Failing build or failing test → STOP.** This is a hard red gate. Print the board, name the first
  failure, and halt at Step 5 with verdict `❌ Blocked at ship-check`. Nothing downstream runs.
- Only ⚠ caveats (entity leak, missing `@Transactional`, etc.) → carry them forward and continue.

---

## Step 2 — Gate 2: red-team (adversarial correctness)

Invoke the **red-team** skill against the changed files. Collect its ranked failure scenarios.

- Any finding it rates **high/blocking** → STOP. Halt at Step 5 with verdict
  `❌ Blocked at red-team`, listing the blocking scenarios. Drafts are not written.
- Medium/low findings → carry forward as caveats.

---

## Step 3 — Gate 3: spring-boot-reviewer (house conventions)

Launch the **spring-boot-reviewer** agent (Task tool) on the diff. It checks DI, layering, DTOs,
exceptions, REST, Lombok, naming, testing, scope discipline.

- Any convention violation it flags as a clear ❌ → STOP. Halt at Step 5 with verdict
  `❌ Blocked at reviewer`, listing the violations.
- Suggestions/nits → carry forward as caveats.

---

## Step 4 — Green: draft the commit and PR

Reached only if all three gates are green (⚠ caveats allowed, ❌ blocks not). Do **not** run
`git add`, `git commit`, or `git push` — draft text only.

1. Invoke the **commit** skill → conventional-commit message for the staged (or to-be-staged) work.
   If nothing is staged, draft from the full branch diff and note that the user must `git add` first.
2. Invoke the **pr-description** skill → PR title + body from `main...HEAD`.

---

## Step 5 — Print the board

Lead with the verdict. One row per gate. Pre-compute the caveat count. Always end with `Next:`.

```
━━━ SHIP-IT ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Gate 1  ship-check ......... ✅ passed
Gate 2  red-team ........... ⚠  2 medium (see below)
Gate 3  reviewer ........... ✅ clean
─────────────────────────────────────────
VERDICT: ✅ PR-ready with 2 caveats

Caveats (non-blocking):
  • red-team: OrderService.total() overflows on Integer sum (medium)
  • red-team: missing idempotency key on POST /orders (medium)

━━━ COMMIT DRAFT ━━━━━━━━━━━━━━━━━━━━━━━━━━
feat(order): add order total calculation
...

━━━ PR DRAFT ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
## What changed
...

Next: review the 2 caveats, then `git add` + commit with the message above, and open the PR.
```

On a red gate, stop early and print only the gate board up to the failure:

```
━━━ SHIP-IT ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Gate 1  ship-check ......... ❌ 1 failing test
─────────────────────────────────────────
VERDICT: ❌ Blocked at ship-check — no drafts written.

JobServiceTest.should_reject_past_deadline failed.
Next: fix the test, then re-run /ship-it.
```

**Verdict rule:** any hard ❌ at any gate → `❌ Blocked at <gate>`, drafts withheld. All gates ✅ with
zero caveats → `✅ PR-ready`. All gates pass but caveats carried → `✅ PR-ready with N caveats`.

Never fix, never commit, never push. The drafts are yours to review and act on.
