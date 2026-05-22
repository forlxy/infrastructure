#!/usr/bin/env bash
# ================================================================
# Frastructure Skill 测试辅助库（精简版）
#
# 只保留核心断言，够用就行。
# ================================================================

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'
PASS=0
FAIL=0

# 执行 Claude headless
run_claude() {
    local prompt="$1" timeout_seconds="${2:-120}"
    local -a cmd=(claude -p "$prompt" --output-format stream-json --max-turns 3)

    if command -v timeout &>/dev/null; then
        timeout "$timeout_seconds" "${cmd[@]}" 2>/dev/null || true
    elif command -v gtimeout &>/dev/null; then
        gtimeout "$timeout_seconds" "${cmd[@]}" 2>/dev/null || true
    else
        "${cmd[@]}" 2>/dev/null || true
    fi
}

# 断言：输出包含模式
assert_contains() {
    local output="$1" pattern="$2" name="$3"
    output="$(printf '%s' "$output" | tr -d '\r')"
    if printf '%s\n' "$output" | grep -qiE "$pattern"; then
        echo -e "${GREEN}[PASS]${NC} $name"; PASS=$((PASS + 1))
    else
        echo -e "${RED}[FAIL]${NC} $name — 未匹配: $pattern"; FAIL=$((FAIL + 1))
    fi
}

# 断言：输出不包含模式
assert_not_contains() {
    local output="$1" pattern="$2" name="$3"
    output="$(printf '%s' "$output" | tr -d '\r')"
    if printf '%s\n' "$output" | grep -qiE "$pattern"; then
        echo -e "${RED}[FAIL]${NC} $name — 不应匹配: $pattern"; FAIL=$((FAIL + 1))
    else
        echo -e "${GREEN}[PASS]${NC} $name"; PASS=$((PASS + 1))
    fi
}

# 断言：skill 被触发
assert_skill_triggered() {
    local output="$1" skill="$2"
    assert_contains "$output" "\"name\":\"Skill\".*$skill" "Skill '$skill' 触发"
}

# 打印汇总
print_summary() {
    echo ""
    echo -e "通过: ${GREEN}$PASS${NC}  失败: ${RED}$FAIL${NC}  总计: $((PASS + FAIL))"
    if [[ "$FAIL" -gt 0 ]]; then
        exit 1
    fi
    return 0
}
