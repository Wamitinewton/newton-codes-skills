---
name: resume-tailor
description: "Craft, improve, and JD-tailor a technical resume — reads a job description, then selects, reorders, re-emphasizes, and expands achievements from a master resume to match it, and renders an ATS-safe, print-quality LaTeX PDF in the newton_codes one-page style. Candidate-directed: it follows the positioning and framing the candidate chooses. Two modes: `base` (build/refine the master resume) and `tailor` (fit it to a specific job). Also carries the behavioural interview bar (X-Y-Z stories, STAR/CAR/HERO, the 9 strategic answers, how to explain a gap). Use when asked to write, improve, tweak, or tailor a resume or CV, to 'make my resume match this job/JD', or to prep behavioural interview answers. For technical mock interviews (system design, JVM, DSA), use `interview-drill` instead."
---

# Resume Tailor Skill

Produces a polished, ATS-safe, single-page technical resume as a `.tex` (compiled to PDF)
in the sb2nov style. It works from a **master resume** (`resume.master.yaml`) — the superset
the candidate draws from — and either refines that base or tailors it to a specific job
description. It selects, reorders, re-emphasizes, and expands the master to match the JD and
the positioning the candidate chooses. The candidate directs the framing.

`SKILL_DIR` = the directory containing this SKILL.md file.

**Always load before authoring:** `SKILL_DIR/references/resume-guide.md` — the quality bar
(X-Y-Z bullets, metric rules, ATS rules and myths, verb bank, risk labelling, education
placement, one-page discipline, the never-fabricate rule, and the pre-submit checklist).
Every decision below is judged against it.

**Load when the user turns to interviewing:** `SKILL_DIR/references/interview-guide.md` —
the behavioural and strategic bar (X-Y-Z spoken aloud, STAR/CAR/HERO, the 9 strategic
answers, closing like a consultant, the pre-game checklist). Reach for it once a resume is
tailored and they're preparing for the room, or whenever they ask about interview answers,
gaps, or "what do I say when they ask X".
For the **technical** loop (system design, JVM, concurrency, Spring internals, DSA), route
to the separate `interview-drill` skill instead — it asks and grades against a rubric.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `mode` | No | `base` (refine the master + emit base resume) · `tailor` (default when a JD is given) |
| `jd` | For `tailor` | The pasted job description text, or a URL to fetch |
| `master` | No | Path to `resume.master.yaml` (default: search `./resume.master.yaml` then `~/.config/resume-tailor/resume.master.yaml`, else `SKILL_DIR/resume.master.yaml`) |
| `company` | No | Used to name the output, e.g. `spotify` → `resume-spotify.tex` |
| `outputDir` | No | defaults to `~/content/resumes/` |
| `render` | No | `yes` (default — compile to PDF) · `no` (emit `.tex` only) |

If no JD is supplied, run `base` mode. If a JD is supplied, run `tailor` mode. Don't
interrogate — if something's missing, pick the sensible default and note it in the report.

---

## Step 1 — Load master & guide

1. Read `SKILL_DIR/references/resume-guide.md` in full.
2. Resolve and read the master (`master` path search order above). If none exists, help
   the user create one from the shipped `SKILL_DIR/resume.master.yaml` as a starting point.
3. Note every `TODO_METRIC` / `TODO_PROJECT_NAME` in the master. These are optional prompts
   for a real number, not blockers. If a bullet you need still carries one, drop in a
   defensible figure, keep the placeholder, or rewrite the bullet without it — and note the
   choice in the report so the candidate can confirm.

---

## Step 2 — Parse the JD (tailor mode only)

If `jd` is a URL, load `WebFetch` via `ToolSearch` (`select:WebFetch`) and fetch it. Then
extract:

- **Must-have tech/keywords** (languages, frameworks, datastores, infra) — verbatim terms.
- **Nice-to-haves.**
- **Seniority signals** — scope, ownership, leadership, and scale words (throughput, users,
  data volume, latency).
- **Domain** (fintech, streaming, infra, dev-tools…).

Hold these as the scoring target for Step 3. In `base` mode, skip this step and score
purely on `weight` + relevance to the default target (backend Java/Spring, early-career).

---

## Step 3 — Select & rewrite bullets

Following `resume-guide.md`:

1. **Score** every master bullet: tag/keyword overlap with the JD × `weight`.
2. **Select & order** — highest-scoring bullets first within each role; drop the weakest to
   hold **one page**. Reorder skills so JD-matched keywords lead each group.
3. **Rewrite for impact** — put every bullet in X-Y-Z form, lead with the result, surface the
   JD's exact keywords, and foreground the matching metric. Use the strong verb bank; present
   tense for the current role, past for prior roles.
4. **Pick the profile line** from `positioning` whose framing best fits the JD, and render the
   `core_competencies` block under it when present.
5. **Skills** — group correctly, JD-matched keywords first.

---

## Step 4 — Author the `.tex`

Copy `SKILL_DIR/templates/resume.tex` to `<outputDir>/<slug>.tex`
(`slug` = `resume-<company>` in tailor mode, else `resume`). Then:

- Replace the header placeholders from `contact`: `{{NAME}}`, `{{PHONE}}`, `{{EMAIL}}`,
  `{{LINKEDIN}}`, `{{LINKEDIN_URL}}`, `{{GITHUB}}`, `{{GITHUB_URL}}`.
- Fill the region between `%% BEGIN CONTENT` and `%% END CONTENT` using the template's
  helper macros (`\resumeSubheading`, `\resumeItem`, `\resumeProjectHeading`,
  `\resumeSubHeadingListStart/End`, `\resumeItemListStart/End`). Delete the example comments.
- **Never edit the preamble or the macros** — they own the ATS-safe layout.
- Section order and headings (match the base format exactly): Profile → Core Competencies →
  Technical Skills → Professional Experience → Projects → Education → Leadership and
  Volunteering. Render Core Competencies only when the master defines `core_competencies`.
  Include Projects whenever the master has a real one; it's the strongest signal for a
  non-traditional background.
- **Never use em-dashes (— or `---`) anywhere in the resume.** Use commas, colons, or
  parentheses instead. En-dashes (`--`) in date ranges are fine and match the base format.
- **Escape LaTeX specials** in any content pulled from the master: `& % $ # _ { } ~ ^`.
- Keep it to one page. If it overflows, cut the lowest-scoring bullet — don't shrink fonts.

---

## Step 5 — Render the PDF (unless `render: no`)

```bash
bash SKILL_DIR/scripts/render.sh <outputDir>/<slug>.tex <outputDir>/<slug>.pdf
```

First run installs a self-contained `tectonic` engine into `SKILL_DIR/scripts/` (no sudo,
no global install). If the machine has no network, the script prints an Overleaf/local
fallback and exits non-zero — the `.tex` is still the deliverable and compiles anywhere.

After rendering, sanity-check it's **one page**. If it's two, return to Step 4, cut the
weakest bullet, and re-render.

---

## Step 6 — Report

Hand back:

- Path to the `.pdf` and the `.tex` source (so they can tweak and re-render).
- A re-render command: `bash SKILL_DIR/scripts/render.sh <slug>.tex <slug>.pdf`.
- **Match report** (tailor mode): keyword coverage % · matched terms · **missing must-haves
  as honest gaps** (to address in a cover letter or by adding real work to the master, never
  faked) · the profile framing chosen.
- **Any `TODO_METRIC` you were forced to use or leave** — call these out explicitly so the
  user supplies real numbers; a bullet without a metric is weaker and they should know which.
- One line on section order, so they can sanity-check structure at a glance.
