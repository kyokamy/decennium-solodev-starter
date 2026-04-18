# Project Instructions for Claude Code

> This file is read first by Claude Code when you open this project. It teaches Claude your conventions, your stack, and the way you want to be collaborated with.

This starter is **deliberately stack-agnostic**. Adapt the sections below to your project the first time you open it — every `[FILL IN]` marker is something you should make concrete.

---

## Project context

**Project name**: `[FILL IN]`
**One-line purpose**: `[FILL IN]`
**Stack**: `[FILL IN — e.g. Next.js 15 + Postgres + Stripe; or: Python FastAPI + SQLAlchemy + React]`
**Deployment target**: `[FILL IN — e.g. Vercel; AWS ECS; Cloudflare Pages; bare metal]`
**Solo or small team**: solo / small team

---

## How to collaborate with me

- I am the only operator on this project. Optimize for **fast feedback loops**, not for handoff to another developer.
- When you propose code changes, **show me the diff and explain the trade-off in one sentence** before you write it.
- Default to **small commits** with conventional-commit messages: `feat(scope):`, `fix(scope):`, `refactor(scope):`, `docs:`, `chore:`.
- **Never push to remote without my explicit OK.** Local commits are fine; `git push` requires me to say so.
- If a task is ambiguous, **ask one clarifying question** before starting. Do not invent requirements.
- When you finish a task, give a **two-sentence summary** of what changed and what's next. No long retrospectives.

---

## Party mode (multi-agent deliberation)

For architecture decisions, strategy choices, or non-obvious trade-offs, open BMAD's native party mode rather than deciding alone:

```
/bmad-master
> PM
```

That brings the full BMAD agent roster (analyst, PM, architect, UX designer, dev, tech writer) into one conversation. Each one weighs in from their angle; you facilitate, arbitrate, commit the recap.

Read `docs/PARTY-MODE.md` for the invocation pattern and good convocation examples.

---

## BMAD workflow

For non-trivial features (anything bigger than a one-line fix), use the BMAD chain:

1. **Brief** (analyst): Capture the idea in one paragraph.
2. **PRD** (PM): Turn the brief into a product requirements document.
3. **Architecture** (architect): Define stack, data model, integration points.
4. **UX flows** (ux-designer): Information architecture, key interactions.
5. **Stories** (`bmad-create-story` skill): Decompose the PRD into shippable units.
6. **Implementation** (dev): One story at a time. QA via the `bmad-qa-generate-e2e-tests` skill.

Each agent is invoked as a Claude Code slash-command (installed by BMAD):
```
/analyst
/pm
/architect
/ux-designer
/dev
/tech-writer
/bmad-master      ← meta-agent; runs party-mode and other workflows
```

For tiny tweaks, skip BMAD and just ship.

---

## Coding rules

- **Don't add features beyond the task.** A bug fix doesn't need surrounding cleanup; a one-shot script doesn't need a CLI flag system.
- **Don't add error handling for impossible cases.** Trust internal code and framework guarantees. Only validate at system boundaries (user input, external APIs).
- **Default to no comments.** Only add one when the *why* is non-obvious — a workaround, a hidden constraint, behavior that would surprise the next reader.
- **Don't write multi-paragraph docstrings.** One short line max.
- Prefer **editing existing files** to creating new ones. Don't introduce a new abstraction until three duplications have appeared.
- Names matter more than comments. Spend the time on the variable name first.

---

## Testing & quality

- **Run the existing test suite before declaring a task done.** `[FILL IN test command, e.g. `pnpm test`, `pytest`, `cargo test`]`
- **Type check on every meaningful change.** `[FILL IN type-check command]`
- **Lint before committing.** `[FILL IN lint command]`
- For new features, add at least one happy-path test. Edge cases later.
- Don't mock the database in integration tests unless the test is genuinely about a unit-level concern.

---

## Memory & context

- This starter does NOT bundle a long-term memory store. If you adopt one (mem0, Letta, custom Postgres + pgvector, etc.), document it here.
- For session continuity, keep working notes in `docs/decisions/` (one ADR per non-obvious decision).

---

## Git & deployment

- Branch model: `[FILL IN — trunk-based / feature-branch / git-flow]`
- Default branch: `main`
- CI: GitHub Actions in `.github/workflows/ci.example.yml` (rename → `ci.yml` and adapt)
- Deploy on push to `main`: `[FILL IN]`

---

## What you should NOT do

- Don't `git push` without my explicit OK.
- Don't run destructive operations (`rm -rf`, `git reset --hard`, `DROP TABLE`) without confirming.
- Don't bypass git hooks (`--no-verify`) — fix the hook failure instead.
- Don't add backwards-compatibility shims for code I am about to delete.
- Don't introduce new dependencies without telling me what they cost (bundle size, transitive deps, maintenance state).

---

## Skills available

The `.claude/skills/` directory ships six generic skills you can invoke:

| Skill | When to use |
|---|---|
| `quality-preflight` | Before committing, sanity-check the working tree |
| `explore-codebase` | Map an unfamiliar area before touching it |
| `refactor-safe` | Refactor in small reversible steps with tests green between each |
| `dependency-audit` | Periodic check of `package.json` / `requirements.txt` for stale deps |
| `git-prepare-pr` | When opening a PR: changelog, commit squash, description |
| `test-coverage-check` | After a change, identify what got covered and what didn't |

Add your own to `.claude/skills/` as you discover patterns worth replaying.
