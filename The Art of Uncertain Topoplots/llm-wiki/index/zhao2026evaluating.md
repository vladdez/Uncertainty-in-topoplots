---
id: "zhao2026evaluating"
title: "Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions"
year: "2026"
keywords: ["spatial correlation", "scalar field distributions", "small multiples", "animation", "hypothetical outcome plots", "color scales", "Viridis", "Gaussian process", "IoU", "crowdsourced study"]
topics: ["sample-based visualization", "uncertainty visualization", "empirical evaluation"]
---

# Index: Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions

[Concise summary](../summaries/zhao2026evaluating.md) · [Detailed research evidence](../evidence/zhao2026evaluating.md) · [Full extracted text](../raw/zhao2026evaluating.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Yayan Zhao and Matthew Berger |
| Year | 2026 |
| Type | article |
| Venue | IEEE Transactions on Visualization and Computer Graphics, 32(1), 188-198 |
| DOI | [10.1109/TVCG.2025.3633830](https://doi.org/10.1109/TVCG.2025.3633830) |
| Source key | zhao2026evaluating |
| Source file | [archived PDF](../../papers/candidates/juxtaposed-superimposed/zhao2026evaluating.pdf) |

## Search terms

**Topics:** [`sample-based visualization`](../catalog/topics.md#sample-based-visualization), [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation)  
**Keywords:** `spatial correlation`, `scalar field distributions`, `small multiples`, `animation`, `hypothetical outcome plots`, `color scales`, `Viridis`, `Gaussian process`, `IoU`, `crowdsourced study`

## Evidence-linked findings

- The introduction lists the findings: small multiples increase recognition of correlation over animation, animation improves accuracy in specifying where the region is, the difference is mainly a translation of the brushed region, and multi-hue color raises recognition but leads to underestimating the region. ([source passage](../raw/zhao2026evaluating.md#p002-b003))
- Visualization type interacted with target size for reported frequency (chi-square = 33.5110, df = 1); small multiples were higher than animation only for the larger target (odds ratio = 0.61645, z = -3.59, p = 0.00033). ([source passage](../raw/zhao2026evaluating.md#p006-b004))
- Animation produced significantly more accurate brushed regions than small multiples in IoU (chi-square = 16.6087, df = 1, p = 4.594e-5), supporting H2. ([source passage](../raw/zhao2026evaluating.md#p007-b004))
- Small multiples produced significantly more translation error than animation (estimate = -0.0396, t = -4.565, p = 1.627e-5), while size and rotation were not affected by visualization type. ([source passage](../raw/zhao2026evaluating.md#p008-b006))

## Passage map

- **Abstract** — Study aims: animation versus juxtaposed views of scalar-field samples, color scales, and distribution factors. ([raw](../raw/zhao2026evaluating.md#p001-b005))
- **Introduction, publication details and findings list** — Motivation (ensembles, Gaussian-process posteriors), received/published dates and DOI, and the four summarized findings. ([raw](../raw/zhao2026evaluating.md#p001-b007))
- **Related work: animation vs small multiples** — Hypothetical outcome plots and prior animation-versus-small-multiples studies (Robertson, Brehmer, Archambault). ([raw](../raw/zhao2026evaluating.md#p003-b002))
- **Design rationale, data model and hypotheses** — Small multiples versus animation as HOP, the Gaussian background and elliptical foreground model, discriminability ratio (Eq. 3), and H1-H3. ([raw](../raw/zhao2026evaluating.md#p004-b002))
- **Stimulus levels and tasks** — Figure 3 levels of length scale and size, recognition (frequency) and description (brushing) tasks, color scales, IoU and affine alignment. ([raw](../raw/zhao2026evaluating.md#p005-b002))
- **Interface, procedure and recognition model** — Frame rate, durations, numbers of fields, unequal data between conditions, beta-regression model. ([raw](../raw/zhao2026evaluating.md#p006-b002))
- **Sample and recognition results** — 2 x 2 x 4 x 5 x 2 design, N = 88 on Prolific, data-factor, color and visualization effects on reported frequency. ([raw](../raw/zhao2026evaluating.md#p006-b004))
- **Discriminability interaction and IoU results** — Three-way visualization interaction, recognition discussion, and IoU accuracy by visualization and data factors. ([raw](../raw/zhao2026evaluating.md#p007-b004))
- **Translation results** — Figures 8-10 and the translation model: small multiples localize with more error. ([raw](../raw/zhao2026evaluating.md#p008-b006))
- **Scale and rotation results, limitations** — Viridis underestimates size; no rotation effects; limits on pattern type and color maps. ([raw](../raw/zhao2026evaluating.md#p009-b002))
- **Discussion and further limitations** — Descriptive recognition rates, interpretation of the trade-off, unequal data between conditions, no inter-frame transitions. ([raw](../raw/zhao2026evaluating.md#p009-b003))

## Related papers

- [hullman2015hypothetical](../summaries/hullman2015hypothetical.md) — Original hypothetical outcome plots study; Zhao and Berger treat their animation of scalar-field samples as an instance of a HOP and cite it.
- [kale2019hypothetical](../summaries/kale2019hypothetical.md) — HOPs for trend judgments by untrained observers, cited by Zhao and Berger as prior HOP evidence; here the HOP is extended to 2D fields and compared with small multiples.
- [robertson2008effectiveness](../summaries/robertson2008effectiveness.md) — Animation versus small multiples for trend analysis, cited by Zhao and Berger as the main prior comparison of the two display types.

