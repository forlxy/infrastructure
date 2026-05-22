---
name: using-frastructure
description: Discovers and routes to available skills, agents, and commands. Use when starting a session, unclear which skill to use, or need to understand available capabilities.
---

# Using Frastructure

## Overview

Frastructure 是一套 AI 开发工作流工具集。本 skill 帮助你发现和路由到正确的能力。

## Available Commands

| 命令 | 用途 |
|------|------|
| `/auto` | 自动编排完整开发流程，循环执行直到无可行动任务 |
| `/spec` | 从需求生成规格文档 |
| `/plan` | 将规格拆解为任务计划 |
| `/build` | 按计划逐步增量实现 |
| `/test` | 测试驱动的质量检查 |
| `/review` | 多维度代码审查 |
| `/simplify` | 精简和优化代码 |
| `/ship` | 发布前检查和交付 |

## Available Agents

| Agent | 角色 |
|-------|------|
| `code-reviewer` | Staff 级代码审查 |
| `security-auditor` | OWASP 安全审计 |
| `test-engineer` | 测试策略和覆盖分析 |

## Routing Decision Tree

```
用户输入
  ├─ 要全自动跑完整流程 → /auto
  ├─ 新项目/新功能 → /spec → /plan → /build
  ├─ 已有 spec，要实现 → /plan → /build
  ├─ 已有 plan，要编码 → /build
  ├─ 代码写完，要检查 → /test → /review
  ├─ 代码太复杂 → /simplify
  ├─ 准备发布 → /ship
  └─ 不确定 → 问用户目标，再路由
```

## Shared References

skill 内引用而非复制这些共享清单：
- `references/security-checklist.md`
- `references/performance-checklist.md`
- `references/accessibility-checklist.md`
- `references/testing-patterns.md`
