# Customize — adapt this starter to your stack and habits

> The defaults are opinions, not laws. Here's how to swap, extend, or strip parts to match your actual workflow.

---

## CLAUDE.md

Edit it in place. The `[FILL IN]` markers are the bare minimum to make Claude Code project-aware:

- **Project name + one-line purpose** — Claude refers back to these to stay on-mission
- **Stack** — let Claude know whether it's writing Go or Rust before it autocompletes
- **Test / lint / type-check commands** — so the `quality-preflight` skill works without you spoon-feeding commands
- **Git & deploy conventions** — branch model, who can push where

Add sections as needed. Common additions:
- *Glossary* — terms unique to your domain
- *External services* — Stripe? Sentry? Auth0? List them with versions
- *Data privacy* — if you have any GDPR / HIPAA / PCI constraints, name them up front

---

## Party mode (BMAD-native)

Party mode is provided by BMAD itself — there's no custom config in this starter to maintain. The agents in the room come from your installed BMAD modules and from the manifest at `_bmad/_config/agent-manifest.csv`.

### Drop an agent from the roster

If a particular agent never speaks usefully for your project (e.g. UX designer for a pure CLI tool), comment its row out of `agent-manifest.csv`. Party mode will skip it.

### Add a custom agent

Two paths:
- **Install another BMAD module** (industry-specific add-ons exist on the BMAD repo). Run BMAD's update command and the new agents appear in the manifest.
- **Write your own agent** in `_bmad/<your-module>/agents/<name>.md`. Re-run `bmad-method install` (or its update equivalent) so the manifest picks it up.

### Tune an agent's voice

Open the agent's `.md` file in `_bmad/<module>/agents/` and adjust the `<persona>` / `<principles>` / `<communication-style>` blocks. Changes take effect the next time you start a party-mode session.

Avoid forking BMAD itself — keep your customizations in the agent files and the manifest, so future BMAD upgrades stay safe.

---

## Skills (`.claude/skills/`)

The 6 default skills are deliberately generic. Add your own as you discover patterns worth replaying.

A skill is a markdown file with:
- A clear *when to use this* section at the top
- Step-by-step instructions for Claude
- An expected output format

Good candidates for skills you'll add over time:
- *Database migration safety check* — for projects with a real DB
- *Stripe webhook test fixture* — if you're doing payments
- *Image asset optimization* — for content-heavy sites
- *Onboarding new contributor* — once you have collaborators

Keep skills tight. A skill that's 200 lines isn't a skill — it's a runbook. Move it to `docs/runbooks/` and reference it from a smaller skill.

---

## BMAD agents (`.claude/commands/`)

BMAD's installer drops the slash-commands here. The 7 base agents (analyst, PM, architect, ux-designer, dev, tech-writer, bmad-master) are installed by the canonical `npx bmad-method install`. You can:

- **Disable an agent** by deleting its command file (e.g. drop `/ux-designer` for a pure CLI project)
- **Edit an agent's instructions** to bias it toward your conventions — but ideally edit the source file in your installed BMAD tree, not the slash-command stub, so re-installs don't wipe your tweaks
- **Add a custom slash-command** by creating a new `.md` file alongside the BMAD ones — they coexist without conflict

If you make substantial edits to BMAD itself (not just configuration), keep a CHANGELOG of what you changed — future BMAD upgrades will need that context.

---

## Stack-specific tuning

### Next.js / TypeScript projects

In `CLAUDE.md`, set:
```
test command: pnpm test
type-check: pnpm typecheck
lint: pnpm lint
```

Add a skill: `next-page-route-check.md` that confirms a new route exports the right metadata, has loading + error boundaries, and respects your i18n setup.

### Python / FastAPI projects

In `CLAUDE.md`, set:
```
test command: pytest
type-check: mypy .
lint: ruff check .
```

Add a skill: `pydantic-schema-review.md` that walks any new schema for validation gaps.

### Go projects

In `CLAUDE.md`, set:
```
test command: go test ./...
type-check: go vet ./...
lint: golangci-lint run
```

Add a skill: `goroutine-leak-check.md` for any new concurrent code.

---

## CI (`.github/workflows/ci.example.yml`)

Rename to `ci.yml` and adapt:

- Replace the placeholder `lint`, `test`, `typecheck` commands with your real ones
- Add a `build` step if your project has one
- Add a `deploy` step if you want push-to-main auto-deploy
- Pin GitHub Actions to specific SHAs (not `@v4` floating tags) for supply-chain hygiene

---

## When to fork rather than customize

If you find yourself rewriting more than half the starter, you've probably outgrown it. That's fine — fork it, strip what you don't need, and make it yours. The starter is a launchpad, not a framework.
