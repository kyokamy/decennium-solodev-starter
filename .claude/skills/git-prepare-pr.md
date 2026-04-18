---
name: git-prepare-pr
description: Prepare a clean PR: review the branch, write a meaningful description, and produce a checklist. Run this before clicking "Create PR".
---

# Git — prepare a PR

A PR is a contract between you, your reviewer (often future you), and the audit log. This skill makes sure that contract is legible.

## When to use

- Before opening a PR
- When the PR description box is empty and you're tempted to write "see commits"

## Steps

### 1. Survey the branch

Run, in order:
```bash
git log --oneline main..HEAD          # commits on this branch
git diff --stat main..HEAD             # files changed, lines +/−
git diff main..HEAD                    # actual changes
```

Note:
- Number of commits
- Files touched (any surprises? files outside the area you intended?)
- Total lines added/removed
- Any commits with vague messages ("wip", "fix", "stuff") that should be reworded or squashed

### 2. Decide on commit hygiene

Three possible actions:
- **Leave commits as-is** if each one is a coherent step (the ideal)
- **Squash** if commits are noisy ("typo fix", "lint", "wip") — group into 1-3 meaningful commits
- **Reword** if commit messages are bad but the boundaries are right

Do not auto-rebase / squash without confirming with the operator. Rebasing public branches is a destructive operation.

### 3. Write the PR description

Use this template:

```markdown
## Summary
<2-4 bullet points: what changed and why. NOT what files were touched.>

## Why
<1-2 sentences on the user-facing or infra-facing motivation. If there's a
linked issue, link it.>

## Approach
<2-4 sentences on the technical approach. Name the trade-off you chose and
the alternative you rejected.>

## Test plan
- [ ] <happy path covered by automated test>
- [ ] <edge case covered by automated test>
- [ ] <manual verification step, if any>
- [ ] CI green

## Risks / things to watch
<1-2 sentences on what could go wrong post-merge, or what to monitor.
"None" is a valid answer.>

## Out of scope
<Anything reviewers might expect but won't find here. Prevents bikeshedding.>
```

### 4. Generate a title

PR title rules:
- ≤ 70 characters
- Conventional-commit prefix (`feat:`, `fix:`, `refactor:`, `docs:`, `chore:`)
- Imperative mood ("add user export", not "adds user export" or "added user export")
- Specific noun phrase, not category ("add CSV export to user list", not "improve user list")

### 5. Self-review checklist

Before clicking "Create PR", confirm:
- [ ] Branch builds locally (`pnpm build`, `cargo build`, etc.)
- [ ] Tests pass locally
- [ ] Lint + typecheck pass locally
- [ ] No secrets / API keys in the diff (search for `sk_`, `pk_`, `Bearer`, `password`, `token`)
- [ ] No `console.log`, `print()`, `dbg!()`, `debugger` left behind
- [ ] No commented-out code (delete it; git remembers)
- [ ] No TODO without a linked issue
- [ ] Commits are clean (per step 2)

### 6. Optional — generate the `gh pr create` command

If using GitHub CLI:

```bash
gh pr create --title "<title>" --body "$(cat <<'EOF'
<the description from step 3>
EOF
)"
```

Show this to the operator. Do NOT run it without explicit OK — opening a PR is a public action.

## What this skill does NOT do

- Doesn't push the branch (do that manually if it isn't pushed)
- Doesn't open the PR (you confirm + open)
- Doesn't approve or merge anything
- Doesn't bypass branch protection or signing requirements
