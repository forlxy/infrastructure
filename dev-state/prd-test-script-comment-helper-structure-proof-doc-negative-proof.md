# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof

## Goal

Prove the new normal-suite documentation assertions fail when the helper-structure proof documentation is missing key terms.

## Context

`test-script-comment-helper-structure-proof-doc-coverage` documented the helper-structure proof scripts and added normal-suite assertions for the helper name, status fields, restore field, and output checker. A focused negative proof should show those documentation assertions fail when the documentation drifts.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A backup/restore negative proof temporarily removes or changes a documented helper-structure proof term and captures the expected documentation assertion failure.
3. The real documentation file is restored after the negative proof.
4. Evidence records the negative proof failure, syntax checks, the focused output checker, and a final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior.
- Do not leave `dev-state/queue-validation.md` modified by a negative proof.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof`: temporarily remove or alter one new documentation term, prove `env/tests/test.sh` fails for the expected doc assertion, restore the documentation, verify, record evidence, and create the next PRD handoff.

