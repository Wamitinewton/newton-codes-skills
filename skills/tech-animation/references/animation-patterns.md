# Animation Patterns — GSAP Recipes (Lit Flow Archetype)

> Scope: the **lit flow** archetype. The **blueprint walkthrough** archetype has its own
> two-helper timeline vocabulary (`draw` / `pop`) — see `blueprint-walkthrough.md`.
> Its 12–20s pacing and non-looping ending replace the 4-beat 6s skeleton below.

All patterns use the single paused main timeline: `const tl = gsap.timeline({ paused: true })`.
Register plugins at top: `gsap.registerPlugin(MotionPathPlugin, DrawSVGPlugin)`.
GSAP CDN: `https://cdn.jsdelivr.net/npm/gsap@3.12/dist/gsap.min.js`
MotionPath: `https://cdn.jsdelivr.net/npm/gsap@3.12/dist/MotionPathPlugin.min.js`

---

## 1. Node entrance (stagger slide-up + fade)

Use for logo nodes appearing at the start of a scene.

```js
// HTML: <div class="node clip" data-start="0.3" data-duration="0.5" data-track-index="0">
tl.from(".node", {
  opacity: 0, y: 24, scale: 0.9,
  duration: 0.5, stagger: 0.12,
  ease: "cubic-bezier(0.22,1,0.36,1)"
}, 0.3);
```

---

## 2. SVG connector draw-in (stroke-dashoffset)

Connectors draw from left to right along an SVG path. Most visually impactful pattern.

```html
<!-- SVG connector — set stroke-dasharray to path length -->
<svg class="connector clip" data-start="1.0" data-duration="0.6" data-track-index="0"
     style="position:absolute;top:0;left:0;width:100%;height:100%;pointer-events:none;overflow:visible">
  <defs>
    <marker id="arrowhead" markerWidth="8" markerHeight="6" refX="8" refY="3" orient="auto">
      <polygon points="0 0, 8 3, 0 6" fill="#3B82F6"/>
    </marker>
  </defs>
  <path id="conn-1" d="M 200,360 C 320,360 360,240 480,240"
        stroke="#3B82F6" stroke-width="2" fill="none"
        marker-end="url(#arrowhead)"
        stroke-dasharray="300" stroke-dashoffset="300"
        filter="url(#glow)"/>
  <filter id="glow">
    <feGaussianBlur stdDeviation="3" result="blur"/>
    <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
  </filter>
</svg>
```

```js
// Animate draw-in
tl.to("#conn-1", {
  strokeDashoffset: 0,
  duration: 0.6,
  ease: "power2.inOut"
}, 1.0);
```

---

## 3. Packet travel along connector path

Small colored squares/circles travel along SVG connector paths — like the Kafka message blocks. Most engaging animation for "data flow" concepts.

```html
<!-- Packet that travels along the same path -->
<svg style="position:absolute;top:0;left:0;width:100%;height:100%;pointer-events:none;overflow:visible">
  <defs>
    <path id="travel-path" d="M 200,360 C 320,360 360,240 480,240"/>
  </defs>
  <rect class="packet clip" data-start="1.8" data-duration="0.8" data-track-index="1"
        id="pkt-1" width="14" height="14" rx="3" fill="#3B82F6"
        style="opacity:0"/>
</svg>
```

```js
// Packet travels along path
tl.set("#pkt-1", { opacity: 1 }, 1.8);
tl.to("#pkt-1", {
  motionPath: {
    path: "#travel-path",
    align: "#travel-path",
    alignOrigin: [0.5, 0.5],
    autoRotate: false
  },
  duration: 0.8,
  ease: "power1.inOut"
}, 1.8);
tl.set("#pkt-1", { opacity: 0 }, 2.6);

// Multiple packets with stagger (repeat the pattern at offsets)
// pkt-2 starts at 2.2, pkt-3 at 2.6, etc.
```

---

## 4. Glow pulse on active node

The focal element pulses with magenta glow to draw attention.

```js
// HTML: <div id="active-node" class="node">
tl.to("#active-node", {
  borderColor: "#3B82F6",
  boxShadow: "0 0 0 1px #3B82F6, 0 0 32px rgba(255,45,135,0.4)",
  duration: 0.3,
  ease: "cubic-bezier(0.22,1,0.36,1)"
}, 1.6);

// Breathing pulse after activation (use repeat carefully — only on visual accent)
// Alternatively: two keyframes
tl.to("#active-node", { boxShadow: "0 0 0 1px #3B82F6, 0 0 48px rgba(255,45,135,0.6)", duration: 0.4 }, 2.0)
  .to("#active-node", { boxShadow: "0 0 0 1px #3B82F6, 0 0 24px rgba(255,45,135,0.3)", duration: 0.4 }, 2.4);
```

---

## 5. Counter tick (offset / lag counter)

Numbers count up — perfect for Kafka offsets, message counts, latency values.

```html
<span class="counter clip" data-start="2.5" data-duration="1.0" data-track-index="0"
      id="ctr-1" style="font-family:var(--font-mono);color:#3B82F6;font-size:48px;font-weight:700">0</span>
```

```js
const obj = { val: 0 };
tl.to(obj, {
  val: 247,
  duration: 1.0,
  ease: "power2.out",
  snap: { val: 1 },
  onUpdate: () => { document.getElementById("ctr-1").textContent = obj.val; }
}, 2.5);
```

---

## 6. Text clip reveal (single line appears from bottom)

Clean way to introduce labels or reveal points — text clips up from nothing.

```html
<div style="overflow:hidden; height:30px;">
  <div class="reveal-line clip" data-start="0.8" data-duration="0.5" data-track-index="0"
       style="font-family:var(--font-mono);color:var(--text-muted);font-size:14px;
              text-transform:uppercase;letter-spacing:0.16em;">
    TOPIC · 2 PARTITIONS
  </div>
</div>
```

```js
tl.from(".reveal-line", {
  y: "100%", opacity: 0,
  duration: 0.5, stagger: 0.1,
  ease: "cubic-bezier(0.22,1,0.36,1)"
}, 0.8);
```

---

## 7. Partition / queue block fill

Blocks build left to right — shows a partition filling with messages.

```html
<div class="queue" style="display:flex;gap:4px;align-items:center;">
  <!-- 8 message blocks, all start invisible -->
  <div class="msg-block clip" data-start="1.2" data-duration="0.04" data-track-index="2"
       style="width:32px;height:24px;background:var(--surface-2);border:1px solid var(--border);
              border-radius:4px;opacity:0"></div>
  <!-- repeat × 7, with data-start increasing by 0.08 each -->
</div>
<!-- Active block (rightmost, highlighted) -->
<div class="msg-block-active" style="width:32px;height:24px;background:#3B82F6;border-radius:4px;opacity:0"/>
```

```js
// Stagger blocks appearing left to right
tl.to(".msg-block", {
  opacity: 1, duration: 0.04, stagger: 0.08,
  ease: "none"
}, 1.2);
// Active block glows in last
tl.to(".msg-block-active", {
  opacity: 1, scale: 1.05,
  boxShadow: "0 0 12px rgba(255,45,135,0.6)",
  duration: 0.2
}, 1.8);
```

---

## 8. Label slide-in beside active element

A small metadata label slides in from the right of an element after it activates.

```html
<div class="side-label clip" data-start="2.0" data-duration="0.4" data-track-index="0"
     style="position:absolute;left:520px;top:200px;
            font-family:var(--font-mono);font-size:13px;color:var(--magenta-light);
            opacity:0;display:flex;align-items:center;gap:6px;">
  <span style="width:18px;height:2px;background:#3B82F6;display:inline-block"></span>
  lag 1
</div>
```

```js
tl.from(".side-label", {
  x: -12, opacity: 0,
  duration: 0.4, stagger: 0.1,
  ease: "cubic-bezier(0.22,1,0.36,1)"
}, 2.0);
```

---

## 9. Section label + headline entrance (beat 1)

Always the first beat. Label fades in, then headline slides up.

```js
// Label: "— HOW KAFKA WORKS" top-left
tl.from(".section-label", {
  opacity: 0, x: -16,
  duration: 0.4, ease: "cubic-bezier(0.22,1,0.36,1)"
}, 0);

// Headline
tl.from("h1", {
  opacity: 0, y: 20,
  duration: 0.5, ease: "cubic-bezier(0.22,1,0.36,1)"
}, 0.15);

// Signature bottom-right
tl.from(".sig", {
  opacity: 0, duration: 0.3
}, 0.1);
```

---

## 10. Consumer group card entrance (fan-out reveal)

Two or more destination cards appear staggered after the connector reaches them.

```js
tl.from(".consumer-card", {
  opacity: 0, x: 32, scale: 0.95,
  duration: 0.45, stagger: 0.15,
  ease: "cubic-bezier(0.22,1,0.36,1)"
}, 2.4);
```

---

## Timing skeleton (4-beat, 6s loop)

```js
const B1 = 0;     // Label + headline + signature
const B2 = 0.8;   // Nodes enter
const B3 = 1.4;   // Connectors draw
const B4 = 2.0;   // Packets flow + labels appear
const B5 = 3.2;   // Active highlight / counter
const END = 5.5;  // Hold, then HyperFrames loops back to 0
```

Keep total `data-start + data-duration` within the loop duration.
Never exceed the composition duration — HyperFrames stops at the last clip end.

---

## Motion rules (non-negotiable)

- Ease: always `cubic-bezier(0.22,1,0.36,1)` (ease-out) or `power2.out`
- No elastic, bounce, back, or sine easing
- No `repeat: -1` or `yoyo` on content elements
- No `Math.random()` — deterministic timelines only
- Stagger: `0.08–0.15s` between sibling elements
- Durations: fast 0.14–0.24s (labels), base 0.4–0.5s (nodes), slow 0.6–0.8s (connectors/paths)
- Always `paused: true` on the main timeline

---

## Rich-scene building blocks (the "how it works" look)

These four patterns turn a flat diagram into a lit, legible flow. Icons come from the
bundled library — inline only what you use with `bash scripts/icon-css.sh <slug...>`
and paste the output into `<style>` (keeps the composition self-contained).

### A. Node with icon

```html
<!-- .node + .ic (masked icon) + .name (+ optional .sub). -->
<div class="node clip" data-start="0.8" data-duration="4.7" data-track-index="3" style="left:96px;top:322px">
  <span class="ic ic-app-window"></span>
  <span class="name">Publisher</span>
  <span class="sub">app</span>
</div>
```
Give the focal node `class="node hub"` (accent-lit), a success/matched node `node ok`
(green), a dropped/inactive node `node off` (dimmed). Colour carries the meaning.

### B. Dotted wire + travelling dot (the flow)

```html
<svg style="position:absolute;inset:0;width:1280px;height:720px;pointer-events:none;overflow:visible">
  <path id="wire-1" d="M 252,398 C 340,394 380,390 452,388"
        stroke="#3a3a55" stroke-width="2.5" stroke-dasharray="2 9" fill="none"/>
  <circle id="dot-1" r="6" fill="#2563eb" filter="url(#glow)" style="opacity:0"/>
</svg>
```
```js
// A dot pulses down the wire. Repeat the call at offsets for a "stream" — never repeat:-1.
function sendDot(id, path, t, colour) {
  tl.set(id, { opacity: 1, fill: colour }, t);
  tl.to(id, { motionPath: { path, align: path, alignOrigin: [0.5, 0.5] }, duration: 0.9, ease: "power1.inOut" }, t);
  tl.set(id, { opacity: 0 }, t + 0.9);
}
sendDot("#dot-1", "#wire-1", 2.0, "#2563eb");
sendDot("#dot-1", "#wire-1", 2.5, "#2563eb");   // second pulse = sense of flow
```
Matched wires: green (`#2f5a22` line, `#8fd15f` dots). Dropped wires: muted `#2b2b40`, no dots.

### C. Curved callout arrow + label

```html
<div class="callout clip" data-start="3.0" data-duration="2.5" data-track-index="9" style="left:600px;top:120px">
  Matched by <b>pattern</b>,<br>not exact key
</div>
<!-- inside the SVG layer -->
<path id="callout-1" d="M 760,168 C 820,168 850,210 838,236"
      stroke="#2563eb" stroke-width="2.5" fill="none" marker-end="url(#arrow)"
      stroke-dasharray="150" stroke-dashoffset="150"/>
```
```js
tl.from(".callout", { opacity: 0, y: 10, duration: 0.4 }, 3.0);
tl.to("#callout-1", { strokeDashoffset: 0, duration: 0.5, ease: "power2.inOut" }, 3.1);
```

### D. Light up on match (state transition)

```js
// matched queue gains a green ring; unmatched dims; hub breathes once.
tl.to("#queue-eu",  { borderColor: "#6DB33F",
  boxShadow: "0 0 0 1px rgba(109,179,63,.6), 0 0 30px rgba(109,179,63,.22)", duration: 0.3 }, 2.6);
tl.to("#queue-pay", { opacity: 0.4, duration: 0.3 }, 2.6);
tl.to(".hub", { boxShadow: "0 0 0 1px #2563eb, 0 0 60px rgba(240,25,106,.55)", duration: 0.4 }, 2.0)
  .to(".hub", { boxShadow: "0 0 0 1px #2563eb, 0 0 40px rgba(240,25,106,.32)", duration: 0.4 }, 2.4);
```

A `.keychip` (routing key / payload) and a `.legend` (symbol key) are static — reveal
them with a simple `tl.from(..., { opacity: 0, y: 8 })` on their beat.
