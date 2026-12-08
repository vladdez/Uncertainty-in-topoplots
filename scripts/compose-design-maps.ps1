# Assemble the small Design Space maps (one per design, journal.typ §4).
#
# 1. In the UnfoldMakie worktree, make_design_maps.jl writes figures/paper/
#    design_maps_canvas.pdf, design_map_basic.pdf and design_maps.json (each map's box).
# 2. This script copies them into figures/compose/design-maps/ and compiles
#    figures/compose/design-maps.typ (cut and scale) into one PDF per map:
#    figures/print/design_map_<name>.pdf.
# Then compile the paper with scripts/compile-journal.ps1 as usual.
#
# -Render first runs make_design_maps.jl (Julia, ~3 min). -OutDir writes the maps
# elsewhere (e.g. for a test) instead of figures/print.

param(
  [string]$Worktree = "C:\Users\Vlad\UnfoldMakie-uncert",
  [switch]$Render,
  [string]$OutDir = ""
)

$ErrorActionPreference = "Stop"
$analysis = Split-Path -Parent $PSScriptRoot
$project = Join-Path $Worktree "uncertainty_project"
$mapDir = Join-Path $project "figures\paper"
$composeDir = Join-Path $analysis "figures\compose"
$target = if ($OutDir) { $OutDir } else { Join-Path $analysis "figures\print" }

if ($Render) {
  Push-Location $Worktree
  try {
    & julia --project=uncertainty_project uncertainty_project/working/plot_fitting/make_design_maps.jl
    if ($LASTEXITCODE -ne 0) { throw "make_design_maps.jl failed (exit $LASTEXITCODE)" }
  } finally { Pop-Location }
}

$inDir = Join-Path $composeDir "design-maps"
New-Item -ItemType Directory -Force $inDir | Out-Null
foreach ($name in @("design_maps_canvas.pdf", "design_map_basic.pdf", "design_maps.json")) {
  $source = Join-Path $mapDir $name
  if (-not (Test-Path -LiteralPath $source)) { throw "Missing $source; run with -Render" }
  Copy-Item -LiteralPath $source -Destination (Join-Path $inDir $name) -Force
}

New-Item -ItemType Directory -Force $target | Out-Null
$maps = (Get-Content -Raw (Join-Path $inDir "design_maps.json") | ConvertFrom-Json).maps
$typ = Join-Path $composeDir "design-maps.typ"
for ($i = 0; $i -lt $maps.Count; $i++) {
  $out = Join-Path $target ("design_map_" + $maps[$i].name + ".pdf")
  & typst compile --no-pdf-tags --pages ($i + 1) $typ $out
  if ($LASTEXITCODE -ne 0) { throw "typst compile failed for page $($i + 1) (exit $LASTEXITCODE)" }
  Write-Output "Small map: $out"
}
