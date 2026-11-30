# CONVENTIONS.md（Aider 约定）

> 桥接文件：Aider 通过 `--read CONVENTIONS.md` 或 `.aider.conf.yml` 的 `read:` 加载。
> 规则的单一事实源是仓库根目录 `AGENTS.md`。

## 工作约定

1. 最小纵向切片：一次一个可验证闭环；任务没写约束（「不动什么」）先问。
2. DoD：测试通过 + docs/progress.md 更新 + 有决策记 docs/decisions.md + commit 说清原因。
3. 禁止顺手重构；禁止 git add . 一把梭；禁止删测试凑绿；禁止绕过 lint/CI。
4. 熔断：同一文件反复修改 3 次仍失败 → 停止报告，不重试循环。
5. 文档优先级：AGENTS.md → 用户本次要求 → docs/prd.md → docs/spec-*.md → docs/progress.md → 现有代码。
6. commit message 用英文，说清改了什么、为什么。

## .aider.conf.yml 参考

```yaml
read: CONVENTIONS.md
auto-commits: false
```

完整方法论：https://github.com/lalalaHulala/vibe-coding-playbook
