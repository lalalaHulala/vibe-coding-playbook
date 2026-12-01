# Vibe Coding Playbook 🎯

> **The all-in-one playbook for Vibe Coding** — solving three problems: **which AI to use, how to manage the project, where to find assets.**
>
> Not another link dump. A decision framework + management methodology + visual templates you can copy into any project.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

**[中文](README.md)** | English

---

## Why this exists

Vibe Coding's real barrier isn't writing code — it's three **knowledge gaps**:

| Gap | Symptom | Our answer |
|-----|---------|-----------|
| **AI usage** | Don't know which tool fits your project type | [Selection matrix](docs/01-ai-selection.md): project type × stage × budget |
| **Project management** | Scope explodes, context blows up, no idea of progress | [Methodology](docs/02-project-management.md) + [visual dashboard](templates/pm-dashboard.html) |
| **Asset sourcing** | Icons, UI, fonts, illustrations — endless low-quality searching | [Asset guide](docs/05-assets.md): categorized, license-checked |

**Works for every type of Vibe Coding**: web apps, mobile, desktop, games, data tools, mini-programs, scripts.

---

## 📖 Navigation

> **[index.html · Visual Console](index.html) ⭐ start here** — AI selection matrix / PM method map / asset navigation, all visualized.

**Part 1 · AI Usage**
- [01 · AI Tool Selection Matrix](docs/01-ai-selection.md) — pick tools by project type / stage / budget

**Part 2 · Project Management**
- [02 · PM Methodology](docs/02-project-management.md) — minimal vertical slices, circuit breakers, phase DoD
- [03 · Context Engineering](docs/03-context-engineering.md) — AGENTS.md system
- [04 · Visual PM Guide](docs/04-visual-pm.md) — game skill-tree management with 3-layer gates
- [templates/pm-dashboard.html](templates/pm-dashboard.html) ⭐ — single-file interactive PM board

**Part 3 · Assets**
- [05 · Asset Sources](docs/05-assets.md) — UI kits / icons / fonts / images / motion / game assets / audio / 3D

**Part 4 · Playbooks**
- [06 · Playbooks](docs/06-playbooks.md) — battle maps per project type

**Part 5 · Harness Integration**
- [07 · Harness Integration](docs/07-harness-integration.md) — auto-inject rules into Claude Code / Cursor / Copilot / Codex / Gemini / DSH / WorkBuddy
- [integrations/](integrations/) — one-command installer + tool×file matrix
- [tools/](tools/) — local environment scanner (scan-env.ps1 / scan-env.mjs) for AI Selection auto-profiling

```powershell
.\integrations\install.ps1 -Target ..\my-project   # Windows
```
```bash
./integrations/install.sh ../my-project            # macOS / Linux
```

---

## ⚡ 60-Second Start

```
1. Run tools/scan-env.ps1 (or `node tools/scan-env.mjs`) → generates env-scan.json
2. Open index.html visual console → AI Selection tab → import the scan for auto-detected profile (primary tool detected from running processes — manual input fallback), get plan scores across 7 tools (in-use tool gets a continuity bonus + ⚡ badge), click a score for rankings
2. Copy templates/AGENTS.md into your project root
3. Copy templates/pm-dashboard.html → open in browser → fill in your tasks
4. Bookmark asset sites from the Assets tab (index.html)
5. Follow the phase checklist in docs/06-playbooks.md
```

No installation required. Everything is static.

---

## 🎨 Visual Deliverables

**[index.html](index.html) · Visual Console** — the visual entry for all three pillars, zero-dependency single file:

| Tab | What it visualizes |
|-----|--------------------|
| **Console** | Three live modules: AI selection heatmap / delivery pipeline / asset galaxy |
| **AI Selection** | Import a local env scan to auto-fill your profile (budget/experience/type/priority with visible reasons); primary tool auto-detected from running processes (manual input fallback); 7 tools × 7 dimensions scored (in-use tool gets continuity bonus + ⚡ badge). Once a primary tool is set, **the dimension scoring and per-dimension rankings switch to that tool's models** (15 models for WorkBuddy with free/night-discount/subscription badges etc.) — pick one as your primary model, recommendations adapt to your situation; **model scores come from published benchmarks** (Artificial Analysis Intelligence Index, DeepSWE, Terminal-Bench, MMMU-Pro, LMArena), dimensions without public results are interpolated and flagged as estimates, and every source with its snapshot date is listed in the page footer |
| **PM** | The real 9-step delivery pipeline (constitution → specify → clarify → plan → checklist → tasks → analyze → implement → converge — click any step for artifact path, owner, exit criteria and a copy-ready command) + task state machine (5 states, 2 bypasses, with entry/exit rules) + artifact gate table + 6-framework comparison (Spec Kit / BMAD / Superpowers / Kiro / Linear / Vibe Kanban) |
| **Assets** | 191 sites × 18 categories, filterable (UI components, motion components, icons, fonts, illustrations, animation libs, color, UI references, prompts, design systems, mobile, charts, maps, 3D, game, audio/video, mock data, backend), License green/amber at a glance |

---

`templates/pm-dashboard.html` — the flagship deliverable. A **game skill-tree** AI task board, zero-dependency single file. Three views, one job each:

| View | Role |
|------|------|
| **Generate** | 3-step wizard: project description → copy tree-decomposition prompt (AI generates) → paste JSON to launch |
| **Skill Tree** | nodes = tasks, edges = deps; incomplete gray & compact, done lit gold; click opens right drawer |
| **Assets** | asset-injection animations (use counts + pulses) — see what gear the AI was given |

Process gates (dependency / phase / DoD locks) are hard-wired into the tree — no skipping steps.

---

## 🤝 Contributing

Found a great tool, asset, or method? PRs welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 License

[MIT](LICENSE). Third-party resources referenced in docs keep their own licenses.

---

<div align="center">

**If this repo saves you from selection paralysis and project chaos, give it a ⭐.**

*Living document · Issues and PRs welcome*

</div>
