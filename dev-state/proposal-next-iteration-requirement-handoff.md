# Proposal: Next Iteration Requirement Handoff

Goal: Encode the user's persistent-loop rule into the Frastructure workflow assets and create a next PRD handoff for the following iteration.

Class: standard

References:
- `dev-state/prd-next-iteration-requirement-handoff.md`
- `env/skills/workflow-orchestrator/SKILL.md`
- `env/commands/auto.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. `workflow-orchestrator` requires a next requirement document before autonomous stop or handoff.
2. `/auto` mentions that each iteration writes a next requirement document.
3. `env/tests/test.sh` validates the handoff rule remains present in both files.
4. Queue records the current slice and the next PRD.
5. Evidence records verification and traceability.
6. A new PRD exists for the next iteration and is left pending.

Owned files:
- `env/skills/workflow-orchestrator/SKILL.md`
- `env/commands/auto.md`
- `env/tests/test.sh`
- `dev-state/prd-next-iteration-requirement-handoff.md`
- `dev-state/proposal-next-iteration-requirement-handoff.md`
- `dev-state/evidence-next-iteration-requirement-handoff.md`
- `dev-state/prd-queue-status-audit.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Implement the next PRD in this iteration.
- Add new dependencies or provider-specific integrations.
- Change the queue table schema.

Implementation plan:
1. Add the handoff invariant to `workflow-orchestrator`.
2. Update `/auto` command guidance with the same rule.
3. Add lightweight structure assertions to `env/tests/test.sh`.
4. Record the current slice and create the next PRD document.
5. Run structure tests, hook JSON smoke, and targeted scans.

Verification:
- `bash env/tests/test.sh`
- `bash env/hooks/session-start` JSON parse smoke
- Targeted `rg` scans for the handoff phrase and next PRD

Risks:
- The next PRD may be a locally inferred improvement rather than a user-approved product feature; keep it narrow and workflow-quality oriented.

