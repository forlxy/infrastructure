---
name: code-simplification
description: Simplifies existing code or workflow documents without changing behavior. Use when `/simplify` is requested or complexity blocks maintainability.
---

# Code Simplification

## Overview

Reduce complexity while preserving behavior and public contracts.

## When to Use

Use when code or docs are duplicated, over-abstracted, hard to review, or explicitly targeted by `/simplify`.

Do not use to redesign product behavior under the label of cleanup.

## Workflow

1. Identify the smallest complexity hotspot.
2. Record current behavior and verification before editing.
3. Prefer deletion, then consolidation, then refactoring.
4. Keep public interfaces stable unless the task explicitly allows change.
5. Run behavior-preserving checks after each meaningful edit.
6. Document any intentionally deferred complexity.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "This is a good time to redesign it." | Redesign needs a spec; simplification preserves behavior. |
| "A broad cleanup is harmless." | Broad cleanup increases review risk; slice it. |
| "No tests exist, so just inspect it." | Add characterization or smoke checks when practical. |

## Red Flags

- Public behavior changes without accepted scope.
- Large rename-only diffs mixed with logic changes.
- Deleted edge-case handling without evidence it is obsolete.
- Verification is weaker after simplification.

## Verification

- Before and after behavior is equivalent for accepted paths.
- Diff removes or clarifies complexity.
- Tests or smoke checks pass.
- Remaining complexity is recorded if relevant.

