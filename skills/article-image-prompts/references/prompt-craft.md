# Image Prompt Craft Guide

The formula below is reverse-engineered from `kubernetes_networking_model.docx` — Newton's own
reference sample, and the standard every image prompt in this skill is held to. Four images, one
consistent visual system. Match it, don't invent a new one per article.

---

## The two registers

Every article uses images in exactly two registers. Never blur them.

### 1. Cover image — one per article, cinematic and metaphorical

- **Dark navy background**, teal/soft-green light accents.
- Illustrative and a little abstract — it evokes the piece's theme, it does not explain a
  mechanism. ("A galaxy of small identical capsule-shaped pods... connected by thin luminous teal
  highways arcing between two large server-rack towers.")
- Always ends: `Modern tech editorial illustration, wide 16:9, no text.` — **no text at all** on
  the cover. AI image generators render garbled text; a cover doesn't need any to work.

### 2. Explainer diagrams — one per major concept/mechanism the article teaches

- **White background**, navy + teal accent palette (a print-diagram look, not a dark illustration —
  this is the opposite of the cover, deliberately, so a reader can tell at a glance which kind of
  image they're looking at).
- Literal and specific to the mechanism: label real values (IP addresses, component names) where
  it clarifies the diagram, not generic placeholders.
- Always ends: `Navy and teal color palette, white background, minimal text labels, wide 16:9,
  modern infographic style.` (or `cutaway diagram` / `split diagram` for that shape — see examples).
  **"Minimal text labels", never "no text"** — a diagram usually needs a few short labels to teach
  anything, but keep expectations realistic: AI-generated text is unreliable, so the user may
  redraw a label or two by hand after generating. Never ask for a paragraph of in-image text.

---

## Every entry has the same four parts

```
🖼️  IMAGE: <name>
Used at: <where in the article this appears — tie it to a section/beat, not just "middle">
Search: <optional — what to look up online instead of generating, when a real/official diagram
         or a terminal screenshot would be more authoritative than an AI illustration>
<the prompt itself, 60-120 words, ending in the register's fixed style-tag clause>
```

**When to add a `Search` line (and you almost always should, for diagrams):** anything with an
established canonical visual — an official architecture diagram, a docs.io illustration, a
`kubectl`/CLI output — is better sourced real than reinvented. Give both the search note *and* a
generation prompt as fallback (this is what the sample does for all three of its diagrams) — the
user tries the search first, falls back to generating only if nothing good turns up. Reserve
Search-only, no-prompt entries for cases where an invented illustration would actively mislead
(e.g. a specific tool's actual UI).

The cover image never has a `Search` line — there's no "real" version of a metaphorical cover to
go find.

---

## Worked examples (verbatim from the reference sample)

**Cover:**
> A cinematic flat-vector illustration of a galaxy of small identical capsule-shaped pods, each
> softly glowing with a tiny IP-address label, connected by thin luminous teal highways arcing
> between two large server-rack towers labeled Node A and Node B, no walls or barriers between
> them. Deep navy background, teal and soft green light trails. Modern tech editorial
> illustration, wide 16:9, no text.

**Diagram (infographic shape):**
> A clean flat-vector infographic diagram showing two Kubernetes nodes side by side, Node A on the
> left and Node B on the right, each containing two labeled pod boxes with distinct IP addresses
> (10.244.1.2, 10.244.1.3 on Node A; 10.244.2.2, 10.244.2.3 on Node B). Thin teal lines connect
> every pod directly to every other pod, including across the node boundary, with small 'no NAT'
> icons crossed out over any translation box. A small kubelet icon sits beside each node with a
> short arrow reaching into its local pods only. Navy and teal color palette, white background,
> minimal text labels, wide 16:9, modern infographic style.
>
> *Search: kubernetes pod network model two node diagram*

**Diagram (cutaway shape):**
> Flat-vector cutaway diagram of a single pod as a rounded outer box. Inside, a small dim 'pause'
> container icon sits anchoring a shared network namespace, drawn as a translucent teal shell that
> also wraps two application container icons. Both application containers show tiny loopback
> arrows connecting to each other through 127.0.0.1. One shared IP label sits at the top of the
> pod box. White background, navy and teal palette, wide 16:9, minimal text.
>
> *Search: kubernetes pod pause container network namespace diagram*

**Diagram (split/comparison shape):**
> Split flat-vector diagram. Left half shows three sequential pod icons with different IPs fading
> in and out over a timeline arrow, labeled 'Pod IPs change'. Right half shows one stable rounded
> Service icon with a single fixed IP and DNS name, with arrows fanning down to the same set of
> changing pods, labeled 'Service address stays put'. Navy and teal palette, white background,
> wide 16:9, minimal labels.
>
> *Search: kubernetes pod ip churn vs service stable ip diagram*

---

## Choosing what to illustrate

Never illustrate for its own sake. Good candidates, in order of how often they earn a slot:

1. **The article's central mechanism** — almost always worth a diagram (the two-node/pod example
   above, illustrating the piece's core rule).
2. **A distinction the prose has to work hard to explain in words** — an anatomy/cutaway shot
   (the pause-container example) earns its place because "shared namespace" is genuinely easier to
   show than tell.
3. **A before/after or old-way/new-way contrast** — the split-diagram shape, especially when the
   article already has a comparison table it can visually echo.
4. **The cover** — always one, always last thing you write (easiest once you know what the piece
   is actually about).

A short piece might only need a cover and one diagram. Don't pad to a fixed count — three tight
diagrams beat five thin ones, same as the article's own prose.

---

## Non-Kubernetes topics

The formula generalizes past Kubernetes — it's the palette and structure that's fixed, not the
subject. A message-queue article's diagram: white background, navy/teal, "flat-vector infographic
of a producer publishing to a topic partitioned across three brokers, thin teal arrows showing
replication to two follower brokers, minimal text labels, wide 16:9, modern infographic style." A
TLS handshake piece: same rules, different boxes and arrows. Keep the register (cover vs. diagram),
the palette, the aspect ratio, and the text-restraint fixed; everything else follows the article.
