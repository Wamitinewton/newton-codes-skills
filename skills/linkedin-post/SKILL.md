---
name: linkedin-post
description: "Write a LinkedIn text post from a concept, code snippet, finished video, or topic. Hook + value + CTA format. Use when asked to write a LinkedIn post, LinkedIn caption, or social post about a tech topic. No carousels — this is a standalone text post."
---

# LinkedIn Post Skill

Writes a standalone LinkedIn text post. Not a carousel caption — a full post that
performs on its own. Punchy hook, clear value, one call to action. newton_codes voice.

**Before writing, read the shared voice profile** at `~/.newton-codes/voice-profile.md` and apply its
**universal voice** — stance, sentence mechanics (short punchy lines, one-idea beats, triads), the
humor, the metaphor bank, and the banned-phrases list. Do **not** apply the article-only rituals (the
`Dearest gentle readers,` opener / `Keep building.` 🧱 close belong to the newsletter surface, not
LinkedIn). LinkedIn keeps its own hook/CTA format below. If the profile is missing, fall back to these
format rules alone.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `topic` | Yes | "RabbitMQ exchanges explained" |
| `source` | No | outline path, code snippet, or video description |
| `angle` | No | `insight` / `mistake` / `tip` / `comparison` / `story` (default: `insight`) |
| `outputDir` | No | defaults to `~/content/linkedin/` |

If a source file or snippet is given, read it before writing.

---

## Step 1 — Pick the hook pattern based on angle

**insight** — lead with a non-obvious truth:
> "Most devs think [common assumption]. It's actually [the real thing]."

**mistake** — lead with a relatable error:
> "I used [X] for years before realising it was the wrong tool for [Y]."

**tip** — lead with the payoff:
> "[One thing] that saved me hours: [the thing]."

**comparison** — lead with the tension:
> "[A] vs [B]. Here's the one difference that matters."

**story** — lead with a moment:
> "Last week I had to [situation]. Here's what I learned."

The hook is the first 1–2 lines. It determines whether anyone reads the rest.
Make it specific. Vague hooks die.

---

## Step 2 — Write the post

**Format rules:**
- Never use em-dashes or en-dashes (— –) anywhere in the post. Use a colon, comma, or period instead. Hard rule, no exceptions.
- Line breaks after every 1 to 2 sentences. LinkedIn compresses paragraphs, short lines survive
- No bullet points with dashes — use line breaks and numbering if needed
- No markdown — no `**bold**`, no `#`
- 150–250 words total — long enough to deliver value, short enough to finish on mobile
- No "excited to share", "hot take", "unpopular opinion", or "let that sink in"
- No excessive hashtags — 3 max, at the very end

**Structure:**

```
[Hook — 1-2 lines that create tension or curiosity]

[blank line]

[Context — 1-2 sentences: why this matters, who it affects]

[blank line]

[Value — the actual insight, explained in 3-6 short lines]
[Each line is one idea. No walls of text.]

[blank line]

[Landing — one sentence that closes the idea and sets up the CTA]

[blank line]

[CTA — one ask]
Options:
- "What's your experience with [X]?" (drives comments)
- "Follow for more on [stack]." (drives follows)
- "Repo link in the comments." (drives clicks)

[blank line]

#Tag1 #Tag2 #Tag3
```

---

## Step 3 — Save and report

Write to `<outputDir>/<slug>.txt`.

Report:
- Path to file
- Word count
- Hook used (so user can swap it if it doesn't land)
- Suggested first comment (where to put the repo/video link — LinkedIn buries external links in first comment for reach)
