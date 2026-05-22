# Evidence: Command Skill Coverage

Slice: command-skill-coverage

Class: standard

Status: verified

Changed files:
- `env/commands/build.md`
- `env/commands/plan.md`
- `env/commands/review.md`
- `env/commands/ship.md`
- `env/commands/simplify.md`
- `env/commands/spec.md`
- `env/commands/test.md`
- `env/tests/test.sh`
- `env/mcp/README.md`
- `AGENTS.md`
- `env/skills/code-review-and-quality/SKILL.md`
- `env/skills/code-simplification/SKILL.md`
- `env/skills/incremental-implementation/SKILL.md`
- `env/skills/planning-and-task-breakdown/SKILL.md`
- `env/skills/shipping-and-launch/SKILL.md`
- `env/skills/spec-driven-development/SKILL.md`
- `env/skills/test-driven-development/SKILL.md`
- `dev-state/project-goal.md`
- `dev-state/work-queue.md`
- `dev-state/prd-command-skill-coverage.md`
- `dev-state/proposal-command-skill-coverage.md`
- `dev-state/evidence-command-skill-coverage.md`

Commands run:
- `bash env/tests/test.sh` before changes: PASS, 11 checks.
- `bash env/tests/test.sh` after changes: PASS, 32 checks.
- Negative check: temporarily added `env/commands/__missing-skill-test.md` with `skill: missing-skill-for-test`; `bash env/tests/test.sh` exited 1 and printed `[FAIL] Command '/__missing-skill-test' 的 skill 'missing-skill-for-test' 不存在`; temp file then deleted.
- `bash env/tests/test.sh` after deleting temp file: PASS, 32 checks.
- `rg -n "TODO: .*skill 尚未实现|尚未实现" env/commands env/skills`: no matches; command exited 1 because ripgrep returns 1 for no matches.
- `rg -n "^skill:" env/commands`: found `skill:` declarations in all 7 command files.
- `rg -n "__missing-skill-test|missing-skill-for-test" .`: only found the documented negative-check line in `dev-state/proposal-command-skill-coverage.md`; no temp command remains.
- `git status --short --untracked-files=all`: repository has no commits yet and all baseline plus new files are untracked.
- Drift correction: updated `AGENTS.md` to document command frontmatter `skill:` contract; re-ran `bash env/tests/test.sh`, PASS, 32 checks.

Manual checks:
- Discovery found only `env/skills/using-frastructure/SKILL.md`.
- Discovery found command TODO fallback comments for missing skills.
- Discovery found `env/mcp/` documented but absent.
- New skill files are 33-34 lines each, under the frequent-skill 200-line limit.
- Each new skill contains frontmatter, overview, when-to-use guidance, workflow, common rationalizations, red flags, and verification checklist.
- `AGENTS.md` now documents that each command must declare `description` and `skill`, and that `skill` maps to `skills/<name>/SKILL.md`.

Subagent or self-review:
- Planner proposal review found two blockers: add negative validation proof, and replace wording-dependent command extraction with a structured command contract. Both were accepted and addressed in the PRD/proposal.
- Code-reviewer final review found no implementation bugs, but blocked on incomplete evidence rows. Evidence was updated to close those gaps.
- Verifier review found PRD criteria 1-7 substantiated by artifacts, but criterion 8 incomplete because evidence still contained placeholders. Evidence was updated to remove placeholders and record proof.

Traceability table:

PRD criterion or non-goal | Behavior or contract changed | Changed files | Verification or manual proof | Doc update or non-update reason | Residual risk
--- | --- | --- | --- | --- | ---
1. Commands declare `skill:` | Added structured frontmatter routing field to every command | `env/commands/*.md`, `AGENTS.md` | `rg -n "^skill:" env/commands` found all 7 declarations; `bash env/tests/test.sh` passed command declaration checks | Command files updated in place; `AGENTS.md` now documents command contract | None
2. Every declared command skill exists | Added missing skill directories and test validation | `env/skills/*/SKILL.md`, `env/tests/test.sh` | `bash env/tests/test.sh` PASS, 32 checks including command skill existence | Skills are canonical Markdown assets | None
3. New skills follow skill structure | Added 7 compact skills with required sections | `env/skills/{spec-driven-development,planning-and-task-breakdown,incremental-implementation,test-driven-development,code-review-and-quality,code-simplification,shipping-and-launch}/SKILL.md` | `bash env/tests/test.sh` frontmatter checks pass; manual section check found Common Rationalizations, Red Flags, Verification in every new skill | No extra docs needed; skill bodies are the docs | None
4. Command TODO fallback comments removed | Removed missing-skill fallback comments from command routers | `env/commands/*.md` | `rg -n "TODO: .*skill 尚未实现|尚未实现" env/commands env/skills` found no matches | Command docs now route directly to existing skills | None
5. Validation catches missing command skill refs | `env/tests/test.sh` now reads command `skill:` and checks matching `SKILLS_DIR/<skill>/SKILL.md` | `env/tests/test.sh` | Positive run passed all real commands; negative run failed on missing declared skill | Test file documents default structure validation behavior | Simple parser supports one-line `skill:` only, matching current command contract
6. Negative validation proof | Forced a missing skill declaration and verified failure | temporary `env/commands/__missing-skill-test.md`, then deleted | Failure output included `[FAIL] Command '/__missing-skill-test' 的 skill 'missing-skill-for-test' 不存在`; final grep shows no temp command remains | Recorded in this evidence file | Negative test is manual evidence, not a committed self-test fixture
7. `env/mcp/` exists | Added minimal README for MCP config directory | `env/mcp/README.md` | File exists and describes no-secrets guidance | Aligns with `AGENTS.md` and README repository shape | Existing `.gitkeep` remains untouched
8. Evidence recorded | Evidence captures changed files, commands, reviews, traceability, risks, follow-ups, and worktree status | `dev-state/evidence-command-skill-coverage.md` | This completed table and command log | Evidence is required by dev-workflow | None
Non-goal: no runtime dependencies | No package or runtime dependency files added | N/A | Changed files are Markdown and shell test only | Repo remains Markdown-first | None
Non-goal: no API-consuming trigger tests | Did not run optional `test.sh <skill-name>` trigger tests | N/A | Commands run only default structure validation and grep checks | Non-goal explicitly excludes API-consuming trigger coverage | Trigger behavior remains untested until explicitly requested

Residual risks:
- Negative validation is recorded as manual evidence rather than a permanent automated fixture to keep default tests simple and non-mutating.
- `env/tests/test.sh` frontmatter parsing intentionally supports the current one-line `skill:` contract only.
- Optional Claude trigger validation was not run because it consumes API quota and is outside this PRD.

Follow-ups:
- Done in this slice: documented the command frontmatter `skill:` contract in `AGENTS.md`.
- Future candidate, not current PRD scope: add a non-mutating unit-style fixture test for missing command skills if the test suite grows beyond shell structure checks.

Commit/worktree status:
- Repository has no commits yet; `git status --short --untracked-files=all` shows all baseline files plus this slice are untracked.
