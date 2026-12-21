---
id: "gebauer2019uni"
title: "Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles"
year: "2019"
keywords: ["2D scalar fields", "ensembles", "scalar field distributions", "2.5D surface", "colored heightfield", "circular 2D glyphs", "pie-chart glyph", "Gaussian mixture model", "multi-modal distributions", "mean and standard deviation", "climate data", "animation", "confidence ratings", "completion time", "within-subjects", "Wilcoxon signed rank test", "Friedman test"]
topics: ["uncertainty visualization", "empirical evaluation", "climate and ecology", "animation", "sample-based visualization"]
---

# Index: Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles

[Concise summary](../summaries/gebauer2019uni.md) · [Detailed research evidence](../evidence/gebauer2019uni.md) · [Full extracted text](../raw/gebauer2019uni.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Eike Gebauer and Lars Linsen |
| Year | 2019 |
| Type | inproceedings |
| Venue | EuroVis Workshop on Trustworthy Visualization (TrustVis), The Eurographics Association, pp. 7-11 |
| DOI | [10.2312/trvis.20191184](https://doi.org/10.2312/trvis.20191184) |
| Source key | gebauer2019uni |
| Source file | [archived PDF](../../papers/studies/gebauer2019uni.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`climate and ecology`](../catalog/topics.md#climate-and-ecology), [`animation`](../catalog/topics.md#animation), [`sample-based visualization`](../catalog/topics.md#sample-based-visualization)  
**Keywords:** `2D scalar fields`, `ensembles`, `scalar field distributions`, `2.5D surface`, `colored heightfield`, `circular 2D glyphs`, `pie-chart glyph`, `Gaussian mixture model`, `multi-modal distributions`, `mean and standard deviation`, `climate data`, `animation`, `confidence ratings`, `completion time`, `within-subjects`, `Wilcoxon signed rank test`, `Friedman test`

## Evidence-linked findings

- The uni-modal study compared a colored heightfield (mean as height, standard deviation as color) with circular 2D glyphs whose inner circle, ring and outside encode mean minus SD, mean and mean plus SD. ([source passage](../raw/gebauer2019uni.md#p002-b004))
- Fifteen participants with no uncertainty or ensemble visualization experience did six tasks on both displays in a counterbalanced within-subject design, using climate ensemble data with 10 runs. ([source passage](../raw/gebauer2019uni.md#p002-b003))
- Mean errors did not differ for localizing (p = 0.76) or reading (p = 0.40); for comparing two means the heightfield had lower error (p = 0.0016). ([source passage](../raw/gebauer2019uni.md#p003-b005))
- Standard-deviation errors were significantly higher with the glyphs on all three tasks; confidence was higher with the glyphs (p = 0.009) and time did not differ (p = 0.71). ([source passage](../raw/gebauer2019uni.md#p003-b006))
- For multi-modal data, errors did not differ between the animated heightfield and the two glyph designs (p 0.19 to 0.95), but confidence and completion time strongly favoured the glyphs. ([source passage](../raw/gebauer2019uni.md#p004-b002))
- The authors conclude that heightfields and glyphs perform generally equal for uni-modal data and that the choice between the two glyph designs depends on the application. ([source passage](../raw/gebauer2019uni.md#p004-b003))

## Passage map

- **Abstract** — Uni- and multi-modal extensions of colored heightfields and 2D glyphs, compared in user experiments. Printed p. 7. ([raw](../raw/gebauer2019uni.md#p001-b005))
- **Introduction and Related Work** — Ensemble statistics, colored heightfields (Potter et al., Sanyal et al.), Ristovski et al. glyphs, the difficulty of corresponding locations in juxtaposed views, the case for 2D slices. Printed pp. 7-8. ([raw](../raw/gebauer2019uni.md#p001-b007))
- **3. Uncertainty Visualizations for Uni-modal Distributions** — Mean and standard deviation definitions, colored heightfield (Figure 1), 2D circular glyph design (Figure 2). Printed pp. 8-9. ([raw](../raw/gebauer2019uni.md#p002-b003))
- **4. Evaluation of Uni-modal Uncertainty Visualizations** — Hypotheses, six tasks, participants, within-subject design, error, time and confidence measures, Shapiro-Wilk then ANOVA or Wilcoxon. Printed pp. 8-9. ([raw](../raw/gebauer2019uni.md#p002-b002))
- **4. Results and Discussion** — Error results for mean and standard-deviation tasks, confidence and completion time. Printed p. 9. ([raw](../raw/gebauer2019uni.md#p003-b005))
- **5. Uncertainty Visualizations for Multi-modal Distributions** — Gaussian mixture fitted by expectation maximization with AIC, animated colored heightfield, pie-chart and concentric-ring glyphs (Figure 3). Printed pp. 9-10. ([raw](../raw/gebauer2019uni.md#p003-b004))
- **6. Evaluation of Multi-modal Uncertainty Visualizations** — Hypotheses, tasks 7-12, same participants and protocol, Friedman and Bonferroni-Dunn tests, results. Printed p. 10. ([raw](../raw/gebauer2019uni.md#p004-b005))
- **7. Conclusion** — Summary of both experiments and application-dependent choice of glyph design. Printed p. 10. ([raw](../raw/gebauer2019uni.md#p004-b003))
- **References** — Bibliography. Printed p. 11. ([raw](../raw/gebauer2019uni.md#p005-b002))

## Related papers

- [sanyal2009user](../summaries/sanyal2009user.md) — Source of the colored heightfield (mean as height, standard deviation as color) that this paper re-implements; cited as a comparative study with no clear winner.
- [ristovski2019uncertainty](../summaries/ristovski2019uncertainty.md) — Source of the circular 2D glyphs re-implemented and extended here; cited as comparing these glyphs with juxtaposed color maps of mean and standard deviation. Linsen is an author of both papers.
- [lundstrom2007uncertainty](../summaries/lundstrom2007uncertainty.md) — Cited as the early proposal of animation for uncertainty, the idea behind the animated multi-modal heightfield.
- [kovesi2015good](../summaries/kovesi2015good.md) — The color maps were generated following Kovesi's guidelines.

