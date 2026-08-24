---
name: tech-animation
description: "Create animated GIFs and MP4s of tech workflow diagrams — microservices, message queues, databases, DevOps pipelines, RAG and AI pipelines, distributed systems — using your own brand colors and signature. Two styles: short dark looping 'lit flow' clips, and long-form light 'blueprint walkthrough' architecture diagrams that build stage by stage. Output: landscape 1280×720 + square 1080×1080, both MP4 and GIF, ready for LinkedIn, Instagram, TikTok, and X. Triggers on: 'animated gif', 'workflow animation', 'how X works animation', 'tech gif', 'animate this', 'make a gif about', 'flow animation', 'create an animation', 'architecture diagram animation', 'pipeline diagram', 'animated walkthrough', 'blueprint animation', 'explain X visually'."
---

# Tech Animation Skill

Produces animated GIFs and MP4s of backend and infrastructure workflow diagrams. Brand colors, fonts, and signature are read from `brand.json` — so every user gets their own look.

There are **two archetypes**. Pick one in Step 1; they have different templates, references, and rules.

| | **Lit flow** | **Blueprint walkthrough** |
|---|---|---|
| Use for | one idea that lands fast | a pipeline the viewer must follow end to end |
| Page | dark, radial glows | light paper, flat |
| Length | 5–7s, loops | 12–20s, ends held |
| Vocabulary | `.node` cards + masked tech icons | geometric primitives + type, no icons |
| Template | `templates/composition.html` | `templates/blueprint.html` |
| Reference | `references/design-system.md` + `references/animation-patterns.md` | `references/blueprint-walkthrough.md` |

**Load the chosen archetype's reference before writing any markup.** The two sets of rules contradict each other on purpose — mixing them produces a glowing dark diagram with no icons, or a flat light one with travelling dots, and neither reads as either style.

`SKILL_DIR` = directory containing this SKILL.md file.

---

## Deliverables per run

| File | Use |
|------|-----|
| `<topic>-landscape.mp4` | LinkedIn, X, YouTube |
| `<topic>-landscape.gif` | X, docs, embeds |
| `<topic>-square.mp4`    | Instagram, LinkedIn square |
| `<topic>-square.gif`    | Instagram stories, embeds |
| `<topic>-slides.html`   | *(optional)* click-through presenter deck — see Step 6 |

---

## Workflow

### Step 0 — Load brand config

Look for `brand.json` in this order:
1. `./brand.json` (current working directory)
2. `~/.config/tech-animation/brand.json` (global user config)

If **not found**: tell the user to run the setup wizard:
```bash
bash SKILL_DIR/scripts/init.sh
```
and stop. Do not proceed without a brand config.

If **found**: read and store these values — you will use them throughout:
- `brand.handle` — e.g. `@acme`
- `brand.signature` — e.g. `</> acme`
- `brand.colors.*` — all color tokens
- `brand.fonts.heading` / `brand.fonts.mono` — font names
- `brand.fonts._googleFontsUrl` — prebuilt Google Fonts URL
- `brand.output.dir` — where to write compositions and renders

### Step 1 — Pick the archetype

Ask one question of the topic: **does it land in six seconds, or does the viewer have to be walked through it?**

- **Lit flow** — one mechanism, one insight. "Kafka fans out to many consumers." "A container is not a VM." Dark, glowing, 5–7s, loops forever in a feed. → continue to Step 2a.
- **Blueprint walkthrough** — a named sequence of stages with data changing shape between them. RAG, ETL, a request lifecycle, an OAuth handshake, a deploy pipeline. Light page, 12–20s, builds cumulatively, ends held. → continue to Step 2b.

If the topic has more than about six named stages, it is a blueprint. If you cannot name the stages, it is a lit flow.

**The blueprint archetype needs light brand tokens.** If the resolved `brand.json` is dark (check `colors.bg`), copy `SKILL_DIR/brand.light.default.json` into the project directory as `brand.json` and set `handle`, `signature`, `colors.accent` and `output.dir` from the user's real brand. It resolves ahead of the global config, so the override is scoped to this one topic.

### Step 2a — Plan the beats *(lit flow)*

Decompose the topic into **4–6 beats** (scene moments). Each beat reveals exactly one idea. Total duration: **5–7s** looping, holding briefly on the final state.

Proven beat structure:
1. **Label + headline + signature** — section label top-left, headline, handle bottom-right
2. **Nodes enter** — tech logo cards stagger in (slide + fade)
3. **Connectors draw** — accent-colored SVG lines connect the nodes
4. **Flow animates** — packets travel along connectors, counters tick, glow pulses
5. **Highlights** — active node glows, metadata labels appear
6. **(Optional) Fade glows** — gentle wind-down before loop

Write the beats as a numbered list before writing any code. Confirm with the user if the topic is unfamiliar.

### Step 2b — Plan the stages *(blueprint walkthrough)*

Read `references/blueprint-walkthrough.md` first.

Name the **stages** and the **data between them** before writing any code:

1. **Split the topic into 1–2 phases** — the `.container` bands. A phase boundary is a change in *when* things run (`Offline` / `Runtime`), not just what. Two phases is the ceiling; the divider is the argument.
2. **Name each stage with a verb** — these become the `<<Stereotype>>` tags, the spine of the whole piece. Six or fewer total across both phases. `<<Read>> <<Split>> <<Write>>` then `<<Retrieve>> <<Augment>> <<Generate>>`.
3. **Decide what the data looks like at each step** — the glyph counts carry meaning. 3 documents in, 9 chunks out *shows* the split without a word. Write down the counts.
4. **Pick the terminal boxes** — what enters on the left, what leaves on the right, outside the container.
5. **Budget the time** — ~0.75–0.9s per stage, a full extra second at the phase boundary, 2–3s of air after the final beat lands. Six stages plus a boundary lands near 16s.

Write this out as a list and confirm it with the user before authoring — a blueprint is 30+ clips and expensive to re-cut.

### Step 3a — Author the composition *(lit flow)*

1. **Copy the template:** `SKILL_DIR/templates/composition.html` → `<outputDir>/<Topic>/index.html`
2. **Substitute every `{{...}}` placeholder** with values from `brand.json` and the topic:
   - All `{{brand.*}}` → from brand config
   - `{{topic.compositionId}}` → kebab-case slug, e.g. `how-kafka-works`
   - `{{topic.label}}` → section label text, e.g. `How Kafka Works`
   - `{{topic.headline}}` → ≤ 6 words, punchy, e.g. `One topic. Many consumers.`
3. **Inline the scene's icons:** `bash SKILL_DIR/scripts/icon-css.sh <slug...>` → paste output into `<style>`
4. **Add diagram content:** lit `.node` cards (`<span class="ic ic-<slug>">` + `.name` + optional `.sub`); put `.hub` on the focal node, `.ok`/`.off` on matched/dropped nodes; `.keychip` / `.callout` / `.legend` for flow labels
5. **Add SVG flow + GSAP:** dotted wires with travelling dots (`sendDot`), curved callout arrows, and state light-ups — recipes in `references/animation-patterns.md` §Rich-scene building blocks

Track index rules — the most common source of lint errors:
- **Every clip that is visible at the same time as another clip must have a different `data-track-index`**
- Start at 3 (0–2 are reserved for label/headline/sig) and increment: 3, 4, 5, 6…
- A parent clip can contain children animated by GSAP — only the parent needs a track index

Icons — **bundled library** in `assets/icons/`, inlined per scene so the composition stays self-contained (a separate `file://` mask is dropped by Chromium as cross-origin):
- **Brand logos** (`assets/icons/brand/`, 35): docker, kubernetes, apachekafka, rabbitmq, spring, springboot, redis, postgresql, mysql, mongodb, openjdk, python, go, opentelemetry, anthropic, …
- **Concept symbols** (`assets/icons/concept/`, ~54 Lucide): server, database, cpu, hard-drive, memory-stick, network, cloud, inbox, mail, split, webhook, workflow, git-branch, shield, lock, user, terminal, arrow-right, …

Inline only the icons a scene uses, then paste into the composition `<style>`:
```
bash SKILL_DIR/scripts/icon-css.sh rabbitmq server inbox app-window
```
Use as `<span class="ic ic-<slug>"></span>`. They are monochrome masks — recolour **by state** via `background-color`: light (default), accent (`.node.hub`), green `#6DB33F` (`.node.ok`), muted (`.node.off`). Full preview: `assets/icons/icons.css`. Add a logo with `curl … simple-icons/icons/<slug>.svg > assets/icons/brand/<slug>.svg && scripts/gen-icons.sh`.

### Step 3b — Author the composition *(blueprint walkthrough)*

1. **Copy the template:** `SKILL_DIR/templates/blueprint.html` → `<outputDir>/<Topic>/index.html`
2. **Substitute every `{{...}}` placeholder** — the `{{brand.*}}` set plus `{{topic.compositionId}}`, `{{topic.label}}`, `{{topic.headline}}`, `{{topic.phaseAName}}` / `{{topic.phaseAWord}}`, `{{topic.phaseBName}}` / `{{topic.phaseBWord}}`, `{{topic.utilityName}}` (legend row 3), `{{topic.duration}}`
3. **Replace the two demo phase bands** with your stages from Step 2b, keeping the `stereo → util → data` triplet per stage
4. **No icons.** The vocabulary is `.util` (solid accent = the framework does this) · `.data` (outlined = data at rest) · `.term` · `.doc` · `.stereo` · `.cylinder` · `.cloud` · `.prompt` · `.plus`. Full catalog in the reference.
5. **Route connectors orthogonally** — `H`/`V` segments only, no beziers. `draw()` and `pop()` are already defined in the template; nearly the whole timeline is those two alternating.

Blueprint-specific traps — all covered in the reference, all of them will bite:
- **Draw order is occlusion order.** Declare a line *before* the shape that should paint over it.
- **Track indices pass 30** and every one is visible at the end, so every one must be unique. Keep the `<!-- Track N -->` comments.
- **Prefix modifier class names** (`.sw-data`, never `.data`) — almost every primitive is `position:absolute` and will tear a child out of its flex row.
- **Escape the stereotype brackets:** `&lt;&lt;Read&gt;&gt;`.
- **Headline is 30px**, not the lit-flow 48px — at 48 it collides with the legend box.

### Step 4 — Lint and fix

```bash
npx --yes hyperframes lint <outputDir>/<Topic>
```

Fix **all errors** before proceeding. Common errors and fixes are in `references/composition-guide.md`. Re-lint until 0 errors.

Two warnings are expected and fine to leave: `google_fonts_import` (the renderer resolves them at compile time) and, on a blueprint, `composition_file_too_large` (the archetype is one cumulative diagram — splitting it into sub-compositions would break the shared connector layer).

### Step 5 — Render all formats

```bash
bash SKILL_DIR/scripts/render.sh <outputDir>/<Topic> <outputDir>/<topic-slug>
```

The script reads `brand.json` for the square pillarbox background color. Report paths, file sizes, and duration when done.

A blueprint at 1280×720 pillarboxes into a 1080×1080 square with large empty bands — check the square output before delivering it, and tell the user if the diagram has become unreadable at that crop. A dense blueprint is often landscape-only.

### Step 6 — Presenter deck *(optional)*

When the user wants to **present** the animation (teach it live, on a call, or record a
walkthrough) rather than just post the GIF, build a click-through deck from
`SKILL_DIR/templates/presenter-deck.html` → `<outputDir>/<Topic>/<slug>-slides.html`
(same folder as the render — it references the GIF/MP4 by relative path).

Read `references/presenter-deck.md` first. The deck is a generic step engine driven by a
`SLIDES[]` array; you only fill each slide's step `labels` + an `apply(sub)` fn. Two recipes
ship in the template:
- **Embedded composition** — paste the composition markup/CSS/timeline (CSS selectors
  prefixed `#composition `, JS selectors prefixed with `C`), fill `STOPS[]` — plays one beat
  per click instead of all at once.
- **Progressive reveal** — a code/bullets slide where each `.blk` chunk appears one click
  at a time, with an optional side-rail of `.step` chips and a final `.takeaway`.

Verify headless before delivering: drive it in Chrome with `ArrowRight`, screenshot each
step, and fix any overflow.

---

## Non-negotiables

**Both archetypes**

- **One brand accent** — `brand.colors.accent`. No decorative multicolour or rainbow palettes, no gradient fills on text or accents.
- Signature always bottom-right, visible from frame 0.
- Max **6 words** in the headline.
- No `repeat:-1`, no `yoyo`, no `Math.random()`, no `Date.now()` — timelines must be deterministic.
- Ease: always `power2.out` or `power2.inOut`. No elastic, bounce, or sine.
- Every clip needs a unique `data-track-index` among clips visible at the same time.

**Lit flow only**

- Semantic colour for **state only**: green `#6DB33F` for success/match, muted for dropped/inactive.
- Icons are the **bundled monochrome masks**, recoloured by state (light default · accent hub · green match · muted off) — not external logos. Keep depth subtle: soft node gradient + glow for lighting only.
- Loops. The final state must sit cleanly against frame 0.

**Blueprint walkthrough only**

- **No icons, no glows, no gradients.** Flat light page. Depth is not part of this look.
- The accent does exactly two jobs: **fill** = a step the framework performs, **outline** = data moving through. That split *is* the legend — put it in the legend box.
- Connectors are near-black `#2A2630`, never the accent. Orthogonal routes only.
- Nothing ever disappears — every clip's `data-duration` runs to the composition end. The diagram is cumulative.
- Does **not** loop. It ends held, with 2–3s of air after the final beat.
