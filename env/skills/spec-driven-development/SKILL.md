---
name: spec-driven-development
description: Creates a focused spec or PRD from a user request. Use when starting a new feature, project, or meaningful behavior change before planning implementation.
---

# Spec-Driven Development

## Overview

Turn a rough request into a clear Markdown spec with goals, scope, acceptance criteria, constraints, and open questions.

## When to Use

Use when the user asks for `/spec`, describes a new feature, or needs requirements clarified before planning.

Do not use for tiny edits that already have explicit acceptance criteria.

## Workflow

1. Read the user request and relevant existing docs.
2. Identify the user goal, target users, non-goals, constraints, dependencies, and risks.
3. Ask only blocking questions; otherwise record assumptions.
4. Write or update the project spec document, normally `docs/prd.md`.
5. Include measurable acceptance criteria and verification ideas.
6. Stop before implementation unless the user explicitly continues into planning or building.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "The request is obvious." | Still write observable acceptance criteria. |
| "I can code first and document later." | Specs prevent drift; document the target before implementation. |
| "Questions are always safer." | Ask only when ambiguity changes scope, risk, or user value. |

## Red Flags

- No acceptance criteria.
- Non-goals are missing for broad requests.
- The spec promises implementation details without validating constraints.
- Assumptions are hidden in prose instead of listed.

## Verification

- Spec names the goal and primary user.
- Acceptance criteria are testable.
- Scope and non-goals are explicit.
- Open questions or assumptions are recorded.
- Next step is clear: plan, build, or wait for confirmation.
