---
id: "srinivasan2018whats"
title: "What's the Difference?: Evaluating Variants of Multi-Series Bar Charts for Visual Comparison Tasks"
source_type: "controlled online experiment informed by practitioner interviews and a dashboard survey"
topics: ["comparison designs", "juxtaposition versus superposition", "task dependence", "preference"]
---

# Research evidence: What's the Difference?: Evaluating Variants of Multi-Series Bar Charts for Visual Comparison Tasks

[Concise summary](../summaries/srinivasan2018whats.md) · [Paper index](../index/srinivasan2018whats.md) · [Full extracted text](../raw/srinivasan2018whats.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** controlled online experiment informed by practitioner interviews and a dashboard survey  
**Evidence topics:** `comparison designs`, `juxtaposition versus superposition`, `task dependence`, `preference`

## Research question

- How well do four multi-series bar chart variants (juxtaposition, explicit encoding, and two hybrids with superimposed difference overlays) support different visual comparison tasks in dashboards? **Evidence:** [PDF p. 1](../raw/srinivasan2018whats.md#p001-b007) (passage); [PDF p. 2](../raw/srinivasan2018whats.md#p002-b003) (passage); [PDF p. 4](../raw/srinivasan2018whats.md#p004-b002) (passage)
- Do charts with difference overlays support more comparison tasks than charts using only juxtaposition or only explicit encoding? **Evidence:** [PDF p. 6](../raw/srinivasan2018whats.md#p006-b011) (passage); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b002) (passage)

## Contributions

- A systematic task-based comparison of four bar chart variants across four task types (six subtasks) and two kinds of multi-series data, with design implications for dashboards. **Evidence:** [PDF p. 2](../raw/srinivasan2018whats.md#p002-b002) (passage); [PDF p. 4](../raw/srinivasan2018whats.md#p004-b001) (passage); [PDF p. 6](../raw/srinivasan2018whats.md#p006-b009) (passage)
- Two new hybrid designs that superimpose difference marks on a grouped bar chart (GB+D) or a single bar chart (SB+D). **Evidence:** [PDF p. 4](../raw/srinivasan2018whats.md#p004-b002) (passage); [PDF p. 5](../raw/srinivasan2018whats.md#p005-b001) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Web-based within-subjects experiment: 4 chart designs x 2 data conditions (Constant categories: 12 months; Varying categories: 12 US states, sorted by target value, with 2-3 categories missing in each series). Six tasks (T1a/T1b identify extremes in target/source series; T2 identify maximum absolute change; T3 measure difference for a category; T4a/T4b identify categories only in target/source series), run only in meaningful chart x data combinations (Table 1). Per combination: training trials with feedback, then two timed test trials without feedback; 87 trials per participant (28 training, 56 testing, 3 guess checks); order of conditions and tasks randomized. Synthetic data, 12 value pairs in 0-200. Design was informed by interviews with Power BI product managers and a survey of 68 public dashboards (55/68 showed comparable data). |
| Sample | 76 recruited from a Microsoft mailing list of employees who design, develop or use visualization and dashboard applications; 2 excluded for failing trivial check trials, leaving 74 (ages 25-60; 21 female, 51 male, 2 undisclosed). Of 36 who reported a job, 22 were software developers, 9 managers, 5 sales representatives. $5 gift card plus performance and lottery prizes. |
| Conditions | Grouped bar chart (GB; juxtaposition); difference chart (D; explicit encoding, differences shown as purple horizontal lines, original values absent); grouped bar chart with difference overlays (GB+D; juxtaposition + explicit encoding + superposition); single bar chart of the target series with difference overlays (SB+D; explicit encoding + superposition). T1 was not run with D or with Varying data; T4 not with D or Constant data. |
| Measurements | Completion time; error magnitude (% of correct response; binary for T1-T2, continuous for T3, partial for T4); number of correct responses; most and least preferred design with free-text justification. |
| Analysis | Completion time: one-way (T1, T4) or two-way chart x data (T2, T3) repeated-measures ANOVA, log-transformed when non-normal, Greenhouse-Geisser correction, partial eta-squared, Bonferroni-adjusted post-hoc tests. Error: Friedman tests (T1, T4) and aligned rank transform two-way ANOVA (T2, T3). |
| Evidence | [PDF p. 3](../raw/srinivasan2018whats.md#p003-b001) (passage); [PDF p. 3](../raw/srinivasan2018whats.md#p003-b004) (passage); [PDF p. 4](../raw/srinivasan2018whats.md#p004-b001) (passage); [PDF p. 4](../raw/srinivasan2018whats.md#p004-b002) (passage); [PDF p. 5](../raw/srinivasan2018whats.md#p005-b001) (passage); [PDF p. 6](../raw/srinivasan2018whats.md#p006-b009) (passage); [PDF p. 6](../raw/srinivasan2018whats.md#p006-b011) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b020) (passage); [PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (passage) |

## Claim-level evidence

<a id="claim-srinivasan-max-change-juxtaposition"></a>

### srinivasan-max-change-juxtaposition

**Type:** `empirical_finding`  
**Claim:** For identifying the category with the largest change (T2), the juxtaposition-only grouped bar chart was least accurate and slowest; the difference chart and both overlay designs were similarly accurate. Of 48 erroneous GB trials, 30 were in the Varying-categories condition, mostly from treating categories missing in the source series as zero.  
**Quantitative detail:** Correct responses out of 296 trials: GB 248 (83.8%), GB+D 281 (94.9%), SB+D 285 (96.3%), D 291 (98.3%). Time: chart design F(2.66,194.42)=109.282, ηp²=.600, p<.001; data F(1,73)=48.197, p<.001; interaction F(2.68,198.31)=9.6, p<.001. Error: chart design F(3,511)=12.171, p<.001. In 25 of the 30 Varying-condition GB errors, participants picked a category unique to the target series.  
**Evidence:** [PDF p. 8](../raw/srinivasan2018whats.md#p008-b002) (passage); [Table 3, PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (table); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b004) (passage); [Table 2, PDF p. 7](../raw/srinivasan2018whats.md#p007-b010) (table); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b002) (passage)
<a id="claim-srinivasan-extremes-source-series"></a>

### srinivasan-extremes-source-series

**Type:** `empirical_finding`  
**Claim:** For extremes in the target series (T1a), the overlay designs were at least as accurate as the grouped bar chart. For extremes in the source series (T1b), the single bar chart with overlays (SB+D), where source values must be computed from the overlay, was much less accurate and slower than GB and GB+D.  
**Quantitative detail:** Correct out of 148 trials. T1a: GB 139 (93.9%), GB+D 146 (98.7%), SB+D 144 (97.3%); time F(2,146)=2.769, ηp²=.037; error χ²(2,74)=6 (neither marked *** in Table 2; exact p not reported). T1b: GB 145 (97.9%), GB+D 143 (96.6%), SB+D 117 (79.1%); time F(1.44,105.09)=85.065, ηp²=.538, p<.001; error χ²(2,74)=30.184, p<.001.  
**Evidence:** [PDF p. 8](../raw/srinivasan2018whats.md#p008-b002) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b002) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b003) (passage); [Table 2, PDF p. 7](../raw/srinivasan2018whats.md#p007-b010) (table); [Table 3, PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (table)
<a id="claim-srinivasan-measure-difference"></a>

### srinivasan-measure-difference

**Type:** `empirical_finding`  
**Claim:** For measuring the difference for one category (T3), accuracy was comparable across all four designs; participants were slower with the grouped bar chart, so the hypothesis that difference measurement is hard without explicit encoding (H3b) was not confirmed.  
**Quantitative detail:** Correct out of 296: GB 279 (94.3%), GB+D 286 (96.6%), SB+D 279 (94.3%), D 290 (97.9%). Time: chart design F(2.87,209.71)=77.603, ηp²=.515, p<.001. Error: chart design F(3,511)=1.704 (n.s.); data F(3,511)=26.069, p<.001; interaction F(3,511)=0.084.  
**Evidence:** [PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b007) (passage); [Table 2, PDF p. 7](../raw/srinivasan2018whats.md#p007-b010) (table)
<a id="claim-srinivasan-missing-values-null"></a>

### srinivasan-missing-values-null

**Type:** `empirical_finding`  
**Claim:** Difference overlays did not help identify categories present in only one series (H4 not confirmed): for T4a participants were fastest with GB and GB+D and comparably accurate; for T4b times were similar and accuracy was highest with GB. All 8 erroneous SB+D trials in T4b selected target-only categories.  
**Quantitative detail:** Correct out of 148. T4a: GB 142 (95.9%), GB+D 137 (92.6%), SB+D 137 (92.6%); time F(1.62,117.99)=19.857, ηp²=.214, p<.001; error χ²(2,74)=2.246. T4b: GB 146 (98.7%), GB+D 143 (96.6%), SB+D 140 (94.6%); time F(2,146)=.729, ηp²=.010; error χ²(2,74)=3.350.  
**Evidence:** [PDF p. 9](../raw/srinivasan2018whats.md#p009-b001) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b008) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b009) (passage); [Table 3, PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (table)
<a id="claim-srinivasan-preference-gbd"></a>

### srinivasan-preference-gbd

**Type:** `empirical_finding`  
**Claim:** Most participants preferred the grouped bar chart with difference overlays; least-preferred choices were spread, led by the difference chart and the single bar chart with overlays.  
**Quantitative detail:** Most preferred (N=74): GB+D 63 (85.1%), D 6 (8.1%), GB 3 (4.1%), SB+D 2 (2.7%). Least preferred: D 30 (40.5%; given as 40.1% in the Discussion), SB+D 26 (35.1%), GB 10 (13.5%), GB+D 8 (10.8%).  
**Evidence:** [PDF p. 8](../raw/srinivasan2018whats.md#p008-b004) (passage); [PDF p. 8](../raw/srinivasan2018whats.md#p008-b005) (passage); [PDF p. 8](../raw/srinivasan2018whats.md#p008-b001) (passage); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b003) (passage)
<a id="claim-srinivasan-hybrid-interpretation"></a>

### srinivasan-hybrid-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors conclude that hybrid charts combining juxtaposition and explicit encoding with superposition are just as good or better than single-strategy charts on individual tasks and afford more tasks. Because SB+D did not beat GB+D as hypothesised and participants found the missing source series confusing, they recommend showing both original series when displaying difference overlays, and other channels (highlighting, annotation) for missing values.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 9](../raw/srinivasan2018whats.md#p009-b001) (passage); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b002) (passage); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b003) (passage); [PDF p. 10](../raw/srinivasan2018whats.md#p010-b002) (passage)


## Conclusions

- Charts with superimposed difference overlays performed comparably to, or better than, purely juxtaposed or purely explicit-encoding charts on individual tasks, except identifying missing categories, and support a wider range of tasks; overlays work best when both original series remain visible. **Evidence:** [PDF p. 9](../raw/srinivasan2018whats.md#p009-b001) (passage); [PDF p. 9](../raw/srinivasan2018whats.md#p009-b002) (passage); [PDF p. 10](../raw/srinivasan2018whats.md#p010-b002) (passage)

## Limitations

- Only bar charts, whose horizontal difference lines suit bars only; only two series and 12 categories; interactive techniques not studied; difference overlays not compared with annotation or highlighting. **Provenance:** `authors`. **Evidence:** [PDF p. 10](../raw/srinivasan2018whats.md#p010-b002) (passage)
- By design the study excluded interactive comparison across views and designs that animate or navigate between charts, citing the working-memory demand of comparing values that are not visible together. **Provenance:** `authors`. **Evidence:** [PDF p. 2](../raw/srinivasan2018whats.md#p002-b001) (passage); [PDF p. 2](../raw/srinivasan2018whats.md#p002-b003) (passage)
- The sample was Microsoft employees who use dashboards, with two test trials per condition; most accuracy rates were above 90%, so ceiling effects limit accuracy contrasts. The 'superposition' here is explicitly encoded difference marks laid over bars, not two overlaid data series or uncertainty; the paper tests no uncertainty display. The T1a error statistic (χ²=6) has no significance marker in Table 2 although the text describes overlays as more accurate. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 5](../raw/srinivasan2018whats.md#p005-b001) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b010) (passage); [PDF p. 8](../raw/srinivasan2018whats.md#p008-b002) (passage)
- Tables 1-3 and Figures 5-6 are garbled in the extraction (p006-b001 to p006-b009, p007-b001 to p007-b018, p008-b001 to p008-b003); statistics and counts were read from the PDF. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 6](../raw/srinivasan2018whats.md#p006-b009) (passage); [PDF p. 7](../raw/srinivasan2018whats.md#p007-b010) (passage); [PDF p. 8](../raw/srinivasan2018whats.md#p008-b003) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
