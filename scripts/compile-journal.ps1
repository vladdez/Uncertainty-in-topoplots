param(
  [string]$OutputPath
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$journalDirectory = Join-Path $projectRoot "The Art of Uncertain Topoplots"
$journalPath = Join-Path $journalDirectory "journal.typ"
$formatterPath = Join-Path $PSScriptRoot "wrap-journal-prose-width.ps1"

if (-not (Test-Path -LiteralPath $journalPath -PathType Leaf)) {
  throw "journal.typ was not found at: $journalPath"
}

if (-not (Test-Path -LiteralPath $formatterPath -PathType Leaf)) {
  throw "Journal formatter was not found at: $formatterPath"
}

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
  $OutputPath = Join-Path $journalDirectory "journal.pdf"
}
elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) {
  $OutputPath = Join-Path $journalDirectory $OutputPath
}

& $formatterPath -Width 92

# Standalone Typst, not the one bundled with Quarto: Typst 0.14 drops leading zeros from
# article numbers in the bibliography ("e0142444" becomes "e142444").
$minimumTypst = [version]"0.15.0"
$typstCommand = Get-Command typst.exe -ErrorAction SilentlyContinue
if ($null -eq $typstCommand) {
  throw "Typst was not found on PATH. Install it with: winget install Typst.Typst"
}
$typstPath = $typstCommand.Source
$typstVersionText = (& $typstPath --version) -join " "
if ($typstVersionText -notmatch "typst (\d+\.\d+\.\d+)" -or [version]$Matches[1] -lt $minimumTypst) {
  throw "Typst $minimumTypst or newer is needed, found: $typstVersionText. Update it with: winget upgrade Typst.Typst"
}

& $typstPath compile $journalPath $OutputPath --root $journalDirectory
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}

Write-Output "Compiled journal: $OutputPath"
