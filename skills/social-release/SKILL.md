---
name: social-release
description: "End-to-end pipeline from a finished animation to a post loaded in the composer: works out which aspect ratios each platform needs, checks every cut is legible at phone size, optionally muxes a voiceover or licensed track, writes per-platform captions, assembles a dated release folder with a posting checklist, and drives the Instagram upload in the browser up to (never past) the Share button. Triggers on: 'post this', 'publish this', 'stage for instagram', 'put this on tiktok', 'social release', 'prep for posting', 'captions for', 'ready this for socials', 'add voiceover to', 'make a vertical cut', 'is this readable on a phone'."
---

# Social Release Skill

Takes rendered assets and walks them all the way to a staged post. It does not publish — the
last click is always the user's.

`SKILL_DIR` = directory containing this SKILL.md file.

**Load the reference for the phase you're in.** They carry the details that make each step
work, and most of them were learned by getting it wrong first:

| Phase | Reference |
|---|---|
| Which cuts to author, and how | `references/multi-format.md` |
| Platform limits, safe areas, caption rules | `references/platform-specs.md` |
| Driving the Instagram composer | `references/posting-walkthrough.md` |

---

## Workflow

### Step 0 — Load brand config

`./brand.json`, else `~/.config/tech-animation/brand.json`. Read `handle` — captions sign off
with it and the checklist references it.

### Step 1 — Inventory the cuts

```bash
bash SKILL_DIR/scripts/formats.sh <dir-or-files...>
```

Classifies every asset by **probed dimensions**, not filename, and reports which platform slots
are filled and which are empty.

A missing slot is authored, never padded. Padding a 1:1 into a 9:16 slot shrinks the content to
~56% and takes body text below the readable floor — read `references/multi-format.md` before
writing the new composition.

### Step 2 — Phone-test every cut · **this is a gate**

```bash
bash SKILL_DIR/scripts/phone-test.sh <video.mp4> [timestamp]
```

Renders the frame at the ~390pt a phone actually gives a full-bleed post, and prints the
source-px → phone-pt table.

**Body text must be ≥ 22px in a 1080-wide canvas** (≈7.9pt). Below that it is decoration.

Open the PNG and *look at it*. The number is necessary, not sufficient — this check has caught
overlapping boxes, text clipped out of its container, and a whole layout that was fine on a
desktop and mush on a phone. **Do not stage a cut that fails. Fix the composition.**

### Step 3 — Audio *(optional, default silent)*

Silent is the default and is usually right:

- IG feed carousels autoplay **muted**; audio there is a bonus for the few who tap sound on.
- Adding a sound in-app on IG/TikTok is licensed for on-platform use and helps reach.
- A track burned into an uploaded file is the user's licensing exposure.

Mux only a **voiceover** (their own audio, no licence question) or a track they have explicitly
named and licensed:

```bash
bash SKILL_DIR/scripts/mux-audio.sh <video.mp4> <audio> <out.mp4> [gain_dB]
```

- `0` for voiceover · `-14` to `-12` for a music bed · duck a bed under a VO by muxing the VO
  first, then the music
- Video is stream-copied, so re-muxing costs nothing in quality
- Trim to the section you want *before* muxing; the script has no offset flag. Profile the
  track first rather than guessing which seconds are worth using:
  ```bash
  for t in 0 15 30 45 60 75 90; do
    ffmpeg -hide_banner -ss $t -t 12 -i track.wav -af volumedetect -f null - 2>&1 \
      | grep mean_volume
  done
  ```
  A sparse intro reads as dead air in a 10-second clip.
- Duck 3 dB below any track mastered to 0 dBFS — AAC overshoots on full-scale material and
  clips on playback.

**Never source or generate a track.** If none is named, ship silent and say so. Synthesised
tones are not a substitute for music; offer them only as an explicitly-labelled stopgap.

**If a track carries an attribution requirement, the credit line is not optional** and applies
on every platform the cut is posted to — put it in each caption, not just the first one.

**You cannot hear the output.** Levels and structure are verifiable; whether it *sounds* right
is not. Always tell the user to play it before posting.

### Step 4 — Write the captions

One per platform, as `caption-<platform>.txt` in the release folder. They are not
interchangeable — see `references/platform-specs.md` for the per-platform rules.

**Keep captions ASCII if they will be typed into a browser.** The `computer` `type` action drops
non-ASCII silently — an em dash vanishes and the sentence closes up with no error. Use `:` or
`-` rather than `—`, straight quotes rather than curly.

### Step 5 — Stage the release folder

```bash
bash SKILL_DIR/scripts/stage.sh <release-slug> <asset> [<asset> ...]
```

```
releases/YYYY-MM-DD-<slug>/
├── instagram/carousel/   1:1 cuts        ├── linkedin/   16:9
├── instagram/reels/      9:16 cuts       ├── x/          16:9 + GIF
├── tiktok/               9:16 cuts       └── CHECKLIST.md
```

Sorted by probed aspect ratio. Dated, and never overwritten — re-running makes a new folder.

### Step 6 — Write the checklist

`CHECKLIST.md` is what the user actually works from. Per platform: which file, which caption,
whether to add in-app audio, and what still needs a human — the sound choice, posting times,
carousel order. Name the decisions rather than pretending they're settled.

### Step 7 — Post

Read `references/posting-walkthrough.md` first. It has the click path and the failure modes.

**Stop at Share.** Load the media, set the cover frame, paste the caption, surface anything
still toggled — then hand over. Publishing is outward-facing and irreversible; the user clicks
it, every time, even when they said "post it".

---

## Non-negotiables

- **Never pad one aspect ratio into another.** Author the cut or report the gap.
- **Never stage a cut that fails the phone test.** Fix the composition instead.
- **Never source, generate, or rip a track the user has not licensed.** Silent is the default.
- **Never drop a required attribution** while that track is embedded in the file.
- **Never click Share, Post, or Publish.**
- One caption per platform. Never the same text pasted four times.
- Read form fields back after typing them. The tool reports what it *sent*, not what landed.
