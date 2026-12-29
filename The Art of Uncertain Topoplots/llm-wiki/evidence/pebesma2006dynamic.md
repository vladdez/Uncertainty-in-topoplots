---
id: "pebesma2006dynamic"
title: "Dynamic Visualisation of Spatial and Spatio-Temporal Probability Distribution Functions"
source_type: "software conference paper"
topics: ["interactive maps", "exceedance probability", "linked views"]
---

# Research evidence: Dynamic Visualisation of Spatial and Spatio-Temporal Probability Distribution Functions

[Concise summary](../summaries/pebesma2006dynamic.md) · [Paper index](../index/pebesma2006dynamic.md) · [Full extracted text](../raw/pebesma2006dynamic.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software conference paper  
**Evidence topics:** `interactive maps`, `exceedance probability`, `linked views`

## Research question

- How can spatial and spatio-temporal probability distributions be explored without fixing a threshold or quantile in advance? **Evidence:** [PDF p. 2](../raw/pebesma2006dynamic.md#p002-b006) (passage); [PDF p. 4](../raw/pebesma2006dynamic.md#p004-b002) (passage)

## Contributions

- Introduces an interactive tool that links maps of quantiles or probabilities with a plot of the distribution at a selected place. **Evidence:** [PDF p. 6](../raw/pebesma2006dynamic.md#p006-b002) (passage); [PDF p. 6](../raw/pebesma2006dynamic.md#p006-b004) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software description with an example. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Predicted PCB-153 in North Sea sediment under several spatial aggregation scenarios. |
| Measurements | No performance or perceptual measures. |
| Analysis | Descriptive. |
| Evidence | [PDF p. 5](../raw/pebesma2006dynamic.md#p005-b004) (passage); [PDF p. 6](../raw/pebesma2006dynamic.md#p006-b002) (passage) |

## Claim-level evidence

<a id="claim-pebesma-quantile-view"></a>

### pebesma-quantile-view

**Type:** `descriptive_documentation`  
**Claim:** Dragging a line in the distribution plot updates the maps of all scenarios to the chosen quantile.  
**Quantitative detail:** Quantiles between the supplied ones are interpolated linearly.  
**Evidence:** [PDF p. 6](../raw/pebesma2006dynamic.md#p006-b002) (passage)
<a id="claim-pebesma-probability-view"></a>

### pebesma-probability-view

**Type:** `descriptive_documentation`  
**Claim:** For a chosen threshold, the maps show the probability of being below it, which is one minus the exceedance probability.  
**Quantitative detail:** Legend from 0 to 1.  
**Evidence:** [PDF p. 6](../raw/pebesma2006dynamic.md#p006-b004) (passage); [PDF p. 7](../raw/pebesma2006dynamic.md#p007-b002) (passage)
<a id="claim-pebesma-gridded-data"></a>

### pebesma-gridded-data

**Type:** `descriptive_documentation`  
**Claim:** The tool is meant for gridded data and reads raster maps.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 2](../raw/pebesma2006dynamic.md#p002-b006) (passage); [PDF p. 5](../raw/pebesma2006dynamic.md#p005-b002) (passage)
<a id="claim-pebesma-animation-critique"></a>

### pebesma-animation-critique

**Type:** `author_interpretation`  
**Claim:** In the authors' experience, it is hard to infer from animated simulations where uncertainties are large or small.  
**Quantitative detail:** No data reported.  
**Evidence:** [PDF p. 7](../raw/pebesma2006dynamic.md#p007-b007) (passage)


## Conclusions

- The authors value that thresholds need not be fixed in advance; exceedance maps for other levels can be read at once. **Evidence:** [PDF p. 7](../raw/pebesma2006dynamic.md#p007-b009) (passage); [PDF p. 8](../raw/pebesma2006dynamic.md#p008-b002) (passage)

## Limitations

- The interactive views cannot be printed without losing many options. **Provenance:** `authors`. **Evidence:** [PDF p. 7](../raw/pebesma2006dynamic.md#p007-b006) (passage)
- Only marginal, not joint, probability distributions are shown. **Provenance:** `authors`. **Evidence:** [PDF p. 8](../raw/pebesma2006dynamic.md#p008-b002) (passage)
- The tool's usability is not tested in this paper. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 7](../raw/pebesma2006dynamic.md#p007-b009) (passage)
- PDF page 1 is a repository cover sheet; the paper starts on PDF page 2. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 1](../raw/pebesma2006dynamic.md#p001-b005) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
