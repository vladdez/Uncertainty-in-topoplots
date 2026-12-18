---
id: "sanyal2009user"
title: "A User Study to Compare Four Uncertainty Visualization Methods for 1D and 2D Datasets"
source_type: "controlled comparative user study"
topics: ["uncertainty encoding comparison", "task dependence", "perceptual evaluation"]
---

# Research evidence: A User Study to Compare Four Uncertainty Visualization Methods for 1D and 2D Datasets

[Concise summary](../summaries/sanyal2009user.md) · [Paper index](../index/sanyal2009user.md) · [Full extracted text](../raw/sanyal2009user.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** controlled comparative user study  
**Evidence topics:** `uncertainty encoding comparison`, `task dependence`, `perceptual evaluation`

## Research question

- How do four common uncertainty encodings perform for search and counting tasks on one- and two-dimensional data? **Evidence:** [PDF p. 1](../raw/sanyal2009user.md#p001-b004) (passage)

## Contributions

- Directly compares error bars, uncertainty-scaled glyphs, color-mapped glyphs, and uncertainty color-mapped on a data surface across task and dimensionality. **Evidence:** [PDF p. 1](../raw/sanyal2009user.md#p001-b004) (passage); [PDF p. 2](../raw/sanyal2009user.md#p002-b017) (passage)
- Proposes an uncertainty evaluation framework (data dimension x technique, with time) and a method for generating synthetic data with random and systematic uncertainty. **Evidence:** [PDF p. 2](../raw/sanyal2009user.md#p002-b003) (passage); [PDF p. 3](../raw/sanyal2009user.md#p003-b012) (passage); [PDF p. 9](../raw/sanyal2009user.md#p009-b003) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Within-participant comparative user study: 4 techniques x 4 tasks, separately for 1D and 2D data, preceded by a 3-person trial run and a 6-person pilot. |
| Sample | Main study N=27 (36 recruited overall: 3 trial run, 6 pilot, 27 main; 27 male and 9 female across all 36); mostly graduate and undergraduate students of Mississippi State University plus two senior researchers; none reported color-blindness; paid $10. |
| Conditions | Synthetic data: twelve 1D datasets (40-value arrays, four feature layouts x three uncertainty levels k=0.5, 1.0, 1.5) and twelve 2D datasets (25x25 grids), with random uncertainty from 50 simulated observation sets and systematic biases as 'uncertainty features'. Techniques: error bars, glyph size, glyph color (saturated blue = low, unsaturated blue = high uncertainty), and color-mapping of the data surface; greyscale otherwise, 800x800-pixel display, 2D surfaces rotated 30 degrees. Tasks: count data features, count uncertainty features (4 fixed answer choices), find the location of least or of most uncertainty in a marked region (correct if within the bottom or top 10th percentile). 96 questions per participant (48 1D, 48 2D) in shuffled order. |
| Measurements | Accuracy score (1 correct, 0 incorrect; maximum 3 per technique x task x dimensionality) and response time in milliseconds. |
| Analysis | 4x4 full-factorial ANOVA per dimensionality, followed by 8 one-way ANOVAs (techniques within task; tasks within technique) with pairwise contrasts at Bonferroni alpha=.0083 and unequal-variance t-tests. Response times were shown graphically only, not analyzed statistically. |
| Evidence | [PDF p. 3](../raw/sanyal2009user.md#p003-b015) (passage); [PDF p. 4](../raw/sanyal2009user.md#p004-b008) (passage); [PDF p. 4](../raw/sanyal2009user.md#p004-b009) (passage); [PDF p. 4](../raw/sanyal2009user.md#p004-b012) (passage); [PDF p. 4](../raw/sanyal2009user.md#p004-b016) (passage); [PDF p. 5](../raw/sanyal2009user.md#p005-b007) (passage); [PDF p. 6](../raw/sanyal2009user.md#p006-b004) (passage); [PDF p. 6](../raw/sanyal2009user.md#p006-b014) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b003) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b005) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b007) (passage) |

## Claim-level evidence

<a id="claim-sanyal-task-interaction"></a>

### sanyal-task-interaction

**Type:** `empirical_finding`  
**Claim:** Relative effectiveness of the four encodings depended on the task: the technique x task interaction was significant for both 1D and 2D data, and the authors found no consistent order among the techniques across tasks. In 1D, glyph size was best for finding least-uncertain locations, glyph color and surface color beat glyph size for most-uncertain locations, and the two counting tasks showed no significant differences; in 2D, surface color was significantly better than all three other techniques for least-uncertain search and for counting uncertainty features, better than glyph size and error bars for most-uncertain search, but worse than all three others for counting data features.  
**Quantitative detail:** N=27; 1D interaction F(9,416)=9.968, p<.0001; 2D interaction F(9,416)=7.818, p<.0001. One-way ANOVAs (Table 1): 1D SLU F(3,104)=16.176, SHU F(3,104)=13.874; 2D SLU F(3,104)=6.775, SHU F(3,104)=48.144, CUF F(3,104)=7.534, CDF F(3,104)=25.910 (all p<.0001); 1D CUF and CDF no significant difference. Pairwise alpha=.0083 (Bonferroni).  
**Evidence:** [PDF p. 1](../raw/sanyal2009user.md#p001-b004) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b004) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b012) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b013) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b014) (passage); [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage)
<a id="claim-sanyal-error-bars"></a>

### sanyal-error-bars

**Type:** `empirical_finding`  
**Claim:** Error bars consistently underperformed: the authors report that error bars performed significantly worse than the other techniques in both 1D and 2D even though they took substantially more time to answer. This is not uniform across every pairwise contrast: Table 1 also lists error bars as significantly better than surface color for 1D least-uncertain search and for 2D data-feature counting. The authors suggest the smaller area of error bars relative to glyphs, or data density, as possible explanations.  
**Quantitative detail:** Mean accuracy scores (max 3) for error bars were the lowest in both datasets (about 1.28 in 1D and about 0.8 in 2D, read from Figs. 10a and 11a), with the longest mean response times (Figs. 10b, 11b). Per-technique means are shown only graphically.  
**Evidence:** [PDF p. 1](../raw/sanyal2009user.md#p001-b004) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b009) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b010) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b012) (passage); [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage)
<a id="claim-sanyal-dimensionality"></a>

### sanyal-dimensionality

**Type:** `empirical_finding`  
**Claim:** Accuracy was higher for 1D than 2D tasks, and 2D tasks took consistently longer to answer.  
**Quantitative detail:** Shown graphically only (Fig. 9: mean score about 1.38 for 1D vs about 1.2 for 2D; mean time about 10.5 s vs about 13.5 s); no test statistics reported.  
**Evidence:** [PDF p. 8](../raw/sanyal2009user.md#p008-b018) (passage); [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage)
<a id="claim-sanyal-search-asymmetry"></a>

### sanyal-search-asymmetry

**Type:** `empirical_finding`  
**Claim:** Searching for locations of high and of low uncertainty differed significantly despite being designed as equivalent: in 1D, finding the least-uncertain location was clearly easiest with glyph size, while finding the most-uncertain location was easier with glyph color; in 2D, searching for high uncertainty was consistently easier than searching for low uncertainty for all techniques except error bars, where searching for low uncertainty was significantly easier. The authors interpret this as a non-linear perceptual mapping between uncertainty and the visual variables.  
**Quantitative detail:** Table 2 pairwise contrasts at Bonferroni alpha=.0083 (e.g., 1D glyph size F(3,104)=13.499; 2D surface color F(3,104)=36.356; p<.0001).  
**Evidence:** [PDF p. 7](../raw/sanyal2009user.md#p007-b015) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b016) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b019) (passage)
<a id="claim-sanyal-surface-color"></a>

### sanyal-surface-color

**Type:** `author_interpretation`  
**Claim:** The authors argue that color-mapping uncertainty onto the data surface weakens the shape cue that carries data features, so although surface coloring worked well for other tasks it reduces awareness of the actual data; they regard glyph size and glyph color as a reasonable trade-off.  
**Quantitative detail:** 2D counting data features: glyph size, glyph color and error bars each significantly better than surface color (Table 1, alpha=.0083).  
**Evidence:** [PDF p. 8](../raw/sanyal2009user.md#p008-b014) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b012) (passage)


## Conclusions

- The authors could not identify clear winners or a consistent order among the four techniques; effectiveness depended highly on the task. They conclude that error bars consistently performed poorly, surface coloring worked well except for counting 2D data features, and glyph size and glyph color were reasonable, and they suggest reconsidering the almost universal use of error bars. **Evidence:** [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b021) (passage)
- Encoding choice should be evaluated against both the task and the dimensional structure of the data (curator summary). **Evidence:** [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage)

## Limitations

- Two sentences of the paper are at odds with its Table 1: page 8 says surface coloring performed reasonably well except for counting uncertainty features, but Table 1, the next sentences and the conclusion name data features; page 7 says error bars were significantly worse than all other techniques, but they beat surface color in two contrasts. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 7](../raw/sanyal2009user.md#p007-b009) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b012) (passage); [PDF p. 8](../raw/sanyal2009user.md#p008-b014) (passage); [PDF p. 9](../raw/sanyal2009user.md#p009-b002) (passage)
- The authors note that only synthetic, normally distributed data were used; no tests were run on real data or other distributions because of time constraints. **Provenance:** `authors`. **Evidence:** [PDF p. 4](../raw/sanyal2009user.md#p004-b010) (passage)
- Error-bar and glyph sizes were tested only in the pilot, which had 4 usable participants (of 6); the authors suggest testing other sizes and glyph shapes. Response times were not analyzed statistically. **Provenance:** `authors`. **Evidence:** [PDF p. 6](../raw/sanyal2009user.md#p006-b010) (passage); [PDF p. 6](../raw/sanyal2009user.md#p006-b011) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b007) (passage); [PDF p. 7](../raw/sanyal2009user.md#p007-b009) (passage)
- The glyph-color and surface-color mappings used saturated blue for low and unsaturated blue for high uncertainty; results may not transfer to other color mappings, to continuous scalp maps, or to non-student populations. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 4](../raw/sanyal2009user.md#p004-b016) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
