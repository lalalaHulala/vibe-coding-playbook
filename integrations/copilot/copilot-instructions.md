# GitHub Copilot 指令（Vibe Coding Playbook 桥接）

规则的单一事实源是仓库根目录 `AGENTS.md`——**先读 AGENTS.md，本文件只做补充。**

## 工作纪律（与 AGENTS.md 相同，此处冗余一份防工具不读 AGENTS.md 时丢规则）

- 最小纵向切片：一次一个可验证闭环，任务要写清「不动什么」。
- DoD：测试通过 + docs/progress.md 更新 + 有决策记 docs/decisions.md + commit 说清原因。
- 禁止顺手重构、禁止 git add . 一把梭、禁止删测试凑绿、禁止绕过 CI。
- 熔断：同一文件反复修改 3 次仍失败 → 停止报告。
- 文档优先级：AGENTS.md → 本次要求 → prd → spec → progress → 代码。

## PR 评审约定

- 评审关注：越权/注入/敏感信息、边界条件（空值/超长/并发）、测试缺口。
- 一次 PR 一个切片，过大就要求拆分。

完整方法论：https://github.com/lalalaHulala/vibe-coding-playbook
