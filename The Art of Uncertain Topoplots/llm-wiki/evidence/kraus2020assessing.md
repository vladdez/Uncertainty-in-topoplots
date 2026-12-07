---
id: "kraus2020assessing"
title: "Assessing 2D and 3D Heatmaps for Comparative Analysis: An Empirical Study"
source_type: "prototype design plus controlled between-subjects lab experiment"
topics: ["juxtaposition versus superposition", "comparison designs", "task dependence"]
---

# Research evidence: Assessing 2D and 3D Heatmaps for Comparative Analysis: An Empirical Study

[Concise summary](../summaries/kraus2020assessing.md) · [Paper index](../index/kraus2020assessing.md) · [Full extracted text](../raw/kraus2020assessing.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** prototype design plus controlled between-subjects lab experiment  
**Evidence topics:** `juxtaposition versus superposition`, `comparison designs`, `task dependence`

## Research question

- How do superimposed (stacked) 3D heatmaps compare with conventional juxtaposed 2D heatmaps for comparative Lookup, Locate and Overview tasks, and does viewing them in VR instead of on a screen change performance? **Evidence:** [PDF p. 2](../raw/kraus2020assessing.md#p002-b001) (passage); [PDF p. 3](../raw/kraus2020assessing.md#p003-b002) (passage); [PDF p. 8](../raw/kraus2020assessing.md#p008-b001) (passage)

## Contributions

- Presents a VR prototype in which 3D heatmaps can be stacked and shifted vertically into each other for comparison, and an empirical study comparing this approach with juxtaposed 2D heatmaps on screen and in VR. **Evidence:** [PDF p. 2](../raw/kraus2020assessing.md#p002-b001) (passage); [PDF p. 4](../raw/kraus2020assessing.md#p004-b001) (passage); [PDF p. 5](../raw/kraus2020assessing.md#p005-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Between-subjects 2 (Medium: Screen, VR) x 2 (Dimensionality: 2D juxtaposed, 3D superimposed) lab experiment (groups Screen2D, Screen3D, VR2D, VR3D). Three comparison tasks (Lookup, Locate, Overview), each with 4 training trials and 10 test trials, task order counterbalanced by Latin square; then 10 memorization trials and a qualitative discussion of real Baltimore crime data. |
| Sample | N = 48 (28 female, 20 male), recruited via social media, mailing lists and flyers at the Universities of Konstanz and Stuttgart; low self-rated experience with VR (Mdn 2), heatmaps (Mdn 1.5) and information visualization (Mdn 2) on a 1-5 scale; compensated 10 EUR. Divided into four groups; per-group n is not stated in the text. |
| Conditions | 2D: four heatmaps, the two distributions to compare (top) and two aggregation heatmaps (difference A minus B, and normalized sum) using a blue-white-red color scale. 3D: two meshed 3D heatmaps superimposed on a cube, each in one uniform color, shiftable up and down via an anchor cube. Screen: 24-inch monitor, mouse and keyboard; VR: HTC Vive Pro with controllers. Filtering, zooming, 2D projections and color-map changes were removed for the study. Synthetic data: 14 distribution pairs per task, 10-20 Gaussian kernels on a 100 x 100 grid, plus noise of 0-0.4. |
| Measurements | Error rate (percentage of incorrect trials; Locate counted correct when both markers lay within 10 cm of the shared peaks), task completion time, memorization rate, NASA raw TLX, System Usability Scale, a custom questionnaire, and coded comments from the real-data discussion. |
| Analysis | Kolmogorov-Smirnov normality checks; Kruskal-Wallis tests with Mann-Whitney post hoc tests for non-normal measures; one-way independent ANOVA with Tukey HSD for TLX and SUS; alpha = .05; IBM SPSS 25. |
| Evidence | [PDF p. 5](../raw/kraus2020assessing.md#p005-b002) (passage); [PDF p. 6](../raw/kraus2020assessing.md#p006-b001) (passage); [PDF p. 7](../raw/kraus2020assessing.md#p007-b002) (passage); [PDF p. 7](../raw/kraus2020assessing.md#p007-b003) (passage); [PDF p. 8](../raw/kraus2020assessing.md#p008-b002) (passage) |

## Claim-level evidence

<a id="claim-kraus-lookup-3d-lower-error"></a>

### kraus-lookup-3d-lower-error

**Type:** `empirical_finding`  
**Claim:** In the Lookup task (judge whether the value offset between two marked locations is larger in the first heatmap than in the second), error rates differed among the four conditions; Screen2D scored lower than all other conditions and VR2D scored lower than VR3D, so within each medium the superimposed 3D display had lower error.  
**Quantitative detail:** Kruskal-Wallis H(3) = 13.62, p = .003. Score = 1 - error rate. Screen2D Mdn 0.65 vs Screen3D 0.90 (U = 29.50, z = -2.48, p = .013, r = -.36), VR2D 0.85 (U = 38.00, z = -1.99, p = .047, r = -.29), VR3D 1.00 (U = 102, z = -2.89, p = .004, r = -.42); VR2D vs VR3D U = 108, z = -2.51, p = .012, r = -.36. Screen3D vs VR2D not significant.  
**Evidence:** [PDF p. 8](../raw/kraus2020assessing.md#p008-b003) (passage); [Figure 8, PDF p. 8](../raw/kraus2020assessing.md#p008-b001) (figure)
<a id="claim-kraus-overview-2d-better"></a>

### kraus-overview-2d-better

**Type:** `empirical_finding`  
**Claim:** In the Overview task (judge whether the second heatmap is a rotated and flipped version of the first), both juxtaposed 2D conditions were more accurate and faster than both superimposed 3D conditions.  
**Quantitative detail:** Error: H(3) = 23.88, p < .001. Screen2D Mdn 1.00 vs Screen3D 0.75 (U = 7.00, z = -3.86, p < .001, r = -.56) and VR3D 0.80 (U = 103.50, z = -2.82, p = .005, r = -.41); VR2D Mdn 1.00 vs Screen3D (U = 88.5, z = -3.67, p < .001, r = -.53) and VR3D (U = 105, z = -2.75, p = .006, r = -.40). Time: H(3) = 24.90, p < .001; Screen2D Mdn 9.04 s vs Screen3D 30.42 s (U = 17.00, z = -3.18, p = .001, r = -.46); VR2D 6.24 s vs VR3D 15.79 s (U = 8.00, z = -3.70, p < .001, r = -.53).  
**Evidence:** [Figure 8, PDF p. 8](../raw/kraus2020assessing.md#p008-b001) (figure); [PDF p. 8](../raw/kraus2020assessing.md#p008-b003) (passage); [Figure 10, PDF p. 9](../raw/kraus2020assessing.md#p009-b003) (figure)
<a id="claim-kraus-locate-null-dimensionality"></a>

### kraus-locate-null-dimensionality

**Type:** `empirical_finding`  
**Claim:** In the Locate task (find the two locations where both heatmaps share an equally high peak), there were no significant differences among the four conditions in error rate or completion time, so the authors reject H2; when conditions are pooled only by dimensionality, all three tasks differ, and for Locate the 3D heatmaps had the lower error rate.  
**Quantitative detail:** Four-condition Locate tests not significant (statistics not reported). Dimensionality only: Lookup H(1) = 9.96, p = .002; Locate H(1) = 7.12, p = .008; Overview H(1) = 21.92, p < .001.  
**Evidence:** [Figure 9, PDF p. 8](../raw/kraus2020assessing.md#p008-b001) (figure); [PDF p. 9](../raw/kraus2020assessing.md#p009-b003) (passage)
<a id="claim-kraus-time-workload-usability"></a>

### kraus-time-workload-usability

**Type:** `empirical_finding`  
**Claim:** Lookup times differed only by medium-related contrasts (Screen3D slower than both VR conditions); memorization did not differ; task load was higher for VR3D than Screen2D, and VR2D received higher usability scores than VR3D.  
**Quantitative detail:** Lookup time H(3) = 8.52, p = .036: Screen3D Mdn 21.51 s vs VR2D 9.56 s (U = 23.00, p = .005) and VR3D 11.69 s (U = 38.00, p = .050). Memorization: no significant differences. TLX F(3,44) = 3.67, p = .019; Screen2D M = 29.51 (SD 16.35) vs VR3D M = 49.31 (SD 13.25). SUS F(3,44) = 3.99, p = .013; VR2D M = 32.33 (SD 5.71) vs VR3D M = 24.17 (SD 7.59).  
**Evidence:** [PDF p. 9](../raw/kraus2020assessing.md#p009-b002) (passage); [PDF p. 9](../raw/kraus2020assessing.md#p009-b003) (passage)
<a id="claim-kraus-juxtaposition-overview-interpretation"></a>

### kraus-juxtaposition-overview-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors attribute the 2D Overview advantage to the juxtaposed layout, in which each distribution can be seen whole, whereas perspective distortion, overlap and occlusion hamper the superimposed 3D view; they conclude that 3D lowers error for value extraction and property detection but costs time, and that the cost-benefit of 3D for abstract data must be weighed. In the qualitative discussion, several 2D participants said switching between two visualizations and finding the same position in both hampered comparison (n = 5).  
**Quantitative detail:** Not applicable; qualitative comments counted in single digits (n = 5, n = 4).  
**Evidence:** [PDF p. 9](../raw/kraus2020assessing.md#p009-b003) (passage); [PDF p. 10](../raw/kraus2020assessing.md#p010-b001) (passage); [PDF p. 10](../raw/kraus2020assessing.md#p010-b002) (passage)


## Conclusions

- The authors conclude that stacked 3D heatmaps outperformed juxtaposed 2D heatmaps in error rate for value-extraction and property-detection tasks but required more time, while juxtaposed 2D heatmaps gave a better overview of both distributions; 3D can suit specific comparison tasks, and hybrid 2D/3D designs are proposed for future work. **Evidence:** [PDF p. 10](../raw/kraus2020assessing.md#p010-b002) (passage)

## Limitations

- The 2D and 3D conditions differ substantially in visual representation and interaction: vertical shifting is integral to the 3D technique while the 2D version had no comparable interaction, and the 3D meshes were uniformly colored rather than double-encoded. **Provenance:** `authors`. **Evidence:** [PDF p. 10](../raw/kraus2020assessing.md#p010-b001) (passage)
- The Lookup task favored 3D because meshes could be viewed from the side, reducing the task to a vertical offset comparison; the blue-white-red 2D color map may have limited 2D performance; only two heatmaps were compared (a matrix may scale better than superposition for more); most participants had little heatmap experience; HMD hardware may have affected VR performance. **Provenance:** `authors`. **Evidence:** [PDF p. 10](../raw/kraus2020assessing.md#p010-b001) (passage)
- The 2D condition added explicit difference and sum maps to the juxtaposed pair, and the 3D condition changed the value channel from color to height, so the comparison is not a pure juxtaposed-versus-superimposed layout test. Data were synthetic distributions without any uncertainty encoding, and per-group n is not stated. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 5](../raw/kraus2020assessing.md#p005-b001) (passage); [PDF p. 5](../raw/kraus2020assessing.md#p005-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
