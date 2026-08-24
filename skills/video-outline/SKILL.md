---
name: video-outline
description: "Generate a structured YouTube video outline for a teaching video — teaching sequence, key concepts, demo code structure, and aha moments. Use when asked to plan a video, outline a video, structure a tutorial, or prepare content for a topic. Bridges the gap between a demo project and a finished video."
---

# Video Outline Skill

Generates a complete teaching outline for a YouTube video: what to cover, in what order,
what code to demo, and the key moments that land with the audience.

---

## Step 0 — Gather inputs

Collect from the user's request (ask only for what's missing):

| Field | Required | Example |
|-------|----------|---------|
| `topic` | Yes | "RabbitMQ Core Concepts" |
| `type` | No | `tutorial` / `explained` / `series-episode` (default: `tutorial`) |
| `series` | If series-episode | "RabbitMQ Series" |
| `episode` | If series-episode | `02` |
| `audience` | No | "Java developers new to message queues" (default) |
| `length` | No | `10min` / `15min` / `20min` (default: `15min`) |
| `repo` | No | path or URL to the demo repo — if given, read its structure to inform the outline |
| `outputDir` | No | defaults to `~/content/outlines/` |

---

## Step 1 — If a repo is given, read its structure

```bash
find <repo> -name "*.java" | head -40
```

Use the class names, package structure, and any README to understand what the demo covers.
This shapes the "what to demo" sections — don't invent code that doesn't exist.

---

## Step 2 — Generate the outline

Write the outline to `<outputDir>/<slug>.md` where `slug` = kebab-case topic.

### Outline structure:

```markdown
# <topic> — Video Outline

**Type:** <type>  
**Series:** <series> (if applicable)  
**Episode:** <episode> (if applicable)  
**Estimated length:** <length>  
**Audience:** <audience>

---

## Hook (0:00 – 0:30)
One punchy question or problem statement that makes the viewer feel the pain this video solves.
Example: "Ever wondered how Instagram sends millions of notifications without slowing down its API?"

---

## What you'll learn (0:30 – 1:00)
3–5 bullet points. Specific, not vague. "You'll understand X" not "we'll cover X."

---

## Teaching sequence

### Section 1 — <concept> (~<time>)
**The idea in one sentence:**
<plain English explanation — the WHY before the HOW>

**What to show on screen:**
- [ ] <diagram / slide / code snippet>

**Key line(s) to write live:**
```java
// most important code moment in this section
```

**Aha moment:**
<The single thing that makes this click — state it as a sentence the viewer will think>

---

### Section 2 — <concept> (~<time>)
[repeat structure]

---

### Section N — Demo / Putting it all together (~<time>)
**What the demo shows:**
<end-to-end scenario that ties all concepts together>

**Demo steps:**
1. <step>
2. <step>
3. <step>

**What to verify on screen:**
<what the viewer should see that proves it works>

---

## Recap (last ~1min)
3 sentences max. What they now know. What's next (tease next video or resource).

---

## Thumbnail notes
<suggested title split for the thumbnail skill>
Example: RABBITMQ / CORE / CONCEPTS — RABBITMQ white, CORE white, CONCEPTS orange

---

## Call to action
- Like if you learned something
- Subscribe for <series name>
- Repo link: <if applicable>
- Next video: <topic>
```

---

## Step 3 — Timing guide

Distribute sections based on target length:

| Length | Hook | What you'll learn | Teaching | Demo | Recap |
|--------|------|-------------------|----------|------|-------|
| 10 min | 30s  | 30s               | 6 min    | 2 min | 1 min |
| 15 min | 30s  | 1 min             | 9 min    | 3 min | 1.5 min |
| 20 min | 1 min | 1 min            | 12 min   | 4 min | 2 min |

For series-episode: use the first 30s to recap the previous episode in one sentence.

---

## Step 4 — Report

Tell the user:
- Path to the saved outline
- Number of sections generated
- Suggested thumbnail title split (so they can immediately run the thumbnail skill)
