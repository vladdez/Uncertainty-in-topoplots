param(
  [string]$OutputPath
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$journalDirectory = Join-Path $projectRoot "The Art of Uncertain Topoplots"
$journalPath = Join-Path $journalDirectory "journal.typ"
$supplementPath = Join-Path $journalDirectory "supplement.typ"
$formatterPath = Join-Path $PSScriptRoot "wrap-journal-prose-width.ps1"

foreach ($path in @($journalPath, $supplementPath, $formatterPath)) {
  if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
    throw "Required file was not found: $path"
  }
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

# --- Figures: one source in Analysis/figures/print ------------------------------------------
# Every image("figures/...") in journal.typ and supplement.typ is copied from figures/print
# (made by the Quarto pages, the Julia scripts, or by hand) into the journal's figures
# folder, only when it changed. Never edit the journal's copies.
$printDirectory = Join-Path $projectRoot "figures\print"
$journalFigures = Join-Path $journalDirectory "figures"
New-Item -ItemType Directory -Force -Path $journalFigures | Out-Null
$referenced = @(foreach ($document in @($journalPath, $supplementPath)) {
    [regex]::Matches([System.IO.File]::ReadAllText($document), 'image\("figures/([^"]+)"') |
      ForEach-Object { $_.Groups[1].Value }
  }) | Sort-Object -Unique

$missingFigures = @($referenced | Where-Object {
    -not (Test-Path -LiteralPath (Join-Path $printDirectory $_) -PathType Leaf)
  })
if ($missingFigures.Count -gt 0) {
  throw "Figures used by the paper but not in figures/print: $($missingFigures -join ', ')"
}
$copied = 0
foreach ($name in $referenced) {
  $source = Join-Path $printDirectory $name
  $target = Join-Path $journalFigures $name
  if (-not (Test-Path -LiteralPath $target) -or
      (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
    Copy-Item -LiteralPath $source -Destination $target -Force
    $copied++
  }
}
if ($copied -gt 0) {
  Write-Output "Copied $copied figure(s) from figures/print."
}
$unused = @(Get-ChildItem -LiteralPath $journalFigures -File |
  Where-Object { $referenced -notcontains $_.Name } | ForEach-Object { $_.Name })
if ($unused.Count -gt 0) {
  Write-Warning "Files in the journal's figures folder that the paper does not use: $($unused -join ', ')"
}

# --- Compile ------------------------------------------------------------------------------
& $typstPath compile $journalPath $OutputPath --root $journalDirectory
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}

Write-Output "Compiled journal: $OutputPath"
