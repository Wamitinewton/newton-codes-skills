---
name: concept-explainer
description: "Explain a technical concept at 'I'm about to teach this' depth — Java analogies, minimal code to verify understanding, common misconceptions, and a content angle. Use when learning something new, preparing to explain a topic, or before recording a video. Works for any backend/Java/Spring/DevOps concept."
---

# Concept Explainer Skill

Explains a concept at the level you need to teach it confidently — not just "what it is"
but why it exists, what it replaces, how it works under the hood, and how to verify
your understanding with code. Always maps to Java/Spring concepts you already know.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `concept` | Yes | "virtual threads", "@ConcurrencyLimit", "Kafka consumer groups" |
| `stack` | No | defaults to Java/Spring Boot 4 |
| `depth` | No | `intro` / `deep` (default: `deep`) |
| `outputDir` | No | defaults to `~/content/concepts/` |

---

## Step 1 — Structure the explanation

Write to `<outputDir>/<slug>.md` with the following sections:

---

### The problem it solves

Start here — always. What was painful or impossible before this existed?
One paragraph. No jargon. If the reader doesn't feel the pain first, the solution won't stick.

---

### The Java/Spring analogy

Map the concept to something they already know cold.
Format: *"Think of [concept] as [familiar Java/Spring thing], except [the key difference]."*

If the concept IS Java/Spring, map it to a general software pattern instead.

---

### How it actually works

2–4 paragraphs. The mechanism, not the surface. Explain what's happening under the hood
at the level where you could answer "but why?" from a curious viewer.

Don't handwave. Don't say "it handles X automatically" — say what handling X means.

---

### The minimal code to verify your understanding

One self-contained snippet (not a full project) that demonstrates the core behaviour.
Should be runnable. Should produce observable output.

```java
// 2–15 lines max
// Comments only where non-obvious
```

**What to run and what to look for:**
Exact instructions. What output should appear. What to change to see the difference.

---

### Common misconceptions

3–5 bullet points. Things devs get wrong or assume incorrectly.
Format: *"Most people think [X]. Actually [Y]."*

Be specific — "most people think" is only useful if followed by a real, common wrong belief.

---

### When to use it (and when not to)

Two short lists:

**Use when:**
- [specific condition]

**Don't use when:**
- [specific condition — what it's overkill for, or where it breaks down]

---

### The content angle

One paragraph on how to make this concept interesting for a YouTube video or LinkedIn post.
- What's the hook? (the non-obvious truth, the common mistake, the surprising comparison)
- What's the demo moment? (the one thing to show on screen that makes it click)
- What's the title? (thumbnail title split suggestion)

---

## Step 2 — Save and report

Write to `<outputDir>/<slug>.md`.

Report:
- Path to file
- The hook in one sentence (so they can decide immediately if the content angle works)
- Suggested next skill to run: `video-outline` or `linkedin-post`
