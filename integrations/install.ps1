# Vibe Coding Playbook —— harness 一键安装器（Windows PowerShell）
# 用法：.\install.ps1 -Target ..\my-project [-Tools claude,cursor,copilot,gemini,devin,cline,aider,skills] [-Force]

param(
    [Parameter(Mandatory=$true)][string]$Target,
    [string[]]$Tools = @("claude","cursor","copilot","gemini","devin","cline","aider","skills"),
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$src = Split-Path -Parent $MyInvocation.MyCommand.Path

$Target = (Resolve-Path $Target).Path
if (-not (Test-Path $Target)) { Write-Error "目标目录不存在: $Target"; exit 1 }

# 兼容 -Tools claude,cursor 与 -Tools claude -Tools cursor 两种写法
$toolList = ($Tools -join ",") -split "," | ForEach-Object { $_.Trim().ToLower() } | Where-Object { $_ }
$installed = 0; $skipped = 0

function Copy-Rule([string]$relSrc, [string]$relDst) {
    $s = Join-Path $src $relSrc
    $d = Join-Path $Target $relDst
    if (-not (Test-Path $s)) { Write-Warning "源文件缺失: $relSrc"; return }
    if ((Test-Path $d) -and -not $Force) {
        Write-Host "  跳过（已存在）: $relDst" -ForegroundColor Yellow
        $script:skipped++
        return
    }
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $d) | Out-Null
    Copy-Item $s $d -Force
    Write-Host "  安装: $relDst" -ForegroundColor Green
    $script:installed++
}

Write-Host "== Vibe Coding Playbook harness 安装 ==" -ForegroundColor Cyan
Write-Host "目标: $Target"
Write-Host "工具: $($toolList -join ', ')`n"

# 1) 单一事实源（所有工具共用）
Write-Host "[core] AGENTS.md" -ForegroundColor Cyan
Copy-Rule "core/AGENTS.md" "AGENTS.md"

# 2) 各工具桥接
foreach ($t in $toolList) {
    switch ($t) {
        "claude" {
            Write-Host "[claude-code] CLAUDE.md + 斜杠命令" -ForegroundColor Cyan
            Copy-Rule "claude-code/CLAUDE.md" "CLAUDE.md"
            Copy-Rule "claude-code/commands/vibe-init.md"    ".claude/commands/vibe-init.md"
            Copy-Rule "claude-code/commands/vibe-plan.md"    ".claude/commands/vibe-plan.md"
            Copy-Rule "claude-code/commands/vibe-slice.md"   ".claude/commands/vibe-slice.md"
            Copy-Rule "claude-code/commands/vibe-redteam.md" ".claude/commands/vibe-redteam.md"
            Copy-Rule "claude-code/commands/vibe-compact.md" ".claude/commands/vibe-compact.md"
        }
        "cursor" {
            Write-Host "[cursor] .cursor/rules" -ForegroundColor Cyan
            Copy-Rule "cursor/rules/vibe-method.mdc"   ".cursor/rules/vibe-method.mdc"
            Copy-Rule "cursor/rules/vibe-workflow.mdc" ".cursor/rules/vibe-workflow.mdc"
        }
        "copilot" {
            Write-Host "[copilot] instructions + prompts" -ForegroundColor Cyan
            Copy-Rule "copilot/copilot-instructions.md" ".github/copilot-instructions.md"
            Copy-Rule "copilot/prompts/vibe-plan.prompt.md"    ".github/prompts/vibe-plan.prompt.md"
            Copy-Rule "copilot/prompts/vibe-redteam.prompt.md" ".github/prompts/vibe-redteam.prompt.md"
        }
        "gemini" {
            Write-Host "[gemini] GEMINI.md" -ForegroundColor Cyan
            Copy-Rule "gemini/GEMINI.md" "GEMINI.md"
        }
        "devin" {
            Write-Host "[devin/windsurf] .devin/rules" -ForegroundColor Cyan
            Copy-Rule "devin/rules/vibe-method.md" ".devin/rules/vibe-method.md"
        }
        "windsurf" {
            Write-Host "[windsurf-legacy] .windsurf/rules" -ForegroundColor Cyan
            Copy-Rule "devin/rules/vibe-method.md" ".windsurf/rules/vibe-method.md"
        }
        "cline" {
            Write-Host "[cline] .clinerules" -ForegroundColor Cyan
            Copy-Rule "clinerules/vibe-method.md" ".clinerules/vibe-method.md"
        }
        "aider" {
            Write-Host "[aider] CONVENTIONS.md" -ForegroundColor Cyan
            Copy-Rule "aider/CONVENTIONS.md" "CONVENTIONS.md"
        }
        "skills" {
            Write-Host "[agent-skills] skills/vibe-method" -ForegroundColor Cyan
            Copy-Rule "skills/vibe-method/SKILL.md" "skills/vibe-method/SKILL.md"
        }
        default { Write-Warning "未知工具: $t（可选: claude,cursor,copilot,gemini,devin,windsurf,cline,aider,skills）" }
    }
}

Write-Host "`n== 完成: 新装 $installed 个文件, 跳过 $skipped 个已存在 ==" -ForegroundColor Cyan
Write-Host "提示: 改规则只需编辑目标项目的 AGENTS.md（单一事实源）。"
Write-Host "方法论全文: https://github.com/lalalaHulala/vibe-coding-playbook"
