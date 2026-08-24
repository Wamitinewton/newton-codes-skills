# Blueprint Walkthrough — Archetype Reference

The second animation archetype. Where the **lit flow** archetype (`design-system.md` +
`animation-patterns.md`) makes a short, dark, looping hero clip out of logo cards, the
**blueprint walkthrough** builds a full architecture diagram on a light page, one element
at a time, paced to narration.

Reach for it when the topic is a *pipeline with named stages* that a viewer needs to
follow end to end — RAG, an ETL chain, a request lifecycle, a deploy pipeline, an auth
handshake. Reach for the lit flow archetype instead when the topic is one idea that lands
in six seconds.

| | Lit flow | Blueprint walkthrough |
|---|---|---|
| Page | dark, radial glows | light, flat, no glow anywhere |
| Duration | 5–7s, loops | 12–20s, ends on a held final state |
| Clips | 6–10 | 25–35 |
| Vocabulary | `.node` cards + masked icons | geometric primitives + type, **no icons** |
| Connectors | curved bezier, travelling dots | orthogonal ortho-routes, drawn once |
| Emphasis | glow pulse | border + soft shadow on the final result |

---

## Palette

The archetype needs **light** brand tokens. If the global `brand.json` is dark, write a
scoped light variant into the project directory next to the composition — `brand.json` is
resolved from the working directory first, so a per-topic override just works.

| Token | Role | Reference value |
|---|---|---|
| `colors.bg` | page | `#F6F4F1` — warm paper, not white |
| `colors.surface1` | data box fill, legend fill | `#FFFFFF` |
| `colors.surface2` | inset panel | `#ECE7E1` |
| `colors.border` | legend hairline | `#DCD5CC` |
| `colors.accent` | every box outline, all solid utility boxes | `#2563eb` |
| `colors.textTitle` | headline, box labels | `#14121A` |
| `colors.textBody` | stereotype tags, legend rows | `#3A3540` |
| `colors.textMuted` | section label, phase words | `#847C8B` |

Two values are **not** brand tokens and are fixed by the archetype:

- **Connector ink** `#2A2630` — near-black. Connectors are structure, not accent; drawing
  them in the accent colour turns the frame into blue spaghetti.
- **Divider grey** `#BDB5AC` — the dashed phase separator only.

The accent does two jobs and only two: **outline** (data, `.term`, `.container`) and
**fill** (`.util`, `.cylinder`, `.plus`, `.prompt` shell). That fill/outline split *is* the
legend — solid accent means "a thing the framework does for you," outlined means "data
moving through." Say so in the legend box.

---

## Layout (1280×720)

The header compresses to a 90px band so the diagram gets the rest. This is the biggest
departure from the lit-flow layout — the headline is **30px, not 48px**.

```
┌──────────────────────────────────────────────────────────────────┐
│ ▬ SECTION LABEL   26,72   12px mono caps 0.16em muted            │
│ Headline          46,72   30px heading 600           ┌─legend──┐ │
│                                                      │1030,24  │ │
│  Offline  ┌─ Document Ingestion · ETL ─────────────┐ └206×80───┘ │
│   26,352  │ 104,100  1026×248                      │             │
│           └────────────────────────────────────────┘             │
│  ─ ─ ─ ─ ─ ─ divider  24,386  1232×2 ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─   │
│  Runtime  ┌─ Retrieval Augmented Generation · RAG ─┐             │
│   26,392  │ 104,404  1026×268                      │             │
│           └────────────────────────────────────────┘             │
│                                        </> handle  right 44,b 12 │
└──────────────────────────────────────────────────────────────────┘
```

- **Phase bands.** One `.container` per phase, stacked, separated by the dashed `.divider`.
  A single-phase topic uses one container and no divider.
- **Left gutter (x 0–104)** holds the `.phase-word` (`Offline` / `Runtime`) and any
  entry-point glyph (`.cloud`, `.term`). Containers start at x=104 to leave it clear.
- **Right overflow (x > 1130)** is where the terminal result sits — deliberately outside
  the container, so the last box reads as "leaves the system."
- **Container titles** go inside the band, top-left for an upper band, bottom-left for a
  lower one. Never centred.

---

## Primitives

No icons. Every element is a rectangle, an ellipse, or type. The full set:

### `.util` — solid accent box
A step the framework performs. `Reader`, `Transformer`, `Writer`, `Chat Model`.
```css
.util { position:absolute; background:#2563eb; border-radius:4px;
        display:flex; align-items:center; justify-content:center;
        font-size:13px; font-weight:600; color:#FFF; white-space:nowrap; }
```
Typical `128×56`. Always paired with a `<<Stereotype>>` sitting 24px above it.

### `.data` — outlined box holding glyphs
Data at rest between steps. `documents`, `chunks`, `query chunks`.
```css
.data { position:absolute; background:#FFF; border:1.4px solid #2563eb; border-radius:6px;
        display:flex; flex-direction:column; align-items:center; font-size:11px; color:#14121A; }
```
Contains a `.data-label` and a flex row/wrap of `.doc` glyphs. Count carries meaning —
3 documents in, 9 chunks out *shows* the split without a word of explanation.

### `.doc` — page glyph
A folded-corner page as an inline data-URI mask. Sizes: `26×32` full doc, `20×25` chunk,
`22×27` in-prompt. Give each group its own class (`.d1`, `.d2`, `.d3`) so GSAP can stagger
them independently.
```css
.doc { background-image:url("data:image/svg+xml,%3Csvg …%3E"); background-repeat:no-repeat;
       background-size:contain; background-position:center; flex-shrink:0; }
```

### `.term` — terminal box
Something entering or leaving the system. `Chat Request`, `Chat Response`, `User Query`.
White fill, 1.4px accent border, radius 4px, `11px`. Smaller and squarer than `.data`.

### `.stereo` — UML stereotype tag
`<<Read>>`, `<<Split>>`, `<<Write>>`, `<<Retrieve>>`, `<<Augment>>`, `<<Generate>>`.
```css
.stereo { position:absolute; font-size:11px; font-style:italic; color:#3A3540; white-space:nowrap; }
```
These are the load-bearing labels — they name the *verb* of each stage. Pick six or fewer
and make them the spine of the narration. Escape the angle brackets: `&lt;&lt;Read&gt;&gt;`.

### `.container` + `.container-title` + `.phase-word`
The phase band, its name, and the gutter word. Container is a bare 1.6px accent border with
`border-radius:10px` and **no fill** — it groups without competing.

### `.cylinder` — datastore
Inline SVG, solid accent fill, white label centred over it.
```html
<svg width="128" height="178" viewBox="0 0 128 178">
  <path d="M1 15v148a63 15 0 0 0 126 0V15z" fill="#2563eb"/>
  <ellipse cx="64" cy="15" rx="63" ry="14" fill="#2563eb" stroke="#FFF" stroke-width="1.5" stroke-opacity="0.5"/>
</svg>
```
The top ellipse gets a 50%-opacity white stroke — that hairline is the only thing that reads
as a lid against a solid fill.

### `.cloud` — external source
Inline SVG outline, white fill, 1.6px accent stroke, label inside. Lives in the left gutter.

### `.prompt` — composite box
An accent shell with a white `.prompt-inner`, holding a `.query-chip`, `.prompt-note` italic
lines, and `.doc` glyphs. Use it twice at different sizes to show a prompt *growing* —
`128×66` bare user query, then `214×208` after augmentation. The size change is the argument.

### `.plus` — join node
32px accent circle with a white `+`. Marks two flows merging.

### `.slots` — bucket array / slot table
For data-structure topics: hash tables, shards, partitions, ring buffers, cache lines. A
column of numbered cells with an index gutter.

```html
<div class="slots clip" id="slots" style="left:880px; top:250px; width:140px;" …>
  <div class="slot" id="slot-0"><span class="slot-idx">0</span><span class="slot-val">&mdash;</span></div>
  <div class="slot" id="slot-1"><span class="slot-idx">1</span><span class="slot-val">42 &rarr; "v"</span></div>
  …
</div>
<div class="slots-title clip" style="left:880px; top:228px;" …>table &middot; n = 8</div>
```

`.slot-val` starts at `opacity:0`, so an array reads as empty until the story fills a cell.
The whole array is **one clip** — reveal the cells with a stagger, then drive individual
slots by id:

```js
tl.from(".slot", { opacity: 0, x: 14, duration: 0.3, stagger: 0.05, ease: EASE }, 1.35);

// fill  — an entry lands here
tl.to("#slot-1",           { backgroundColor: "#2563eb", duration: 0.35, ease: EASE }, 5.62);
tl.to("#slot-1 .slot-val", { opacity: 1, color: "#FFFFFF", fontWeight: 600, duration: 0.35 }, 5.62);
tl.to("#slot-1 .slot-idx", { color: "rgba(255,255,255,0.8)",
                             borderRightColor: "rgba(255,255,255,0.4)", duration: 0.35 }, 5.62);

// probe — a lookup lands here and finds nothing
tl.to("#slot-6", { boxShadow: "0 0 0 2px #2563eb", duration: 0.3, ease: EASE }, 11.85);
```

Recolour the `.slot-idx` along with the fill — leaving a muted index number on a solid
accent cell is the one thing that makes a filled slot look broken rather than full.

Sizing that works: 8 cells × 24px + 2px gaps = 206px tall, 140px wide. Straddle the divider
with it (`top:250` against a divider at 386) so **one array serves both phases** — the put
lands in a high cell, the get probes a low one, and the geometry does the teaching.

### `.legend`
Top-right, `206×80`, white fill, 1.4px `border` hairline (not accent), radius 8px. Three
rows: an arrow SVG for "Data flow", an outlined swatch for "Data", a filled swatch for the
framework's name.

> **Name legend modifiers carefully.** `.legend-swatch.sw-data` — *not* `.legend-swatch.data`.
> `.data` is `position:absolute` in this stylesheet and will rip the swatch out of its row.

---

## Connectors

Orthogonal routes only — `H`/`V` segments in the path `d`, no beziers. Route around boxes
rather than through them, and let long returns run in the empty gutter between phase bands.

```html
<path class="conn" id="a6" d="M 816,236 H 870 V 326 H 500 V 330"/>
```

All shared attributes are applied in JS at load, so the markup stays readable:

```js
document.querySelectorAll("path.conn").forEach(p => {
  const len = p.getTotalLength();
  p.setAttribute("stroke", "#2A2630");
  p.setAttribute("stroke-width", "1.6");
  p.setAttribute("fill", "none");
  p.setAttribute("marker-end", "none");
  p.style.strokeDasharray  = len;
  p.style.strokeDashoffset = len;
});
```

Measuring each path's own length with `getTotalLength()` is what makes an orthogonal route
draw **in the direction it was written** — a single shared dasharray constant leaves long
routes half-drawn and short ones snapping.

### The two helpers

```js
const EASE = "power2.out";

const draw = (id, at, dur) => {
  tl.set(id, { opacity: 1 }, at);
  tl.to(id, { strokeDashoffset: 0, duration: dur, ease: "power2.inOut" }, at);
  tl.set(id, { attr: { "marker-end": "url(#tip)" }, immediateRender: false }, at + dur * 0.86);
};

const pop = (id, at, dur) => {
  tl.from(id, { opacity: 0, y: 12, scale: 0.94, transformOrigin: "center center",
                duration: dur, ease: EASE }, at);
};
```

**`draw` attaches the arrowhead at 86% of the way through, not at the start.** SVG markers
ignore `stroke-dasharray` — set `marker-end` up front and the arrowhead sits at the
destination while its line is still crawling toward it. `immediateRender: false` is required
or GSAP evaluates the `set` at build time and the marker appears from frame 0.

Nearly the whole timeline is these two calls alternating: `pop` a box, `draw` the connector
leaving it, `pop` the next box.

---

## Pacing

Total 12–20s. Unlike the lit-flow archetype this does **not** loop — it ends held on the
final state, so the last beat needs 2–3s of air after it lands.

Rhythm that works, per stage: `stereo` → +0.08s `util` → +0.35s connector → +0.15s next box.
Roughly **0.75–0.9s per stage**, with a longer pause at a phase boundary (the RAG cut gives
the divider a full second of its own before the second band builds).

Motion durations stay short even though the timeline is long — `0.3s` labels, `0.4s` boxes,
`0.2–0.3s` short connectors, `0.55–0.9s` for a long ortho return. A 16s animation is 16
seconds of *waiting*, not 16 seconds of slow motion.

Every clip's `data-duration` runs from its own `data-start` to the composition end, so
nothing ever disappears. The diagram is cumulative — that is the whole point of the
archetype.

### Ending

Land the final `.term` and then ring it:
```js
tl.to("#chat-response", { borderColor: "#2563eb",
      boxShadow: "0 0 0 1.5px #2563eb, 0 6px 22px rgba(240,25,106,0.22)", duration: 0.4 }, 13.8);
tl.to("#chat-response", { boxShadow: "0 0 0 1.5px #2563eb, 0 4px 14px rgba(240,25,106,0.14)",
      duration: 0.5, ease: "power2.inOut" }, 14.7);
tl.set("#chat-response", { boxShadow: "0 0 0 1.5px #2563eb, 0 4px 14px rgba(240,25,106,0.14)" }, 16.5);
```
The trailing `tl.set` at the composition end pins the final frame — without it the renderer
can stop on an interpolated shadow.

---

## Gotchas

- **Draw order is occlusion order.** There is no z-index in play; later elements paint over
  earlier ones. The RAG divider is declared *before* the cylinder so the cylinder sits on
  top of the dashed line instead of being cut by it. Put anything that should occlude a
  line after that line in the document.
- **Class-name collisions bite hard** because almost every primitive is `position:absolute`.
  Prefix modifier classes (`sw-data`, not `data`).
- **Track indices climb past 30.** Every box, tag, title and gutter word is its own clip with
  its own `data-track-index`. They are all visible simultaneously by the end, so every single
  one must be unique. Number them in document order and keep a comment per track.
- **The connector `<svg>` is not a clip.** Individual paths are revealed by `draw()` setting
  `opacity:1`; `.conn { opacity: 0 }` in CSS hides them until then. Don't give the SVG
  wrapper clip attributes.
- **Escape stereotype brackets.** Raw `<<Read>>` in markup is parsed as a tag.
- **A zero-length final path segment leaves the arrowhead unoriented.** `d="… V 288 H 1024"`
  when the pen is already at x=1024 draws nothing, and the marker inherits the *previous*
  segment's direction — so a callout meant to point left at a box points down instead. Give
  the last segment real length in the direction the arrow should face.
- **30px headline, not 48px.** At 48px a two-clause headline collides with the legend box.
