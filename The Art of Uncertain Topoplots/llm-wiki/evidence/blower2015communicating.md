---
id: "blower2015communicating"
title: "Communicating Thematic Data Quality with Web Map Services"
source_type: "software and standards article"
topics: ["web map server", "bivariate map", "stippling", "confidence bounds"]
---

# Research evidence: Communicating Thematic Data Quality with Web Map Services

[Concise summary](../summaries/blower2015communicating.md) · [Paper index](../index/blower2015communicating.md) · [Full extracted text](../raw/blower2015communicating.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software and standards article  
**Evidence topics:** `web map server`, `bivariate map`, `stippling`, `confidence bounds`

## Research question

- How can information about data quality and uncertainty be passed to users through web map services? **Evidence:** [PDF p. 1](../raw/blower2015communicating.md#p001-b016) (passage); [PDF p. 2](../raw/blower2015communicating.md#p002-b007) (passage)

## Contributions

- Defines the WMS-Q profile and extends map styling with contours, stippling, bivariate color maps and glyphs for uncertain raster data. **Evidence:** [PDF p. 2](../raw/blower2015communicating.md#p002-b007) (passage); [PDF p. 11](../raw/blower2015communicating.md#p011-b011) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Design of a standard profile with two server implementations and example data. |
| Sample | Not applicable; no human-participant sample. |
| Conditions | Sea surface temperature with variance (continuous) and land cover classification (categorical). |
| Measurements | No performance or perceptual measures. |
| Analysis | Descriptive. |
| Evidence | [PDF p. 9](../raw/blower2015communicating.md#p009-b005) (passage); [PDF p. 10](../raw/blower2015communicating.md#p010-b009) (passage); [PDF p. 12](../raw/blower2015communicating.md#p012-b007) (passage) |

## Claim-level evidence

<a id="claim-blower-four-displays"></a>

### blower-four-displays

**Type:** `descriptive_documentation`  
**Claim:** The software shows a gridded value with its uncertainty as overlaid contours, stippling that is denser for high uncertainty, black shading, or a bivariate color map with brightness for the value and saturation for the uncertainty.  
**Quantitative detail:** Example: sea surface temperature and its variance.  
**Evidence:** [PDF p. 9](../raw/blower2015communicating.md#p009-b003) (passage)
<a id="claim-blower-confidence-triangles"></a>

### blower-confidence-triangles

**Type:** `descriptive_documentation`  
**Claim:** Confidence triangles divide the image into squares and each square into two triangles, colored by the lower and the upper bound; the contrast between them gives a visual estimate of the uncertainty.  
**Quantitative detail:** Not applicable; no viewer test reported.  
**Evidence:** [PDF p. 11](../raw/blower2015communicating.md#p011-b010) (passage)


## Conclusions

- The authors present WMS-Q as a compatible way to communicate data quality for whole datasets, variables and single samples. **Evidence:** [PDF p. 13](../raw/blower2015communicating.md#p013-b011) (passage); [PDF p. 13](../raw/blower2015communicating.md#p013-b012) (passage)

## Limitations

- Further ways of showing uncertainty, such as uncertainty ribbons and graduated glyphs, are left to future extensions. **Provenance:** `authors`. **Evidence:** [PDF p. 14](../raw/blower2015communicating.md#p014-b004) (passage)
- The paper reports no user evaluation of the displays. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 14](../raw/blower2015communicating.md#p014-b004) (passage)
- The paper calls the adapted server ncWMS-Q; the released ncWMS2 documentation describes the same styles. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 12](../raw/blower2015communicating.md#p012-b007) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
