---
id: "gebauer2019uni"
title: "Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles"
source_type: "visualization technique paper with two within-subject user experiments (uni-modal and multi-modal ensemble uncertainty in 2D scalar fields)"
topics: ["scalar fields", "joint value-uncertainty display", "animated uncertainty", "animation versus static displays", "uncertainty encoding comparison", "task dependence", "perceptual evaluation"]
---

# Research evidence: Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles

[Concise summary](../summaries/gebauer2019uni.md) · [Paper index](../index/gebauer2019uni.md) · [Full extracted text](../raw/gebauer2019uni.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** visualization technique paper with two within-subject user experiments (uni-modal and multi-modal ensemble uncertainty in 2D scalar fields)  
**Evidence topics:** `scalar fields`, `joint value-uncertainty display`, `animated uncertainty`, `animation versus static displays`, `uncertainty encoding comparison`, `task dependence`, `perceptual evaluation`

## Research question

- How do circular 2D glyphs compare with colored heightfields for reading the mean and standard deviation of a 2D scalar-field ensemble, and how do multi-modal extensions of both (an animated heightfield and two glyph designs) compare in error, completion time and confidence? **Evidence:** [PDF p. 1](../raw/gebauer2019uni.md#p001-b005) (passage); [PDF p. 1](../raw/gebauer2019uni.md#p001-b007) (passage); [PDF p. 2](../raw/gebauer2019uni.md#p002-b002) (passage)

## Contributions

- Re-implements the colored heightfield of Sanyal et al. (2009) and the circular 2D glyphs of Ristovski et al. (2019) and compares them in a user study; extends both to multi-modal distributions fitted by a Gaussian mixture model (animated heightfield; pie-chart glyph; isotropic concentric-ring glyph) and compares the three in a second user study. **Evidence:** [PDF p. 1](../raw/gebauer2019uni.md#p001-b005) (passage); [PDF p. 1](../raw/gebauer2019uni.md#p001-b007) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Two within-subject experiments with the same participants, data sets, set-up and protocol. Experiment 1 (uni-modal): two displays, order counterbalanced; no task performed on the same data twice. Six tasks: (1/2) localize the largest mean/standard deviation, (3/4) read mean/standard deviation at a selected position, (5/6) choose the larger mean/standard deviation of two selected positions. Experiment 2 (multi-modal): three displays; tasks adjusted to modes: (7/8) localize the smallest/largest mean among all modes in a region of interest, (9/10/11) read all means/largest mode/standard deviation of first and last mode at a selected position, (12) choose the largest mean among all modes of two selected positions. Participants could familiarize themselves with the visualizations and tasks and ask questions; they were told errors and times were recorded and that correctness was the primary goal. Number of trials per task: not reported. |
| Sample | 15 participants (4 female; age 22-26 with 2 outliers at age 57; normal or corrected vision), with no experience in uncertainty or ensemble visualization; 7 had experience navigating 2D/3D environments. Recruitment, occupation and compensation: not reported. The same 15 did both experiments. |
| Conditions | Data: two climate simulation data sets; multiple time steps of a climate simulation ensemble with n = 10 runs; land shown white (no data). Uni-modal: (a) colored heightfield after Sanyal et al., mean as height and standard deviation as color (color map following Kovesi), needing multiple views because of occlusion and depth perception (Figure 1); (b) circular 2D glyphs after Ristovski et al., inner circle mean minus SD, ring mean, outside mean plus SD, in a perceptually uniform color map; zoomed out the colors mix into the mean color, zoomed in the glyphs become visible (Figure 2). Scales for height and a color legend were provided. Multi-modal (Gaussian mixture per location, expectation maximization, number of modes chosen by AIC): (a) animated colored heightfield cycling through modes, each shown for its weight times the cycle duration, no animation where one mode; (b) pie-chart glyph, slices sized by mode weight, each filled with that mode's mean minus SD, mean and mean plus SD colors; (c) isotropic glyph with concentric rings of mode means, ring width proportional to weight, center mean minus SD of the first mode and outside mean plus SD of the last mode, so not all modes' SDs are shown (Figure 3). Juxtaposed heightfields and transparent overlaid heightfields were considered and rejected for the multi-modal case; no juxtaposed condition was tested. |
| Measurements | Task completion error: absolute difference between correct and chosen mean or standard deviation (tasks 1-4) or binary correctness (tasks 5-6); error definitions for tasks 7-12 not stated separately. Task completion time. Confidence in the reported results on a 5-step Likert scale, in a questionnaire after the tasks; analysed as an average over all tasks. |
| Analysis | Shapiro-Wilk normality test; one-way ANOVA if normal, otherwise Wilcoxon signed rank test, alpha 0.05 (experiment 1). Experiment 2: Friedman test when not normal, Bonferroni-Dunn post hoc test when significant. Which test was used for each outcome, test statistics, means, spreads and effect sizes: not reported. No correction across tasks reported. |
| Evidence | [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 2](../raw/gebauer2019uni.md#p002-b004) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b002) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b004) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b005) (passage) |

## Claim-level evidence

<a id="claim-gebauer-uni-modal-displays"></a>

### gebauer-uni-modal-displays

**Type:** `descriptive_documentation`  
**Claim:** The uni-modal experiment compared two displays that both show mean and standard deviation in one view. The colored heightfield encodes the mean as height and the standard deviation as color and needs several views because of occlusion and depth perception. The circular 2D glyph encodes mean minus SD, mean and mean plus SD as inner circle, ring and outside in one color map; zoomed out the colors blend into the mean, zoomed in the glyphs become visible.  
**Quantitative detail:** Glyph examples shown for mean 0.75 and 0.25 with SD 0, 0.1 and 0.2.  
**Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 2](../raw/gebauer2019uni.md#p002-b004) (passage); [PDF p. 2](../raw/gebauer2019uni.md#p002-b002) (passage); [Figure 1, PDF p. 3](../raw/gebauer2019uni.md#p003-b002) (figure); [Figure 2, PDF p. 3](../raw/gebauer2019uni.md#p003-b003) (figure)
<a id="claim-gebauer-design-and-sample"></a>

### gebauer-design-and-sample

**Type:** `descriptive_documentation`  
**Claim:** Fifteen participants with no uncertainty or ensemble visualization experience did all six tasks on both displays in a within-subject design with counterbalanced display order. Data were climate simulation ensembles of 10 runs. Error was the absolute difference from the correct value (tasks 1-4) or binary correctness (tasks 5-6); time and 5-step Likert confidence were also recorded.  
**Quantitative detail:** N = 15 (4 female; age 22-26, 2 aged 57); 7 with 2D/3D navigation experience. 6 tasks x 2 displays. Trials per task not reported.  
**Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage)
<a id="claim-gebauer-hypotheses"></a>

### gebauer-hypotheses

**Type:** `descriptive_documentation`  
**Claim:** For the uni-modal case the authors hypothesized that means would be read more precisely from heights than from colors, that standard-deviation errors would not differ, and that the heightfield's interactions would take more time and lower confidence. For the multi-modal case they hypothesized that animation would raise errors and time and lower confidence, and that the two glyph designs would not differ.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b005) (passage)
<a id="claim-gebauer-uni-mean-errors"></a>

### gebauer-uni-mean-errors

**Type:** `empirical_finding`  
**Claim:** For the mean tasks, errors did not differ significantly between heightfield and glyphs for localizing the largest mean or reading the mean at a position. Only for choosing the larger of two means was the heightfield error significantly lower. The authors note that the hypothesis that heights are easier to read than colors was otherwise not supported.  
**Quantitative detail:** Task 1 p = 0.76; task 3 p = 0.40; task 5 p = 0.0016 (heightfield lower). Error means, test statistics and effect sizes not reported.  
**Evidence:** [PDF p. 3](../raw/gebauer2019uni.md#p003-b005) (passage)
<a id="claim-gebauer-uni-sd-errors"></a>

### gebauer-uni-sd-errors

**Type:** `empirical_finding`  
**Claim:** For all three standard-deviation tasks, errors were significantly higher with the 2D glyphs than with the colored heightfield, so the authors reject their hypothesis that both would perform equally for standard deviation.  
**Quantitative detail:** Task 2 (localize largest SD) p = 0.019; task 4 (read SD) p = 0.000005; task 6 (compare SDs) p = 0.0016. Error means and effect sizes not reported.  
**Evidence:** [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage)
<a id="claim-gebauer-uni-confidence-time"></a>

### gebauer-uni-confidence-time

**Type:** `empirical_finding`  
**Claim:** Averaged over all tasks, confidence was significantly higher with the 2D glyphs than with the heightfield. Task completion time did not differ significantly, contrary to the hypothesis that the heightfield would take longer.  
**Quantitative detail:** Confidence p = 0.009; time p = 0.71. Mean ratings and times not reported.  
**Evidence:** [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage)
<a id="claim-gebauer-glyph-sd-implicit"></a>

### gebauer-glyph-sd-implicit

**Type:** `author_interpretation`  
**Claim:** The authors attribute the higher glyph errors for standard deviation to the glyph not encoding SD explicitly: SD must be estimated as the difference between two colors, which they consider much harder than reading one color. In the conclusion they call this something that 'can be considered a task formulation issue'. They attribute lower heightfield confidence to the necessary interactions, and the absence of a time difference to zooming and color-difference estimation taking extra time with the glyphs.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage)
<a id="claim-gebauer-multi-modal-displays"></a>

### gebauer-multi-modal-displays

**Type:** `descriptive_documentation`  
**Claim:** For multi-modal distributions (Gaussian mixture per location), the heightfield was animated, showing each mode for a time proportional to its weight. Two glyphs were designed: a pie-chart glyph whose slices are sized by mode weight and colored by each mode's mean minus SD, mean and mean plus SD, and an isotropic glyph of concentric rings colored by the mode means, which does not show every mode's SD. Juxtaposed heightfields were rejected because corresponding locations are hard to find, and transparent overlaid heightfields because blended colors could not be read.  
**Quantitative detail:** Number of modes chosen per location by AIC; examples shown for k = 2.  
**Evidence:** [Figure 3, PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (figure); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b009) (passage)
<a id="claim-gebauer-multi-modal-results"></a>

### gebauer-multi-modal-results

**Type:** `empirical_finding`  
**Claim:** With the same participants, errors for the animated heightfield, pie-chart glyph and ring glyph were approximately equal on all six multi-modal tasks, with no significant difference. Average confidence and average completion time differed strongly in favor of the glyphs. Post hoc, the animated heightfield differed significantly from each glyph design, while the two glyph designs did not differ.  
**Quantitative detail:** Errors: p between 0.19 and 0.95. Confidence p = 0.00000003; time p = 0.00002. Post hoc p-values, means and effect sizes not reported.  
**Evidence:** [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b005) (passage)
<a id="claim-gebauer-juxtaposition-argument"></a>

### gebauer-juxtaposition-argument

**Type:** `theoretical_argument`  
**Claim:** The authors argue that juxtaposed views make it difficult to investigate corresponding locations in both views, citing this as an issue with the juxtaposed mean and SD maps that Ristovski et al. compared against, and as the reason for rejecting juxtaposed heightfields for multi-modal data. This argument is not tested in this paper.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/gebauer2019uni.md#p001-b007) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage)
<a id="claim-gebauer-conclusion-generally-equal"></a>

### gebauer-conclusion-generally-equal

**Type:** `author_interpretation`  
**Claim:** The authors conclude that heightfields and glyphs perform generally equal for uni-modal data, with the glyph disadvantaged for standard deviation and the heightfield giving lower confidence and, as they state, higher completion times. For multi-modal data the animated heightfield gave even lower confidence and higher times without an error difference, and the choice between the two glyphs depends on whether isotropy or showing all standard deviations matters more.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage)


## Conclusions

- The authors conclude that heightfields and 2D glyphs perform generally equal for uni-modal ensemble uncertainty, with glyphs weaker for standard deviation (which they partly call a task formulation issue) and heightfields lowering confidence; for multi-modal data the glyphs match the animated heightfield in error and are faster and give higher confidence, and the choice between pie-chart and ring glyphs depends on the application. **Evidence:** [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage)

## Limitations

- The authors chose a within-subject design because of the relatively low number of participants. They note that the heightfield needs several views because of occlusion and depth perception, that the uni-modal glyph does not encode standard deviation explicitly, and that the isotropic multi-modal glyph does not show the standard deviations of all modes. **Provenance:** `authors`. **Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage)
- Small sample (N = 15) who did both experiments, so experience from the first may carry into the second; order effects across experiments are not discussed. No means, spreads, effect sizes, test statistics, trial counts or per-outcome test choice are reported, only p-values; the six uni-modal error tests are not corrected for multiplicity, and a 'one-way ANOVA' is named for paired data without saying whether repeated measures were modelled. Task 5 and task 6 are both reported with p = 0.0016. Confidence and time are averaged over tasks. Tasks 9-11 are described only briefly. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b004) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b005) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b005) (passage)
- Both uni-modal displays show mean and SD in a single view; no juxtaposed condition was tested, so the paper gives no evidence on juxtaposition. The heightfield differs from the glyphs in the channel for the mean (height vs color), in needing 3D interaction and in SD being read directly as a color rather than as a color difference, so encoding and interaction are confounded. The conclusion that the uni-modal displays perform 'generally equal' sits uneasily with four of six error tests favouring the heightfield, and it states higher heightfield completion times although the reported time difference was not significant (p = 0.71). Climate ensemble data only; participants without uncertainty-visualization experience, occupation not reported. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b005) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b003) (passage)
- The raw extraction interleaves the two-column layout on PDF pages 1-4: the uni-modal Results paragraphs (p003-b005, p003-b006) are mixed line by line with Section 5 text, the Gaussian mixture formula is split across p003-b006 to p003-b008, and p004-b002 mixes the animated-heightfield text with the Figure 3 caption, task 12 and the multi-modal results. The mean and SD formulas in p002-b003 are garbled. The text was checked against rendered PDF pages 3-4 and matches. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 2](../raw/gebauer2019uni.md#p002-b003) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b005) (passage); [PDF p. 3](../raw/gebauer2019uni.md#p003-b006) (passage); [PDF p. 4](../raw/gebauer2019uni.md#p004-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
