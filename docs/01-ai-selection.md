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

**WorkBuddy 内置模型速查**（倍率取自官方积分表；能力列取自公开基准，快照 2026-12-01）：

| 模型 | 积分 | 标记 | AA 智能指数 | 代码 DeepSWE | 长任务 TB4.0 | 多模态 MMMU-Pro |
|------|------|------|------------|-------------|-------------|----------------|
| Kimi-K3.1-Pro | x0.97 | 订阅优先 | **46.5**（开源第 1） | **76.3** | **66.8** | 83.4 |
| Hy4 | x0.29 | — | 34.6 | 74.9 | 44.4 | 78.6 |
| DeepSeek-V4.1-Flash | x0.11 | 夜间折扣 | 32.6 | 73.8 | 46.3\* | 76.7 |
| GLM-5.3 | x0.69 | 订阅优先 | 31.7 | 66.9 | 41.2 | — |
| Step-5 | x0.33 | — | 44（旧口径≈31.5） | 67.7 | — | — |
| Xiaomi MiMo-V2.6-Pro | x0.13 | — | 29.9 | — | — | — |
| GLM-5.3-Flash | x0.08 | 订阅优先 | 27.7 | — | — | 视觉 1272\*\* |
| DeepSeek-V4-Pro | x0.51 | 夜间折扣 | 23.1 | SWE 80.6 | — | — |
| GLM-5.4 | x0.69 | 订阅优先 | 未上榜 | KingBench 33.2/60（开源第 1） | — | — |
| GLM-5.2 | x0.79 | 夜间折扣 | — | SWE 78.7\*\*\* | — | — |
| Kimi-K3 | x1.62 | — | — | 67.5 | — | LMArena 1488 |
| MiniMax-M3.1-Flash | x0.08 | — | — | KingBench 24.9/60 | — | Video-MME 85.4 |
| Space-Bunny | x0.08 | — | — | AI BENCHY 通过率 56.1% | — | — |
| Hy4 flash / Kimi-K2.8-Preview | x0.00 / x0.77 | 限时免费 / 订阅优先 | —（同族内插） | — | — | — |

\* SWE-Marathon v1.1；\*\* LMArena Arena Vision 免费模型第 1；\*\*\* Epoch AI 独立运行。
「—」= 无公开实测，index.html 里按同族内插并标注为估算（含 0.85 置信折算），不参与「谁最强」的结论。

**三条选型铁律（按上表实测）：**

1. **编码先看代码分，别信宣传。** DeepSWE 上 Kimi-K3.1-Pro 76.3、Hy4 74.9、DeepSeek-V4.1-Flash 73.8 是一个档；GLM-5.3 66.9、Step-5 67.7 次一档。轻量改动用 GLM-5.3-Flash / Hy4 flash（x0.08–x0.00）。
2. **长程自主别省钱，差距是 20 分级的。** Terminal-Bench 4.0：Kimi-K3.1-Pro 66.8，Hy4 44.4，DeepSeek-V4.1-Flash 40.0。跑几小时的 Agent 任务中途降档 = 前功尽弃。
3. **省钱档有真实好货。** DeepSeek-V4.1-Flash 在 x0.11 档给出 AA 32.6 + DeepSWE 73.8，是性价比拐点；Hy4 在 x0.29 档办公 Agent（APEX-Agents 75.2）反而超过 Kimi-K3.1-Pro（68.2）——**不同任务的最优解不是同一个模型**。

**数据来源**（均为公开榜单，快照 2026-12-01）：
- [Artificial Analysis Intelligence Index v5.0.1](https://artificialanalysis.ai/)（2026-11-28，70 个模型）
- [DeepSWE v1.1 / Terminal-Bench 4.0 / MMMU-Pro 对照表](https://overchat.ai/ai-hub/tencent-hy4)（腾讯 Hy4 官方数据，2026-11-04）与 [DataLearner 对比页](https://www.datalearner.com/benchmark-compare/hy4/kimi-k3-1)
- [SWE-bench Verified / LiveCodeBench 代码榜](https://www.datalearner.com/leaderboards/category/code)（2026-11-15）
- [LMArena](https://lmarena.ai/)（2026-11-22 快照）、KingBench 4（AICodeKing 独立评测）、[noometry 开源编码适配分](https://noometry.com/best/for/local-code)（2026-11-27）、TokenDyno 输出速度
- 积分倍率与限时免费/夜间折扣/订阅优先标记取自 WorkBuddy 模型列表

> 口径：不同基准量纲不同，index.html 先把各维线性映射到 0–100 再按你的情况配权，分数用于横向排序而非绝对能力百分比。厂商自报与独立复现常有差异，采购/选型前请回源核对。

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
