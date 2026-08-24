# Newton Output Contract

The house rules for **what a skill prints**. Every skill in this marketplace is driven by an agent
first and read by a human second, so its output is an interface, not prose. Follow this contract in
every skill you forge, and retrofit it when you touch an existing one.

The goal: the agent gets everything it needs to act in one shot, spends the fewest tokens doing it,
and always knows what to do next — while the human still gets a board they can read at a glance.

---

## The seven rules

**1. Do the thing, don't describe it.**
A skill invoked with no extra prompting should produce its actual output — the board, the draft, the
report — not a menu or a re-explanation of itself. The description already said what it does.

**2. Lead with the verdict.**
First line is the answer: `PASS`, `3 issues found`, `ready to ship`, the commit subject. Put the
aggregate up top so the agent (and the human skimming) never has to reconstruct it from the body.

**3. Terse board over prose.**
Prefer a compact table or a red/green list to paragraphs. One row per check. No narration of what the
skill "is now doing." `ship-check` is the reference shape — match it.

**4. Truncate by default, offer the full pull.**
Long dumps (full diffs, whole files, every match) are trimmed with a size hint like
`… +240 more lines`. State how to get the rest (`re-run with the file path`, `ask for the full list`).
Never make the agent pay for tokens it didn't ask for.

**5. Pre-compute the aggregates.**
Emit the count, the total, the pass/fail tally inline so nothing needs a follow-up round-trip.
`4 passed · 1 failed · 0 skipped` beats making the reader tally rows.

**6. End with the next step.**
Close every run with the one obvious action: `Next: run /red-team on OrderService` or
`Next: copy the message above and commit`. If the skill hands off to another skill or agent, name it.

**7. Fail loud and specific.**
On an empty or error state, say so definitively — `No staged changes; run git add first`, not silence
or a guess. Name the missing input and how to supply it.

---

## What this is not

- Not a reason to strip teaching value from content skills. `concept-explainer`, `video-outline`, and
  friends are *meant* to be long-form — rules 2, 4, and 6 still apply, but "terse board" (rule 3)
  yields to the format the human asked for.
- Not a license to add flags and options nobody uses. Minimal surface, sensible default, one escape
  hatch. Pick the default; don't interrogate.

---

## Quick self-check before you ship a skill

- [ ] First line is the verdict/aggregate, not a preamble
- [ ] Long output is truncated with a stated way to get the rest
- [ ] Counts/totals are pre-computed, not left for the reader to tally
- [ ] Every run ends with a concrete `Next:` step
- [ ] Empty and error states are explicit and name the fix
