# CLAUDE.md

> 桥接文件：规则的单一事实源是 [AGENTS.md](./AGENTS.md)，本文件只做导入。
> 修改规则请改 AGENTS.md，不要在这里重复维护（会漂移）。

@AGENTS.md

## Claude Code 专属补充

- 本项目已接入 Vibe Coding Playbook 方法论，可用的斜杠命令：
  - `/vibe-init` —— 初始化项目文档体系（PRD / 进度 / 决策日志骨架）
  - `/vibe-plan` —— 把一个功能拆成最小纵向切片清单
  - `/vibe-slice` —— 严格按切片执行一个任务（含 DoD 核对）
  - `/vibe-redteam` —— 实现完成后的红队找 bug
  - `/vibe-compact` —— 会话收尾：归档进度、输出带得走的总结
- 长会话主动建议 `/compact`；话题切换建议开新会话并重锚定上下文。
- Plan Mode 用于架构/多文件任务；小任务直接做，别过度规划。
