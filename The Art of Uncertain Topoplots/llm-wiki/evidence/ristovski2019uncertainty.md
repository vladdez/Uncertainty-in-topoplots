---
id: "ristovski2019uncertainty"
title: "Uncertainty-aware visual analysis of radiofrequency ablation simulations"
source_type: "visualization system paper with a controlled within-subjects user study, a task with simulation experts, and an informal session with medical experts"
topics: ["juxtaposition versus superposition", "separate versus combined display", "joint value-uncertainty display", "medical imaging uncertainty", "scalar fields", "simulation", "expertise", "preference", "task dependence", "linked views"]
---

# Research evidence: Uncertainty-aware visual analysis of radiofrequency ablation simulations

[Concise summary](../summaries/ristovski2019uncertainty.md) · [Paper index](../index/ristovski2019uncertainty.md) · [Full extracted text](../raw/ristovski2019uncertainty.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** visualization system paper with a controlled within-subjects user study, a task with simulation experts, and an informal session with medical experts  
**Evidence topics:** `juxtaposition versus superposition`, `separate versus combined display`, `joint value-uncertainty display`, `medical imaging uncertainty`, `scalar fields`, `simulation`, `expertise`, `preference`, `task dependence`, `linked views`

## Research question

- Do ring glyphs that show the mean and standard deviation of per-voxel ablation probability in one perceptually uniform colour map convey the most likely outcome and its uncertainty better than single simulation runs, per-voxel distribution plots, or two separate (juxtaposed) mean and SD images? The authors hoped for no loss on the probability task (T1) and gains on the uncertainty tasks (T2, T3). **Evidence:** [PDF p. 2](../raw/ristovski2019uncertainty.md#p002-b003) (passage); [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage)

## Contributions

- Derives per-voxel ablation probability distributions from a stochastic RF ablation simulation (C1), designs perceptually uniform ring glyphs with detail on demand that show the ablation mean and variation (C2), and provides an interactive tool for analysing the effect of simulation parameters (C3). The glyphs are evaluated against three alternatives in a controlled user study. **Evidence:** [PDF p. 2](../raw/ristovski2019uncertainty.md#p002-b003) (passage); [PDF p. 4](../raw/ristovski2019uncertainty.md#p004-b002) (passage); [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b019) (passage); [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Controlled within-subjects study: every participant did each task with each of four designs, each design on a different data set 'to avoid a learning effect'. Training on a sample data set first. Order of designs and assignment of data sets to designs: not reported. Tasks: T1 click any 5 voxels so that ablation probability increases; T2 click any 5 voxels so that uncertainty increases; T3 give exact ablation probability and uncertainty for 3 voxels with and 3 voxels without the glyphs; T4 (simulation experts only, same session) sort three parameters by their effect on the output for one voxel with and one without the parameter visualization. A third investigation was an informal workshop with medical experts. |
| Sample | Controlled study: 12 participants with a computer science or mathematics background (3 female, 9 male, 20-35 years, no colour vision deficiency); 4 simulation experts, 8 without such expertise. T4: the 4 simulation experts. Informal session: 4 medical experts (3 male, 1 female; physician to chief physician, 2-11 years in the field; oncology, interventional radiology, diagnostic radiology, clinical cardiology; Germany, Italy, UK). |
| Conditions | Data: per-voxel ablation probability mean and SD on axis-aligned 2D slices of a 3D RF ablation simulation of a liver (97 x 97 x 97 voxel cube). Designs: (1) ring glyphs: per voxel, inner circle coloured by mean minus SD, ring by mean, outside by mean plus SD, perceptually uniform CIELAB red-yellow-green map with increasing luminance; (2) single runs: no aggregated uncertainty, users change control parameters and compare individual simulation outcomes ('common practice'); (3) per-voxel probability distribution plots (Fig. 1 right), with zoom; (4) mean and SD split into two separate images (Fig. 11b, shown side by side); the text says users had to switch between them. The colour map of the SD image is not described in the text. The authors had decided against designs 3 and 4 before the study (plots do not scale; relating two plots is more demanding). |
| Measurements | Task error: for numbers, difference from ground truth in percent; for orders, normalized Kendall tau distance (pairwise disagreements divided by the maximum). Completion time. Confidence on a 5-step Likert scale. Ranking of the four designs by preference, and informal feedback. Medical experts: short questionnaire (intuitiveness, glyph effectiveness, simplicity of interaction, desirability for clinical use) and comments; answers reported only as a narrative. |
| Analysis | Pairwise comparisons of the glyphs with each alternative only (no omnibus test). Shapiro-Wilk test for normality; if non-normal, 'the Friedman test on two related samples'; if normal, Student's t-test for related samples; alpha 0.05. No correction for multiple comparisons is reported. Comparisons among the alternatives were not tested. Means are reported only for some comparisons; box plots and p-values for each comparison are in a supplementary appendix (not archived). Simulation experts and non-experts were compared for T1-T3 (test not specified). |
| Evidence | [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (passage); [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b003) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 7](../raw/ristovski2019uncertainty.md#p007-b007) (passage) |

## Claim-level evidence

<a id="claim-ristovski-ring-glyph-design"></a>

### ristovski-ring-glyph-design

**Type:** `descriptive_documentation`  
**Claim:** Each voxel of a slice is drawn as an isotropic glyph of two concentric circles. The inner circle shows the colour for mean minus SD, the ring the colour for the mean, and the area outside the ring the colour for mean plus SD of the ablation probability. All three use one colour map interpolated in CIELAB from red (probability 0) through yellow to green (probability 1) with increasing luminance. When zoomed out, the colours mix and the glyph is perceived as the mean colour; when zoomed in, the SD shows as colour differences within the glyph.  
**Quantitative detail:** Endpoints R = (55, 75, 67) and G = (90, -67, 85) in CIELAB. Fig. 3 shows glyphs for SD 0, 0.1 and 0.2.  
**Evidence:** [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b017) (passage); [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b019) (passage); [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b011) (passage); [Fig. 3, PDF p. 6](../raw/ristovski2019uncertainty.md#p006-b002) (figure)
<a id="claim-ristovski-one-glyph-over-two-views"></a>

### ristovski-one-glyph-over-two-views

**Type:** `author_interpretation`  
**Claim:** The authors chose to map mean and SD to one glyph rather than to two views of a slice, because switching between two views 'seems cumbersome and distracting'. They state they validate this choice by comparing with two colour-coded views (mean and SD) in the evaluation. Medical experts interviewed beforehand agreed that excessive interaction is not desired and that still images should convey all relevant information.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b009) (passage); [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b010) (passage); [PDF p. 2](../raw/ristovski2019uncertainty.md#p002-b003) (passage)
<a id="claim-ristovski-four-designs-tested"></a>

### ristovski-four-designs-tested

**Type:** `descriptive_documentation`  
**Claim:** The controlled study compared the glyphs with three alternatives: single simulation runs explored by changing control parameters (described as common practice), per-voxel probability distribution plots, and the mean and SD split into two separate images. Fig. 11 shows the glyphs and the two images side by side. The authors had decided against the plots (do not scale) and the two images (relating two plots is more demanding) before the study.  
**Quantitative detail:** 4 designs, each used by all 12 participants on a different data set.  
**Evidence:** [Fig. 11, PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (figure); [Fig. 1, PDF p. 2](../raw/ristovski2019uncertainty.md#p002-b002) (figure); [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b003) (passage)
<a id="claim-ristovski-sample-and-measures"></a>

### ristovski-sample-and-measures

**Type:** `descriptive_documentation`  
**Claim:** Twelve participants with a computer science or mathematics background took part; four were simulation experts and eight had no such expertise. Error was the percent difference from ground truth for numbers and the normalized Kendall tau distance for orders. Time and 5-step Likert confidence were also recorded, and participants ranked the four designs by preference.  
**Quantitative detail:** N = 12 (3 female, 9 male, 20-35 years, no colour vision deficiency); 4 simulation experts.  
**Evidence:** [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b003) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage)
<a id="claim-ristovski-pairwise-tests"></a>

### ristovski-pairwise-tests

**Type:** `methodological_claim`  
**Claim:** Each alternative was compared only with the glyphs. Normality was checked with Shapiro-Wilk; non-normal data were tested with 'the Friedman test on two related samples' and normal data with a paired t-test, at alpha 0.05. The authors say an ANOVA-type test for more than two conditions was not wanted. No multiple-comparison correction is reported. Box plots and p-values for each comparison are given in a supplementary appendix.  
**Quantitative detail:** Alpha 0.05; number of tests per task: up to 3 designs x 3 measures.  
**Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b002) (passage)
<a id="claim-ristovski-t1-probability-order"></a>

### ristovski-t1-probability-order

**Type:** `empirical_finding`  
**Claim:** Task T1 (click 5 voxels in order of increasing ablation probability) was answered correctly by all participants. Against single runs, glyph confidence was slightly lower and time slightly longer, both not significant. Against the two separate images there was no statistical difference. Against distribution plots, glyphs took significantly less time.  
**Quantitative detail:** Glyphs vs single runs: confidence 4.6 vs 5, time 19.75 vs 14.6 s, n.s. (p not reported). Glyphs vs separate images: no significant difference (values not reported). Glyphs vs plots: time p = 0.0001 (means not reported).  
**Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage)
<a id="claim-ristovski-t2-uncertainty-order"></a>

### ristovski-t2-uncertainty-order

**Type:** `empirical_finding`  
**Claim:** In Task T2 (click 5 voxels in order of increasing uncertainty), glyphs beat single runs on error, time and confidence; some users gave up or clicked randomly with single runs. Against distribution plots, glyphs were faster, with no significant difference in error or confidence. Against the two separate images, the separate images had significantly higher error; time and confidence for this pair are not reported.  
**Quantitative detail:** Glyphs vs single runs: time 29.1 vs 190.5 s (p = 0.0004), confidence 3.92 vs 1.54 (p = 0.0005), error p = 0.0005 (error values not reported; described as near-perfect vs very bad). Glyphs vs plots: time p = 0.01. Glyphs vs separate images: error p = 0.03.  
**Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage)
<a id="claim-ristovski-t3-reading-values"></a>

### ristovski-t3-reading-values

**Type:** `empirical_finding`  
**Claim:** In Task T3 (give exact probability and uncertainty for single voxels), glyphs had lower uncertainty error than single runs; the time difference was not significant. Distribution plots gave lower probability error than glyphs but higher uncertainty error, because participants grossly overestimated the SD from the plots; confidence and time did not differ. The two separate images gave more error than glyphs for both probability and uncertainty, and took longer.  
**Quantitative detail:** Glyphs vs single runs: uncertainty error p = 0.0006; a second error comparison p = 0.7 (the sentence names uncertainty, the summary says the probability error was not significant); time 41.53 vs 138.5 s, p = 0.07; confidence 'significantly better' (p not reported). Glyphs vs plots: probability error p = 0.0002 (favouring plots), uncertainty error p = 0.006 (favouring glyphs). Glyphs vs separate images: probability error p = 0.0004, uncertainty error p printed as 0, time p = 0.0002. Means for the separate-images condition not reported.  
**Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
<a id="claim-ristovski-juxtaposed-vs-glyph-by-task"></a>

### ristovski-juxtaposed-vs-glyph-by-task

**Type:** `empirical_finding`  
**Claim:** Comparing the two separate (juxtaposed) mean and SD images with the glyphs on one map: ordering by probability showed no difference; ordering by uncertainty had higher error with the separate images; reading exact probability and uncertainty values had higher error and longer time with the separate images. The authors attribute the longer time to users switching between two images. Every tested difference favoured the glyphs.  
**Quantitative detail:** T1: n.s. T2 error: p = 0.03. T3 probability error: p = 0.0004; T3 uncertainty error: p printed as 0; T3 time: p = 0.0002. N = 12, within-subjects. Effect sizes and condition means not reported.  
**Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [Fig. 11, PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (figure)
<a id="claim-ristovski-preference-points"></a>

### ristovski-preference-points

**Type:** `empirical_finding`  
**Claim:** When participants ranked the four designs by preference, the glyphs scored highest, ahead of the separate images, the distribution plots and manual parameter analysis. The authors describe the glyphs as 'by far above' the others; no test is reported.  
**Quantitative detail:** 46, 35, 27 and 12 points. Scoring rule not described (the totals sum to 120, which equals 12 participants x 10 points, consistent with 4-3-2-1 points per ranking).  
**Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
<a id="claim-ristovski-experts-vs-nonexperts"></a>

### ristovski-experts-vs-nonexperts

**Type:** `empirical_finding`  
**Claim:** The authors tested whether simulation experts and non-experts differed in performance on Tasks T1-T3 and report that this was never the case.  
**Quantitative detail:** 4 experts vs 8 non-experts; test and statistics not reported.  
**Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
<a id="claim-ristovski-t4-parameter-analysis"></a>

### ristovski-t4-parameter-analysis

**Type:** `empirical_finding`  
**Claim:** In Task T4, the four simulation experts sorted three parameters by their effect on one voxel. With the interactive parameter visualization they answered flawlessly; with manual parameter changes none answered completely correctly. Time was longer and confidence lower with manual changes. The authors note that significance testing with four participants may not be meaningful.  
**Quantitative detail:** Time 90.5 vs 201.5 (units not stated), p = 0.009; confidence 4.25 vs 2.125, p = 0.046; n = 4.  
**Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
<a id="claim-ristovski-informal-feedback"></a>

### ristovski-informal-feedback

**Type:** `empirical_finding`  
**Claim:** In informal feedback, the simulation experts praised the glyphs for subtlety and quick learning and liked the three-colour blending from far away and the added detail up close. In a separate workshop, four medical experts had never considered uncertainty in practice, all judged the system intuitive, liked the colour encoding and said they could immediately find regions of high uncertainty. One suggested that voxel-level detail may be unnecessary clinically and a more aggregated encoding may help.  
**Quantitative detail:** 4 simulation experts; 4 medical experts. Questionnaire answers not reported item by item.  
**Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b002) (passage)
<a id="claim-ristovski-authors-conclusion"></a>

### ristovski-authors-conclusion

**Type:** `author_interpretation`  
**Claim:** The authors conclude that the null hypothesis was confirmed for T1 for all alternatives, so the glyphs' added complexity did not hinder reading the most likely case, and rejected for T2 and T3, so the glyphs improve uncertainty analysis in error, time or confidence. They call the comparison with distribution plots in T3 a tie, and state that the glyph-based approach 'proved to be effective and intuitive'.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b003) (passage)


## Conclusions

- The authors conclude that their ring glyphs convey the most likely ablation outcome as well as the alternatives and convey uncertainty better (T2, T3), that simulation experts analyse parameters more efficiently and reliably with the interactive system than with individual deterministic runs, and that medical experts' feedback suggests the glyphs could be used clinically once simulations reach clinical routine. **Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b002) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b003) (passage)

## Limitations

- With only four simulation experts in T4, the authors say statistical significance 'is maybe not so meaningful'. Colours may change in print-outs. Future work should add segmentation and needle-position uncertainty and study probe placement; one medical expert questioned whether voxel-level detail is needed clinically. **Provenance:** `authors`. **Evidence:** [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 6](../raw/ristovski2019uncertainty.md#p006-b003) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b003) (passage); [PDF p. 12](../raw/ristovski2019uncertainty.md#p012-b002) (passage)
- Small sample (12, all with computer science or mathematics background) and pairwise tests of the glyphs against each alternative only, with no reported multiple-comparison correction; alternatives (e.g. distribution plots vs separate images) were not compared. Means are missing for many comparisons, including all separate-image results; the box plots and p-values are in a supplementary appendix that is not archived. Order of designs and data-set assignment are not reported. 'Friedman test on two related samples' is unusual wording for a paired nonparametric test. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b003) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage)
- As a layout comparison, the separate-images condition differs from the glyphs in both layout and encoding (two colour-coded images vs one map of per-voxel ring glyphs), and the colour map of the SD image is not described. Fig. 11 shows the images side by side, but the text says users had to switch between them, so whether both were visible at once is unclear. In T1 and T2 participants chose their own 5 voxels. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
- Internal inconsistencies: the summary says the T1 null hypothesis was confirmed 'for all alternatives', although T1 glyphs vs plots differed in time (p = 0.0001) and H012 was rejected. In T3 vs single runs, two consecutive sentences give uncertainty-error p = 0.0006 and p = 0.7; the summary implies the n.s. result was for probability. One p-value is printed as '0'; T2's rejection of H023 is said to favour 'H122'. T4 time units are not stated. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage)
- The raw extraction interleaves the two text columns inside single blocks (e.g. p009-b002, p009-b003, p010-b003, p011-b002) and fragments page 5 into many small blocks, so sentences run across columns and phrase searches can fail. The text was checked against a reading-order extraction of the PDF and rendered pages 2, 9 and 11. Figures 1 and 11 (the compared displays) need the PDF. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 9](../raw/ristovski2019uncertainty.md#p009-b002) (passage); [PDF p. 10](../raw/ristovski2019uncertainty.md#p010-b003) (passage); [PDF p. 11](../raw/ristovski2019uncertainty.md#p011-b002) (passage); [PDF p. 5](../raw/ristovski2019uncertainty.md#p005-b019) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
