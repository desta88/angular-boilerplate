$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir
$SkillName = "angular-boilerplate"

if (-not (Test-Path (Join-Path $RepoRoot "SKILL.md"))) {
    Write-Error "File SKILL.md tidak ditemukan di $RepoRoot"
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
    $RefDest = Join-Path $Dest "references"
    if (-not (Test-Path $RefDest)) {
        New-Item -ItemType Directory -Path $RefDest -Force | Out-Null
    }
    Copy-Item -Path (Join-Path $RepoRoot "SKILL.md") -Destination (Join-Path $Dest "SKILL.md") -Force
    Copy-Item -Path (Join-Path $RepoRoot "references\*") -Destination $RefDest -Recurse -Force
    Write-Host "[OK] Installed -> $Dest" -ForegroundColor Green
}

Write-Host "DONE! Skill $SkillName aktif di Claude Code, Cursor, Roo Code, Windsurf, Gemini/Antigravity, Codex, dan Copilot." -ForegroundColor Cyan
