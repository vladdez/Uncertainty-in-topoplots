---
id: "ma2026reframing"
title: "Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics"
source_type: "software and framework preprint"
topics: ["spatial uncertainty software", "grammar of graphics", "bivariate map", "pixel map", "glyph rotation"]
---

# Research evidence: Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics

[Concise summary](../summaries/ma2026reframing.md) · [Paper index](../index/ma2026reframing.md) · [Full extracted text](../raw/ma2026reframing.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software and framework preprint  
**Evidence topics:** `spatial uncertainty software`, `grammar of graphics`, `bivariate map`, `pixel map`, `glyph rotation`

## Research question

- How can spatial uncertainty displays be expressed as composable parts of a layered grammar of graphics? **Evidence:** [PDF p. 1](../raw/ma2026reframing.md#p001-b016) (passage); [PDF p. 2](../raw/ma2026reframing.md#p002-b002) (passage)

## Contributions

- Implements bivariate, pixel and glyph maps as native ggplot2 components and introduces the dual map in the package ggincerta. **Evidence:** [PDF p. 3](../raw/ma2026reframing.md#p003-b004) (passage); [PDF p. 10](../raw/ma2026reframing.md#p010-b011) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software framework with simulated examples and three applications. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Two signal patterns crossed with three uncertainty patterns; applications on child undernutrition, cortical fMRI measures and a factorial experiment. |
| Measurements | No performance or perceptual measures; the authors describe the resulting maps. |
| Analysis | Descriptive comparison of maps and of the workflow with Vizumap. |
| Evidence | [PDF p. 6](../raw/ma2026reframing.md#p006-b017) (passage); [PDF p. 6](../raw/ma2026reframing.md#p006-b018) (passage); [PDF p. 11](../raw/ma2026reframing.md#p011-b014) (passage) |

## Claim-level evidence

<a id="claim-ma-fade-palette"></a>

### ma-fade-palette

**Type:** `descriptive_documentation`  
**Claim:** The fade palette lowers the intensity of the value colors with uncertainty, by lightness by default and optionally by transparency or desaturation.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/ma2026reframing.md#p007-b011) (passage)
<a id="claim-ma-pixel-map-tradeoff"></a>

### ma-pixel-map-tradeoff

**Type:** `author_interpretation`  
**Claim:** The authors judge that pixel maps keep the value pattern more visible than bivariate colors but make uncertainty much less directly interpretable.  
**Quantitative detail:** No viewer data; based on simulated maps.  
**Evidence:** [PDF p. 9](../raw/ma2026reframing.md#p009-b004) (passage)
<a id="claim-ma-glyph-rotation"></a>

### ma-glyph-rotation

**Type:** `descriptive_documentation`  
**Claim:** Drop-shaped glyphs encode uncertainty by rotation angle, and face glyphs by the smile.  
**Quantitative detail:** Rotation from -pi/2 to pi/2 for minimum to maximum uncertainty.  
**Evidence:** [PDF p. 10](../raw/ma2026reframing.md#p010-b002) (passage); [PDF p. 10](../raw/ma2026reframing.md#p010-b009) (passage)
<a id="claim-ma-dual-map"></a>

### ma-dual-map

**Type:** `descriptive_documentation`  
**Claim:** The dual map encodes the value as the color of a central glyph and the uncertainty as the fill of the surrounding region, gray by default.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 10](../raw/ma2026reframing.md#p010-b011) (passage)
<a id="claim-ma-no-ranking"></a>

### ma-no-ranking

**Type:** `author_interpretation`  
**Claim:** The examples do not establish which methods or settings best support particular analytical tasks.  
**Quantitative detail:** Not evaluated.  
**Evidence:** [PDF p. 14](../raw/ma2026reframing.md#p014-b010) (passage)


## Conclusions

- The authors see the choice of visualization as task-dependent and offer several options within one grammar. **Evidence:** [PDF p. 14](../raw/ma2026reframing.md#p014-b008) (passage)

## Limitations

- The simulated examples and case studies do not show which methods work best for which task. **Provenance:** `authors`. **Evidence:** [PDF p. 14](../raw/ma2026reframing.md#p014-b010) (passage)
- Only static displays are supported; animation is outside the scope. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/ma2026reframing.md#p006-b003) (passage)
- In the fMRI example, activation and reliability are not an estimate-uncertainty pair in the usual statistical sense. **Provenance:** `authors`. **Evidence:** [PDF p. 11](../raw/ma2026reframing.md#p011-b020) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
