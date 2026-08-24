---
name: skill-forge
description: "Scaffold a new skill for this marketplace to the repo's exact conventions — SKILL.md frontmatter with a proper trigger-rich description, a Step 0 inputs table, the SKILL_DIR convention, and optional references/scripts/templates dirs — then register it in marketplace.json. Use when creating a new skill, or say 'forge a skill', 'scaffold a skill', 'new skill for X', 'add a skill that does Y'."
---

# Skill-Forge Skill

The meta-skill: it builds new skills so the collection stays consistent as it grows. It knows this
repo's house shape for a SKILL.md and wires the new skill into the marketplace so it's live. Use it
instead of hand-copying an existing skill — that's how naming and structure drift.

`REPO_ROOT` = the `newton-codes-skills` repo root (contains `.claude-plugin/marketplace.json`).
`SKILL_DIR` = the directory containing this SKILL.md.

**Always load `SKILL_DIR/references/output-contract.md` before authoring** — the Newton Output
Contract defines what every skill is allowed to print. The new skill's output must obey it.

---

## Step 0 — Gather inputs

| Field | Required | Example |
|-------|----------|---------|
| `name` | Yes | kebab-case, matches the directory: `flyway-migration` |
| `purpose` | Yes | one sentence: what it does and when it triggers |
| `tier` | No | `simple` (SKILL.md only) or `rich` (adds references/scripts/templates). Default: `simple` |
| `inputs` | No | the fields the skill takes (becomes the Step 0 table) |

Infer `tier` from the purpose: a skill that renders/generates a file artifact is usually `rich`; a
prompt/analysis skill is `simple`.

---

## Step 1 — Study the conventions (do this every time)

Read one existing skill of the matching tier so the new one matches current house style, not a
stale memory of it:
- simple → `skills/pr-description/SKILL.md` or `skills/concept-explainer/SKILL.md`
- rich → `skills/doc-generator/SKILL.md` (scripts + templates + references)

Note the current shape: frontmatter keys, the description's third-person + trigger-phrase style, the
`## Step 0 — Gather inputs` table, `SKILL_DIR` usage, and the safety/output norms.

---

## Step 2 — Scaffold the directory

```
skills/<name>/
├── SKILL.md            # always
├── references/         # rich only — <topic>-guide.md loaded before authoring
├── scripts/            # rich only — render.sh / *.js (+ package.json if Node)
└── templates/          # rich only — the source rendered to output
```

**SKILL.md must have:**
- Frontmatter: `name:` (matches dir) and a `description:` written in third person that lists explicit
  trigger phrases and a "Use when…" clause — this is what makes the skill auto-fire.
- A one-paragraph intro.
- `## Step 0 — Gather inputs` with a `Field | Required | Example` table and sensible defaults, plus
  the house rule: pick a default, don't interrogate.
- Numbered steps for the workflow.
- Explicit output + safety norms (read-before-write, never-commit, etc. as applicable).
- For rich skills: define `SKILL_DIR` and an "always load `references/<guide>.md` before authoring" line.

Match the tone of the existing skills — direct, imperative, no filler.

**Output must satisfy the Newton Output Contract** (`references/output-contract.md`): lead with the
verdict/aggregate, terse board over prose, truncate long dumps with a stated way to get the rest,
pre-compute counts, end every run with a concrete `Next:` step, and fail loud on empty/error states.
Content skills (explainers, outlines) keep their long-form format but still lead with the point and
end with a next step.

---

## Step 3 — Register in the marketplace

Add `"./skills/<name>"` to the `plugins[0].skills` array in
`.claude-plugin/marketplace.json`, keeping the existing formatting. Verify it's valid JSON after.

---

## Step 4 — Report

Report:
- the files created
- confirmation it's registered in marketplace.json
- a reminder to reload the plugin (`/plugin`) to pick up the new skill
- for rich skills, the next step: fill in `references/` and wire `scripts/`.

Never commit. Draft the skill; the user reviews and commits.
