---
id: "lundstrom2007uncertainty"
title: "Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation"
year: "2007"
topics: ["uncertainty visualization", "empirical evaluation", "medical visualization", "temporal visualization", "sample-based visualization"]
---

# Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation

**Citation:** Claes Lundström, Patric Ljung, Anders Persson, and Anders Ynnerman (2007)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `medical visualization`, `temporal visualization`, `sample-based visualization`  
**Drill down:** [paper index](../index/lundstrom2007uncertainty.md) · [full extracted text](../raw/lundstrom2007uncertainty.md)

## Why this paper matters

Proposes an explicitly probabilistic transfer function (TF) for direct volume rendering, in which user-drawn trapezoids give each intensity value a likelihood per material, and a probabilistic animation that cycles through a fixed number of frames: in each frame every intensity value is drawn in one pure material color, and each material appears in a share of frames equal to its probability. Three modes order these frames differently (random, grouped random, material sync); a sensitivity lens restricts the animation to a small region. A within-subjects study with 12 physicians (11 radiologists, 1 cardiologist) graded stenosis of 24 simulated vessels under a fixed, deliberately suboptimal TF with three methods: a traditional static rendering (no uncertainty shown), grouped-random animation and material-sync animation, both at 6 fps.

## Key findings

- Aggregated stenosis-grading error (lower is better): material sync median 7.5 (IQR 1.0), grouped random 13 (IQR 3.5), traditional static rendering 14 (IQR 7.5); Friedman test p = 0.0069 (N = 12, test statistic not reported).
- Pairwise Wilcoxon tests: material sync < traditional p = 0.0057; material sync < grouped random p = 0.013; grouped random < traditional p = 0.35 (not significant). Only the material-sync animation beat the static rendering, although the abstract says the animation technique outperforms traditional rendering.
- A free manual TF adjustment 'gold standard', run after the main test, had a median error of 6; it was not compared statistically. In interviews 10 of 12 physicians preferred material sync and 2 grouped random (their accuracy was lowest with that method). No response times were reported.

## Scope and cautions

- Synthetic vessels with deliberately overlapping intensities and a fixed, randomized suboptimal TF; one task (four-grade stenosis scale), N = 12. Only p values are given (no test statistics, effect sizes, or multiple-comparison correction). The best mode, material sync, is a systematic sweep of classification settings rather than random draws, and the most sample-like random mode was not tested. The conclusion speaks of efficiency, but time was not measured.
