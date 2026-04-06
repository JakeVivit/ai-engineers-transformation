param (
  [switch]$Force
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$root = Resolve-Path (Join-Path $scriptDir "..")

$dirs = @(
  "docs",
  "docs\superpowers",
  "docs\superpowers\specs",
  "docs\superpowers\plans",
  "memory",
  "memory\session-notes",
  "skills",
  "skills\ai-solution-design",
  "skills\ai-engineer-foundation",
  "skills\ai-app-and-agent",
  "skills\data-and-evaluation",
  "skills\model-tuning-local-llm",
  "skills\ai-system-optimization",
  "skills\offer-ready-execution",
  "curriculum",
  "setup",
  "sprints",
  "scripts"
)

foreach ($dir in $dirs) {
  $target = Join-Path $root $dir
  New-Item -ItemType Directory -Force -Path $target | Out-Null
}

function Ensure-FileContent($Path, $Content, $Label) {
  $exists = Test-Path $Path
  if ($exists -and -not $Force) {
    Write-Host "Skipping existing $Label at $Path (use -Force to overwrite)." -ForegroundColor Yellow
    return
  }

  if ($exists) {
    Write-Host "Overwriting $Label at $Path." -ForegroundColor Cyan
  }
  else {
    Write-Host "Creating $Label at $Path." -ForegroundColor Green
  }

  Set-Content -Path $Path -Value $Content -Encoding UTF8
}

$readme = @'
# AI Engineer Growth System

This folder structure supports the learning system described in `docs/superpowers`.

## Bootstrap

Run `powershell -ExecutionPolicy Bypass -File scripts/bootstrap-learning-repo.ps1` from the repo root to create the directories and base files. Add `-Force` to rewrite README/.gitignore/docs/README when you need to refresh them.
'@

$gitignore = @"
.worktrees/
.venv/
__pycache__/
.pytest_cache/
.mypy_cache/
node_modules/
dist/
build/
coverage/
.idea/
.vscode/
Thumbs.db
.DS_Store
*.log
"@

$docsReadme = @'
# Docs Overview

## superpowers

- `specs/`: design briefs
- `plans/`: execution plans

## Usage

1. Read the upstream specs first.
2. Follow the associated plans.
3. Keep `memory/` and `sprints/` updated with the outputs.

## Bootstrap

Run `powershell -ExecutionPolicy Bypass -File scripts/bootstrap-learning-repo.ps1` to rehydrate this structure. Add `-Force` when you want to override the existing README files.
'@

Ensure-FileContent -Path (Join-Path $root "README.md") -Content $readme -Label "root README.md"
Ensure-FileContent -Path (Join-Path $root ".gitignore") -Content $gitignore -Label ".gitignore"
Ensure-FileContent -Path (Join-Path $root "docs\README.md") -Content $docsReadme -Label "docs/README.md"

Write-Host "Ensured directories: $($dirs -join ', ')." -ForegroundColor Green
Write-Host "Bootstrap complete. Run 'powershell -ExecutionPolicy Bypass -File scripts/bootstrap-learning-repo.ps1' (add -Force to overwrite existing files) from the repo root to rerun."
