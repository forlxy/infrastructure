---
name: test-driven-development
description: Designs, adds, and runs tests for changed behavior. Use when `/test` is requested or when implementation needs focused verification.
---

# Test-Driven Development

## Overview

Use tests to clarify expected behavior, catch regressions, and keep implementation changes verifiable.

## When to Use

Use before or during implementation, after bug fixes, or when the user asks for `/test`.

Do not use to chase arbitrary coverage percentages without risk-based value.

## Workflow

1. Identify behavior, risk, and failure modes to verify.
2. Choose the smallest useful test level: unit, integration, contract, CLI, UI, or smoke.
3. Add a failing or coverage-improving test when practical.
4. Implement or adjust code until the test passes.
5. Run focused checks, then broader checks appropriate to the change.
6. Record skipped checks and residual risk.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "This is too small to test." | At least run the relevant existing check and record why no new test is needed. |
| "Manual inspection is enough." | Prefer deterministic checks for repeatable behavior. |
| "Coverage percent proves quality." | Prioritize critical paths and accepted behavior. |

## Red Flags

- Tests depend on ordering, network, or real credentials without isolation.
- Tests assert implementation details instead of behavior.
- Snapshots are updated without inspecting the behavior change.
- Failing tests are reclassified as flaky without evidence.

## Verification

- Test intent maps to an acceptance criterion or risk.
- Tests are repeatable and can fail for the right reason.
- Commands and results are recorded.
- Uncovered critical paths are documented as follow-ups or residual risks.

