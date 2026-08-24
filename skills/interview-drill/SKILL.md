---
name: interview-drill
description: "Run a Big-Tech-style interview drill: generate questions on a topic, wait for your answer, then grade it against a rubric with a model answer. Covers system design, JVM internals, concurrency, Spring, and DSA. Can pull weak-spot topics from your learning-log. Use when prepping for interviews, or say 'drill me on X', 'interview question about Y', 'quiz me', 'test my system design', 'practice questions from my weak spots'."
---

# Interview-Drill Skill

Simulates a Big Tech technical interview. It asks, you answer, it grades — honestly, the way a
strong interviewer would, not a cheerleader. Feeds on the `learning-log` so your own recent bugs
and gotchas become practice material. Built for the 12-month prep cadence in your study plan.

**Interaction rule:** ask, then STOP and wait for the user's answer. Never answer your own
question in the same turn. Grade only after they respond.

---

## Step 0 — Pick the topic and mode

| Field | Required | Example / default |
|-------|----------|-------------------|
| `topic` | No | "consistent hashing", "JVM GC", "design a rate limiter" |
| `source` | No | `topic` (default) · `recent-code` · `weak-spots` |
| `category` | No | `system-design` · `jvm` · `concurrency` · `spring` · `dsa` (inferred from topic) |
| `count` | No | how many questions (default: 1 at a time, follow-ups as they answer) |

**Source resolution:**
- `weak-spots` → read `~/.newton-codes/learning-log/INDEX.md`, pick topics tagged as `bug`/`gotcha`
  the user has hit (they clearly found these hard). Prefer recent + recurring tags.
- `recent-code` → read `git diff main...HEAD` or recent commits; ask about the design decisions and
  failure modes in what they just built.
- `topic` → straight from the given topic.

---

## Step 1 — Ask like an interviewer

Open-ended, not trivia. Push for reasoning, tradeoffs, and numbers — not recall.

- **System design:** start broad ("design X"), then drill into one component. Probe scale, data
  model, bottleneck, failure mode. Java/Spring mapping welcome but push past the framework.
- **JVM / concurrency:** "what actually happens when…", "why is this slow", "what breaks under load".
- **Spring:** mechanism, not config trivia — "what does @Transactional actually do at the proxy level".
- **DSA:** state the problem, ask for approach → complexity → edge cases before any code.

Ask one question (plus natural follow-ups). Then **stop and wait.**

---

## Step 2 — Grade the answer

After the user answers, grade against a rubric. Be a tough but fair Big Tech bar:

```
━━━ GRADE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Signal: Strong Hire / Hire / Lean Hire / No Hire

✅ Got right:
  - ...
❌ Missed / wrong:
  - ...
🔍 An interviewer would push on:
  - ...

Model answer (the bar):
  <concise, what a Strong Hire covers — the structure, the numbers, the key tradeoff>
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Score on substance, not vocabulary. Reward naming the tradeoff and the failure mode; dock hand-waving
("it scales", "it's fast") without mechanism or numbers. Point out what they'd get dinged on in a real loop.

---

## Step 3 — Close the loop

Offer to:
- go again on a weaker sub-area, or
- `learning-log` any gap they just discovered (so it resurfaces in a future `weak-spots` drill), or
- `concept-explainer` a concept they clearly don't hold solidly yet.
