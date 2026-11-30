#!/usr/bin/env bash
# Vibe Coding Playbook —— harness 一键安装器（macOS / Linux）
# 用法：./install.sh <目标目录> [工具列表，逗号分隔] [--force]
# 示例：./install.sh ../my-project claude,cursor --force

set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"

TARGET="${1:-}"
TOOLS="${2:-claude,cursor,copilot,gemini,devin,cline,aider,skills}"
FORCE="${3:-}"

if [[ -z "$TARGET" ]]; then
  echo "用法: $0 <目标目录> [claude,cursor,copilot,gemini,devin,cline,aider,skills] [--force]"; exit 1
fi
[[ -d "$TARGET" ]] || { echo "目标目录不存在: $TARGET"; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"

INSTALLED=0; SKIPPED=0

copy_rule() {
  local rel_src="$1" rel_dst="$2"
  local s="$SRC/$rel_src" d="$TARGET/$rel_dst"
  [[ -f "$s" ]] || { echo "  [warn] 源文件缺失: $rel_src"; return; }
  if [[ -f "$d" && "$FORCE" != "--force" ]]; then
    echo "  跳过（已存在）: $rel_dst"; SKIPPED=$((SKIPPED+1)); return
  fi
  mkdir -p "$(dirname "$d")"
  cp "$s" "$d"
  echo "  安装: $rel_dst"; INSTALLED=$((INSTALLED+1))
}

echo "== Vibe Coding Playbook harness 安装 =="
echo "目标: $TARGET"
echo "工具: $TOOLS"
echo

echo "[core] AGENTS.md"
copy_rule "core/AGENTS.md" "AGENTS.md"

IFS=',' read -ra TOOL_ARR <<< "$TOOLS"
for t in "${TOOL_ARR[@]}"; do
  t="$(echo "$t" | tr '[:upper:]' '[:lower:]' | tr -d ' ')"
  case "$t" in
    claude)
      echo "[claude-code] CLAUDE.md + 斜杠命令"
      copy_rule "claude-code/CLAUDE.md" "CLAUDE.md"
      copy_rule "claude-code/commands/vibe-init.md"    ".claude/commands/vibe-init.md"
      copy_rule "claude-code/commands/vibe-plan.md"    ".claude/commands/vibe-plan.md"
      copy_rule "claude-code/commands/vibe-slice.md"   ".claude/commands/vibe-slice.md"
      copy_rule "claude-code/commands/vibe-redteam.md" ".claude/commands/vibe-redteam.md"
      copy_rule "claude-code/commands/vibe-compact.md" ".claude/commands/vibe-compact.md"
      ;;
    cursor)
      echo "[cursor] .cursor/rules"
      copy_rule "cursor/rules/vibe-method.mdc"   ".cursor/rules/vibe-method.mdc"
      copy_rule "cursor/rules/vibe-workflow.mdc" ".cursor/rules/vibe-workflow.mdc"
      ;;
    copilot)
      echo "[copilot] instructions + prompts"
      copy_rule "copilot/copilot-instructions.md" ".github/copilot-instructions.md"
      copy_rule "copilot/prompts/vibe-plan.prompt.md"    ".github/prompts/vibe-plan.prompt.md"
      copy_rule "copilot/prompts/vibe-redteam.prompt.md" ".github/prompts/vibe-redteam.prompt.md"
      ;;
    gemini)
      echo "[gemini] GEMINI.md"
      copy_rule "gemini/GEMINI.md" "GEMINI.md"
      ;;
    devin)
      echo "[devin/windsurf] .devin/rules"
      copy_rule "devin/rules/vibe-method.md" ".devin/rules/vibe-method.md"
      ;;
    windsurf)
      echo "[windsurf-legacy] .windsurf/rules"
      copy_rule "devin/rules/vibe-method.md" ".windsurf/rules/vibe-method.md"
      ;;
    cline)
      echo "[cline] .clinerules"
      copy_rule "clinerules/vibe-method.md" ".clinerules/vibe-method.md"
      ;;
    aider)
      echo "[aider] CONVENTIONS.md"
      copy_rule "aider/CONVENTIONS.md" "CONVENTIONS.md"
      ;;
    skills)
      echo "[agent-skills] skills/vibe-method"
      copy_rule "skills/vibe-method/SKILL.md" "skills/vibe-method/SKILL.md"
      ;;
    "") ;;
    *) echo "  [warn] 未知工具: $t（可选: claude,cursor,copilot,gemini,devin,windsurf,cline,aider,skills）" ;;
  esac
done

echo
echo "== 完成: 新装 $INSTALLED 个文件, 跳过 $SKIPPED 个已存在 =="
echo "提示: 改规则只需编辑目标项目的 AGENTS.md（单一事实源）。"
echo "方法论全文: https://github.com/lalalaHulala/vibe-coding-playbook"
