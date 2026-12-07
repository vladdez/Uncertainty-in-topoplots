---
id: "robertson2008effectiveness"
title: "Effectiveness of Animation in Trend Visualization"
source_type: "visualization design plus controlled mixed-design lab study"
topics: ["animation versus static displays", "juxtaposition versus superposition", "preference-performance divergence", "task dependence"]
---

# Research evidence: Effectiveness of Animation in Trend Visualization

[Concise summary](../summaries/robertson2008effectiveness.md) · [Paper index](../index/robertson2008effectiveness.md) · [Full extracted text](../raw/robertson2008effectiveness.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** visualization design plus controlled mixed-design lab study  
**Evidence topics:** `animation versus static displays`, `juxtaposition versus superposition`, `preference-performance divergence`, `task dependence`

## Research question

- Is trend animation effective for analysis as well as presentation, and are static alternatives (overlaid traces or small multiples) faster or more accurate for multi-dimensional trend tasks? **Evidence:** [PDF p. 1](../raw/robertson2008effectiveness.md#p001-b003) (passage); [PDF p. 2](../raw/robertson2008effectiveness.md#p002-b002) (passage); [PDF p. 5](../raw/robertson2008effectiveness.md#p005-b002) (passage)

## Contributions

- Proposes two static trend visualizations, Traces (all trajectories overlaid in one display) and Small Multiples (one trajectory per item side by side), and evaluates them against Gapminder-style animation for presentation and analysis. **Evidence:** [PDF p. 1](../raw/robertson2008effectiveness.md#p001-b003) (passage); [PDF p. 2](../raw/robertson2008effectiveness.md#p002-b002) (passage); [PDF p. 3](../raw/robertson2008effectiveness.md#p003-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Mixed design: 3 (Visualization: Animation, Traces, Small Multiples) x 2 (Dataset size: Small, 18 countries; Large, 80 countries) within subjects x 2 (Use: Presentation, Analysis) between subjects. 24 tasks (8 per visualization: 4 small then 4 large, after 2-3 tutorial tasks), each with 1-3 required answers (country or continent); task and visualization order counterbalanced, smaller dataset always first; sessions about 1.5 h. |
| Sample | 36 participants: Analysis 18 (8 male, 10 female; mean age 38, range 18-52), run two at a time on individual PCs; Presentation 18 (10 male, 8 female; mean age 40, range 23-53), in three groups of six. Screened for color blindness, computer experience and understanding of scatter plots; balanced for age and gender; software gratuity. |
| Conditions | Animation: bubble chart animating 25 years in 10 s (2.5 years/s) with play/pause, time slider and selectable trace lines. Traces: every bubble at all time points connected by lines, transparency increasing from earliest to latest. Small Multiples: one trace per country, grouped by continent, bubble size encoding direction. Analysis: full interaction, animations replayable at will. Presentation: scripted narration on a projected display describing a related but different trend; the animation was played twice (once narrated with highlights) and participants answered on laptops without interaction, seeing only the final animation frame. Data: UN Common Database, 1975-2000, missing values interpolated or extrapolated. |
| Measurements | Accuracy as percentage of correct answers per task (partial credit for multi-answer tasks); completion time (log-transformed for analysis, reported in seconds, incorrect answers excluded); 7-point Likert ratings (0-6) per visualization and in a general survey; preference counts; informal group discussion. |
| Analysis | 3 x 2 x 2 repeated-measures ANOVA per metric with Bonferroni-corrected post hoc tests; 3 x 2 MANOVA for per-visualization ratings; only significant results reported. |
| Evidence | [PDF p. 5](../raw/robertson2008effectiveness.md#p005-b001) (passage); [PDF p. 5](../raw/robertson2008effectiveness.md#p005-b004) (passage); [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b001) (passage); [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b002) (passage); [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b004) (passage); [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b007) (passage); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b001) (passage); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b003) (passage) |

## Claim-level evidence

<a id="claim-robertson-small-multiples-accuracy"></a>

### robertson-small-multiples-accuracy

**Type:** `empirical_finding`  
**Claim:** Small Multiples (side-by-side traces) was more accurate than Animation; the overlaid Traces display could not be distinguished from either. Accuracy was low overall, and the effect is reported as a main effect of Visualization across Presentation and Analysis.  
**Quantitative detail:** Overall mean accuracy 65%. Main effect of Visualization F(2,68) = 4.18, p = .029; Small Multiples vs Animation post hoc p < .001 (Bonferroni). Fig. 4 bars approx. 58% Animation, 69% Small Multiples, 66% Traces (read from the chart; not reported numerically). Accuracy with Animation in Analysis was not significantly higher than in Presentation.  
**Evidence:** [Fig. 4, PDF p. 6](../raw/robertson2008effectiveness.md#p006-b002) (figure); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b001) (passage)
<a id="claim-robertson-time-use-interaction"></a>

### robertson-time-use-interaction

**Type:** `empirical_finding`  
**Claim:** Completion time depended on use: Animation was the slowest display for Analysis and the fastest for Presentation; the two static displays did not differ from each other in Presentation.  
**Quantitative detail:** Visualization x Use F(2,64) = 42.82, p < .001. Analysis: Animation 83.10 s vs Small Multiples 45.69 s and Traces 55.01 s (both p < .001). Presentation: Animation 15.80 s vs Small Multiples 25.30 s and Traces 27.80 s (both p < .001).  
**Evidence:** [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b001) (passage); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b002) (passage)
<a id="claim-robertson-traces-no-error-gain"></a>

### robertson-traces-no-error-gain

**Type:** `empirical_finding`  
**Claim:** In Analysis, the overlaid Traces display was faster than Animation but did not reduce errors, whereas the authors report Small Multiples as both faster and less error-prone than Animation.  
**Quantitative detail:** H2.a supported, H2.b not supported (no significant difference in error rates); H3.a and H3.b supported. Error effects rest on the pooled accuracy test above.  
**Evidence:** [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b002) (passage); [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b002) (passage)
<a id="claim-robertson-dataset-size"></a>

### robertson-dataset-size

**Type:** `empirical_finding`  
**Claim:** Participants were more accurate with the small (18-country) than the large (80-country) dataset; a small speed advantage for the small dataset appeared only when incorrect answers were included and was accounted for by Small Multiples.  
**Quantitative detail:** Accuracy F(1,34) = 21.40, p < .001 (Fig. 5). Time including errors F(1,34) = 5.49, p = .025; Large 45.96 s vs Small 43.20 s; Small Multiples t(35) = -6.58, p < .001.  
**Evidence:** [Fig. 5, PDF p. 6](../raw/robertson2008effectiveness.md#p006-b007) (figure); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b003) (passage)
<a id="claim-robertson-preference-performance"></a>

### robertson-preference-performance

**Type:** `empirical_finding`  
**Claim:** Animation was rated more enjoyable and more exciting than both static displays and more helpful than Traces; Small Multiples was rated less cluttered than Animation and Traces for large datasets. Participants reported losing track of moving points, yet Animation received slightly more preference votes in three of four use x dataset-size counts.  
**Quantitative detail:** 0-6 scale. Enjoyed: Animation 4.3, SM 3.7, Traces 3.5; exciting: 4.3, 3.1, 3.0; larger dataset too cluttered: 4.4, 2.8, 4.7 (Table 3). 'I lost track of some data points as they moved' 4.8 overall (Table 4). Preference counts (of 18): Presentation small Animation 9 > SM 6 > Traces 3; Presentation large Traces 8 > SM 6 > Animation 4; Analysis small Animation 7 > SM 6 > Traces 5; Analysis large Animation 8 > SM 6 > Traces 4.  
**Evidence:** [Table 3, PDF p. 7](../raw/robertson2008effectiveness.md#p007-b004) (table); [Table 4, PDF p. 7](../raw/robertson2008effectiveness.md#p007-b001) (table); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b005) (passage)
<a id="claim-robertson-analyse-static-present-animated"></a>

### robertson-analyse-static-present-animated

**Type:** `author_interpretation`  
**Claim:** The authors conclude that Traces and Small Multiples worked best for analysis, that animation in analysis requires replaying to find where to focus, and that Small Multiples leads to fewer errors; they suggest analysts examine data with small multiples but present with animation, and attribute Animation's presentation speed to participants being unable to replay it.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b005) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b006) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b007) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b008) (passage)


## Conclusions

- Trend animation is fun and fast for presentation but led to many errors and was the least effective display for analysis; static depictions of trends, especially small multiples, appear more effective for analysis. **Evidence:** [PDF p. 1](../raw/robertson2008effectiveness.md#p001-b003) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b006) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b007) (passage)

## Limitations

- Accuracy was low overall (65%), indicating the tasks were harder than anticipated. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b002) (passage)
- In Presentation, Animation was fast because participants could not replay it and saw only the final year when answering, while the static views showed more information on screen. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b007) (passage); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b005) (passage)
- All three techniques fail to scale beyond about 200 data points (informal observation): Animation and Traces become cluttered and Small Multiples frames become too small. The optimal animation speed is unknown, and bubble-size animation was not tested. **Provenance:** `authors`. **Evidence:** [PDF p. 3](../raw/robertson2008effectiveness.md#p003-b003) (passage); [PDF p. 4](../raw/robertson2008effectiveness.md#p004-b002) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b004) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b005) (passage)
- The Small Multiples accuracy advantage is reported only as a main effect pooled over Presentation and Analysis, although the discussion states it for Analysis; as printed, the omnibus p (.029) is larger than the post hoc p (< .001). The tasks concern informal trends in bubble charts with up to 80 items, not uncertainty or two-layer comparisons, so transfer to value/uncertainty displays is untested. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 6](../raw/robertson2008effectiveness.md#p006-b002) (passage); [PDF p. 8](../raw/robertson2008effectiveness.md#p008-b002) (passage)
- The archived PDF is the authors' final manuscript without journal page numbers or DOI (DOI and pages 1325-1332 verified on Crossref); Table 3 is interleaved in the text extraction, so its values were checked against the rendered PDF page. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 1](../raw/robertson2008effectiveness.md#p001-b007) (passage); [PDF p. 7](../raw/robertson2008effectiveness.md#p007-b004) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
