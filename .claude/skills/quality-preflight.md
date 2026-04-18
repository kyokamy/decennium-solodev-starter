---
name: quality-preflight
description: Sanity-check the working tree before a commit. Runs the project's lint, typecheck, and test commands declared in CLAUDE.md, summarizes failures actionably.
---

# Quality preflight

A 60-second check before you commit. Catches the obvious stuff so the CI doesn't have to.

## When to use

- Before any `git commit -m "..."` on a non-trivial change
- Before opening a PR
- After a refactor, even if the change "feels safe"

## Steps

### 1. Read the project commands
Read `CLAUDE.md` and find the lint, typecheck, and test commands. If any are marked `[FILL IN]`, stop and ask the user to set them — don't guess.

### 2. Run them in order, fail fast
```
1. lint     → fastest, fails most often, fix style first
2. typecheck → catches structural breaks
3. test     → slowest, run last
```

If a step fails, stop and report. Don't run the slower steps on a broken tree.

### 3. Report
For each step that failed, surface:
- The command that failed
- The first 5-10 lines of output (not the full log)
- A one-line interpretation: "this looks like a missing import" / "this is a type mismatch on the new function signature"

For each step that passed, one line: `✅ lint`, `✅ typecheck (1.2s)`, `✅ tests (24 passed, 1.4s)`.

### 4. Optional — git status check
At the end, run `git status` and flag:
- Untracked files that look like they should be staged
- Files in `.gitignore`-able locations (`node_modules/`, `dist/`, `*.log`) that aren't ignored
- Empty directories (might be missing a `.gitkeep`)

## Output format

```
Preflight summary:
✅ lint         (340ms)
✅ typecheck    (4.1s)
❌ tests        (12 passed, 2 failed)

Failures:
  src/users/__tests__/user-service.test.ts
    × should reject duplicate email
        Expected: throw ValidationError
        Got: undefined
        → Likely the new uniqueness constraint isn't wired into createUser()

Recommendation: fix the failing test before committing.
```

## What this skill does NOT do

- Doesn't run a security audit (use `dependency-audit` for that)
- Doesn't check coverage (use `test-coverage-check`)
- Doesn't format code (do that on save in your editor)
- Doesn't push to remote (you decide that)
