# 06 · Playbooks —— 按项目类型作战地图

> 每张地图五件事：**推荐技术栈 → 阶段路线 → AI 用法 → 素材入口 → 常见坑。**
> 通用流程见 [02 · 项目管理](02-project-management.md)，这里只写类型差异。

---

## 🌐 Web 应用（React / Vue / Next.js）

| 项 | 内容 |
|----|------|
| **起手栈** | Next.js / Nuxt + Tailwind + shadcn/ui + Lucide |
| **主力 AI** | Cursor（日常）+ Claude Code（重构） |
| **部署** | Vercel / Netlify / Cloudflare Pages |

**阶段路线：**
```
Phase 0 PRD + 页面清单 → Phase 1 路由骨架 + 设计 token
→ Phase 2 核心页面静态 → Phase 3 接 API/状态管理
→ Phase 4 交互与动效 → Phase 5 响应式+SEO+性能
→ Phase 6 上线
```

**素材入口：** [UI 组件](05-assets.md#一ui-组件库) + [动效](05-assets.md#五动效--背景) + [配色](05-assets.md#九配色--设计灵感)

**常见坑：**
- 让 AI 一次生成全部页面 → 拆页面一页一会话
- 样式系统混乱 → Phase 1 就定死 Tailwind 主题
- 不做移动端适配 → Phase 5 之前每页用 DevTools 扫一遍

---

## 📱 移动应用（Flutter / React Native）

| 项 | 内容 |
|----|------|
| **起手栈** | Flutter（一套双端）或 RN + Expo；状态 Riverpod/Redux |
| **主力 AI** | Claude Code（构建链路长）+ Cursor |
| **发布** | App Store / Google Play / 国内安卓渠道 |

**阶段路线：**
```
Phase 0 PRD + 页面流程图 → Phase 1 工程骨架 + 导航
→ Phase 2 核心界面 → Phase 3 状态与本地存储
→ Phase 4 接后端 API → Phase 5 推送/权限/深链
→ Phase 6 真机测试矩阵 → Phase 7 打包提审
```

**素材入口：** [Material 3](05-assets.md#一ui-组件库) + [图标](05-assets.md#二图标) + [Mobbin 界面参考](05-assets.md#九配色--设计灵感)

**常见坑：**
- iOS/Android 权限差异没测 → Phase 6 必须双真机
- 包体积失控 → 素材压缩、懒加载
- 提审被拒 → 隐私政策、权限说明提前写

---

## 🖥️ 桌面应用（Electron / Tauri）

| 项 | 内容 |
|----|------|
| **起手栈** | Tauri（轻量，推荐）或 Electron；前端同 Web 栈 |
| **主力 AI** | Cursor + Claude Code |
| **打包** | Tauri bundler / electron-builder |

**阶段路线：**
```
Phase 0 PRD（明确单机/联网）→ Phase 1 窗口+IPC 骨架
→ Phase 2 核心功能 → Phase 3 本地文件/数据库
→ Phase 4 系统集成（托盘/快捷键/通知）→ Phase 5 自动更新
→ Phase 6 多平台打包测试
```

**素材入口：** 同 Web，外加系统图标规范（各平台 HIG）

**常见坑：**
- IPC 边界没设计好 → 安全与性能双杀，Phase 1 定好协议
- macOS/Windows 打包差异 → Phase 6 尽早双平台
- 自动更新是深坑 → MVP 可以先不做

---

## 🎮 游戏（Unity / Godot / Phaser / HTML5）

| 项 | 内容 |
|----|------|
| **起手栈** | HTML5 原型用 Phaser；正式 2D 用 Godot；3D 用 Unity/Godot |
| **主力 AI** | Claude Code（引擎文件杂、大上下文） |
| **分发** | itch.io / Steam / 小游戏平台 |

**阶段路线：**
```
Phase 0 游戏设计文档（核心循环！）→ Phase 1 灰盒原型（核心玩法可玩）
→ Phase 2 玩法打磨 → Phase 3 素材替换
→ Phase 4 关卡/内容 → Phase 5 音效/UI/打磨
→ Phase 6 平衡性测试 → Phase 7 发布
```

**素材入口：** [Kenney/CC0](05-assets.md#六游戏素材) + [OpenGameArt](05-assets.md#六游戏素材) + [音效](05-assets.md#七音频--视频) + [3D](05-assets.md#八3d-模型)

**常见坑：**
- 跳过灰盒直接堆美术 → 玩法崩了全白做，**Phase 1 必须可玩**
- 素材风格不统一 → 认准一家 CC0 包（如 Kenney）
- 性能没预算 → 移动端游戏 Phase 2 就开始 profile

---

## 📊 数据工具 / 分析面板

| 项 | 内容 |
|----|------|
| **起手栈** | Python（pandas/plotly）或 TS（ECharts/Recharts）+ FastAPI/Streamlit |
| **主力 AI** | Gemini CLI（大文件、批量、免费额度） |
| **部署** | Streamlit Cloud / 内网服务 |

**阶段路线：**
```
Phase 0 数据源盘点 + 指标定义 → Phase 1 数据接入/清洗
→ Phase 2 核心分析逻辑 → Phase 3 可视化面板
→ Phase 4 交互筛选 → Phase 5 导出/定时任务
→ Phase 6 权限与上线
```

**素材入口：** [Tremor/ECharts](05-assets.md#一ui-组件库) + [Mock 数据](05-assets.md#十mock-数据)

**常见坑：**
- 指标口径没定死就画图 → 图全返工，Phase 0 写清口径
- 用合成数据调到完美 → 生产数据一来全崩，早接真实数据
- 图表堆满屏幕 → 一个面板回答一个核心问题

---

## 🟢 微信小程序 / 快应用

| 项 | 内容 |
|----|------|
| **起手栈** | 原生小程序 / Taro / uni-app；UI 用 Vant Weapp / NutUI |
| **主力 AI** | Cursor（贴 IDE 调试器）+ Claude Code |
| **发布** | 微信公众平台提审 |

**阶段路线：**
```
Phase 0 类目资质确认（别写完才发现要资质）→ Phase 1 骨架+登录
→ Phase 2 核心页面 → Phase 3 微信生态能力（支付/订阅消息）
→ Phase 4 体验版内测 → Phase 5 提审
```

**素材入口：** [WeUI/Vant](05-assets.md#一ui-组件库) + [图标](05-assets.md#二图标)

**常见坑：**
- **类目与资质先查**（支付、社交、医疗类都要资质）
- 包体积 2MB 主包限制 → 分包加载
- 审核被拒高频原因：虚拟支付走非微信通道、诱导分享

---

## ⚙️ 脚本 / 自动化 / CLI

| 项 | 内容 |
|----|------|
| **起手栈** | Python 或 Node/Bun；打包 PyPI / npm |
| **主力 AI** | 任意（任务小，Gemini CLI 省钱） |
| **测试** | pytest / vitest 起步就要 |

**阶段路线：**
```
Phase 0 一句话 PRD（输入→输出）→ Phase 1 CLI 骨架+参数解析
→ Phase 2 核心逻辑+测试 → Phase 3 边界处理+日志
→ Phase 4 文档+示例 → Phase 5 打包发布
```

**常见坑：**
- 不写测试就加功能 → 脚本类项目最容易烂尾
- 错误处理裸奔 → 脚本是给别人用的，报错要人话

---

## 通用开局清单（所有类型通用）

开始任何项目前，先跑这 7 条：

1. ☐ 一页 PRD（做什么/不做什么/验收标准）→ [模板](../templates/PRD-template.md)
2. ☐ 复制 [AGENTS.md](../templates/AGENTS.md) 到项目根目录
3. ☐ 选定 AI 工具组合（参考 [01 · 选型](01-ai-selection.md)）
4. ☐ 用「AI 拆树」提示词生成 pm-dashboard.html 技能树（阶段出口标准写进阶段卡）
5. ☐ 最怕的 3 件事写进 PRD 的风险应对（技能树阶段出口标准量化它们）
6. ☐ 素材站收进书签（对应类型）
7. ☐ 范围冻结清单写进 PRD

**然后才是写第一行代码。**

---

*你的项目类型不在列表？按最近的类型改，或提 PR 加一张新地图。*
