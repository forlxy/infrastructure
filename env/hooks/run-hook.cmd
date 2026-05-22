:<<"::CMDBLOCK"
@echo off
REM ================================================================
REM Polyglot hook runner: Windows batch + Unix bash in one file
REM Windows: cmd.exe runs this block and dispatches hook via Git Bash
REM Unix: bash skips this block via heredoc and runs shell section
REM ================================================================

setlocal enabledelayedexpansion

if "%~1"=="" (
    echo [frastructure] ERROR: no hook name provided
    exit /b 1
)

set "HOOK_NAME=%~1"
set "SCRIPT_DIR=%~dp0"
set "HOOK_SCRIPT=%SCRIPT_DIR%%HOOK_NAME%"

if not exist "%HOOK_SCRIPT%" (
    echo [frastructure] ERROR: hook script not found: %HOOK_SCRIPT%
    exit /b 1
)

set "BASH_EXE="
set "BASH_FLAVOR=git"

REM Prefer Git Bash explicit paths first
for %%G in (
    "C:\Program Files\Git\bin\bash.exe"
    "C:\Program Files (x86)\Git\bin\bash.exe"
) do (
    if not defined BASH_EXE if exist %%~G set "BASH_EXE=%%~G"
)

REM Fallback to first bash in PATH
if not defined BASH_EXE (
    for /f "usebackq delims=" %%I in (`where bash 2^>nul`) do (
        if not defined BASH_EXE set "BASH_EXE=%%~I"
    )
)

if not defined BASH_EXE (
    echo [frastructure] ERROR: bash not found. Install Git for Windows or WSL.
    exit /b 1
)

echo(!BASH_EXE! | findstr /I /C:"\\System32\\bash.exe" >nul && set "BASH_FLAVOR=wsl"
echo(!BASH_EXE! | findstr /I /C:"\\wsl.exe" >nul && set "BASH_FLAVOR=wsl"

set "DRIVE=%HOOK_SCRIPT:~0,1%"
set "REST=%HOOK_SCRIPT:~2%"
set "REST=%REST:\=/%"
set "UPPER=ABCDEFGHIJKLMNOPQRSTUVWXYZ"
set "LOWER=abcdefghijklmnopqrstuvwxyz"

for /l %%N in (0,1,25) do (
    if /I "!DRIVE!"=="!UPPER:~%%N,1!" set "DRIVE=!LOWER:~%%N,1!"
)

if /I "!BASH_FLAVOR!"=="wsl" (
    set "HOOK_SCRIPT_BASH=/mnt/!DRIVE!!REST!"
) else (
    set "HOOK_SCRIPT_BASH=/!DRIVE!!REST!"
)

shift
"%BASH_EXE%" "!HOOK_SCRIPT_BASH!" %*
exit /b %ERRORLEVEL%
::CMDBLOCK

#!/usr/bin/env bash
# ================================================================
# Unix portion: runs the named hook script
# ================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HOOK_NAME="${1:-}"

if [[ -z "$HOOK_NAME" ]]; then
    echo "[frastructure] ERROR: no hook name provided"
    exit 1
fi

HOOK_SCRIPT="$SCRIPT_DIR/$HOOK_NAME"

if [[ ! -f "$HOOK_SCRIPT" ]]; then
    echo "[frastructure] ERROR: hook script not found: $HOOK_SCRIPT"
    exit 1
fi

exec bash "$HOOK_SCRIPT" "${@:2}"
