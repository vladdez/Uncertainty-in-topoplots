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
$supplementOutputPath = Join-Path $journalDirectory "supplement.pdf"

& $formatterPath -Width 92

# Standalone Typst, not the one bundled with Quarto: Typst 0.14 drops leading zeros from
# article numbers in the bibliography ("e0142444" becomes "e142444").
$minimumTypst = [version]"0.15.0"
# Runs on Windows (Windows PowerShell or pwsh) and macOS (pwsh). $IsMacOS is unset, so false,
# in Windows PowerShell.
$installHint = if ($IsMacOS) { "brew install typst" } else { "winget install Typst.Typst" }
$upgradeHint = if ($IsMacOS) { "brew upgrade typst" } else { "winget upgrade Typst.Typst" }
$typstCommand = Get-Command typst -CommandType Application -ErrorAction SilentlyContinue |
  Select-Object -First 1
if ($null -eq $typstCommand) {
  throw "Typst was not found on PATH. Install it with: $installHint"
}
$typstPath = $typstCommand.Source
$typstVersionText = (& $typstPath --version) -join " "
if ($typstVersionText -notmatch "typst (\d+\.\d+\.\d+)" -or [version]$Matches[1] -lt $minimumTypst) {
  throw "Typst $minimumTypst or newer is needed, found: $typstVersionText. Update it with: $upgradeHint"
}

# --- Figures: one source in Analysis/figures/print ------------------------------------------
# Every image("figures/...") in journal.typ and supplement.typ is copied from figures/print
# (made by the Quarto pages, the Julia scripts, or by hand) into the journal's figures
# folder, only when it changed. Never edit the journal's copies.
$printDirectory = Join-Path $projectRoot "figures/print"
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

# --- Cross-references between the paper and the supplement --------------------------------
# 1. The paper cites the supplement with #sref("label"). Query the paper for the order of
#    first citation (supp-order.json) and for the numbers of its own figures
#    (journal-numbers.json, used by the supplement's #jref).
# 2. The supplement places its parts in that order. Query it for the resulting numbers of
#    every labeled table, figure and section (supp-numbers.json, used by #sref).
# 3. Check the citations, then compile both PDFs.

$utf8WithoutBom = [System.Text.UTF8Encoding]::new($false)

function Invoke-TypstQuery {
  param([string]$Document, [string]$Selector)

  # The result goes to stdout; warnings go to stderr and are dropped here (the compile
  # below shows them).
  $previousPreference = $ErrorActionPreference
  $ErrorActionPreference = "Continue"
  $output = & $typstPath query $Document $Selector --field value --one --root $journalDirectory 2>$null
  $exitCode = $LASTEXITCODE
  $ErrorActionPreference = $previousPreference
  if ($exitCode -ne 0) {
    throw "typst query $Selector on $Document failed (exit $exitCode). Compile it to see the error."
  }
  return ($output -join "`n")
}

function Write-JsonIfChanged {
  param([string]$Path, [string]$Json)

  # Write only on change, so Nextcloud and git do not see a new file on every build.
  $current = if (Test-Path -LiteralPath $Path) { [System.IO.File]::ReadAllText($Path) } else { "" }
  if ($current.Trim() -ne $Json.Trim()) {
    [System.IO.File]::WriteAllText($Path, $Json.Trim() + "`n", $utf8WithoutBom)
    Write-Output "Updated $(Split-Path -Leaf $Path)."
  }
}

$orderJson = Invoke-TypstQuery $journalPath "<supp-order>"
$journalIndexJson = Invoke-TypstQuery $journalPath "<journal-index>"
Write-JsonIfChanged (Join-Path $journalDirectory "supp-order.json") $orderJson
Write-JsonIfChanged (Join-Path $journalDirectory "journal-numbers.json") $journalIndexJson

$suppIndexJson = Invoke-TypstQuery $supplementPath "<supp-index>"
Write-JsonIfChanged (Join-Path $journalDirectory "supp-numbers.json") $suppIndexJson

# Windows PowerShell passes a JSON array on as one object; the inner pipe unrolls it.
$order = @(($orderJson | ConvertFrom-Json) | ForEach-Object { $_ })
$suppIndex = $suppIndexJson | ConvertFrom-Json
$known = @($suppIndex.PSObject.Properties.Name)

$missing = @($order | Where-Object { $known -notcontains $_ })
if ($missing.Count -gt 0) {
  throw "The paper cites labels that the supplement does not have: $($missing -join ', ')"
}

# IEEE: tables and figures are numbered separately, each in the order of first citation.
foreach ($kind in @("Table", "Figure")) {
  $numbers = @($order | ForEach-Object { $suppIndex.$_ } |
    Where-Object { $_ -match "^$kind S(\d+)$" } | ForEach-Object { [int]$Matches[1] })
  for ($i = 1; $i -lt $numbers.Count; $i++) {
    if ($numbers[$i] -lt $numbers[$i - 1]) {
      Write-Warning ("The paper cites supplement $($kind.ToLower())s out of order: " +
        (($numbers | ForEach-Object { "$kind S$_" }) -join ", ") +
        ". Move the citation or the item within its part of supplement.typ.")
      break
    }
  }
}

# --- Compile ------------------------------------------------------------------------------
& $typstPath compile $supplementPath $supplementOutputPath --root $journalDirectory
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}
Write-Output "Compiled supplement: $supplementOutputPath"

& $typstPath compile $journalPath $OutputPath --root $journalDirectory
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}

Write-Output "Compiled journal: $OutputPath"
