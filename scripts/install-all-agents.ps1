$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir
$SkillName = "angular-clean-boilerplate"
$SkillDir = Join-Path $RepoRoot "skills\$SkillName"

if (-not (Test-Path (Join-Path $SkillDir "SKILL.md"))) {
    Write-Error "File SKILL.md tidak ditemukan di $SkillDir"
    exit 1
}

Write-Host "Installing $SkillName across all AI agents..." -ForegroundColor Cyan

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
    if (-not (Test-Path $Dest)) {
        New-Item -ItemType Directory -Path $Dest -Force | Out-Null
    }
    Copy-Item -Path "$SkillDir\*" -Destination $Dest -Recurse -Force
    Write-Host "[OK] Installed -> $Dest" -ForegroundColor Green
}

Write-Host "DONE! Skill aktif di Claude Code, Cursor, Roo Code, Windsurf, Gemini/Antigravity, Codex, dan Copilot." -ForegroundColor Cyan
