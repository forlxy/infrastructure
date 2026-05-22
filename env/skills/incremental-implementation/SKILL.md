---
name: incremental-implementation
description: Implements planned tasks in small verified slices. Use when `/build` is requested or when executing an existing task plan.
---

# Incremental Implementation

## Overview

Build one task slice at a time, keeping code, tests, docs, and task status synchronized.

## When to Use

Use when a task plan exists and the user wants implementation.

Do not use to invent scope that is not in the accepted spec or task plan.

## Workflow

1. Read `docs/tasks.md`, the PRD, and relevant design notes.
2. Select the next unblocked task.
3. Confirm acceptance criteria, owned files, and verification.
4. Prefer TDD: add or update the focused test first when practical.
5. Implement the smallest change that satisfies the task.
6. Run focused verification, then broader checks when risk justifies it.
7. Update task status and evidence only after verification passes.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "Batching tasks is efficient." | Batch only when tasks are inseparable and reviewed together. |
| "Docs can wait." | Update docs when behavior or workflow contracts change. |
| "A passing build is enough." | Prove the specific acceptance criteria. |

## Red Flags

- Starting a later task before a prerequisite is verified.
- Changing files outside the task without revising scope.
- Marking tasks done before tests or evidence exist.
- Fixing unrelated issues without recording scope change.

## Verification

- Focused tests or checks cover the task behavior.
- Broad checks run or skipped checks have a recorded reason.
- Task status matches verified reality.
- Evidence links criteria, files, checks, and residual risks.

