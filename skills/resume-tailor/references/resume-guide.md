# Resume Guide — the quality bar

Load this before authoring any resume. It is the rubric every bullet and every
tailoring decision is judged against. The goal is resumes that clear the screen at
top-tier engineering orgs (Netflix, Uber, Google, Microsoft, Apple, Spotify).

---

## The one rule that overrides everything: never fabricate

The skill amplifies truth; it does not manufacture it. Every claim on the output must
trace to `resume.master.yaml`.

- **No invented metrics.** If a bullet's only number is a `TODO_METRIC`, either (a) it
  stays as a real placeholder for the user to fill, or (b) if forced to use the bullet,
  rewrite it *without* the fake number and **warn the user** in the report that it's
  weaker for lack of a metric. Never guess a plausible-looking figure and present it as real.
- **The test is interview-defensibility.** Every number on the page will be a follow-up
  question in the room. A fabricated figure that collapses under "how did you measure that?"
  is far worse than no figure at all — it costs the offer *and* the reference. If there is
  no real number, describe the mechanism and the outcome honestly instead.
- **No invented responsibilities, titles, tools, or dates.** Tailoring reorders and
  re-emphasizes what's true; it never adds experience that isn't in the master.
- Gaps between what the JD wants and what the master proves are surfaced in the **match
  report** as honest gaps — to address in a cover letter or by adding real work to the
  master — not papered over on the resume.

---

## X-Y-Z: the shape of every experience/project bullet

> Accomplished **[X]**, measured by **[Y]**, by doing **[Z]**.

This is Google's own recruiting formula. Impact first, then the metric, then the method.

- Weak: "Responsible for improving API performance."
- Strong: "Cut average API response time 20% by tuning Spring Data JPA queries and fetch
  strategies to eliminate N+1 access."

Rules:
- **Lead with the result, not the task.** "Cut latency 20%…" not "Worked on performance…".
- **A number in every bullet.** Latency, throughput, cost, uptime, data volume, users,
  %, count, time saved. No number → the bullet reads junior regardless of real level.
- **Ownership verbs**, not passive helpers. Use the verb bank below.
- **One idea per bullet.** No "and also" pile-ups.
- **Present tense for the current role, past tense for prior roles.**

### Strong verb bank
Designed · Built · Architected · Led · Drove · Owned · Shipped · Delivered · Cut ·
Reduced · Increased · Scaled · Optimized · Hardened · Migrated · Automated · Diagnosed ·
Resolved · Refactored · Instrumented · Eliminated.
Avoid: Helped · Assisted · Worked on · Was responsible for · Participated in · Involved in.

**When you genuinely only supported someone else's initiative**, don't inflate it into
ownership — that unravels the moment an interviewer asks what decisions you made. Instead,
hunt for the slice of that work you *did* own and lead with that. If no such slice exists,
say "supported X's redesign by …" honestly. A truthful supporting bullet beats a false
ownership claim, and it beats no bullet.

### Responsibility lists vs claim-evidence
"Responsible for the API" tells a reader nothing about whether you did it *well*. It is a
job description, not a result. Every bullet should be a claim a reader could, in principle,
go and verify.

---

## Honest positioning (the profile line)

**Write the profile last.** It is a thesis statement for a document that doesn't exist yet
until the bullets are done. Summarizing work you have already articulated is easy;
summarizing work you haven't is how filler gets in.

- **Two to three sentences.** It is a thesis, not a bio.
- **Claim + evidence.** State the value proposition, then back it with something concrete —
  a number, a scope, a named system. A claim with no evidence attached is decoration.
- **Cut every filler adjective.** "Results-driven", "hard-working", "team player",
  "detail-oriented", "passionate" — these are unverifiable, every candidate claims them,
  and they consume the most valuable real estate on the page.
- **The stranger test:** could someone who has never met the candidate verify every
  sentence in the profile? If not, it is filler and it goes.
- **No inflated year counts.** Count only worked time; don't paper over gaps. When in
  doubt, drop the number: "Backend engineer shipping production Spring Boot systems since
  2023" beats a "3+ years" claim a recruiter can disprove with subtraction.
- The profile must be **cashable by the bullets below it.** Don't claim "distributed
  systems" unless a bullet shows scale (req/day, data volume, concurrent users). Either
  add the evidence or soften the claim.
- Early-career + non-CS degree is fine — counter it with proof of shipping and a Projects
  section, not with adjectives.

---

## What specifically moves top-tier screeners

1. **Scale.** "2M req/day", "50TB dataset", "500+ users" — they hire for people who've
   operated at size. Put your biggest true number in the top third of page one.
2. **Ownership language.** Designed / led / drove / owned over helped / worked on.
3. **Current, named tech that matches their stack.** For backend JVM roles: Java (current
   LTS), Spring Boot, virtual threads, Kafka, Docker/Kubernetes, observability, cloud
   (AWS/GCP — note most FAANG JDs want AWS or GCP, not only Azure).
4. **A flagship project or open-source work** with a link and metrics — the strongest
   counter-signal for a non-traditional background.
5. **Brevity.** One page for <10 years' experience. Every word earns its place.

---

## Explain risks proactively

A recruiter reading a gap or a short stint fills the silence with the **worst-case
assumption** by default. Never leave that to chance — a one-word label costs nothing and
disarms the objection before it forms.

- **Short stints.** Label the engagement type inline: "3-month contract", "fixed-term
  engagement", "acquisition wind-down". Unlabeled, a 3-month role reads as *fired* or
  *job-hopper*. Labeled, it reads as *intentional*.
- **Career gaps.** A brief factual note beats silence every time: "Sabbatical",
  "Caregiving", "Independent study", "Redundancy". No apology, no essay.
- **Overlapping / concurrent roles.** If a contract or part-time role ran alongside another
  job, label the hours or role type ("Part-time", "Nights/weekends", "Contract"). Otherwise
  the timeline reads as implausible — or as a lie.

This is a **truth-surfacing** rule, not a spin rule. It never hides a gap; it names it so
the reader stops guessing.

---

## Recency, relevance, and balance

- **Weight the last 5–7 years.** A resume is a signal of *current* capability, not a
  complete career history. Older roles compress to a line, or come off entirely.
- **Cut anything that doesn't serve the story for *this* role** — stale school projects,
  unrelated side work, tools nobody uses any more. Padding dilutes; it doesn't reassure.
- **Show all three strengths, not one.** The strongest resumes prove technical credibility,
  business/user impact, *and* ownership. All technical detail reads as a code monkey; all
  leadership language reads as someone who doesn't build. Check the final draft for all three.

---

## Education placement

- **Recent graduate (~3 years) with limited work history** → education goes **above**
  experience. It is the strongest signal available.
- **Anyone with substantial work experience**, even a recent grad who has been shipping →
  education goes **below** experience. The work is now the stronger signal, and burying it
  under a degree wastes the top of the page.
- Graduation dates are optional a few years in. Keep them for recent or in-progress degrees,
  where the timeline itself is information.

---

## ATS rules (the automated first reader)

The resume must parse cleanly through applicant-tracking systems before a human sees it.

- **Single column. No tables/text-boxes/multi-column layouts for critical content.** (The
  template's date alignment uses a benign inline tabular; keep skills and bullets linear.)
- **Standard section headings**: Profile/Summary, Experience, Skills, Projects, Education.
- **Real selectable text, not images.** No icons carrying information; no headshot.
- **Keyword match to the JD.** If the JD says "PostgreSQL", the resume says "PostgreSQL",
  not just "SQL databases". Mirror the JD's exact terms **where they are true**.
- Keep it to standard fonts and characters the parser won't mangle. Avoid graphics, icons,
  columns, tables, and text boxes — they parse out of order, and even when they survive they
  add noise the human reader doesn't need.
- **No proficiency bars, star ratings, or percentage dials on skills.** They are purely
  subjective, an ATS cannot read them, and a recruiter learns nothing from "Java ★★★★☆".
- Ship as **PDF** unless the employer explicitly asks otherwise.
- **Avoid excessive white space.** A page that is 60% empty reads as thin on substance.

### ATS myths

ATS platforms are **filing cabinets, not gatekeepers to beat.** Treating them as an
adversary produces exactly the behaviours that get a resume binned by the human who reads
it next.

- **Keyword-stuffing does not work.** Invisible white text, repeated terms, keyword dumps —
  these don't fool the parser, and they actively wreck readability for the person who
  eventually opens the file.
- **Do this instead:** read **3–4 real postings** for the kind of role being targeted and
  note which hard skills, soft skills, and domain terms recur across all of them. (A `Find`
  across the postings surfaces the repeats fast.) That recurring vocabulary *is* the
  keyword set — it's how the hiring business actually talks about the work.
- **Weave it in naturally** across summary, skills, and bullets. Translate internal jargon
  into the industry's terms — but only where the claim is true. An unearned keyword becomes
  an interview question you can't answer.

---

## Punctuation & house format

- **Never use em-dashes (— or LaTeX `---`) anywhere in the resume.** Use commas, colons, or
  parentheses. En-dashes (`--`) in date ranges only.
- Section headings match the base format exactly: **Profile · Technical Skills ·
  Professional Experience · Projects · Education · Leadership and Volunteering.**
- **Alignment:** body content is flush at the left margin — profile text, the
  `Languages:`/`Frameworks:` lines, and job titles all start at the same left edge as the
  section headings. Only bullet points are indented. (The template's `leftmargin=0in`
  handles this; don't reintroduce a left indent on the skills or subheading lists.)

## One-page discipline

- Target one page. The base resume currently spills ~3 lines onto page two — that reads
  unpolished at this level. Tighten wording, drop the weakest low-`weight` bullets, and
  keep it to one page.
- Prioritize by relevance to the JD, then by `weight`, then recency. Cut before you shrink
  fonts.

---

## Skills-section hygiene

- Group by real category: **Languages / Frameworks / Databases / DevOps / Practices**.
- Don't file paradigms under "Tools" — "Microservices" and "REST API design" are
  practices, not tools.
- Within each group, **put JD-matched keywords first**.
- Only list what's true. If a JD wants Kafka/Kubernetes/AWS and the master doesn't have
  them, they go in the match report as a gap, not into the skills list.
- **Relevant to *this* role only.** The skills block is not a career inventory of everything
  ever touched. Every line that isn't relevant pushes a relevant one further down the page.
- **No star ratings or proficiency bars.** Subjective, unparseable, and they invite a
  challenge you can't win ("you gave yourself 4/5 on Java — walk me through the memory model").

---

## Tailoring workflow (tailor mode)

1. **Parse the JD** into: must-have tech/keywords, nice-to-haves, seniority signals
   (scope, leadership, scale words), and the domain (fintech, streaming, infra…).
2. **Score every master bullet** against the JD (tag/keyword overlap × `weight`).
3. **Select & order**: highest-scoring bullets first within each role; drop the rest to
   hold one page. Reorder skills so matched keywords lead.
4. **Rewrite emphasis, not facts**: surface the JD's exact true keywords, foreground the
   matching metric — the underlying achievement is unchanged.
5. **Choose the profile line** whose framing best fits the JD (from `positioning`).
6. **Produce the match report**: coverage %, matched terms, missing must-haves (honest
   gaps), and any `TODO_METRIC` that had to be used.

---

## The biggest mistake

**Listing assumed baseline requirements as achievements.** "Attention to detail." "Strong
communicator." "Team player." Every candidate claims these, none of them can be checked, and
none of them differentiate anybody. They are pure page-tax.

Treat the job description as a **menu**. Work out which specific dish is being ordered — the
skill set plus the evidence that proves it — and make the resume read as *exactly that
dish*. Not a generic buffet of everything ever cooked.

---

## Red flags to sweep for before shipping

- **Inconsistent formatting** — mismatched fonts, spacing, or date formats across sections.
  Signals carelessness in a document whose entire job is signalling care.
- **Padding** — old school projects, unrelated hobbies, dead tools. Dilutes the narrative.
- **Broken links.** Test every one: portfolio, GitHub, personal site. A dead link on a
  backend engineer's resume is a self-inflicted wound.
- **Unexplained short stints or gaps.** See *Explain risks proactively* above.

---

## Pre-submit checklist

- [ ] Every bullet carries a number or concrete outcome, or a defensible reason it doesn't
- [ ] No bullet opens with a passive or diminishing verb
- [ ] Profile is 2–3 sentences, evidence-based, zero filler adjectives, written **last**
- [ ] Skills trimmed to what's relevant for *this* role; no star ratings
- [ ] Every short stint, gap, or overlapping role is **labeled**, not left silent
- [ ] Education positioned correctly for the experience level
- [ ] One page, standard font, no graphics/columns/tables, no dead white space
- [ ] All links tested and live
- [ ] Vocabulary from 3–4 real postings is naturally present (not stuffed)
- [ ] No em-dashes anywhere
- [ ] Exported as PDF
- [ ] Every number on the page is one you could defend in an interview

---

## Worked example: before/after

- Before: "Refactored authentication from stateless tokens to secure cookie-based
  sessions, hardening the implementation with Spring Security and eliminating token
  exposure vectors."
  After (X-Y-Z + metric): "Hardened authentication by migrating from stateless tokens to
  secure cookie-based sessions with Spring Security, closing token-exposure vectors across
  N auth flows."

- Before: "Built and maintained backend services in Java and Spring Boot across a
  production multi-tenant platform."
  After: "Built and maintained backend services on a production multi-tenant platform
  serving N tenants, in Java and Spring Boot."

- Before (profile): "Backend Engineer with 3+ years building and shipping production
  systems…"
  After (no em-dash): "Backend engineer shipping production Java and Spring Boot systems
  since 2023, focused on API design, authentication, and secure multi-tenant architecture."
