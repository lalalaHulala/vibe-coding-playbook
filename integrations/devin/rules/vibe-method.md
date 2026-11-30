# Vibe 方法论（Devin Desktop / Windsurf）

> 桥接文件：规则的单一事实源是仓库根目录 `AGENTS.md`（Devin/Windsurf 原生读取 AGENTS.md）。
> 本文件是强制补充。旧版 Windsurf 兼容路径为 `.windsurf/rules/`，内容可复制。

## 强制规则

1. **最小纵向切片**：一次一个可验证闭环；任务没写约束（「不动什么」）先问用户。
2. **DoD**：测试通过 + docs/progress.md 更新 + 有决策记 docs/decisions.md + commit 说清原因，才算完成。
3. **禁止顺手重构**；禁止 git add . 一把梭；禁止删测试凑绿；禁止绕过 lint/CI。
4. **熔断**：同一文件反复修改 3 次仍失败 → 停止报告用户，不进入重试循环。
5. **文档优先级**：AGENTS.md → 用户本次要求 → docs/prd.md → docs/spec-*.md → docs/progress.md → 现有代码。

完整方法论：https://github.com/lalalaHulala/vibe-coding-playbook
