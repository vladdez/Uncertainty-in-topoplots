---
id: "leitner2000guidelines"
title: "Guidelines for the Display of Attribute Certainty"
source_type: "user study (repeated-trials experiment with hypermedia siting tasks on CRT maps)"
topics: ["geospatial uncertainty", "attribute uncertainty", "cartographic variables", "decision quality", "uncertainty omission", "task dependence", "confidence", "learning effects"]
---

# Research evidence: Guidelines for the Display of Attribute Certainty

[Concise summary](../summaries/leitner2000guidelines.md) · [Paper index](../index/leitner2000guidelines.md) · [Full extracted text](../raw/leitner2000guidelines.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** user study (repeated-trials experiment with hypermedia siting tasks on CRT maps)  
**Evidence topics:** `geospatial uncertainty`, `attribute uncertainty`, `cartographic variables`, `decision quality`, `uncertainty omission`, `task dependence`, `confidence`, `learning effects`

## Research question

- Does adding attribute classes without certainty (one versus three wetland classes) change the correctness, time and confidence of siting decisions? Does adding attribute certainty change them? And which symbolization of certainty (value, saturation or texture, in either direction) gives the most correct, fastest and most confident decisions? A further goal was whether task difficulty (easy park versus difficult airport decision) affects the decision. **Evidence:** [PDF p. 2](../raw/leitner2000guidelines.md#p002-b003) (passage); [PDF p. 2](../raw/leitner2000guidelines.md#p002-b004) (passage); [PDF p. 4](../raw/leitner2000guidelines.md#p004-b001) (passage)

## Contributions

- An empirical test of three visual variables for attribute certainty on screen maps (colour value, saturation, texture), each in both directions, against maps without certainty, in two siting tasks of different difficulty, measuring correctness, response time and confidence; it derives recommended GIS defaults for symbolizing attribute certainty. **Evidence:** [PDF p. 2](../raw/leitner2000guidelines.md#p002-b003) (passage); [PDF p. 4](../raw/leitner2000guidelines.md#p004-b001) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b028) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b021) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Repeated-trials experiment in a hypermedia document (MacroMind Director 3.0) on Power Macintosh 7100/80 computers (CRT). Each participant made the same two siting decisions in four trials, on four test maps drawn from a set of eight, in randomized order. Each map showed three park locations (correct: meets all planning criteria; ambiguous: all but one; incorrect: all but two) and, after a park was chosen, three airport locations associated with it, graded the same way. Park task ('easy'): choose the best park site meeting planning criteria shown next to the map. Airport task ('difficult'): mentally reverse the criteria and find the worst location for the airport. Locations and criteria came from a pre-test. How the four maps per participant were selected is not reported here (details in Leitner 1997). |
| Sample | 68 undergraduate and graduate students at SUNY Buffalo, most from the Department of Geography (undergraduates from two Physical Geography sections and one Maps and Mapping section). Paid $5; undergraduates also received course credit; participation among undergraduates 14-54%. Sessions lasted at most 10 minutes. Each participant responded to four of the eight maps, so each map was tested 34 times. Gender, age and colour-vision screening: not reported. |
| Conditions | Eight maps of the same study area, base map and scale (1:575,000), differing only in the wetland areas. Map1: three WCMC wetland classes (fresh water marsh, lake, lagoon) merged into one class, no certainty. Map3: the three wetland classes in perceptually equivalent hues (brown, blue, green; set in a colour-matching pre-test), no certainty. Six certainty maps: DCW wetland data overlaid on Map1, giving two classes; wetland shown by both sources was more certain, by one source less certain. Certainty encodings: Map V darker value, Map S more saturated, Map T finer texture for more certain; reversed maps Map Vi lighter value, Map Si more pastel, Map Ti coarser texture for more certain. Colours differed only in value or in saturation, not both. Certainty maps were rotated horizontally and/or vertically to reduce bias. Certainty was always embedded in the one map; no separate certainty map was used. |
| Measurements | For each park and airport decision: correctness (correct, ambiguous, incorrect location), response time in seconds, and self-reported confidence (scale not reported). Experimental controls included subject id and the map's position in the sequence. |
| Analysis | Correctness: Friedman tests (SPSS 6.1) with the test maps as samples and correctness as an ordinal response, comparing Map1 with Map3 (Test 1), Map1 with all six certainty maps and with each (Test 2), and the six certainty maps together and in all 15 pairs (Test 3). Park analyses used all decisions; airport analyses used only airport choices following a correct park choice. Confidence: frequency analyses and Friedman tests set up the same way. Response time: two-way ANOVA with map and sequence position (SPSS 6.1, 'unique' method for the unbalanced design) for the same comparisons. Only significant results are reported in Tables 1 and 2; correction for multiple tests is not reported. Per-map response-time means are shown only graphically (Figure 4). |
| Evidence | [PDF p. 4](../raw/leitner2000guidelines.md#p004-b001) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b001) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b003) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b009) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b028) (passage); [PDF p. 6](../raw/leitner2000guidelines.md#p006-b012) (passage); [PDF p. 7](../raw/leitner2000guidelines.md#p007-b001) (passage); [PDF p. 8](../raw/leitner2000guidelines.md#p008-b023) (passage); [PDF p. 8](../raw/leitner2000guidelines.md#p008-b024) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b019) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b025) (passage) |

## Claim-level evidence

<a id="claim-leitner-test-maps-embedded-certainty"></a>

### leitner-test-maps-embedded-certainty

**Type:** `descriptive_documentation`  
**Claim:** Eight test maps differed only in how wetlands were shown: one merged wetland class without certainty (Map1), three wetland classes without certainty (Map3), and three pairs of certainty maps. In the certainty maps, wetland mapped by two independent sources (DCW and WCMC) was the more certain class and wetland mapped by only one source the less certain class. Certainty was coded by colour value, saturation or texture, each in both directions: darker value, more saturated or finer texture for more certain, or the reverse (lighter value, more pastel, coarser texture). Certainty was embedded in the one map; no separate certainty map was tested.  
**Quantitative detail:** 8 maps: 2 without certainty, 6 with two-class certainty (3 variables x 2 directions). Scale 1:575,000.  
**Evidence:** [Figure 1, PDF p. 5](../raw/leitner2000guidelines.md#p005-b009) (figure); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b028) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b032) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b033) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b035) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b036) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b037) (passage); [PDF p. 3](../raw/leitner2000guidelines.md#p003-b001) (passage)
<a id="claim-leitner-siting-tasks"></a>

### leitner-siting-tasks

**Type:** `descriptive_documentation`  
**Claim:** In each of four trials participants chose the best of three park sites against planning criteria shown next to the map, then, by mentally reversing the criteria, the worst location among three airport sites associated with the chosen park. The park task was termed easy and the airport task difficult. Each set of three sites held one correct, one ambiguous (fails one criterion) and one incorrect (fails two criteria) location.  
**Quantitative detail:** 3 park and 9 airport locations; 4 trials per participant.  
**Evidence:** [PDF p. 5](../raw/leitner2000guidelines.md#p005-b001) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b003) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b009) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b011) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b014) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b015) (passage); [Figure 2, PDF p. 6](../raw/leitner2000guidelines.md#p006-b012) (figure)
<a id="claim-leitner-sample"></a>

### leitner-sample

**Type:** `descriptive_documentation`  
**Claim:** 68 students from undergraduate and graduate classes at SUNY Buffalo, most from geography, completed the experiment. Each responded to four of the eight maps, so each map was tested 34 times. Sessions lasted no longer than 10 minutes.  
**Quantitative detail:** N = 68; 4 maps per participant; 34 trials per map. Payment $5 (plus course credit for undergraduates). Demographics not reported.  
**Evidence:** [PDF p. 7](../raw/leitner2000guidelines.md#p007-b001) (passage)
<a id="claim-leitner-overall-correctness"></a>

### leitner-overall-correctness

**Type:** `empirical_finding`  
**Claim:** Across responses, most participants chose the correct park, while airport choices split between the correct and the ambiguous site, with a sizeable share choosing the incorrect site.  
**Quantitative detail:** Park: 84% correct, 13% ambiguous, 3% incorrect. Airport: 42% correct, 40% ambiguous, 18% incorrect.  
**Evidence:** [PDF p. 7](../raw/leitner2000guidelines.md#p007-b001) (passage); [Figure 3, PDF p. 8](../raw/leitner2000guidelines.md#p008-b022) (figure)
<a id="claim-leitner-correctness-by-encoding"></a>

### leitner-correctness-by-encoding

**Type:** `empirical_finding`  
**Claim:** Among the certainty maps, the park was chosen correctly most often with lighter value for more certain information, then finer texture and more pastel; darker value and coarser texture gave the fewest correct park choices. For the airport, darker value, more saturated and finer texture gave the most correct choices and lighter value the fewest. Percentages for the remaining maps (park: more saturated; airport: more pastel, coarser texture) and for the maps without certainty are shown only in Figure 3.  
**Quantitative detail:** Park correct: lighter value 97%, finer texture 91%, more pastel 88%, coarser texture 79%, darker value 71% (34 trials per map). Airport correct: darker value, more saturated, finer texture 50% each; lighter value 38%.  
**Evidence:** [PDF p. 7](../raw/leitner2000guidelines.md#p007-b001) (passage); [Figure 3, PDF p. 8](../raw/leitner2000guidelines.md#p008-b022) (figure)
<a id="claim-leitner-attribute-classes-correctness"></a>

### leitner-attribute-classes-correctness

**Type:** `empirical_finding`  
**Claim:** Three wetland classes instead of one (both without certainty) gave a slightly better mean rank for the park and fewer correct airport choices, but neither difference was statistically significant.  
**Quantitative detail:** Friedman test, Map1 vs Map3; statistics not reported (non-significant results are not tabulated).  
**Evidence:** [PDF p. 9](../raw/leitner2000guidelines.md#p009-b015) (passage); [Table 1, PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (table)
<a id="claim-leitner-certainty-vs-none-correctness"></a>

### leitner-certainty-vs-none-correctness

**Type:** `empirical_finding`  
**Claim:** For the easy park decision, the certainty maps as a group gave significantly more correct choices than the one-class map without certainty, and so did the lighter-value map on its own. No other single certainty map is listed as differing from the one-class map. For the difficult airport decision, adding certainty did not significantly change the number of correct responses.  
**Quantitative detail:** Park, Friedman (lower mean rank = more correct): Map1 vs all certainty maps 1.54/1.46, chi-square 5.5862, df 1, p = .0181; Map1 vs Map Vi 1.60/1.40, chi-square 5.4444, df 1, p = .0196. Airport (only choices after a correct park): not significant, statistics not reported.  
**Evidence:** [Table 1, PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (table); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b008) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b011) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b015) (passage)
<a id="claim-leitner-symbolization-correctness"></a>

### leitner-symbolization-correctness

**Type:** `empirical_finding`  
**Claim:** For the park decision the six certainty maps differed in correctness overall, with lighter value best and darker value worst by mean rank. In pairwise tests the lighter-value map beat the darker-value map; Table 1 also lists more saturated over darker value, finer texture over darker value, and lighter value over coarser texture, but with p between .05 and .06. The text states that five of fifteen pairs were significant. For the airport decision no significant differences between certainty maps were found.  
**Quantitative detail:** Park, all six maps: chi-square 12.5893, df 5, p = .0275; mean ranks Map Vi 3.16, Map T 3.32, Map Si 3.46, Map S 3.50, Map Ti 3.60, Map V 3.96. Pairs (mean ranks, chi-square, df 1, p): V/Vi 1.63/1.37, 7.3636, .0067; S/V 1.43/1.57, 3.5714, .0588; V/T 1.60/1.40, 3.7692, .0522; Vi/Ti 1.43/1.57, 3.5714, .0588. Airport: not significant, statistics not reported.  
**Evidence:** [Table 1, PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (table); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b003) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b015) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage)
<a id="claim-leitner-response-time"></a>

### leitner-response-time

**Type:** `empirical_finding`  
**Claim:** Park decisions on the three-class map took significantly longer than on the one-class map; for the airport this difference was not significant. Response times did not differ significantly between the one-class map and the certainty maps for either decision, nor among the six certainty maps taken together. In pairwise tests, the more pastel map was faster than the more saturated map for the park; for the airport, two pairs differed (more pastel vs darker value, finer texture vs darker value), which the authors read as favouring pastel and finer texture. Mean response times per map are shown only in Figure 4.  
**Quantitative detail:** Two-way ANOVA (map x sequence), df 1 and 60 for map: park Map1/Map3 F = 4.638, p = .035; park Map S/Map Si F = 5.012, p = .029; airport Map Si/Map V F = 4.903, p = .031; airport Map T/Map V F = 6.414, p = .014. Map x sequence interactions not significant (p = .266-.991). Non-significant comparisons not tabulated.  
**Evidence:** [Figure 4, PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (figure); [Table 2, PDF p. 12](../raw/leitner2000guidelines.md#p012-b019) (table); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b002) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b005) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b008) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b014) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b020) (passage)
<a id="claim-leitner-learning-effect"></a>

### leitner-learning-effect

**Type:** `empirical_finding`  
**Claim:** Response times fell over the four trials, most sharply from the first to the second; trial sequence was significant in every tabulated ANOVA. The authors call this a learning bias and note that trial positions were unbalanced across maps.  
**Quantitative detail:** Second park selection on average 20 s faster than the first. Sequence F = 7.804-16.167, df 3 and 60, printed p = .000.  
**Evidence:** [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [Table 2, PDF p. 12](../raw/leitner2000guidelines.md#p012-b019) (table); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b002) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b002) (passage)
<a id="claim-leitner-confidence"></a>

### leitner-confidence

**Type:** `empirical_finding`  
**Claim:** Self-reported confidence was uniformly high, somewhat higher for the park than for the airport choice, and the Friedman test found no significant differences between any of the test maps.  
**Quantitative detail:** Confidence values and test statistics not reported; confidence scale not reported.  
**Evidence:** [PDF p. 12](../raw/leitner2000guidelines.md#p012-b025) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b031) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b033) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b034) (passage)
<a id="claim-leitner-lighter-value-recommendation"></a>

### leitner-lighter-value-recommendation

**Type:** `author_interpretation`  
**Claim:** The authors recommend showing more certain information with lighter value and less certain with darker value, as this gave correct responses more often than saturation or texture; finer texture if value is already used, and higher saturation only if neither is available. They call the lighter-value result unexpected and attribute it to colours on a CRT being seen by emitted rather than reflected light; print was not tested. They suggest saturation ranks third because it is not a readily distinguishable colour dimension.  
**Quantitative detail:**   
**Evidence:** [PDF p. 9](../raw/leitner2000guidelines.md#p009-b015) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b021) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b022) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b030) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage)
<a id="claim-leitner-pastel-for-speed"></a>

### leitner-pastel-for-speed

**Type:** `author_interpretation`  
**Claim:** From the response-time pairs the authors conclude that, when decisions must be made quickly, more pastel should depict more certain information if the choice is between saturation and value, and finer texture if it is between texture and value. They call the speed advantage of pastel surprising.  
**Quantitative detail:**   
**Evidence:** [PDF p. 12](../raw/leitner2000guidelines.md#p012-b020) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage)
<a id="claim-leitner-certainty-as-clarification"></a>

### leitner-certainty-as-clarification

**Type:** `author_interpretation`  
**Claim:** The authors conclude that map readers do not treat added certainty as added map detail: more attribute classes lengthened park response times, while adding certainty left them the same or shorter, so certainty seems to be understood as clarification. They note this held only for the easy decision; for the difficult one response times did not change.  
**Quantitative detail:**   
**Evidence:** [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage)
<a id="claim-leitner-hypotheses-and-background"></a>

### leitner-hypotheses-and-background

**Type:** `descriptive_documentation`  
**Claim:** The authors expected more map detail, with or without certainty, to give more correct, slower and more confident decisions, and expected more certainty shown by finer texture, higher saturation or darker value to give more correct, faster and more confident decisions. They note that darker value or finer texture for higher quality had been proposed in the literature, and that only value in bivariate choropleths (Schweizer and Goodchild 1992) had been tested before.  
**Quantitative detail:**   
**Evidence:** [PDF p. 3](../raw/leitner2000guidelines.md#p003-b001) (passage); [PDF p. 4](../raw/leitner2000guidelines.md#p004-b001) (passage)


## Conclusions

- The authors conclude that adding attribute certainty increases correct responses for an easy siting decision when more certain information is shown by lighter value (or, they state, finer texture); recommend lighter value, then finer texture, then higher saturation as GIS defaults for screen maps, and pastel when speed matters; and find that certainty is read as clarification rather than added complexity, with confidence the most stable outcome. Future experiments should control map complexity and learning bias. **Evidence:** [PDF p. 12](../raw/leitner2000guidelines.md#p012-b020) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b021) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b030) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b002) (passage)

## Limitations

- Response times showed a learning bias that practice trials before the main experiment could have avoided. Trial positions were not balanced across the eight maps, so more trials in the slow first position could raise a map's mean time and variance. Future work should control map complexity and learning bias. The 1:575,000 scale suits only preliminary planning decisions. **Provenance:** `authors`. **Evidence:** [PDF p. 13](../raw/leitner2000guidelines.md#p013-b002) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b031) (passage); [PDF p. 5](../raw/leitner2000guidelines.md#p005-b032) (passage)
- Only significant tests are tabulated and no correction for multiple tests is reported, over many Friedman and ANOVA comparisons (including all 15 pairs of certainty maps for each outcome). Each participant saw only four of the eight maps; how the related-samples Friedman test handled this incomplete design, the map assignment, and the number of airport decisions after a correct park choice are not reported. The confidence scale is not reported. Certainty was binary (agreement of two sources), shown only embedded in the same map on CRTs, with a student sample and one study area; no separate (side-by-side) certainty map was tested, so the paper says nothing about juxtaposed versus superimposed layouts. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 5](../raw/leitner2000guidelines.md#p005-b001) (passage); [PDF p. 7](../raw/leitner2000guidelines.md#p007-b001) (passage); [PDF p. 8](../raw/leitner2000guidelines.md#p008-b023) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b025) (passage)
- The text and summary go beyond the tables. The text says five of fifteen certainty-map pairs differed significantly in park correctness, but Table 1 lists four pairs, three with p = .0522-.0588. The summary says finer texture significantly increases correct park responses over maps without certainty, but Table 1 lists only lighter value against the one-class map; the summary also says the number of correct sites 'seems to be unaffected' by the graphical treatments. The summary says finer texture conveyed significantly higher confidence than either value direction, while the confidence section reports no significant differences between any maps. The recommendation that lighter value beats saturation and texture rests on percentages and mean ranks, not on significant pairwise tests. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b015) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b020) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b034) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b001) (passage); [PDF p. 13](../raw/leitner2000guidelines.md#p013-b002) (passage)
- PDF page 1 is a publisher cover; PDF page N is journal page N+1. The raw extraction interleaves the two columns on pages 5, 9 and 12 and scrambles Figure 1, the Figure 3 legends, Table 1 and Table 2; these were checked against the rendered PDF. Figure 4 (PDF page 10) is printed rotated and its extraction is unreadable, including the caption; it is cited through the text on PDF page 11. Map subscripts are OCR-damaged (e.g. 'Mapl', 'Mapi', 'MapV;', 'Mlll'T'). **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 5](../raw/leitner2000guidelines.md#p005-b009) (passage); [PDF p. 8](../raw/leitner2000guidelines.md#p008-b022) (passage); [PDF p. 9](../raw/leitner2000guidelines.md#p009-b006) (passage); [PDF p. 10](../raw/leitner2000guidelines.md#p010-b001) (passage); [PDF p. 11](../raw/leitner2000guidelines.md#p011-b001) (passage); [PDF p. 12](../raw/leitner2000guidelines.md#p012-b019) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
