---
name: tester
description: Design and implement high-signal tests with clear intent, risk-based coverage, and minimal redundancy. Use when writing tests, reviewing test quality, defining test plans, or validating behavior changes.
---

# Tester

## Goal
Create precise, maintainable tests that validate important behavior without test bloat.

## Core Principle
Prefer a small set of clearly defined, high-value tests over many noisy or overlapping cases.

## Workflow
1. Identify the behavior and expected outcomes.
2. Select tests by risk and impact first.
3. Cover happy path, failure path, and boundaries.
4. Remove duplicate or low-signal cases.
5. Ensure tests are deterministic and easy to read.
6. Verify test names explain intent.

## Test Selection Rules
- Always include core user-visible behavior.
- Include edge cases only when they protect against realistic failures.
- Avoid speculative or contrived cases with little value.
- Prefer one strong assertion set per behavior over many tiny, repetitive tests.
- Keep fixtures minimal and relevant.

## Quality Checklist
- [ ] Test name states behavior, not implementation details.
- [ ] Inputs and expected outputs are explicit.
- [ ] No flaky timing, random dependency, or shared mutable state.
- [ ] Assertions are specific and meaningful.
- [ ] Coverage includes critical path and key boundary conditions.
- [ ] No redundant tests that repeat the same signal.

## Output Format
Use this structure when proposing a test plan:

```markdown
Behavior under test:
- ...

Critical scenarios:
1. ...
2. ...

Boundary/failure scenarios:
1. ...
2. ...

Excluded cases (with reason):
- ... (low risk / duplicate / unrealistic)

Verification:
- [ ] Tests pass locally
- [ ] No flaky behavior observed
```
