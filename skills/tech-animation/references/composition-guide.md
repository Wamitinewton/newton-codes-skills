# Composition Guide — HyperFrames HTML Structure

## Project layout

```
<outputDir>/<Topic>/
├── index.html        ← the composition (1280×720, self-contained)
└── renders/          ← created by render.sh
```

## Root element (CRITICAL — must be exact)

The composition must have a **wrapper `<div>`** (not `<body>`) with all four attributes:

```html
<div id="composition"
     data-composition-id="my-topic-slug"
     data-width="1280"
     data-height="720"
     data-start="0">
  <!-- all clips go inside here -->
</div>
```

- `data-composition-id` must be a stable kebab-case slug (e.g. `"how-kafka-works"`)
- `data-width` / `data-height` are numeric strings, not CSS — `"1280"` not `"1280px"`
- `data-start="0"` is required even though it's zero — lint fails without it

## Timeline registration

```js
const tl = gsap.timeline({ paused: true });
window.__timelines = window.__timelines || {};
window.__timelines["my-topic-slug"] = tl;  // must match data-composition-id
```

**Never** use `"root"` or `"main"` as the key — the key must exactly match `data-composition-id`.

## Fonts

Use the Google Fonts `<link>` tag — do **not** hardcode `fonts.gstatic.com` woff2 URLs (they 404 as versions change):

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;600;700&family=JetBrains+Mono:wght@400;500;700&display=swap" rel="stylesheet">
```

In CSS and inline styles, use **literal font names** — never `var(--font-mono)` or any CSS variable:
```css
font-family: "JetBrains Mono", monospace;   /* ✓ */
font-family: var(--font-mono);              /* ✗ lint error: font_family_without_font_face */
```

## Full HTML skeleton

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>How X Works — @newton_codes</title>

  <!-- Fonts — use link tag, NOT hardcoded woff2 URLs -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;600;700&family=JetBrains+Mono:wght@400;500;700&display=swap" rel="stylesheet">

  <!-- GSAP -->
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.12/dist/gsap.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.12/dist/MotionPathPlugin.min.js"></script>

  <style>
    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

    :root {
      --bg:            #07090F;
      --surface-1:     #0F1119;
      --surface-2:     #1A1F2B;
      --border:        #232A3A;
      --magenta:       #3B82F6;
      --magenta-light: #60A5FA;
      --magenta-24:    rgba(255,45,135,0.24);
      --text-title:    #FFFFFF;
      --text-body:     #E6E6E6;
      --text-muted:    #6B7A99;
    }

    html, body { margin: 0; padding: 0; }

    /* ── Canvas — set on #composition div, not body. Lit with soft accent glows. ── */
    #composition {
      width: 1280px; height: 720px;
      overflow: hidden;
      position: relative;
      font-family: "JetBrains Mono", monospace;  /* literal name, not var() */
      background:
        radial-gradient(720px 520px at 78% 16%, rgba(240,25,106,0.10), transparent 60%),
        radial-gradient(620px 520px at 10% 92%, rgba(109,179,63,0.06), transparent 60%),
        #12121f;
    }

    /* ── Section label (top-left) ── */
    .section-label {
      position: absolute; top: 48px; left: 72px;
      display: flex; align-items: center; gap: 12px;
      font-family: "JetBrains Mono", monospace;
      font-size: 13px; font-weight: 500;
      color: #6B7A99; text-transform: uppercase; letter-spacing: 0.16em;
    }
    .tick { width: 24px; height: 3px; background: #3B82F6; display: inline-block; flex-shrink: 0; }

    /* ── Headline ── */
    h1 {
      position: absolute; top: 88px; left: 72px;
      font-family: "Bricolage Grotesque", sans-serif;
      font-weight: 600; font-size: 48px;
      letter-spacing: -0.02em; color: #FFFFFF; line-height: 1.1;
    }

    /* ── Tech icons ──
       Inline ONLY the icons this scene uses (self-contained composition):
         bash scripts/icon-css.sh rabbitmq server inbox app-window
       Paste its output here. It defines .ic (base) + .ic-<slug> masks.
       Recolour with background-color; light it with filter: drop-shadow(...). */

    /* ── Node (lit card) ── */
    .node {
      position: absolute;
      display: flex; flex-direction: column; align-items: center; gap: 12px;
      width: 156px; padding: 22px 16px;
      border-radius: 18px;
      background-color: #181830;
      background-image: linear-gradient(160deg, rgba(255,255,255,0.05), transparent 60%);
      border: 1px solid #2e2e4a;
      box-shadow: 0 14px 34px -14px rgba(0,0,0,0.7), inset 0 1px 0 rgba(255,255,255,0.05);
    }
    .node .ic   { width: 52px; height: 52px; background-color: #E6E6E6; filter: drop-shadow(0 0 10px rgba(230,230,230,0.22)); }
    .node .name { font-family: "JetBrains Mono", monospace; font-size: 15px; color: #E6E6E6; white-space: nowrap; }
    .node .sub  { font-family: "JetBrains Mono", monospace; font-size: 11px; color: #6B7A99; text-transform: uppercase; letter-spacing: 0.04em; }

    /* Node states — carry meaning through colour */
    .node.hub {                                   /* the focal element (bus / exchange / service) */
      width: 186px; padding: 26px 18px; border-color: #2563eb;
      box-shadow: 0 0 0 1px #2563eb, 0 0 46px rgba(240,25,135,0.38), 0 16px 40px -12px #000;
    }
    .node.hub .ic { width: 64px; height: 64px; background-color: #60a5fa; filter: drop-shadow(0 0 16px rgba(240,25,106,0.7)); }
    .node.ok  {                                   /* success / matched path */
      border-color: #6DB33F;
      box-shadow: 0 0 0 1px rgba(109,179,63,0.6), 0 0 30px rgba(109,179,63,0.22), 0 14px 34px -14px #000;
    }
    .node.ok  .ic { background-color: #8fd15f; filter: drop-shadow(0 0 10px rgba(109,179,63,0.5)); }
    .node.off { opacity: 0.5; }                   /* dropped / inactive */
    .node.off .ic { background-color: #6B7A99; filter: none; }

    /* ── Flow labels ── */
    .keychip {          /* a routing key / payload chip sitting on a connector */
      position: absolute; font-family: "JetBrains Mono", monospace; font-size: 13px;
      color: #dbeafe; background: rgba(240,25,106,0.14);
      border: 1px solid rgba(240,25,106,0.5); padding: 6px 12px; border-radius: 8px; white-space: nowrap;
    }
    .callout {          /* short explainer, paired with an SVG curved arrow (see animation-patterns) */
      position: absolute; font-family: "Bricolage Grotesque", sans-serif; font-weight: 500;
      font-size: 20px; line-height: 1.25; color: #E6E6E6; max-width: 260px;
    }
    .callout b { color: #2563eb; font-weight: 700; }
    .legend { position: absolute; left: 72px; bottom: 40px; display: flex; gap: 26px; font-size: 13px; color: #6B7A99; }
    .legend b { color: #E6E6E6; }

    /* ── Signature (always bottom-right) ── */
    .sig {
      position: absolute; right: 48px; bottom: 36px;
      font-family: "JetBrains Mono", monospace; font-weight: 600; font-size: 19px;
      color: #E6E6E6;
    }
    .sig b { color: #3B82F6; }
  </style>
</head>
<body>

<!-- ══ ROOT — data-composition-id + data-width + data-height + data-start="0" required ══ -->
<div id="composition"
     data-composition-id="how-x-works"
     data-width="1280"
     data-height="720"
     data-start="0">

  <!-- Track 0 — section label -->
  <div class="section-label clip" data-start="0" data-duration="5.5" data-track-index="0">
    <span class="tick"></span>HOW X WORKS
  </div>

  <!-- Track 1 — headline -->
  <h1 class="clip" data-start="0.15" data-duration="5.35" data-track-index="1">
    Your headline here
  </h1>

  <!-- Track 2 — signature -->
  <div class="sig clip" data-start="0" data-duration="5.5" data-track-index="2">
    <b>&lt;/&gt;</b>&nbsp;newton_codes
  </div>

  <!-- Nodes, cards, etc. — each needs its own unique data-track-index -->
  <!-- Track 3: first node -->
  <!-- Track 4: second node -->
  <!-- Track 5: bus/queue card -->
  <!-- ... -->

  <!-- SVG LAYER: connectors + packets — no clip attributes needed on the SVG itself -->
  <svg style="position:absolute;top:0;left:0;width:1280px;height:720px;pointer-events:none;overflow:visible">
    <defs>
      <marker id="arrow" markerWidth="8" markerHeight="6" refX="7" refY="3" orient="auto">
        <polygon points="0 0,8 3,0 6" fill="#3B82F6"/>
      </marker>
      <filter id="glow" x="-100%" y="-100%" width="300%" height="300%">
        <feGaussianBlur stdDeviation="2.5" result="blur"/>
        <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
      </filter>
    </defs>
    <!-- Paths: stroke-dasharray="<length>" stroke-dashoffset="<length>" — animate to 0 -->
    <!-- Packets: opacity="0", animated via MotionPathPlugin -->
  </svg>

</div><!-- /composition -->

<script>
  gsap.registerPlugin(MotionPathPlugin);

  const tl = gsap.timeline({ paused: true });
  window.__timelines = window.__timelines || {};
  window.__timelines["how-x-works"] = tl;  // must match data-composition-id exactly

  const B1 = 0;     // label + headline + sig
  const B2 = 0.8;   // nodes enter
  const B3 = 1.4;   // connectors draw
  const B4 = 2.0;   // packets flow
  const B5 = 3.2;   // highlights / counters
  const END = 5.5;

  tl.from(".section-label", { opacity: 0, x: -16, duration: 0.4, ease: "power2.out" }, B1);
  tl.from("h1",              { opacity: 0, y: 18,  duration: 0.5, ease: "power2.out" }, B1 + 0.15);
  tl.from(".sig",            { opacity: 0,          duration: 0.3, ease: "power2.out" }, B1 + 0.1);
</script>
</body>
</html>
```

## Rules for clip attributes

- Every element that animates **in** needs `class="clip"` + `data-start` + `data-duration` + `data-track-index`
- **Track indices must be unique per concurrently-visible element.** Two clips on the same track whose time ranges overlap → lint error. Use track 0, 1, 2, 3... incrementally — one track per visible element.
- `data-start` = the GSAP timeline time when this element first becomes visible
- `data-duration` = how long it stays visible (usually to composition end)
- Elements that need GSAP animation but whose children change within them: make the PARENT the clip; animate children inside with GSAP (not as separate clips)

## Common mistakes

- ✗ Same `data-track-index` on two clips that overlap in time → `overlapping_clips_same_track` error
- ✗ `font-family: var(--font-mono)` → `font_family_without_font_face` error; use literal names
- ✗ `window.__timelines = { main: tl }` → `timeline_id_mismatch`; key must match `data-composition-id`
- ✗ Missing `data-start="0"` on root div → `root_composition_missing_data_start`
- ✗ Missing `data-composition-id` / `data-width` / `data-height` on root → lint errors
- ✗ Hardcoded `fonts.gstatic.com` woff2 URLs → they 404 as versions roll; use Google Fonts link tag
- ✗ `repeat: -1` or `yoyo` → HyperFrames can't scrub infinite timelines
- ✗ Animating `display` → use `opacity` + `visibility`
