param ()

$ErrorActionPreference = "Stop"

function Assert-True {
  param (
    [bool]$Condition,
    [string]$Message
  )

  if (-not $Condition) {
    throw $Message
  }
}

function Assert-NoUtf8Bom {
  param (
    [string]$Path
  )

  $bytes = [System.IO.File]::ReadAllBytes($Path)
  $hasBom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
  Assert-True (-not $hasBom) "$Path should be written without a UTF-8 BOM."
}

function Assert-Equal {
  param (
    [string]$Actual,
    [string]$Expected,
    [string]$Message
  )

  if ($Actual -ne $Expected) {
    throw $Message
  }
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("bootstrap-learning-repo-test-" + [System.Guid]::NewGuid().ToString("N"))
$tempScriptsDir = Join-Path $tempRoot "scripts"

try {
  New-Item -ItemType Directory -Path $tempScriptsDir -Force | Out-Null
  Copy-Item -LiteralPath (Join-Path $repoRoot "scripts\bootstrap-learning-repo.ps1") -Destination (Join-Path $tempScriptsDir "bootstrap-learning-repo.ps1")

  powershell -ExecutionPolicy Bypass -File (Join-Path $tempScriptsDir "bootstrap-learning-repo.ps1") -Force | Out-Null

  $readmePath = Join-Path $tempRoot "README.md"
  $docsReadmePath = Join-Path $tempRoot "docs\README.md"
  $gitignorePath = Join-Path $tempRoot ".gitignore"

  Assert-True (Test-Path $readmePath) "README.md should be generated."
  Assert-True (Test-Path $docsReadmePath) "docs/README.md should be generated."
  Assert-True (Test-Path $gitignorePath) ".gitignore should be generated."

  Assert-NoUtf8Bom $readmePath
  Assert-NoUtf8Bom $docsReadmePath
  Assert-NoUtf8Bom $gitignorePath

  $readmeContent = Get-Content -LiteralPath $readmePath -Raw
  $mentionsReadme = $readmeContent.Contains("README.md")
  $mentionsDocsReadme = $readmeContent.Contains("docs/README.md")
  $mentionsGitignore = $readmeContent.Contains(".gitignore")
  $mentionsThreeReadmes = $readmeContent.Contains("三份 README")
  Assert-True ($mentionsReadme -and $mentionsDocsReadme -and $mentionsGitignore -and -not $mentionsThreeReadmes) "README.md should describe the managed files accurately."

  $customReadme = "custom readme"
  $customDocsReadme = "custom docs readme"
  $customGitignore = "custom gitignore"
  [System.IO.File]::WriteAllText($readmePath, $customReadme, (New-Object System.Text.UTF8Encoding $false))
  [System.IO.File]::WriteAllText($docsReadmePath, $customDocsReadme, (New-Object System.Text.UTF8Encoding $false))
  [System.IO.File]::WriteAllText($gitignorePath, $customGitignore, (New-Object System.Text.UTF8Encoding $false))

  powershell -ExecutionPolicy Bypass -File (Join-Path $tempScriptsDir "bootstrap-learning-repo.ps1") | Out-Null

  Assert-Equal (Get-Content -LiteralPath $readmePath -Raw) $customReadme "README.md should not be overwritten without -Force."
  Assert-Equal (Get-Content -LiteralPath $docsReadmePath -Raw) $customDocsReadme "docs/README.md should not be overwritten without -Force."
  Assert-Equal (Get-Content -LiteralPath $gitignorePath -Raw) $customGitignore ".gitignore should not be overwritten without -Force."

  powershell -ExecutionPolicy Bypass -File (Join-Path $tempScriptsDir "bootstrap-learning-repo.ps1") -Force | Out-Null

  Assert-True ((Get-Content -LiteralPath $readmePath -Raw) -ne $customReadme) "README.md should be overwritten when -Force is used."
  Assert-True ((Get-Content -LiteralPath $docsReadmePath -Raw) -ne $customDocsReadme) "docs/README.md should be overwritten when -Force is used."
  Assert-True ((Get-Content -LiteralPath $gitignorePath -Raw) -ne $customGitignore) ".gitignore should be overwritten when -Force is used."
  Assert-NoUtf8Bom $readmePath
  Assert-NoUtf8Bom $docsReadmePath
  Assert-NoUtf8Bom $gitignorePath

  Write-Host "Bootstrap regression checks passed." -ForegroundColor Green
}
finally {
  if (Test-Path $tempRoot) {
    Remove-Item -LiteralPath $tempRoot -Recurse -Force
  }
}
