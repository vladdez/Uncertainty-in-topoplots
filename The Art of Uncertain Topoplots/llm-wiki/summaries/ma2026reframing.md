---
id: "ma2026reframing"
title: "Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics"
year: "2026"
topics: ["software tools", "geospatial uncertainty", "bivariate maps", "uncertainty visualization"]
---

# Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics

**Citation:** Ma, Maggie Xueqi and Li, Weihao and Vu, Quan and Hui, Francis and Tanaka, Emi (2026)  
**Topics:** `software tools`, `geospatial uncertainty`, `bivariate maps`, `uncertainty visualization`  
**Drill down:** [paper index](../index/ma2026reframing.md) · [full extracted text](../raw/ma2026reframing.md)

## Why this paper matters

Presents the R package ggincerta, which builds uncertainty maps directly from ggplot2 layers and scales: bivariate choropleth maps with blended, fading or value-suppressing palettes, pixel maps, glyph maps, and a new dual map. Demonstrated with simulated data and three applications, including cortical fMRI maps.

## Key findings

- **User study:** No.
- **2D uncertainty visualization:** Bivariate map with a blended palette; bivariate map with a fade palette (lightness, transparency or saturation); value-suppressing palette; pixel map; rotated markers or face markers; dual map (marker color for the value, gray fill for the uncertainty).
- The fade palette encodes uncertainty by lightness by default, or by transparency or desaturation.
- Drop-shaped glyphs encode uncertainty by rotation angle; Chernoff faces by the smile.
- The dual map shows the value as glyph color and the uncertainty as gray fill of the region.
- The authors state that their examples do not establish which method suits which task.

## Scope and cautions

- No user evaluation; observations about legibility come from the authors' own simulated examples.
