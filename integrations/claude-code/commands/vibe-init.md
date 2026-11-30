---
description: 初始化项目文档体系（PRD / AGENTS.md / 进度 / 决策日志 / PM 看板）
---

# vibe-init：项目文档体系初始化

按 Vibe Coding Playbook 方法论初始化本项目的管理骨架。执行以下步骤：

## 1. 检查现状

- 查看项目根目录是否已有 `AGENTS.md`、`docs/` 目录。已有内容不要覆盖，只补缺。
- 快速扫一眼代码结构，识别技术栈、入口、构建方式。

## 2. 创建/补全文档骨架

- `AGENTS.md` —— 若无，从 playbook 模板生成，填入识别到的技术栈与构建命令（`docs/` 里放规则，不抄需求）。
- `docs/prd.md` —— PRD 骨架：项目定位 / v1 范围冻结（做与不做）/ 用户流程 / 验收标准。
- `docs/progress.md` —— 进度日志，写清当前阶段（Phase 0-7）与下一任务。
- `docs/decisions.md` —— 决策日志，记录已确定的技术选型及理由。
- `templates/pm-dashboard.html` —— 若用户需要可视化看板，从 https://github.com/lalalaHulala/vibe-coding-playbook 复制单文件看板。

## 3. 输出

完成后输出：
1. 已创建/更新的文件清单
2. 当前 Phase 与 DoD 建议
3. 需要用户补充的信息（项目定位、v1 范围等）

**约束：** 只建骨架，不写业务代码。文档里不确定的内容留占位并向用户提问。
