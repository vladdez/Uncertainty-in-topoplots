---
id: "lucchesi2021vizumap"
title: "Vizumap: An R Package for Visualising Uncertainty in Spatial Data"
year: "2021"
topics: ["software tools", "geospatial uncertainty", "bivariate maps", "uncertainty visualization"]
---

# Vizumap: An R Package for Visualising Uncertainty in Spatial Data

**Citation:** Lucchesi, Lydia R. and Kuhnert, Petra M. and Wikle, Christopher K. (2021)  
**Topics:** `software tools`, `geospatial uncertainty`, `bivariate maps`, `uncertainty visualization`  
**Drill down:** [paper index](../index/lucchesi2021vizumap.md) · [full extracted text](../raw/lucchesi2021vizumap.md)

## Why this paper matters

Short software paper on the R package Vizumap. It offers four map types for regional estimates with uncertainty: bivariate choropleth map, pixel map (optionally animated), glyph map with rotated glyphs, and exceedance probability map, illustrated with sediment predictions for one Australian catchment.

## Key findings

- **User study:** No, not in this paper. Bivariate maps made with the package were tested later by Kuhnert et al. (2026).
- **2D uncertainty visualization:** Bivariate map; pixel map with sampled values, also animated; glyph map with rotated markers; map of the probability of exceeding a threshold.
- In a pixel map, each region is divided into small pixels whose colors are sampled from the estimate's distribution; uncertain regions look pixelated, certain ones smooth.
- In the glyph map, color shows the estimate and rotation shows the uncertainty.
- Pixel maps can be animated so that uncertain regions flicker.

## Scope and cautions

- Software description with one example data set; no user evaluation.
