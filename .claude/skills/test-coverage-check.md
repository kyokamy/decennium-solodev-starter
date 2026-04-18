---
name: test-coverage-check
description: After a code change, identify what got covered and what didn't. Surfaces the gaps without demanding 100%.
---

# Test coverage — what got covered, what didn't

Coverage isn't a quality target — it's a gap detector. The question is never "what's the percentage?", it's "is the path I just wrote actually exercised?".

## When to use

- After implementing a new feature or fixing a bug
- After a refactor (coverage shouldn't drop; it might rise as you remove dead code)
- Before a release, on the diff between this release and the last

## Steps

### 1. Detect the test runner
Look in `CLAUDE.md` for the test command. If absent, infer from project files:
- `vitest.config.*` / `jest.config.*` → vitest / jest (Node)
- `pyproject.toml` with `[tool.pytest]` → pytest
- `Cargo.toml` → `cargo test` + `cargo tarpaulin` for coverage
- `go.mod` → `go test ./... -cover`

### 2. Run with coverage

Common commands:
- `pnpm test --coverage`
- `pytest --cov=src --cov-report=term-missing`
- `cargo tarpaulin --out Stdout`
- `go test ./... -coverprofile=coverage.out && go tool cover -func=coverage.out`

### 3. Focus on the diff, not the total

Whatever the global percentage is, what you care about is the *new code* you just wrote.

If your tooling supports diff coverage (e.g. `pytest-cov` with `--cov-report=term-missing`, codecov reports), use it. Otherwise:
- List the files in the diff: `git diff --name-only main..HEAD`
- For each file in the diff, look up its coverage in the report
- Flag files where coverage dropped, OR where the new lines are not exercised

### 4. Triage the gaps

For each uncovered new line, classify:
- **Should be covered**: happy path or known failure mode → write a test
- **Hard to cover but worth it**: edge case requiring fixtures → write a test (it's worth the effort)
- **Defensive code that "shouldn't happen"**: probably should be removed (per CLAUDE.md guidance: don't add error handling for impossible cases)
- **Genuinely throwaway**: e.g. a one-shot migration script — leave it, but note the decision

### 5. Output

```
Coverage check — diff against main

Files in diff: 7
Files with new uncovered lines: 3

src/orders/refund-service.ts        85% → 81% (4 new lines uncovered)
  Lines 42-45: error path when Stripe returns null
  → Should add a test (mock Stripe to return null)

src/orders/__tests__/refund-service.test.ts  (new file)
  Coverage: 92% (the new test file itself, mostly setup uncovered — fine)

src/utils/format-currency.ts        90% → 86% (2 new lines uncovered)
  Lines 18-19: edge case for currency = "BTC"
  → Should add a test (BTC formatting is real, not dead code)

Recommendation: 2 tests to add before merge. Estimated 15 min.

Total coverage: 84.7% → 84.4% (acceptable, mostly displaced by new
implementation lines, not test removal)
```

## What this skill does NOT do

- Doesn't enforce a coverage threshold (that's a CI policy, not a per-task concern)
- Doesn't write the missing tests (use the `bmad-qa-generate-e2e-tests` skill or `/dev`)
- Doesn't warn about coverage going up (rising coverage is good — celebrate quietly, don't print a banner)
