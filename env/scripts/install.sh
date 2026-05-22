#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Frastructure AI 开发环境一键安装脚本 (macOS / Linux)
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
INSTALL_ROOT="${FRASTRUCTURE_INSTALL_ROOT:-$HOME/.frastructure}"
CLAUDE_CONFIG_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SKILLS_TARGET="${FRASTRUCTURE_SKILLS_TARGET:-$CLAUDE_CONFIG_DIR/skills/frastructure}"
AGENTS_TARGET="${FRASTRUCTURE_AGENTS_TARGET:-$CLAUDE_CONFIG_DIR/agents/frastructure}"
COMMANDS_TARGET="${FRASTRUCTURE_COMMANDS_TARGET:-$CLAUDE_CONFIG_DIR/commands/frastructure}"
HOOKS_TARGET="${FRASTRUCTURE_HOOKS_TARGET:-$INSTALL_ROOT/hooks}"
MCP_TARGET="${FRASTRUCTURE_MCP_TARGET:-$INSTALL_ROOT/mcp}"

echo ""
echo "=== Frastructure AI 开发环境安装 ==="
echo "平台: $(uname -s) $(uname -m) | Shell: $SHELL"
echo ""

# ─── 工具函数 ───

has_cmd() { command -v "$1" &>/dev/null; }

copy_dir_fresh() {
    local source="$1" target="$2" label="$3"
    local target_parent

    if [[ ! -d "$source" ]]; then
        echo "[--] $label 源目录不存在: $source"
        return
    fi
    if [[ -z "$target" || "$target" == "/" || "$target" == "$HOME" || "$target" == "$source" ]]; then
        echo "[!!] 拒绝刷新不安全的 $label 目标目录: $target"
        exit 1
    fi
    case "$target" in
        "$INSTALL_ROOT"/*|"$CLAUDE_CONFIG_DIR"/*) ;;
        *)
            echo "[!!] 拒绝刷新不在安装根目录或 Claude 配置目录下的 $label 目标目录: $target"
            exit 1
            ;;
    esac
    target_parent="$(dirname "$target")"
    if [[ "$target_parent" == "/" || "$target_parent" == "$HOME" ]]; then
        echo "[!!] 拒绝刷新父目录过宽的 $label 目标目录: $target"
        exit 1
    fi

    mkdir -p "$target_parent"
    rm -rf "$target"
    mkdir -p "$target"
    cp -R "$source"/. "$target"/
    echo "[OK] $label 已安装到: $target"
}

install_if_missing() {
    local name="$1" cmd="$2"
    shift 2

    if has_cmd "$cmd"; then
        echo "[OK] $name 已安装: $("$cmd" --version 2>&1 | head -1)"
    else
        echo "[..] 正在安装 $name ..."
        "$@"
        echo "[OK] $name 安装完成"
    fi
}

# ─── 阶段 1: 前置依赖 ───

SKIP_DEPS="${1:-}"

if [[ "$SKIP_DEPS" != "--skip-deps" ]]; then
    echo "--- 阶段 1: 检测前置依赖 ---"
    echo ""

    # Homebrew (macOS only)
    if [[ "$(uname -s)" == "Darwin" ]] && ! has_cmd brew; then
        echo "[..] 正在安装 Homebrew ..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    # Node.js
    if ! has_cmd node; then
        echo "[..] 正在安装 Node.js ..."
        if has_cmd brew; then brew install node
        elif has_cmd apt-get; then curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash - && sudo apt-get install -y nodejs
        else echo "[!!] 请手动安装 Node.js"
        fi
        echo "[OK] Node.js 安装完成"
    else
        echo "[OK] Node.js 已安装: $(node --version 2>&1 | head -1)"
    fi

    # Python
    if ! has_cmd python3; then
        echo "[..] 正在安装 Python ..."
        if has_cmd brew; then brew install python@3.12
        elif has_cmd apt-get; then sudo apt-get install -y python3 python3-pip
        else echo "[!!] 请手动安装 Python"
        fi
        echo "[OK] Python 安装完成"
    else
        echo "[OK] Python 已安装: $(python3 --version 2>&1 | head -1)"
    fi

    # uv
    install_if_missing "uv" "uv" bash -c 'curl -LsSf https://astral.sh/uv/install.sh | sh'

    # Claude Code CLI
    install_if_missing "Claude Code" "claude" bash -c 'npm install -g @anthropic-ai/claude-code'

    # Codex CLI is intentionally not installed until the package target is approved.
fi

# ─── 阶段 2: 配置 MCP ───

echo ""
echo "--- 阶段 2: 配置 MCP Servers ---"
echo ""

MCP_SOURCE_DIR="$ENV_DIR/mcp"
if find "$MCP_SOURCE_DIR" -type f ! -name ".gitkeep" | grep -q .; then
    copy_dir_fresh "$MCP_SOURCE_DIR" "$MCP_TARGET" "MCP 配置"
else
    mkdir -p "$MCP_TARGET"
    echo "[--] MCP 配置目录暂无配置文件，已创建目标目录: $MCP_TARGET"
fi

# ─── 阶段 3: 安装 Skills ───

echo ""
echo "--- 阶段 3: 安装 Skills ---"
echo ""

SKILLS_DIR="$ENV_DIR/skills"
copy_dir_fresh "$SKILLS_DIR" "$SKILLS_TARGET" "Skills"

# ─── 阶段 3.5: 安装 Commands ───

echo ""
echo "--- 阶段 3.5: 安装 Commands ---"
echo ""

COMMANDS_DIR="$ENV_DIR/commands"
copy_dir_fresh "$COMMANDS_DIR" "$COMMANDS_TARGET" "Commands"

# ─── 阶段 4: 注册 Agents ───

echo ""
echo "--- 阶段 4: 注册 Agents ---"
echo ""
AGENTS_DIR="$ENV_DIR/agents"
copy_dir_fresh "$AGENTS_DIR" "$AGENTS_TARGET" "Agents"

# ─── 阶段 5: 安装 Hooks ───

echo ""
echo "--- 阶段 5: 安装 Hooks ---"
echo ""
HOOKS_DIR="$ENV_DIR/hooks"
copy_dir_fresh "$HOOKS_DIR" "$HOOKS_TARGET" "Hooks"

# ─── 完成 ───

echo ""
echo "=== 安装完成 ==="
echo "运行 'claude' 启动 Claude Code 并享受 AI 开发体验"
echo "安装根目录: $INSTALL_ROOT"
echo "Claude 配置目录: $CLAUDE_CONFIG_DIR"
echo ""
