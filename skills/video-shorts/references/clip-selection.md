# Clip Selection

Load this before choosing clips. Picking the moments is the only part of this skill that
needs judgement; everything else is ffmpeg.

---

## What makes a short work

A short is not an excerpt. It is a complete thought that happens to have been recorded
inside a longer video. The viewer has no context, no patience, and no idea who you are.

**A clip qualifies only if all five hold:**

1. **It opens on a complete sentence.** Never mid-clause. The transcript's `[MM:SS]` marks
   segment starts, so check the text before your start point actually ended a sentence.
2. **It closes on a complete sentence.** A clip that trails off reads as a mistake.
3. **It stands alone.** No "as I mentioned earlier", "like we saw above", "this class we
   just wrote", or unexplained pronouns pointing at something off-screen.
4. **It is 20 to 60 seconds.** Under 20 there is no substance. Over 60 it stops being a
   short. Aim for 30 to 45.
5. **It carries one idea.** Not two. If you can't name the idea in six words, it is two.

## What to look for

Rank candidates in this order:

| Pattern | Why it travels |
|---|---|
| A problem stated, then resolved | The tension is built in. Strongest possible short. |
| A misconception named and corrected | "Most people think X. It's actually Y." |
| A concrete number or benchmark | Specifics are memorable and quotable. |
| A sharp definition of a term people misuse | Useful on its own, no setup required. |
| A gotcha that costs people time | Saves the viewer something, so they save the video. |

Actively skip: setup and housekeeping ("in this video we'll…"), tooling detours (IDE
config, project creation), anything that only makes sense with the code on screen from
two minutes earlier, and long pauses while you type.

## Output

Produce **3 to 5 clips**. Fewer is fine when the video does not have five good moments.
Never pad to hit a number. If the video yields nothing that clears the bar, say so and
name the reason.

Write `clips.json` next to the transcript:

```json
[
  {
    "slug": "virtual-threads-are-not-faster",
    "start": "07:12",
    "end": "07:51",
    "hook": "Virtual threads aren't faster",
    "why": "Corrects the most common misconception about Loom. Self-contained."
  }
]
```

- `slug` — kebab-case, becomes the filename.
- `start` / `end` — `MM:SS` or `HH:MM:SS`, lifted from the transcript's own markers.
  Set `end` on the timestamp of the segment *after* the last one you want, or a beat later.
- `hook` — **six words maximum**, same rule as `tech-animation` headlines. It burns into
  the top band of the frame. Make it a claim, not a topic. "Virtual threads aren't faster"
  beats "About virtual threads".
- `why` — one line, for the human reviewing the plan. Not rendered.

## Hook writing

The hook is the whole ballgame. It is the only thing visible before audio starts.

- State a position: "Records replaced my POJOs."
- Or name the cost: "This annotation cost us 400ms."
- Never a label: "Java records", "Spring Boot tips".
- No em-dashes. Use a colon or a period.
- It renders in the brand accent above the video, so keep it under about 40 characters
  per line. libass wraps it, but three lines will crowd the frame.
