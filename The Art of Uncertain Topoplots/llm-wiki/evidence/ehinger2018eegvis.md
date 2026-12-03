---
id: "ehinger2018eegvis"
title: "EEGVIS Toolbox"
source_type: "software repository README (archived web page)"
topics: ["EEG visualization software", "topoplots", "butterfly plots", "separate color scales", "implementation context"]
---

# Research evidence: EEGVIS Toolbox

[Concise summary](../summaries/ehinger2018eegvis.md) · [Paper index](../index/ehinger2018eegvis.md) · [Full extracted text](../raw/ehinger2018eegvis.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software repository README (archived web page)  
**Evidence topics:** `EEG visualization software`, `topoplots`, `butterfly plots`, `separate color scales`, `implementation context`

## Research question

- Not a research paper. Stated aim: to publish scripts that show available EEG data well, since no single visualization captures all aspects of the data. **Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b005) (passage); [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b016) (passage)

## Contributions

- MATLAB plotting scripts for EEG, organized in folders eegvis_imagesc, topo_butter and topocontour at the archived date. **Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b013) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b012) (passage)
- Documents the 'Butterfly + Topoplots' figure style with an example figure. **Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b017) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software repository front page (README) printed to PDF; descriptive documentation only. |
| Sample | Not applicable; no data set, participants, or evaluation is described in the README. |
| Conditions | One documented figure style (Butterfly + Topoplots); the example figure is an image without extractable text (inspected on PDF page 2). |
| Measurements | Not applicable. |
| Analysis | Not applicable; descriptive software documentation. |
| Evidence | [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b016) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage) |

## Claim-level evidence

<a id="claim-ehinger-purpose"></a>

### ehinger-purpose

**Type:** `descriptive_documentation`  
**Claim:** EEGVIS is described as a repository for tools that help plot EEG data; the README states that no single visualization captures all aspects of one's data and that the author publishes scripts that show the available data well.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b005) (passage); [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b016) (passage)
<a id="claim-ehinger-butterfly-topoplots"></a>

### ehinger-butterfly-topoplots

**Type:** `descriptive_documentation`  
**Claim:** The 'Butterfly + Topoplots' style, used in Ehinger et al. 2015, combines topographies (spatial) with butterfly plots (temporal) so that a figure shows how the whole time series looks and how it relates spatially.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b017) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)
<a id="claim-ehinger-readme-figure"></a>

### ehinger-readme-figure

**Type:** `descriptive_documentation`  
**Claim:** The README example figure (an image; verified on PDF page 2) shows a butterfly plot with grey-shaded time intervals above three rows of topoplots at matching time points. Each row has its own color bar: a diverging blue-red scale from -0.51 to 0.51 in the first row and sequential scales from 0.1 to 1 and from 0.01 to 0.42 in the second and third rows. The README does not state what quantity each row shows, and does not mention standard errors.  
**Quantitative detail:** 3 rows of 15 topoplots; color bar ranges -0.51 to 0.51, 0.1 to 1, 0.01 to 0.42; butterfly time axis labelled -300 to 400.  
**Evidence:** [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)
<a id="claim-ehinger-software-facts"></a>

### ehinger-software-facts

**Type:** `descriptive_documentation`  
**Claim:** At the archived date the repository listed one release ('Initial Release'), one contributor (Benedikt Ehinger), languages MATLAB and HTML, and an MIT licence; the README asks users to cite 'Ehinger, BV 2018 "EEGVIS toolbox"' with DOI 10.5281/zenodo.1312813.  
**Quantitative detail:** MATLAB 82.3%, HTML 17.7%; 1 release; 1 contributor; 13 stars, 3 forks.  
**Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b008) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b003) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b005) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b007) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b010) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b012) (passage)


## Conclusions

- The README presents the butterfly-plus-topoplot style as useful for time series because it shows both temporal and spatial structure; no evaluation is offered. **Evidence:** [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)

## Limitations

- The README documents a figure style, not its rationale for separate color bars or the meaning of each topoplot row; the manuscript's use of EEGVIS as inspiration for a voltage-plus-SE adjacent design cannot be checked against this text beyond the general layout of rows with separate color bars. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)
- Web page printed on the archive date; the file list shows commits dated after the 2018 release (relative dates such as '6 years ago'), so the page may differ from release 0.1. The example figure and PDF page 3 contain no extractable text. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 1](../raw/ehinger2018eegvis.md#p001-b013) (passage); [PDF p. 2](../raw/ehinger2018eegvis.md#p002-b001) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
