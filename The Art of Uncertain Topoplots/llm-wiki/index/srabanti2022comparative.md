---
id: "srabanti2022comparative"
title: "A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data"
year: "2022"
keywords: ["probability distributions", "choropleth maps", "distribution dot map", "hypothetical outcome maps", "hypothetical outcome plots", "interactive visualization", "probability quantification", "relative error", "completion time", "confidence ratings", "between-subjects", "Kruskal-Wallis", "Mann-Whitney-Wilcoxon", "think-aloud", "rainfall", "NYC taxi trips"]
topics: ["uncertainty visualization", "empirical evaluation", "geospatial visualization", "geospatial uncertainty", "sample-based visualization", "animation", "decision making"]
---

# Index: A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data

[Concise summary](../summaries/srabanti2022comparative.md) · [Detailed research evidence](../evidence/srabanti2022comparative.md) · [Full extracted text](../raw/srabanti2022comparative.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Sanjana Srabanti, Carolina Veiga, Edcley Silva, Marcos Lage, Nivan Ferreira and Fabio Miranda |
| Year | 2022 |
| Type | article |
| Venue | Multimodal Technologies and Interaction, vol. 6, no. 7, article 53 |
| DOI | [10.3390/mti6070053](https://doi.org/10.3390/mti6070053) |
| Source key | srabanti2022comparative |
| Source file | [archived PDF](../../papers/studies/srabanti2022comparative.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`geospatial visualization`](../catalog/topics.md#geospatial-visualization), [`geospatial uncertainty`](../catalog/topics.md#geospatial-uncertainty), [`sample-based visualization`](../catalog/topics.md#sample-based-visualization), [`animation`](../catalog/topics.md#animation), [`decision making`](../catalog/topics.md#decision-making)  
**Keywords:** `probability distributions`, `choropleth maps`, `distribution dot map`, `hypothetical outcome maps`, `hypothetical outcome plots`, `interactive visualization`, `probability quantification`, `relative error`, `completion time`, `confidence ratings`, `between-subjects`, `Kruskal-Wallis`, `Mann-Whitney-Wilcoxon`, `think-aloud`, `rainfall`, `NYC taxi trips`

## Evidence-linked findings

- Three map techniques were compared: a distribution dot map (DDM), hypothetical outcome maps (HOM, an animation of sampled choropleth maps) and a distribution interaction map (DIM, interactive widgets that compute the asked probability). ([source passage](../raw/srabanti2022comparative.md#p002-b007))
- 78 participants were randomly assigned to one technique (26 per group) and answered 26 questions on two real data sets covering four tasks: retrieve value, find extremes, compare distributions and estimate mean. ([source passage](../raw/srabanti2022comparative.md#p010-b018))
- For retrieve value, DIM had the smallest relative error, significantly different from DDM and HOM, and significantly higher confidence. ([source passage](../raw/srabanti2022comparative.md#p012-b007))
- For compare distributions, DIM had significantly lower error and completion time than the other two; DDM and HOM did not differ in time. ([source passage](../raw/srabanti2022comparative.md#p013-b007))
- For estimate mean, DIM had the largest error and completion time; error differed between all pairs except DIM and DDM, time between all pairs except DDM and HOM. ([source passage](../raw/srabanti2022comparative.md#p013-b012))
- Greater distance between compared regions significantly increased relative error for DDM and HOM, but not for DIM; no significant effect on time or confidence. ([source passage](../raw/srabanti2022comparative.md#p014-b005))
- The authors conclude that DIM gives high confidence with good performance (justified confidence) for the three supported tasks, while HOM was more accurate for the mean. ([source passage](../raw/srabanti2022comparative.md#p016-b003))

## Passage map

- **Abstract** — Adapting non-spatial distribution displays to geographical data for probability quantification tasks; user study of accuracy and usability. p. 1. ([raw](../raw/srabanti2022comparative.md#p001-b007))
- **Introduction** — Statistical summaries show variability but do not support quantification questions; the three adapted techniques (Figure 1) and headline result. pp. 1-2. ([raw](../raw/srabanti2022comparative.md#p001-b009))
- **Related work** — Non-geographical distribution displays (error bars, HOPs, quantile dot plots, interactive annotations) and geographical uncertainty displays (static, animated, interactive). pp. 3-5. ([raw](../raw/srabanti2022comparative.md#p003-b002))
- **Background and analytical tasks** — Random variables per region, taxi example (Figure 2), probabilistic versions of retrieve value, find extremes, compare distributions and estimate mean. pp. 5-7. ([raw](../raw/srabanti2022comparative.md#p005-b006))
- **Visual metaphors** — Design of the distribution dot map, hypothetical outcome maps (660 ms frames) and distribution interaction map; online demo. pp. 7-9. ([raw](../raw/srabanti2022comparative.md#p007-b008))
- **Evaluation and study design** — In-person between-subjects study, apparatus, 26 questions, distance/size/variance factors (Figure 3), question examples (Table 1), data sets, participants. pp. 9-10. ([raw](../raw/srabanti2022comparative.md#p009-b005))
- **Hypotheses** — H1-H5 on accuracy, time, confidence, the mean task and spatial factors. pp. 11-12. ([raw](../raw/srabanti2022comparative.md#p011-b002))
- **Quantitative results** — Statistical procedure and results for the four tasks (Figures 4-7). pp. 12-14. ([raw](../raw/srabanti2022comparative.md#p012-b005))
- **Impact of distance, size and variance** — Effects of region distance, region size and data variance on the comparison task (Figures 8-10). pp. 14-15. ([raw](../raw/srabanti2022comparative.md#p014-b003))
- **Comments and feedback** — End-of-study comments and think-aloud remarks for each technique. p. 15. ([raw](../raw/srabanti2022comparative.md#p015-b007))
- **Discussion** — Justified confidence with DIM, HOM for the mean, distance effects. p. 16. ([raw](../raw/srabanti2022comparative.md#p016-b002))
- **Conclusions, limitations and future work** — Trade-offs of each technique, DDM spatial aggregation, HOM correlation, authors' limitations and plans. pp. 16-17. ([raw](../raw/srabanti2022comparative.md#p016-b006))

## Related papers

- [hullman2015hypothetical](../summaries/hullman2015hypothetical.md) — Source of hypothetical outcome plots, which this paper adapts as hypothetical outcome maps; it cites the 400 ms frame time suggested there and chose 660 ms after a pilot.
- [fernandes2018uncertainty](../summaries/fernandes2018uncertainty.md) — Cited as an evaluation of quantile dot plots, part of the frequency-based approach that the distribution dot map extends to maps.
- [ehlschlaeger1997visualizing](../summaries/ehlschlaeger1997visualizing.md) — Cited as animated realizations of an elevation model, described as a geospatial HOP; HOMs instead use independent random samples so that users need not watch the full ordered animation.
- [evans1997dynamic](../summaries/evans1997dynamic.md) — Cited for a flickering map of data and reliability that performed comparably to static displays but bothered some users.
- [kinkeldey2014assess](../summaries/kinkeldey2014assess.md) — Cited for prior geographic uncertainty evaluations that used tasks of finding, distinguishing and ranking uncertainty levels rather than quantifying probabilities.
- [correll2014error](../summaries/correll2014error.md) — Cited for error bars and other summary-based displays that show variability but do not directly support probability quantification.
- [correll2018task](../summaries/correll2018task.md) — Cited (with Kubicek and Sasinka 2011) as a bivariate colour scale, one of the static map techniques that show value and variance but not probabilities.
- [kubicek2011thematic](../summaries/kubicek2011thematic.md) — Cited as a bivariate colour scale for static uncertainty maps.
- [maceachren1998reliability](../summaries/maceachren1998reliability.md) — Cited as the texture technique among static geographical uncertainty displays.
- [maceachren1992visualizing](../summaries/maceachren1992visualizing.md) — Cited as the transparency technique among static geographical uncertainty displays.
- [edwards2001visualizing](../summaries/edwards2001visualizing.md) — Cited for glyph-based display of uncertainty on maps.
- [hullman2020why](../summaries/hullman2020why.md) — Cited for the point that thematic maps based on central tendency ignore many aspects of distributions.
- [zhao2026evaluating](../summaries/zhao2026evaluating.md) — Later study that cites this paper among empirical studies giving guidance on visualization designs for analytical tasks.

