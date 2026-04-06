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

function Decode-Template($Base64) {
  $bytes = [System.Convert]::FromBase64String($Base64)
  $content = [System.Text.Encoding]::UTF8.GetString($bytes)
  if ($content.Length -gt 0 -and $content[0] -eq [char]0xFEFF) {
    return $content.Substring(1)
  }

  $content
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

  $utf8NoBom = New-Object System.Text.UTF8Encoding $false
  [System.IO.File]::WriteAllText($Path, $Content, $utf8NoBom)
}

$readmeBase64 = "IyBBSSDlt6XnqIvluIjmiJDplb/ns7vnu58NCg0K6L+Z5piv5LiA5Liq6Z2i5ZCRIEFJIOW8gOWPkeW3peeoi+W4iOi9rOWei+eahOmVv+acn+WtpuS5oOS7k+W6k+OAgg0KDQojIyDlvZPliY3nm67moIcNCg0KLSDlnKggNS02IOS4quaciOWGheWujOaIkOWQkemAmueUqOWeiyBBSSDlvIDlj5Hlt6XnqIvluIjnmoTovazlnosNCi0g6IGa54Sm5LqS6IGU572R5Lia5Yqh5Lit55qE6L+Q6JCl5LiO5aKe6ZW/5Zy65pmvDQotIOS4u+aJk+aZuuiDveW3peS9nOa1geS4juWGs+etlui+heWKqeezu+e7nw0KLSDlnKjkvY7pooTnrpfmnaHku7bkuIvlu7rnq4vlj6/kuqTku5jjgIHlj6/pnaLor5XjgIHlj6/lhazlvIDlsZXnpLrnmoQgQUkg5bel56iL6IO95YqbDQoNCiMjIOS7k+W6k+aooeWdlwoKLSBgZG9jcy9g77ya6K6+6K6h5paH5qGj44CB6K6h5YiS5paH5qGjCi0gYG1lbW9yeS9g77ya6ZW/5pyf6K6w5b+G44CB5a2m5Lmg56yU6K6w44CB6Zi25q615oC757uTCi0gYHNraWxscy9g77ya5pys5Zyw6IO95Yqb5oqA6IO95YyFCi0gYGN1cnJpY3VsdW0vYO+8mumYtuautei3r+e6v+S4juWRqOiuoeWIkgotIGBzZXR1cC9g77ya5bel5YW344CB546v5aKD44CB5oqA6IO95a6J6KOF6K+05piOCi0gYHNwcmludHMvYO+8muavj+WRqOWGsuWIuuS4jumYtuauteaJp+ihjOiusOW9lQoKIyMg6Ieq5Li+Cgrku47ku5PlupPmoLnnm67lvZXov5DooYwgYHBvd2Vyc2hlbGwgLUV4ZWN1dGlvblBvbGljeSBCeXBhc3MgLUZpbGUgc2NyaXB0cy9ib290c3RyYXAtbGVhcm5pbmctcmVwby5wczFg77yM6ISa5pys5Lya56Gu5L+d55uu5b2V57uT5p6E77yM5bm25Zyo57y65aSx5pe255Sf5oiQIGBSRUFETUUubWRg44CBYGRvY3MvUkVBRE1FLm1kYCDlkowgYC5naXRpZ25vcmVg77yb5oOz6KaB5by65Yi26KaG55uW6L+Z5Lqb5paH5Lu26K+35YqgIGAtRm9yY2Vg44CC5omn6KGM5a6M5oiQ5ZCO5Lya5omT5Y2w5bey56Gu5L+d55qE55uu5b2V5YiX6KGo5LiO6K+05piO44CCCg=="
$docsBase64 = "IyDmlofmoaPmgLvop4gNCg0KIyMgc3VwZXJwb3dlcnMNCg0KLSBgc3BlY3MvYO+8muiuvuiuoeeov+S4jumcgOaxguWumuS5iQ0KLSBgcGxhbnMvYO+8muWunuaWveiuoeWIkuS4juaJp+ihjOaLhuinow0KDQojIyDkvb/nlKjmlrnlvI8KCjEuIOWFiOmYheivu+iuvuiuoeaWh+ahowoyLiDlho3pmIXor7vlrp7mlr3orqHliJIKMy4g5a2m5Lmg6L+H56iL5Lit5oqK6Zi25q6157uT5p6c5ZCM5q2l5pu05paw5YiwIGBtZW1vcnkvYAo0LiDmr4/lkajlhrLliLrnu5Pmnpzmsonmt4DliLAgYHNwcmludHMvYAoKIyMg6Ieq5Li+Cgrku47pobnnm67moLnnm67lvZXov5DooYwgYHBvd2Vyc2hlbGwgLUV4ZWN1dGlvblBvbGljeSBCeXBhc3MgLUZpbGUgc2NyaXB0cy9ib290c3RyYXAtbGVhcm5pbmctcmVwby5wczFgIOWPr+S7peW/q+mAn+aQrei1t+acgOWwj+e7k+aehO+8m+WmguaenOW3suaciSBSRUFETUUvLmdpdGlnbm9yZSDnrYnor7fliqAgYC1Gb3JjZWAg5Lul6KaG55uW5b2T5YmN54mI5pys44CC6ISa5pys5Zyo5o6n5Yi25Y+w6L6T5Ye65bey56Gu5L+d55qE55uu5b2V5YiX6KGo5Lul5L6/56Gu6K6k44CCCg=="

$readme = Decode-Template $readmeBase64
$docsReadme = Decode-Template $docsBase64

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

Ensure-FileContent -Path (Join-Path $root "README.md") -Content $readme -Label "root README.md"
Ensure-FileContent -Path (Join-Path $root ".gitignore") -Content $gitignore -Label ".gitignore"
Ensure-FileContent -Path (Join-Path $root "docs\README.md") -Content $docsReadme -Label "docs/README.md"

Write-Host "Ensured directories: $($dirs -join ', ')." -ForegroundColor Green
Write-Host "Bootstrap complete. Run 'powershell -ExecutionPolicy Bypass -File scripts/bootstrap-learning-repo.ps1' (add -Force to overwrite existing files) from the repo root to rerun."
