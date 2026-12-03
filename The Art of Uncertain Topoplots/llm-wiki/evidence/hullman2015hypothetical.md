---
id: "hullman2015hypothetical"
title: "Hypothetical Outcome Plots Outperform Error Bars and Violin Plots for Inferences about Reliability of Variable Ordering"
source_type: "controlled crowdsourced experiment"
topics: ["hypothetical outcome plots", "sample-based uncertainty", "distribution comprehension"]
---

# Research evidence: Hypothetical Outcome Plots Outperform Error Bars and Violin Plots for Inferences about Reliability of Variable Ordering

[Concise summary](../summaries/hullman2015hypothetical.md) · [Paper index](../index/hullman2015hypothetical.md) · [Full extracted text](../raw/hullman2015hypothetical.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** controlled crowdsourced experiment  
**Evidence topics:** `hypothetical outcome plots`, `sample-based uncertainty`, `distribution comprehension`

## Research question

- Do hypothetical outcome plots support more accurate judgments about distributions and uncertain ordering than error bars or violin plots? **Evidence:** [PDF p. 1](../raw/hullman2015hypothetical.md#p001-b004) (passage); [PDF p. 5](../raw/hullman2015hypothetical.md#p005-b003) (passage)

## Contributions

- Introduces animated sampled-outcome plots and experimentally compares them with two static distribution representations across one-, two-, and three-variable inference tasks. **Evidence:** [PDF p. 1](../raw/hullman2015hypothetical.md#p001-b004) (passage); [PDF p. 5](../raw/hullman2015hypothetical.md#p005-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Between-participant Amazon Mechanical Turk experiment with three conditions (HOPs, error bars, violin plots); each subject completed nine trials in a fixed sequence: four one-variable, four two-variable (24 counterbalanced orderings), and one three-variable trial. |
| Sample | 288 U.S. workers (96 per condition; approval rating at least 95%), sized by a prospective power analysis. Subjects failing the red-dot check (1 HOPs, 4 violin, 7 error bars) and dropouts (13.1% HOPs, 14.4% error bars, 9.4% violin) were replaced; analyses use the final 288. |
| Conditions | Normal distributions; one-variable trials varied sigma (3 or 17) and red-dot distance (5 or 20); two-variable distributions with Pr(B > A) of 59%, 76%, 96%, and 85% (the last with correlation 0.95); one three-variable distribution with Pr(B largest)=66%. HOPs animated at 400 ms per frame with pause and step controls; 5000 simulated draws per data set. |
| Measurements | Absolute error of reported mean and probabilities (frequencies out of 100); completion time; HOP interaction use and frames viewed. |
| Analysis | Per-task F tests across the three conditions with adjusted post-hoc comparisons (padj); models checked with and without trial order and time on page. |
| Evidence | [PDF p. 5](../raw/hullman2015hypothetical.md#p005-b003) (passage); [PDF p. 7](../raw/hullman2015hypothetical.md#p007-b004) (passage); [PDF p. 9](../raw/hullman2015hypothetical.md#p009-b002) (passage); [PDF p. 9](../raw/hullman2015hypothetical.md#p009-b005) (passage); [PDF p. 10](../raw/hullman2015hypothetical.md#p010-b003) (passage); [PDF p. 12](../raw/hullman2015hypothetical.md#p012-b002) (passage); [PDF p. 20](../raw/hullman2015hypothetical.md#p020-b003) (passage) |

## Claim-level evidence

<a id="claim-hullman-hop-ordering"></a>

### hullman-hop-ordering

**Type:** `empirical_finding`  
**Claim:** HOPs produced much more accurate judgments for two- and three-quantity ordering tasks, including the correlated pair, and broadly comparable performance for most one-variable questions.  
**Quantitative detail:** N=288 (96 per condition). Two-variable MAE (HOPs / violin / error bars): 0.11/0.37/0.38, 0.13/0.35/0.42, 0.09/0.45/0.54, 0.10/0.63/0.60; F(2,573)=73, 57, 84, 220, all padj<0.001. Three-variable: 0.14/0.37/0.36, F(2,573)=43, p<0.001.  
**Evidence:** [PDF p. 1](../raw/hullman2015hypothetical.md#p001-b004) (passage); [PDF p. 13](../raw/hullman2015hypothetical.md#p013-b005) (passage); [Table 4, PDF p. 13](../raw/hullman2015hypothetical.md#p013-b002) (table); [PDF p. 13](../raw/hullman2015hypothetical.md#p013-b004) (passage); [PDF p. 15](../raw/hullman2015hypothetical.md#p015-b003) (passage)
<a id="claim-hullman-hop-time"></a>

### hullman-hop-time

**Type:** `empirical_finding`  
**Claim:** HOP participants took somewhat longer on average, but the overall completion-time difference was not statistically significant.  
**Quantitative detail:** Means 523 s (HOP), 479 s (error bars), 481 s (violin); F(2,285)=2.02, p>.1.  
**Evidence:** [PDF p. 12](../raw/hullman2015hypothetical.md#p012-b002) (passage)
<a id="claim-hullman-frequency-account"></a>

### hullman-frequency-account

**Type:** `author_interpretation`  
**Claim:** The authors argue that HOPs can support reasoning through counting and visual integration while representing joint distributions more expressively than marginal error bars or violins.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 23](../raw/hullman2015hypothetical.md#p023-b003) (passage)
<a id="claim-hullman-one-variable-mixed"></a>

### hullman-one-variable-mixed

**Type:** `empirical_finding`  
**Claim:** One-variable results were mixed: HOPs had higher error than both static displays when estimating the mean of high-variance data and for Pr(k2<=A<=k3) at high variance; violin plots had higher error for Pr(A>k1) at low sigma and small distance; error bars had higher error for Pr(k2<=A<=k3) at low variance; other one-variable rows showed no starred difference.  
**Quantitative detail:** Mean, high variance: MAE 9.6 (HOPs) vs 4.2 (violin), 2.1 (error bars), F(2,573)=32, p<0.001. Mean, low variance: F(2,573)=0.9, p=0.4 (error bars lower after removing one outlier, MAE 1.9, F(2,571)=10.7). Pr(A>k1) row 3: violin 0.35 vs 0.14 and 0.21. Pr(k2<=A<=k3): error bars 0.29 at low variance (F=15, p<0.001); HOPs 0.17 at high variance (F=15, p<0.01).  
**Evidence:** [PDF p. 12](../raw/hullman2015hypothetical.md#p012-b003) (passage); [Table 4, PDF p. 13](../raw/hullman2015hypothetical.md#p013-b002) (table); [PDF p. 13](../raw/hullman2015hypothetical.md#p013-b004) (passage)
<a id="claim-hullman-static-ordering-failure"></a>

### hullman-static-ordering-failure

**Type:** `empirical_finding`  
**Claim:** With error bars and violin plots, subjects performed poorly on judging how reliably one variable exceeded another; many reported values below 50% although B had the larger mean.  
**Quantitative detail:** MAE never below 36 percentage points for these representations on ordering tasks; for a correct answer of 59%, mean answers clustered around 95% and 23%.  
**Evidence:** [PDF p. 17](../raw/hullman2015hypothetical.md#p017-b003) (passage)
<a id="claim-hullman-interaction-use"></a>

### hullman-interaction-use

**Type:** `empirical_finding`  
**Claim:** Few HOPs subjects used pause or step controls after the first screen, and frames viewed, interactions, and time on page had no significant effect on error.  
**Quantitative detail:** 35% used controls on the first screen, about 10% on later screens (9.7%, 9.8%, 13.5% for one-, two-, three-variable tasks); median 89 frames (mean 101, SD 79).  
**Evidence:** [PDF p. 12](../raw/hullman2015hypothetical.md#p012-b002) (passage)


## Conclusions

- Sample-based animation is promising for joint-ordering inferences (independent or correlated variables), but it is not uniformly superior: HOPs were substantially worse for estimating the mean of high-variance single distributions. **Evidence:** [PDF p. 15](../raw/hullman2015hypothetical.md#p015-b004) (passage); [PDF p. 23](../raw/hullman2015hypothetical.md#p023-b003) (passage)

## Limitations

- The authors knew little about the Mechanical Turk pool (likely above-average numeracy) and do not know how sub-populations would perform; the tasks may have been special (no single-variable inferences within multi-variable HOPs); plots were framed as observed samples rather than sampling distributions; not all static representations, tailored composite-variable displays, or static finite-outcome displays were tested; subjects were not asked to explain their strategies. **Provenance:** `authors`. **Evidence:** [PDF p. 18](../raw/hullman2015hypothetical.md#p018-b003) (passage); [PDF p. 19](../raw/hullman2015hypothetical.md#p019-b002) (passage)
- Only one frame rate (400 ms, chosen from pilots) was used; the authors identify frame rate and the number of frames viewed as open questions that affect the precision of HOP estimates. **Provenance:** `authors`. **Evidence:** [PDF p. 20](../raw/hullman2015hypothetical.md#p020-b002) (passage); [PDF p. 20](../raw/hullman2015hypothetical.md#p020-b003) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
