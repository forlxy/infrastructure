---
name: shipping-and-launch
description: Performs release readiness checks and delivery preparation. Use when `/ship` is requested or when a completed change is ready for final handoff.
---

# Shipping and Launch

## Overview

Confirm the repository is ready to hand off, release, or commit by checking verification, risks, docs, and change history.

## When to Use

Use after implementation and review are complete, or when the user asks for `/ship`.

Do not use to skip unresolved blocking tests or unreviewed acceptance criteria.

## Workflow

1. Read the completed task, evidence, and current diff.
2. Run the broadest practical validation suite.
3. Check security, performance, accessibility, and testing references when relevant.
4. Confirm docs, changelog, and task status match the shipped behavior.
5. Record residual risks and follow-ups.
6. Prepare commit or release notes only when the workflow or user asks for them.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "It worked once locally." | Run repeatable checks and record exact commands. |
| "Known risks can stay implicit." | Surface residual risks before handoff. |
| "Release notes are optional." | If behavior changed for users or operators, summarize it. |

## Red Flags

- Uncommitted or unrelated changes are mixed into release scope.
- Changelog claims behavior not covered by evidence.
- Security or performance checklists are ignored for relevant changes.
- Failed verification is hidden as a minor note.

## Verification

- Validation commands and results are recorded.
- Docs and release notes match the diff.
- Residual risks and follow-ups are explicit.
- Worktree or commit status is documented.

