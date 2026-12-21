---
id: "islam2024visualizing"
title: "Visualizing Uncertainty with Simulated Chromatic Aberration"
year: "2024"
keywords: ["chromatic aberration", "RGB channel separation", "VSUP", "quantization", "bivariate map", "circle chart", "grid chart", "lookup task", "accuracy", "response time", "usability", "SUS", "NASA-TLX", "within-subjects", "balanced Latin square", "COVID-19 forecasts", "color vision deficiency", "Kruskal-Wallis"]
topics: ["uncertainty visualization", "empirical evaluation", "bivariate color maps"]
---

# Index: Visualizing Uncertainty with Simulated Chromatic Aberration

[Concise summary](../summaries/islam2024visualizing.md) · [Detailed research evidence](../evidence/islam2024visualizing.md) · [Full extracted text](../raw/islam2024visualizing.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Rashidul Islam and Stephen Brooks |
| Year | 2024 |
| Type | article |
| Venue | Journal of Perceptual Imaging, vol. 7, pp. 1-16 (article 000403) |
| DOI | [10.2352/J.Percept.Imaging.2024.7.000403](https://doi.org/10.2352/J.Percept.Imaging.2024.7.000403) |
| Source key | islam2024visualizing |
| Source file | [archived PDF](../../papers/studies/islam2024visualizing.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`bivariate color maps`](../catalog/topics.md#bivariate-color-maps)  
**Keywords:** `chromatic aberration`, `RGB channel separation`, `VSUP`, `quantization`, `bivariate map`, `circle chart`, `grid chart`, `lookup task`, `accuracy`, `response time`, `usability`, `SUS`, `NASA-TLX`, `within-subjects`, `balanced Latin square`, `COVID-19 forecasts`, `color vision deficiency`, `Kruskal-Wallis`

## Evidence-linked findings

- CA draws each mark as three RGB-channel copies shifted radially by the uncertainty (0-9 px) and blended, so the centre colour shows the value and the colour fringes show the uncertainty. ([source passage](../raw/islam2024visualizing.md#p005-b003))
- Four within-subject components crossed encoding (CA, VSUP) with chart type (circle chart, grid chart); CA used VSUP's eight value colours and four uncertainty levels (33, 52, 71, 90). ([source passage](../raw/islam2024visualizing.md#p006-b003))
- Each of the 32 participants answered eight questions per component by clicking the cell with a given value and uncertainty; each correct answer scored 1 point. ([source passage](../raw/islam2024visualizing.md#p009-b004))
- Accuracy differed across the four components (F(3, 124) = 3.85, p = 0.0113); combined means were 5.938 for CA and 5.422 for VSUP. ([source passage](../raw/islam2024visualizing.md#p010-b004))
- The paired t-statistic for accuracy was 3.61; the authors' left-tailed null (CA at least as accurate as VSUP) was not rejected, and they conclude CA's accuracy surpassed VSUP's. ([source passage](../raw/islam2024visualizing.md#p011-b003))
- Response time: t = -2.656; the right-tailed null (CA equal or faster) was not rejected, and the authors conclude CA was faster. ([source passage](../raw/islam2024visualizing.md#p012-b003))
- SUS scores (60.078 vs 61.094) did not differ significantly (Kruskal-Wallis H = 0.146). ([source passage](../raw/islam2024visualizing.md#p013-b003))
- No NASA-TLX subscale differed significantly between CA and VSUP (Table II). ([source passage](../raw/islam2024visualizing.md#p014-b002))
- The authors conclude CA is statistically more accurate (10%) and faster (11%) than VSUP, with no significant subjective difference. ([source passage](../raw/islam2024visualizing.md#p015-b002))

## Passage map

- **Abstract** — CA idea, machine-learning forecasts of public health data, comparative user study, main results. p. 1 (PDF pages equal journal pages). ([raw](../raw/islam2024visualizing.md#p001-b005))
- **Introduction** — Sources of error, existing uncertainty representations (error bars, glyphs, VSUP, bivariate choropleths, textures), CA as a new representation, choice of VSUP as comparator. pp. 1-2. ([raw](../raw/islam2024visualizing.md#p001-b006))
- **Related work** — CA in vision and chart reading, Botchen et al., Lundstrom et al., Finger and Bisantz, Kay et al., bubble treemaps, ggdist and tidybayes, VSUP and its limits. pp. 2-3. ([raw](../raw/islam2024visualizing.md#p002-b002))
- **Uncertainty data generation** — WHO COVID-19 data, MLP forecasts for the 100 most affected countries over 200 days, uncertainty from prediction ranges, normalization and mapping to 0-9 px displacement (Figures 1-2). pp. 3-5. ([raw](../raw/islam2024visualizing.md#p004-b003))
- **Design of CA visualization** — Three RGB circles shifted and blended with a darken mode; value mapped to eight VSUP colours (Figures 3-4). p. 5. ([raw](../raw/islam2024visualizing.md#p005-b003))
- **User study design** — Four components, four uncertainty levels, recruitment (N = 32), balanced Latin square, online procedure with Ishihara test, component questions and post-session questionnaires (Figures 5-12). pp. 5-9. ([raw](../raw/islam2024visualizing.md#p006-b002))
- **Results: accuracy and response time** — Scoring, one-way ANOVA (Table I), paired one-sided t-tests for accuracy and time (Figures 13-14). pp. 9-12. ([raw](../raw/islam2024visualizing.md#p009-b004))
- **Results: SUS, NASA-TLX and comments** — SUS items and scoring, Kruskal-Wallis tests (Figure 15, Table II), volunteered comments. pp. 12-14. ([raw](../raw/islam2024visualizing.md#p012-b003))
- **Limitations** — Student sample, colour-blind people excluded, other visual impairments, overlap and zooming, other glyph shapes, simplified CA. pp. 14-15. ([raw](../raw/islam2024visualizing.md#p014-b003))
- **Conclusions and future work** — Main results, more uncertainty levels, displacement scaling, choropleth maps and other chart types. p. 15. ([raw](../raw/islam2024visualizing.md#p015-b002))

## Related papers

- [correll2018task](../summaries/correll2018task.md) — VSUP, the comparator ([12]); the study followed it in using four uncertainty levels, VSUP's eight value colours, a grid chart and a colour vision test.
- [lundstrom2007uncertainty](../summaries/lundstrom2007uncertainty.md) — Discussed in related work ([36]) as a specialized animated solution; the authors avoided animation because of short-term memory limits and change blindness.
- [kay2024ggdist](../summaries/kay2024ggdist.md) — Discussed in related work ([26]) as an R package for distributions and uncertainty; CA is positioned as a basic visual element instead of a solution for one data type.
- [kay2024tidybayes](../summaries/kay2024tidybayes.md) — Named in related work as an R package building on ggdist; its in-text citation [21] points to Wickham's 'Tidy data' in the reference list.
- [hullman2019pursuit](../summaries/hullman2019pursuit.md) — In the reference list ([24]); in the text [24] is attached to a sentence about CA distorting images, not to evaluation methods.
- [brodlie2012review](../summaries/brodlie2012review.md) — In the reference list ([6]); in the text [6] is cited for the System Usability Scale.
- [schneider2022effective](../summaries/schneider2022effective.md) — In the reference list ([45]) but not cited in the text.

