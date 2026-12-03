---
id: "correll2018task"
title: "Value-Suppressing Uncertainty Palettes"
year: "2018"
topics: ["uncertainty visualization", "bivariate color maps", "empirical evaluation"]
---

# Value-Suppressing Uncertainty Palettes

**Citation:** Correll, Michael and Moritz, Dominik and Heer, Jeffrey (2018)  
**Topics:** `uncertainty visualization`, `bivariate color maps`, `empirical evaluation`  
**Drill down:** [paper index](../index/correll2018task.md) · [full extracted text](../raw/correll2018task.md)

## Why this paper matters

Introduces value-suppressing uncertainty palettes (VSUPs), which allocate fewer distinguishable value bins as uncertainty grows. A crowdsourced evaluation compares these palettes with conventional bivariate and juxtaposed maps for identification and decision tasks.

## Key findings

- VSUPs made participants less likely to place tokens on very highly uncertain locations (one-sided KS test on the uncertainty distribution), but did not change average guess uncertainty and led to higher average danger than traditional bivariate maps.
- In identification, superimposed maps outperformed juxtaposed maps (58% vs 51% accuracy) and discrete maps outperformed continuous maps (63% vs 47%); legend shape and VSUP vs standard quantization had no significant effect on identification accuracy.

## Scope and cautions

- Results come from two 24-person crowdsourced experiments with color-only encodings, weakly correlated value and uncertainty, and a loss-framed game; the authors note VSUPs assume uncertain values should be down-weighted and are sensitive to the binning scheme.
