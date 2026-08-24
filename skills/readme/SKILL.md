---
name: readme
description: "Generate a polished, brand-styled README.md for a project by reading what's actually there — build file, package structure, entry points, endpoints — and writing it up in your house style: shields.io badges and tasteful SVG icons in the brand palette, never emoji. Structures demo/tutorial repos as a teaching sequence. Use when asked to write a README, generate a readme, 'document this repo', 'readme for this project', or 'make a proper README for X'."
---

# README Skill

Reads the project, then drafts a `README.md` that matches your brand and conventions. It documents
what exists — it does not invent features. Output is markdown to review before saving. Never touches
git.

`SKILL_DIR` = the directory containing this SKILL.md.

Load `SKILL_DIR/references/readme-guide.md` before writing — it holds the badge set, the SVG icon
recipe, and the two section skeletons (service/library vs. teaching/demo).

---

## Step 0 — Read the project first

Never write a README from the prompt alone. Inspect the repo:

```bash
ls -la
cat pom.xml build.gradle build.gradle.kts package.json go.mod 2>/dev/null
git remote get-url origin 2>/dev/null
```

Then pull the specifics the README needs:
- **What it is** — from the build file (artifact name, description), the main class / entry point
- **Stack + versions** — Java/Spring Boot/Docker versions, key dependencies (drives the badges)
- **How to run** — the build tool's run command, any `docker-compose.yml`, required env vars
- **Structure** — the package layout (`controller → service → repository`), feature slices
- **Endpoints** — scan `@RestController` / route definitions for the API surface, if any

If the repo is empty or unreadable, say so and stop — name what's missing (`No build file found;
point me at the project root`).

---

## Step 1 — Pick the shape

Two skeletons live in the reference. Choose by what the repo is:

- **Service / library README** — a real project someone will run or depend on. Lead with what it
  does, badges, quickstart, config, structure.
- **Teaching / demo README** — a tutorial repo tied to a video or post. Structure it as a **teaching
  sequence**: what it is → why it matters → run it → the concept being taught → where to look in the
  code. Explain WHY before HOW. (Per the content-creation rules — the audience is following along.)

Infer from the repo (a `CLAUDE.md` marking it a demo, a video/outline file, thin business logic) but
prefer the teaching shape for anything that's clearly content.

---

## Step 2 — Write it in the house style

Follow `references/readme-guide.md`. Non-negotiables:

- **No emoji pictographs. Ever.** Polish comes from shields.io badges and electric-blue SVG icons, not 🚀✅.
- **Badges** in the brand palette (`labelColor=12121f`, `color=2563eb`, `style=flat-square`) — build
  status, Java version, Spring Boot version, license. Only badges that reflect reality.
- **Section-heading icons** via the Iconify API in electric blue (`color=%232563eb`) so they stay visible
  on GitHub's light *and* dark themes. Tasteful — not one on every heading.
- **Author block** for `@newton_codes`.
- Real commands only — copy the actual run/build/test commands from the project, don't guess.
- Match the project's own naming; no invented module names.

---

## Step 3 — Output

Print the full README markdown to the terminal, fenced, ready to review. Do **not** write
`README.md` unless asked — offer it as the next step. Never commit or push.

```
━━━ README.md ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# <Project Name>

<badges row>
...
```

Close with the next step: `Next: save this to README.md, or tell me what to adjust.`
