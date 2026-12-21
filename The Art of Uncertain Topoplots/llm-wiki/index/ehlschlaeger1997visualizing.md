---
id: "ehlschlaeger1997visualizing"
title: "Visualizing Spatial Data Uncertainty Using Animation"
year: "1997"
keywords: ["animation", "realizations", "interpolation between realizations", "random fields", "spatial autocorrelation", "digital elevation model", "frame sequencing"]
topics: ["uncertainty visualization", "sample-based visualization", "animation", "geospatial uncertainty"]
---

# Index: Visualizing Spatial Data Uncertainty Using Animation

[Concise summary](../summaries/ehlschlaeger1997visualizing.md) · [Detailed research evidence](../evidence/ehlschlaeger1997visualizing.md) · [Full extracted text](../raw/ehlschlaeger1997visualizing.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Ehlschlaeger, Charles R. and Shortridge, Ashton M. and Goodchild, Michael F. |
| Year | 1997 |
| Type | article |
| Venue | Computers \& Geosciences |
| DOI | [10.1016/S0098-3004(97)00005-8](https://doi.org/10.1016/S0098-3004(97)00005-8) |
| Source key | ehlschlaeger1997visualizing |
| Source file | [archived PDF](../../papers/uncertainty-methods/ehlschlaeger1997visualizing.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`sample-based visualization`](../catalog/topics.md#sample-based-visualization), [`animation`](../catalog/topics.md#animation), [`geospatial uncertainty`](../catalog/topics.md#geospatial-uncertainty)  
**Keywords:** `animation`, `realizations`, `interpolation between realizations`, `random fields`, `spatial autocorrelation`, `digital elevation model`, `frame sequencing`

## Evidence-linked findings

- Intermediate images that lack the statistical characteristics of the realizations make the animation misrepresent the data. ([source passage](../raw/ehlschlaeger1997visualizing.md#p001-b012))
- Linear interpolation: mean uncertainty correct, variance lower, spatial autocorrelation not representative. ([source passage](../raw/ehlschlaeger1997visualizing.md#p006-b002))
- Cosine/sine interpolation keeps intermediate frames valid realizations (Eq. 8-9; check equations on PDF p. 6). ([source passage](../raw/ehlschlaeger1997visualizing.md#p006-b009))
- Eight interpolated images between each of 35 realizations; nearly 90% of frames are interpolated. ([source passage](../raw/ehlschlaeger1997visualizing.md#p005-b002))

## Passage map

- **Abstract and introduction** — Problem of intermediate images between realizations. Journal p. 387. ([raw](../raw/ehlschlaeger1997visualizing.md#p001-b009))
- **Realizations and corridor analysis** — Elevation uncertainty model, 250 realizations, least-cost paths. Journal pp. 388-389. ([raw](../raw/ehlschlaeger1997visualizing.md#p003-b003))
- **Role of animation** — Exploratory use, Boston Harbor videos, spatial autocorrelation. Journal pp. 390-391. ([raw](../raw/ehlschlaeger1997visualizing.md#p004-b002))
- **Producing animations** — Transitions, 8 interpolations, linear vs nonlinear interpolation, timelines (Figure 2), Eq. 8-9. Journal pp. 391-392. ([raw](../raw/ehlschlaeger1997visualizing.md#p005-b002))
- **Conclusion and further work** — Frame rate and duration as open factors. Journal pp. 392-393. ([raw](../raw/ehlschlaeger1997visualizing.md#p007-b002))
- **Appendices** — Movie versions (8 vs 2 interpolations) and procedure. Journal pp. 394-395. ([raw](../raw/ehlschlaeger1997visualizing.md#p008-b011))

## Related papers

- [hullman2015hypothetical](../summaries/hullman2015hypothetical.md) — Cites this paper among earlier animated uncertainty displays; its HOPs advance every 400 ms without described transitions.
- [kale2019hypothetical](../summaries/kale2019hypothetical.md) — HOPs with 1.5 s holds and 0.5 s eased transitions; the in-between-frame issue is not discussed there.
- [brodlie2012review](../summaries/brodlie2012review.md) — Review that summarizes this paper's in-between frames for smooth animation.
- [evans1997dynamic](../summaries/evans1997dynamic.md) — Same special issue; flickering reliability animation, cited here as Evans (1996).

