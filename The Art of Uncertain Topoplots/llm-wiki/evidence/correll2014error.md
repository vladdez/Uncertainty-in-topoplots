---
id: "correll2014error"
title: "Error Bars Considered Harmful: Exploring Alternate Encodings for Mean and Error"
source_type: "crowdsourced controlled experiments"
topics: ["error bars", "within-the-bar bias", "confidence"]
---

# Research evidence: Error Bars Considered Harmful: Exploring Alternate Encodings for Mean and Error

[Concise summary](../summaries/correll2014error.md) · [Paper index](../index/correll2014error.md) · [Full extracted text](../raw/correll2014error.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** crowdsourced controlled experiments  
**Evidence topics:** `error bars`, `within-the-bar bias`, `confidence`

## Research question

- How do conventional error bars and alternative distributional encodings affect probability judgments, inferential strategy, and confidence? **Evidence:** [PDF p. 1](../raw/correll2014error.md#p001-b022) (passage)

## Contributions

- Tests behavioral consequences of bar-plus-error, modified-box, gradient, and violin encodings rather than assuming statistical equivalence implies perceptual equivalence. **Evidence:** [PDF p. 1](../raw/correll2014error.md#p001-b020) (passage); [PDF p. 1](../raw/correll2014error.md#p001-b022) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Three crowdsourced experiments on Amazon Mechanical Turk (one-sample judgments, textual one-sample judgments, two-sample judgments); mixed design with encoding and problem framing between subjects and means and margins of error within subjects; 36 graphs per participant. |
| Sample | 240 participants in the presented experiments (102 male, 138 female; mean age 33.3, SD 10.2), 368 including piloting; North American Turkers. One-sample: 96 (8 per framing x graph type); textual: 48 (24 per graph type); two-sample: 96 (8 per framing x graph type). |
| Conditions | Bar chart with 95% t-CI error bars, modified box plot (50% and 95% t-CIs), gradient plot (cdf as transparency), violin plot (pdf as width); election, weather, or financial framing; 6 margins of error. Textual experiment: bar chart with error bars and outcome in text vs bar chart without error bars with margin of error in text (election framing only). The design text for the one- and two-sample experiments lists three between-subjects encodings, but their results report four graph types including box plots. |
| Measurements | Prediction direction (strategy adherence), confidence (1-7), likelihood of a proposed outcome (1-7) in one-sample tasks, and predicted outcome magnitude (effect size) in two-sample tasks. |
| Analysis | Two-way ANCOVAs (one-way in the two-sample experiment) with participant variance and problem frame as covariates; Tukey HSD post-hoc tests; a Student's t-test for strategy adherence in the textual experiment. |
| Evidence | [PDF p. 1](../raw/correll2014error.md#p001-b020) (passage); [PDF p. 4](../raw/correll2014error.md#p004-b004) (passage); [PDF p. 5](../raw/correll2014error.md#p005-b002) (passage); [PDF p. 5](../raw/correll2014error.md#p005-b009) (passage); [PDF p. 7](../raw/correll2014error.md#p007-b009) (passage); [PDF p. 7](../raw/correll2014error.md#p007-b014) (passage); [PDF p. 8](../raw/correll2014error.md#p008-b030) (passage); [PDF p. 8](../raw/correll2014error.md#p008-b031) (passage) |

## Claim-level evidence

<a id="claim-correll-within-bar"></a>

### correll-within-bar

**Type:** `empirical_finding`  
**Claim:** In one-sample judgments, bar-chart users judged proposed outcomes below the mean (inside the bar) significantly likelier than those above; this difference was not significant for the symmetric encodings (box, violin, gradient).  
**Quantitative detail:** Dot position x encoding interaction on perceived likelihood F(2,2)=21.3, p<0.0001 (degrees of freedom as printed); Tukey HSD significant for bar charts only. One-sample experiment N=96.  
**Evidence:** [Fig. 5, PDF p. 6](../raw/correll2014error.md#p006-b013) (figure); [PDF p. 6](../raw/correll2014error.md#p006-b014) (passage)
<a id="claim-correll-confidence"></a>

### correll-confidence

**Type:** `empirical_finding`  
**Claim:** Confidence followed statistical expectation in aggregate: in one-sample judgments it correlated with the relevant cdf value, and in two-sample judgments it decreased gradually with p-value rather than showing a threshold at p=0.05.  
**Quantitative detail:** One-sample: cdf main effect on confidence F(1,3359)=55.6, p<0.0001; R2=0.805, beta=6.78. Two-sample: p-value main effect F(1,3424)=49.4, p<0.0001; R2=0.66, beta=-8.30.  
**Evidence:** [PDF p. 6](../raw/correll2014error.md#p006-b014) (passage); [Fig. 8, PDF p. 8](../raw/correll2014error.md#p008-b023) (figure); [PDF p. 8](../raw/correll2014error.md#p008-b031) (passage)
<a id="claim-correll-strategy-adherence"></a>

### correll-strategy-adherence

**Type:** `empirical_finding`  
**Claim:** In one-sample judgments, participants followed the expected strategy more often and were more confident with the alternative encodings than with bar charts; gradient and violin plots gave higher confidence than bar charts and box plots.  
**Quantitative detail:** Expected strategy followed in 87.1% of trials overall; violin 89.2%, gradient 88.5%, box 87.4% vs bar 83.2% (Tukey HSD). Graph type on confidence F(3,2982)=7.46, p<0.0001; gradient M=5.12, violin M=5.06, bar and box M=4.86.  
**Evidence:** [PDF p. 5](../raw/correll2014error.md#p005-b009) (passage); [PDF p. 6](../raw/correll2014error.md#p006-b014) (passage)
<a id="claim-correll-textual-tradeoff"></a>

### correll-textual-tradeoff

**Type:** `empirical_finding`  
**Claim:** Moving the proposed outcome to text did not remove within-the-bar bias; moving both outcome and margin of error to text removed it but participants followed the expected strategy far less often while being more confident.  
**Quantitative detail:** N=48 (24 per graph type). Expected strategy 91.6% with visual error bars vs 62.2% with textual margins of error; confidence M=5.4 without vs 4.9 with visual error bars, F(1,1717)=64.8, p<0.0001; graph type x above/below interaction F(1,1717)=15.3, p<0.0001, difference only with visual error bars (M=3.9 vs 3.1).  
**Evidence:** [PDF p. 7](../raw/correll2014error.md#p007-b011) (passage); [Fig. 7, PDF p. 7](../raw/correll2014error.md#p007-b013) (figure)
<a id="claim-correll-bar-effect-size"></a>

### correll-bar-effect-size

**Type:** `empirical_finding`  
**Claim:** In two-sample judgments, bar-chart users predicted larger effect sizes and were more confident than users of other encodings, including for differences that would not pass a t-test at 0.05; strategy adherence did not differ among encodings.  
**Quantitative detail:** N=96. Strategy followed in 95.4% of trials, no encoding difference. Effect size: effect-size main effect F(1,3424)=1210; graph type F(3,3424)=23.1, p<0.0001; bar M=1.65, box and gradient M=1.54, violin M=1.43. Confidence: graph type F(3,3424)=3.38, p=0.018; bar M=5.21, gradient 5.07, box and violin 5.02; non-significant stimuli M=4.42 bar vs 4.15 others.  
**Evidence:** [PDF p. 8](../raw/correll2014error.md#p008-b031) (passage); [Fig. 9, PDF p. 8](../raw/correll2014error.md#p008-b031) (figure)
<a id="claim-correll-alternatives-recommendation"></a>

### correll-alternatives-recommendation

**Type:** `author_interpretation`  
**Claim:** The authors recommend gradient and violin plots as better alternatives to bar charts with error bars for inferential tasks, while noting that their data do not support one alternative over the other, that bar charts remain useful for some tasks such as ratio comparison, and that the practical size of the improvements is hard to determine.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/correll2014error.md#p001-b022) (passage); [PDF p. 9](../raw/correll2014error.md#p009-b002) (passage)


## Conclusions

- Error-bar design is not neutral: symmetric, visually continuous encodings (gradient and violin plots) mitigated within-the-bar bias and binary interpretation in these tasks, although the two tested alternatives did not differ reliably and bar charts still suit some tasks. **Evidence:** [PDF p. 1](../raw/correll2014error.md#p001-b022) (passage); [PDF p. 9](../raw/correll2014error.md#p009-b002) (passage)

## Limitations

- Decision-making with real-world stakes was not covered; little qualitative or preference data was collected; few significant differences between the two proposed encodings; only one set of design choices (e.g. gradient opacity, color ramps) was tested; practical effect of the differences is hard to determine. **Provenance:** `authors`. **Evidence:** [PDF p. 9](../raw/correll2014error.md#p009-b002) (passage)
- Tasks used stylized polling, weather, and financial framings with crowdsourced lay participants; transfer to expert scientific judgments is not tested. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 4](../raw/correll2014error.md#p004-b004) (passage)
- The paper's design text lists three between-subjects encodings for the one- and two-sample experiments, while results report four graph types including box plots (and 96 = 8 x 3 framings x 4 types); one interaction is printed as F(2,2). **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 5](../raw/correll2014error.md#p005-b002) (passage); [PDF p. 5](../raw/correll2014error.md#p005-b009) (passage); [PDF p. 6](../raw/correll2014error.md#p006-b014) (passage); [PDF p. 7](../raw/correll2014error.md#p007-b014) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
