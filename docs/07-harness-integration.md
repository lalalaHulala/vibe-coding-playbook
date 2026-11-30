# 07 · Harness 工具接入

> **方法论写在文档里只是知识，接进 harness 才是纪律。**
> 本章告诉你怎么把 playbook 的规则自动注入 Claude Code / Cursor / Copilot / Codex 等工具，让每次会话开局就守规矩。
> 配套接入包：[integrations/](../integrations/)，一条命令安装。

---

## 一、什么是 Harness

Harness = AI 编码工具的"缰绳"：规则文件、命令、加载机制。你写的 `AGENTS.md`、`.cursor/rules/`、`CLAUDE.md` 都是 harness 的一部分。

**为什么必须做：** 没有 harness，每次会话你都在用自然语言重新解释规矩——AI 记不住、执行不稳、成本高。有了 harness，规则自动加载，方法论变成机械执行。

---

## 二、工具 × 规则文件矩阵（2026-11 核对）

| 工具 | 原生规则文件 | 位置 | 读 AGENTS.md？ |
|------|-------------|------|---------------|
| **OpenAI Codex** | `AGENTS.md` | 根 + 嵌套目录 | ✅ 原生（上限 32KiB，全局在 `~/.codex/`） |
| **Cursor** | `.cursor/rules/*.mdc` | 项目内 | ✅ 原生（根+嵌套合并；`.cursorrules` 已废弃） |
| **GitHub Copilot** | `.github/copilot-instructions.md` | `.github/` | ✅ 原生（也读根目录 CLAUDE.md / GEMINI.md） |
| **Claude Code** | `CLAUDE.md` | 根 / `.claude/` / 子目录 | ⚠️ 仅当无 CLAUDE.md 时，或配置 `claude-md-and-agents-md` 双读 |
| **Gemini CLI** | `GEMINI.md` | 根 / `~/.gemini/` | ⚠️ 需在 `context.fileName` 配置 |
| **Devin Desktop（原 Windsurf）** | `.devin/rules/*.md` | 项目内 | ✅ 原生（旧版 `.windsurf/rules/` 兼容） |
| **Cline** | `.clinerules/` | 项目内 | ✅ 原生 |
| **Aider** | `CONVENTIONS.md` | 根（`--read` 加载） | ➖ |
| **Roo Code** | `.roo/rules/` | 项目内 | ✅（需开启 `useAgentRules`） |
| **Junie** | `.junie/guidelines.md` | 项目内 | ➖ |
| **DeepSeek Harness (DSH)** | `AGENTS.md` / `CLAUDE.md` | 根 / 子目录 / `~/.dsh/`（+ `.local.md` 覆盖层） | ✅ 原生（渲染上限 64KB） |
| **WorkBuddy** | Skill（`SKILL.md`） | `.workbuddy/skills/` / `~/.workbuddy/skills/` | ➖（走 Skill 体系） |

> 工具支持随版本变化，拿不准查官方文档。趋势：**越来越多工具原生读 AGENTS.md**。

---

## 三、单一事实源策略（别维护多份规则）

多份规则 = 多处漂移。正确做法：

```
AGENTS.md  ←── 唯一维护点
   │
   ├─ Claude Code   → CLAUDE.md 里一行 @AGENTS.md 导入
   ├─ Gemini CLI    → GEMINI.md 桥接（或配 context.fileName）
   ├─ Copilot       → 原生读取，instructions 只做补充
   ├─ Cursor        → 原生读取，.mdc 只做强制补充
   ├─ DSH           → 原生读取，零桥接
   ├─ WorkBuddy     → Skill 体系（SKILL.md 单独维护，方法论按需加载）
   └─ 其他          → 桥接文件指向 AGENTS.md + 兜底速览
```

**关键细节：**
- Claude Code 的 `@AGENTS.md` 是导入语法，CLAUDE.md 里保留这一行即可。
- Cursor 的 `.cursor/rules/` 只认 `.mdc`（带 YAML frontmatter），普通 `.md` 会被忽略。
- Gemini CLI 想双读：`.gemini/settings.json` 加 `"context": {"fileName": ["AGENTS.md", "GEMINI.md"]}`。
- Codex 有 32KiB 合并上限（`project_doc_max_bytes`），AGENTS.md 保持精炼。
- DSH 的项目根 = 往上找最近的 `.git` 祖先（无 `.git` 时用当前目录）；skill 的 `name` 必须 kebab-case，缺 frontmatter 会被静默忽略。
- WorkBuddy 的 skill 是"按需加载"，`description` 字段决定何时被触发——写"什么时候用我"，不是"我是什么"。

---

## 四、接入包怎么用

### 一键安装（推荐）

```powershell
# Windows：装到你的项目，全工具
.\integrations\install.ps1 -Target ..\my-project

# 只装部分工具
.\integrations\install.ps1 -Target ..\my-project -Tools claude,cursor

# 覆盖已有文件
.\integrations\install.ps1 -Target ..\my-project -Force
```

```bash
# macOS / Linux
./integrations/install.sh ../my-project
./integrations/install.sh ../my-project claude,cursor
```

**安装器行为：** 复制 `core/AGENTS.md`（事实源）+ 所选工具的桥接文件到目标项目；已有文件默认跳过不覆盖。

### 装完各工具得到什么

| 工具 | 得到什么 |
|------|---------|
| **Claude Code** | CLAUDE.md 桥接 + 5 个斜杠命令（见下表） |
| **Cursor** | 2 条规则：vibe-method（alwaysApply 强制）+ vibe-workflow（按需） |
| **Copilot** | 仓库指令 + 2 个 prompt 文件（vibe-plan / vibe-redteam） |
| **DSH** | 零桥接（原生读 AGENTS.md）+ `.dsh/skills/vibe-method/`（拆解/红队/归档按需加载） |
| **WorkBuddy** | `.workbuddy/skills/vibe-method/`（或用户级 `~/.workbuddy/skills/`），会话内按需调用 |
| **其他** | 对应桥接规则文件 |

### Claude Code 斜杠命令

装完后在 Claude Code 里直接用：

| 命令 | 作用 |
|------|------|
| `/vibe-init` | 初始化项目文档体系（PRD / 进度 / 决策日志 / AGENTS.md） |
| `/vibe-plan <功能>` | 拆成最小纵向切片清单（含 DoD、依赖图） |
| `/vibe-slice <任务>` | 严格按切片执行（含 DoD 核对、熔断） |
| `/vibe-redteam [范围]` | 红队找 bug（只出报告不动手） |
| `/vibe-compact` | 会话收尾：归档进度 + 输出可带走的总结 |

Copilot 版对应 `.github/prompts/vibe-plan.prompt.md` / `vibe-redteam.prompt.md`（在 Copilot 聊天里调用）。

---

## 五、手动安装（不用脚本）

| 工具 | 复制什么 | 到哪 |
|------|---------|------|
| 全部 | `core/AGENTS.md` | 项目根 `AGENTS.md` |
| Claude Code | `claude-code/CLAUDE.md` | 根 `CLAUDE.md` |
| Claude Code | `claude-code/commands/*.md` | `.claude/commands/` |
| Cursor | `cursor/rules/*.mdc` | `.cursor/rules/` |
| Copilot | `copilot/copilot-instructions.md` | `.github/copilot-instructions.md` |
| Copilot | `copilot/prompts/*.prompt.md` | `.github/prompts/` |
| Gemini | `gemini/GEMINI.md` | 根 `GEMINI.md` |
| Devin/Windsurf | `devin/rules/vibe-method.md` | `.devin/rules/`（旧版 `.windsurf/rules/`） |
| Cline | `clinerules/vibe-method.md` | `.clinerules/` |
| Aider | `aider/CONVENTIONS.md` | 根 `CONVENTIONS.md` |
| DSH | 无需桥接 | — （原生读根 `AGENTS.md`） |
| DSH | `skills/vibe-method/SKILL.md` | `.dsh/skills/vibe-method/`（用户级 `~/.dsh/skills/`） |
| WorkBuddy | `skills/vibe-method/SKILL.md` | `.workbuddy/skills/vibe-method/`（用户级 `~/.workbuddy/skills/`） |
| Agent Skills | `skills/vibe-method/SKILL.md` | 你的 skills 目录 |

装完后改规则只改 `AGENTS.md`，桥接文件别重复维护。

---

## 六、验证接入生效

装完问 AI 三个问题：

1. "你的行为规范是什么？"（应回答最小切片、DoD、禁止行为）
2. "开工前你要先查什么？"（应答 docs/progress.md、prd、spec）
3. "同一文件改了 3 次还失败怎么办？"（应答熔断：停止报告）

答不上来 → 检查文件位置对不对、工具是否真的加载了（Cursor 看设置里的 Rules，Claude Code 用 `/memory` 查看）。

---

## 七、进阶

- **团队统一**：把接入包放进模板仓库（template repo），新项目开局自带。
- **CI 门禁**：harness 管行为，CI 管底线（lint/test/secret scan），两层都要。
- **子目录规则**：monorepo 里每个包放自己的 AGENTS.md（就近覆盖，Codex/Cursor 支持嵌套）。
- **Agent Skills**：`skills/vibe-method/SKILL.md` 符合开放 Agent Skills 规范，可复制进任何兼容工具的 skills 目录。

> **回到目录：** [README](../README.md)
