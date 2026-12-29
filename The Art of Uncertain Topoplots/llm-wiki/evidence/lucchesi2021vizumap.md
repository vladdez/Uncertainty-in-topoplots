---
id: "lucchesi2021vizumap"
title: "Vizumap: An R Package for Visualising Uncertainty in Spatial Data"
source_type: "software paper"
topics: ["spatial uncertainty software", "pixel map", "glyph rotation", "bivariate map"]
---

# Research evidence: Vizumap: An R Package for Visualising Uncertainty in Spatial Data

[Concise summary](../summaries/lucchesi2021vizumap.md) · [Paper index](../index/lucchesi2021vizumap.md) · [Full extracted text](../raw/lucchesi2021vizumap.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software paper  
**Evidence topics:** `spatial uncertainty software`, `pixel map`, `glyph rotation`, `bivariate map`

## Research question

- How can uncertainty of spatial estimates be communicated in maps, and which map types does Vizumap provide for this? **Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b005) (passage)

## Contributions

- Provides functions for bivariate choropleth, pixel, glyph and exceedance probability maps in R. **Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b005) (passage); [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b006) (passage); [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b007) (passage); [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b008) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software description with a worked example. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Four map types applied to total suspended sediment predictions for the upper Burdekin catchment. |
| Measurements | No performance or perceptual measures. |
| Analysis | Descriptive. |
| Evidence | [PDF p. 2](../raw/lucchesi2021vizumap.md#p002-b007) (passage); [PDF p. 2](../raw/lucchesi2021vizumap.md#p002-b009) (passage) |

## Claim-level evidence

<a id="claim-lucchesi-pixel-map"></a>

### lucchesi-pixel-map

**Type:** `descriptive_documentation`  
**Claim:** A pixel map divides each region into small pixels filled with colors sampled from the estimate's distribution, so regions with more uncertainty appear pixelated and those with less appear smooth.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b006) (passage); [PDF p. 3](../raw/lucchesi2021vizumap.md#p003-b002) (passage)
<a id="claim-lucchesi-pixel-animation"></a>

### lucchesi-pixel-animation

**Type:** `descriptive_documentation`  
**Claim:** Pixel maps can be animated so that pixels flicker between sampled values, with the most visible movement in uncertain areas.  
**Quantitative detail:** Not applicable; no viewer test reported.  
**Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b006) (passage); [PDF p. 3](../raw/lucchesi2021vizumap.md#p003-b002) (passage)
<a id="claim-lucchesi-glyph-map"></a>

### lucchesi-glyph-map

**Type:** `descriptive_documentation`  
**Claim:** The glyph map places equal-size glyphs at region centroids; color represents the estimate and rotation the uncertainty.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b007) (passage); [PDF p. 3](../raw/lucchesi2021vizumap.md#p003-b005) (passage)
<a id="claim-lucchesi-exceedance"></a>

### lucchesi-exceedance

**Type:** `descriptive_documentation`  
**Claim:** The exceedance probability map shows the probability of exceeding a nominated threshold.  
**Quantitative detail:** Example threshold: 837 mg/L of suspended sediment.  
**Evidence:** [PDF p. 1](../raw/lucchesi2021vizumap.md#p001-b008) (passage); [PDF p. 4](../raw/lucchesi2021vizumap.md#p004-b002) (passage)


## Conclusions

- The authors believe the package is useful in a wide range of applications; this is not tested in the paper. **Evidence:** [PDF p. 2](../raw/lucchesi2021vizumap.md#p002-b006) (passage)

## Limitations

- The paper reports no user evaluation of the map types. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 2](../raw/lucchesi2021vizumap.md#p002-b006) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
