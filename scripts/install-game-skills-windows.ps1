<#
.SYNOPSIS
    Install the 3 free open-source game development skills into Windows Antigravity global skills directory.
.DESCRIPTION
    Clones Donchitos/Claude-Code-Game-Studios (MIT), patch-gg/pixelfx (MIT), and aldegad/sprite-gen (Apache-2.0)
    into $env:USERPROFILE\.gemini\config\skills\ with Antigravity-compatible SKILL.md entrypoints and sprite-gen's
    free open-source Python venv (Pillow + NumPy). Does NOT log into any paid services or configure API keys.
#>
$ErrorActionPreference = "Stop"

$SkillsRoot = Join-Path $env:USERPROFILE ".gemini\config\skills"
New-Item -ItemType Directory -Force -Path $SkillsRoot | Out-Null

Write-Host "Installing free open-source game skills into: $SkillsRoot" -ForegroundColor Cyan

# 1. Donchitos/Claude-Code-Game-Studios
$StudioDir = Join-Path $SkillsRoot "claude-code-game-studios"
if (-not (Test-Path $StudioDir)) {
    git clone --depth=1 https://github.com/Donchitos/Claude-Code-Game-Studios.git $StudioDir
} else {
    Write-Host "[skip clone] $StudioDir already exists"
}

$StudioSkillMd = @'
---
name: claude-code-game-studios
description: >-
  Full indie game development studio workflow adapted from Donchitos/Claude-Code-Game-Studios
  (MIT license): 49 specialist game-dev roles (Creative Director, Game Designer, Lead Programmer,
  Engine Specialists for Web/Godot/Unity/Unreal, Technical Artist, Audio, QA, Producer, Release Manager)
  and 78 lifecycle workflow skills covering prototyping, game briefs, GDDs, engine setup, sprint/story
  execution, playtesting, balance checks, polishing, and release checklists. Use when designing,
  prototyping, architecting, reviewing, or shipping a game with structured studio roles and gates.
license: MIT
---

# Claude Code Game Studios (Antigravity Edition)

Source repository: `https://github.com/Donchitos/Claude-Code-Game-Studios` (MIT License).
All 49 specialist personas live in `.claude/agents/*.md` and all 78 workflow skills live in `.claude/skills/*/SKILL.md` under this skill directory.
Read `CLAUDE.md`, `.claude/docs/coordination-rules.md`, and the target `.claude/skills/<workflow>/SKILL.md` or `.claude/agents/<role>.md` on demand.
'@
Set-Content -Path (Join-Path $StudioDir "SKILL.md") -Value $StudioSkillMd -Encoding UTF8

# 2. patch-gg/pixelfx
$PixelFxDir = Join-Path $SkillsRoot "pixelfx"
if (-not (Test-Path $PixelFxDir)) {
    git clone --depth=1 https://github.com/patch-gg/pixelfx.git $PixelFxDir
} else {
    Write-Host "[skip clone] $PixelFxDir already exists"
}
Copy-Item -Path (Join-Path $PixelFxDir "skills\pixelfx\SKILL.md") -Destination (Join-Path $PixelFxDir "SKILL.md") -Force

# 3. aldegad/sprite-gen (free local Python CLI only; no paid cloud/API login)
$SpriteGenDir = Join-Path $SkillsRoot "sprite-gen"
if (-not (Test-Path $SpriteGenDir)) {
    git clone --depth=1 https://github.com/aldegad/sprite-gen.git $SpriteGenDir
} else {
    Write-Host "[skip clone] $SpriteGenDir already exists"
}

$VenvDir = Join-Path $SpriteGenDir ".venv"
if (-not (Test-Path $VenvDir)) {
    python -m venv $VenvDir
}
$VenvPip = Join-Path $VenvDir "Scripts\pip.exe"
$VenvCli = Join-Path $VenvDir "Scripts\sprite-gen.exe"
& $VenvPip install --upgrade pip setuptools
& $VenvPip install -e $SpriteGenDir

Write-Host "`n=== Verification ===" -ForegroundColor Green
Write-Host "1. claude-code-game-studios SKILL.md: $(Test-Path (Join-Path $StudioDir 'SKILL.md'))"
Write-Host "2. pixelfx SKILL.md: $(Test-Path (Join-Path $PixelFxDir 'SKILL.md'))"
if (Get-Command node -ErrorAction SilentlyContinue) {
    Push-Location $PixelFxDir
    node tools/list.mjs frost | Select-Object -First 5
    Pop-Location
} else {
    Write-Warning "Node.js 18+ not found on PATH; install Node.js to run pixelfx tools."
}
Write-Host "3. sprite-gen SKILL.md: $(Test-Path (Join-Path $SpriteGenDir 'SKILL.md'))"
& $VenvCli --help | Select-Object -First 10

Write-Host "`nDone! Restart Antigravity desktop app if needed to refresh local global skills." -ForegroundColor Cyan
