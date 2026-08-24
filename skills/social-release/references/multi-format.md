# Multi-Format Cuts

How to get one idea into 16:9, 1:1 and 9:16 without any of them being an afterthought.

The rule underneath all of this: **a cut in the wrong aspect ratio is a legibility problem, not
a cropping problem.** Padding a 1:1 into a 9:16 slot renders it at ~56% width, so 22px body text
becomes 12px. Author the cut.

---

## The three cuts

| | 16:9 | 1:1 | 9:16 |
|---|---|---|---|
| Canvas | 1280×720 | 1080×1080 | 1080×1920 |
| Platform | LinkedIn, X | IG feed carousel | TikTok, Reels, Stories |
| Reading distance | desktop | phone | phone, thumb-scrolling |
| Density it tolerates | high | medium | low, but tall |
| Flow direction | left → right | top → bottom | top → bottom |

**The landscape cut is not the master.** A 16:9 diagram laid out as horizontal chains has to be
*re-authored* vertically, not scaled. The chain that reads left-to-right across 1280px becomes a
vertical ladder in the square and vertical cuts — and that ladder is usually a better teaching
object anyway, because its *length* becomes part of the argument.

---

## Type sizing

A full-bleed post gets roughly **390pt of logical width** on a phone. Source px map to points at
`px × 390 / canvas_width`:

| Source px (1080 canvas) | On a phone | Verdict |
|---|---|---|
| 10px | 3.6pt | invisible |
| 16px | 5.8pt | decoration |
| **22px** | **7.9pt** | **floor** |
| 26px | 9.4pt | comfortable |
| 30px | 10.8pt | primary label |
| 48px+ | 17pt+ | headline |

In a 1280-wide canvas the same text is smaller again — but 16:9 is a desktop format, so the
floor there is looser. Never carry 16:9 sizing into a phone cut.

Rough starting scale from a 720p landscape original:

| Element | 16:9 | 1:1 | 9:16 |
|---|---|---|---|
| Headline | 30px | 48px | 56px |
| Section label | 12px | 20px | 22px |
| Box label | 13px | 26px | 30px |
| Body / list row | 10–11px | 22px | 26px |
| Annotation | 10px | 22px | 24px |

---

## TikTok safe area

TikTok's chrome is asymmetric and it covers real content:

```
┌────────────────────────┐  ← top ~130px  account chrome
│                        │
│     content lives      │  ┐
│     here               │  │ right ~180px (y 900–1700)
│                        │  ┘ action button rail
│                        │
│  caption · handle · ♪  │  ← bottom ~400px
└────────────────────────┘
```

So a 9:16 cut:

- keeps content within **y 180–1500, x 60–900**
- centres its spine on **x ≈ 500, not 540** — the right rail is buttons
- puts side annotations on the **left**
- keeps the signature bottom-right per brand, but lifted (`bottom: 190px`) so buttons miss it

IG Reels is more forgiving but close enough to share one cut.

---

## Vertical layout

Vertical is the easiest of the three once the chain is a ladder:

- One column, connectors as short vertical segments between boxes
- Stereotype tags / annotations in the **left gutter**, right-anchored so they can never grow
  into the box: `style="right:845px"`, never `left:` plus a guessed text width
- Give arrowheads **≥10px clearance** before the next box. Markers scale with `stroke-width`,
  so a 3px stroke makes an 8-unit marker 24px long and it will overlap a border that looked
  clear in the maths
- Budget vertical space *before* placing anything: elements + connectors + header + signature.
  Nine elements at 88px with 30px gaps overruns 1920 once the header and safe area are counted

---

## Gotchas that cost real time

**Flex containers split raw text from `<span>`.** In a `display:flex` box, bare text and an
inline element become **two flex items** and sit side by side — no `<br>` can stack them. Wrap
the whole contents in a single `<div>`:

```html
<!-- renders side by side -->
<div class="term">Poor / Incomplete Answer<br><span class="sub">inaccurate</span></div>

<!-- renders stacked -->
<div class="term"><div>Poor / Incomplete Answer<br><span class="sub">inaccurate</span></div></div>
```

**Measure, don't estimate, when positioning by `left`.** Italic and letter-spacing make mono text
wider than `chars × 0.6 × size`. Anchor to the edge you care about with `right:` instead.

**Widen boxes before shrinking type.** A two-line label that wraps to three ragged lines is a
width problem; dropping the font size to fix it costs legibility you can't afford on a phone.

**Re-check the square after every layout change.** It has the least slack of the three.

---

## Verifying

Lint, render, then *look at it at phone size* — in that order, no skipping:

```bash
npx --yes hyperframes lint <dir>
npx --yes hyperframes render <dir> --output <name>.mp4 --fps 30 --quality high
bash SKILL_DIR/scripts/phone-test.sh <name>.mp4
```

`render.sh` from the tech-animation skill assumes a 1280×720 source and pillarboxes to square —
**do not use it for a natively-square or vertical composition.** Call `hyperframes render`
directly, and build any GIF with a two-pass palette at the composition's own width.

Check a mid-build frame as well as the final one. The final frame is the densest, but a
mid-build frame is where a connector drawn to the wrong coordinate shows up.
