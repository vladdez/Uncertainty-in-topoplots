---
id: "bates2015lme4"
title: "Fitting Linear Mixed-Effects Models Using lme4"
source_type: "software paper (statistical package)"
topics: ["statistical software", "mixed models", "implementation context"]
---

# Research evidence: Fitting Linear Mixed-Effects Models Using lme4

[Concise summary](../summaries/bates2015lme4.md) · [Paper index](../index/bates2015lme4.md) · [Full extracted text](../raw/bates2015lme4.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software paper (statistical package)  
**Evidence topics:** `statistical software`, `mixed models`, `implementation context`

## Research question

- How are linear mixed-effects models formulated, represented and fitted in the lme4 package for R? **Evidence:** [PDF p. 1](../raw/bates2015lme4.md#p001-b009) (passage)

## Contributions

- Documents the model structure, the profiled deviance/REML evaluation and the object classes behind lmer. **Evidence:** [PDF p. 1](../raw/bates2015lme4.md#p001-b009) (passage); [PDF p. 1](../raw/bates2015lme4.md#p001-b012) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software and numerical-methods description. |
| Sample | Not applicable; no human-participant evaluation. |
| Conditions | Linear mixed models fitted with lmer; GLMMs and NLMMs are mentioned as further package scope. |
| Measurements | Not applicable; documentation of software or service features. |
| Analysis | Descriptive documentation. |
| Evidence | [PDF p. 1](../raw/bates2015lme4.md#p001-b009) (passage); [PDF p. 1](../raw/bates2015lme4.md#p001-b012) (passage) |

## Claim-level evidence

<a id="claim-bates-lme4-scope"></a>

### bates-lme4-scope

**Type:** `descriptive_documentation`  
**Claim:** lme4 provides functions to fit and analyze linear, generalized linear and nonlinear mixed models; lmer estimates linear mixed models by maximum likelihood or REML from a model formula.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/bates2015lme4.md#p001-b009) (passage); [PDF p. 1](../raw/bates2015lme4.md#p001-b012) (passage)


## Conclusions

- The article gives enough structural detail for users to specialize lme4's structures for linear mixed models not expressible in the lmer formula language. **Evidence:** [PDF p. 1](../raw/bates2015lme4.md#p001-b009) (passage)

## Limitations

- The article describes the package as of 2015; the manuscript's analyses used a later installed version whose number is not stated in this source. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 1](../raw/bates2015lme4.md#p001-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
