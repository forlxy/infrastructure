# Proposal: Installer Asset Installation

Goal: Replace installer placeholder asset stages with deterministic local asset installation for skills, agents, commands, hooks, and MCP files.

Class: standard

References:
- `AGENTS.md`
- `README.md`
- `env/scripts/install.sh`
- `env/scripts/install.ps1`
- `dev-state/prd-installer-asset-installation.md`

Acceptance criteria:
1. Bash installer copies all Frastructure asset categories to configurable target directories.
2. PowerShell installer copies all Frastructure asset categories to configurable target directories.
3. Skip-dependency mode runs without installing Node/Python/uv/Claude.
4. Empty MCP directories are handled without failure and secrets are not introduced.
5. Temp-dir verification proves both installers copy expected files.
6. `bash env/tests/test.sh` still passes.
7. Evidence is complete.

Owned files:
- `env/scripts/install.sh`
- `env/scripts/install.ps1`
- `dev-state/prd-installer-asset-installation.md`
- `dev-state/proposal-installer-asset-installation.md`
- `dev-state/evidence-installer-asset-installation.md`
- `dev-state/work-queue.md`

Non-goals:
- Editing user config files.
- Runtime package dependencies.
- Provider-specific activation beyond copying assets.

Implementation plan:
1. Add configurable target roots to both installers.
2. Add copy helpers that refresh target directories safely.
3. Copy `skills`, `agents`, `commands`, `hooks`, and non-secret MCP files.
4. Print installed paths and skip empty MCP configs cleanly.
5. Verify Bash with temp `FRASTRUCTURE_INSTALL_ROOT` and `CLAUDE_CONFIG_DIR`.
6. Verify PowerShell with temp `-InstallRoot` and `-ClaudeConfigDir`.

Dependencies:
- Bash path uses standard POSIX tools already required by the test script.
- PowerShell path uses built-in cmdlets only.

Verification:
- `bash env/scripts/install.sh --skip-deps` with temp env vars.
- `pwsh -NoProfile -ExecutionPolicy Bypass -File env/scripts/install.ps1 -SkipDeps -InstallRoot <temp> -ClaudeConfigDir <temp>`.
- File existence checks under temp targets.
- `bash env/tests/test.sh`.

Review plan:
- Self-review plus final completion review; use subagent if available after recent rate-limit clears.

Rollback or containment:
- Script changes are isolated to installer files. Temp verification targets are outside the repo and can be deleted.

Risks:
- Provider-specific auto-discovery paths can vary; scripts copy assets to predictable user-local directories and print paths rather than mutating unknown config formats.

