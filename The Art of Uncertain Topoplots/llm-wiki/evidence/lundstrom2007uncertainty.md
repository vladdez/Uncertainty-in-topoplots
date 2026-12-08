---
id: "lundstrom2007uncertainty"
title: "Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation"
source_type: "method proposal with illustrative clinical renderings, plus within-subjects user study with physicians on simulated vessels"
topics: ["animated uncertainty", "animation versus static displays", "hypothetical outcome plots", "uncertainty omission", "medical imaging uncertainty", "expertise", "preference"]
---

# Research evidence: Uncertainty Visualization in Medical Volume Rendering Using Probabilistic Animation

[Concise summary](../summaries/lundstrom2007uncertainty.md) · [Paper index](../index/lundstrom2007uncertainty.md) · [Full extracted text](../raw/lundstrom2007uncertainty.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** method proposal with illustrative clinical renderings, plus within-subjects user study with physicians on simulated vessels  
**Evidence topics:** `animated uncertainty`, `animation versus static displays`, `hypothetical outcome plots`, `uncertainty omission`, `medical imaging uncertainty`, `expertise`, `preference`

## Research question

- Can animation over an explicitly probabilistic transfer function convey tissue-classification uncertainty in direct volume rendering, and does it increase diagnostic accuracy over a traditional static rendering in a challenging, simulated stenosis assessment with a fixed, untuned TF? **Evidence:** [PDF p. 1](../raw/lundstrom2007uncertainty.md#p001-b011) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b022) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b025) (passage)

## Contributions

- Defines an explicitly probabilistic TF that separates material classification (likelihood trapezoids) from material appearance, and a GPU probabilistic animation in which each intensity value is drawn in one pure material color per frame, with each material occupying a share of the animation cycle equal to its probability. Proposes three frame orderings (random, grouped random, material sync) and a sensitivity lens that animates only a small region, shows them on clinical MR and CT data, and evaluates two modes against static rendering with 12 physicians. **Evidence:** [PDF p. 1](../raw/lundstrom2007uncertainty.md#p001-b011) (passage); [PDF p. 2](../raw/lundstrom2007uncertainty.md#p002-b022) (passage); [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b019) (passage); [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b021) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b016) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b013) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b027) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Within-subjects experiment: each physician graded 24 simulated vessels with each of three rendering methods, 72 trials in total. Method order was counterbalanced within and between subjects, and controlled randomization kept at least 20 other trials between two trials of the same vessel. Twelve dry-run trials (all method/stenosis-degree combinations), with adjustable TF and accuracy feedback, preceded the test. After the main test, subjects graded the 24 vessels again with a traditional rendering and free manual TF adjustment as a 'gold standard'. A brief interview followed. Viewing-time limits per trial are not reported. |
| Sample | N = 12 physicians with clinical experience of stenosis assessment: 11 radiologists and 1 cardiologist (Table 3: ages 37-60, 10 male and 2 female, 2-34 years of experience). Recruitment is not described beyond this. |
| Conditions | Synthetic vessel model (validated as realistic by three radiologists) with a concentric cosine-profile plaque; vessel lumen, wall/plaque and background had highly overlapping intensity distributions to mimic a low-quality MR angiography. Each vessel had a randomized, more or less suboptimal TF consisting of a single trapezoid, converted with eq. 5 so the methods had comparable TFs; TF and viewpoint were not adjustable. Methods: (1) traditional static rendering with that TF, showing no uncertainty; (2) probabilistic animation in grouped random mode; (3) probabilistic animation in material sync mode; both animations at 6.0 fps. Random mode was left out because it was judged very similar to grouped random in this setup. The number of animation steps used in the study is not reported (the paper's medical renderings use Theta = 16). |
| Measurements | Stenosis degree d1/d2 graded on a four-step scale (0-25%, 25-50%, 50-75%, 75-100%), indexed 0-3, plus 'Unknown' scored as a fixed error of 3. Accuracy: absolute index difference from the target, aggregated per subject and method over the 24 vessels (the aggregation is not described further). Preference and comments from the interview. Response time was not reported. |
| Analysis | Friedman test on the aggregated error per subject/method combination, followed by pairwise Wilcoxon tests; significance level p < 0.05; StatView 5.0. Medians and IQRs are reported; test statistics, sidedness, effect sizes and any multiple-comparison correction are not reported. |
| Evidence | [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b012) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b019) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b020) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b023) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b027) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b029) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b031) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b032) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b005) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b007) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b017) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b018) (passage) |

## Claim-level evidence

<a id="claim-lundstrom-animation-frame-share"></a>

### lundstrom-animation-frame-share

**Type:** `descriptive_documentation`  
**Claim:** The animation represents probability in time: for each intensity value, a material with probability x% is shown in x% of the frames of a fixed animation cycle, so confidently classified regions stay static and uncertain ones change. The authors describe the approach as 'in essence' a sequence of Monte Carlo simulations of the rendering. Slots are allocated deterministically by rounding the probabilities to the Theta steps, and all samples of one intensity value get the same material in a frame.  
**Quantitative detail:** Theta = 16 animation steps for the paper's medical renderings (Theta = 4 in the Figure 6 illustration); value for the user study not reported.  
**Evidence:** [PDF p. 1](../raw/lundstrom2007uncertainty.md#p001-b011) (passage); [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b019) (passage); [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b021) (passage); [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b023) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b014) (passage)
<a id="claim-lundstrom-animation-modes"></a>

### lundstrom-animation-modes

**Type:** `descriptive_documentation`  
**Claim:** Three modes keep the same number of frames per material but order them differently: random mode fully randomizes the order; grouped random mode groups each material's entries and places the groups randomly, for a smoother look that the authors expect to reduce visual fatigue; material sync mode centers each material at a fixed base position, so one frame shows each material's maximum extent. The authors suggest random or grouped random at about 10 fps for a quick impression and material sync at about 5 fps for detailed analysis.  
**Quantitative detail:** Not applicable.  
**Evidence:** [Fig. 7, PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b014) (figure); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b013) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b016) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b017) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b018) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b005) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b006) (passage)
<a id="claim-lundstrom-material-sync-most-accurate"></a>

### lundstrom-material-sync-most-accurate

**Type:** `empirical_finding`  
**Claim:** Methods differed in stenosis-grading error. Material-sync animation had significantly lower error than both the traditional static rendering and grouped-random animation.  
**Quantitative detail:** Median aggregated error (IQR): material sync 7.5 (1.0), grouped random 13 (3.5), traditional 14 (7.5); N = 12. Friedman p = 0.0069. Wilcoxon: material sync < traditional p = 0.0057; material sync < grouped random p = 0.013. Test statistics not reported.  
**Evidence:** [Table 1, PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b014) (table); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b015) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b016) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b019) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b020) (passage)
<a id="claim-lundstrom-grouped-random-null"></a>

### lundstrom-grouped-random-null

**Type:** `empirical_finding`  
**Claim:** Grouped-random animation had a slightly lower median error than traditional static rendering, but the difference was not significant. The abstract's statement that the animation technique outperforms traditional rendering therefore holds for the material-sync mode only.  
**Quantitative detail:** Median 13 vs 14; Wilcoxon p = 0.35.  
**Evidence:** [Table 1, PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b014) (table); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b016) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b020) (passage); [PDF p. 1](../raw/lundstrom2007uncertainty.md#p001-b004) (passage)
<a id="claim-lundstrom-gold-standard"></a>

### lundstrom-gold-standard

**Type:** `empirical_finding`  
**Claim:** With free manual TF adjustment in a traditional rendering, run after the main test, the median error was 6; the authors say material sync (7.5) comes quite close to this although no TF adjustment was allowed. No statistical comparison with the gold standard is reported.  
**Quantitative detail:** Gold-standard median 6; IQR and test not reported.  
**Evidence:** [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b021) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b022) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b007) (passage)
<a id="claim-lundstrom-preference-interview"></a>

### lundstrom-preference-interview

**Type:** `empirical_finding`  
**Claim:** In post-test interviews, ten physicians preferred material sync, citing clearly visible vessel structure and resemblance to manual back-and-forth TF adjustment; two preferred grouped random, although their accuracy was lowest with that method. The authors report consensus that uncertainty animation would improve accuracy and/or efficiency for difficult stenosis assessments, and nearly all physicians said they would need interactive control of animation speed and of the probabilistic TF in clinical use.  
**Quantitative detail:** Preference: material sync 10 of 12, grouped random 2 of 12 (implicitly none for traditional rendering).  
**Evidence:** [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b024) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b025) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b026) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b028) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b030) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b032) (passage)
<a id="claim-lundstrom-rendering-cost"></a>

### lundstrom-rendering-cost

**Type:** `empirical_finding`  
**Claim:** On the authors' test system, rendering with animation was about 10% slower than standard rendering, and deriving the material selection LUT took 1-3 ms.  
**Quantitative detail:** Frames per second, traditional vs animation: MR renal 42.7 vs 38.4; CT neck 9.2 vs 8.2; MR brain 31.0 vs 28.4 (512x512 viewport, nVidia 8800 GTX).  
**Evidence:** [Table 2, PDF p. 6](../raw/lundstrom2007uncertainty.md#p006-b016) (table); [PDF p. 6](../raw/lundstrom2007uncertainty.md#p006-b017) (passage)
<a id="claim-lundstrom-efficiency-gold-standard-interpretation"></a>

### lundstrom-efficiency-gold-standard-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors conclude that for a fixed TF the material-sync animation is 'clearly more efficient' for stenosis assessment than a static rendering and comes close to free manual adjustment, 'a clear indication' that time-consuming TF interaction can to some extent be replaced by uncertainty animation. The study measured grading error, not time, and the gold standard was run after the main test without a statistical comparison.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b023) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b024) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b025) (passage)
<a id="claim-lundstrom-sensitivity-lens-not-tested"></a>

### lundstrom-sensitivity-lens-not-tested

**Type:** `author_interpretation`  
**Claim:** The authors propose the sensitivity lens as a quality-assurance tool and say it should avoid visual fatigue because animation is limited to short periods and small regions; many radiologists in the study commented that animation would be most useful as an extra check for regions of interest. The lens itself was not part of the experiment, and the clinical data sets are illustrations only.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b013) (passage); [PDF p. 6](../raw/lundstrom2007uncertainty.md#p006-b009) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b015) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b016) (passage)


## Conclusions

- The authors conclude that probabilistic animation is an effective approach to uncertainty visualization that expands decision support compared with static, manually tuned renderings; that in the experiment the material-sync mode was clearly better than static rendering for stenosis assessment with a fixed TF and came close to free manual adjustment; and that further studies are needed to assess the impact in real clinical situations and the generality beyond the sensitivity lens and angiographies. **Evidence:** [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b007) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b010) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b011) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b023) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b024) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b027) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b028) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b029) (passage)

## Limitations

- The authors note that animation movement and flicker cause visual fatigue, that animation speed cannot exceed the rendering frame rate, that perceived probability may map non-linearly to the share of frames, that the test conditions were intentionally poorer than clinically acceptable (though physicians considered the test relevant), and that further studies in real clinical situations are needed. **Provenance:** `authors`. **Evidence:** [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b014) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b017) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b018) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b020) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b021) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b025) (passage); [PDF p. 7](../raw/lundstrom2007uncertainty.md#p007-b027) (passage)
- The comparison is animation of classification uncertainty vs a static rendering at one fixed TF, which shows no uncertainty; it is not a test of animation against a static uncertainty display, nor of juxtaposed vs superimposed layouts. The 'probabilities' are user-drawn TF likelihoods, not statistical uncertainty estimated from data. The frames are not independent random draws as in hypothetical outcome plots: each material gets a deterministic quota of frames, all voxels of one intensity change together, and the winning material-sync mode is an ordered, repeating sweep that physicians likened to manual back-and-forth TF adjustment; the most HOP-like random mode was not tested, and grouped random did not beat the static rendering. N = 12, one synthetic task, only p values reported (no test statistics, effect sizes, sidedness or multiple-comparison correction), no response times, and the number of 'Unknown' responses is not reported. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 3](../raw/lundstrom2007uncertainty.md#p003-b019) (passage); [PDF p. 4](../raw/lundstrom2007uncertainty.md#p004-b014) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b016) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b020) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b026) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b029) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b017) (passage)
- The raw extraction interleaves the two-column layout: on PDF page 5 the study description and the interview results alternate line by line across blocks p005-b023 to p005-b034, and Table 1's comparison rows and p values are split across blocks p005-b015 and p005-b016 with misaligned p values. Table 1 and Table 3 (participant ages, sex and experience) were checked against the rendered PDF pages. Journal pages 1648-1655 correspond to PDF pages 1-8. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b015) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b016) (passage); [PDF p. 5](../raw/lundstrom2007uncertainty.md#p005-b023) (passage); [PDF p. 8](../raw/lundstrom2007uncertainty.md#p008-b005) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
