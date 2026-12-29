---
id: "inglis2024visualisations"
title: "Visualisations for Bayesian Additive Regression Trees"
year: "2024"
topics: ["software tools", "uncertainty visualization", "statistical graphics", "bivariate color maps"]
---

# Visualisations for Bayesian Additive Regression Trees

**Citation:** Inglis, Alan and Parnell, Andrew and Hurley, Catherine (2024)  
**Topics:** `software tools`, `uncertainty visualization`, `statistical graphics`, `bivariate color maps`  
**Drill down:** [paper index](../index/inglis2024visualisations.md) · [full extracted text](../raw/inglis2024visualisations.md)

## Why this paper matters

Presents plots for Bayesian additive regression tree models in the R package bartMan. For uncertainty in 2D, a heatmap of variable importance and interactions uses a value-suppressing palette, with posterior uncertainty given as the coefficient of variation.

## Key findings

- **User study:** No.
- **2D uncertainty visualization:** Heatmap with a value-suppressing palette; uncertainty is the coefficient of variation.
- Importance is on the heatmap diagonal and interactions off the diagonal.
- The authors prefer the coefficient of variation because larger proportions tend to have greater uncertainty.
- In a simulated example, most spurious importance values had a moderate relative uncertainty in the value-suppressing heatmap.

## Scope and cautions

- No user study of the displays; the benefit of the palette is shown by the authors' reading of examples.
