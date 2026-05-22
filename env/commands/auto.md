---
description: 自动编排 /spec → /plan → /build → /test → /review → /ship，循环执行直到无可行动任务
skill: workflow-orchestrator
---

调用 workflow-orchestrator skill，自动串联 Frastructure 全流程。

1. 发现当前项目状态、目标文档、任务列表、证据和阻塞项
2. 并行开发或中断恢复前先读取 `dev-state/worktree-state.md`；最多 2 个 active lane，先 claim lane 再启动 subagent 或创建 worktree
3. 如果 `HEAD` 未创建，不创建 Git worktree，只记录约束并走主工作区或文档 fallback
4. lane 完成后合并回 `master` 后再执行 `git worktree remove`，随后删除或归档 lane 状态
5. 缺什么补什么：无 spec 则生成 spec，无 plan 则生成 plan
6. 按小切片执行 build、test、review，必要时 simplify
7. 从失败验证、评审发现、TODO、closeout 和高风险缺口中启发式补任务
8. 每轮更新 queue、proposal、evidence 和任务状态
9. 每轮结束前必须写入一个新的下一轮需求文档，并把下一轮入口指向该需求
10. 发布前执行 ship 检查
11. 只有连续两轮发现都没有当前可执行任务，且已写入下一轮需求文档时，才标记 `closed_no_more_prd`

遇到阻塞时先分类、降级验证或切到下一个不依赖该阻塞的任务；只有产品方向、凭据、政策或不可逆操作不清楚时才询问用户。
