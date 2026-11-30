# GEMINI.md

> 桥接文件：规则的单一事实源是仓库根目录 [AGENTS.md](./AGENTS.md)。
> Gemini CLI 默认不读 AGENTS.md——在 `.gemini/settings.json` 的 `context.fileName` 加上 `"AGENTS.md"` 可启用；本文件兜底保证规则不丢。

## 请先阅读 AGENTS.md

完整行为规范见 `AGENTS.md`。核心规则速览（防丢）：

1. **最小纵向切片**：一次一个可验证闭环；任务没写「不动什么」先问。
2. **DoD**：测试通过 + docs/progress.md 更新 + 有决策记 docs/decisions.md + commit 说清原因。
3. **禁止**：顺手重构 / git add . 一把梭 / 删测试凑绿 / 绕过 CI / 未告知引入依赖。
4. **熔断**：同一文件反复修改 3 次仍失败 → 停止报告，不重试循环。
5. **文档优先级**：AGENTS.md → 本次要求 → docs/prd.md → docs/spec-*.md → docs/progress.md → 现有代码。
6. **开工前必查** docs/progress.md 与相关 spec。

大上下文任务（批量分析、大文件处理）是 Gemini 的主场，但同样遵守切片与 DoD 纪律。

完整方法论：https://github.com/lalalaHulala/vibe-coding-playbook
