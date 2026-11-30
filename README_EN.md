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

**Part 1 · AI Usage**
- [01 · AI Tool Selection Matrix](docs/01-ai-selection.md) — pick tools by project type / stage / budget

**Part 2 · Project Management**
- [02 · PM Methodology](docs/02-project-management.md) — minimal vertical slices, circuit breakers, phase DoD
- [03 · Context Engineering](docs/03-context-engineering.md) — AGENTS.md system
- [04 · Visual PM Guide](docs/04-visual-pm.md) — kanban / gantt / milestones / risk matrix
- [templates/pm-dashboard.html](templates/pm-dashboard.html) ⭐ — single-file interactive PM board

**Part 3 · Assets**
- [05 · Asset Sources](docs/05-assets.md) — UI kits / icons / fonts / images / motion / game assets / audio / 3D

**Part 4 · Playbooks**
- [06 · Playbooks](docs/06-playbooks.md) — battle maps per project type

**Part 5 · Harness Integration**
- [07 · Harness Integration](docs/07-harness-integration.md) — auto-inject rules into Claude Code / Cursor / Copilot / Codex / Gemini / DSH / WorkBuddy
- [integrations/](integrations/) — one-command installer + tool×file matrix

```powershell
.\integrations\install.ps1 -Target ..\my-project   # Windows
```
```bash
./integrations/install.sh ../my-project            # macOS / Linux
```

---

## ⚡ 60-Second Start

```
1. Open docs/01-ai-selection.md → find your project type → pick tools
2. Copy templates/AGENTS.md into your project root
3. Copy templates/pm-dashboard.html → open in browser → fill in your tasks
4. Bookmark asset sites from docs/05-assets.md
5. Follow the phase checklist in docs/06-playbooks.md
```

No installation required. Everything is static.

---

## 🎨 PM Dashboard Preview

`templates/pm-dashboard.html` — the flagship deliverable. A **game skill-tree** AI task board, zero-dependency single file:

| Module | Features |
|--------|----------|
| 🎮 Skill Tree | nodes = tasks, edges = deps; incomplete gray, done lit gold; compact by default, click opens right drawer |
| 🤖 AI-first | AI nodes (blue) with copyable prompts, human nodes (yellow) for key actions only; AI output share stats |
| 📚 Asset Injection | animated view of asset libraries fed to AI (context/templates/data), per-node asset badges |
| 🚦 Process Gates | dependency lock + phase lock + DoD lock — no skipping steps |
| 🤖 AI Tree Gen | built-in decomposition prompt (JSON schema) — let AI generate the whole tree |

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
