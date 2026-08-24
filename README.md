<div align="center">

# newton-codes

**Claude Code skills for a Java/Spring Boot developer who ships and teaches.**

One toolkit across the whole loop — ship clean Spring Boot code, prep for interviews,
and turn the work into content — designed so a single action pays off in all three.

Built for [@newton_codes](https://github.com/wamitinewton)  

<br/>

![Claude Code](https://img.shields.io/badge/Claude_Code-plugin-2563eb?style=flat-square&labelColor=12121f&logo=anthropic&logoColor=white)
![Java](https://img.shields.io/badge/Java-25-2563eb?style=flat-square&labelColor=12121f&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-4-2563eb?style=flat-square&labelColor=12121f&logo=springboot&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-ready-2563eb?style=flat-square&labelColor=12121f&logo=docker&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-2563eb?style=flat-square&labelColor=12121f)

</div>

---

## Install

```bash
# In Claude Code
/plugin add wamitinewton/newton-codes-skills
```

Enable it in **Settings → Plugins → newton-codes**. Skills auto-trigger from their descriptions —
you rarely invoke them by name; just describe what you want.

---

## The skills

### <img src="https://api.iconify.design/lucide/blocks.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Build and scaffold

| Skill | What it does |
|-------|--------------|
| `spring-scaffold` | Scaffold a convention-compliant Spring Boot 4 project (pom, exception handling, Testcontainers, Docker, CI, CLAUDE.md). |
| `devops-scaffold` | Add or update Dockerfile, docker-compose, and GitHub Actions CI for an existing project. |

### <img src="https://api.iconify.design/lucide/shield-check.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Quality and review

The "make no mistakes" gauntlet — every one of these reports or drafts, none of them commit for you.

| Skill | What it does |
|-------|--------------|
| `ship-it` | The capstone gate. Runs `ship-check → red-team → spring-boot-reviewer` as one gated pipeline, stops at the first red gate, then drafts a commit and PR. Never commits or pushes. |
| `ship-check` | Pre-"done" gauntlet: build + tests + a fast house-rule sweep, rendered as a red/green board. |
| `red-team` | Adversarial reviewer whose only job is to break your code — nulls, N+1, races, idempotency. |
| `explain-back` | Explains your own diff back to you, flagging any change you can't justify. |
| `staff-review` | A staff engineer grills you on your own diff, one decision at a time, until you can defend it — active recall for AI-assisted code. Routes gaps to `learning-log` / `interview-drill`. |
| `commit` | Drafts a conventional-commit message from the staged diff. |

A companion **`convention-guard`** Stop hook (installed at `~/.claude/hooks/convention-guard.sh`,
wired in `~/.claude/settings.json`) runs a fast, no-LLM sweep for the top violations — field
`@Autowired`, `RestTemplate`, entity-in-controller, leftover TODOs — in Spring repos. It is advisory
and deduped: it only speaks up when the violation set *changes*, so it won't reprint every turn.

**Which review do I reach for?**

| Question | Reach for |
|----------|-----------|
| Do I understand my own change? | `explain-back` |
| Can I *defend* my change out loud? (grill me) | `staff-review` |
| Is it ready to ship? (build + tests + house rules) | `ship-check` |
| How does it break? (adversarial correctness) | `red-team` |
| Does it follow house conventions? | `spring-boot-reviewer` agent |
| Take a finished branch all the way to a PR | `ship-it` (runs the three above, gated, then drafts commit + PR) |
| Any general correctness bugs? | `/code-review` (built-in) |
| Passive, real-time nudge while coding | `convention-guard` hook (automatic) |

> **Note** — `ship-it` is JVM-only; its gates read Java/Spring. It won't gate a non-JVM repo like this
> one. Use it on your Spring Boot projects.

### <img src="https://api.iconify.design/lucide/brain.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Knowledge and interview prep

| Skill | What it does |
|-------|--------------|
| `learning-log` | Capture bugs, gotchas, and decisions into a searchable personal store. The compounding backbone. |
| `interview-drill` | Big-Tech-style Q&A that grades your answers; can pull from your logged weak spots. |
| `system-design-review` | Study or teach a system-design topic at whiteboard depth, mapped to Java/Spring. |
| `concept-explainer` | Explain any concept at "ready to teach" depth, with Java analogies. |
| `adr` | Record an architecture decision (why X over Y) into the project's `docs/adr/`. |

### <img src="https://api.iconify.design/lucide/git-branch.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Workflow and docs

| Skill | What it does |
|-------|--------------|
| `weekly-review` | Friday retro from the week's git activity, learning-log, and backlog. |
| `backlog` | A human-readable `backlog.md` you and the agent edit in place — add, start, finish, and block tasks, with a `ready` query for unblocked work. Feeds `weekly-review`. |
| `pr-description` | Draft a PR title and body from the branch diff. Never touches git. |
| `doc-generator` | Turn a brief into a brand-styled, print-quality PDF. |
| `readme` | Draft a brand-styled `README.md` by reading the actual project — badges and SVG icons, teaching-sequence shape for demo repos. Drafts only. |
| `skill-forge` | Scaffold a new skill to this repo's conventions and register it in the marketplace. |

### <img src="https://api.iconify.design/lucide/megaphone.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Content

| Skill | What it does |
|-------|--------------|
| `build-in-public` | Surfaces the one or two postable wins from your week and drafts them via the content skills. |
| `article` | Write a long-form article (Substack, dev.to, Medium) in your voice, grounded in a real feature, concept, or devops/networking topic. Two voice modes — `Foundations Series` (devops/networking/infra, documentation-grade) and `Boot & Build` (Java/Spring, personal newsletter). Renders a formatted `.docx`. Drafts only. |
| `article-image-prompts` | Write AI-image-generation prompts for an article's cover and inline diagrams — dark cinematic cover, white-background infographic diagrams, navy/teal palette, plus a Search note when a real/official diagram beats a generated one. Prompts only — you generate and drop in the images yourself. Companion to `article`. |
| `code-to-content` | Turn a diff or feature into a content package — post, thumbnail title, outline stub. |
| `linkedin-post` | Standalone LinkedIn text post (hook, value, CTA). |
| `carousel` | Branded LinkedIn/Instagram carousel — PNG slides + upload-ready PDF + caption, with editor-window code slides, recolourable tech-logo icons, and an auto photo outro. |
| `video-outline` | Structured YouTube teaching-video outline. |
| `video-script` | Speakable TTS voiceover script from an outline. |
| `video-shorts` | Cut a long video into 1080×1920 vertical shorts with burned-in captions — local faster-whisper transcription, no upload. |
| `youtube-thumbnail` | 1280×720 dark-split thumbnail plus a content pack — titles, description, caption. |
| `tech-animation` | Animated MP4 and GIF workflow diagrams in your brand colors (landscape + square). |
| `social-release` | End-to-end pipeline from a finished animation to a post loaded in the composer — picks the right aspect ratio per platform and checks every cut before publishing. |

### <img src="https://api.iconify.design/lucide/briefcase.svg?color=%232563eb&height=20" height="20" alt=""> &nbsp;Career

| Skill | What it does |
|-------|--------------|
| `resume-tailor` | Build or JD-tailor an ATS-safe one-page LaTeX resume from a master YAML. Amplifies truth only. |

---

## The knowledge store

`learning-log`, `interview-drill`, `weekly-review`, `backlog`, and `build-in-public` share one
personal, cross-project store — one markdown file per entry, plus an index — modeled on Claude's
memory pattern:

```
~/.newton-codes/
├── learning-log/
│   ├── INDEX.md
│   └── YYYY-MM-DD-<slug>.md
└── backlog.md          # in-place task list; state in headers, metadata in inline tags
```

ADRs are codebase-scoped and live in each project's `docs/adr/` instead.

---

## Voice profile (`article`)

`article` reads `~/.newton-codes/voice-profile.md` before drafting — it documents both voice modes
(`Foundations Series` for devops/networking/infra, `Boot & Build` for Java/Spring) and refuses to
draft if the file is missing. Write it once; every article after that reads it.

---

## Brand setup (visual skills)

`tech-animation`, `youtube-thumbnail`, and the other visual skills read a `brand.json` (colors, fonts,
handle, output dir), resolved as `./brand.json` → `~/.config/tech-animation/brand.json`. Set it up once:

```bash
bash ~/.claude/plugins/cache/newton-codes/newton-codes/1.0.0/skills/tech-animation/scripts/init.sh
```

Or copy `skills/tech-animation/brand.default.json` and fill it in. The rendering skills need Node.js
≥ 18 and ffmpeg; the renderers (HyperFrames, Playwright, tectonic) self-install on first run. See
`skills/tech-animation/SKILL.md` for the full animation workflow and composition format.

---

## Adding a skill

Use `skill-forge` — it scaffolds the directory to the house shape (frontmatter with trigger phrases,
a Step 0 inputs table, the `SKILL_DIR` convention, optional `references/` / `scripts/` / `templates/`)
and registers it in `.claude-plugin/marketplace.json`.

Every forged skill must satisfy the **Newton Output Contract**
(`skills/skill-forge/references/output-contract.md`): lead with the verdict, terse board over prose,
truncate long dumps with an escape hatch, pre-compute counts, end with a concrete next step, and fail
loud on empty or error states. `skill-forge` loads the contract before authoring and holds new skills
to it.

---

## License

MIT
