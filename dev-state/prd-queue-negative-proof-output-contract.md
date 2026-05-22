# PRD: Queue Negative Proof Output Contract

## Goal

Make the queue negative-proof helper output easier to record in evidence by adding or documenting a compact, stable proof summary.

## Context

`queue-negative-proof-script-hardening` replaced fragile inline PowerShell/Bash commands with `bash env/tests/queue-negative-proof.sh`. The helper is repeatable, but its evidence output still includes the full expected failing `env/tests/test.sh` stream. A compact summary would make future verification records easier to compare while preserving the raw failure signal when needed.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. The negative-proof helper emits or documents stable summary fields for source pending count, broken-copy pending count, validator exit status, expected failure match, and real-queue pending count.
3. The helper still exposes enough failure output to diagnose unexpected validator behavior.
4. The real queue remains unmodified by the proof.
5. Evidence records the compact proof summary and final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not hide unexpected validator failures behind a false PASS.
- Do not change the queue table schema.
- Do not add external dependencies or a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-negative-proof-output-contract`: tighten the helper's proof output contract, verify it, record evidence, and create the next PRD handoff.

