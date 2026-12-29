---
id: "taylor2020pixelate"
title: "Pixelate to Communicate: Visualising Uncertainty in Maps of Disease Risk and Other Spatial Continua"
source_type: "method preprint with software"
topics: ["pixelation", "spatial resolution", "disease mapping"]
---

# Research evidence: Pixelate to Communicate: Visualising Uncertainty in Maps of Disease Risk and Other Spatial Continua

[Concise summary](../summaries/taylor2020pixelate.md) · [Paper index](../index/taylor2020pixelate.md) · [Full extracted text](../raw/taylor2020pixelate.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** method preprint with software  
**Evidence topics:** `pixelation`, `spatial resolution`, `disease mapping`

## Research question

- How can predictions of a spatial continuum and their uncertainty be shown together in a single map? **Evidence:** [PDF p. 1](../raw/taylor2020pixelate.md#p001-b007) (passage)

## Contributions

- Introduces varying pixel size as an uncertainty cue and provides the R package pixelate. **Evidence:** [PDF p. 2](../raw/taylor2020pixelate.md#p002-b003) (passage); [PDF p. 2](../raw/taylor2020pixelate.md#p002-b006) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Method proposal with an illustrative case. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Predicted 2017 P. falciparum incidence in central Africa, shown pixelated, unpixelated and as a separate uncertainty map. |
| Measurements | No performance or perceptual measures. |
| Analysis | Average uncertainty per large pixel is split into quantile intervals that set the nested pixel size. |
| Evidence | [PDF p. 2](../raw/taylor2020pixelate.md#p002-b006) (passage); [PDF p. 3](../raw/taylor2020pixelate.md#p003-b019) (passage) |

## Claim-level evidence

<a id="claim-taylor-pixelate-method"></a>

### taylor-pixelate-method

**Type:** `methodological_claim`  
**Claim:** Averaging predictions over larger pixels where average uncertainty is high shows fine detail only where predictions are more certain.  
**Quantitative detail:** Example: six pixel sizes; at least 12 large pixels in each direction.  
**Evidence:** [PDF p. 2](../raw/taylor2020pixelate.md#p002-b006) (passage); [PDF p. 3](../raw/taylor2020pixelate.md#p003-b019) (passage)
<a id="claim-taylor-pixelate-single-map"></a>

### taylor-pixelate-single-map

**Type:** `author_interpretation`  
**Claim:** The authors argue that one pixelated map supports faster identification of certain and uncertain high-risk areas than separate prediction and uncertainty maps.  
**Quantitative detail:** Not tested; illustrated with one map.  
**Evidence:** [PDF p. 4](../raw/taylor2020pixelate.md#p004-b004) (passage)


## Conclusions

- Pixelation is offered as a simple and flexible proof of concept that needs experimental comparison with alternatives. **Evidence:** [PDF p. 5](../raw/taylor2020pixelate.md#p005-b003) (passage)

## Limitations

- Perception of area varies between people, and uncertainty becomes invisible where the pixelated predictions do not vary in space. **Provenance:** `authors`. **Evidence:** [PDF p. 4](../raw/taylor2020pixelate.md#p004-b008) (passage)
- Experiments are needed on parameter choices, visual distortion and comparison with alternatives. **Provenance:** `authors`. **Evidence:** [PDF p. 5](../raw/taylor2020pixelate.md#p005-b003) (passage)
- The input is described as spatially continuous predictions; the paper does not use the word grid for it, although the method groups predictions into rectangular pixels. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 2](../raw/taylor2020pixelate.md#p002-b006) (passage); [PDF p. 4](../raw/taylor2020pixelate.md#p004-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
