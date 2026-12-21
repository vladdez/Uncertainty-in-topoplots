---
id: "lundstrom2007uncertainty"
title: "Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation"
year: "2007"
keywords: ["direct volume rendering", "transfer function", "tissue classification uncertainty", "probabilistic animation", "animation modes", "material sync mode", "sensitivity lens", "stenosis assessment", "radiologists", "within-subjects"]
topics: ["uncertainty visualization", "empirical evaluation", "medical visualization", "temporal visualization", "sample-based visualization"]
---

# Index: Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation

[Concise summary](../summaries/lundstrom2007uncertainty.md) · [Detailed research evidence](../evidence/lundstrom2007uncertainty.md) · [Full extracted text](../raw/lundstrom2007uncertainty.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Claes Lundström, Patric Ljung, Anders Persson, and Anders Ynnerman |
| Year | 2007 |
| Type | article |
| Venue | IEEE Transactions on Visualization and Computer Graphics, vol. 13, no. 6, pp. 1648-1655 |
| DOI | [10.1109/TVCG.2007.70518](https://doi.org/10.1109/TVCG.2007.70518) |
| Source key | lundstrom2007uncertainty |
| Source file | [archived PDF](../../papers/candidates/juxtaposed-superimposed/excluded/lundstrom2007uncertainty.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`medical visualization`](../catalog/topics.md#medical-visualization), [`temporal visualization`](../catalog/topics.md#temporal-visualization), [`sample-based visualization`](../catalog/topics.md#sample-based-visualization)  
**Keywords:** `direct volume rendering`, `transfer function`, `tissue classification uncertainty`, `probabilistic animation`, `animation modes`, `material sync mode`, `sensitivity lens`, `stenosis assessment`, `radiologists`, `within-subjects`

## Evidence-linked findings

- The abstract states that the rendering is animated by sampling the probability domain over time, so uncertain regions vary in appearance, and that in a radiologist study simulating stenosis assessment the animation technique outperformed traditional rendering in assessment accuracy. ([source passage](../raw/lundstrom2007uncertainty.md#p001-b004))
- Each material appears in a share of the animation frames equal to its probability for that intensity value (pm(s) = x% means c(s) = cm in x% of frames); confident regions stay static while uncertain parts change. ([source passage](../raw/lundstrom2007uncertainty.md#p003-b019))
- Twelve physicians (eleven radiologists, one cardiologist) assessed 24 simulated vessels with traditional static rendering and with grouped-random and material-sync animation at 6.0 fps; accuracy was the absolute error on a four-grade stenosis scale. The random mode was left out as very similar to grouped random. ([source passage](../raw/lundstrom2007uncertainty.md#p005-b027))
- Table 1 gives median aggregated error 7.5 (material sync), 13 (grouped random) and 14 (traditional), with pairwise p = 0.0057, 0.013 and 0.35. ([source passage](../raw/lundstrom2007uncertainty.md#p005-b015))
- A Friedman test showed significant differences between methods (p = 0.0069); material sync had significantly lower error than both other methods, while grouped random did not differ significantly from traditional rendering. ([source passage](../raw/lundstrom2007uncertainty.md#p005-b020))
- Free manual TF adjustment gave a median error of 6, which the authors describe as close to material sync (7.5). ([source passage](../raw/lundstrom2007uncertainty.md#p005-b022))

## Passage map

- **Abstract and introduction** — Clinical motivation (misleading preset TFs, false stenosis in Figure 1), contributions. Journal p. 1648. ([raw](../raw/lundstrom2007uncertainty.md#p001-b004))
- **Related work** — Uncertainty in surface and volume rendering, explicit vs implicit probabilistic TFs, earlier animation schemes (Gershon; Ehlschlaeger et al.). Journal pp. 1648-1649. ([raw](../raw/lundstrom2007uncertainty.md#p001-b016))
- **Explicitly probabilistic transfer function** — Material likelihood trapezoids, null material, mapping from standard TFs (eq. 5), desaturation example (Figure 3). Journal pp. 1649-1650. ([raw](../raw/lundstrom2007uncertainty.md#p002-b022))
- **Probabilistic animation** — Frame share proportional to probability, Theta-step material selection LUT (Theta = 16 for the paper's medical renderings), GPU implementation (Figures 4-6). Journal pp. 1650-1651. ([raw](../raw/lundstrom2007uncertainty.md#p003-b021))
- **Animation modes** — Random, grouped random and material sync orderings (Figures 6-7), suggested speeds. Journal pp. 1651-1652. ([raw](../raw/lundstrom2007uncertainty.md#p004-b016))
- **Sensitivity lens** — Animation restricted to a small user-controlled region of interest, proposed as a quality-assurance tool. Journal p. 1652. ([raw](../raw/lundstrom2007uncertainty.md#p005-b013))
- **Simulated clinical task (user study)** — Twelve physicians, 24 simulated vessels, three methods, Table 1 results, gold standard, interviews. Journal p. 1652. ([raw](../raw/lundstrom2007uncertainty.md#p005-b022))
- **Renderings of clinical data sets** — Illustrative MR renal angiography, CT thyroid tumor and MR brain examples (Figures 9-12) and frame rates (Table 2); not part of the user study. Journal pp. 1653-1654. ([raw](../raw/lundstrom2007uncertainty.md#p006-b006))
- **Conclusions** — Visual fatigue, possible non-linear perception of frame share, claims about the study, future work. Journal p. 1654. ([raw](../raw/lundstrom2007uncertainty.md#p007-b006))
- **Appendix B: study details and Table 3** — Vessel model, randomized TFs, response scale and error scoring, 72 trials, counterbalancing, dry runs, participant characteristics. Journal p. 1655. ([raw](../raw/lundstrom2007uncertainty.md#p008-b017))

## Related papers

- [hullman2015hypothetical](../summaries/hullman2015hypothetical.md) — Hypothetical outcome plots animate random draws; this earlier paper animates frames in which each material appears in proportion to its probability, and its best-tested mode is an ordered sweep rather than random draws.
- [kale2019hypothetical](../summaries/kale2019hypothetical.md) — Cites this paper as an animated sampling-oriented uncertainty visualization in medical volume rendering.
- [zhao2026evaluating](../summaries/zhao2026evaluating.md) — Later study of HOP-style animation of sampled 2D scalar fields, compared with small multiples rather than with a static display without uncertainty.
- [evans1997dynamic](../summaries/evans1997dynamic.md) — Earlier animation-versus-static uncertainty study (flickering vs static composite reliability maps), where the two did not differ significantly.
- [brodlie2012review](../summaries/brodlie2012review.md) — Review that describes this paper as an example of using the time dimension for uncertainty in medical visualization.
- [gillmann2021uncertainty](../summaries/gillmann2021uncertainty.md) — Survey that lists this paper as an uncertainty-aware volume rendering approach based on animation.

