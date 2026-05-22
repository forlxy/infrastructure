# PRD: Next Iteration Requirement Handoff

## Goal

Make autonomous `/auto` and `workflow-orchestrator` iterations preserve momentum by writing a concrete next requirement document at the end of every verified iteration, then starting the following iteration from that requirement instead of rediscovering from scratch.

## Context

The current workflow can reach `closed_no_more_prd` after clean discovery. The user now requires persistent looping: every iteration must produce a new requirement document that marks the next requirement, and the next iteration must begin from that new requirement.

## Acceptance Criteria

1. `workflow-orchestrator` explicitly requires a next requirement document before an autonomous iteration stops or hands off.
2. `/auto` command instructions include the next-requirement handoff rule.
3. Structure validation checks that the orchestrator skill and `/auto` command keep this rule documented.
4. The work queue records the current handoff slice and the next requirement document.
5. Evidence records verification commands, changed files, traceability, residual risks, and the created next requirement.
6. This iteration creates a new PRD for the next iteration and does not implement it in the same iteration.

## Non-goals

- Do not add runtime dependencies.
- Do not implement the next iteration's requirement in this iteration.
- Do not replace the existing queue table format.

## Slice

`next-iteration-requirement-handoff`: update workflow docs and tests, record evidence, and create the next PRD handoff document.

