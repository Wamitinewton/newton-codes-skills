# README Craft — house style

The reusable detail behind the readme skill: badges, icons, and the two section skeletons. Keep the
SKILL.md lean; the specifics live here.

The rule that overrides everything: **no emoji pictographs.** Polish comes from shields.io badges and
electric-blue SVG icons. Emoji is the amateur look; branded icons are the professional one.

---

## Badges (shields.io)

Brand palette, always: `labelColor=12121f`, `color=2563eb`, `style=flat-square`. Put a single badge
row directly under the H1. Only badges that reflect reality — never a coverage badge with no coverage.

```markdown
![Build](https://img.shields.io/github/actions/workflow/status/<owner>/<repo>/ci.yml?style=flat-square&labelColor=12121f&color=2563eb)
![Java](https://img.shields.io/badge/Java-25-2563eb?style=flat-square&labelColor=12121f)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.0-2563eb?style=flat-square&labelColor=12121f)
![License](https://img.shields.io/github/license/<owner>/<repo>?style=flat-square&labelColor=12121f&color=2563eb)
```

Pull `<owner>/<repo>` from `git remote get-url origin`. Match the version badges to the actual build
file — don't hardcode 25/4.0 if the project targets something else. Drop the build badge if there's
no GitHub Actions workflow; drop the license badge if there's no license file.

---

## Section-heading icons (Iconify API)

For a touch of polish on major headings — **tasteful, not every heading.** Electric blue so they stay
visible on GitHub light and dark themes (plain black/stroke SVGs vanish on dark):

```
https://api.iconify.design/<set>/<name>.svg?color=%232563eb&height=20
```

Inline it before the heading text:

```markdown
## <img src="https://api.iconify.design/lucide/rocket.svg?color=%232563eb&height=20" /> Quickstart
```

Useful icons (Lucide set): `rocket` (quickstart), `layers` (architecture), `settings` (config),
`flask-conical` (testing), `box` (docker), `book-open` (concept), `git-branch` (structure).

---

## Skeleton A — service / library README

For a real project someone will run or depend on.

```markdown
# <Project Name>

<badge row>

<One sentence: what it is and who it's for.>

## Quickstart
<Real run command from the build file. Prerequisites (Java version, Docker) as a short list.>

## Configuration
<Env vars / application.yml keys that must be set. Table if more than a couple.>

## Project structure
<The layer/feature layout in a fenced tree. controller → service → repository, feature slices.>

## API
<Endpoint table — method, path, purpose — only if there's an HTTP surface.>

## Testing
<How to run the tests. Note Testcontainers if used — "needs Docker running".>

---
Built by [@newton_codes](https://youtube.com/@newton_codes)
```

## Skeleton B — teaching / demo README

For a tutorial repo tied to a video or post. Structure as a **teaching sequence**; explain WHY before
HOW. Assume the reader knows Java but is new to the concept.

```markdown
# <Project Name>

<badge row>

<One line: what concept this repo demonstrates, and the video/post it belongs to.>

## What you'll learn
<2-4 bullets — the concepts, in the order the code introduces them.>

## Why it matters
<1-2 sentences — the problem this concept solves. The motivation before the mechanics.>

## Run it
<The exact commands to get it running, in order. Docker compose up, run command, sample request.>

## The concept, in the code
<Walk the key files in teaching order. For each: what it does and why it's written this way.
Point to file paths so the reader can follow along.>

## Where to look next
<Related concepts, the video link, next repo in the series.>

---
Built by [@newton_codes](https://youtube.com/@newton_codes)
```

---

## Checklist before printing

- [ ] Every badge reflects something real in the repo
- [ ] Versions match the actual build file, not assumptions
- [ ] Run/build/test commands are copied from the project, not guessed
- [ ] No emoji anywhere; icons are electric-blue SVGs only
- [ ] Ends with a `Next:` step; nothing written to disk unless asked
