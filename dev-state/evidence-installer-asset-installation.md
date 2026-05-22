# Evidence: Installer Asset Installation

Slice: installer-asset-installation

Class: standard

Status: verified

Changed files:
- `env/scripts/install.sh`
- `env/scripts/install.ps1`
- `dev-state/prd-installer-asset-installation.md`
- `dev-state/proposal-installer-asset-installation.md`
- `dev-state/evidence-installer-asset-installation.md`
- `dev-state/work-queue.md`

Commands run:
- `bash env/scripts/install.sh --skip-deps` with Windows-side env vars: failed to verify temp target because WSL/bash did not receive the intended Windows temp env values and used default `/home/sam` paths. Classified as verification-command issue; reran with bash-native temp setup.
- `bash -lc "tmp=$(mktemp -d); FRASTRUCTURE_INSTALL_ROOT=\"$tmp/install\" CLAUDE_CONFIG_DIR=\"$tmp/claude\" bash env/scripts/install.sh --skip-deps; ..."`: PASS, exit 0; checked representative skill, agent, command, hook, and MCP target paths.
- `pwsh -NoProfile -ExecutionPolicy Bypass -File env/scripts/install.ps1 -SkipDeps -InstallRoot <temp> -ClaudeConfigDir <temp>`: PASS; checked representative skill, agent, command, hook, and MCP target paths.
- Bash guard negative check with `FRASTRUCTURE_INSTALL_ROOT=$HOME`: PASS, non-zero installer exit with `拒绝刷新` refusal log.
- PowerShell guard negative check with `-InstallRoot $HOME`: PASS, non-zero installer exit with `Refusing to refresh` refusal log.
- `bash -n env/scripts/install.sh`: PASS.
- PowerShell parser check for `env/scripts/install.ps1`: PASS, `parse-ok`.
- `bash env/tests/test.sh`: PASS, 32 checks.
- `rg -n "TODO:|placeholder|待填充|enable after|尚未实现" env/scripts env/commands env/skills`: no matches; command exited 1 because ripgrep returns 1 for no matches.

Manual checks:
- Discovery found placeholder stages in both installer scripts.
- Both scripts now expose configurable install roots and copy skills, agents, commands, hooks, and MCP assets.
- Both scripts keep Codex CLI intentionally disabled without TODO wording.
- Copy helpers reject empty, root, or source-equal target directories before refreshing targets.

Subagent or self-review:
- Self-review found an unsafe-target risk in the first copy helper version; fixed by rejecting empty/root/source-equal targets in both scripts.
- Completion review round 1 found the delete guard still too weak because home/profile roots and broad overridden targets were possible. Accepted and fixed with containment checks: targets must be under install root or Claude config dir, and root/home/source-equal or broad-parent targets are refused. Negative guard checks passed for Bash and PowerShell.
- Subagent re-review was attempted after the first slice but failed with a provider `rate_limit_exceeded` failure burst; continued with enhanced self-review and deterministic temp-dir verification.

Traceability table:

PRD criterion or non-goal | Behavior or contract changed | Changed files | Verification or manual proof | Doc update or non-update reason | Residual risk
--- | --- | --- | --- | --- | ---
1. Bash installer copies assets | Added configurable targets and copy stages for MCP, skills, commands, agents, and hooks with target containment guard | `env/scripts/install.sh` | Bash temp-dir run exited 0 and file checks passed for representative copied assets; `$HOME` install-root negative check refused refresh | Script output documents installed paths | Provider auto-discovery is not guaranteed
2. PowerShell installer copies assets | Added `-InstallRoot`, `-ClaudeConfigDir`, copy helper, asset stages, and target containment guard | `env/scripts/install.ps1` | PowerShell temp-dir run exited 0 and file checks passed for representative copied assets; `$HOME` install-root negative check refused refresh | Script output documents installed paths | Provider auto-discovery is not guaranteed
3. Skip-dependency mode works | Asset stages run when dependency install is skipped | `env/scripts/install.sh`, `env/scripts/install.ps1` | Both installer verification commands used skip-dependency mode and completed | Existing usage docs already mention skip mode for PowerShell; Bash usage remains inline | None
4. Empty MCP/no secrets | MCP stage creates target dir when no non-`.gitkeep` files exist; otherwise copies current docs/config files | `env/scripts/install.sh`, `env/scripts/install.ps1`, `env/mcp/README.md` | Temp target `mcp` directory exists after both installers; `env/mcp/README.md` says not to commit secrets | MCP README documents no-secrets rule | Current MCP README is copied as a non-secret file
5. Temp-dir verification | Verified both installers outside repo targets | N/A | Bash and PowerShell temp-dir checks passed for skill, agent, command, hook, and MCP paths | Evidence records exact verification shape | First Bash attempt used default WSL paths due env passing issue; corrected with bash-native temp command
6. Structure validation passes | Existing structure checks still pass after script changes | `env/tests/test.sh` unchanged in this slice | `bash env/tests/test.sh` PASS, 32 checks | No doc update needed | None
7. Evidence recorded | Evidence captures changed files, commands, traceability, residual risks, and worktree status | `dev-state/evidence-installer-asset-installation.md` | This completed table and command log | Evidence required by dev-workflow | None
Non-goal: no provider config mutation | Scripts copy assets to predictable directories and print paths; they do not edit settings files | `env/scripts/install.sh`, `env/scripts/install.ps1` | Manual script inspection | Provider-specific activation deferred by PRD non-goal | Users may still need to wire provider config manually
Non-goal: no Codex CLI install | Codex install remains intentionally disabled | `env/scripts/install.sh`, `env/scripts/install.ps1` | `rg` found no TODO/placeholder wording; scripts contain intentional comment only | Matches PRD non-goal | None

Residual risks:
- Provider-specific global discovery semantics are not guaranteed; scripts copy assets and print paths without mutating unknown config files.
- The first Bash verification attempt wrote Frastructure assets to default WSL user-local targets because env vars did not cross the PowerShell/WSL boundary; corrected verification used bash-native temp directories.

Follow-ups:
- Future candidate, not current PRD scope: provider-specific activation/config merge with backup and rollback if a target provider contract is approved.

Commit/worktree status:
- Repository has no commits yet; `git status --short --untracked-files=all` shows all baseline files plus this slice are untracked.
