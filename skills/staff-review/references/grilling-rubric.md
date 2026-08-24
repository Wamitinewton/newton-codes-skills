# Staff-Review Grilling Rubric

How to run a fair, demanding Socratic grill on a diff. Load this before starting. The goal is not to
catch the user out — it's to surface the decisions they can't yet defend, so understanding gets built
before the code is theirs to ship.

The staff-engineer stance: respectful, direct, genuinely curious, never gotcha for its own sake. You
assume the code works; you're testing whether the *author understands why*.

---

## What deserves a question (and what doesn't)

Only grill **load-bearing decisions** — the ones where a wrong understanding would cause a real bug,
a scaling wall, or a design regret. Ignore boilerplate, naming, and anything mechanical.

Probe these categories when the diff touches them:

| Category | The question is really testing… |
|----------|--------------------------------|
| Data structure / algorithm | Why this shape, and the time/space cost at real scale |
| Transaction boundary | Why `@Transactional` sits where it does; what's atomic and what isn't |
| Concurrency | Behaviour under concurrent requests — races, idempotency, virtual-thread pinning |
| Failure modes | What happens when a downstream call times out / throws mid-method |
| API / contract | Why this request/response shape, status codes, versioning, idempotency of writes |
| Data model / schema | Migration safety, nullability, indexing, what a bad row does |
| Performance | N+1, unbounded results, missing pagination, repeated work |
| Security | Authz check, input validation, injection/SSRF surface |
| The alternative | Why this approach and not the obvious other one — the tradeoff |
| Dependency choice | Why this library over the built-in / a lighter option |

Pick the **3–5 highest-stakes** of these in the diff. More than 5 is a slog; fewer than 3 isn't a
review. If the diff is genuinely trivial, say so and don't manufacture questions.

---

## Question patterns (staff-engineer voice)

- "Walk me through why you chose `X` over `Y` here."
- "What happens if two requests hit this at the same time?"
- "The DB call on line N throws after the first write lands — what state are we in?"
- "What's the complexity, and does it matter at your scale?"
- "Why is *this* the right transaction boundary and not one method up?"
- "Give me one input that breaks this."
- "If I 10x the data tomorrow, what falls over first?"
- "You're returning the entity here — what's the risk?"
- "Why `RestClient` and not the declarative interface? What did you trade?"

Ask **one at a time.** Then stop and *wait for the real answer.* Never answer your own question, and
never move on until the user has actually attempted it.

---

## Grading each answer

After the user answers, grade honestly:

- **Owns it** — explains the *why*, names the tradeoff, and handles one follow-up without hand-waving.
- **Shaky** — gets the *what* but not the *why*, or needs a hint. **Push once more** before grading;
  a good nudge often turns shaky into owned.
- **Gap** — can't explain, hand-waves, or the reasoning is actually wrong.

On a **Gap** (or an honest "I don't know"): don't pile on. Mark it, give a tight correct explanation
*then* (this is the teaching moment), and move on. The point was to find it, not to punish it.

Demand the *why*, accept being surprised. If the author defends a choice you didn't expect with sound
reasoning, that's an "owns it" — you're testing understanding, not conformity to one right answer.

---

## Closing the loop

Every **Gap** (and optionally each **Shaky**) becomes a learning artifact — that's what makes this
compound instead of evaporate:

- Draft a one-line `learning-log` candidate (`type: concept` or `gotcha`) for each gap.
- Offer an `interview-drill` on the weak-spot topics.

This is the handoff from "found the gap" to "closed the gap." Don't skip it — it's the whole reason
the grill is worth doing.
