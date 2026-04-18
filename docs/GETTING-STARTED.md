# Getting started — your first project end-to-end

> A 30-minute walkthrough that takes you from "I just cloned this starter" to "I have a brief, a PRD, and an architecture doc for my new project". No code yet — just the planning chain.

---

## Prerequisites

- **[Claude Code](https://claude.com/claude-code)** installed and authenticated
- **Node.js** 22+ and **pnpm** 9+ (or npm 10+ if you prefer)
- A new, empty git repository (or use this one as a template)

---

## Step 1 — Clone or use as template (2 min)

**Option A — GitHub template** (recommended)
1. Click *"Use this template"* on the GitHub repo page
2. Name your new repo
3. Clone locally

**Option B — Manual clone**
```bash
git clone https://github.com/your-org/decennium-solodev-starter my-new-project
cd my-new-project
rm -rf .git
git init
git add . && git commit -m "chore: initial scaffold from decennium-solodev-starter"
```

---

## Step 2 — Install BMAD with our overlay (3 min)

```bash
./setup.sh
```

This will:
- Run `npx bmad-method install` (BMAD's canonical installer — pulls latest from npm)
- Copy `.claude/settings.example.json` → `.claude/settings.local.json` if missing

The installer is interactive — it asks you which modules to install (default: `bmm`), your skill level, your communication language, and your Claude Code integration preferences. Pick what fits.

Verify after install:
```bash
ls .claude/commands/      # should contain BMAD slash-commands installed by the installer
ls .claude/skills/        # should contain the 6 starter skills (already shipped)
```

---

## Step 3 — Open the project in Claude Code (1 min)

```bash
claude
```

When Claude starts, it will read `CLAUDE.md` first — that file teaches it your project conventions. **Skim `CLAUDE.md` once and fill in the `[FILL IN]` markers** for your specific project (project name, stack, etc.) before continuing.

---

## Step 4 — Open party mode to scope your project (5-10 min)

In your Claude Code session:

```
> Read CLAUDE.md, then:
> /bmad-master
> PM
> I want to build [your one-line idea]. I'm solo, evening hours, my hard
> constraint is [budget / timebox / tech]. Help me see the trade-offs
> before I commit to anything.
```

The full BMAD agent roster weighs in — analyst, PM, architect, UX designer, dev, tech writer — each from their own angle.

**Make a decision.** Even a tentative one. Write the *why* in two sentences. Save the recap. Party mode's job is done.

(Type `DA` or `goodbye` to exit party mode cleanly.)

---

## Step 5 — Run the BMAD planning chain (10-15 min)

Now formalize the outcome through the BMAD chain:

```
> /analyst
> Based on the party-mode discussion above, capture this in a proper brief.
```

Iterate with the analyst (it will ask 6-8 clarifying questions). When the brief feels right:

```
> /pm
> Take the brief and produce a v0.1 PRD. Aggressive scope cuts welcome.
```

Then:

```
> /architect
> Architecture for the PRD. Solo-dev constraints; pick the boring stack unless
> a more interesting choice is clearly justified.
```

End of step 5: you have a brief, a PRD, and an architecture doc in BMAD's output folder. Commit them.

---

## Step 6 — Decompose into stories and ship the first one (variable)

```
> /bmad-master
> bmad-create-story  — break the first PRD section into shippable stories.

> /dev
> Implement story 1.1.

> /bmad-master
> bmad-qa-generate-e2e-tests for story 1.1.
```

Loop until the first epic ships. Then take a break — you've earned it.

---

## What good looks like at this point

After the first session, you should have:

- ✅ `CLAUDE.md` filled in for your project
- ✅ A party-mode recap saved (paste it into a working notes file)
- ✅ A brief, a PRD, and an architecture doc in BMAD's output folder
- ✅ At least story 1.1 implemented and committed
- ✅ A clear answer to "what is the next thing I'm building?"

If you have all six, you're set up better than most teams.

---

## Common stumbles

**The analyst keeps asking questions and never produces the brief.**
That's a sign your idea isn't crisp yet. Write 2-3 sentences answering "who is this for and what does it let them do?", paste that, and ask the analyst to work from those.

**The PRD feels too big for evenings-only.**
Tell the PM: "Cut scope by half. What's the smallest version that proves the thesis?" Repeat until it fits your time budget.

**The architect picks something I've never used.**
Push back. Tell it you want the boring stack: "Pick what I already know. Justify a new tool only if there's a 10x argument."

**The dev produces too much code at once.**
Ask for it story-by-story, one commit per story. If a story is too big, ask the SM to split it further.

---

## Next steps

- Read [`PARTY-MODE.md`](PARTY-MODE.md) — BMAD's multi-agent group discussion
- Read [`BMAD-WORKFLOW.md`](BMAD-WORKFLOW.md) — the full BMAD chain
- Read [`CUSTOMIZE.md`](CUSTOMIZE.md) — adapt this starter to your stack and habits
