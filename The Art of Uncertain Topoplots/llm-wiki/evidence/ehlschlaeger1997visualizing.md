---
id: "ehlschlaeger1997visualizing"
title: "Visualizing Spatial Data Uncertainty Using Animation"
source_type: "methodological paper with one demonstration case"
topics: ["animation", "interpolation between realizations", "spatial autocorrelation"]
---

# Research evidence: Visualizing Spatial Data Uncertainty Using Animation

[Concise summary](../summaries/ehlschlaeger1997visualizing.md) · [Paper index](../index/ehlschlaeger1997visualizing.md) · [Full extracted text](../raw/ehlschlaeger1997visualizing.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** methodological paper with one demonstration case  
**Evidence topics:** `animation`, `interpolation between realizations`, `spatial autocorrelation`

## Research question

- How can smooth animations be built from simulated realizations of an uncertain surface without misrepresenting the uncertainty model? **Evidence:** [PDF p. 1](../raw/ehlschlaeger1997visualizing.md#p001-b009) (passage); [PDF p. 1](../raw/ehlschlaeger1997visualizing.md#p001-b012) (passage)

## Contributions

- Introduces a nonlinear (cosine/sine) interpolation between realizations so that in-between frames keep the statistical and spatial characteristics of the uncertainty model. **Evidence:** [PDF p. 1](../raw/ehlschlaeger1997visualizing.md#p001-b009) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Demonstration on DEM uncertainty for a least-cost corridor problem near Santa Barbara; animations of realizations with different interpolation and timing. |
| Sample | 250 simulated 30 m elevation realizations from a spatially autocorrelated error model; at most 35 used in the animations. No participants. |
| Conditions | "Spatial Autocorrelation Included" movie: linear interpolation with 2 s pauses on each realization. "Optimal Route Movie": nonlinear interpolation, 8 in-between images, no pauses. An alternative version with 2 instead of 8 interpolations. |
| Measurements | None; qualitative inspection by the authors. Appendix II lists an optional check that interpolated surfaces match the realizations' statistics. |
| Analysis | Not applicable. |
| Evidence | [PDF p. 3](../raw/ehlschlaeger1997visualizing.md#p003-b003) (passage); [PDF p. 4](../raw/ehlschlaeger1997visualizing.md#p004-b002) (passage); [PDF p. 5](../raw/ehlschlaeger1997visualizing.md#p005-b002) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage); [PDF p. 8](../raw/ehlschlaeger1997visualizing.md#p008-b011) (passage); [PDF p. 9](../raw/ehlschlaeger1997visualizing.md#p009-b005) (passage) |

## Claim-level evidence

<a id="claim-ehlschlaeger-linear-variance"></a>

### ehlschlaeger-linear-variance

**Type:** `theoretical_argument`  
**Claim:** Linear interpolation between independent realizations yields in-between images whose mean uncertainty is correct but whose variance is lower and whose spatial autocorrelation is not representative; such images make the animation misrepresent the data.  
**Quantitative detail:** Not reported (no variance values given).  
**Evidence:** [PDF p. 1](../raw/ehlschlaeger1997visualizing.md#p001-b012) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b002) (passage)
<a id="claim-ehlschlaeger-trig-interpolation"></a>

### ehlschlaeger-trig-interpolation

**Type:** `methodological_claim`  
**Claim:** Interpolating standardized random values and fields as x cos(i pi/2) + y sin(i pi/2), 0 <= i <= 1, keeps mean 0 and SD 1, so every in-between image is itself a (dependent) realization.  
**Quantitative detail:** Eq. 8-9, journal p. 392 (PDF p. 6); the extraction garbles the equations, check the PDF.  
**Evidence:** [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b004) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b008) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage)
<a id="claim-ehlschlaeger-transition-rationale"></a>

### ehlschlaeger-transition-rationale

**Type:** `author_interpretation`  
**Claim:** Transitions let the viewer see the magnitude and pattern of differences between realizations; a version with 2 instead of 8 interpolations shows three times as many realizations but makes uncertainty effects harder to see.  
**Quantitative detail:** 8 in-between images between each of 35 realizations; nearly 90% of frames interpolated. No viewer data.  
**Evidence:** [PDF p. 5](../raw/ehlschlaeger1997visualizing.md#p005-b002) (passage); [PDF p. 8](../raw/ehlschlaeger1997visualizing.md#p008-b011) (passage)
<a id="claim-ehlschlaeger-animation-timing"></a>

### ehlschlaeger-animation-timing

**Type:** `descriptive_documentation`  
**Claim:** The linearly interpolated movie paused 2 s on each realization so that half the time showed actual realizations; the nonlinearly interpolated movie did not pause.  
**Quantitative detail:** Linear movie: 29 realizations in 113 s. Nonlinear movie: 35 realizations in 61 s, portraying 306 realizations.  
**Evidence:** [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage)
<a id="claim-ehlschlaeger-spatial-autocorrelation"></a>

### ehlschlaeger-spatial-autocorrelation

**Type:** `author_interpretation`  
**Claim:** An animation that ignores spatial autocorrelation shows the correct error magnitude at every cell but unrealistic shapes (shorelines); realizations should carry the spatial autocorrelation of the uncertainty.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 4](../raw/ehlschlaeger1997visualizing.md#p004-b002) (passage)


## Conclusions

- The nonlinear interpolation keeps intermediate images equivalent to the distribution of the realizations, making the animation a valid means of visualizing uncertainty, most useful for exploratory analysis. **Evidence:** [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage)

## Limitations

- The paper does not address the impact of animation techniques on viewer perception; frame rate and duration were not examined here. **Provenance:** `authors`. **Evidence:** [PDF p. 5](../raw/ehlschlaeger1997visualizing.md#p005-b002) (passage); [PDF p. 7](../raw/ehlschlaeger1997visualizing.md#p007-b002) (passage)
- One DEM demonstration case without a user study; claims about what viewers see are the authors' judgment. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 5](../raw/ehlschlaeger1997visualizing.md#p005-b002) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b009) (passage)
- Scanned 1997 article with an OCR text layer: equations (Eq. 1-9) are garbled and two-column text interleaves in the extraction. Check the PDF; journal p. 387 = PDF p. 1. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b004) (passage); [PDF p. 6](../raw/ehlschlaeger1997visualizing.md#p006-b008) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
