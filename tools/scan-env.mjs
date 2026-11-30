#!/usr/bin/env node
// vibe-coding-playbook · 本机环境扫描（跨平台 Node 版）
// 只读检测：AI 编程工具、运行时、编辑器、引擎、硬件 → env-scan.json
// 用法：node scan-env.mjs [输出文件名]
// Windows 用户推荐用 scan-env.ps1（硬件信息更全）；本脚本作为跨平台兜底

import { execSync } from "node:child_process";
import { existsSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import os from "node:os";

const out = process.argv[2] || "env-scan.json";
const isWin = process.platform === "win32";

function hasCmd(name) {
  try {
    execSync(isWin ? `where ${name}` : `command -v ${name}`, { stdio: "ignore" });
    return true;
  } catch { return false; }
}

function hasPath(p) {
  try { return existsSync(p); } catch { return false; }
}

// ---- 硬件（尽力而为） ----
let cpu = "", ramGB = 0, gpu = "", osName = `${os.type()} ${os.release()}`;
try {
  cpu = (os.cpus()[0]?.model || "").trim();
  ramGB = Math.round(os.totalmem() / 1024 / 1024 / 1024 * 10) / 10;
} catch {}
if (isWin) {
  try {
    gpu = execSync('powershell -NoProfile -Command "(Get-CimInstance Win32_VideoController | Select-Object -First 1).Name"',
      { encoding: "utf8", timeout: 8000 }).trim();
  } catch {}
} else {
  try {
    gpu = execSync("lspci 2>/dev/null | grep -i 'vga\\|3d\\|display' | head -1 | cut -d: -f3-",
      { encoding: "utf8", timeout: 8000 }).trim();
  } catch {}
}

// ---- CLI 工具 ----
const cliChecks = {
  claude: ["claude"], codex: ["codex"], gemini: ["gemini"], copilot: ["copilot"],
  aider: ["aider"], dsh: ["dsh"], opencode: ["opencode"],
  git: ["git"], gh: ["gh"], node: ["node"], python: ["python", "python3"],
  pip: ["pip", "pip3"], go: ["go"], rustc: ["rustc"], java: ["java"],
  dotnet: ["dotnet"], php: ["php"], flutter: ["flutter"], docker: ["docker"], kubectl: ["kubectl"],
};
const cliFound = [];
for (const [id, cmds] of Object.entries(cliChecks)) {
  if (cmds.some(hasCmd)) cliFound.push(id);
}

// ---- 桌面应用 / 配置目录 ----
const home = os.homedir();
const appChecks = {
  cursor: [join(home, ".cursor")],
  vscode: isWin
    ? [join(process.env.LOCALAPPDATA || "", "Programs/Microsoft VS Code/Code.exe")]
    : ["/Applications/Visual Studio Code.app", join(home, ".vscode")],
  "claude-desktop": [join(home, ".claude")],
  dsh: [join(home, ".dsh")],
  workbuddy: [join(home, ".workbuddy")],
  unity: isWin ? ["C:/Program Files/Unity/Hub/Editor"] : ["/Applications/Unity/Hub/Editor"],
  godot: [join(home, ".godot")],
  "android-studio": isWin
    ? ["C:/Program Files/Android/Android Studio"]
    : ["/Applications/Android Studio.app"],
};
const appFound = [];
for (const [id, paths] of Object.entries(appChecks)) {
  if (paths.some(hasPath)) appFound.push(id);
}

// ---- 正在运行（进程检测 = 主力使用的硬证据）----
const procMap = {
  workbuddy: ["workbuddy"], cursor: ["cursor"], vscode: ["code", "code-insiders"],
  windsurf: ["windsurf"], "claude-desktop": ["claude"],
  pycharm: ["pycharm64", "pycharm"], idea: ["idea64", "idea"],
  "wechat-devtools": ["wechatdevtools"], unity: ["unity", "unityhub"], godot: ["godot"],
  codex: ["codex", "codex-windows-sandbox-service"], dsh: ["dsh"],
};
let procList = "";
try {
  procList = isWin
    ? execSync("tasklist /FO CSV /NH", { encoding: "utf8", timeout: 8000 })
    : execSync("ps -A -o comm=", { encoding: "utf8", timeout: 8000 });
} catch {}
const procNames = new Set(
  procList.split(/\r?\n/)
    .map(l => {
      const m = l.match(/^"?([^",]+?)(?:\.exe)?"?,/i) || l.match(/([^/]+)$/);
      return m ? m[1].trim().toLowerCase() : "";
    })
    .filter(Boolean)
);
const running = {};
for (const [id, names] of Object.entries(procMap)) {
  const hit = names.some(n => procNames.has(n) || [...procNames].some(p => p.startsWith(n)));
  if (hit) running[id] = 1;
}

const result = {
  schema: "vibe-env-scan/1",
  scanned_at: new Date().toISOString().slice(0, 19).replace("T", " "),
  os: osName,
  cpu,
  ram_gb: ramGB,
  gpu,
  cli: cliFound,
  apps: appFound,
  running,
};

writeFileSync(out, JSON.stringify(result, null, 2), "utf8");
console.log(`扫描完成 → ${out}`);
console.log(JSON.stringify(result, null, 2));
