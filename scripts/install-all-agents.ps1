$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir
$SkillName = "angular-boilerplate"

if (-not (Test-Path (Join-Path $RepoRoot "SKILL.md"))) {
    Write-Error "File SKILL.md tidak ditemukan di $RepoRoot"
    exit 1
}

Write-Host "Installing $SkillName (Angular 19-22+) across all AI agents..." -ForegroundColor Cyan

$AgentSkillDirs = @(
    "$HOME\.claude\skills\$SkillName",
    "$HOME\.cursor\skills\$SkillName",
    "$HOME\.roo\skills\$SkillName",
    "$HOME\.codeium\windsurf\skills\$SkillName",
    "$HOME\.gemini\antigravity\skills\$SkillName",
    "$HOME\.codex\skills\$SkillName",
    "$HOME\.copilot\skills\$SkillName"
)

foreach ($Dest in $AgentSkillDirs) {
    $RefDest = Join-Path $Dest "references"
    if (-not (Test-Path $RefDest)) {
        New-Item -ItemType Directory -Path $RefDest -Force | Out-Null
    }
    Copy-Item -Path (Join-Path $RepoRoot "SKILL.md") -Destination (Join-Path $Dest "SKILL.md") -Force
    Copy-Item -Path (Join-Path $RepoRoot "references\*") -Destination $RefDest -Recurse -Force
    Write-Host "[OK] Installed -> $Dest" -ForegroundColor Green
}

# Auto-check & install companion skill: googlechrome/modern-web-guidance
if ((Test-Path "$HOME\.claude\skills\modern-web-guidance") -or (Test-Path "$HOME\.agents\skills\modern-web-guidance")) {
    Write-Host "[SKIP] Companion skill modern-web-guidance sudah terpasang." -ForegroundColor DarkGray
} elseif (Get-Command npx -ErrorAction SilentlyContinue) {
    Write-Host "[INFO] Memasang companion skill googlechrome/modern-web-guidance..." -ForegroundColor Yellow
    try {
        npx -y skills add googlechrome/modern-web-guidance -g -y
    } catch {
        Write-Host "[WARN] Gagal mengunduh companion skill (lewati)." -ForegroundColor DarkYellow
    }
}

Write-Host "DONE! Skill $SKILLName aktif di semua AI agent." -ForegroundColor Cyan
