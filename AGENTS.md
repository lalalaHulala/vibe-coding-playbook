# AGENTS.md —— 本仓库的 AI 行为规范（dogfooding）

> 本仓库就是 vibe-coding-playbook 自己，用自家方法论管理自己。
> 这是文档型仓库：Markdown 文档 + 单文件 HTML 工具，无构建、无测试框架。

## 1. 基本行为

- 回复使用中文；代码、标识符、URL、commit message 使用英文。
- 动手前先读 README 与相关 docs/，文档已有答案时不重复询问。
- 只修改当前任务涉及的文件；禁止顺手大规模重排/重写无关文档。
- 改动保持「结论先行、表格优先、每句有信息量」的文风，不写水话。

## 2. 文档优先级

```
AGENTS.md → 用户本次明确要求 → README.md → docs/*.md → integrations/ 内容
```

发现文档之间不一致：按高优先级确认，说明差异并同步修正。**编号文档（01-07）之间的交叉链接必须有效。**

## 3. 仓库结构

- `docs/` —— 七篇核心文档（01 选型 / 02 PM / 03 上下文 / 04 可视化 / 05 素材 / 06 playbooks / 07 harness）
- `templates/` —— 即用模板（AGENTS.md、PRD、spec、pm-dashboard.html）
- `integrations/` —— harness 接入包（core/AGENTS.md 是接入规则的单一事实源，安装器 install.ps1 / install.sh）
- `templates/pm-dashboard.html` —— 旗舰交付物：**必须保持单文件零依赖**（无 CDN、无构建），改完要过 JS 语法检查

## 4. 修改纪律

- 新增资源条目必须注明：名称 / 链接 / License / 一句话定位 / 适用场景。
- 工具/价格/路径信息可能过时——涉及外部事实时标注核对日期或先搜索验证。
- 修改 integrations/ 规则：优先改 `integrations/core/AGENTS.md`，桥接文件只做导入不重复维护规则。
- 修改 install.ps1 后：文件必须带 UTF-8 BOM（Windows PowerShell 5.1 中文兼容），并实测安装器。
- 一次改动一个 commit；commit message 说清改了什么、为什么。

## 5. 完成标准（DoD）

- [ ] 内部链接有效（文档间交叉引用、模板路径）
- [ ] 改了 pm-dashboard.html → JS 语法 + 运行时冒烟通过
- [ ] 改了 install 脚本 → 实测安装/跳过逻辑
- [ ] README 导航与文档结构同步
- [ ] commit message 说清改动

## 6. 禁止行为

- 禁止给 pm-dashboard.html 引入外部依赖（CDN、框架、构建步骤）
- 禁止删除或弱化「License 标注」要求
- 禁止 git add . 一把梭
- 禁止把 token/密钥写进仓库
