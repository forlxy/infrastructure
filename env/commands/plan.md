---
description: 将规格拆解为可执行的任务计划
skill: planning-and-task-breakdown
---

调用 planning-and-task-breakdown skill。

1. 读取现有 PRD（`docs/prd.md`），若无则先提示执行 `/spec`
2. 按依赖关系拆解为细粒度任务
3. 生成 `docs/tasks.md`，每个任务有验收标准和复杂度标注
4. 标注任务执行顺序和依赖关系
