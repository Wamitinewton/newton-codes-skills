# Design System Reference — Lit Flow Archetype

> Scope: this file describes the **lit flow** archetype only — dark page, glowing icon
> node cards, 5–7s looping. For the **blueprint walkthrough** archetype (light page,
> geometric primitives, 12–20s, ends held) read `blueprint-walkthrough.md` instead. Its
> layout, palette and lighting rules deliberately contradict this file.

All values come from `brand.json`. When authoring a composition, substitute every `{{brand.*}}` placeholder with the actual value from that file. Never hardcode colors, fonts, or the signature string.

---

## Token reference

| Token | brand.json path | Default |
|-------|-----------------|---------|
| Page background | `colors.bg` | `#07090F` |
| Card surface | `colors.surface1` | `#0F1119` |
| Inset panel | `colors.surface2` | `#1A1F2B` |
| Hairline border | `colors.border` | `#232A3A` |
| Primary accent | `colors.accent` | `#3B82F6` |
| Accent (light) | `colors.accentLight` | `#60A5FA` |
| Title text | `colors.textTitle` | `#FFFFFF` |
| Body text | `colors.textBody` | `#E6E6E6` |
| Muted / labels | `colors.textMuted` | `#6B7A99` |
| Heading font | `fonts.heading` | `Bricolage Grotesque` |
| Mono font | `fonts.mono` | `JetBrains Mono` |
| Signature | `signature` | `</> yourname` |

---

## Semantic state colours (beyond the brand accent)

The accent is the only **brand** colour. State is carried by two fixed semantic colours, applied to nodes/wires only — never decoratively:

| State | Colour | Applied to |
|-------|--------|-----------|
| Focal / active | `colors.accent` | `.node.hub`, travelling dots, callout arrows |
| Success / matched | `#6DB33F` (icon `#8fd15f`) | `.node.ok`, matched wires + dots |
| Dropped / inactive | `colors.textMuted` | `.node.off`, muted wires |

## Icons

Bundled in `assets/icons/` — **brand logos** (`brand/`) + **Lucide concept symbols** (`concept/`). Monochrome masks, recoloured via `background-color`, lit with `filter: drop-shadow(...)`. Inline per scene (keeps the composition self-contained):

```
bash scripts/icon-css.sh <slug...>   # → paste .ic + .ic-<slug> rules into <style>
```

Markup: `<span class="ic ic-<slug>"></span>`. Full preview / regenerate: `scripts/gen-icons.sh` → `assets/icons/icons.css`.

## Lighting (the "well-lit" look)

Depth comes from soft light, not flat fills:
- **Canvas:** two faint radial glows (accent top-right, success-green bottom-left) over `colors.bg`.
- **Nodes:** `linear-gradient(160deg, rgba(255,255,255,.05), transparent)` + inset top highlight + drop shadow; `.hub` / `.ok` add a coloured ring + outer glow.
- **Icons & dots:** `filter: drop-shadow()` in their own colour.

---

## Google Fonts link tag

Use the prebuilt URL at `brand.fonts._googleFontsUrl`. If missing, build from font names and weights:

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="{{brand.fonts._googleFontsUrl}}" rel="stylesheet">
```

**Use literal font names in CSS — never CSS variable references:**
```css
font-family: "{{brand.fonts.mono}}", monospace;   /* ✓ */
font-family: var(--font-mono);                    /* ✗ lint error */
```

---

## Layout (1280×720)

```
┌──────────────────────────────────────────────────────────────────┐
│  — LABEL        top: 48px, left: 72px                            │
│    13px mono, UPPERCASE, letter-spacing 0.16em, textMuted        │
│    preceded by a 24×3px accent-color tick mark                   │
│                                                                  │
│    [Headline]   top: 88px, left: 72px                            │
│    48px heading font, weight 600, ≤ 6 words                      │
│                                                                  │
│                  [ diagram area: x 64–1216, y 160–660 ]          │
│                                                                  │
│                                   </> handle  bottom-right       │
│                                               19px mono 600      │
└──────────────────────────────────────────────────────────────────┘
```

---

## Card anatomy

```css
/* Resting */
background: {{brand.colors.surface1}};
border: 1px solid {{brand.colors.border}};
border-radius: 10px;  /* large cards; small chips: 6px */

/* Active / glowing (via GSAP tl.to) */
border-color: {{brand.colors.accent}};
box-shadow: 0 0 0 1px {{brand.colors.accent}},
            0 0 28px rgba(accent-r, accent-g, accent-b, 0.3);
```

---

## Connector + packet anatomy

```html
<!-- Connector: set stroke-dasharray = stroke-dashoffset = path length -->
<path id="conn-a-b"
      d="M x1,y1 C cx,cy cx,cy x2,y2"
      stroke="{{brand.colors.accent}}" stroke-width="2" fill="none"
      marker-end="url(#arrow)" filter="url(#glow)"
      stroke-dasharray="250" stroke-dashoffset="250"/>

<!-- Invisible motion path (same d value, used by MotionPathPlugin) -->
<path id="path-a-b" d="..." fill="none" stroke="none"/>

<!-- Packet rect -->
<rect id="pkt-1" width="16" height="16" rx="3"
      fill="{{brand.colors.accent}}" opacity="0" filter="url(#glow)"/>
```

---

## Non-negotiables

- Background: always solid `brand.colors.bg` — no gradient
- **ONE accent color** only — `brand.colors.accent`. Nothing else colored except tech logos.
- Tech logos: Devicon CDN, **native colors**, never tinted or recolored
- Signature `brand.signature` bottom-right, every composition, visible from frame 0
- No emoji, no photographic imagery, no decorative gradients
- Card radius: `10px` large, `6px` small chips/badges
