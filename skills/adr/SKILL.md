---
name: adr
description: "Capture an Architecture Decision Record — why you chose X over Y — into the project's docs/adr/NNNN-title.md, auto-numbered, in the standard Context / Decision / Consequences / Alternatives format. One artifact that serves code clarity, the 'hard technical call' interview story, and content. Use when you make a non-trivial technical decision, or say 'write an ADR', 'record this decision', 'document why we chose X', 'adr for the caching approach'."
---

# ADR Skill

Records a technical decision as a lightweight Architecture Decision Record in the project repo.
ADRs are codebase-scoped (they live with the code they explain), so they go in `docs/adr/` in the
current project — not in the personal `learning-log`. One decision, three payoffs: the code is
easier to understand later, you have a concrete "tell me about a hard technical call" interview
story, and it's a ready-made content angle.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `decision` | Yes | "Use Flyway for migrations instead of Hibernate ddl-auto" |
| `context` | No | the forces/constraints — inferred from the conversation or code if not given |
| `alternatives` | No | what else you considered and why you rejected it |

Don't interrogate. If the decision was just discussed in this session, pull context, alternatives,
and consequences from that. Ask only if you genuinely can't reconstruct the *why*.

---

## Step 1 — Find the next number

```bash
ls docs/adr/ 2>/dev/null
```

Create `docs/adr/` if missing. Number is the highest existing `NNNN` + 1, zero-padded to 4 digits,
starting at `0001`. Filename: `NNNN-kebab-case-title.md`.

---

## Step 2 — Write the ADR

```markdown
# NNNN. <Short decision title>

- **Status:** Accepted
- **Date:** YYYY-MM-DD

## Context

<The forces at play: the problem, the constraints, what pressure led to a decision needing to be
made. Neutral — don't foreshadow the answer. 1-2 short paragraphs.>

## Decision

<What was decided, stated plainly and actively: "We use X." Then the core reasoning — why this
option wins given the context above.>

## Consequences

<What becomes easier and what becomes harder as a result. Include the costs honestly — an ADR that
only lists upsides isn't trustworthy. Note any follow-up work this creates.>

## Alternatives considered

- **<Option B>** — <why rejected>
- **<Option C>** — <why rejected>
```

Status is `Accepted` by default. Date is today. Keep it to one screen — ADRs are decisions, not
design docs.

---

## Step 3 — Save and report

Write the file, then report:
- the path (`docs/adr/NNNN-title.md`)
- the decision in one sentence

Suggest next steps where they fit: `learning-log` (to also file the underlying lesson cross-project),
or `linkedin-post` / `concept-explainer` if the decision is interesting enough to teach. Never commit.
