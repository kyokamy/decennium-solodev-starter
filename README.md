# Decennium Solo-Dev Starter

> A neutral, opinionated starting point for solo developers who use **Claude Code** with the **BMAD Method**.
> Plug-and-play repository scaffold that gets you from idea to first epic in under 30 minutes.

[![Built with Claude Code](https://img.shields.io/badge/Built_with-Claude_Code-7c3aed)](https://claude.com/claude-code)
[![BMAD Method](https://img.shields.io/badge/Method-BMAD-16c47f)](https://github.com/bmad-code-org/BMAD-METHOD)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue)](LICENSE)

---

## What you get

- A **curated `CLAUDE.md`** that teaches Claude Code your project conventions from day one
- **The canonical BMAD installer** wired into a one-shot `setup.sh` — no fork, no snapshot, you always get the current upstream
- **BMAD's 7 base agents** (analyst, PM, architect, UX designer, dev, tech writer, BMAD master) installed as Claude Code slash-commands by the installer
- **BMAD's native party-mode** for multi-agent group discussion on hard decisions
- **6 generic productivity skills** (preflight, explore, refactor-safe, dependency audit, PR prep, test coverage) — these *are* part of the starter
- **4 docs** that walk you from the first command to a shippable epic

Everything is generic. Nothing references the kit's authors' projects, stack, or domain.

---

## Who this is for

You write software solo (or as a small team) and want to:

- Stop reinventing your AI coding workflow on every new project
- Get the value of multi-agent planning without spending a week wiring it up
- Ship epics, stories, and PRs that your future self can read

Not for: large team workflows, anything requiring custom IDE plugins, or projects where you don't use Claude Code.

---

## Quick start

```bash
# 1. Use this template to create your repo (GitHub: "Use this template" button)
#    Or clone it manually:
git clone https://github.com/your-org/decennium-solodev-starter my-new-project
cd my-new-project
rm -rf .git && git init

# 2. Install BMAD with our overlay
./setup.sh

# 3. Open the project in Claude Code
claude

# 4. Start your first epic
> /bmad-master
> PM
> I want to build [your one-line idea]. Help me scope it.
```

That's it. Party mode opens with the full BMAD agent roster (analyst, PM, architect, UX designer, dev, tech writer) and you facilitate the discussion that scopes your project.

---

## Repository layout

```
decennium-solodev-starter/
├── CLAUDE.md                       ← project instructions Claude Code reads first
├── README.md                       ← you are here
├── setup.sh                        ← installs BMAD + applies our overlay
│
├── docs/
│   ├── GETTING-STARTED.md          ← first project, end-to-end
│   ├── PARTY-MODE.md               ← BMAD's multi-agent group discussion
│   ├── BMAD-WORKFLOW.md            ← idea → PRD → epic → story → ship
│   └── CUSTOMIZE.md                ← swap agents, add skills, tune for your stack
│
├── .claude/
│   ├── commands/                   ← BMAD installer populates this (slash-commands)
│   ├── skills/                     ← 6 generic productivity skills (shipped here)
│   └── settings.example.json       ← copy → settings.local.json, edit
│
└── .github/workflows/
    └── ci.example.yml              ← lint + test scaffold (CI starter)
```

---

## What's party-mode?

A BMAD-native workflow that brings every installed BMAD agent into one conversation. Analyst, PM, architect, dev, QA, UX designer, tech writer — each weighs in on the question on the table from their own angle. You facilitate, arbitrate, commit the recap.

Read [`docs/PARTY-MODE.md`](docs/PARTY-MODE.md) for the invocation pattern and the agent roster.

---

## What's BMAD?

The [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD) is an open-source agentic workflow that turns a product idea into structured epics → stories → PR-ready implementations. This starter doesn't fork or vendor BMAD — `setup.sh` runs the canonical `npx bmad-method install`, so you always get the current upstream version with full Claude Code slash-command integration.

Read [`docs/BMAD-WORKFLOW.md`](docs/BMAD-WORKFLOW.md) for the canonical idea-to-PR loop.

---

## License

MIT — fork it, ship it, sell what you build with it. Attribution welcome but not required.

Built by [Decennium Labs](https://decennium-labs.com) — an independent lab building tools for solo developers.
