# Frastructure / env — AI 开发环境

一键安装 AI 开发工具链，管理 skills、agents、commands、hooks。

## 目录

| 目录 | 说明 |
|------|------|
| `skills/` | 扁平命名空间 `skills/<name>/SKILL.md`，按需加载 |
| `agents/` | 专家角色：code-reviewer, security-auditor, test-engineer |
| `commands/` | Slash 命令：/auto, /spec, /plan, /build, /test, /review, /simplify, /ship |
| `hooks/` | 会话 Hook，polyglot 跨平台（Windows + Unix） |
| `references/` | 共享参考清单，skill 内引用而非复制 |
| `tests/` | 结构验证 + 可选触发验证 |
| `mcp/` | MCP Server 配置 |
| `scripts/` | 一键安装（PowerShell + Bash） |

## 安装

```powershell
# Windows
.\scripts\install.ps1

# macOS / Linux
./scripts/install.sh
```

## 测试

```bash
./tests/test.sh                    # 结构验证（免费）
./tests/test.sh <skill-name>       # 触发验证（消耗 API）
```

## 添加新 Skill

1. 创建 `skills/<name>/SKILL.md`
2. 遵循标准结构（Overview → When to Use → 工作流 → Rationalizations → Red Flags → Verification）
3. description 只写触发条件，不摘要工作流
4. 频繁 skill < 200 行，普通 < 400 行
5. 运行 `./tests/test.sh` 验证结构
