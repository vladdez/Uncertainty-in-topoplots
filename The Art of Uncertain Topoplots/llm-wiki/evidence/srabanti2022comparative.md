---
id: "srabanti2022comparative"
title: "A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data"
source_type: "technique adaptation plus in-person between-subjects user study (probability quantification tasks on maps)"
topics: ["geospatial uncertainty", "distribution visualization", "sample-based uncertainty", "hypothetical outcome plots", "quantile dotplots", "interactive graphics", "animated uncertainty", "animation versus static displays", "confidence", "task dependence"]
---

# Research evidence: A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data

[Concise summary](../summaries/srabanti2022comparative.md) · [Paper index](../index/srabanti2022comparative.md) · [Full extracted text](../raw/srabanti2022comparative.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** technique adaptation plus in-person between-subjects user study (probability quantification tasks on maps)  
**Evidence topics:** `geospatial uncertainty`, `distribution visualization`, `sample-based uncertainty`, `hypothetical outcome plots`, `quantile dotplots`, `interactive graphics`, `animated uncertainty`, `animation versus static displays`, `confidence`, `task dependence`

## Research question

- How well do three map adaptations of distribution displays (distribution dot map, hypothetical outcome maps, distribution interaction map) support probability quantification tasks on geographical regions, in accuracy, completion time and confidence, and how do distance, size and variance of the compared regions affect the comparison task? **Evidence:** [PDF p. 1](../raw/srabanti2022comparative.md#p001-b007) (passage); [PDF p. 2](../raw/srabanti2022comparative.md#p002-b003) (passage); [PDF p. 11](../raw/srabanti2022comparative.md#p011-b004) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b003) (passage)

## Contributions

- Defines four probabilistic analytical tasks for regional data (retrieve value, find extremes, compare distributions, estimate mean), adapts quantile-dot-plot, HOP and interactive-annotation ideas to choropleth-style maps (DDM, HOM, DIM), and compares them in a user study. **Evidence:** [PDF p. 2](../raw/srabanti2022comparative.md#p002-b003) (passage); [PDF p. 7](../raw/srabanti2022comparative.md#p007-b003) (passage); [PDF p. 7](../raw/srabanti2022comparative.md#p007-b009) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b008) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | In-person between-subjects study; each participant was randomly assigned to one technique. Four parts: demographics questionnaire; tutorial ending with a comprehension question comparing two regions; main questionnaire of 26 questions in random order (13 per data set: 3 retrieve value, 2 find extremes, 7 compare distributions, 1 estimate mean); final comments. Think-aloud comments were recorded during sessions. Comparison questions were chosen manually to contrast near vs far regions, small vs large regions and low vs high variance (two questions per factor plus one without these factors per data set). A pilot study set HOM speed and the number of DDM dots. |
| Sample | 78 participants (52 male, 26 female), 26 per technique. All had at least a bachelor's degree (46 a graduate degree) and had attended at least one undergraduate statistics course. Experience in statistics: 49 (DDM 12, HOM 20, DIM 17); in visualization: 54 (16, 17, 21). None colour-blind or familiar with the techniques. Recruitment source, age and payment: not reported. |
| Conditions | Distribution Dot Map: dots on a grid inside each region, positioned at random, each coloured by one sampled value; dot count proportional to region area. Hypothetical Outcome Maps: animated choropleth maps, each frame a sample of the regional distributions (joint samples by month for the taxi data), fixed colour map, 660 ms per frame. Distribution Interaction Map: a slider sets an interval and the map shows P(c1 <= X <= c2) per region (retrieve value, find extremes); double-clicking a region colours the others by P(X_A <= X_i) (compare); no dedicated interaction for the mean. All three show a colour scale at the bottom right; web application built with D3, Leaflet and Turf. Data: monthly rainfall 2016-2018 for 184 cities in Pernambuco, Brazil (36 values per city), and 7,991,059 taxi trips in 29 Midtown Manhattan regions aggregated by month (12 values per region). |
| Measurements | Answer (typed probability 0-100, or a region chosen from an alphabetical drop-down for find extremes), completion time, and confidence on a five-point scale from 'completely uncertain' to 'completely certain', for every question. Accuracy as relative estimation error; for find extremes, |t_X - t_R| / t_R between the chosen and the true extreme region's probability. Qualitative comments at the end and by think-aloud. |
| Analysis | Kolmogorov-Smirnov tests rejected normality; Kruskal-Wallis tests across the three groups, followed by pairwise Mann-Whitney-Wilcoxon tests; significance at p <= 0.01 after Bonferroni correction. Test statistics, exact p-values, effect sizes and numeric medians are not reported. Whether repeated responses of one participant were treated as independent observations is not reported. |
| Evidence | [PDF p. 9](../raw/srabanti2022comparative.md#p009-b006) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b007) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b009) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b014) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b017) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b018) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b002) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b003) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b006) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b008) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b003) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b004) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b006) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b011) (passage); [PDF p. 15](../raw/srabanti2022comparative.md#p015-b008) (passage) |

## Claim-level evidence

<a id="claim-srabanti-three-techniques"></a>

### srabanti-three-techniques

**Type:** `descriptive_documentation`  
**Claim:** The study compared three choropleth-based techniques for regional probability distributions. DDM draws randomly placed, non-overlapping dots on a grid inside each region, each coloured by a sampled value, so tasks become estimating the share of dots of a colour. HOM animates choropleth maps whose frames are samples of the distributions. DIM provides interactions that compute the asked probability and show it as a choropleth; it has no dedicated interaction for the mean.  
**Quantitative detail:** HOM frame time 660 ms (400 ms suggested by Hullman et al. was too fast in a pilot). Number of dots per DDM region proportional to region area; exact number not reported.  
**Evidence:** [Figure 1, PDF p. 2](../raw/srabanti2022comparative.md#p002-b007) (figure); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b002) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b003) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b004) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b006) (passage); [PDF p. 8](../raw/srabanti2022comparative.md#p008-b008) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b003) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b004) (passage)
<a id="claim-srabanti-tasks-and-data"></a>

### srabanti-tasks-and-data

**Type:** `descriptive_documentation`  
**Claim:** Participants answered probability questions about highlighted regions: probability of a value in an interval (retrieve value), the region with the highest or lowest such probability (find extremes), the probability that one region's value is smaller than another's (compare distributions), and the mean of a region (estimate mean). The data were monthly rainfall in Pernambuco cities and monthly taxi trips in Midtown Manhattan regions.  
**Quantitative detail:** 26 questions: per data set 3 retrieve value, 2 find extremes, 7 compare, 1 estimate mean. 184 rainfall regions (36 values each); 29 taxi regions (12 values each).  
**Evidence:** [PDF p. 7](../raw/srabanti2022comparative.md#p007-b003) (passage); [PDF p. 7](../raw/srabanti2022comparative.md#p007-b004) (passage); [PDF p. 7](../raw/srabanti2022comparative.md#p007-b005) (passage); [PDF p. 7](../raw/srabanti2022comparative.md#p007-b006) (passage); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b009) (passage); [Table 1, PDF p. 10](../raw/srabanti2022comparative.md#p010-b015) (table); [Figure 3, PDF p. 10](../raw/srabanti2022comparative.md#p010-b013) (figure); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b017) (passage)
<a id="claim-srabanti-design-sample"></a>

### srabanti-design-sample

**Type:** `descriptive_documentation`  
**Claim:** The study was run in person and between subjects: each of 78 participants used one technique after a tutorial and a comprehension question. All participants had at least a bachelor's degree and had attended an undergraduate statistics course. Answer, completion time and five-point confidence were recorded for every question.  
**Quantitative detail:** N = 78 (52 male, 26 female), 26 per technique; 46 with a graduate degree; statistics experience 49 (DDM 12, HOM 20, DIM 17); visualization experience 54 (16, 17, 21). Recruitment source not reported.  
**Evidence:** [PDF p. 9](../raw/srabanti2022comparative.md#p009-b006) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b014) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b018) (passage)
<a id="claim-srabanti-analysis"></a>

### srabanti-analysis

**Type:** `methodological_claim`  
**Claim:** Because the data were not normal by Kolmogorov-Smirnov tests, the authors used Kruskal-Wallis tests across groups and pairwise Mann-Whitney-Wilcoxon tests, with significance at p <= 0.01 after Bonferroni correction. Accuracy is reported as relative estimation error so that it does not depend on the data set.  
**Quantitative detail:** Alpha 0.01 after Bonferroni correction. Test statistics, exact p-values and effect sizes not reported.  
**Evidence:** [PDF p. 12](../raw/srabanti2022comparative.md#p012-b006) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b011) (passage)
<a id="claim-srabanti-hypotheses"></a>

### srabanti-hypotheses

**Type:** `descriptive_documentation`  
**Claim:** The authors hypothesized that DIM would be most accurate (H1), equally fast or faster (H2) and give higher confidence (H3) for retrieve value, find extremes and compare; that HOM would best support estimating the mean (H4); and that distance, size and variance of regions would reduce comparison accuracy for DDM and HOM (H5). They describe DIM as a baseline for the ideal case and expected DDM and HOM to perform similarly.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 11](../raw/srabanti2022comparative.md#p011-b004) (passage); [PDF p. 11](../raw/srabanti2022comparative.md#p011-b006) (passage); [PDF p. 11](../raw/srabanti2022comparative.md#p011-b007) (passage); [PDF p. 11](../raw/srabanti2022comparative.md#p011-b009) (passage); [PDF p. 11](../raw/srabanti2022comparative.md#p011-b011) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b003) (passage)
<a id="claim-srabanti-retrieve-value"></a>

### srabanti-retrieve-value

**Type:** `empirical_finding`  
**Claim:** In the retrieve value task, DIM had the smallest relative errors, significantly lower than DDM and HOM. Completion time was 'on the whole' shorter with DIM, and DDM and HOM had significantly higher outliers. DIM had significantly higher confidence. In the Discussion the authors report median relative errors above 0.25 for both DDM and HOM in this task.  
**Quantitative detail:** Confidence rating 5 (read from Figure 4, responses): DIM 116/156, HOM 40/156, DDM 32/156; the text says more than two-thirds of DIM participants versus less than one-third in the other groups. Numeric error and time medians not reported; no pairwise time test reported for HOM versus DDM.  
**Evidence:** [PDF p. 12](../raw/srabanti2022comparative.md#p012-b007) (passage); [Figure 4, PDF p. 12](../raw/srabanti2022comparative.md#p012-b010) (figure); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b003) (passage)
<a id="claim-srabanti-find-extremes"></a>

### srabanti-find-extremes

**Type:** `empirical_finding`  
**Claim:** In the find extremes task, DIM had the lowest relative error, significantly lower than HOM and DDM, and significantly higher confidence. In the rainfall data DDM and HOM had similar errors; in the taxi data HOM had a smaller error than DDM, which the authors attribute to the small, rectangular Manhattan regions leaving little space for dots and to low variation in the taxi data. No test is reported for the data-set difference, and completion-time results for this task are not reported in the text.  
**Quantitative detail:** Confidence rating 5 (read from Figure 5): DIM 64/104, DDM 37/104, HOM 28/104. Numeric medians not reported.  
**Evidence:** [PDF p. 12](../raw/srabanti2022comparative.md#p012-b012) (passage); [PDF p. 13](../raw/srabanti2022comparative.md#p013-b002) (passage); [PDF p. 13](../raw/srabanti2022comparative.md#p013-b006) (passage); [Figure 5, PDF p. 13](../raw/srabanti2022comparative.md#p013-b005) (figure)
<a id="claim-srabanti-compare"></a>

### srabanti-compare

**Type:** `empirical_finding`  
**Claim:** In the compare distributions task, DIM had significantly lower relative error and the lowest completion time; time differed significantly for all pairs except DDM and HOM. Confidence differed significantly across groups and between pairs, with DIM highest.  
**Quantitative detail:** Ratings 4 or 5 (read from Figure 6): DIM 243/312, DDM 143/312, HOM 113/312; the text says over two-thirds for DIM. Each technique's bar sums to 312 responses (12 per participant), although the design lists 14 comparison questions per participant; not explained. Pairwise error tests not detailed.  
**Evidence:** [PDF p. 13](../raw/srabanti2022comparative.md#p013-b007) (passage); [Figure 6, PDF p. 13](../raw/srabanti2022comparative.md#p013-b011) (figure); [PDF p. 9](../raw/srabanti2022comparative.md#p009-b009) (passage)
<a id="claim-srabanti-estimate-mean"></a>

### srabanti-estimate-mean

**Type:** `empirical_finding`  
**Claim:** In the estimate mean task, DIM, which had no dedicated interaction for it, had the largest relative error, the longest completion time and the lowest confidence. Error differed significantly between all pairs except DIM and DDM, so HOM was significantly more accurate than both. Time and confidence differed significantly between all pairs except DDM and HOM.  
**Quantitative detail:** Confidence (read from Figure 7, responses): DIM rating 1 in 20/52; ratings 4 or 5: HOM 22/52, DDM 25/52, DIM 13/52. Numeric medians not reported.  
**Evidence:** [PDF p. 13](../raw/srabanti2022comparative.md#p013-b012) (passage); [PDF p. 13](../raw/srabanti2022comparative.md#p013-b017) (passage); [PDF p. 14](../raw/srabanti2022comparative.md#p014-b002) (passage); [Figure 7, PDF p. 13](../raw/srabanti2022comparative.md#p013-b016) (figure); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b004) (passage)
<a id="claim-srabanti-distance-effect"></a>

### srabanti-distance-effect

**Type:** `empirical_finding`  
**Claim:** In comparison questions, a greater distance between the two regions significantly increased relative error for DDM (the far-distance median exceeded the upper quartile of the near-distance condition) and similarly for HOM. Distance did not affect DIM error (median 0 in both conditions). No technique showed a significant distance effect on completion time or confidence.  
**Quantitative detail:** MWW tests; statistics and p-values not reported.  
**Evidence:** [PDF p. 14](../raw/srabanti2022comparative.md#p014-b004) (passage); [PDF p. 14](../raw/srabanti2022comparative.md#p014-b005) (passage); [Figure 8, PDF p. 14](../raw/srabanti2022comparative.md#p014-b011) (figure)
<a id="claim-srabanti-size-variance-effects"></a>

### srabanti-size-variance-effects

**Type:** `empirical_finding`  
**Claim:** Over both data sets, region size and data variance had no significant effect on relative error or completion time for any technique. In the taxi data alone, DDM errors were significantly smaller for large regions and for large-variance regions.  
**Quantitative detail:** MWW tests; statistics and p-values not reported.  
**Evidence:** [PDF p. 14](../raw/srabanti2022comparative.md#p014-b012) (passage); [Figure 9, PDF p. 14](../raw/srabanti2022comparative.md#p014-b018) (figure); [PDF p. 14](../raw/srabanti2022comparative.md#p014-b019) (passage); [Figure 10, PDF p. 15](../raw/srabanti2022comparative.md#p015-b006) (figure)
<a id="claim-srabanti-participant-comments"></a>

### srabanti-participant-comments

**Type:** `empirical_finding`  
**Claim:** DIM users were mostly positive but some distrusted answers that felt too easy and double-checked them, and several mentioned doubt with the mean. DDM users found estimating dot proportions hard, began counting and needed to zoom and pan, and found distant regions harder. HOM users found the many changing regions tiring and distracting, reported low confidence, and found distant or similar regions hard to compare.  
**Quantitative detail:** Qualitative; numbers of participants making each comment not reported.  
**Evidence:** [PDF p. 15](../raw/srabanti2022comparative.md#p015-b008) (passage); [PDF p. 15](../raw/srabanti2022comparative.md#p015-b009) (passage); [PDF p. 15](../raw/srabanti2022comparative.md#p015-b010) (passage); [PDF p. 15](../raw/srabanti2022comparative.md#p015-b011) (passage)
<a id="claim-srabanti-justified-confidence"></a>

### srabanti-justified-confidence

**Type:** `author_interpretation`  
**Claim:** The authors conclude that DIM combined high confidence with good performance ('justified confidence') for retrieve value, find extremes and compare, because the interaction quantifies the probability exactly while DDM and HOM rely on counting or memory. They judge the DDM and HOM errors likely unsuitable for real applications, and say spatial distance limits DDM and HOM for comparisons.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 16](../raw/srabanti2022comparative.md#p016-b003) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b005) (passage); [PDF p. 2](../raw/srabanti2022comparative.md#p002-b008) (passage)
<a id="claim-srabanti-technique-tradeoffs"></a>

### srabanti-technique-tradeoffs

**Type:** `author_interpretation`  
**Claim:** The authors argue each technique has strengths: HOM is read naturally as an uncertain display and may suit non-experts (not tested), and it is the only one that can show correlation between regions; DIM may suit expert exploration; DDM alone supports visual aggregation over several regions but may lead users to read dot positions as real locations. DDM generally had the worst results in the study.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 16](../raw/srabanti2022comparative.md#p016-b008) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b009) (passage); [PDF p. 17](../raw/srabanti2022comparative.md#p017-b003) (passage)
<a id="claim-srabanti-background-quantification"></a>

### srabanti-background-quantification

**Type:** `theoretical_argument`  
**Claim:** The authors argue that summary-based displays, including geographical ones (transparency, texture, bivariate colour, glyphs, flicker), show whether uncertainty is present but do not let users quantify probabilities, whereas frequency-based displays (HOPs, quantile dot plots) and task-specific interactions do. They state that prior geographical evaluations used tasks of finding and ranking uncertainty levels rather than probability quantification.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/srabanti2022comparative.md#p001-b009) (passage); [PDF p. 2](../raw/srabanti2022comparative.md#p002-b002) (passage); [PDF p. 3](../raw/srabanti2022comparative.md#p003-b006) (passage); [PDF p. 4](../raw/srabanti2022comparative.md#p004-b003) (passage); [PDF p. 4](../raw/srabanti2022comparative.md#p004-b008) (passage); [PDF p. 5](../raw/srabanti2022comparative.md#p005-b004) (passage); [PDF p. 5](../raw/srabanti2022comparative.md#p005-b005) (passage)


## Conclusions

- Interactive quantification (DIM) gave the most accurate, fastest and most confident answers for the tasks it supported, and was unaffected by region distance; HOM was most accurate for estimating the mean, where DIM did worst. Frequency-based maps (DDM, HOM) produced large errors and were hurt by distance in comparisons, but the authors see uses for each: HOM for natural uncertainty reading and correlation, DDM for spatial aggregation. **Evidence:** [PDF p. 16](../raw/srabanti2022comparative.md#p016-b003) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b004) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b005) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b008) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b009) (passage); [PDF p. 17](../raw/srabanti2022comparative.md#p017-b003) (passage)

## Limitations

- The authors note that the influence of the number of regions was unclear, that DDM sampling, dot size and dot ordering were not varied, that only a limited set of geographical regions and data sets was used, and that size and variance effects need studies with more levels of these factors. Other displays (bivariate maps, cartograms, dasymetric maps) and decision-making outcomes were not tested. **Provenance:** `authors`. **Evidence:** [PDF p. 16](../raw/srabanti2022comparative.md#p016-b005) (passage); [PDF p. 17](../raw/srabanti2022comparative.md#p017-b004) (passage); [PDF p. 17](../raw/srabanti2022comparative.md#p017-b005) (passage)
- DIM computed the answer for three of the four tasks, so its advantage there compares automated quantification with visual estimation, as the authors acknowledge by calling DIM a baseline. Results are reported only as significant or not at alpha 0.01, with box plots; test statistics, exact p-values, effect sizes and numeric medians are missing, and it is not stated whether the tests used participant-level or response-level data (the confidence counts are response-level, e.g. 156 = 26 x 6 per technique for retrieve value). The Discussion states DIM had lower completion time for find extremes, but no time result for that task is given; for retrieve value only 'on the whole shorter' times and significantly higher outliers for DDM and HOM are reported. The Discussion also says HOM had lower completion time for the mean, but the HOM-DDM time difference was not significant. Participants were all graduates with statistics coursework; recruitment source, age and payment are not reported. One between-subjects sample of 26 per technique. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 11](../raw/srabanti2022comparative.md#p011-b006) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b006) (passage); [PDF p. 12](../raw/srabanti2022comparative.md#p012-b007) (passage); [PDF p. 13](../raw/srabanti2022comparative.md#p013-b012) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b003) (passage); [PDF p. 16](../raw/srabanti2022comparative.md#p016-b004) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b018) (passage)
- The confidence bars of Figure 6 (compare distributions) sum to 312 responses per technique (12 per participant), whereas the design lists 7 comparison questions per data set (14 per participant). The paper does not explain the difference. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 9](../raw/srabanti2022comparative.md#p009-b009) (passage); [PDF p. 13](../raw/srabanti2022comparative.md#p013-b007) (passage)
- The raw extraction of Figures 4-10 splits the box plots and the counts in the stacked confidence bars into many small blocks with run-together numbers (e.g. '62 13 19 116' for DIM 6, 2, 13, 19, 116 in Figure 4); counts and row order (HOM, DDM, DIM from the top) were read from the rendered PDF. Figure 3 map labels are extracted as font-encoded garbage on PDF page 10. The first-page citation box is interleaved with the Introduction text. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 12](../raw/srabanti2022comparative.md#p012-b008) (passage); [PDF p. 10](../raw/srabanti2022comparative.md#p010-b001) (passage); [PDF p. 1](../raw/srabanti2022comparative.md#p001-b009) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
