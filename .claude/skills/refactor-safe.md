---
name: refactor-safe
description: Refactor in small reversible steps with the test suite green between each one. Use when changing the shape of code without changing its behavior.
---

# Refactor — safely

A refactor changes the *shape* of code without changing its *behavior*. The test suite is your safety net. The cardinal rule: never have more than one failing test at a time.

## When to use

- Renaming a function/class/module
- Splitting a large function into smaller ones
- Extracting a shared abstraction (after seeing 3+ duplications)
- Inverting a dependency
- Moving code between modules

## Pre-flight (mandatory)

Before any refactor:

1. **Tests green?** Run the test suite. If it's red, stop and fix it first. You cannot refactor on a broken tree.
2. **Coverage on the area?** If the code you're about to refactor has no tests, write one happy-path test first. Refactoring without tests is rewriting.
3. **Branch clean?** Either commit your in-flight work or stash it. Refactor commits should be atomic.

## Steps

### 1. State the goal in one sentence
"I am going to extract `generateInvoiceNumber` from `OrderService` into its own module so it can be reused by `RefundService`."

If you can't say it in one sentence, the refactor is too big — split it.

### 2. Smallest possible step
Refactors are sequences of *tiny* steps. The classic moves:
- **Extract method**: pull a block of code into a new function, call site passes args
- **Inline method**: opposite — replace a call site with the function body
- **Rename**: change a name everywhere consistently
- **Move method**: relocate a function from class A to class B
- **Replace conditional with polymorphism**: when `if (type === ...)` blocks have grown too many branches

Do **one** at a time. Each step keeps tests green.

### 3. Run tests after each step
Don't batch. If a step breaks tests, you know exactly which step broke them.

### 4. Commit per step (or per logical group)
Refactor commits read like: `refactor(orders): extract generateInvoiceNumber`. They should be reviewable in 60 seconds each.

### 5. Stop when the goal is met
Don't keep refactoring "while you're in there". Today's refactor solves today's problem.

## Output

After the refactor, summarize:

```
Refactor: <one-line goal>
Steps taken:
  1. extracted X from Y                  (commit: abc1234)
  2. renamed Z → W                       (commit: def5678)
  3. updated callers (3 files)           (commit: 9abcdef)

Tests: 127 passed (was 127 before)
Coverage: 84.3% (was 84.1%)

Next: <if there's a follow-up, name it. Otherwise: "done.">
```

## Refactor smells — back off

If you find yourself:
- Wanting to skip running the tests "just this once"
- Doing 5 things in one commit
- Touching files outside the area you said you'd touch
- Adding new behavior under the cover of "while I'm here"

…stop. Reset. Try again with smaller steps.

## What this skill does NOT do

- Doesn't add features (that's `/dev`)
- Doesn't write tests from scratch (that's the `bmad-qa-generate-e2e-tests` skill, or `/dev`)
- Doesn't decide whether the refactor is worth doing (open BMAD party mode for that)
