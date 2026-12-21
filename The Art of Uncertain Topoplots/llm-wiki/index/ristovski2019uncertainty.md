---
id: "ristovski2019uncertainty"
title: "Uncertainty-aware visual analysis of radiofrequency ablation simulations"
year: "2019"
keywords: ["ring glyphs", "radiofrequency ablation", "stochastic simulation", "ablation probability", "mean and standard deviation", "juxtaposed maps", "coincident display", "CIELAB color scales", "traffic-light color map", "color blending", "level of detail", "slice-based visualization", "voxel", "probability distributions", "parameter space analysis", "normalized Kendall tau distance", "completion time", "confidence ratings", "preference", "domain experts", "within-subjects"]
topics: ["uncertainty visualization", "empirical evaluation", "medical visualization", "uncertainty quantification", "visualization design"]
---

# Index: Uncertainty-aware visual analysis of radiofrequency ablation simulations

[Concise summary](../summaries/ristovski2019uncertainty.md) · [Detailed research evidence](../evidence/ristovski2019uncertainty.md) · [Full extracted text](../raw/ristovski2019uncertainty.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Gordan Ristovski, Nicole Garbers, Horst K. Hahn, Tobias Preusser and Lars Linsen |
| Year | 2019 |
| Type | article |
| Venue | Computers & Graphics, vol. 79, pp. 24-35 |
| DOI | [10.1016/j.cag.2018.12.005](https://doi.org/10.1016/j.cag.2018.12.005) |
| Source key | ristovski2019uncertainty |
| Source file | [archived PDF](../../papers/studies/ristovski2019uncertainty.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`medical visualization`](../catalog/topics.md#medical-visualization), [`uncertainty quantification`](../catalog/topics.md#uncertainty-quantification), [`visualization design`](../catalog/topics.md#visualization-design)  
**Keywords:** `ring glyphs`, `radiofrequency ablation`, `stochastic simulation`, `ablation probability`, `mean and standard deviation`, `juxtaposed maps`, `coincident display`, `CIELAB color scales`, `traffic-light color map`, `color blending`, `level of detail`, `slice-based visualization`, `voxel`, `probability distributions`, `parameter space analysis`, `normalized Kendall tau distance`, `completion time`, `confidence ratings`, `preference`, `domain experts`, `within-subjects`

## Evidence-linked findings

- Each voxel of a 2D slice is drawn as a glyph of two concentric circles: inner circle coloured by mean minus SD, ring by the mean, outside by mean plus SD, using one perceptually uniform red-yellow-green colour map. ([source passage](../raw/ristovski2019uncertainty.md#p005-b019))
- The controlled study compared the glyphs with single simulation runs, per-voxel distribution plots, and separate mean and SD images (Fig. 11); 12 participants with a computer science or mathematics background, 4 of them simulation experts, used all four designs on different data sets. ([source passage](../raw/ristovski2019uncertainty.md#p009-b002))
- For ordering voxels by uncertainty (T2), splitting mean and uncertainty into two images gave significantly higher error than the glyphs (p = 0.03). ([source passage](../raw/ristovski2019uncertainty.md#p010-b003))
- For reading exact values (T3), the two separate images gave significantly more error for probability (p = 0.0004) and uncertainty (p printed as 0) and took longer (p = 0.0002) than the glyphs. ([source passage](../raw/ristovski2019uncertainty.md#p011-b002))
- In the preference ranking the glyphs scored 46 points, separate images 35, distribution plots 27 and manual parameter analysis 12. ([source passage](../raw/ristovski2019uncertainty.md#p011-b002))
- The authors conclude that the glyph-based approach proved effective and intuitive. ([source passage](../raw/ristovski2019uncertainty.md#p012-b003))

## Passage map

- **Abstract** — Stochastic RF ablation simulation, coordinated views, 2D uncertainty glyphs with perceptually uniform colour, parameter plots, controlled user study. Journal p. 24. ([raw](../raw/ristovski2019uncertainty.md#p001-b010))
- **Introduction** — RF ablation planning, uncertain tissue parameters, design goals for the glyph, clinical requirement for still images, overview of the three studies and contributions C1-C3. Journal pp. 24-25. ([raw](../raw/ristovski2019uncertainty.md#p001-b012))
- **Related work** — RF ablation visualization (traffic-light colours), medical uncertainty visualization, Raidou et al. circles on dose maps, Sanyal et al. (2010) weather glyphs, parameter space analysis. Journal pp. 25-26. ([raw](../raw/ristovski2019uncertainty.md#p002-b003))
- **Stochastic simulation** — PDE model of RF ablation, uncertain tissue properties, stochastic FEM with polynomial chaos; per-voxel temperature mean and SD. Journal pp. 26-27. ([raw](../raw/ristovski2019uncertainty.md#p003-b002))
- **Uncertainty-aware ablation computation** — CEM43 thermal dose, soft ablation probability between lower and upper bounds, sampling the temperature CDF (Fig. 2) to get per-voxel ablation probability mean and SD; control parameters. Journal p. 27. ([raw](../raw/ristovski2019uncertainty.md#p004-b002))
- **Visual encoding of ablation probability distribution** — Design goals G1-G4, one glyph versus two views, CIELAB red-yellow-green map with increasing luminance, concentric-circle glyph (Fig. 3). Journal pp. 27-29. ([raw](../raw/ristovski2019uncertainty.md#p004-b010))
- **Interactive visual analysis** — Volume renderer, three linked axis-aligned slices with glyphs and contours (Figs. 4-5), parameter plots for selected voxels, time slider. Journal pp. 29-30. ([raw](../raw/ristovski2019uncertainty.md#p006-b003))
- **Application scenario** — Liver with two tumours, 97 x 97 x 97 simulation cube, results and parameter analyses (Figs. 6-10, Table 1), discussion of sampling. Journal pp. 30-32. ([raw](../raw/ristovski2019uncertainty.md#p007-b006))
- **User evaluation: set-up and methods** — Three investigations; four designs (Fig. 11), 12 participants, measures, error definitions. Journal pp. 32-33. ([raw](../raw/ristovski2019uncertainty.md#p009-b003))
- **User evaluation: tests, tasks and results T1-T3** — Shapiro-Wilk, Friedman or paired t-test per pair; hypotheses and Tasks T1-T4; results for T1, T2 and the start of T3. Journal p. 33. ([raw](../raw/ristovski2019uncertainty.md#p010-b003))
- **User evaluation: T3 to medical experts' feedback** — Rest of T3, summary of hypotheses, expert vs non-expert check, preference points, Task T4 with simulation experts, informal feedback, medical experts' workshop. Journal pp. 34-35. ([raw](../raw/ristovski2019uncertainty.md#p011-b002))
- **Conclusion and discussion** — Glyph approach called effective and intuitive; future sources of uncertainty (segmentation, needle position). Journal p. 35. ([raw](../raw/ristovski2019uncertainty.md#p012-b003))

## Related papers

- [gebauer2019uni](../summaries/gebauer2019uni.md) — Shares the last author (Linsen); re-implements these ring glyphs for 2D scalar field ensembles and cites this paper's comparison with juxtaposed mean and SD views.
- [gillmann2021uncertainty](../summaries/gillmann2021uncertainty.md) — Survey of uncertainty in medical imaging that cites this paper under treatment planning; it describes the target as the brain, whereas this paper applies the glyphs to liver tumours.

