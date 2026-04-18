# BMAD Workflow — idea to PR in one terminal

> The BMAD method is an open-source agentic workflow that turns a product idea into structured epics, stories, and PR-ready implementations. This starter installs BMAD via the canonical `npx bmad-method install`, so the agents and skills you get are exactly what upstream ships — no fork, no snapshot.

Source: [github.com/bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD)

---

## The chain

```
  Idea  ─►  Brief  ─►  PRD  ─►  UX  ─►  Architecture  ─►  Stories  ─►  Code  ─►  QA  ─►  PR
            (analyst)  (PM)    (ux)    (architect)        (skill)     (dev)    (skill)
```

Each step is either an agent (a persistent persona you can talk to) or a skill (a focused workflow). You drive the chain manually — pick the next step, review its output, iterate.

---

## The 7 base agents

After running `./setup.sh`, BMAD installs these as Claude Code slash-commands:

| Agent | Slash command | What it does |
|---|---|---|
| **Analyst** | `/analyst` | Brainstorm, market context, problem framing. Output: a brief. |
| **PM** | `/pm` | Turns the brief into a PRD with user stories, success metrics, scope guardrails. |
| **UX Designer** | `/ux-designer` | Flows, wireframe-level information architecture, key interactions. |
| **Architect** | `/architect` | Stack choice, data model, integration design, ADRs. |
| **Dev** | `/dev` | Implements one story at a time, leaves trace in the codebase. |
| **Tech Writer** | `/tech-writer` | Documents the feature: README updates, changelog, user-facing docs. |
| **BMAD Master** | `/bmad-master` | Meta-agent — runs party-mode, helps you pick the next step, surfaces the right skill. |

## Useful BMAD skills (called from any agent or directly)

| Skill | What it does |
|---|---|
| `bmad-create-story` | Decompose a PRD section into one shippable story |
| `bmad-dev-story` | Implement a story end-to-end |
| `bmad-qa-generate-e2e-tests` | Generate end-to-end tests for a story |
| `bmad-code-review` | Adversarial code review on a diff |
| `bmad-sprint-planning` | Pull next stories into a sprint |
| `bmad-retrospective` | Run a sprint retrospective |
| `bmad-party-mode` | Open the multi-agent group discussion |
| `bmad-help` | Discover the rest of the catalog |

The full list and their docs live upstream — `/bmad-help` will surface them in your session.

---

## A typical session

### Day 1 — scope a new project

```
> /analyst
> I want to build a tool that helps me track which books I've read and
> generates a yearly summary I can share. Solo project, evenings only.

[analyst asks 6-8 questions, then produces a brief]

> /pm
> Take the brief above and produce a PRD. Aim for v0.1 ship in 2 weekends.

[PM produces a PRD with user stories, scope guardrails, deferred items]

> /architect
> Stack: I default to Next.js + Postgres. If something else fits better, say so.
> Deploy target: a single VPS. No serverless.

[architect produces an architecture doc, an ADR for the stack choice, a data model]
```

End of day 1: you have a brief + PRD + architecture doc, all checked into the BMAD output directory.

### Day 2 — decompose and start shipping

```
> /bmad-master
> bmad-create-story  — break the first PRD section into shippable stories.

[BMAD Master runs the create-story skill; produces story 1.1, 1.2, ...]

> /dev
> Implement story 1.1.

[dev creates the project skeleton. You review, iterate, commit.]

> /bmad-master
> bmad-qa-generate-e2e-tests  — for story 1.1.

[BMAD generates tests, identifies edge cases — or sends back to dev]
```

Repeat dev → QA per story. Move to the next story when the current one is shipped.

---

## Where the artifacts live

BMAD's installer asks you for the output folder during `./setup.sh` (default suggestion is something like `_bmad-output/`). The chain produces:

- A **brief** from the analyst
- A **PRD** from the PM
- An **architecture doc** + **ADRs** from the architect
- **Stories** from the create-story skill
- **Test plans / e2e tests** from the QA skill

These are checked into git by default. Future you (or your future collaborator) can read the whole reasoning trail without you in the room.

---

## When to skip BMAD

- **Tiny tweaks**: a typo fix doesn't need a PRD.
- **Spikes**: when you're exploring whether something is even possible, BMAD adds friction. Just hack until you know.
- **Fire**: a production incident wants action, not artifacts. Fix it, then write the postmortem.

A good rule: if the change touches more than 3 files or takes more than 30 minutes, BMAD is worth it.

---

## Party mode × the BMAD chain

The two complement each other:

- **The chain** (analyst → PM → architect → SM → dev → QA) is for *delivery* sequencing — getting from idea to shipped, one role at a time.
- **Party mode** is for *trade-off* moments — convening every BMAD agent at once when the next single-role step doesn't have an obvious answer.

Open party mode during the architect step when the stack choice is non-obvious. Open it during the PM step when scope feels wrong. The rest of the time, the single-agent chain is enough.
