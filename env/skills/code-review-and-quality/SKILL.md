---
name: code-review-and-quality
description: Reviews changed code, docs, and tests for correctness, safety, maintainability, performance, and coverage. Use when `/review` is requested or before shipping.
---

# Code Review and Quality

## Overview

Review the actual diff against the accepted goal, local conventions, and quality references.

## When to Use

Use after a meaningful change, before merge or release, or when the user asks for `/review`.

Do not use as a substitute for running available tests.

## Workflow

1. Read the goal, task, proposal, and changed files.
2. Inspect correctness, edge cases, security, maintainability, performance, and tests.
3. Check docs and task status for drift.
4. Report findings by severity with file and line references.
5. Fix blocking findings or record why a finding is non-blocking.
6. Re-run relevant verification after fixes.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "Tests passed, so review is done." | Tests do not prove scope, security, maintainability, or docs sync alone. |
| "Style feedback is enough." | Prioritize behavioral bugs and missing verification. |
| "No code changed, no review needed." | Workflow and docs can still drift or overpromise. |

## Red Flags

- Findings lack concrete file references.
- Review ignores the PRD or task acceptance criteria.
- Security-sensitive changes skip security checks.
- Test gaps are not called out.

## Verification

- Findings are ordered by severity.
- Each blocking issue has a fix or explicit residual-risk decision.
- Review covers code, tests, docs, and accepted scope.
- Follow-up verification is recorded.

