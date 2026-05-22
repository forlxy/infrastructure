#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Frastructure AI environment installer (Windows).

.DESCRIPTION
    Installs required AI development dependencies and prepares MCP, skills, and agents setup steps.

.EXAMPLE
    .\install.ps1
    .\install.ps1 -SkipDeps   # Skip dependency installation and run setup steps only
#>

param(
    [switch]$SkipDeps,
    [string]$InstallRoot = $(Join-Path $HOME ".frastructure"),
    [string]$ClaudeConfigDir = $(Join-Path $HOME ".claude")
)

$ErrorActionPreference = "Stop"

Write-Host "`n=== Frastructure AI Environment Install ===" -ForegroundColor Cyan
Write-Host "Platform: Windows | PowerShell $($PSVersionTable.PSVersion)`n"

function Test-Command {
    param([string]$CommandName)
    return [bool](Get-Command $CommandName -ErrorAction SilentlyContinue)
}

function Install-IfMissing {
    param(
        [string]$Name,
        [string]$CommandName,
        [scriptblock]$InstallScript
    )

    if (Test-Command $CommandName) {
        $version = & $CommandName --version 2>&1 | Select-Object -First 1
        Write-Host "[OK] $Name already installed: $version" -ForegroundColor Green
        return
    }

    Write-Host "[..] Installing $Name ..." -ForegroundColor Yellow
    & $InstallScript

    if ($LASTEXITCODE -ne 0) {
        Write-Host "[!!] Failed to install $Name. Please install it manually." -ForegroundColor Red
        return
    }

    Write-Host "[OK] $Name installed" -ForegroundColor Green
}

function Copy-DirectoryFresh {
    param(
        [string]$Source,
        [string]$Target,
        [string]$Label
    )

    if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
        Write-Host "[--] $Label source directory missing: $Source" -ForegroundColor DarkGray
        return
    }

    $FullSource = [System.IO.Path]::GetFullPath($Source)
    $FullTarget = [System.IO.Path]::GetFullPath($Target)
    $TargetRoot = [System.IO.Path]::GetPathRoot($FullTarget)
    $HomeRoot = [System.IO.Path]::GetFullPath($HOME)
    $InstallRootFull = [System.IO.Path]::GetFullPath($InstallRoot)
    $ClaudeConfigFull = [System.IO.Path]::GetFullPath($ClaudeConfigDir)
    if ([string]::IsNullOrWhiteSpace($FullTarget) -or $FullTarget -eq $TargetRoot -or $FullTarget -eq $FullSource -or $FullTarget -eq $HomeRoot) {
        throw "Refusing to refresh unsafe $Label target directory: $Target"
    }
    if (-not ($FullTarget.StartsWith($InstallRootFull + [System.IO.Path]::DirectorySeparatorChar) -or $FullTarget.StartsWith($ClaudeConfigFull + [System.IO.Path]::DirectorySeparatorChar))) {
        throw "Refusing to refresh $Label target outside install root or Claude config directory: $Target"
    }

    $Parent = Split-Path -Parent $Target
    $FullParent = [System.IO.Path]::GetFullPath($Parent)
    if ($FullParent -eq $TargetRoot -or $FullParent -eq $HomeRoot) {
        throw "Refusing to refresh $Label target with broad parent directory: $Target"
    }
    if ($Parent) {
        New-Item -ItemType Directory -Path $Parent -Force | Out-Null
    }
    if (Test-Path -LiteralPath $Target) {
        Remove-Item -LiteralPath $Target -Recurse -Force
    }
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
    Get-ChildItem -LiteralPath $Source -Force | Copy-Item -Destination $Target -Recurse -Force
    Write-Host "[OK] $Label installed to: $Target" -ForegroundColor Green
}

if (-not $SkipDeps) {
    Write-Host "`n--- Phase 1: Dependencies ---`n" -ForegroundColor Magenta

    Install-IfMissing "Node.js" "node" {
        winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
    }

    Install-IfMissing "Python" "python" {
        winget install Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    }

    Install-IfMissing "uv" "uv" {
        irm https://astral.sh/uv/install.ps1 | iex
    }

    Install-IfMissing "Claude Code" "claude" {
        npm install -g @anthropic-ai/claude-code
    }

    # Codex CLI is intentionally not installed until the package target is approved.
    # Install-IfMissing "Codex" "codex" {
    #     npm install -g @openai/codex
    # }
}

Write-Host "`n--- Phase 2: MCP Servers ---`n" -ForegroundColor Magenta

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$EnvDir = Split-Path -Parent $ScriptDir
$McpSourceDir = Join-Path $EnvDir "mcp"
$McpTarget = Join-Path $InstallRoot "mcp"
$McpFiles = Get-ChildItem -LiteralPath $McpSourceDir -File -Recurse -Force | Where-Object { $_.Name -ne ".gitkeep" }
if ($McpFiles) {
    Copy-DirectoryFresh $McpSourceDir $McpTarget "MCP config"
} else {
    New-Item -ItemType Directory -Path $McpTarget -Force | Out-Null
    Write-Host "[--] MCP config directory has no config files; target created: $McpTarget" -ForegroundColor DarkGray
}

Write-Host "`n--- Phase 3: Skills ---`n" -ForegroundColor Magenta

$SkillsDir = Join-Path $EnvDir "skills"
$SkillsTarget = Join-Path $ClaudeConfigDir "skills\frastructure"
Copy-DirectoryFresh $SkillsDir $SkillsTarget "Skills"

Write-Host "`n--- Phase 3.5: Commands ---`n" -ForegroundColor Magenta

$CommandsDir = Join-Path $EnvDir "commands"
$CommandsTarget = Join-Path $ClaudeConfigDir "commands\frastructure"
Copy-DirectoryFresh $CommandsDir $CommandsTarget "Commands"

Write-Host "`n--- Phase 4: Agents ---`n" -ForegroundColor Magenta
$AgentsDir = Join-Path $EnvDir "agents"
$AgentsTarget = Join-Path $ClaudeConfigDir "agents\frastructure"
Copy-DirectoryFresh $AgentsDir $AgentsTarget "Agents"

Write-Host "`n--- Phase 5: Hooks ---`n" -ForegroundColor Magenta
$HooksDir = Join-Path $EnvDir "hooks"
$HooksTarget = Join-Path $InstallRoot "hooks"
Copy-DirectoryFresh $HooksDir $HooksTarget "Hooks"

Write-Host "`n=== Install Complete ===" -ForegroundColor Cyan
Write-Host "Install root: $InstallRoot"
Write-Host "Claude config directory: $ClaudeConfigDir"
Write-Host "Run 'claude' to start Claude Code.`n"
