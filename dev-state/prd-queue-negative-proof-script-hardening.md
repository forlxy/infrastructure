# PRD: Queue Negative Proof Script Hardening

## Goal

Create a cleaner, repeatable way to run queue-validation negative proofs without relying on fragile PowerShell-to-Bash inline quoting.

## Context

`queue-validation-negative-proof-retry` captured the required failure signal, but multiple attempts showed inline Bash embedded in PowerShell can introduce quoting, environment, or CRLF noise. The next iteration should harden the negative-proof workflow, either by documenting the reliable invocation or adding a tiny repo-local helper under the existing test conventions.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A reliable negative-proof invocation is documented or implemented without adding external dependencies.
3. The invocation avoids persistent invalid queue state.
4. Evidence records the negative proof and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a full test framework.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-negative-proof-script-hardening`: harden or document the reliable negative-proof invocation, verify it, record evidence, and create the next PRD handoff.

