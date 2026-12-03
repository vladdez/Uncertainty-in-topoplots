# Assemble Figure 1 (teaser) from the Makie panels.
#
# 1. In the UnfoldMakie worktree, make_figure1.jl writes figures/paper/figure1_panels.pdf
#    (all six panels, no labels) and figure1_panels.json (each panel's box).
# 2. This script copies both into figures/compose/figure1/ and compiles
#    figures/compose/figure1.typ (labels, gaps) to figures/print/example_topoplots.pdf.
# Then compile the paper with scripts/compile-journal.ps1 as usual.
#
# -Render first runs make_figure1.jl (Julia) before composing. -Out writes the result
# elsewhere (e.g. a test PDF) instead of figures/print.

param(
  [string]$Worktree = "C:\Users\Vlad\UnfoldMakie-uncert",
  [switch]$Render,
  [string]$Out = ""
)

$ErrorActionPreference = "Stop"
$analysis = Split-Path -Parent $PSScriptRoot
$project = Join-Path $Worktree "uncertainty_project"
$panelDir = Join-Path $project "figures\paper"
$fontDir = Join-Path $project "fonts"   # Lato (downloaded there by lato_fonts.jl)
$composeDir = Join-Path $analysis "figures\compose"
$target = if ($Out) { $Out } else { Join-Path $analysis "figures\print\example_topoplots.pdf" }

if ($Render) {
  Push-Location $Worktree
  try {
    & julia --project=uncertainty_project uncertainty_project/working/plot_fitting/make_figure1.jl
    if ($LASTEXITCODE -ne 0) { throw "make_figure1.jl failed (exit $LASTEXITCODE)" }
  } finally { Pop-Location }
}

$inDir = Join-Path $composeDir "figure1"
New-Item -ItemType Directory -Force $inDir | Out-Null
foreach ($name in @("figure1_panels.pdf", "figure1_panels.json")) {
  $source = Join-Path $panelDir $name
  if (-not (Test-Path -LiteralPath $source)) { throw "Missing $source; run with -Render" }
  Copy-Item -LiteralPath $source -Destination (Join-Path $inDir $name) -Force
}
if (-not (Test-Path -LiteralPath (Join-Path $fontDir "Lato-Regular.ttf"))) {
  throw "Lato not found in $fontDir; run make_figure1.jl once (it downloads Lato)"
}

& typst compile --font-path $fontDir (Join-Path $composeDir "figure1.typ") $target
if ($LASTEXITCODE -ne 0) { throw "typst compile failed (exit $LASTEXITCODE)" }
Write-Output "Composed Figure 1: $target"
