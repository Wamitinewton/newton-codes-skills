---
name: system-design-review
description: "Study or teach a system-design topic at 'I could whiteboard this in an interview' depth, mapped to Java/Spring you already know. Covers the problem at scale, components and tradeoffs, back-of-envelope numbers, failure modes, and a content angle. Use when learning system design, prepping for a design interview, or say 'explain system design of X', 'how would I design Y', 'system design review of a rate limiter / news feed / URL shortener', 'break down the architecture of Z'."
---

# System-Design-Review Skill

Explains a system-design topic the way you'd need to hold it in a Big Tech design interview *and*
teach it on the channel. Sibling of `concept-explainer`, but for distributed-systems / architecture
topics rather than single language features. Always anchors the unfamiliar to the Java/Spring
building blocks you already know cold.

`SKILL_DIR` = the directory containing this SKILL.md.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `topic` | Yes | "rate limiter", "news feed", "URL shortener", "distributed cache", "message queue" |
| `scale` | No | target scale to design for (default: assume "large" — millions of users) |
| `depth` | No | `interview` (whiteboard-ready, default) / `deep` (production nuance) |
| `outputDir` | No | defaults to `~/content/system-design/` |

---

## Step 1 — Structure the writeup

Write to `<outputDir>/<slug>.md` with these sections:

### The problem at scale
What are we actually building, and what makes it hard *once it's big*? State the functional
requirements in one list and the non-functional ones (scale, latency, availability, consistency) in
another. The whole design hangs off the non-functional requirements — make them concrete.

### Back-of-envelope numbers
Do the math out loud: users → QPS (read vs write), data per item → storage/year, bandwidth. These
numbers decide the architecture. Show the arithmetic; an interviewer wants to see the estimate, not
a memorized answer.

### The Java/Spring analogy
Anchor each moving part to something known: *"the write path is a Spring `@Transactional` service,
except the queue between it and the read path is Kafka, so it's eventually consistent."* Map
components to `RestClient`, `@KafkaListener`, Redis, a `ListCrudRepository`, etc. where honest.

### Components & data flow
The boxes and arrows: client → API/load balancer → services → cache → datastore → async workers.
For each: what it does, why it's there, and the one decision that defines it (SQL vs NoSQL, sync vs
async, cache-aside vs write-through). State the tradeoff at every fork — this is where interviews
are won.

### Bottleneck & how it scales
Name the first thing that breaks as load grows, and the specific technique that fixes it
(sharding key choice, read replicas, CDN, partitioning, consistent hashing). One bottleneck, one fix — deeply.

### Failure modes
What happens when a component dies: hot shard, cache stampede, thundering herd, split brain,
duplicate delivery. For each, the mitigation. This section separates senior from mid-level answers.

### The content angle
One paragraph: the hook (the counterintuitive tradeoff or the "everyone gets this wrong" moment),
the on-screen demo moment, and a thumbnail title split suggestion.

---

## Step 2 — Save and report

Write to `<outputDir>/<slug>.md`. Report:
- the file path
- the single sharpest tradeoff in the design (one sentence)
- suggested handoffs: `interview-drill` (to test yourself on it), `video-outline` or
  `tech-animation` (to turn the components/data-flow into content).
