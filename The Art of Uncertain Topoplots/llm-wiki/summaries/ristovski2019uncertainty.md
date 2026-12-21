---
id: "ristovski2019uncertainty"
title: "Uncertainty-aware visual analysis of radiofrequency ablation simulations"
year: "2019"
topics: ["uncertainty visualization", "empirical evaluation", "medical visualization", "uncertainty quantification", "visualization design"]
---

# Uncertainty-aware visual analysis of radiofrequency ablation simulations

**Citation:** Gordan Ristovski, Nicole Garbers, Horst K. Hahn, Tobias Preusser and Lars Linsen (2019)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `medical visualization`, `uncertainty quantification`, `visualization design`  
**Drill down:** [paper index](../index/ristovski2019uncertainty.md) · [full extracted text](../raw/ristovski2019uncertainty.md)

## Why this paper matters

Builds an interactive system for radiofrequency (RF) ablation simulations of liver tumours. A stochastic simulation propagates uncertain tissue parameters to a per-voxel ablation probability distribution, summarised by its mean and standard deviation. On 2D slices of the 3D volume, each voxel is drawn as a ring glyph: inner circle mean minus SD, ring mean, outside mean plus SD, all in a perceptually uniform CIELAB red-yellow-green colour map with increasing luminance. Zoomed out, the colours mix to the mean colour; zoomed in, the SD becomes visible. A controlled within-subjects study (12 participants with computer science or mathematics background, 4 of them simulation experts) compared the glyphs with three alternatives: single simulation runs explored by changing parameters, per-voxel distribution plots, and two juxtaposed images of mean and SD. Tasks: order 5 self-chosen voxels by probability (T1) and by uncertainty (T2), and read exact probability and uncertainty values (T3). Measures were error, time and 5-point confidence, tested only glyph versus each alternative. The 4 simulation experts also did a parameter-ranking task (T4), and 4 medical experts gave informal feedback in a workshop.

## Key findings

- Ordering voxels by ablation probability (T1) was answered correctly by all participants. Glyphs did not differ significantly from single runs or from the juxtaposed mean and SD images; glyphs were faster than distribution plots (p = 0.0001).
- Ordering voxels by uncertainty (T2): juxtaposed images had significantly higher error than glyphs (p = 0.03). Against single runs, glyphs had lower error (p = 0.0005), shorter time (29.1 vs 190.5 s, p = 0.0004) and higher confidence (3.92 vs 1.54, p = 0.0005). Against distribution plots only time differed (p = 0.01).
- Reading exact values (T3): juxtaposed images gave significantly more error than glyphs for probability (p = 0.0004) and uncertainty (p printed as 0), and took longer (p = 0.0002). Distribution plots gave lower probability error than glyphs (p = 0.0002) but higher uncertainty error (p = 0.006).
- Preference ranking of the four designs: glyphs 46 points, juxtaposed images 35, distribution plots 27, single runs 12; scoring rule and test not reported. Simulation experts and non-experts never differed significantly in T1-T3.

## Scope and cautions

- Small sample (12; 4 experts for T4) and only pairwise tests of the glyphs against each alternative, with no reported correction for multiple tests; alternatives were not compared with each other. Means for the juxtaposed condition, box plots and per-comparison p-values are only in a supplementary appendix that is not archived. The juxtaposed condition changes both layout and encoding (two colour maps vs per-voxel glyphs), and the text describes users switching between the two images. Some reported statistics are internally inconsistent (T1 summary, T3 single-run sentence).
