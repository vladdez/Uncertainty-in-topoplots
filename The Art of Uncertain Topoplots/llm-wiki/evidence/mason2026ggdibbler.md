---
id: "mason2026ggdibbler"
title: "ggdibbler: Add Uncertainty to Data Visualisations"
source_type: "software reference manual"
topics: ["sampled values", "signal suppression", "uncertainty software"]
---

# Research evidence: ggdibbler: Add Uncertainty to Data Visualisations

[Concise summary](../summaries/mason2026ggdibbler.md) · [Paper index](../index/mason2026ggdibbler.md) · [Full extracted text](../raw/mason2026ggdibbler.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software reference manual  
**Evidence topics:** `sampled values`, `signal suppression`, `uncertainty software`

## Research question

- Which functions does ggdibbler provide to add uncertainty to ggplot2 graphics? **Evidence:** [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage)

## Contributions

- Documents ggplot2 layers that accept distributions in place of values and draw sampled outcomes. **Evidence:** [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage); [PDF p. 69](../raw/mason2026ggdibbler.md#p069-b014) (passage); [PDF p. 81](../raw/mason2026ggdibbler.md#p081-b010) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | API reference and executable examples. |
| Sample | Not applicable; no research-participant sample. |
| Conditions | Package functions and example plots. |
| Measurements | No performance or perceptual measures. |
| Analysis | Descriptive documentation. |
| Evidence | [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage); [PDF p. 70](../raw/mason2026ggdibbler.md#p070-b007) (passage) |

## Claim-level evidence

<a id="claim-mason-sampled-plot"></a>

### mason-sampled-plot

**Type:** `descriptive_documentation`  
**Claim:** The user supplies plot code with distributions in place of values, and the package draws a version of the plot meant to suppress uncertain signals.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage)
<a id="claim-mason-tile-samples"></a>

### mason-tile-samples

**Type:** `descriptive_documentation`  
**Claim:** For tiles, sampled values are placed side by side by default.  
**Quantitative detail:** Defaults: times = 10; position = identity_dodge.  
**Evidence:** [PDF p. 70](../raw/mason2026ggdibbler.md#p070-b007) (passage)
<a id="claim-mason-sf-grid"></a>

### mason-sf-grid

**Type:** `descriptive_documentation`  
**Claim:** For geographic areas, the fill is replaced with a grid in which each cell is filled with an outcome from the fill distribution.  
**Quantitative detail:** Default: times = 10; position = subdivide.  
**Evidence:** [PDF p. 81](../raw/mason2026ggdibbler.md#p081-b010) (passage); [PDF p. 81](../raw/mason2026ggdibbler.md#p081-b012) (passage)


## Conclusions

- The manual establishes available functions and their intent, not whether viewers judge signals better. **Evidence:** [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage)

## Limitations

- This is package documentation dated May 2026; defaults must be checked against the installed version, and claims about perception need another source. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 1](../raw/mason2026ggdibbler.md#p001-b004) (passage); [PDF p. 2](../raw/mason2026ggdibbler.md#p002-b004) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
