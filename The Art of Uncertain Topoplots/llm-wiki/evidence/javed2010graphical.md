---
id: "javed2010graphical"
title: "Graphical Perception of Multiple Time Series"
source_type: "controlled laboratory experiment plus informal follow-up"
topics: ["comparison designs", "juxtaposition versus superposition", "task dependence", "perceptual evaluation", "speed-accuracy tradeoff"]
---

# Research evidence: Graphical Perception of Multiple Time Series

[Concise summary](../summaries/javed2010graphical.md) · [Paper index](../index/javed2010graphical.md) · [Full extracted text](../raw/javed2010graphical.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** controlled laboratory experiment plus informal follow-up  
**Evidence topics:** `comparison designs`, `juxtaposition versus superposition`, `task dependence`, `perceptual evaluation`, `speed-accuracy tradeoff`

## Research question

- How do shared-space and split-space line graph techniques for multiple time series affect performance on tasks with local versus dispersed visual span? **Evidence:** [PDF p. 1](../raw/javed2010graphical.md#p001-b006) (passage); [PDF p. 4](../raw/javed2010graphical.md#p004-b002) (passage); [PDF p. 4](../raw/javed2010graphical.md#p004-b003) (passage)
- How do the number of concurrent time series and the available vertical display space affect performance with these techniques? **Evidence:** [PDF p. 3](../raw/javed2010graphical.md#p003-b014) (passage); [PDF p. 4](../raw/javed2010graphical.md#p004-b004) (passage)

## Contributions

- A classification of multiple-time-series techniques by space management, space per series, identity, baseline and clutter, and a new braided graph technique. **Evidence:** [PDF p. 2](../raw/javed2010graphical.md#p002-b005) (passage); [PDF p. 3](../raw/javed2010graphical.md#p003-b001) (passage); [PDF p. 3](../raw/javed2010graphical.md#p003-b013) (passage)
- A controlled comparison of simple line graphs, braided graphs, small multiples and horizon graphs across three tasks, three numbers of series and three chart sizes, with design guidelines derived from it. **Evidence:** [PDF p. 1](../raw/javed2010graphical.md#p001-b006) (passage); [PDF p. 5](../raw/javed2010graphical.md#p005-b003) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b012) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Within-subjects factorial laboratory experiment: visualization type (4) x number of series (2, 4, 8) x total chart height (48, 96, 192 px) x task (3) = 108 conditions, each repeated twice (216 trials per participant). Trials were blocked by task (fixed simple-to-complex order, not counterbalanced) and then by technique (Latin-square order); size and number of series were randomized within blocks. Training until three consecutive correct trials; no feedback in test trials; participants were told to answer as quickly as possible. Static charts, no interaction, synthetic data. Informal follow-up: discrimination task only, 6 px per series, 2-16 series. |
| Sample | 16 university students (11 male, 5 female; mean and median age 23), second-year or higher engineering students with self-rated graph-reading skill 4.5/5, normal or corrected vision, not color blind (self-report), paid $10; 3,456 trials in total. A pilot with 10 students informed the design. Follow-up: 4 unpaid male participants from a visualization laboratory, 112 trials. |
| Conditions | Shared-space techniques: simple line graph (SG; colored lines in one chart) and braided graph (BG; depth-sorted filled areas in one chart). Split-space techniques: small multiples (SM; one line chart per series, same y scale) and 2-band horizon graphs (HG). Tasks: Maximum (series with the highest value at one time point; local span), Slope (series with the largest increase over the whole period; dispersed), Discrimination (which series is highest at series-specific points; dispersed). Stacked graphs were dropped after piloting. |
| Measurements | Completion time (display to answer) and correctness. |
| Analysis | Averages of the two repetitions. Correctness: logistic regression (Table 2 reports F with df). Completion time: log-transformed, repeated-measures ANOVA overall and per task, Tukey HSD pairwise comparisons (p<.05). Follow-up: descriptive plot only. |
| Evidence | [PDF p. 4](../raw/javed2010graphical.md#p004-b002) (passage); [PDF p. 4](../raw/javed2010graphical.md#p004-b004) (passage); [PDF p. 4](../raw/javed2010graphical.md#p004-b005) (passage); [PDF p. 5](../raw/javed2010graphical.md#p005-b001) (passage); [PDF p. 5](../raw/javed2010graphical.md#p005-b002) (passage); [PDF p. 5](../raw/javed2010graphical.md#p005-b003) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b006) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b008) (passage) |

## Claim-level evidence

<a id="claim-javed-correctness-null"></a>

### javed-correctness-null

**Type:** `empirical_finding`  
**Claim:** Visualization type had no significant effect on correctness; the number of series and chart size did. Higher numbers of series lowered correctness and raised completion time; smaller charts lowered correctness but did not significantly change completion time.  
**Quantitative detail:** N=16. Correctness: visualization type F(3,45)=1.40 (n.s.); number of series F(2,30)=32.95, p<=.001; chart size F(2,30)=5.05, p<=.05; task F(2,30)=6.81, p<=.05. Time: number of series F(2,30)=858.92, p<=.001; chart size F(2,30)=1.37 (n.s.).  
**Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b006) (passage); [Table 2, PDF p. 6](../raw/javed2010graphical.md#p006-b007) (table); [PDF p. 6](../raw/javed2010graphical.md#p006-b008) (passage); [Table 3, PDF p. 6](../raw/javed2010graphical.md#p006-b001) (table); [PDF p. 7](../raw/javed2010graphical.md#p007-b005) (passage)
<a id="claim-javed-local-shared-faster"></a>

### javed-local-shared-faster

**Type:** `empirical_finding`  
**Claim:** For the local Maximum task, the shared-space techniques (simple and braided line graphs) were faster than the split-space techniques; small multiples were faster than horizon graphs, which were slowest of all.  
**Quantitative detail:** Completion time, Maximum task: visualization type F(3,45)=72.95, p<=.001. Tukey HSD (p<.05, Fig. 11): BG and SG faster than SM; SM faster than HG.  
**Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b012) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b003) (passage); [Fig. 11, PDF p. 7](../raw/javed2010graphical.md#p007-b005) (figure); [PDF p. 8](../raw/javed2010graphical.md#p008-b001) (passage)
<a id="claim-javed-dispersed-split-faster"></a>

### javed-dispersed-split-faster

**Type:** `empirical_finding`  
**Claim:** For the dispersed Discrimination task, the split-space techniques (small multiples and horizon graphs) were faster than the shared-space techniques. For the Slope task, also dispersed, small multiples and simple line graphs were fastest.  
**Quantitative detail:** Completion time, visualization type: Discrimination F(4,56)=167.46, p<=.001; Slope F(4,56)=12.77, p<=.001 (df as printed in Table 3). Tukey HSD (p<.05, Fig. 11): Discrimination SM, HG faster than BG, SG; Slope SM, SG faster than BG, HG.  
**Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b013) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b014) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b004) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b005) (passage); [Fig. 11, PDF p. 7](../raw/javed2010graphical.md#p007-b005) (figure)
<a id="claim-javed-followup-scaling"></a>

### javed-followup-scaling

**Type:** `empirical_finding`  
**Claim:** In an informal follow-up with up to 16 concurrent series on the discrimination task, plotted completion times suggested that split-space techniques scale better to higher numbers of series; no statistical test was done.  
**Quantitative detail:** 4 participants, 28 trials each (112 trials); N = 2, 4, 8, 10, 12, 14, 16 series at 6 px per series; descriptive only.  
**Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b008) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b009) (passage); [Fig. 12, PDF p. 8](../raw/javed2010graphical.md#p008-b001) (figure)
<a id="claim-javed-span-interpretation"></a>

### javed-span-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors attribute the pattern to visual span: superimposed (shared-space) techniques let comparison happen in the same space, while juxtaposed (split-space) techniques require vertical gaze travel; over dispersed spans, clutter and overlap make following individual lines hard in shared space, so split-space techniques are more robust for many series. They regard simple graphs and small multiples as the most versatile techniques tested.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/javed2010graphical.md#p007-b005) (passage); [PDF p. 7](../raw/javed2010graphical.md#p007-b006) (passage); [PDF p. 8](../raw/javed2010graphical.md#p008-b002) (passage)
<a id="claim-javed-braided-horizon"></a>

### javed-braided-horizon

**Type:** `author_interpretation`  
**Claim:** The braided graph was faster than small multiples and horizon graphs for the Maximum task but never faster than the simple line graph, so the authors say it is unclear it met its design goal; they speculate that horizon graphs were slowest on the Maximum task because they need cognitive effort to decode.  
**Quantitative detail:** Based on Tukey HSD pairwise relations (Fig. 11); no separate statistics.  
**Evidence:** [PDF p. 7](../raw/javed2010graphical.md#p007-b005) (passage); [PDF p. 8](../raw/javed2010graphical.md#p008-b001) (passage)


## Conclusions

- Superimposed (shared-space) line graph techniques work best for local tasks and juxtaposed (split-space) techniques for dispersed ones; the advantage appears in completion time, not correctness. **Evidence:** [PDF p. 1](../raw/javed2010graphical.md#p001-b006) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b006) (passage); [PDF p. 8](../raw/javed2010graphical.md#p008-b002) (passage)
- There is a limit to how many series can be shown before clutter prevents perceiving individual series; beyond it, compact representations, temporal queries or aggregation are needed. **Evidence:** [PDF p. 8](../raw/javed2010graphical.md#p008-b002) (passage)

## Limitations

- Only three tasks were studied, designed for quick overview rather than detailed drill-down, where horizon graphs or superimposed techniques may behave differently; an accuracy-based evaluation is left for future work. **Provenance:** `authors`. **Evidence:** [PDF p. 8](../raw/javed2010graphical.md#p008-b002) (passage)
- Static representations only (animation avoided) and no interaction; at most eight concurrent series in the main study; stacked graphs were excluded after piloting. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b001) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b002) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b004) (passage)
- Small sample (16 engineering students) with speed-focused instructions and a fixed, non-counterbalanced task order; technique effects are on completion time only, since correctness did not differ by technique. Table 3 prints df (4, 56) for visualization type in the Discrimination and Slope tasks although four techniques were tested (3, 45 elsewhere); values are reported as printed. The paper concerns overlaid versus separate line charts of several time series, not uncertainty or maps; the authors' claim that results should generalize to other settings goes beyond the three tasks tested. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 4](../raw/javed2010graphical.md#p004-b005) (passage); [PDF p. 5](../raw/javed2010graphical.md#p005-b003) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b004) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b005) (passage); [PDF p. 8](../raw/javed2010graphical.md#p008-b002) (passage)
- The two-column extraction interleaves body text with Tables 2 and 3 (p006-b001 to p006-b008) and figure captions; the pairwise relations in Fig. 11 exist only graphically. Check the PDF for table rows and Figure 11. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 6](../raw/javed2010graphical.md#p006-b001) (passage); [PDF p. 6](../raw/javed2010graphical.md#p006-b008) (passage); [PDF p. 7](../raw/javed2010graphical.md#p007-b005) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
