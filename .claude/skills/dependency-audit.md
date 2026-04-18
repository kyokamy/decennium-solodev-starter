---
name: dependency-audit
description: Audit project dependencies for staleness, vulnerabilities, and unused entries. Periodic hygiene, run monthly or before a release.
---

# Dependency audit

A monthly check on your `package.json` / `requirements.txt` / `Cargo.toml` / `go.mod`. Catches the slow rot before it becomes urgent.

## When to use

- Once a month as a hygiene chore
- Before tagging a release
- When `npm install` (or your equivalent) starts producing warnings
- When a CVE alert fires

## Steps

### 1. Detect the package manager
Look for the canonical lockfile:
- `pnpm-lock.yaml` → pnpm
- `package-lock.json` → npm
- `yarn.lock` → yarn
- `requirements.txt` / `pyproject.toml` → pip / poetry / uv
- `Cargo.lock` → cargo
- `go.sum` → go modules

### 2. Outdated check
Run the package manager's outdated command:
- `pnpm outdated --long` (or `npm outdated`, `yarn outdated`)
- `pip list --outdated` or `poetry show -o`
- `cargo outdated`
- `go list -u -m all`

Categorize the output:
- **Major bumps** (1.x → 2.x) — read the changelog before upgrading
- **Minor bumps** (1.4 → 1.5) — usually safe, batch them
- **Patch bumps** (1.4.2 → 1.4.5) — almost always safe

### 3. Vulnerability scan
- `pnpm audit` / `npm audit`
- `pip-audit`
- `cargo audit`
- `govulncheck ./...`

For each finding:
- Severity (critical / high / medium / low)
- Direct dependency or transitive?
- Is there a fixed version available?

### 4. Unused dependencies
- For Node: `npx depcheck`
- For Python: `pip-autoremove --dry-run` or `deptry .`
- For Rust: `cargo machete`
- For Go: `go mod tidy` (and check the diff)

Anything listed as unused: confirm it really is by grepping for the import. Some packages are used at runtime via plugin discovery and look unused to the static checker.

### 5. Output a report

```
Dependency audit — <date>

Outdated:
  Major:
    - react           18.2.0 → 19.0.0   (read changelog: server components changes)
    - typescript       5.3.3 → 6.0.0   (defer until tooling catches up)
  Minor / patch (safe to batch):
    - eslint           8.57.0 → 8.59.1
    - vitest           1.4.0  → 1.5.2
    - zod              3.23.0 → 3.23.8

Vulnerabilities: 0 critical, 1 high, 2 low
  HIGH — semver < 7.5.2 (transitive via @typescript-eslint)
    Fix: upgrade @typescript-eslint to 7.x

Unused:
  - lodash      (last imported in src/legacy/format.ts, file deleted in #234)
  - moment      (replaced by date-fns; safe to remove)

Recommended actions:
  1. Batch the minor/patch bumps in one PR
  2. Remove lodash + moment in a separate PR
  3. Plan the React 18 → 19 migration as a story (1-2 days)
  4. Defer TypeScript 6 until at least one major linter supports it
```

## Constraints

- **Don't auto-upgrade.** This skill REPORTS, you DECIDE. Even patch bumps occasionally break things.
- **Don't bump majors without reading the changelog.** "Compatibility" claims are often optimistic.
- **Don't remove a dependency just because the static checker says it's unused** — confirm with grep + git log first.

## What this skill does NOT do

- Doesn't perform the upgrade (do it manually, one batch at a time)
- Doesn't run a license audit (separate concern)
- Doesn't check npm package "trustworthiness" — that's a supply-chain question
