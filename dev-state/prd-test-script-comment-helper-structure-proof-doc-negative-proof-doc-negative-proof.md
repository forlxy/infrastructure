# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof

## Goal

Prove the new normal-suite documentation assertions for the documentation negative-proof helper fail when one of the newly documented output terms is missing.

## Context

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-coverage` documented the documentation negative-proof helper and output checker, and added normal-suite assertions for their key terms. A focused negative proof should show those assertions fail when the documentation drifts.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A backup/restore negative proof temporarily removes or changes one newly documented documentation negative-proof term.
3. `bash env/tests/test.sh` fails for the expected new documentation assertion.
4. The real documentation file is restored after the negative proof.
5. Evidence records the negative proof failure, syntax checks, focused output checkers, and a final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior.
- Do not leave `dev-state/queue-validation.md` modified by a negative proof.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof`: temporarily remove or alter one newly documented output term, prove `env/tests/test.sh` fails for the expected doc assertion, restore the documentation, verify, record evidence, and create the next PRD handoff.

