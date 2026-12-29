---
id: "mason2026ggdibbler"
title: "ggdibbler: Add Uncertainty to Data Visualisations"
year: "2026"
topics: ["software tools", "uncertainty visualization", "statistical graphics", "sample-based visualization"]
---

# ggdibbler: Add Uncertainty to Data Visualisations

**Citation:** Mason, Harriet and Cook, Dianne and Goodwin, Sarah and VanderPlas, Susan (2026)  
**Topics:** `software tools`, `uncertainty visualization`, `statistical graphics`, `sample-based visualization`  
**Drill down:** [paper index](../index/mason2026ggdibbler.md) · [full extracted text](../raw/mason2026ggdibbler.md)

## Why this paper matters

Reference manual of the R package ggdibbler, version 0.6.5. The user writes an ordinary ggplot but replaces variables with distributions; the package draws several sampled values per distribution, side by side, in a subdivided area, or overlaid with transparency, with the goal of signal suppression.

## Key findings

- **User study:** No; this is a software manual.
- **2D uncertainty visualization:** Sampled values drawn in one plot: heatmap cells split into parts side by side, map areas filled with a grid of sampled values (like a pixel map), or transparent overlays.
- Ten values are sampled per distribution by default in the tile and raster functions.
- For geographic areas, the fill is replaced with a grid whose cells each show one outcome from the fill distribution.

## Scope and cautions

- Package documentation, not an empirical evaluation; the perceptual effect of signal suppression is not tested here.
