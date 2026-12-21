---
id: "islam2024visualizing"
title: "Visualizing Uncertainty with Simulated Chromatic Aberration"
year: "2024"
topics: ["uncertainty visualization", "empirical evaluation", "bivariate color maps"]
---

# Visualizing Uncertainty with Simulated Chromatic Aberration

**Citation:** Rashidul Islam and Stephen Brooks (2024)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `bivariate color maps`  
**Drill down:** [paper index](../index/islam2024visualizing.md) · [full extracted text](../raw/islam2024visualizing.md)

## Why this paper matters

Proposes simulated chromatic aberration (CA) as an uncertainty encoding: a mark is drawn as three circles or squares, one per RGB channel, shifted outward from the centre by an amount that grows with uncertainty and blended together; the central colour shows the value and the colour-separated edges show the uncertainty. Values and uncertainties were derived from MLP forecasts of COVID-19 new cases (WHO data). In an online within-subject study, 32 participants (97% students in computer science or ICT, colour vision screened) compared CA with a value-suppressing uncertainty palette (VSUP) on a circle chart and a grid chart (four components). For fairness CA used VSUP's eight value colours and four uncertainty levels (33, 52, 71, 90). In each component participants answered eight questions by clicking the cell with a given value and uncertainty. Accuracy (0-8 correct per component), response time, the System Usability Scale (SUS) and NASA-TLX were recorded. CA was more accurate (5.94 vs 5.42 of 8, chart types combined) and faster (8.68 vs 9.65); SUS (60.1 vs 61.1) and all six NASA-TLX subscales did not differ significantly. The one-sided t-tests were set up so that the authors' conclusions rest on not rejecting a null hypothesis.

## Key findings

- A one-way ANOVA over the four components (CA or VSUP x circle or grid chart) found accuracy not equal: F(3, 124) = 3.85, p = 0.0113. Per-component means and post hoc tests are not reported.
- Accuracy with chart types combined: CA mean 5.938 (SD 1.105) vs VSUP 5.422 (SD 1.078) correct of 8, N = 32; paired t = 3.61. The authors call this about 10% better and note that some participants did better with VSUP.
- Response time with chart types combined: CA mean 8.675 (SD 2.320) vs VSUP 9.647 (SD 3.123), N = 32; paired t = -2.656; reported as about 11% faster with CA, again not for every participant.
- Subjective ratings did not differ: SUS 60.078 (SD 16.307) for CA vs 61.094 (SD 14.227) for VSUP, Kruskal-Wallis H = 0.146; none of the six NASA-TLX subscales differed (closest: performance, H = 3.610, p = 0.0574).

## Scope and cautions

- Small (N = 32), mostly student sample with colour-blind people excluded; a lookup task with eight questions per component and only four uncertainty levels. Both one-sided t-tests were specified with the null hypothesis in the direction of the conclusion and were not rejected; p-values and effect sizes for the t-tests are not reported. The ANOVA and the Kruskal-Wallis tests treat the paired, within-subject data as independent groups. SUS and NASA-TLX were asked once per encoding, for both chart types together.
