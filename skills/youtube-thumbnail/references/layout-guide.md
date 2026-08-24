# Layout Guide — YouTube Thumbnail (Dark Split)

## Canvas: 1280×720px

```
┌────────────────────────────────────┬──────────────────────┐
│  LEFT PANEL (720px)                │  RIGHT PANEL (560px) │
│  bg: brand.colors.bg               │  photo: object-cover │
│  4px accent left border            │  object-pos: top     │
│                                    │                      │
│  ┌ series row ─────────────────┐   │                      │
│  │ [EP · 06]  SERIES NAME      │   │                      │
│  └─────────────────────────────┘   │                      │
│  TOPIC · TOPIC · TOPIC             │    [your photo]      │
│  ─────────────────────────────     │                      │
│                                    │                      │
│  TITLE LINE 1      ← white         │                      │
│  TITLE LINE 2,     ← white         │                      │
│  TITLE LINE 3      ← accent2       │                      │
│  TITLE LINE 4      ← accent        │                      │
│                                    │                      │
│  ─────────────────────────────     │                      │
│  ▸ AUTHOR NAME       S01/E06 ─ CAT │                      │
└────────────────────────────────────┴──────────────────────┘
```

---

## Font usage

| Element | Font | Size | Weight | Transform |
|---------|------|------|--------|-----------|
| Episode badge | Inter | 12px | 700 | uppercase |
| Series name | Inter | 12px | 700 | uppercase |
| Topics | Inter | 11px | 600 | uppercase |
| **Title lines** | **Bebas Neue** | **124px** | — | auto-caps |
| Accent numbers | Archivo Black | 148px | — | — |
| Author name | Inter | 13px | 700 | uppercase |
| Episode info | Inter | 11px | 600 | uppercase |

**Never use Bebas Neue for anything other than the main title lines.**

---

## Title color system

Each title line gets one color via `data-color`:

| `data-color` | Color | When to use |
|---|---|---|
| `white` | `#FFFFFF` | Default — most lines |
| `accent` | `brand.colors.accent` | Last line, the punchline / key concept |
| `accent2` | Specified per thumbnail | Tech-native color (Spring green, Docker blue, etc.) |
| `muted` | `brand.colors.textMuted` | Prepositions, conjunctions ("AND", "VS", "FOR") |

**Color budget per thumbnail: 2 colors max** (white + accent, or white + accent2 + accent).

### Common accent2 colors (tech-native)
```
Spring Boot:    #6DB33F
Kafka:          #E05D2D
Docker:         #2496ED
Kubernetes:     #326CE5
Redis:          #FF4438
PostgreSQL:     #4169E1
Java:           #F89820
AWS:            #FF9900
```

---

## Accent numbers

Use `<div class="tl num" data-color="accent">` for stats that need weight:
- "5 TIPS" — accent color, Archivo Black
- "100%" — accent color, Archivo Black
- "10X" — accent color, Archivo Black

These work best as the **first line**, with the explanation below in white Bebas:
```
10X          ← num, accent
FASTER       ← tl, white
SPRING BOOT  ← tl, white
```

---

## Series vs standalone

**Series video:** Include the `series-row` div (badge + series name) and `topics` div.

**Standalone / one-off video:** Remove the `series-row` and `topics` div entirely. Remove the `<hr>` too and let the title fill more vertical space. Increase font-size to `144px`.

---

## Title line count

| Lines | Font size | Guidance |
|-------|-----------|----------|
| 2 | 148px | Max impact. Use for short punchy titles. |
| 3 | 132px | Standard. Most thumbnails. |
| 4 | 116px | When you need 4 lines — reduce size to fit. |
| 5+ | 96px | Avoid — becomes unreadable at thumbnail size. |

---

## Photo position

- **Headshot / waist up:** `object-position: center top` — shows face in upper half ✓
- **Full body / standing:** `object-position: center center`
- **Action shot:** `object-position: center 20%`

---

## Checklist before rendering

- [ ] Title is max 4 lines, readable at 400px wide
- [ ] Accent color appears on 1–2 lines only (not all lines)
- [ ] Author name matches `brand.thumbnail.author`
- [ ] Photo path is absolute (`file:///home/user/...`)
- [ ] No lorem ipsum / placeholder text left in
- [ ] All `{{...}}` substituted — none remaining in file
