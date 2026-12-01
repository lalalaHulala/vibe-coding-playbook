# Vibe Coding Playbook 🎯

> **全类型 Vibecoding 作战手册** —— 解决三件事：**AI 怎么选、项目怎么管、素材哪里找。**
>
> 不是又一个链接收藏夹，而是一套可以直接抄进任何项目的选型决策 + 管理方法 + 可视化模板。

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Status](https://img.shields.io/badge/status-living%20document-orange)](#-持续更新)

**中文** | [English](README_EN.md)

---

## 为什么需要这个项目

Vibe Coding 的门槛不在写代码，在三个**知识盲区**：

| 盲区 | 典型症状 | 本项目的解法 |
|------|---------|-------------|
| **AI 使用方法** | 不知道哪个工具/模型适合自己的项目类型，钱花了效果差 | [选型决策矩阵](docs/01-ai-selection.md)：项目类型 × 阶段 × 预算，一张表定方案 |
| **项目管理** | 需求一锅炖、AI 上下文爆炸、做到一半不知道进度 | [管理方法论](docs/02-project-management.md) + [可视化看板模板](templates/pm-dashboard.html)：直接复制用 |
| **素材来源** | 图标、UI、字体、插画、音效全靠现搜，质量参差 | [素材导航](docs/05-assets.md)：按项目类型分类，标好 License |

**适配所有类型的 Vibe Coding**：Web 应用、移动端、桌面端、游戏、数据工具、小程序、脚本自动化，都有对应 playbook。

---

## 📖 快速导航

> **[index.html · 可视化台](index.html) ⭐ 从这里开始** —— AI 选型矩阵 / 项目管理方法地图 / 素材库导航，三支柱全可视化，浏览器打开即用。

### 🤖 第一部分 · AI 使用方法

- **[01 · AI 工具选型矩阵](docs/01-ai-selection.md)** —— 按项目类型/阶段/预算选工具，附 2026 主流工具横评
- 核心观点：没有全能冠军，只有「任务粒度 × 订阅现状」的最优解

### 📋 第二部分 · 项目管理

- **[02 · 项目管理方法论](docs/02-project-management.md)** —— 最小纵向切片、熔断机制、阶段 DoD
- **[03 · 上下文工程](docs/03-context-engineering.md)** —— AGENTS.md 写法、文档治理、四层上下文
- **[04 · 可视化管理指南](docs/04-visual-pm.md)** —— 游戏技能树点亮式管理：依赖/阶段/DoD 三层门禁
- **[templates/pm-dashboard.html](templates/pm-dashboard.html) ⭐ 核心交付物** —— 单文件交互式 PM 看板，浏览器打开即用

### 🎨 第三部分 · 素材来源

- **[05 · 素材来源大全](docs/05-assets.md)** —— UI 组件 / 图标 / 字体 / 图片插画 / 动效 / 游戏素材 / 音视频 / 3D

### 🗺️ 第四部分 · 按项目类型作战

- **[06 · Playbooks](docs/06-playbooks.md)** —— Web / 移动 / 桌面 / 游戏 / 数据 / 小程序，每类一张作战地图

### 🔌 第五部分 · Harness 接入

- **[07 · Harness 工具接入](docs/07-harness-integration.md)** —— 规则自动注入 Claude Code / Cursor / Copilot / Codex / Gemini / DSH / WorkBuddy 等
- **[integrations/](integrations/)** —— 一键安装包：一条命令让任何 AI 工具守规矩

```powershell
# Windows：把方法论装进你的项目
.\integrations\install.ps1 -Target ..\my-project
```

```bash
# macOS / Linux
./integrations/install.sh ../my-project
```

装完即得：`AGENTS.md`（单一事实源）+ 各工具桥接规则 + Claude Code 五个斜杠命令（`/vibe-plan` `/vibe-slice` `/vibe-redteam` 等）。

---

## ⚡ 60 秒上手

```
1. 跑 tools/scan-env.ps1（或 node tools/scan-env.mjs）→ 生成 env-scan.json
2. 打开 index.html 可视化台 → AI 选型页导入扫描结果 → 自动定档出方案（含主力工具：检测正在运行的进程，检不到就手动输入），点评分看排行
3. 复制 templates/AGENTS.md 到你的项目根目录 → 让 AI 读懂你的规矩
4. 复制 templates/pm-dashboard.html 到项目里 → 浏览器打开 → 填你的任务
5. 素材库页（index.html）→ 把需要的素材站收进书签
6. 按 docs/06-playbooks.md 的阶段清单开干
```

**就这么简单。不需要安装任何东西。**

---

## 📁 仓库结构

```
vibe-coding-playbook/
├── README.md                       ← 你在这里
├── index.html                      # ⭐ 主可视化台（三支柱全可视化）
├── AGENTS.md                       # 本仓库自用的 AI 规范（dogfooding）
├── docs/
│   ├── 01-ai-selection.md          # AI 工具选型矩阵
│   ├── 02-project-management.md    # 项目管理方法论
│   ├── 03-context-engineering.md   # 上下文工程（AGENTS.md 体系）
│   ├── 04-visual-pm.md             # 可视化管理指南
│   ├── 05-assets.md                # 素材来源大全
│   ├── 06-playbooks.md             # 按项目类型作战手册
│   └── 07-harness-integration.md   # Harness 工具接入指南
├── templates/
│   ├── AGENTS.md                   # AI 行为规范模板（直接复制用）
│   ├── PRD-template.md             # 需求文档模板
│   ├── spec-template.md            # 任务规格模板
│   └── pm-dashboard.html           # ⭐ 项目管理可视化看板
├── integrations/                   # 🔌 harness 接入包
│   ├── install.ps1 / install.sh    # 一键安装器（实测通过）
│   ├── core/AGENTS.md              # 规则单一事实源
│   ├── claude-code/                # CLAUDE.md 桥接 + 5 个斜杠命令
│   ├── cursor/rules/               # .mdc 规则（alwaysApply）
│   ├── copilot/                    # instructions + prompts
│   ├── gemini/ devin/ clinerules/ aider/ skills/
│   └── README.md                   # 工具×文件矩阵速查
├── tools/                          # 🔍 本机环境扫描器
│   ├── scan-env.ps1                # Windows 版（硬件+工具链全量）
│   └── scan-env.mjs                # 跨平台 Node 版
├── LICENSE
└── CONTRIBUTING.md
```

---

## 🎨 可视化交付物

**[index.html](index.html) · 主可视化台** —— 手册三支柱的可视化入口，零依赖单文件：

| 页签 | 可视化什么 |
|------|-----------|
| **台** | 三模块总览：AI 选型热力图 / 项目流水线 / 素材星系，点卡片进深页 |
| **AI 选型** | 导入本机扫描自动定档（预算/经验/类型/优先级附推断依据），主力工具按运行进程自动识别（检不到可手动输入），7 工具 × 7 维度出方案评分（在用工具带延续加成与 ⚡ 标记）；定了主力工具后，**维度评分与各维排行都切到该工具下的模型**（WorkBuddy 15 款含限免/夜间折扣/订阅优先标记等），点选即定主力模型，按情况出推荐与补盲区；**模型评分为公开基准实测**（Artificial Analysis 智能指数 / DeepSWE / Terminal-Bench / MMMU-Pro / LMArena），无实测维度按同族内插并标注估算，页脚列明全部来源与快照日期 |
| **项目管理** | 真实交付流水线九步（constitution → specify → clarify → plan → checklist → tasks → analyze → implement → converge，点任一步看制品路径、谁做、出口条件与可复制指令）+ 任务状态机（5 状态 2 旁路，含准入/准出）+ 制品门禁表（缺哪个卡在哪）+ 六个框架对照（Spec Kit / BMAD / Superpowers / Kiro / Linear / Vibe Kanban） |
| **素材库** | 191 站点 × 18 类可筛选导航（UI 组件/动效组件/图标/字体/插画/动画库/配色/界面参考/提示词/设计系统/移动端/图表/地图/3D/游戏/音视频/Mock/后端存储），License 绿/橙分级一眼看清 |

---

`templates/pm-dashboard.html` 是本项目的旗舰交付物——**游戏技能树形态**的 AI 任务管理看板，零依赖单文件。三页动线，一页一事：

| 页签 | 职责 |
|------|------|
| **生成** | 三步向导造树：项目描述 → 复制拆树提示词（AI 自动生成）→ 粘贴 JSON 上线 |
| **技能树** | 节点 = 任务、连线 = 依赖；未完成灰色缩小、完成金色点亮；点击右侧弹出详情 |
| **素材** | 素材库注入动效（引用计数 + 脉冲），看给 AI 装备了什么 |

流程门禁（依赖锁 / 阶段锁 / DoD 锁）钉死在树里，不允许跳步。下载后双击打开即可使用，数据存在浏览器本地，不需要后端。

---

## 🧭 设计原则

1. **决策优先于罗列** —— 不给"100 个工具清单"，给"你该用哪个"的判断规则
2. **模板优先于说教** —— 每个方法论配可直接复制的模板
3. **全类型覆盖** —— 不绑前端、不绑某一家 AI，任何 vibecoding 项目都能用
4. **可视化是刚需** —— 项目管理看不见 = 管不了，所以看板是核心交付物
5. **诚实标注 License** —— 素材商用前必须看清授权

---

## 🤝 参与贡献

发现好工具、好素材、好方法？欢迎 PR！

- 补充资源：在对应文档里加条目，注明 **名称 / 链接 / License / 一句话定位 / 适用场景**
- 修正错误：直接改，附上来源
- 新增 Playbook：按 [docs/06-playbooks.md](docs/06-playbooks.md) 的格式写

详见 [CONTRIBUTING.md](CONTRIBUTING.md)。

---

## 📄 License

[MIT](LICENSE) —— 随便用，包括商用。文档中引用的第三方资源请遵守其各自 License。

---

<div align="center">

**如果这个项目帮你省下了选型和踩坑的时间，给个 ⭐ Star 让更多人看到。**

*Living Document · 持续更新中 · Issue 和 PR 都欢迎*

</div>
