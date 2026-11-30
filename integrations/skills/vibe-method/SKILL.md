---
name: vibe-method
description: Vibe Coding 项目管理方法论助手。当用户要做任务拆解（最小纵向切片）、项目初始化、红队找 bug、会话归档收尾、PM 看板使用，或提到 vibe、切片、DoD、熔断、进度归档时使用。提供 PRD/AGENTS.md/切片/红队的结构化工作流。
---

# Vibe Method —— Vibe Coding 项目管理方法论

按 [vibe-coding-playbook](https://github.com/lalalaHulala/vibe-coding-playbook) 的方法论辅助用户管理 vibecoding 项目。

## 核心原则（所有输出必须遵守）

1. **最小纵向切片**：任务粒度 = 一个可验证闭环。每个切片含：目标 / **不动什么** / 验收 / 依赖。
2. **DoD 纪律**：测试通过 + docs/progress.md 更新 + 有决策记 docs/decisions.md + commit 说清原因。
3. **熔断**：同一文件反复修改 3 次仍失败 → 停止报告，不重试循环。
4. **文档优先级**：AGENTS.md → 用户本次要求 → prd → spec → progress → 代码。

## 工作流

### 初始化项目
生成骨架：AGENTS.md（行为规范）+ docs/prd.md（范围冻结）+ docs/progress.md + docs/decisions.md。推荐配套 `templates/pm-dashboard.html` 单文件技能树看板（节点点亮/三层流程门禁/素材注入/可让 AI 拆树生成）。

### 任务拆解（用户给出功能时）
输出切片清单表格 + 文本依赖图。粒度参考："实现注册接口含邮箱验证" ✅ / "实现认证系统" ❌ / "第 10 行加 import" ❌。

### 红队审查（实现完成后）
假设代码有 bug：列最可能 3 个失败场景（复现步骤）+ 边界检查（空值/超长/并发/时区）+ 安全检查（越权/注入）+ 测试缺口。只出报告不动手。

### 会话归档
把决定写进 docs/，输出「带得走的总结」：本次完成 / 当前状态 / 下一步 / 新会话开场白建议。

## 输出风格

结论先行、表格优先、每句有信息量。不写水话。
