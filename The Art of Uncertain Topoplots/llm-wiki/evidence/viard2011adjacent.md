---
id: "viard2011adjacent"
title: "Adjacent versus coincident representations of geospatial uncertainty: Which promote better decisions?"
source_type: "method proposal with illustrative case study, plus paper-based between-subjects user study"
topics: ["juxtaposition versus superposition", "separate versus combined display", "geospatial uncertainty", "task dependence", "decision quality", "uncertainty omission"]
---

# Research evidence: Adjacent versus coincident representations of geospatial uncertainty: Which promote better decisions?

[Concise summary](../summaries/viard2011adjacent.md) · [Paper index](../index/viard2011adjacent.md) · [Full extracted text](../raw/viard2011adjacent.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** method proposal with illustrative case study, plus paper-based between-subjects user study  
**Evidence topics:** `juxtaposition versus superposition`, `separate versus combined display`, `geospatial uncertainty`, `task dependence`, `decision quality`, `uncertainty omission`

## Research question

- Does uncertainty visualization influence decision making; is there a difference in decision accuracy between coincident and adjacent displays of spatial uncertainty; does uncertainty visualization clarify or clutter the display; and does perception of 2.5D/3D data with uncertainty differ from 2D map data? **Evidence:** [PDF p. 6](../raw/viard2011adjacent.md#p006-b004) (passage); [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)

## Contributions

- Presents a GPU-implemented pattern-transparency uncertainty visualization, in which a pattern is blended onto color-coded data with opacity proportional to local uncertainty, illustrates it for appraisal-well location on the Nan1 reservoir, and evaluates adjacent versus coincident uncertainty displays against a no-uncertainty baseline in a user study with 123 participants on 2.5D pressure data. **Evidence:** [PDF p. 1](../raw/viard2011adjacent.md#p001-b011) (passage); [PDF p. 4](../raw/viard2011adjacent.md#p004-b002) (passage); [PDF p. 5](../raw/viard2011adjacent.md#p005-b002) (passage); [PDF p. 6](../raw/viard2011adjacent.md#p006-b004) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Between-subjects study with three groups, assigned with equal probability; all groups answered the same three questions of increasing complexity on colored paper prints within a limited total time. Question 1: which area (east, center, west) of the reservoir main panel had the highest pressure (map-reading check). Question 2: compare well locations A and B for worst possible overpressure (A had higher pressure but lower uncertainty). Question 3: rank well locations D-H from lowest to highest possible overpressure. |
| Sample | N = 123 with a geology background: one oil and gas industry domain expert, 5 PhD students (CRPG-CNRS) and 117 MSc students (Ecole Nationale Superieure de Geologie); selected for logistical reasons. Group sizes (Table 3): 41, 40 and 42. The four participants who answered question 1 incorrectly (all MSc students; two each in groups 1 and 2) were discarded from questions 2 and 3. |
| Conditions | Cloudspin reservoir pressure surface (2.5D) from 27 flow simulations; uncertainty quantified as normalized standard deviation (coefficient of variation) across simulations. Group 1: average pressure map only. Group 2: average pressure map and a separate uncertainty map (adjacent). Group 3: average pressure map with uncertainty shown by pattern transparency (coincident), using a grid pattern familiar to geomodelers and an interference value omega = 0.8. |
| Measurements | Question 1: percentage correct. Question 2: choice of well A or B. Question 3: error E, the summed absolute pressure difference over incorrectly ordered well pairs relative to the true order of maximum possible pressure. No decision times or preferences were collected. |
| Analysis | Question 1 by percentage correct only. Questions 2 and 3: pairwise group comparisons with the Wilcoxon (1945) signed-rank test at alpha = 0.01; question 3 also by mean error with deviations and confidence intervals. |
| Evidence | [PDF p. 4](../raw/viard2011adjacent.md#p004-b002) (passage); [PDF p. 6](../raw/viard2011adjacent.md#p006-b004) (passage); [PDF p. 6](../raw/viard2011adjacent.md#p006-b005) (passage); [PDF p. 7](../raw/viard2011adjacent.md#p007-b002) (passage); [PDF p. 7](../raw/viard2011adjacent.md#p007-b003) (passage); [PDF p. 8](../raw/viard2011adjacent.md#p008-b002) (passage); [PDF p. 14](../raw/viard2011adjacent.md#p014-b006) (passage) |

## Claim-level evidence

<a id="claim-viard-q1-map-reading-equal"></a>

### viard-q1-map-reading-equal

**Type:** `empirical_finding`  
**Claim:** More than 96% of participants answered the map-reading question correctly, and all three groups had an equivalent ability to read the pressure map; the authors take this as showing that group assignment did not bias map-reading skill.  
**Quantitative detail:** Correct: group 1 95.1% (n = 41, 2 incorrect), group 2 95.0% (n = 40, 2 incorrect), group 3 100.0% (n = 42, 0 incorrect). No statistical test.  
**Evidence:** [Table 3, PDF p. 14](../raw/viard2011adjacent.md#p014-b005) (table); [PDF p. 14](../raw/viard2011adjacent.md#p014-b006) (passage); [PDF p. 14](../raw/viard2011adjacent.md#p014-b004) (passage); [PDF p. 8](../raw/viard2011adjacent.md#p008-b002) (passage)
<a id="claim-viard-q2-uncertainty-changes-choice"></a>

### viard-q2-uncertainty-changes-choice

**Type:** `empirical_finding`  
**Claim:** In the two-well comparison, groups given uncertainty (adjacent and coincident) chose differently from the no-uncertainty group, while adjacent and coincident groups did not differ. All groups had the same accuracy on this question because the two wells' worst possible pressures were nearly equal.  
**Quantitative detail:** Group 1 vs 2 p = 0.0007; group 1 vs 3 p = 0.0053; group 2 vs 3 p = 0.3501 (alpha = 0.01). Worst possible pressure 10.50 bar (A) vs 10.42 bar (B). Share choosing well A read from Figure 6: about 30% (group 1), 57% (group 2), 51% (group 3).  
**Evidence:** [PDF p. 8](../raw/viard2011adjacent.md#p008-b003) (passage); [Table 4, PDF p. 14](../raw/viard2011adjacent.md#p014-b003) (table); [Fig. 6, PDF p. 14](../raw/viard2011adjacent.md#p014-b008) (figure)
<a id="claim-viard-q3-adjacent-less-accurate"></a>

### viard-q3-adjacent-less-accurate

**Type:** `empirical_finding`  
**Claim:** In the five-well ranking, the adjacent group was furthest from the true order of maximum possible pressure and its error distribution differed from both other groups; the no-uncertainty group was closest and the coincident group in between.  
**Quantitative detail:** Mean mismatch (Table 5, units printed as kbar): group 1 0.59 (+/- 0.23), group 2 2.60 (+/- 0.31), group 3 1.00 (+/- 0.35). Group 1 vs 2 p = 0.0002; group 2 vs 3 p = 0.0043; alpha = 0.01.  
**Evidence:** [Table 5, PDF p. 14](../raw/viard2011adjacent.md#p014-b005) (table); [PDF p. 14](../raw/viard2011adjacent.md#p014-b006) (passage); [PDF p. 10](../raw/viard2011adjacent.md#p010-b001) (passage); [Table 6, PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (table)
<a id="claim-viard-q3-coincident-equals-baseline"></a>

### viard-q3-coincident-equals-baseline

**Type:** `empirical_finding`  
**Claim:** The coincident display did not improve ranking accuracy over showing no uncertainty: groups 1 and 3 had overlapping confidence intervals and statistically similar error distributions. The authors read the 0.59 vs 1.00 difference as a likely artifact and conclude that the joint display has the same clarity as the map alone, i.e. it does not clutter perception.  
**Quantitative detail:** Group 1 vs 3 p = 0.9957.  
**Evidence:** [PDF p. 14](../raw/viard2011adjacent.md#p014-b002) (passage); [Table 6, PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (table)
<a id="claim-viard-task-complexity-interpretation"></a>

### viard-task-complexity-interpretation

**Type:** `author_interpretation`  
**Claim:** The authors interpret the contrast between questions 2 and 3 as an effect of task complexity: the two-well question was simple enough for adjacent displays, while the multi-location ranking made adjacent maps cause perceptual and cognitive overload (citing Harrower 2003); they recommend compact representations to minimize cognitive burden. Task complexity was not manipulated independently of the specific questions, and overload was not measured.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 8](../raw/viard2011adjacent.md#p008-b003) (passage); [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)
<a id="claim-viard-uncertainty-influences-decisions"></a>

### viard-uncertainty-influences-decisions

**Type:** `author_interpretation`  
**Claim:** From question 2 the authors conclude that uncertainty visualization influences decision making, as a consistency check with earlier studies (Leitner and Buttenfield 2000; Deitrick and Edsall 2006), and that their 2.5D results are generally consistent with 2D map research; they leave perception of true 3D data open.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 8](../raw/viard2011adjacent.md#p008-b003) (passage); [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)
<a id="claim-viard-background-integrated-better"></a>

### viard-background-integrated-better

**Type:** `descriptive_documentation`  
**Claim:** The background section states that Evans (1997) and Edwards and Nelson (2001) showed users perform better with integrated uncertainty displays than with separate maps. This is the authors' summary of prior work, not a result of this study.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 3](../raw/viard2011adjacent.md#p003-b003) (passage)


## Conclusions

- The authors conclude that the way uncertainty is presented influences decisions: adjacent and coincident displays gave similar results for the simple two-well question but adjacent displays gave much less accurate answers in the complex ranking, while the coincident display shared answer patterns with the no-uncertainty map; visualizations for real-world use should favor compact representations with minimal burden on the user. **Evidence:** [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)

## Limitations

- The authors note that the paper form, distributed to large groups at once, did not allow measuring decision time; that more than 95% of participants were MSc students, so expertise effects could not be tested and bias is expected for a challenging task; and that the three-group design limited the number of questions and statistical relevance (a within-subjects randomized order would have given more answers). **Provenance:** `authors`. **Evidence:** [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)
- Each result rests on a single question item, so question and display effects are confounded. Groups were compared with the Wilcoxon signed-rank test, a paired test, although the groups are independent. The coincident display only matched the no-uncertainty baseline; no uncertainty display improved ranking accuracy, so the study shows a cost of the adjacent display rather than a benefit of the coincident one. The adjacent uncertainty map used its own color scale, and the 'correct' order was defined by maximum possible pressure, which group 1 could not see. No preference data. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 7](../raw/viard2011adjacent.md#p007-b002) (passage); [PDF p. 8](../raw/viard2011adjacent.md#p008-b002) (passage); [PDF p. 14](../raw/viard2011adjacent.md#p014-b002) (passage); [PDF p. 15](../raw/viard2011adjacent.md#p015-b002) (passage)
- The raw extraction interleaves the two-column layout, and its page anchors do not match the 10-page PDF: journal page 518 (questions 2-3 methods, Tables 3-5, Figure 6) is spread over raw pages 8-14, with some raw pages empty. Table values were checked against the rendered PDF. Table 5 prints mismatch units as kbar although well pressures are given in bar. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 8](../raw/viard2011adjacent.md#p008-b001) (passage); [PDF p. 10](../raw/viard2011adjacent.md#p010-b001) (passage); [PDF p. 14](../raw/viard2011adjacent.md#p014-b006) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
