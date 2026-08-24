---
name: video-script
description: "Generate a speakable voiceover script from a video outline. Output is plain text with [NEXT] markers — no markdown, ready for TTS. Use when asked to write a script, voiceover script, or narration for a video. Reads the outline file if available, otherwise works from topic + description."
---

# Video Script Skill

Converts a video outline into a speakable voiceover script. Output matches the
established newton_codes style: conversational, direct, second-person, punchy sentences.
No markdown. No bullet points. No headers. Just words you'd actually say out loud.

`SKILL_DIR` = directory containing this SKILL.md file.

**Before writing, read the shared voice profile** at `~/.newton-codes/voice-profile.md` and apply its
**universal voice** — stance, sentence rhythm, the humor, the metaphor bank, the real-world reframes,
and the banned-phrases list — rendered as *spoken* language. Do **not** apply the article-only rituals
(the `Dearest gentle readers,` opener / `Keep building.` 🧱 close are the newsletter surface); the
script keeps its own spoken hook and its locked sign-off ("I'm newton_codes. Learn today, teach
tomorrow."). If the profile is missing, fall back to the voice rules below.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `outline` | Preferred | path to outline .md file (from video-outline skill) |
| `topic` | If no outline | "RabbitMQ Core Concepts" |
| `length` | No | `10min` / `15min` / `20min` (default: match outline) |
| `outputDir` | No | defaults to `~/content/scripts/` |

If an outline path is given, read the full file before writing anything.

---

## Step 1 — Read the outline

Extract from the outline:
- Hook
- What you'll learn bullets
- Each section: the idea, what to show, aha moment
- Demo steps
- Recap
- Call to action

Map each section to a `[NEXT]` block in the script.

---

## Step 2 — Write the script

**Voice rules — non-negotiable:**
- Conversational, direct, second-person ("you", "your", "you'll")
- Short sentences. One idea per sentence. Vary the rhythm.
- No filler: never "in this video", "let's dive in", "excited to", "without further ado"
- No markdown in output — no `**bold**`, no `#` headers, no `-` bullets
- Visual cues are spoken naturally: "On screen here —", "Watch what happens when —"
- Each `[NEXT]` block is 30–90 seconds of speech (~75–200 words)
- Numbers and code read as spoken: `@RabbitListener` → "at RabbitListener", `localhost:15672` → "localhost colon fifteen six seven two"
- Hook must make the viewer feel the problem before naming the solution

**Script structure:**

```
[Opening hook — no label]
<rhetorical question or problem statement that creates tension>
<one sentence teasing the resolution>
<"Let's get into it." or similar — short, punchy close>

[NEXT]

[What you'll learn]
<2-3 sentences framing what they'll walk away knowing>
<Keep it specific — "you'll understand X" not "we'll cover X">

[NEXT]

[Section 1 — <concept>]
<The idea in one sentence — plain English, no jargon yet>
<Build the explanation — use an analogy if the concept is abstract>
<Name the visual: "On screen —" or "Here's what that looks like —">
<Land the aha: one sentence that makes it click>

[NEXT]

[Section N — repeat]

[NEXT]

[Demo]
<Set up what they're about to see>
<Walk through each step as if narrating in real time>
<Call out the key moment: "Watch this — [what to look for]">
<Confirm what they just saw: "That's [X] working.">

[NEXT]

[Recap]
<3 sentences max. What they now know. What's next.>
<"Next video: [tease]">

[NEXT]

[CTA]
<One ask — like, subscribe, or comment. Pick one, not all three.>
<End with:>
I'm newton_codes. Learn today, teach tomorrow.
```

---

## Step 3 — Timing check

Count words. Target:
- 10 min → ~1,400 words
- 15 min → ~2,100 words
- 20 min → ~2,800 words

If significantly over/under, flag it. Don't pad — cut or tighten.

---

## Step 4 — Save and report

Write to `<outputDir>/<slug>.txt` — plain text, no extension hinting markdown.

Report:
- Path to script
- Word count + estimated runtime
- Number of `[NEXT]` blocks (= number of slides/scenes)
