---
id: "zhao2026evaluating"
title: "Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions"
source_type: "crowdsourced online experiment (mixed between/within-subjects)"
topics: ["animation versus static displays", "hypothetical outcome plots", "scalar fields", "task dependence"]
---

# Research evidence: Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions

[Concise summary](../summaries/zhao2026evaluating.md) · [Paper index](../index/zhao2026evaluating.md) · [Full extracted text](../raw/zhao2026evaluating.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** crowdsourced online experiment (mixed between/within-subjects)  
**Evidence topics:** `animation versus static displays`, `hypothetical outcome plots`, `scalar fields`, `task dependence`

## Research question

- Can people recognize, and accurately describe, a strongly correlated spatial region in a distribution of color-mapped 2D scalar fields, and how do display type (animation versus juxtaposed small multiples), color scale (multi-hue Viridis versus single-hue Blues) and distribution characteristics (correlation strength, target size, discriminability) affect these judgments? **Evidence:** [PDF p. 1](../raw/zhao2026evaluating.md#p001-b005) (passage); [PDF p. 2](../raw/zhao2026evaluating.md#p002-b003) (passage); [PDF p. 4](../raw/zhao2026evaluating.md#p004-b004) (passage); [PDF p. 4](../raw/zhao2026evaluating.md#p004-b005) (passage)

## Contributions

- A user study and stimulus-generation method (Gaussian-process background plus an elliptical correlated foreground with controlled strength, size and discriminability) for evaluating perception of spatial correlation in scalar-field distributions, with region-alignment measures (IoU and an affine decomposition into translation, uniform scaling and rotation). **Evidence:** [PDF p. 2](../raw/zhao2026evaluating.md#p002-b003) (passage); [PDF p. 4](../raw/zhao2026evaluating.md#p004-b002) (passage); [PDF p. 5](../raw/zhao2026evaluating.md#p005-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Mixed design: 2 (visualization type: animation, small multiples; between) x 2 (color scale: Viridis, Blues; between) x 4 (correlation strength 1.5, 2, 2.5, 3; within) x 5 (background length scale 0.01, 0.1, 0.1375, 0.175, 0.275; within) x 2 (target size 0.1, 0.175; within). Each participant completed 40 trials in shuffled order, with a new random distribution and random ellipse position and orientation per trial, after instructions and a 2-trial qualification test. |
| Sample | N = 88 participants recruited on Prolific, 22 per between-subjects cell, completing the study remotely in about half an hour; IRB-approved. No demographic or expertise breakdown is reported. |
| Conditions | Animation: 30 fields sampled from the distribution, each replicated twice and shuffled, shown at 6 frames per second for 10 s, with blank first and last frames; no pausing or scrubbing. The authors consider this animation an instance of a hypothetical outcome plot (HOP). Small multiples: 10 fields in a 2 x 5 grid in randomized order, shown for 10 s. The number of fields differs between conditions by design, so the data are not equivalent. Fields were color-mapped with Viridis (multi-hue) or Blues (single-hue), both luminance-varying. |
| Measurements | Task 1 (recognition): self-reported frequency of seeing a consistent target region, as a 0-100% slider for animation and as a count of images for small multiples; every trial contained a target. Task 2 (description): brushing the perceived region on a blank canvas, or stating that no region was seen. Brush accuracy measured as IoU with the binarized target, and as the translation, uniform scaling and rotation of a grid-searched affine transform aligning target and brush. No response time or preference measure. |
| Analysis | Generalized linear mixed model with beta regression for adjusted frequency, and linear mixed models for IoU, translation, scale and rotation, each with a random intercept per participant; interaction terms chosen by backward model selection on the Bayesian information criterion; chi-square tests of model terms and estimated marginal means for follow-up contrasts. |
| Evidence | [PDF p. 4](../raw/zhao2026evaluating.md#p004-b002) (passage); [PDF p. 5](../raw/zhao2026evaluating.md#p005-b002) (passage); [PDF p. 5](../raw/zhao2026evaluating.md#p005-b003) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b002) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b004) (passage) |

## Claim-level evidence

<a id="claim-zhao-animation-is-hop-unequal-data"></a>

### zhao-animation-is-hop-unequal-data

**Type:** `methodological_claim`  
**Claim:** The authors frame animation of color-mapped 2D scalar-field samples as a hypothetical outcome plot, with each frame one sampled field, and argue that animation avoids the spatial alignment problem of small multiples but may leave viewers unsure where to attend. They assign different data to the conditions (30 fields shown twice in animation vs 10 fields in small multiples) to play to each design's strengths within 10 s, and state that the data are therefore not equivalent between conditions.  
**Quantitative detail:** Animation: 30 fields x 2 replications at 6 fps for 10 s; small multiples: 10 fields in a 2 x 5 grid for 10 s. A 10 fps pilot was judged too fast, and a 20 s duration was longer than participants needed.  
**Evidence:** [PDF p. 4](../raw/zhao2026evaluating.md#p004-b002) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b002) (passage)
<a id="claim-zhao-data-factors-recognition"></a>

### zhao-data-factors-recognition

**Type:** `empirical_finding`  
**Claim:** Correlation strength, target size and discriminability all affected self-reported frequency of recognizing the correlated region: stronger correlation, larger targets and higher discriminability raised reported recognition, independent of visualization design.  
**Quantitative detail:** Correlation strength chi-square = 1062.0631, df = 3, p < 1e-5; shape length chi-square = 6.5606, df = 1, p = 0.010426; discriminability (shape_l x background_l) chi-square = 732.7736, df = 8, p < 1e-5.  
**Evidence:** [PDF p. 6](../raw/zhao2026evaluating.md#p006-b004) (passage); [Fig. 4, PDF p. 7](../raw/zhao2026evaluating.md#p007-b002) (figure)
<a id="claim-zhao-recognition-sm-large-targets-only"></a>

### zhao-recognition-sm-large-targets-only

**Type:** `empirical_finding`  
**Claim:** Small multiples gave higher self-reported recognition frequencies than animation only when the target region was large (0.175); for the small target (0.1) there was no difference. Recognition is a self-report (percentage for animation, image count for small multiples), not a detection accuracy, because every trial contained a target.  
**Quantitative detail:** vis x shape_l chi-square = 33.5110, df = 1, p < 1e-5. Size 0.175: odds ratio = 0.61645, SE = 0.0831, z = -3.59, p = 0.00033 (reported as small multiples higher). Size 0.1: no difference (statistics not reported).  
**Evidence:** [PDF p. 6](../raw/zhao2026evaluating.md#p006-b004) (passage); [Fig. 5, PDF p. 7](../raw/zhao2026evaluating.md#p007-b003) (figure); [PDF p. 5](../raw/zhao2026evaluating.md#p005-b002) (passage)
<a id="claim-zhao-recognition-discriminability-inconsistent"></a>

### zhao-recognition-discriminability-inconsistent

**Type:** `empirical_finding`  
**Claim:** A three-way interaction of visualization type, target size and background length scale affected reported recognition, with small multiples giving higher frequencies than animation. The paper describes where this is strongest inconsistently: the results say it is most prominent 'when the discriminability level is highest, or when' target length and background scale are similar, but by Eq. 3 and Figure 3 similar scales mean the smallest discriminability, and the introduction says the effect is most pronounced when discriminability is smallest.  
**Quantitative detail:** vis x shape_l x background_l chi-square = 42.1022, df = 8, p < 1e-5. Per-cell contrasts not reported in the text.  
**Evidence:** [PDF p. 7](../raw/zhao2026evaluating.md#p007-b004) (passage); [PDF p. 2](../raw/zhao2026evaluating.md#p002-b003) (passage); [PDF p. 4](../raw/zhao2026evaluating.md#p004-b019) (passage); [Fig. 3, PDF p. 5](../raw/zhao2026evaluating.md#p005-b002) (figure)
<a id="claim-zhao-color-recognition-low-correlation"></a>

### zhao-color-recognition-low-correlation

**Type:** `empirical_finding`  
**Claim:** Viridis led to more frequent reported recognition than Blues, but only at the lower correlation strengths (1.5 and 2).  
**Quantitative detail:** color x corr chi-square = 14.4865, df = 4, p = 0.005894.  
**Evidence:** [PDF p. 6](../raw/zhao2026evaluating.md#p006-b004) (passage); [Fig. 5, PDF p. 7](../raw/zhao2026evaluating.md#p007-b003) (figure)
<a id="claim-zhao-iou-animation-more-accurate"></a>

### zhao-iou-animation-more-accurate

**Type:** `empirical_finding`  
**Claim:** Brushed regions overlapped the true target more (higher IoU) with animation than with small multiples, which the authors take as support for H2 (spatial alignment problems of small multiples). Visualization type interacted with target size: small multiples showed an accuracy boost for the larger target that was not found for animation. IoU was also lower for small targets and, at low discriminability, for weak correlation.  
**Quantitative detail:** vis chi-square = 16.6087, df = 1, p = 4.594e-5; vis x shape_l chi-square = 7.6138, df = 1, p = 0.0058; small multiples larger-target contrast estimate = -0.0614, SE = 0.00822, df = 2877, t = -7.466, p < 0.0001. shape_l x background_l x corr chi-square = 44.9969, df = 24, p = 0.005830.  
**Evidence:** [PDF p. 7](../raw/zhao2026evaluating.md#p007-b004) (passage); [Fig. 7, PDF p. 8](../raw/zhao2026evaluating.md#p008-b002) (figure)
<a id="claim-zhao-translation-error-small-multiples"></a>

### zhao-translation-error-small-multiples

**Type:** `empirical_finding`  
**Claim:** Small multiples produced significantly larger translation error (offset of the brushed region) than animation, consistently across target sizes and background length scales. Visualization type had no significant effect on the scaling or rotation components; color affected scale, with Viridis leading to underestimated and Blues to overestimated region size.  
**Quantitative detail:** Translation: small multiples estimate = -0.0396, SE = 0.00868, df = 87.1, t = -4.565, p = 1.627e-5; vis x shape_l x background_l chi-square = 21.6055, df = 9, p = 0.01022. Scale: Viridis emmean = 0.937 (SE 0.0197), Blues emmean = 1.043 (SE 0.0197); values below 1 mean underestimation. Rotation: no significant effects of visualization type or color.  
**Evidence:** [PDF p. 8](../raw/zhao2026evaluating.md#p008-b006) (passage); [Fig. 9, PDF p. 8](../raw/zhao2026evaluating.md#p008-b002) (figure); [Fig. 10, PDF p. 8](../raw/zhao2026evaluating.md#p008-b006) (figure); [PDF p. 9](../raw/zhao2026evaluating.md#p009-b002) (passage)
<a id="claim-zhao-descriptive-recognition-rates"></a>

### zhao-descriptive-recognition-rates

**Type:** `empirical_finding`  
**Claim:** Even for weakly correlated distributions, participants reported recognizing the correlated region in about a third of views, and at the highest correlation strength in about four fifths, with small multiples slightly higher than animation at both ends.  
**Quantitative detail:** Weakest correlation: animation 31.8 +/- 2.27%, small multiples 37.7 +/- 2.45%. Highest correlation (reported as 'noise = 3'): animation 77.3 +/- 1.84%, small multiples 80.6 +/- 1.64%. The +/- quantity is not defined.  
**Evidence:** [PDF p. 9](../raw/zhao2026evaluating.md#p009-b003) (passage)
<a id="claim-zhao-tradeoff-interpretation"></a>

### zhao-tradeoff-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors interpret the results as a trade-off: small multiples give viewers time to analyze and integrate individual draws, which helps them recognize large correlated regions that are hard to perceive rapidly in an animation, but the need to align separate views makes the location imprecise. Because the error is mainly translation rather than size or orientation, they argue that the higher recognition with small multiples is 'not merely an illusion'. They read the Viridis results as a second trade-off: more detail aids recognition but produces overly conservative region estimates.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/zhao2026evaluating.md#p007-b004) (passage); [PDF p. 9](../raw/zhao2026evaluating.md#p009-b002) (passage); [PDF p. 9](../raw/zhao2026evaluating.md#p009-b003) (passage)


## Conclusions

- The authors conclude that simple, direct displays of 2D scalar-field distributions can support spatial-correlation analysis; small multiples help recognize correlation when the correlated region is large, while animation allows more accurate localization, and the small-multiples error lies mainly in location rather than size or orientation. **Evidence:** [PDF p. 9](../raw/zhao2026evaluating.md#p009-b002) (passage); [PDF p. 9](../raw/zhao2026evaluating.md#p009-b003) (passage)

## Limitations

- Only the simplest correlation pattern (a region of constant value within each draw, elliptical shape) and two color maps were studied; parameters were set manually so the two visualization conditions received different data; animation used simple frame switching without smooth inter-frame transitions, and replay or browsing was not allowed. **Provenance:** `authors`. **Evidence:** [PDF p. 9](../raw/zhao2026evaluating.md#p009-b002) (passage); [PDF p. 9](../raw/zhao2026evaluating.md#p009-b003) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b002) (passage)
- This is a small-multiples (juxtaposed) versus animation comparison, not a juxtaposed-versus-superimposed test, and no value-plus-uncertainty map was shown. Recognition is self-reported in different formats per condition (percentage vs image count) with a target in every trial, so it cannot separate sensitivity from response bias. Viewing time was fixed at 10 s, so speed was not measured, and no preference was collected. Stimuli were synthetic Gaussian-process fields viewed by Prolific participants without stated domain expertise. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 5](../raw/zhao2026evaluating.md#p005-b002) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b002) (passage); [PDF p. 6](../raw/zhao2026evaluating.md#p006-b004) (passage)
- The text is internally inconsistent about the discriminability level at which the small-multiples recognition advantage is strongest (introduction: smallest; results: 'highest, or when' scales are similar, which Eq. 3 defines as smallest), and one IoU contrast compares correlation strength 1.5 with '3.5' although the levels were 1.5-3. The arXiv preprint 2507.17997v1 has the same body text as this published version. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 2](../raw/zhao2026evaluating.md#p002-b003) (passage); [PDF p. 7](../raw/zhao2026evaluating.md#p007-b004) (passage); [PDF p. 5](../raw/zhao2026evaluating.md#p005-b002) (passage); [PDF p. 1](../raw/zhao2026evaluating.md#p001-b007) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
