---
description: 按任务计划逐步增量实现代码
skill: incremental-implementation
---

调用 incremental-implementation skill。需要测试策略时配合 test-driven-development skill。

1. 读取 `docs/tasks.md`，若无则先提示执行 `/plan`
2. 按顺序逐个任务实现，每个任务：
   - 先写测试（TDD 红-绿-重构循环）
   - 实现代码
   - 验证通过后标记完成
3. 不跳步、不批量，一个任务完成后再开始下一个
