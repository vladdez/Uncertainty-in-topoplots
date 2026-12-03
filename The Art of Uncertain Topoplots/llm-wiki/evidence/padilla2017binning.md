---
id: "padilla2017binning"
title: "Evaluating the Impact of Binning 2D Scalar Fields"
source_type: "controlled crowdsourced experiment"
topics: ["binning", "speed-accuracy tradeoff", "scalar fields"]
---

# Research evidence: Evaluating the Impact of Binning 2D Scalar Fields

[Concise summary](../summaries/padilla2017binning.md) · [Paper index](../index/padilla2017binning.md) · [Full extracted text](../raw/padilla2017binning.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** controlled crowdsourced experiment  
**Evidence topics:** `binning`, `speed-accuracy tradeoff`, `scalar fields`

## Research question

- When does binning a continuous 2D scalar field improve or harm speed, accuracy, and confidence across geospatial tasks? **Evidence:** [PDF p. 1](../raw/padilla2017binning.md#p001-b004) (passage); [PDF p. 3](../raw/padilla2017binning.md#p003-b003) (passage)

## Contributions

- Tests the expressiveness principle against five grayscale encoding conditions and twelve tasks ranging from lookup to multistep spatial judgments. **Evidence:** [PDF p. 1](../raw/padilla2017binning.md#p001-b003) (passage); [PDF p. 3](../raw/padilla2017binning.md#p003-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Between-participant Amazon Mechanical Turk experiment with task as a within-participant factor. Not an uncertainty visualization: the encodings differ only in quantization of a single value field. Each participant saw one static greyscale topographic map (DEM) per task in their condition; interaction was deliberately excluded; region tasks used red-outlined boxes overlaid on the map. Preceded by a pilot study with six tasks. |
| Sample | 499 U.S. master-class workers: continuous n=101; 10 m n=100; 20 m n=99; 30 m n=99; 40 m n=100. The total 499 is the sum of the group sizes (no total is stated). Described as the general public; age, gender, domain expertise, compensation and exclusions: Not reported in the main text. Participants were screened for a basic understanding of computing an average. Screen size: mean 1600 x 900, median 1280 x 1024, mode 1366 x 768 (paper's unit 'cm'). |
| Conditions | One perceptually linear continuous grayscale encoding and four approximately perceptually linear binned encodings; each participant completed 12 randomized tasks. Continuous: elevation mapped to CIELAB L* (a* = b* = 0) over [0,100]. Binned: bin widths of Delta E*ab = 2.3, 4.6, 6.9 and 9.2 (about 1-4 JND), named 10, 20, 30 and 40 m because the legend was scaled so that Delta E*ab 2.3 = 10 m (legend range 75-510 m); lowest bins were irregular, so low elevations were not queried; no simultaneous-contrast correction. Tasks: (1) Highest Point; (2) Highest Point in Region; (3) Locate 275 m; (4) Compare Heights; (5) Rank Heights; (6) Steepest; (7) Lookup (lowest/highest elevation adjacent to the clicked point); (8) Steepness Compare; (9) Steepness Rank; (10) Average Height; (11) Average Height Comparison; (12) Steepest at 355 m. |
| Measurements | Task accuracy, completion time, 1–7 confidence ratings, and display checks. Click error as CIELAB L distance (tasks 1-3); reported adjacent-elevation error (task 7); correct/incorrect (tasks 4, 8, 11); rankings (5, 9); average-elevation error (10); click distributions described qualitatively (6, 12); time per task; 1-7 confidence after each task. |
| Analysis | Task-specific ANOVAs, logistic/ordinal regressions, planned contrasts, and Tukey HSD corrections. Outliers > 2 SD above the mean removed per task (about 1.4-7.8% of trials). One-way between-subjects ANOVAs (error, time, confidence) with Tukey HSD; binomial logistic regression (tasks 4, 8), ordinal logistic regression (5, 9), logistic mixed model (11); contrast continuous vs binned where post hoc tests were not significant; display parameters controlled. Tasks 6 and 12 not tested inferentially. |
| Evidence | [PDF p. 3](../raw/padilla2017binning.md#p003-b003) (passage); [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage); [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage); [PDF p. 4](../raw/padilla2017binning.md#p004-b002) (passage); [PDF p. 5](../raw/padilla2017binning.md#p005-b009) (passage); [PDF p. 6](../raw/padilla2017binning.md#p006-b010) (passage); [PDF p. 7](../raw/padilla2017binning.md#p007-b006) (passage) |

## Claim-level evidence

<a id="claim-padilla-speed-accuracy"></a>

### padilla-speed-accuracy

**Type:** `empirical_finding`  
**Claim:** Continuous encodings were generally faster but never clearly more accurate; binned encodings were more accurate for some tasks.  
**Quantitative detail:** Five conditions; N=499; 12 tasks.  
**Evidence:** [PDF p. 1](../raw/padilla2017binning.md#p001-b004) (passage); [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage)
<a id="claim-padilla-highest-point"></a>

### padilla-highest-point

**Type:** `empirical_finding`  
**Claim:** For the highest-point task, the coarsest 40 m binning reduced error relative to the continuous display.  
**Quantitative detail:** Mean CIELAB error 3.25 (SD 3.06) versus 4.93 (SD 4.55), p<.05.  
**Evidence:** [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage)
<a id="claim-padilla-task-guidance"></a>

### padilla-task-guidance

**Type:** `author_interpretation`  
**Claim:** The authors recommend choosing binning when accuracy is primary and continuous encoding when speed is primary, while treating this as task- and domain-dependent guidance.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 9](../raw/padilla2017binning.md#p009-b003) (passage)
<a id="claim-padilla-highest-in-region"></a>

### padilla-highest-in-region

**Type:** `empirical_finding`  
**Claim:** Highest Point in Region: binning had a significant effect on click error, but the only post hoc difference was 20 m binning more accurate than 30 m; the continuous encoding did not differ from the binned ones.  
**Quantitative detail:** F(4, 472) = 2.744, p = .028, eta_p^2 = .023; 20 m M = 2.10 (SD 2.04) vs 30 m M = 2.86 (SD 1.89), p < .05; 3.8% outliers removed.  
**Evidence:** [PDF p. 5](../raw/padilla2017binning.md#p005-b009) (passage)
<a id="claim-padilla-locate-275"></a>

### padilla-locate-275

**Type:** `empirical_finding`  
**Claim:** Locate 275 m: binning had a significant effect on click error; 40 m binning was more accurate than 30 m; no reported difference involving the continuous encoding.  
**Quantitative detail:** F(4, 491) = 2.763, p = .027, eta_p^2 = .021; 40 m M = 18.77 (SD 12.46) vs 30 m M = 24.12 (SD 12.87), p < .05.  
**Evidence:** [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage)
<a id="claim-padilla-compare-rank-heights-null"></a>

### padilla-compare-rank-heights-null

**Type:** `empirical_finding`  
**Claim:** Compare Heights and Rank Heights: no significant effect of binning on accuracy.  
**Quantitative detail:** Compare Heights: chi2(7) = 7.189, p = .40; 73% correct overall. Rank Heights: chi2(9) = 10.63, p = .30; 35% ranked B highest, 52% A second, 35% C lowest (poor overall performance).  
**Evidence:** [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage)
<a id="claim-padilla-steepness-tasks"></a>

### padilla-steepness-tasks

**Type:** `empirical_finding`  
**Claim:** Steepness tasks did not show a binning effect: in Steepest, most clicks fell near a peak rather than at the steepest point (descriptive only); Steepness Compare and Steepness Rank showed no significant effect of binning, with most participants choosing the wrong area.  
**Quantitative detail:** Steepest: no inferential test; steepest gradient 44.33 in Area A, most clicks in Area B. Steepness Compare: chi2(7) = 1.35, p = .98; 62% chose the wrong Area B. Steepness Rank: model chi2(9) = 137.79, 'p < .00', but binning did not affect rankings (region and ranking order did).  
**Evidence:** [PDF p. 5](../raw/padilla2017binning.md#p005-b010) (passage); [PDF p. 6](../raw/padilla2017binning.md#p006-b010) (passage)
<a id="claim-padilla-lookup"></a>

### padilla-lookup

**Type:** `empirical_finding`  
**Claim:** Lookup: the continuous encoding was least accurate for reporting the lowest adjacent elevation (worse than 30 m and 40 m binning); for the highest adjacent elevation the omnibus effect was significant but no pairwise difference survived, while a planned contrast showed continuous less accurate than binned.  
**Quantitative detail:** Lowest: F(4, 451) = 4.418, p = .001, eta_p^2 = .057; continuous M = 134.91 (SD 105.20) vs 30 m M = 94.33 (SD 87.21) and 40 m M = 86.20 (SD 82.88), p < .05; 7.8% outliers. Highest: F(4, 479) = 2.602, p = .03, eta_p^2 = .044; contrast continuous M = 128.60 (SD 100.90) vs binned M = 107.36 (SD 97.16), F(1, 490) = 7.79, p = .005.  
**Evidence:** [PDF p. 6](../raw/padilla2017binning.md#p006-b010) (passage)
<a id="claim-padilla-average-height"></a>

### padilla-average-height

**Type:** `empirical_finding`  
**Claim:** Average Height: no effect of binning on accuracy, with large errors in all conditions; Average Height Comparison: 40 m binning was least accurate.  
**Quantitative detail:** Average Height: F(4, 474) = 1.241, p = .293; error M = 101.105 (SD 47.44); 3.4% outliers. Comparison: correct 63% (40 m) vs 82% (10 m), 79% (20 m), 87% (30 m), 86% (continuous); chi2(7) = 22.80, p = .001.  
**Evidence:** [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage)
<a id="claim-padilla-steepest-355"></a>

### padilla-steepest-355

**Type:** `empirical_finding`  
**Claim:** Steepest at 355 m (combination task): most clicks fell at elevations well below 355 m; responses were too widely spread to assess binning differences (descriptive only).  
**Quantitative detail:** No inferential test reported.  
**Evidence:** [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage)
<a id="claim-padilla-time"></a>

### padilla-time

**Type:** `empirical_finding`  
**Claim:** Completion time differed by binning in 8 of 12 tasks, with the continuous encoding consistently faster than some binnings; Steepness Compare, Steepness Rank and Steepest at 355 m showed no significant time difference.  
**Quantitative detail:** Task 1 contrast: continuous 10.90 s (SD 5.75) vs binned 13.95 s (SD 10.54), F = 7.79, p = .005. E.g. task 2: continuous 11.99 s, 40 m 16.87 s, F = 7.679, p < .001. Non-significant: tasks 8 (p = .213), 9 (p = .201), 12 (p = .09). Task 7 not in Table 1.  
**Evidence:** [PDF p. 7](../raw/padilla2017binning.md#p007-b006) (passage); [Table 1, PDF p. 8](../raw/padilla2017binning.md#p008-b002) (table)
<a id="claim-padilla-confidence"></a>

### padilla-confidence

**Type:** `empirical_finding`  
**Claim:** Confidence (1-7) differed by binning in four tasks with no consistent direction; the other tasks showed no significant difference.  
**Quantitative detail:** Significant: tasks 3 (F = 5.91), 4 (F = 7.05), 8 (F = 2.77, p = .02), 11 (F = 3.59, p = .006); e.g. task 4 continuous 4.99 vs 40 m 3.98. Other eight tasks p = .06-.88.  
**Evidence:** [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage); [Table 2, PDF p. 9](../raw/padilla2017binning.md#p009-b002) (table)
<a id="claim-padilla-mechanisms"></a>

### padilla-mechanisms

**Type:** `author_interpretation`  
**Claim:** The authors attribute the 40 m advantage in Highest Point to a pop-out effect, the continuous encoding's poor Lookup accuracy to difficulty reading values on a continuous legend, poor steepness performance to assumptions linking peaks and slopes plus the high spatial frequency of the gradient, and the speed-accuracy trade-off to fast versus deliberative processing.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage); [PDF p. 8](../raw/padilla2017binning.md#p008-b012) (passage)


## Conclusions

- Strict expressiveness is not always optimal; discretization can improve some judgments at a cost in speed, and confidence showed no consistent pattern. **Evidence:** [PDF p. 8](../raw/padilla2017binning.md#p008-b012) (passage); [PDF p. 9](../raw/padilla2017binning.md#p009-b003) (passage)

## Limitations

- The study used grayscale elevation stimuli, online displays, and specific tasks; palette, domain, spatial working memory, and multistep demands may change the tradeoff. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/padilla2017binning.md#p006-b010) (passage); [PDF p. 9](../raw/padilla2017binning.md#p009-b003) (passage)
- Authors also note: no correction for simultaneous contrast; ranking tasks may be confounded by spatial working memory; strategies in multistep tasks cannot be separated from binning effects; the Sobel gradient used for steepness had high spatial frequency and smoothing choices are open; no optimized binning, legend-label effects or very coarse bins were tested; confidence ratings were not a sensitive measure. **Provenance:** `authors`. **Evidence:** [PDF p. 3](../raw/padilla2017binning.md#p003-b003) (passage); [PDF p. 7](../raw/padilla2017binning.md#p007-b005) (passage); [PDF p. 9](../raw/padilla2017binning.md#p009-b003) (passage)
- Not an uncertainty-visualization study (value-only greyscale encodings); participants were MTurk workers without reported demographics or domain expertise; the total N of 499 is a sum of group sizes. Table 1 gives F = 7.679 for both tasks 2 and 3, possibly a typo. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 3](../raw/padilla2017binning.md#p003-b003) (passage); [PDF p. 8](../raw/padilla2017binning.md#p008-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
