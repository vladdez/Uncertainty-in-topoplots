---
id: "ondov2019face"
title: "Face to Face: Evaluating Visual Comparison"
source_type: "four controlled crowdsourced graphical-perception experiments plus a qualitative expert case study"
topics: ["comparison designs", "juxtaposition versus superposition", "animation versus static displays", "task dependence", "perceptual evaluation"]
---

# Research evidence: Face to Face: Evaluating Visual Comparison

[Concise summary](../summaries/ondov2019face.md) · [Paper index](../index/ondov2019face.md) · [Full extracted text](../raw/ondov2019face.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** four controlled crowdsourced graphical-perception experiments plus a qualitative expert case study  
**Evidence topics:** `comparison designs`, `juxtaposition versus superposition`, `animation versus static displays`, `task dependence`, `perceptual evaluation`

## Research question

- How do common and uncommon arrangements for comparing two data series (stacked, adjacent, mirrored, overlaid, animated) affect the precision of low-level comparison judgments? **Evidence:** [PDF p. 1](../raw/ondov2019face.md#p001-b005) (passage); [PDF p. 1](../raw/ondov2019face.md#p001-b007) (passage)
- Do benefits of animation and mirror symmetry depend on the comparison task (biggest change vs correlation) and chart type (bar, slope, donut)? **Evidence:** [PDF p. 1](../raw/ondov2019face.md#p001-b007) (passage); [PDF p. 2](../raw/ondov2019face.md#p002-b001) (passage)

## Contributions

- Results from graphical perception experiments on a maximum-delta task in bar, slope and donut charts and a correlation task in bar charts across five comparison arrangements. **Evidence:** [PDF p. 1](../raw/ondov2019face.md#p001-b007) (passage); [PDF p. 2](../raw/ondov2019face.md#p002-b001) (passage); [PDF p. 3](../raw/ondov2019face.md#p003-b003) (passage)
- Data-generation and staircase (titer) procedures designed for perception studies of visual comparison. **Evidence:** [PDF p. 2](../raw/ondov2019face.md#p002-b001) (passage); [PDF p. 3](../raw/ondov2019face.md#p003-b006) (passage); [PDF p. 3](../raw/ondov2019face.md#p003-b007) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)
- A practical application of animation and mirroring in Krona, a sunburst browser, reviewed by two domain experts. **Evidence:** [PDF p. 2](../raw/ondov2019face.md#p002-b001) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b033) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Four within-subjects crowdsourced experiments, each participant doing one: Exp. 1A (bar), 1B (slope), 1C (donut) on the MAXDELTA task (click the item that changed most between two series) and Exp. 2 (bar) on the CORRELATION task (pick the more similar of two chart pairs). Arrangements were blocked with block order varied between participants. Stimulus difficulty was titrated by a staircase: an error raised the titer (easier) three times as much as a correct answer lowered it. Charts were shown for a fixed time (MAXDELTA 1.5 s; CORRELATION 3 s static, 1.5 s animated) and feedback followed each trial. Trial counts per arrangement are given as 20 (30 for donut charts) in the procedure but as 20 for MAXDELTA and 30 for CORRELATION in Appendix A. A separate qualitative case study had two microbiome scientists compare two time points in Krona with animated, adjacent and mirrored views. |
| Sample | 50 new Amazon Mechanical Turk workers per experiment; 200 US adults in total (61.3% male, 36.4% female, 1.10% other, 0.6% no response; most aged 26-40). Accuracy-based exclusion (below mean - 2 SD) removed 3, 4, 2 and 2 participants in Exp. 1A-C and 2; final analysed N per experiment is not stated explicitly. Case study: 2 scientists at the National Human Genome Research Institute. |
| Conditions | Five arrangements: stacked (vertical small multiples), adjacent (horizontal small multiples), mirrored (adjacent with opposed x-axes; split semicircles for donuts), overlaid (labelled 'superposed' in Figures 5-6), and animated (one chart morphed from one series to the other with cubic easing). Donut charts used 4 arrangements (no stacked). Series had 7 (bar), 3 (slope) or 4 (donut) data points. MAXDELTA titer capped at 0.75; CORRELATION baseline pair fixed at r=0.2. |
| Measurements | Mean titer over each participant's final 5 trials per arrangement (smaller = subtler differences needed = more precise); proportion correct. Response time was deliberately not used. Case study: qualitative feedback. |
| Analysis | Within-subjects ANOVA on final titers per experiment (Greenhouse-Geisser corrected where sphericity was violated) with planned pairwise t tests; accuracy examined in parallel. |
| Evidence | [PDF p. 2](../raw/ondov2019face.md#p002-b001) (passage); [PDF p. 3](../raw/ondov2019face.md#p003-b007) (passage); [PDF p. 4](../raw/ondov2019face.md#p004-b001) (passage); [PDF p. 4](../raw/ondov2019face.md#p004-b003) (passage); [PDF p. 4](../raw/ondov2019face.md#p004-b006) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b005) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b007) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b033) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage) |

## Claim-level evidence

<a id="claim-ondov-maxdelta-animation"></a>

### ondov-maxdelta-animation

**Type:** `empirical_finding`  
**Claim:** For the biggest-change (MAXDELTA) task, animated transitions needed the smallest data differences in bar and donut charts, outperforming overlaid and all small-multiple arrangements; in slope charts, overlaid outperformed all arrangements including animation.  
**Quantitative detail:** Bar (Exp. 1A): arrangement F(2.98,137.23)=103.23, p<.001, ηp²=0.69; animated vs overlaid t(46)=3.42, p=.001; animated final-5 accuracy 74.6%, mean titer 0.35. Slope (Exp. 1B): F(4,180)=101.87, p<.001, ηp²=0.69; overlaid vs animated t(45)=10.13, p<.001. Donut (Exp. 1C): F(3,141)=22.96, p<.001, ηp²=0.33; animated best (pairwise statistics not reported in text).  
**Evidence:** [PDF p. 5](../raw/ondov2019face.md#p005-b003) (passage); [Fig. 5, PDF p. 5](../raw/ondov2019face.md#p005-b011) (figure); [PDF p. 5](../raw/ondov2019face.md#p005-b014) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b015) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b020) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b001) (passage)
<a id="claim-ondov-overlaid-vs-small-multiples"></a>

### ondov-overlaid-vs-small-multiples

**Type:** `empirical_finding`  
**Claim:** Overlaid (superposed) charts beat standard small multiples in bar-chart MAXDELTA and were best of all arrangements for slope charts, but the authors summarise overlaid findings as mixed and report no strong benefit over small multiples in donut charts. In bar-chart MAXDELTA, stacked and adjacent small multiples reached the difficulty floor, so their true performance could not be quantified.  
**Quantitative detail:** Exp. 1A final-5 accuracy: stacked 57%, adjacent 61%, mirrored 64% (titers 0.68, 0.64, 0.59; cap 0.75). Maximum titer reached on 28% of stacked, 15% adjacent, 6% mirrored, 5% overlaid and 0% animated trials. Pairwise overlaid-vs-small-multiple tests are not reported in the text.  
**Evidence:** [PDF p. 5](../raw/ondov2019face.md#p005-b003) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b020) (passage); [Fig. 5, PDF p. 5](../raw/ondov2019face.md#p005-b011) (figure); [PDF p. 6](../raw/ondov2019face.md#p006-b013) (passage)
<a id="claim-ondov-correlation-no-animation-benefit"></a>

### ondov-correlation-no-animation-benefit

**Type:** `empirical_finding`  
**Claim:** In the correlation task with bar charts, arrangement mattered less, animation gave no benefit, and mirrored small multiples needed the lowest correlation; adjacent beat stacked. No planned comparison involving overlaid charts is reported for this task.  
**Quantitative detail:** Arrangement F(3.22,144.95)=6.50, p<.001, ηp²=0.13. Mean target correlation staircased to r=0.74 vs baseline 0.20. Mirrored vs adjacent t(45)=2.13, p=.04 (r 0.70 vs 0.75); adjacent vs stacked t(45)=3.31, p=.002 (stacked r 0.82). Accuracy: mirrored vs adjacent only marginal, t(45)=1.95, p=.057.  
**Evidence:** [Fig. 6, PDF p. 6](../raw/ondov2019face.md#p006-b001) (figure); [PDF p. 6](../raw/ondov2019face.md#p006-b002) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b004) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b005) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b007) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b011) (passage)
<a id="claim-ondov-mirror-symmetry"></a>

### ondov-mirror-symmetry

**Type:** `empirical_finding`  
**Claim:** Mirror-symmetric small multiples gave more precise judgments than standard horizontal or vertical small multiples for bar charts in both tasks, but there was no evidence of a mirroring benefit for slope or donut charts.  
**Quantitative detail:** Bar MAXDELTA: mirrored vs horizontal t(46)=2.73, p=.009; vs vertical t(46)=4.82, p<.001. Slope: t(45)=.25, p=.8 and t(45)=.77, p=.45 (null). Donut: t(47)=1.26, p=.21 (null). Bar CORRELATION: mirrored vs adjacent t(45)=2.13, p=.04.  
**Evidence:** [PDF p. 5](../raw/ondov2019face.md#p005-b015) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b018) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b020) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b027) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b001) (passage)
<a id="claim-ondov-no-simple-guidelines"></a>

### ondov-no-simple-guidelines

**Type:** `author_interpretation`  
**Claim:** The authors conclude that the results do not yield simple guidelines naming a best arrangement for a task. They suggest the max-delta task may be a special case in which motion velocity directly encodes each delta, while correlation or mean judgments are not encoded this way; they call animation valuable when emphasising differences is a priority but note its ephemeral nature requires constant attention, and that its benefit may not extend beyond a few simultaneous animations.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 6](../raw/ondov2019face.md#p006-b001) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b013) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b009) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b012) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b016) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b018) (passage)
<a id="claim-ondov-krona-case-study"></a>

### ondov-krona-case-study

**Type:** `empirical_finding`  
**Claim:** In the qualitative Krona case study, both microbiome scientists found that animation made differences salient, but large changes shifted other wedges in a disorienting way; both preferred static views for their own exploration (one small multiples, one the mirrored split view), and they judged small multiples suited to static dissemination.  
**Quantitative detail:** N=2 experts; qualitative feedback only; overlaid was not implemented for sunburst charts.  
**Evidence:** [PDF p. 7](../raw/ondov2019face.md#p007-b033) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b034) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)


## Conclusions

- Arrangement effects depend on the task and the chart type: animation helped detect the single biggest change in bar and donut charts but not in slope charts and not for correlation; overlaid was strongest for slope charts; mirroring helped bar charts only. The authors expect general guidelines to have exceptions and frame the paper mainly as a method for evaluating a given arrangement for a given task and visualization. **Evidence:** [PDF p. 5](../raw/ondov2019face.md#p005-b003) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b013) (passage); [PDF p. 7](../raw/ondov2019face.md#p007-b009) (passage)
- Platforms should be flexible enough to support several layouts so users can switch between them for the task at hand (from the expert case study). **Evidence:** [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)

## Limitations

- Only two data series were compared; there is an upper bound on how many animations a person can perceive at once, so animation's advantage may not generalise past a few charts and may explain its weaker correlation result (two simultaneous animations); mirroring implies two datasets and is unlikely to scale; screen distance with more datasets was not tested. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/ondov2019face.md#p006-b001) (passage)
- The biggest-mover and correlation tasks may not represent higher-level comparison tasks, low-level difficulty may not translate to sensemaking, only bar, slope and donut charts were tested, and the controlled data generation may not generalise; animated MAXDELTA performance benefits from a lack of distractions. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/ondov2019face.md#p006-b002) (passage)
- Experiment 1A could not quantify the true performance floor for stacked and adjacent bar charts because participants hit the titer cap. **Provenance:** `authors`. **Evidence:** [PDF p. 5](../raw/ondov2019face.md#p005-b020) (passage)
- Results are titers from a staircase under brief fixed exposures (1.5 s or 3 s) with trial-by-trial feedback, not accuracy or speed at fixed difficulty. Animation here morphs between two datasets; it is not a sampled-outcome (HOP) display, and no uncertainty was shown. Analysed N per experiment is not stated, and the planned-comparison df for Exp. 2 (t(45)) does not match 50 - 2 exclusions. Trial counts per arrangement differ between the procedure (20; 30 for donuts) and Appendix A (20 MAXDELTA; 30 CORRELATION). **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 4](../raw/ondov2019face.md#p004-b003) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b005) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b006) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)
- The archived PDF is the author's accepted version ('Accepted to IEEE InfoVis 2018'), not the final TVCG 25(1) layout; page numbers and wording may differ from the published article. The two-column extraction is heavily interleaved: statistics are split across many short blocks (p005-b014 to p005-b027, p006-b002 to p006-b011), and p008-b002 mixes the case-study results with Appendix A. Check the PDF when quoting. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 1](../raw/ondov2019face.md#p001-b001) (passage); [PDF p. 5](../raw/ondov2019face.md#p005-b014) (passage); [PDF p. 6](../raw/ondov2019face.md#p006-b001) (passage); [PDF p. 8](../raw/ondov2019face.md#p008-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
