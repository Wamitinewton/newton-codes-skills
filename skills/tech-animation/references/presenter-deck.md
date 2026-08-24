# Presenter Deck — reusable step-through deck

A self-contained HTML deck you click through live (screen-share or fullscreen)
to narrate an animation beat-by-beat, then land the takeaway/code. Built from
`templates/presenter-deck.html`. Lives **next to** the animation's `.gif`/`.mp4`
in the same output folder and references them by relative path.

Deliver it as `<slug>-slides.html` when the user wants to *present* the animation
(teaching live, on a call, recording a walkthrough) rather than just post the GIF.

---

## The model

The deck is an array of slides. Each slide declares:
- `labels[]` — one short label per step (drives the step pips + caption)
- `apply(sub)` — called with the current 0-based step; does the visual work

The engine is generic — **you only edit `SLIDES[]` and the two `apply` fns.**
`next()`/`prev()` walk steps inside a slide, then roll into the next slide.
`labels.length` is the step count. Nav: `→`/Space/click-right = next,
`←`/click-left = prev, click a pip to jump, click a bottom dot to change slide,
`F` = fullscreen.

```js
const SLIDES = [
  { el:slide1, stepsEl:steps1, labels:["…","…","…"], apply:applyAnim },
  { el:slide2, stepsEl:steps2, labels:["…","…","…"], apply:applyReveal },
];
```

---

## Recipe A — embedded composition, one beat per click

Turns the GSAP composition into a click-stepped build (nothing plays all at once).

1. Paste the composition's **body markup** (the `#composition` clips + SVG layer)
   into the `#composition` container on slide 1.
2. Paste the composition's **`<style>` rules** into the "#composition scoped CSS"
   block — **prefix every selector with `#composition `** (e.g. `#composition h1`,
   `#composition .node`). This is mandatory: unscoped `h1`/`.sig`/`.node` rules
   would bleed onto other slides.
3. Paste the composition's **timeline script** (the `tl.from/tl.to` beats) into the
   composition `<script>`, and **scope each class selector with `C`** —
   `tl.from(C+".node", …)` where `const C = "#composition "`. Leave `#id` selectors
   (SVG paths, packets) as-is. Keep the timeline `paused:true`.
4. Fill `STOPS[]` with the timeline times (seconds) to stop at — one per step.
   `applyAnim(sub)` does `seek(STOPS[sub])`, which `tl.tweenTo`s the playhead there
   (plays forward, or reverses when going back). Pick stops at the *end* of each beat.

The composition is 1280×720 = the slide size, so it sits full-bleed on the `cover`
slide; its own baked-in title + signature act as the slide chrome.

> Why inline and not `<iframe src="index.html">`? Opened over `file://`, browsers
> give each file an opaque origin and block parent→frame timeline access. Inlining
> (scoped) is the only reliable local option.

## Recipe B — progressive reveal, one block per click

For a code slide, bullet list, or any "build it up" slide.

- Wrap each reveal chunk in `<span class="blk pending" data-b="N">`. `pending` =
  invisible but space reserved (no layout jump); revealed when `sub >= N`.
- Highlight the current fix line with `<span class="row-fix">`; mark a struck-out
  "before" line with `<span class="row-x">`.
- Optional side rail: `.aside .step` chips (`hidden` → `on` → `dim` as steps pass)
  and a `.takeaway` shown on the last step. `applyReveal(sub)` handles all of this.

---

## Non-negotiables (same brand rules as the animation)

- Solid `brand.colors.bg`, single `brand.colors.accent`; state colour only.
- Signature bottom-right; `{{brand.fonts.heading}}` headings, `{{brand.fonts.mono}}` body.
- Keep it next to the render it references — relative `src`, one folder per animation.
- Verify by driving it headless (Chrome + `ArrowRight`) and screenshotting each step;
  fix overflow before calling it done.
