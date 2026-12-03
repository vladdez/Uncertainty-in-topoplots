---
id: "brooks2017glmmtmb"
title: "glmmTMB Balances Speed and Flexibility Among Packages for Zero-inflated Generalized Linear Mixed Modeling"
source_type: "software paper with package benchmark"
topics: ["statistical software", "mixed models", "implementation context"]
---

# Research evidence: glmmTMB Balances Speed and Flexibility Among Packages for Zero-inflated Generalized Linear Mixed Modeling

[Concise summary](../summaries/brooks2017glmmtmb.md) · [Paper index](../index/brooks2017glmmtmb.md) · [Full extracted text](../raw/brooks2017glmmtmb.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software paper with package benchmark  
**Evidence topics:** `statistical software`, `mixed models`, `implementation context`

## Research question

- How does glmmTMB compare with other R packages for fitting zero-inflated generalized linear mixed models? **Evidence:** [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage)

## Contributions

- Introduces glmmTMB and compares it with glmmADMB, MCMCglmm, brms, INLA and mgcv for zero-inflated count models. **Evidence:** [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage); [PDF p. 7](../raw/brooks2017glmmtmb.md#p007-b017) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software description with timing and feature comparisons on example count data. |
| Sample | Not applicable; no human-participant evaluation. |
| Conditions | GLMMs, zero-inflated GLMMs and hurdle models for count responses. |
| Measurements | Model-fitting speed and supported features across packages. |
| Analysis | Benchmark and worked example (salamander data) with information-criterion model selection. |
| Evidence | [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage); [PDF p. 7](../raw/brooks2017glmmtmb.md#p007-b017) (passage) |

## Claim-level evidence

<a id="claim-brooks-glmmtmb-comparison"></a>

### brooks-glmmtmb-comparison

**Type:** `empirical_finding`  
**Claim:** In the authors' comparisons, glmmTMB was faster than glmmADMB, MCMCglmm and brms and more flexible than INLA and mgcv for zero-inflated modeling; it was the only one able to fit Conway-Maxwell-Poisson GLMMs.  
**Quantitative detail:** Timing details are in the article's figures; not extracted here.  
**Evidence:** [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage); [PDF p. 7](../raw/brooks2017glmmtmb.md#p007-b017) (passage)
<a id="claim-brooks-maximal-model-caution"></a>

### brooks-maximal-model-caution

**Type:** `author_interpretation`  
**Claim:** The authors caution that a maximally complex model might not be necessary and might not converge.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/brooks2017glmmtmb.md#p007-b017) (passage)


## Conclusions

- glmmTMB combines flexibility for zero-inflated GLMMs with high speed and an lme4-like interface. **Evidence:** [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage); [PDF p. 7](../raw/brooks2017glmmtmb.md#p007-b017) (passage)

## Limitations

- The benchmark reflects package versions of 2017 and count responses; the manuscript's analyses used a later installed version not stated in this source. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 1](../raw/brooks2017glmmtmb.md#p001-b006) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
