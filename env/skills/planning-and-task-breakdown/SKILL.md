---
name: planning-and-task-breakdown
description: Breaks an approved spec or PRD into ordered implementation tasks. Use when planning work before coding or when `/plan` is requested.
---

# Planning and Task Breakdown

## Overview

Convert an approved spec into small, dependency-aware tasks that can be implemented and verified one at a time.

## When to Use

Use after a PRD/spec exists, or when the user asks for `/plan`.

Do not use when requirements are still unclear enough to change the product direction; go back to spec first.

## Workflow

1. Read the PRD, design notes, and existing task file.
2. Map every acceptance criterion to at least one task.
3. Split work by independently verifiable behavior.
4. For each task, record value, acceptance criteria, owned files, dependencies, verification, and rollback.
5. Order tasks by dependency and risk.
6. Write or update `docs/tasks.md`.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "One large task is faster." | Large tasks hide dependencies and make review weaker. |
| "Tests can be a later task." | Attach tests to the behavior they prove. |
| "Cleanup can stay vague." | Expand cleanup into concrete changes or remove it. |

## Red Flags

- Tasks say "wire up", "finish", or "polish" without done signals.
- Two tasks edit the same shared file without sequencing.
- Acceptance criteria are not mapped to tasks.
- Verification is "manual check" when an automated check is practical.

## Verification

- Every PRD acceptance criterion is covered or explicitly deferred.
- Tasks have dependencies and execution order.
- Each task has concrete verification.
- File ownership and likely conflict points are listed.

