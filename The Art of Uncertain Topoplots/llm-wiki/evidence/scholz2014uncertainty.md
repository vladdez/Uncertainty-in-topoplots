---
id: "scholz2014uncertainty"
title: "Uncertainty in Geographic Data on Bivariate Maps: An Examination of Visualization Preference and Decision Making"
source_type: "survey experiment"
topics: ["bivariate maps", "preference", "decision making"]
---

# Research evidence: Uncertainty in Geographic Data on Bivariate Maps: An Examination of Visualization Preference and Decision Making

[Concise summary](../summaries/scholz2014uncertainty.md) · [Paper index](../index/scholz2014uncertainty.md) · [Full extracted text](../raw/scholz2014uncertainty.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** survey experiment  
**Evidence topics:** `bivariate maps`, `preference`, `decision making`

## Research question

- How do readers prefer and use fuzziness, lightness, transparency, and shape to represent uncertainty on bivariate geographic maps? **Evidence:** [PDF p. 1](../raw/scholz2014uncertainty.md#p001-b007) (passage); [PDF p. 4](../raw/scholz2014uncertainty.md#p004-b003) (passage)
- Does GIS knowledge and training affect map users' preferences and their use of uncertainty information in decision making? **Evidence:** [PDF p. 1](../raw/scholz2014uncertainty.md#p001-b007) (passage); [PDF p. 4](../raw/scholz2014uncertainty.md#p004-b003) (passage)

## Contributions

- Compares stated direction associations and preferences for four uncertainty variables with a decision task, and considers GIS knowledge as a moderator. **Evidence:** [PDF p. 4](../raw/scholz2014uncertainty.md#p004-b007) (passage); [PDF p. 5](../raw/scholz2014uncertainty.md#p005-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Two-part paper survey: Part 1 visualization task (direction question for each of four maps, then ranking of the four maps); Part 2 decision task (choose between two crop sites first on a prediction-only map, then on a map adding uncertainty via boundary fuzziness), plus attitude questions. Part 1 was completed before Part 2. |
| Sample | 72 undergraduate students from two World Geography, one Remote Sensing and two Advanced GIS classes (April 2012); 60 analyzed (28 Experienced GIS Users with three or more GIS-related classes, 32 GIS Novices with none); 12 with one or two classes excluded. Only 37 (17 experienced, 20 novices) gave valid preference rankings. |
| Conditions | Bivariate point-symbol maps of predicted annual precipitation for Texas weather stations (symbol size = mean 2001-2010 precipitation; standard deviation = uncertainty at three levels) with uncertainty shown by boundary fuzziness, color lightness, symbol shape (angularity), or symbol transparency; Part 1 legends gave no uncertainty key. |
| Measurements | Direction of each visual variable associated with high uncertainty; preference ranking of the four maps coded as scores 4 (most) to 1 (least); correctness of the site decision with and without uncertainty; perceived helpfulness and willingness to use uncertainty information. |
| Analysis | Kendall's coefficient of concordance on the 37 sets of preference scores; chi-square tests of homogeneity (with adjacent columns combined for small expected frequencies) comparing experienced users and novices; descriptive percentages. |
| Evidence | [PDF p. 4](../raw/scholz2014uncertainty.md#p004-b005) (passage); [PDF p. 4](../raw/scholz2014uncertainty.md#p004-b007) (passage); [PDF p. 5](../raw/scholz2014uncertainty.md#p005-b002) (passage); [PDF p. 5](../raw/scholz2014uncertainty.md#p005-b004) (passage); [PDF p. 6](../raw/scholz2014uncertainty.md#p006-b002) (passage); [PDF p. 8](../raw/scholz2014uncertainty.md#p008-b005) (passage) |

## Claim-level evidence

<a id="claim-scholz-preference"></a>

### scholz-preference

**Type:** `empirical_finding`  
**Claim:** Among valid rankings, fuzziness and lightness were preferred over transparency and shape, with significant agreement among participants; the order matched the order of agreement on which direction of each variable signals high uncertainty.  
**Quantitative detail:** N=37 valid rankings (of 60 analyzed); mean preference scores (4 = most preferred, 1 = least) 3.35 fuzziness, 2.97 lightness, 2.38 transparency, 1.30 shape; Kendall's coefficient of concordance p<=0.005.  
**Evidence:** [PDF p. 7](../raw/scholz2014uncertainty.md#p007-b004) (passage); [PDF p. 5](../raw/scholz2014uncertainty.md#p005-b004) (passage)
<a id="claim-scholz-decision"></a>

### scholz-decision

**Type:** `empirical_finding`  
**Claim:** When only predictions were shown, most participants judged the two places equally good; when uncertainty was added (fuzzier boundary at place a), most chose the less uncertain place b. Experienced GIS users decided correctly more often than novices in both conditions, but a chi-square test found no significant group difference.  
**Quantitative detail:** N=60. About 82% chose equality without uncertainty; about 70% chose place b with uncertainty. Correct decisions without uncertainty: experienced 25/28 (89%), novices 24/32 (75%); with uncertainty: experienced 21/28 (75%), novices 21/32 (66%) (Table 2); group difference not significant (test statistic not reported).  
**Evidence:** [PDF p. 8](../raw/scholz2014uncertainty.md#p008-b005) (passage); [Table 2, PDF p. 9](../raw/scholz2014uncertainty.md#p009-b003) (table)
<a id="claim-scholz-direction"></a>

### scholz-direction

**Type:** `empirical_finding`  
**Claim:** Most participants associated fuzzier boundaries, lighter color, more angular shape and more transparency with a high level of uncertainty, with much stronger agreement for fuzziness and lightness. More experienced GIS users than novices chose more transparent symbols for high uncertainty.  
**Quantitative detail:** N=60: fuzzier 92%, lighter 85%, more angular 66%, more transparent 68% (Figure 1); transparency: experienced 82% vs novices 56%.  
**Evidence:** [PDF p. 6](../raw/scholz2014uncertainty.md#p006-b006) (passage); [PDF p. 7](../raw/scholz2014uncertainty.md#p007-b002) (passage)
<a id="claim-scholz-gis-transparency"></a>

### scholz-gis-transparency

**Type:** `empirical_finding`  
**Claim:** Preference rankings did not differ significantly between experienced GIS users and novices for fuzziness, lightness and shape; for transparency they differed, with experienced users ranking it higher.  
**Quantitative detail:** Chi-square tests of homogeneity; transparency p<0.05; others not significant (N=37 valid rankings: 17 experienced, 20 novices; Table 1).  
**Evidence:** [PDF p. 7](../raw/scholz2014uncertainty.md#p007-b004) (passage); [Table 1, PDF p. 6](../raw/scholz2014uncertainty.md#p006-b003) (table)
<a id="claim-scholz-acceptance-gap"></a>

### scholz-acceptance-gap

**Type:** `empirical_finding`  
**Claim:** Most participants reported that uncertainty information was helpful and that they would use it, more than the share who made the correct decision with the uncertainty map; the authors read this as a gap between acceptance of uncertainty maps and the ability to use them.  
**Quantitative detail:** N=60: 57/60 (about 95%) very or somewhat helpful (Table 3); 55/60 (92%) willing to use (Table 4); 42/60 (70%) correct with uncertainty (Table 2).  
**Evidence:** [PDF p. 9](../raw/scholz2014uncertainty.md#p009-b004) (passage); [Table 3, PDF p. 9](../raw/scholz2014uncertainty.md#p009-b005) (table); [Table 4, PDF p. 9](../raw/scholz2014uncertainty.md#p009-b006) (table)


## Conclusions

- The authors conclude that boundary fuzziness was the most preferred variable for uncertainty on bivariate maps, followed by color lightness, and that fuzzier boundaries and lighter colors were widely associated with high uncertainty. **Evidence:** [PDF p. 10](../raw/scholz2014uncertainty.md#p010-b004) (passage)
- The authors believe GIS knowledge and training enhanced experienced users' decision making, although the group difference in decisions was not statistically significant; preference should not be equated with universal effectiveness (curator note). **Evidence:** [PDF p. 10](../raw/scholz2014uncertainty.md#p010-b004) (passage); [PDF p. 8](../raw/scholz2014uncertainty.md#p008-b005) (passage)
- The authors suggest that, with training on data quality and explanation of the map's uncertainty, the general public may be able to use uncertainty maps in decisions. **Evidence:** [PDF p. 10](../raw/scholz2014uncertainty.md#p010-b004) (passage); [PDF p. 10](../raw/scholz2014uncertainty.md#p010-b002) (passage)

## Limitations

- Incomplete rankings (37 of 60), a student sample, and one geographic decision scenario restrict inference; the task-defined correct use of uncertainty is not universal decision evidence. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 7](../raw/scholz2014uncertainty.md#p007-b004) (passage); [PDF p. 8](../raw/scholz2014uncertainty.md#p008-b005) (passage)
- The authors caution that conclusions come from one dataset, whose properties may affect results, and that the answer options for the last question (reasons for not using uncertainty) were limited and may appear guiding. **Provenance:** `authors`. **Evidence:** [PDF p. 10](../raw/scholz2014uncertainty.md#p010-b004) (passage)
- The authors note that a short introduction to uncertainty at the start of the survey may have helped GIS novices decide better. **Provenance:** `authors`. **Evidence:** [PDF p. 8](../raw/scholz2014uncertainty.md#p008-b005) (passage); [PDF p. 9](../raw/scholz2014uncertainty.md#p009-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
