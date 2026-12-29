---
id: "inglis2024visualisations"
title: "Visualisations for Bayesian Additive Regression Trees"
source_type: "method and software article (arXiv version of 2022 archived)"
topics: ["value-suppressing palette", "heatmap", "model visualization"]
---

# Research evidence: Visualisations for Bayesian Additive Regression Trees

[Concise summary](../summaries/inglis2024visualisations.md) · [Paper index](../index/inglis2024visualisations.md) · [Full extracted text](../raw/inglis2024visualisations.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** method and software article (arXiv version of 2022 archived)  
**Evidence topics:** `value-suppressing palette`, `heatmap`, `model visualization`

## Research question

- How can the fit of a Bayesian additive regression tree model, including its posterior uncertainty, be visualized? **Evidence:** [PDF p. 1](../raw/inglis2024visualisations.md#p001-b004) (passage)

## Contributions

- Combines variable importance, interactions and their posterior uncertainty in one heatmap with a value-suppressing palette. **Evidence:** [PDF p. 1](../raw/inglis2024visualisations.md#p001-b004) (passage); [PDF p. 9](../raw/inglis2024visualisations.md#p009-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Method proposal with a simple example, a simulated comparison and a case study. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Heatmaps with and without uncertainty; simulated comparison with 20, 100 and 200 trees; bike-rental case study. |
| Measurements | Importance and interaction scores with their coefficient of variation; no viewer measures. |
| Analysis | Descriptive comparison with a model-agnostic method. |
| Evidence | [PDF p. 9](../raw/inglis2024visualisations.md#p009-b004) (passage); [PDF p. 19](../raw/inglis2024visualisations.md#p019-b016) (passage); [PDF p. 20](../raw/inglis2024visualisations.md#p020-b002) (passage) |

## Claim-level evidence

<a id="claim-inglis-vsup-heatmap"></a>

### inglis-vsup-heatmap

**Type:** `methodological_claim`  
**Claim:** A heatmap with a value-suppressing palette can show variable importance, interactions and their posterior uncertainty together.  
**Quantitative detail:** Uncertainty measure in the example: coefficient of variation.  
**Evidence:** [PDF p. 9](../raw/inglis2024visualisations.md#p009-b003) (passage); [PDF p. 9](../raw/inglis2024visualisations.md#p009-b004) (passage)
<a id="claim-inglis-spurious-values"></a>

### inglis-spurious-values

**Type:** `author_interpretation`  
**Claim:** In the simulated example, the authors read most spurious importance and interaction values as having moderate relative uncertainty once uncertainty was shown.  
**Quantitative detail:** Example with 100 trees; no viewer test.  
**Evidence:** [PDF p. 20](../raw/inglis2024visualisations.md#p020-b002) (passage)


## Conclusions

- The authors conclude that importance proportions alone can mislead and that relative uncertainty shown with the palette provides a correction. **Evidence:** [PDF p. 25](../raw/inglis2024visualisations.md#p025-b003) (passage)

## Limitations

- Inclusion proportions depend on the model's splitting rules, so unimportant variables can be included. **Provenance:** `authors`. **Evidence:** [PDF p. 25](../raw/inglis2024visualisations.md#p025-b003) (passage)
- Building the tree data takes longer with many trees or iterations. **Provenance:** `authors`. **Evidence:** [PDF p. 25](../raw/inglis2024visualisations.md#p025-b004) (passage)
- The displays were not tested with users. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 25](../raw/inglis2024visualisations.md#p025-b003) (passage)
- The archived PDF is arXiv version 2 (11 Sep 2022), not the 2024 journal version; check quotations against the published article. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 1](../raw/inglis2024visualisations.md#p001-b004) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
