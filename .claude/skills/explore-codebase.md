---
name: explore-codebase
description: Map an unfamiliar area of the codebase before touching it. Produces a one-page mental model with key files, entry points, and dependencies.
---

# Explore codebase

When you (or Claude) need to touch unfamiliar code, do not start editing. Map the territory first.

## When to use

- New project you just opened
- Unfamiliar module within a project you know
- After a long break from a project
- Before a refactor

## Steps

### 1. Get the shape
- Read the top-level `README.md` if it exists
- Read `CLAUDE.md`
- `ls` the top of the repo. Note the obvious entry points (e.g. `src/index.ts`, `cmd/main.go`, `app/page.tsx`)

### 2. Find the entry points
For the area you're about to touch, find:
- The file that *starts* the relevant code path (a route handler, a CLI command, a cron job, an event listener)
- The file that *exposes* the public API of this area (an `index.ts`, a `__init__.py`, a `mod.rs`)

### 3. Trace one path
Pick the most representative request/command/task in this area. Trace it from entry to exit:
- Where does it enter the system?
- What does it call?
- Where does it persist or return?
- What logs or telemetry does it emit?

You don't need to understand every line. You need to understand the *shape*.

### 4. Identify the dependencies
For this area, list:
- External services it calls (APIs, databases, queues)
- Internal modules it imports from
- Config values it reads
- Tests that exercise it

### 5. Output the mental model
Produce a single markdown block:

```markdown
## Mental model: <area name>

### Entry points
- `path/to/file.ts:42` — function that starts the flow

### Hot path
1. Request enters at <entry>
2. <module-A> validates input
3. <module-B> queries <database>
4. <module-C> formats response

### Dependencies (in)
- <module>, <module>

### Dependencies (out)
- <database>, <external API>, <queue>

### Tests
- `path/to/tests/...` — <what they cover>

### Things to be careful of
- <any gotcha you spotted while reading>
```

That output goes in your task notes (or the PR description) so the next person — including future you — has a starting point.

## What this skill does NOT do

- Doesn't write code
- Doesn't run the code
- Doesn't propose changes
- Doesn't try to be exhaustive — coverage of the *important* parts beats coverage of all parts
