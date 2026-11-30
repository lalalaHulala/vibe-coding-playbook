# 01 · AI 工具选型矩阵

> **核心结论先行：没有全能冠军。** 选型的第一变量是你已有的订阅和工作入口，第二变量是任务粒度。
> 花 5 分钟看完这章，能省下几个月的订阅费和返工时间。

---

## 一、选型决策框架（先走这棵树）

```
你每天打开代码的第一站是？
│
├─ 编辑器（VS Code 系） ──→ Cursor 为主力
│
├─ 终端 ──→ Claude Code / Codex CLI / Gemini CLI 择一
│           │
│           ├─ 已有 Claude Pro/Max 订阅 ──→ Claude Code
│           ├─ 已有 ChatGPT Plus/Pro ──→ Codex CLI
│           ├─ 预算敏感 / 要大上下文 ──→ Gemini CLI（免费额度）
│           └─ 极客 / 想用本地模型 ──→ Aider / OpenCode
│
└─ GitHub ──→ GitHub Copilot（补全 + PR Agent 已成套）
```

**三条铁律：**

1. **先盘点订阅再掏钱。** Claude Pro、ChatGPT Plus、Cursor Pro 都在 $20/月档，编码能力是"顺带"权益。已有哪个订阅，就先用哪个的编码工具。
2. **任务粒度决定工具。** 大粒度多文件任务 → 给带规划模式的工具（Claude Code Plan Mode、Cursor Composer）；小粒度批量修改 → headless / CI 自动化（Codex CLI、Gemini CLI 脚本化）。
3. **只买一个主力 + 一个补盲区。** 五工具全开 = 五份账单 + 五套上下文碎片。

---

## 二、2026 主流工具横评

> 评分参考多家横评共识（自主性、代码质量 ×2 权重）。价格与模型以官网为准，此处只给决策画像。

| 工具 | 一句话画像 | 最适合 | 最大代价 | 适合任务粒度 |
|------|-----------|--------|---------|-------------|
| **Claude Code** | 平台化终端智能体 | 重终端工作流、大型重构、代码审查、长任务 | 周限触顶后确定性下降；无免费档 | 大（规划模式） |
| **Cursor** | 体验闭环的 IDE 派 | IDE 重度用户、要补全+评审+Agent 一体 | 重度用量账单爬坡快 | 中～大 |
| **OpenAI Codex** | 绑定订阅的全端选手 | ChatGPT 订阅用户、云端并行、批量任务 | 模型线迭代快，旧模型退役频繁 | 中（批量自动化） |
| **Gemini CLI** | 免费额度的生态敲门砖 | 预算敏感、脚本化批量、超大上下文 | 生态与自动化纵深较弱 | 中～小 |
| **GitHub Copilot** | GitHub 流程原生 | PR 驱动团队、企业合规 | 大粒度自主任务弱于前三 | 小～中 |
| **WorkBuddy** | Skill/插件/云服务一体智能体 | 中文场景、多端任务、素材与技能复用 | 新生态，深度 IDE 体验弱于 Cursor | 中～大 |
| **DSH** | AGENTS.md 原生终端智能体 | 规则单一事实源、终端长任务、中文 | 生态较新，插件面窄 | 中～大 |
| **Aider** | git 原教旨螺丝刀 | 极客、本地模型、纯 git 工作流 | 无云端并行、无团队管理面 | 小～中 |
| **Devin / 云端 Agent** | 平行火力投射 | 多任务并行、异步长跑 | 贵；评审带宽跟不上产出速率 | 大（并行） |

### 按能力维度速查

| 维度 | 第一梯队 | 说明 |
|------|---------|------|
| 自主长任务 | Claude Code、Devin | 能接模糊 brief 自己跑完 |
| 代码质量/推理 | Claude Code、Cursor | 复杂重构、跨文件理解 |
| IDE 工作流融合 | Cursor、Copilot | 体验丝滑程度 |
| 云端并行 | Codex、Devin、Cursor Cloud | 异步多任务 |
| 成本控制 | Gemini CLI、Copilot | 免费额度 / 低价 |
| 上下文理解 | Claude Code、Gemini CLI | 大仓库长会话 |
| 中文与多端 | WorkBuddy、DSH | 中文场景、Skill 生态、多端任务 |

---

## 三、按项目类型选型

| 项目类型 | 推荐主力 | 推荐辅助 | 理由 |
|---------|---------|---------|------|
| **Web 应用**（React/Vue/Next） | Cursor | Claude Code | 前端迭代快、要实时预览，IDE 体验关键 |
| **移动应用**（Flutter/RN/原生） | Claude Code | Cursor | 构建链路长、多平台调试，终端大任务能力强 |
| **桌面应用**（Electron/Tauri） | Cursor | Claude Code | 同 Web，但打包配置复杂时切终端 |
| **游戏**（Unity/Godot/HTML5） | Claude Code | Copilot | 引擎文件多、场景配置杂，大上下文更重要 |
| **数据工具/脚本** | Gemini CLI | Claude Code | 批量处理、大文件分析，免费额度友好 |
| **小程序** | Cursor | Claude Code | 迭代快、要贴 IDE 调试器 |
| **API/后端服务** | Claude Code | Codex CLI | 接口设计与重构是长任务 |
| **文档/落地页** | Copilot | 任意 | 轻量任务，随主力工具顺带做 |

---

## 三·五、工具定了再选模型（模型列表选择）

工具只是外壳，真正干活的是里面的模型。**先定工具 → 再从该工具的模型列表里选**，index.html 的「你的模型」区已内置各工具的模型列表，点选即定。

**WorkBuddy 内置模型速查**（官方积分倍率，越低越省；标记为列表促销位）：

| 模型 | 能力标签 | 积分 | 标记 | 推荐场景 |
|------|---------|------|------|---------|
| Hy4 | 推理+视觉 | x0.29 | — | 混元旗舰，推理与多模态均衡 |
| Hy4 flash | 推理+视觉 | x0.00 | 限时免费 | 快而省的日常款，先用它跑 |
| DeepSeek-V4.1-Flash | 推理 | x0.11 | 夜间折扣 | 代码快改、批量小活 |
| GLM-5.4 | 推理+视觉 | x0.69 | 订阅优先 | 代码与智能体强，新旗舰 |
| GLM-5.3 | 推理+视觉 | x0.69 | 订阅优先 | 多步任务稳，主力档 |
| GLM-5.3-Flash | 推理+视觉 | x0.08 | 订阅优先 | 白菜价快跑，批量友好 |
| GLM-5.2 | 推理+视觉 | x0.79 | 夜间折扣 | 1M 上下文，擅长长程任务 |
| Space-Bunny | 推理 | x0.08 | — | 轻量款，闲聊与小任务 |
| MiniMax-M3.1-Flash | 推理+视觉 | x0.08 | — | 多模态快档，智能体友好 |
| Kimi-K3.1-Pro | 推理+视觉 | x0.97 | 订阅优先 | 长程自主最强档 |
| Kimi-K3 | 推理+视觉 | x1.62 | — | 长程自主任务，前端开发突出 |
| Kimi-K2.8-Preview | 推理+视觉 | x0.77 | 订阅优先 | 预览版，尝鲜新能力 |
| DeepSeek-V4-Pro | 推理+视觉 | x0.51 | 夜间折扣 | 1M 上下文，高性能推理 |
| Step-5 | 推理+视觉 | x0.33 | — | 多模态见长，音视频理解 |
| Xiaomi MiMo-V2.6-Pro | 推理+视觉 | x0.13 | — | 高性价比旗舰，研究与构建均衡 |

**三条选型铁律：**

1. **编码优先看代码分。** 重构/多文件 → Kimi-K3.1-Pro、GLM-5.4、Kimi-K3；轻量修改 → DeepSeek-V4.1-Flash / GLM-5.3-Flash（x0.08～x0.11 档）。
2. **长程自主别省钱。** 一次跑几小时的任务用旗舰档（Kimi-K3.1-Pro / Kimi-K3 / GLM-5.2），中途改用便宜模型 = 前功尽弃。
3. **批量/日常压成本。** 能用 x0.00～x0.13 档（Hy4 flash 限免、GLM-5.3-Flash、MiMo-V2.6-Pro）跑的，别开 x1.62 档；先用便宜款试，不行再升档。夜间折扣/订阅优先标记的时段与订阅规则以 WorkBuddy 官方为准。

> 其他工具同理：Claude Code → Fable/Opus/Sonnet/Haiku 档位；Cursor → Sonnet/Opus/GPT/Gemini 可切换；Gemini CLI → Pro/Flash 两档。index.html 的模型列表会随主力工具自动切换。

---

## 四、按阶段选工具（同一项目不同阶段换武器）

| 阶段 | 推荐工具 | 用法 |
|------|---------|------|
| **0. 想法→需求** | 任意对话 AI + PRD 模板 | 不写代码。产出：PRD + 范围冻结清单 |
| **1. 架构设计** | Claude Code（Plan Mode）/ ChatGPT | 产出：技术方案、目录结构、数据模型 |
| **2. 骨架搭建** | Cursor / Claude Code | 大任务一把梭，但限定在骨架范围内 |
| **3. 功能迭代** | Cursor（日常）+ Claude Code（硬骨头） | 最小纵向切片，一次一个闭环 |
| **4. 调试修复** | Claude Code | 红队提示让它自己找 bug |
| **5. 重构优化** | Claude Code | 多文件重构是它的主场 |
| **6. 测试审查** | Claude Code / Copilot PR Agent | 让 AI 假设代码有 bug 列失败场景 |
| **7. 部署运维** | Codex CLI / Gemini CLI | 脚本化批量、CI 集成 |

---

## 五、模型怎么选（工具定了再选模型档位）

| 需求 | 选什么 | 注意 |
|------|--------|------|
| 复杂推理、架构、重构 | Opus 级 / o 系列 / Gemini Pro | 贵但值，用在刀刃上 |
| 日常功能迭代 | Sonnet 级 / GPT 主力 / Gemini Flash | 性价比甜点 |
| 批量小修改、格式化、文档 | Flash 级 / mini 系列 | 别用大炮打蚊子 |
| 本地/隐私敏感 | 本地模型（Aider + Ollama 等） | 能力有差距，看场景 |

**成本控制心法：**
- 上下文就是钱。别把整个仓库灌进对话，让 AI 按需读文件。
- 长会话定期 `/compact` 或开新会话。
- 重度使用（每天数小时）先粗算 API 账，再决定订阅 vs 按量。

---

## 六、组合推荐（直接抄）

| 你的情况 | 推荐组合 | 月成本量级 |
|---------|---------|-----------|
| 个人开发者，预算 $20 | Cursor **或** Claude Pro 二选一 | $20 |
| 个人全职 vibecoding | Claude Max + Cursor Pro | $100+ |
| 学生/试水 | Gemini CLI（免费）+ Copilot 免费档 | ≈ $0 |
| 小团队（3-10 人） | Cursor 统一 IDE + Claude Code 终端基建 | 按席位 |
| 企业合规优先 | Copilot（对齐 GitHub 组织）+ 内部终端 Agent | 定制 |

**易浪费的组合：** 五工具全开；三入口同时改同一个 Monorepo；为工具单开订阅却没用完已有订阅的编码权益。

---

## 七、提示词模式速查（什么时候说什么话）

完整模板见 [templates/](../templates/)，这里给核心模式：

| 模式 | 什么时候用 | 一句话示例 |
|------|-----------|-----------|
| **锚定上下文** | 每个会话开头 | "我在开发 X 模块，参考 Y 的代码风格" |
| **最小切片** | 所有开发任务 | "只实现 Z，不改响应格式，不动其他文件" |
| **确认再继续** | 方案可能跑偏时 | "先给方案，我确认后再写代码" |
| **红队找 bug** | 实现完成后 | "假设这段代码有 bug，列 3 个最可能的失败场景和复现测试" |
| **真实数据验证** | 合成测试通过后 | "用脱敏生产数据跑一遍，关注空值/超长/时区" |
| **换会话** | 话题切换时 | 不同话题开不同会话，别一个会话做所有事 |

**反模式（别这么干）：**
- ❌ "帮我把这个系统完善一下"（黑盒大指令 = 灾难）
- ❌ 一个会话从需求做到部署（上下文必炸）
- ❌ 不看 AI 方案直接说"做吧"，做完再返工

---

## 八、延伸深挖

| 想深入 | 去看 |
|--------|------|
| Claude Code 最佳实践 | [shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) (69k★) |
| 上下文工程 | [coleam00/context-engineering-intro](https://github.com/coleam00/context-engineering-intro) (13k★) |
| Spec 驱动开发 | [github/spec-kit](https://github.com/github/spec-kit) (153k★)、[Fission-AI/OpenSpec](https://github.com/Fission-AI/OpenSpec) (76k★) |
| Cursor 规则集 | [PatrickJS/awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules) (41k★) |
| 更多工具清单 | [filipecalegario/awesome-vibe-coding](https://github.com/filipecalegario/awesome-vibe-coding) |

---

> **下一章：** [02 · 项目管理方法论](02-project-management.md) —— 工具选好了，怎么把项目管住。
