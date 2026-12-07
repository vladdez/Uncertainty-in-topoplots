---
id: "kraus2020assessing"
title: "Assessing 2D and 3D Heatmaps for Comparative Analysis: An Empirical Study"
year: "2020"
topics: ["empirical evaluation", "visualization design"]
---

# Assessing 2D and 3D Heatmaps for Comparative Analysis: An Empirical Study

**Citation:** Matthias Kraus, Katrin Angerbauer, Juri Buchmüller, Daniel Schweitzer, Daniel A. Keim, Michael Sedlmair, and Johannes Fuchs (2020)  
**Topics:** `empirical evaluation`, `visualization design`  
**Drill down:** [paper index](../index/kraus2020assessing.md) · [full extracted text](../raw/kraus2020assessing.md)

## Why this paper matters

Compares the conventional juxtaposed 2D heatmap display (two value heatmaps side by side plus a difference map and a sum map) with superimposed ('stacked') 3D mesh heatmaps that users can shift vertically into each other. A 2 (Medium: screen, VR) x 2 (Dimensionality: 2D, 3D) between-subjects study with 48 participants tested Lookup, Locate and Overview comparison tasks on synthetic Gaussian-kernel distributions.

## Key findings

- Lookup (is the value offset between two marked locations larger in heatmap A than in B?): error rates were lower with superimposed 3D heatmaps within each medium; Screen2D had the lowest median score (0.65 vs 0.85-1.00 in the other conditions).
- Overview (is heatmap B a rotated/flipped version of A?): juxtaposed 2D heatmaps were more accurate (median score 1.00 vs 0.75-0.80) and faster (Screen 9.04 s vs 30.42 s; VR 6.24 s vs 15.79 s) than 3D.
- Locate (find the two shared peaks): no significant difference among the four conditions; pooled by dimensionality, 3D had the lower error rate. Memorization did not differ.

## Scope and cautions

- The 2D and 3D conditions differed in channel (color vs height of uniformly colored meshes), interaction (vertical shifting only in 3D) and extra aggregation views (difference and sum maps only in 2D), so the contrast is not a pure layout test; only two synthetic heatmaps were compared, by participants with little heatmap experience.
