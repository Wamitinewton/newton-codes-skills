# Document Guide — quality bar, structure recipes, examples

This is the craft reference for the doc-generator skill. It does not dictate a subject —
it defines what a *good* document looks like and gives reusable recipes.

---

## Quality bar

- **Structure before prose.** Decide the section order first. A reader should feel a spine:
  context → substance → what to do next.
- **Density over length.** A tight 3-page document beats a padded 8-pager. Cut anything
  that doesn't earn its place.
- **Concrete over generic.** "Understand transactions" is filler. "Explain when
  `@Transactional(readOnly = true)` changes behaviour and why a self-invocation bypasses
  the proxy" is a document worth printing.
- **Current, not timeless-by-default.** When the topic is technical, reflect what's true
  now — latest stable versions, current trends, deprecated things flagged. Java 25, Spring
  Boot 4, virtual threads, Spring AI, OTel-based observability.
- **One voice.** Direct, teacherly, no fluff. The same voice as the channel.
- **Callouts carry the insight.** Use them for the non-obvious: a red flag interviewers
  watch for, a common mistake, a trend worth naming. Don't waste them on restating prose.

---

## Component cues (from templates/document.html)

| Component | Use it for |
|-----------|------------|
| `cover` | Title, subtitle, meta line. One per doc. |
| `h2` with `.num` | Top-level sections. Number them for reference. |
| `callout` | Red flag · Pro tip · Common mistake · Trend. The insight, not the recap. |
| `qa` | A real question + the *shape* of a strong answer (not a script). |
| `checklist` | "Can you actually do this?" capability lists. |
| `table` | Topic → what-to-know, comparisons, version matrices. |
| `pre` | Short, on-brand code. WHY in comments, never WHAT. |

Keep prose in `<p>`; don't over-nest. Delete unused component comments from the copy.

---

## Structure recipes

### Interview prep (by level)

Every level guide uses the **same six sections**, in this order, so a set reads as one series:

1. **What this level really means** — honest bar + a `callout` (label `What they're really testing`).
2. **Research the company you're interviewing for** — generic `checklist`: product, business model,
   tech stack, values, recent news, the team. Consistent across levels (not company-specific).
3. **Technical skills to look out for** — a `checklist` of capabilities (things they can *do*), scaled to the level.
4. **Technical questions** — a one-paragraph "how to answer" primer, then `qa` blocks giving the
   answer's *shape*, not a script. Close with a `Red flag` callout.
5. **Behavioral** — a STAR primer line, then `qa` blocks. Answers are STAR skeletons.
6. **Questions to ask your interviewer** — a `checklist` of level-appropriate closing questions.

Frame each level honestly: Internship = potential + fundamentals + coachability; Junior = builds with
guidance; Mid = owns features and makes sound trade-offs; Senior = owns systems, sets direction, mentors.
Scale depth accordingly: junior leans on fundamentals and can-you-build-it; senior leans on trade-offs,
failure modes, system design, and "why" over "how". Keep it current (Java 25, Spring Boot 4, virtual
threads, Testcontainers, ProblemDetail, OTel observability).

**Gallery pattern (a level series):** produce a numbered set that shares one template and brand —
`00-overview`, `01-internship`, `02-junior`, `03-mid`, `04-senior` — in a dedicated folder (e.g.
`~/content/docs/interview-prep-se/`). The `00-overview` doc introduces the series (a `table` of the
levels), the universal interview loop, a compact "research any company" list, and a shared STAR primer.
See the worked example set in `~/content/docs/interview-prep-se/`.

### Interview prep (by company)

Spine: **Company snapshot (what they do + culture/values) → Technical interview questions →
Behavioral / HR questions → How to prepare.**

- **Company snapshot**: 2-3 sentences on what the company actually builds, then a `callout`
  (label `Culture`) with the 3-4 values / working-style signals that really surface in their
  loop. When a company is named, pull current facts via `WebSearch`/`WebFetch` (load with
  `ToolSearch`) rather than guessing; otherwise work from the brief.
- **Technical questions**: `qa` blocks. Default focus is **backend Java/Spring/DB/system-design**
  unless the brief says otherwise. Give the *shape* of a strong
  answer, not a script — what to hit and the key trade-off.
- **Behavioral / HR questions**: `qa` blocks mapped to the company's stated values (ownership,
  customer obsession, bias for action, etc.). Answer shape = a STAR skeleton, not a script.
- Close with an ordered `checklist` study sequence.
- Title convention: eyebrow `Interview Prep`, title `Interview Prep for {Company}`. No em-dashes.

### Cheat sheet / quick reference

Spine: **Grouped tables + short code, minimal prose.** Lead each section with a one-line
"when you reach for this". Optimize for scanning, not reading.

### One-pager / proposal

Spine: **Problem → Approach → What changes → How to verify.** Keep it to a page. The
`callout` names the key trade-off. Close with a verification checklist.

---

## Rendering notes

- The PDF is the pixel-perfect deliverable; a Google Doc (when asked) is the editable copy
  and will look simpler.
- `@page` CSS controls A4 size and margins; `printBackground` keeps brand colors.
- If a `callout`, `qa`, or `table` is splitting across a page badly, it's usually too long —
  tighten the content rather than fighting the CSS.
