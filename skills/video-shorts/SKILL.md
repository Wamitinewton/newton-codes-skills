---
name: video-shorts
description: "Turn a long recording into short-form vertical clips — transcribes the video locally with faster-whisper, picks the 3-5 strongest self-contained moments, and renders 1080x1920 MP4s with burned-in captions, a brand hook line, and your signature. Ready for YouTube Shorts, TikTok, Instagram Reels, and LinkedIn. Use when asked to 'make shorts from this video', 'clip this recording', 'transcribe this video', 'cut shorts', 'find the best moments in this video', or 'turn this into reels'."
---

# Video Shorts Skill

Takes one long screencast and produces several vertical shorts from it. Transcription runs
entirely on this machine with `faster-whisper`, so no audio or video is ever uploaded and
no tokens are spent on it. The only thing that enters context is a text transcript.

The source frame is **never cropped**. A 16:9 IDE screencast is scaled to full width and
padded into a 9:16 canvas on the brand background, so no code is ever cut off.

`SKILL_DIR` = the directory containing this SKILL.md.

**Always load `SKILL_DIR/references/clip-selection.md` before choosing clips.** Picking the
moments is the only judgement in this skill; everything else is ffmpeg.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `video` | Yes | `~/Downloads/firstvideo.mp4` |
| `count` | No | how many clips to cut. Default: 3–5, whatever the video actually supports |
| `model` | No | `small` (default) · `base` (~2x faster, use when the audio is clean) |
| `outdir` | No | defaults to `<video's directory>/shorts/` |

Pick the default and proceed. Don't interrogate. If the video path is missing or not a
file, say so and stop.

---

## Layout

```
y=0     ┌─────────────┐  brand bg + hook line (accent)
y=560   ├─────────────┤
        │  1080x608   │  16:9 frame, fitted inside 1080x860
y=1168  ├─────────────┤
        │  CAPTIONS   │  burned in, white on brand bg
y=1920  └─────────────┘  signature bottom-right
```

Colours, fonts, and signature are read from `brand.json` (`./brand.json`, then
`~/.config/tech-animation/brand.json`).

### Legibility

A 1280-wide screencast scaled to a 1080-wide canvas **shrinks** the code to 0.84x. A 14px
IDE font ends up around 12px, then gets viewed on a phone. It is unreadable. Measured on
real material, not assumed.

So the frame is not cropped *by default*, but you should almost always pass a crop. See
Step 2.7. If the code is still small after cropping, say so. The durable fix is on the
recording side: bump the IDE font before hitting record.

---

## Step 1 — Transcribe

```bash
python3 SKILL_DIR/scripts/transcribe.py <video> --model small --outdir <outdir>
```

Writes `<stem>.srt` (for ffmpeg) and `<stem>.txt` (`[MM:SS] text` lines, for you).

This is the slow step: roughly **2.4x realtime** on CPU, so a 20-minute video takes about
8 minutes and a 2-hour recording about 45. Run it in the background and tell the user the
estimate up front. Never wait silently.

Read `<stem>.txt`, not the `.srt` — it is about 40% cheaper in tokens and carries the same
timestamps.

---

## Step 2 — Choose clips

Load `SKILL_DIR/references/clip-selection.md` and follow it. Write `clips.json` beside the
transcript.

Every clip must open and close on a complete sentence, stand alone without the surrounding
video, run 20–60 seconds, and carry exactly one idea. Produce 3–5. **Never pad to hit a
number** — if the video only has two good moments, cut two and say why.

Show the user the clip plan as a table before rendering. They may want to adjust boundaries.

---

## Step 2.5 — Proofread the chosen cues

**Captions are burned in. You cannot fix them after rendering.**

`transcribe.py` biases decoding toward Java vocabulary, which fixes proper nouns, but it
cannot fix terms whose spoken form is ambiguous. `javac` is pronounced "java see" and
transcribes as `Java C`. Observed on real material: `bullion` for `boolean`, `sis out` for
`sysout`, `Hello, I'll` for `HelloWorld`, `concut` for `concat`.

Before rendering, open `<stem>.srt`, find the cues inside your chosen spans, and fix the
technical terms. That is only 10–20 cues per clip. Leave the timestamps untouched. Do not
rewrite the speech, only correct what was misheard.

---

## Step 2.7 — Choose the crop

Sample a frame from inside the first clip and **look at it**:

```bash
ffmpeg -y -v error -ss <start> -i <video> -frames:v 1 -update 1 /tmp/probe.png
```

Read `/tmp/probe.png`. Find the smallest rectangle that still contains everything the clip
teaches: the editor text, and the terminal or output pane if the clip depends on it. Exclude
the project tree, empty gutters, and toolbars.

**Sample a frame near the clip's end too, not just its start.** IDE panes move mid-clip: a
terminal that grows when a command runs will shove the editor sideways, and a crop tuned to
the opening frame will then clip code. Take the union of the regions you need across both
frames, and add ~40px of slack on the right where comment text tends to run long.

Express it as ffmpeg's `w:h:x:y`. If the code and the terminal sit at opposite ends of the
frame, the crop has to span both; that is still a large win over the full frame.

Say what magnification the crop buys: `source_width / crop_width ÷ (1080 / source_width)`.
Below about 1.3x it is not worth it. Skip the crop only when the recording is already tight
on the code.

---

## Step 3 — Render

One invocation per clip:

```bash
bash SKILL_DIR/scripts/render-short.sh <video> <start> <end> <stem>.srt \
  <outdir>/<slug>.mp4 "<hook>" "<crop>"
```

`start`/`end` accept `MM:SS`, `HH:MM:SS`, or seconds. `crop` is optional (`w:h:x:y`). The
script rebases the captions to the clip's own timeline, wraps the hook inside its margins,
fits the frame so no crop aspect can collide with the caption band, and burns everything in.

Rendering is roughly realtime per clip, so five 40-second clips take about three minutes.

**Look at one rendered frame before declaring success.** Extract it, read it, and check the
code is legible, the captions are correct, and nothing important was cropped away.

---

## Step 4 — Report

Lead with the count, then a board. Pre-compute the totals.

```
3 shorts cut from firstvideo.mp4 (13m53s · 41 segments · 2,061 words)

  slug                          span         dur   size
  virtual-threads-are-not-faster  07:12–07:51   39s   4.1M
  records-killed-my-pojos         02:30–03:05   35s   3.8M
  this-annotation-cost-400ms      11:04–11:48   44s   4.6M

Next: preview them, then run /linkedin-post or /youtube-thumbnail on the strongest one
```

---

## Non-negotiables

- **Never crop the source frame.** These are code screencasts. Scale and pad, always.
- **Never upload the video or its audio.** Transcription is local. Only the transcript
  text ever enters context.
- Hook is **six words maximum**, a claim and not a topic, and carries **no em-dashes**.
- One brand accent (`colors.accent`) for the hook and signature. Captions stay white with a
  black outline so they survive any background.
- If the brand heading font is not installed, `render-short.sh` warns and falls back
  deliberately rather than letting libass silently substitute. Do not suppress that warning.
- Report the transcription time estimate **before** starting it, not after.
- Never commit the rendered files.

---

## Failure states

| Symptom | Cause | Fix |
|---|---|---|
| `No such video` | bad path | name the correct path |
| `0 segments — no speech detected` | video has no audio track, or it is silent | check with `ffplay <video>` |
| `No cues overlap X..Y` | clip bounds fall outside the transcript | re-read the transcript's timestamps |
| Captions absent from output | an SRT was passed to `subtitles=…:force_style` somewhere | use `make_captions.py` and the `ass` filter; `force_style` sizes are in the subtitle script's coordinate space, not pixels |
