# Frastructure — AI 驱动的个人开发基础设施

> **Fra**mework + Infra**structure** = **Frastructure**
>
> 一个人 + AI，就是一支完整的开发团队。

## 仓库定位

面向**个人开发者**的 AI 开发工具 monorepo。

- **不重复造轮子**：封装 AI 开发环境、工作流、脚手架，每个新项目开局即巅峰
- **AI-First 工作流**：内置从需求到交付的完整流程（/auto，或 /spec → /plan → /build → /test → /review → /ship）
- **一键就绪**：clone 下来跑一条命令，所有 AI 工具链就位
- **纯 Markdown，零代码依赖**：skill 就是写得好的工作流文档，不需要运行时

## 仓库结构

```
frastructure/
├── AGENTS.md                  # 本文件
├── env/                       # AI 开发环境
│   ├── skills/                # Skill 集合（扁平命名空间）
│   ├── agents/                # 专家角色（code-reviewer, security-auditor, test-engineer）
│   ├── commands/              # Slash 命令（/auto, /spec, /plan, /build, /test, /review, /simplify, /ship）
│   ├── hooks/                 # 会话生命周期 Hook
│   ├── references/            # 共享参考清单（安全、性能、可访问性、测试模式）
│   ├── tests/                 # 轻量测试（结构验证 + 触发测试）
│   ├── mcp/                   # MCP Server 配置
│   └── scripts/               # 一键安装脚本
├── web/                       # 前端脚手架模板
├── server/                    # 后端脚手架模板
└── flutter/                   # Flutter 跨端脚手架模板
```

---

## env/ — AI 开发环境

### 核心组件

| 目录 | 说明 |
|------|------|
| `skills/` | 扁平命名空间 `skills/<name>/SKILL.md`。description 只写触发条件，不摘要工作流 |
| `agents/` | 专家角色定义。YAML frontmatter（name, description）+ Markdown 角色指令 |
| `commands/` | Slash 命令路由。每个命令 ~15 行，frontmatter 声明 description 和 skill，正文路由到对应 skill |
| `hooks/` | 会话 Hook。polyglot `run-hook.cmd` 兼容 Windows/Unix |
| `references/` | 共享参考清单。skill 内引用而非复制，节省 token |
| `tests/` | 轻量测试。结构验证（免费）+ 可选触发验证（消耗 API） |
| `mcp/` | MCP Server 连接配置 |
| `scripts/` | `install.ps1`（Windows）/ `install.sh`（macOS/Linux） |

### 命令速查

```
/auto      自动编排完整流程并循环执行直到无可行动任务
/spec      从需求生成规格文档
/plan      将规格拆解为任务计划
/build     按计划逐步增量实现（TDD）
/test      测试驱动的质量检查
/review    多维度代码审查
/simplify  精简和优化代码
/ship      发布前检查和交付
```

### Skill 规范

每个 skill 是 `skills/<kebab-case-name>/SKILL.md`，标准结构：

```markdown
---
name: skill-name
description: Does X. Use when Y and Z.
---
# Title
## Overview          — 一两句话
## When to Use       — 触发条件 + 排除条件
## [核心工作流]      — 编号步骤
## Common Rationalizations — 反合理化表（对抗 AI 走捷径）
## Red Flags         — 违反信号
## Verification      — 退出检查清单
```

**关键原则**（融合自 [agent-skills](https://github.com/addyosmani/agent-skills)、[superpowers](https://github.com/obra/superpowers)、[routa](https://github.com/phodal/routa)）：

1. **Description 只写触发条件**：「Does X. Use when Y.」格式。描述里写工作流会让 AI 走捷径跳过正文
2. **反合理化表**：列出 AI 常见的偷懒借口和反驳，直接对抗 LLM 滑坡行为
3. **内置验证清单**：每个 skill 自带退出检查，替代外部测试
4. **引用而非复制**：重参考写 `see references/security-checklist.md`，不内联
5. **行数硬限制**：频繁 skill < 200 行，普通 skill < 400 行
6. **渐进式披露**：SessionStart 只注入 skill 名 + description（~50 token/skill），按需加载全文

### Command 规范

每个 slash command 是 `commands/<name>.md`，必须使用 YAML frontmatter 声明：

```markdown
---
description: 命令用途
skill: routed-skill-name
---
```

`skill` 必须对应 `skills/<routed-skill-name>/SKILL.md`。`env/tests/test.sh` 会验证命令声明和 skill 目录是否一致。

### Skill 质量四原则

（来自 routa 的 prompt 审计框架，用于自检 skill 质量）

| 原则 | 检查项 |
|------|--------|
| **渐进式暴露** | 只加载与当前任务相关的最小上下文 |
| **负面约束优先** | 有明确的「不要做」列表，而非只有「要做」 |
| **反重复机制** | 失败后换策略，不重复同一种尝试 |
| **确定性验证** | 每一步都有可客观验证的退出标准 |

### Hooks

通过 `hooks/hooks.json` 配置会话生命周期事件：

| 事件 | 用途 |
|------|------|
| `SessionStart` | 注入元技能 `using-frastructure`，让 AI 知道可用能力 |
| `PreToolUse` | 拦截危险操作（可选） |
| `PostToolUse` | 操作日志（可选） |
| `Stop` | 清理（可选） |

`run-hook.cmd` 是 polyglot 脚本——Windows 上 cmd.exe 执行 batch 部分（自动找 Git Bash），Unix 上直接当 shell 脚本跑。

### 测试

两层，够用就好：

1. **结构验证**（`tests/test.sh`，免费）：检查每个 skill 有 SKILL.md、frontmatter 有 name/description、每个 agent 和 command 格式正确
2. **触发验证**（`tests/test.sh <skill-name>`，消耗 API）：headless 运行 Claude，验证 skill 是否被正确触发

---

## web/ — 前端脚手架

复制出去后输入需求，AI 按 6 阶段引导开发：

```
/auto，或 /spec → /plan → /build → /test → /review → /ship
```

- `.claude/CLAUDE.md` 定义脚手架模式指令
- `docs/` 存放工作流产出物（prd.md, design.md, tasks.md, code-design.md）
- 技术栈无关，支持 React / Vue / Svelte / Next.js / Nuxt 等

## server/ — 后端脚手架

同 `web/` 的工作流，但 AI 提示词针对后端深度定制：

- PRD 侧重 API 契约、数据模型、业务规则
- 设计侧重系统架构、数据流、安全方案
- 支持 Node.js / Python / Go / Rust 等

## flutter/ — Flutter 跨端脚手架

同工作流，针对客户端开发定制：

- PRD 侧重用户旅程、多平台差异、离线策略
- 设计侧重 UI 规范、导航结构、状态管理
- 支持 iOS / Android / Web / Desktop

---

## 使用方式

### 环境安装

```powershell
# Windows
.\env\scripts\install.ps1

# macOS / Linux
./env/scripts/install.sh
```

### 新建项目

```bash
cp -r web/ ~/projects/my-new-app/   # 或 server/ 或 flutter/
cd ~/projects/my-new-app/
claude                                # AI 自动进入脚手架模式
```

### 开发工作流

```bash
/auto       # 自动串联 spec/plan/build/test/review/ship，并启发式补任务
/spec       # 输入需求，交互式澄清，生成规格文档
/plan       # 拆解任务
/build      # 逐任务 TDD 实现
/test       # 质量检查
/review     # 代码审查
/ship       # 发布
```

---

## 设计原则

1. **纯 Markdown，零依赖** — skill 就是写得好的文档，不需要代码运行时
2. **约定优于配置** — 文件放在约定位置，AI 就能自动识别和使用
3. **渐进式披露** — 启动时只加载索引，按需加载全文，省 token
4. **引用而非复制** — 共享清单放 references/，skill 内引用
5. **文档即代码** — 所有中间产物都是 Markdown，可追踪、可版本控制
6. **脚本外置** — 脚本执行不消耗上下文，只有输出进入窗口
