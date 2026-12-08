---
id: "senaratne2012usability"
title: "Usability of Spatio-Temporal Uncertainty Visualisation Methods"
source_type: "web-based usability survey (within-participant exposure to all methods, descriptive analysis) plus tool implementation"
topics: ["juxtaposition versus superposition", "preference", "preference-performance divergence", "expertise", "geospatial uncertainty"]
---

# Research evidence: Usability of Spatio-Temporal Uncertainty Visualisation Methods

[Concise summary](../summaries/senaratne2012usability.md) · [Paper index](../index/senaratne2012usability.md) · [Full extracted text](../raw/senaratne2012usability.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** web-based usability survey (within-participant exposure to all methods, descriptive analysis) plus tool implementation  
**Evidence topics:** `juxtaposition versus superposition`, `preference`, `preference-performance divergence`, `expertise`, `geospatial uncertainty`

## Research question

- Which spatio-temporal uncertainty visualisation methods are most usable (learnable) for users from different domains, judged by correctness on decision questions and by stated preference, and how can this be built into a method-selection tool? **Evidence:** [PDF p. 1](../raw/senaratne2012usability.md#p001-b005) (passage); [PDF p. 11](../raw/senaratne2012usability.md#p011-b005) (passage); [PDF p. 11](../raw/senaratne2012usability.md#p011-b006) (passage)

## Contributions

- Reports a web survey of five uncertainty visualisation methods across self-selected user domains and implements the domain-specific rankings in a web application, the Uncertainty Visualisation Selector. **Evidence:** [PDF p. 1](../raw/senaratne2012usability.md#p001-b005) (passage); [PDF p. 16](../raw/senaratne2012usability.md#p016-b009) (passage); [PDF p. 19](../raw/senaratne2012usability.md#p019-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Web survey (LimeSurvey) in three stages modelled on Evans (1997): (1) whether users acknowledge visually presented uncertainty, (2) decision-making questions requiring value and uncertainty to be analysed together, (3) choice of preferred method(s). All participants saw all methods; one question per method is implied by the scoring; method order is not reported. A pilot study preceded the survey. |
| Sample | 140 responses via mailing lists and networks, 81 completed and analysed (58%). Participants could mark one or more of five domains (map visualisation, urban planning, decision support, GIS, statistics) or 'none'; frequencies GIS 66, map visualisation 52, statistics 47, decision support 21, urban planning 15, other 7 (sum 208 because of multiple selection). The authors note the sample lacked inexperienced users. |
| Conditions | Adjacent maps: PM10 Kriging prediction and Kriging-variance raster maps over Europe side by side (ColorBrewer palettes). Contouring: PM10 raster in the background with uncertainty as thickening contours in the foreground. Symbols: circles of increasing size and green-yellow-orange-red colour over Asian land-use classes (different, categorical dataset). Error-bar web client (ozone time series with error bars and PDFs) and Aguila (interactive exceedance-probability tool for PM10): each presented only as a video clip of an interaction. |
| Measurements | Performance: proportion of users in each domain who answered the decision question for each method correctly. Preference: methods users would choose to visualise their own uncertain data, based on visual appeal and comprehensibility (multiple selections allowed). Correspondence: cross-tabulation of correct performance and preference per domain. No response times. |
| Analysis | Descriptive percentages by domain (Figs. 7 and 8), two-way performance-by-preference count tables (Tables 1-6) and a ranking of most suitable methods per domain (Table 7). No inferential statistics are reported. |
| Evidence | [PDF p. 11](../raw/senaratne2012usability.md#p011-b005) (passage); [PDF p. 12](../raw/senaratne2012usability.md#p012-b002) (passage); [PDF p. 12](../raw/senaratne2012usability.md#p012-b004) (passage); [PDF p. 12](../raw/senaratne2012usability.md#p012-b006) (passage); [PDF p. 13](../raw/senaratne2012usability.md#p013-b002) (passage); [PDF p. 7](../raw/senaratne2012usability.md#p007-b003) (passage); [PDF p. 7](../raw/senaratne2012usability.md#p007-b005) (passage); [PDF p. 8](../raw/senaratne2012usability.md#p008-b004) (passage); [PDF p. 8](../raw/senaratne2012usability.md#p008-b006) (passage); [PDF p. 10](../raw/senaratne2012usability.md#p010-b003) (passage); [PDF p. 11](../raw/senaratne2012usability.md#p011-b003) (passage); [PDF p. 14](../raw/senaratne2012usability.md#p014-b005) (passage) |

## Claim-level evidence

<a id="claim-senaratne2012-performance-static-methods"></a>

### senaratne2012-performance-static-methods

**Type:** `empirical_finding`  
**Claim:** A majority of users from all five domains answered correctly for adjacent maps and symbols, with contouring 'following shortly behind'; the video-shown web client and Aguila were the most difficult. Read from Fig. 7, adjacent maps were at or above contouring in every domain. No statistical test was reported.  
**Quantitative detail:** Approximate values read from Fig. 7 (percent correct, adjacent maps vs contouring): map visualisation ~96 vs ~87; urban planning ~93 vs ~75; decision support ~100 vs ~86; GIS ~94 vs ~87; statistics ~91 vs ~77; other (f = 7) 100 vs ~67. Aguila and web client mostly below ~45%.  
**Evidence:** [PDF p. 13](../raw/senaratne2012usability.md#p013-b006) (passage); [Fig. 7, PDF p. 13](../raw/senaratne2012usability.md#p013-b005) (figure)
<a id="claim-senaratne2012-preference-contouring-over-adjacent"></a>

### senaratne2012-preference-contouring-over-adjacent

**Type:** `empirical_finding`  
**Claim:** In the multi-select preference question, contouring received a larger share of choices than adjacent maps in all five expert domains; the authors describe adjacent maps as most domains' 'second choice' and say contouring, Aguila and the web client 'remain dominant as a majority choice'. Only the 'Other' group picked adjacent maps (and Aguila) as the majority preference.  
**Quantitative detail:** Share of selections from the percentage labels in Fig. 8 (contouring vs adjacent maps): map visualisation 28% vs 21%; urban planning 24% vs 16%; decision support 26% vs 15%; GIS 25% vs 20%; statistics 24% vs 20%; other (f = 7) 17% vs 33%. Descriptive only.  
**Evidence:** [PDF p. 14](../raw/senaratne2012usability.md#p014-b002) (passage); [Fig. 8, PDF p. 14](../raw/senaratne2012usability.md#p014-b003) (figure)
<a id="claim-senaratne2012-suitability-ranking"></a>

### senaratne2012-suitability-ranking

**Type:** `empirical_finding`  
**Claim:** Ranking methods by performance-preference correspondence, contouring is listed first for every expert domain; adjacent maps appear second for map visualisation, GIS and statistics, do not appear for urban planning and decision support, and are the only method listed for 'Other'. Correspondence was higher for the static methods than for the two dynamic ones.  
**Quantitative detail:** Table 7 rankings; underlying counts in Tables 1-6 (extraction garbled; check PDF).  
**Evidence:** [Table 7, PDF p. 16](../raw/senaratne2012usability.md#p016-b009) (table); [PDF p. 16](../raw/senaratne2012usability.md#p016-b011) (passage); [PDF p. 16](../raw/senaratne2012usability.md#p016-b006) (passage)
<a id="claim-senaratne2012-dynamic-shown-as-video"></a>

### senaratne2012-dynamic-shown-as-video

**Type:** `author_interpretation`  
**Claim:** The authors attribute the poor performance with the web client and Aguila partly to the graphs' lack of descriptiveness and to presenting these interactive methods as dynamic videos, which prevented exploration; they explain the substantial preference for these methods despite poor performance by participants misinterpreting them and believing they had answered correctly.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 13](../raw/senaratne2012usability.md#p013-b007) (passage); [PDF p. 16](../raw/senaratne2012usability.md#p016-b007) (passage); [PDF p. 10](../raw/senaratne2012usability.md#p010-b003) (passage)
<a id="claim-senaratne2012-aerts-summary-overstated"></a>

### senaratne2012-aerts-summary-overstated

**Type:** `descriptive_documentation`  
**Claim:** The related-work section summarizes Aerts et al. (2003) as users 'unanimously' preferring adjacent maps 'slightly' over toggling; Aerts et al. report 72% preferring static comparison, so 'unanimously' is not accurate. This secondary summary should not be used as evidence for Aerts et al.  
**Quantitative detail:** Not applicable (secondary citation).  
**Evidence:** [PDF p. 5](../raw/senaratne2012usability.md#p005-b008) (passage)


## Conclusions

- The authors conclude that the most suitable methods differ by user domain (Table 7), derived from the correspondence of performance and preference (preference based on visual appeal and comprehensibility), and that the categorisation with a usability parameter is implemented in the Uncertainty Visualisation Selector. **Evidence:** [PDF p. 18](../raw/senaratne2012usability.md#p018-b007) (passage); [PDF p. 16](../raw/senaratne2012usability.md#p016-b009) (passage)

## Limitations

- The study lacked inexperienced users, giving a weak evaluation for that group, and the two interactive methods were assessed only through videos; the authors recommend testing them interactively. **Provenance:** `authors`. **Evidence:** [PDF p. 19](../raw/senaratne2012usability.md#p019-b003) (passage); [PDF p. 19](../raw/senaratne2012usability.md#p019-b004) (passage)
- No inferential statistics; performance appears to rest on one decision question per method; domains are self-selected and overlapping; methods use different datasets (only adjacent maps and contouring share the PM10 data, so that is the one clean juxtaposed-vs-superimposed pair); preference shares are of multi-select choices, not of participants. Fig. 7 values are approximate figure readings. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 12](../raw/senaratne2012usability.md#p012-b004) (passage); [PDF p. 13](../raw/senaratne2012usability.md#p013-b002) (passage); [PDF p. 13](../raw/senaratne2012usability.md#p013-b005) (passage); [PDF p. 14](../raw/senaratne2012usability.md#p014-b002) (passage); [PDF p. 7](../raw/senaratne2012usability.md#p007-b003) (passage)
- The archived PDF is a ResearchGate copy (ends with 'View publication stats') in the camera-ready layout with Springer pagination; Fig. 7, Fig. 8 and Tables 1-6 are poorly extracted and must be read from the rendered PDF. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 21](../raw/senaratne2012usability.md#p021-b005) (passage); [PDF p. 13](../raw/senaratne2012usability.md#p013-b003) (passage); [PDF p. 1](../raw/senaratne2012usability.md#p001-b007) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
