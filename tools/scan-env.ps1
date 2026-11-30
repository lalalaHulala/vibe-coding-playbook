# vibe-coding-playbook · 本机环境扫描（Windows / PowerShell）
# 只读检测：AI 编程工具、运行时、编辑器、引擎、硬件 → env-scan.json
# 用法：powershell -ExecutionPolicy Bypass -File scan-env.ps1 [-Out env-scan.json]
# 被扫描的项目：可视化台 index.html「AI 选型」页可导入该 JSON 自动定档

param([string]$Out = "env-scan.json")
$ErrorActionPreference = "SilentlyContinue"

function Test-Cmd([string]$name) {
    return [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

function Test-PathAny([string[]]$paths) {
    foreach ($p in $paths) { if (Test-Path $p) { return $true } }
    return $false
}

# ---- 硬件 ----
$cpu = ""
$ramGB = 0
$gpu = ""
$diskFreeGB = 0
try {
    $cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim()
} catch {}
try {
    $cs = Get-CimInstance Win32_ComputerSystem
    $ramGB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
} catch {}
try {
    $g = (Get-CimInstance Win32_VideoController | Select-Object -First 1).Name
    if ($g) { $gpu = $g.Trim() }
} catch {}
try {
    $diskFreeGB = [math]::Round((Get-PSDrive -Name (Get-Location).Drive.Name).Free / 1GB, 1)
} catch {}
$osCaption = ""
try { $osCaption = (Get-CimInstance Win32_OperatingSystem).Caption } catch {}
if (-not $osCaption) { $osCaption = [System.Environment]::OSVersion.VersionString }

# ---- CLI 工具（Get-Command = 在 PATH 上）----
$cliChecks = [ordered]@{
    "claude"    = @("claude")
    "codex"     = @("codex")
    "gemini"    = @("gemini")
    "copilot"   = @("copilot")
    "aider"     = @("aider")
    "dsh"       = @("dsh")
    "opencode"  = @("opencode")
    "git"       = @("git")
    "gh"        = @("gh")
    "node"      = @("node")
    "python"    = @("python", "python3")
    "pip"       = @("pip", "pip3")
    "go"        = @("go")
    "rustc"     = @("rustc")
    "java"      = @("java")
    "dotnet"    = @("dotnet")
    "php"       = @("php")
    "flutter"   = @("flutter")
    "docker"    = @("docker")
    "kubectl"   = @("kubectl")
}
$cliFound = @()
foreach ($k in $cliChecks.Keys) {
    foreach ($cmd in $cliChecks[$k]) {
        if (Test-Cmd $cmd) { $cliFound += $k; break }
    }
}

# ---- 桌面应用（常见安装路径 + 注册表卸载项）----
$appChecks = [ordered]@{
    "cursor"        = @("$env:LOCALAPPDATA\Programs\cursor\Cursor.exe", "$env:ProgramFiles\Cursor\Cursor.exe")
    "vscode"        = @("$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe", "$env:ProgramFiles\Microsoft VS Code\Code.exe")
    "windsurf"      = @("$env:LOCALAPPDATA\Programs\Windsurf\Windsurf.exe")
    "claude-desktop"= @("$env:LOCALAPPDATA\AnthropicClaude\claude.exe", "$env:ProgramFiles\Anthropic\Claude\Claude.exe")
    "unity"         = @("$env:ProgramFiles\Unity\Hub\Editor", "$env:ProgramFiles\Unity Hub\Unity Hub.exe")
    "unreal"        = @("$env:ProgramFiles\Epic Games\Launcher", "$env:ProgramFiles\Epic Games\UE_5*")
    "godot"         = @("$env:LOCALAPPDATA\Programs\Godot*", "$env:ProgramFiles\Godot*")
    "android-studio"= @("$env:ProgramFiles\Android\Android Studio", "$env:LOCALAPPDATA\Programs\Android Studio*")
    "wechat-devtools"=@("$env:ProgramFiles\Tencent\微信web开发者工具", "$env:ProgramFiles(x86)\Tencent\微信web开发者工具")
    "idea"          = @("$env:ProgramFiles\JetBrains\IntelliJ IDEA*", "$env:LOCALAPPDATA\Programs\IntelliJ IDEA*")
    "pycharm"       = @("$env:ProgramFiles\JetBrains\PyCharm*")
    "workbuddy"     = @("$env:ProgramFiles\WorkBuddy*")
}
$appFound = @()
foreach ($k in $appChecks.Keys) {
    if (Test-PathAny $appChecks[$k]) { $appFound += $k }
}
# 注册表兜底：扫描卸载列表关键词（补漏路径不标准的安装）
try {
    $reg = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
                            "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*",
                            "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*" -ErrorAction SilentlyContinue
    $regNames = ($reg | ForEach-Object { $_.DisplayName }) -join " | "
    $regMap = [ordered]@{
        "cursor" = "Cursor"; "vscode" = "Visual Studio Code"; "windsurf" = "Windsurf"
        "claude-desktop" = "Claude"; "unity" = "Unity"; "unreal" = "Unreal Engine"
        "godot" = "Godot"; "android-studio" = "Android Studio"; "wechat-devtools" = "微信开发者工具"
        "idea" = "IntelliJ"; "pycharm" = "PyCharm"; "workbuddy" = "WorkBuddy"
    }
    foreach ($k in $regMap.Keys) {
        if ($regNames -match [regex]::Escape($regMap[$k]) -and $appFound -notcontains $k) { $appFound += $k }
    }
} catch {}

# ---- 正在运行（进程检测 = 主力使用的硬证据）----
$procMap = [ordered]@{
    "workbuddy"      = @("WorkBuddy")
    "cursor"         = @("Cursor")
    "vscode"         = @("Code")
    "windsurf"       = @("Windsurf")
    "claude-desktop" = @("claude")
    "pycharm"        = @("pycharm64", "pycharm")
    "idea"           = @("idea64", "idea")
    "wechat-devtools"= @("wechatdevtools")
    "unity"          = @("Unity", "UnityHub")
    "godot"          = @("Godot")
    "codex"          = @("codex", "codex-windows-sandbox-service")
    "dsh"            = @("dsh")
}
$running = [ordered]@{}
foreach ($k in $procMap.Keys) {
    $count = 0
    foreach ($p in $procMap[$k]) {
        try {
            $procs = @(Get-Process -Name $p -ErrorAction SilentlyContinue)
            if ($procs.Count -gt 0) { $count += $procs.Count }
        } catch {}
    }
    if ($count -gt 0) { $running[$k] = $count }
}

# ---- 终端 / 其他信号 ----
$signals = @()
if (Test-Path "$env:USERPROFILE\.claude") { $signals += "claude-config" }
if (Test-Path "$env:USERPROFILE\.codex") { $signals += "codex-config" }
if (Test-Path "$env:USERPROFILE\.gemini") { $signals += "gemini-config" }
if (Test-Path "$env:USERPROFILE\.dsh") { $signals += "dsh-config" }
if (Test-Path "$env:USERPROFILE\.cursor") { $signals += "cursor-config" }
if (Test-Path "$env:USERPROFILE\.workbuddy") { $signals += "workbuddy-config" }
if ($env:WT_SESSION) { $signals += "windows-terminal" }
if (Test-Cmd "nvim") { $signals += "neovim" }
if (Test-Cmd "pwsh") { $signals += "powershell7" }

$result = [ordered]@{
    schema     = "vibe-env-scan/1"
    scanned_at = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    os         = $osCaption
    cpu        = $cpu
    ram_gb     = $ramGB
    gpu        = $gpu
    disk_free_gb = $diskFreeGB
    cli        = @($cliFound)
    apps       = @($appFound)
    running    = $running
    signals    = @($signals)
}

$json = $result | ConvertTo-Json -Depth 4
$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path (Get-Location) $Out), $json, $utf8)
Write-Host "扫描完成 → $Out"
Write-Host $json
