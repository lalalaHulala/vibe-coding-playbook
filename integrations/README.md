# integrations/ —— Harness 工具接入包

> 一条命令，把 Vibe Coding Playbook 的方法论接进你正在用的 AI 编码工具。
> 规则只维护一份（`core/AGENTS.md`），各工具用桥接文件指向它——**改规则只改 AGENTS.md**。

## 一键安装

```powershell
# Windows（PowerShell）——安装到目标项目，全部工具
.\install.ps1 -Target ..\my-project

# 只装 Claude Code 和 Cursor
.\install.ps1 -Target ..\my-project -Tools claude,cursor
```

```bash
# macOS / Linux
./install.sh ../my-project
./install.sh ../my-project claude,cursor
```

用户级安装（装到 `~/.dsh/`、`~/.workbuddy/skills/`，跨项目生效，与目标目录无关）：

```powershell
.\install.ps1 -Target ..\my-project -Tools dsh-user,workbuddy-user
```
```bash
./install.sh ../my-project dsh-user,workbuddy-user
```

安装器会把 `core/AGENTS.md` + 对应工具的桥接文件复制到目标项目，**不覆盖已有文件**（已有文件跳过并提示）。

## 工具 × 规文件矩阵（2026-11 核对）

| 工具 | 原生规则文件 | 读 AGENTS.md？ | 本包的接入方式 |
|------|-------------|---------------|---------------|
| **OpenAI Codex** | `AGENTS.md`（根 + 嵌套） | ✅ 原生 | 直接用 core/AGENTS.md |
| **Cursor** | `.cursor/rules/*.mdc` | ✅ 原生（根+嵌套合并） | vibe-method.mdc（alwaysApply）+ vibe-workflow.mdc |
| **GitHub Copilot** | `.github/copilot-instructions.md` | ✅ 原生（也读 CLAUDE.md/GEMINI.md） | instructions 桥接 + `.github/prompts/*.prompt.md` |
| **Claude Code** | `CLAUDE.md` | ⚠️ 仅当无 CLAUDE.md 时；或配置双读 | `CLAUDE.md` 里 `@AGENTS.md` 导入 + 5 个斜杠命令 |
| **Gemini CLI** | `GEMINI.md` | ⚠️ 需配 `context.fileName` | GEMINI.md 桥接（兜底速览） |
| **Devin Desktop / Windsurf** | `.devin/rules/*.md`（旧 `.windsurf/rules/`） | ✅ 原生 | vibe-method.md 补充 |
| **Cline** | `.clinerules/` | ✅ 原生 | vibe-method.md 补充 |
| **Aider** | `CONVENTIONS.md` | ➖ | CONVENTIONS.md + `.aider.conf.yml` 参考 |
| **DeepSeek Harness (DSH)** | `AGENTS.md` / `CLAUDE.md`（根 + 子目录 + `.local.md` 覆盖层） | ✅ 原生 | core/AGENTS.md 直接生效 + skill 装 `.dsh/skills/` |
| **WorkBuddy** | Skill 体系（`.workbuddy/skills/` / `~/.workbuddy/skills/`） | ➖ 走 Skill | vibe-method SKILL.md 装进 skills 目录 |
| **通用（Agent Skills）** | `SKILL.md` | ➖ | skills/vibe-method/ 可复制进 skills 目录 |

**单一事实源策略：**
```
core/AGENTS.md  ←── 只在这里改规则
    ├── CLAUDE.md            → @AGENTS.md 导入
    ├── GEMINI.md            → 桥接速览
    ├── copilot-instructions → 桥接速览
    ├── .cursor/rules/*.mdc  → 强制补充（Cursor 原生也读 AGENTS.md）
    ├── devin/cline/aider    → 强制补充
    └── dsh                  → 原生读 AGENTS.md（零桥接）
skills/vibe-method/SKILL.md  ←── skill 单一事实源
    ├── .dsh/skills/         → DSH（user 级 ~/.dsh/skills/）
    ├── .workbuddy/skills/   → WorkBuddy（user 级 ~/.workbuddy/skills/）
    └── skills/              → 通用 Agent Skills
```

## 目录结构

```
integrations/
├── install.ps1 / install.sh     # 一键安装器
├── core/AGENTS.md               # ⭐ 单一事实源
├── claude-code/
│   ├── CLAUDE.md                # @AGENTS.md 桥接
│   └── commands/                # 斜杠命令（复制到 .claude/commands/）
│       ├── vibe-init.md         # /vibe-init 项目初始化
│       ├── vibe-plan.md         # /vibe-plan 任务拆解
│       ├── vibe-slice.md        # /vibe-slice 切片执行
│       ├── vibe-redteam.md      # /vibe-redteam 红队找 bug
│       └── vibe-compact.md      # /vibe-compact 会话归档
├── cursor/rules/
│   ├── vibe-method.mdc          # alwaysApply 核心方法论
│   └── vibe-workflow.mdc        # 按需工作流
├── copilot/
│   ├── copilot-instructions.md
│   └── prompts/                 # vibe-plan / vibe-redteam
├── gemini/GEMINI.md
├── devin/rules/vibe-method.md   # Devin Desktop + Windsurf 兼容
├── clinerules/vibe-method.md    # Cline
├── aider/CONVENTIONS.md
└── skills/vibe-method/SKILL.md  # Agent Skills 标准
```

## 手动安装

不用脚本也可以，按矩阵把文件复制到目标项目对应位置即可。注意：

- **Claude Code**：`CLAUDE.md` 里那行 `@AGENTS.md` 是导入语法，别删。
- **Cursor**：`.cursor/rules/` 里的普通 `.md` 会被忽略，必须 `.mdc`。
- **Gemini CLI**：想让它读 AGENTS.md，在 `.gemini/settings.json` 加：
  ```json
  { "context": { "fileName": ["AGENTS.md", "GEMINI.md"] } }
  ```
- **Windsurf 旧版**：`.windsurf/rules/` 兼容路径，内容与 `.devin/rules/` 相同。
- **Aider**：`.aider.conf.yml` 里 `read: CONVENTIONS.md`。
- **DSH（DeepSeek Harness）**：项目根 `AGENTS.md` 原生读取（项目根 = 往上找最近的 `.git`，非 git 仓库时以当前目录为准）；skill 放 `.dsh/skills/vibe-method/SKILL.md`，用户级放 `~/.dsh/skills/`。frontmatter 的 `name` 必须 kebab-case。全局规则另可放 `~/.dsh/AGENTS.md`。
- **WorkBuddy**：项目级 skill 放 `{workspace}/.workbuddy/skills/vibe-method/SKILL.md`，用户级（跨项目）放 `~/.workbuddy/skills/vibe-method/SKILL.md`。

## 升级与维护

- 方法论更新 → 改 `core/AGENTS.md` 后重新跑安装器（已有文件会跳过，手动同步）。
- 桥接文件只在「工具加载规则变了」时才需要改。
- 各工具对 AGENTS.md 的支持随版本变化，拿不准查官方文档。
