---
id: "schneider2022effective"
title: "Effective uncertainty visualization for aftershock forecast maps"
source_type: "preregistered incentivized online experiment"
topics: ["juxtaposition versus superposition", "separate versus combined display", "geospatial uncertainty", "task dependence", "confidence intervals", "decision behavior"]
---

# Research evidence: Effective uncertainty visualization for aftershock forecast maps

[Concise summary](../summaries/schneider2022effective.md) · [Paper index](../index/schneider2022effective.md) · [Full extracted text](../raw/schneider2022effective.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** preregistered incentivized online experiment  
**Evidence topics:** `juxtaposition versus superposition`, `separate versus combined display`, `geospatial uncertainty`, `task dependence`, `confidence intervals`, `decision behavior`

## Research question

- How well can people read off the forecasted aftershock rate and its uncertainty level from adjacent, transparency-based and interval-bounds visualizations? **Evidence:** [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage)
- How do the visualizations affect judgments about where to expect more aftershocks, both for locations differing in rate at low uncertainty (sure bets) and for locations with equal rates but different uncertainty (surprises)? **Evidence:** [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage); [PDF p. 4](../raw/schneider2022effective.md#p004-b002) (passage)

## Contributions

- Compares a classic adjacent display, a transparency (single-map) display and a novel lower/upper-bound interval display against a rate-only baseline, using map-reading tasks and a Comparative Judgment task built on two communication needs derived from interviews with five US emergency managers. **Evidence:** [PDF p. 4](../raw/schneider2022effective.md#p004-b002) (passage); [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage); [PDF p. 7](../raw/schneider2022effective.md#p007-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Pre-registered (OSF), incentivized online experiment with four between-participants visualization conditions (Rate Only, Adjacent, Transparency, Bounds). After an introduction (including that high-uncertainty locations could have many more aftershocks than forecasted), four multiple-choice control questions (two attempts) and a condition-specific visual tutorial, participants did three tasks in order: Read Off (multiple-choice rate level of a marked location for 3 low-uncertainty trials at low/medium/high rate; uncertainty level for 6 trials, full factorial of 3 rates x low/high uncertainty; locations bordering other levels), Read Between (click a location matching a requested rate-uncertainty combination, 6 trials, forecast region switched), and Comparative Judgment (22 randomized trial repetitions: 6 baseline, 12 surprise, 4 sure bet; 'Where will there be more aftershocks next week: Location 1 or Location 2?' plus a 1-6 confidence rating). Rate Only participants were not asked about uncertainty; for Bounds, rate was read on the upper-bound map and Read Between asked for lower-bound-uncertainty combinations. Forecast region and rate/uncertainty levels randomized within participant. Bonus USD 0.10 per correct response on randomly drawn trials (two map-reading, three judgment) on top of USD 1.80. Approved by the Max Planck Institute for Human Development ethics committee. |
| Sample | 1392 consented; 941 passed control questions; 908 completed one or more tasks; 893 completed the full experiment; 7 self-reported under 18 and 2 with too many control-question attempts were excluded, leaving 884 (46.7% female, median age 32, range 18-77). US MTurk workers restricted to California, Oregon and Washington, approval rating >= 99%, screen >= 13 in. Rate Only n = 217, Adjacent n = 221, Transparency n = 221, Bounds n = 225; per-condition size from a power analysis on pilot effect sizes. The authors note the MTurk sample does not match these states' populations. |
| Conditions | Hypothetical weekly forecasts of aftershocks above magnitude 2.5 on a 20 x 20 grid (cells about 2.8 km x 1.8 km) for two ~2000 km2 regions cropped from one run of a seismicity model and scaled up; rates binned into five categories (a sixth used only in Bounds) on a yellow-to-red-to-brown palette; trial rate levels 0.59, 1.11 and 25.59 aftershocks per cell. Uncertainty (forecast SD) generated with random number generators, binned low/medium/high, and presented under a 'certainty' framing. Adjacent: rate map next to a separate gray map (three HSL shades of constant hue; in the experiment light-to-dark for lower-to-higher certainty). Transparency: rate colours faded toward white by three alpha levels, legend with alpha columns per uncertainty level. Bounds: optimistic (forecast - 2 SD) and pessimistic (forecast + 2 SD) maps of an approximate symmetric 95% interval; uncertainty only inferable from colour difference (4-5 colours for high uncertainty); numeric legends, whereas Adjacent and Transparency used verbal ordinal labels. Rate Only: forecast map without uncertainty. No geographic features; axes labelled longitude/latitude without ticks. |
| Measurements | Per-participant accuracy (percentage correct) for rate and for uncertainty in Read Off and Read Between; percentage of trials choosing the higher-rate location (sure bets) or higher-uncertainty location (surprises); 6-point verbal confidence ratings after each judgment; response times per trial; demographics and number of earthquakes experienced. |
| Analysis | Confirmatory: 95% simultaneous confidence intervals (Bonferroni-corrected standard errors) for mean differences, rate accuracy of each UV vs Rate Only, uncertainty accuracy among the three UVs, and judgment percentages of each UV vs Rate Only, separately for sure bets and surprises and for surprises by rate level; 5% significance level. Exploratory: multilevel logistic regression of surprise-trial judgments (condition x rate level, random participant intercept) with model selection over trial-location features and participant covariates; median confidence ratings and median response times per participant compared descriptively. |
| Evidence | [PDF p. 4](../raw/schneider2022effective.md#p004-b002) (passage); [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage); [PDF p. 6](../raw/schneider2022effective.md#p006-b002) (passage); [PDF p. 7](../raw/schneider2022effective.md#p007-b002) (passage); [PDF p. 8](../raw/schneider2022effective.md#p008-b003) (passage); [PDF p. 8](../raw/schneider2022effective.md#p008-b006) (passage); [PDF p. 8](../raw/schneider2022effective.md#p008-b007) (passage); [PDF p. 9](../raw/schneider2022effective.md#p009-b003) (passage); [PDF p. 10](../raw/schneider2022effective.md#p010-b010) (passage) |

## Claim-level evidence

<a id="claim-schneider-rate-reading-null"></a>

### schneider-rate-reading-null

**Type:** `empirical_finding`  
**Claim:** Reading the forecasted rate was highly accurate in all conditions; in Read Off the three uncertainty designs were statistically indistinguishable from the rate-only map, and in Read Between they were at most 3.9 points below it. Adding uncertainty, adjacent or integrated, did not impair rate reading in these tasks.  
**Quantitative detail:** N = 884 (Rate Only 217, Adjacent 221, Transparency 221, Bounds 225). Read Off rate, mean % correct (SD): Rate Only 90.8 (17.8), Adjacent 92.6 (19.0), Transparency 92.8 (17.3), Bounds 88.8 (19.7); differences vs Rate Only < 2.0 points; 3 trials per participant. Read Between rate: 97.7 (8.0), 94.7 (12.3), 93.8 (13.1), 94.0 (13.0) (Table 3). Bounds rate read on the upper-bound map.  
**Evidence:** [PDF p. 11](../raw/schneider2022effective.md#p011-b002) (passage); [Table 3, PDF p. 12](../raw/schneider2022effective.md#p012-b002) (table); [PDF p. 12](../raw/schneider2022effective.md#p012-b006) (passage)
<a id="claim-schneider-adjacent-uncertainty-reading"></a>

### schneider-adjacent-uncertainty-reading

**Type:** `empirical_finding`  
**Claim:** Uncertainty levels were read most accurately from the adjacent maps; the transparency and bounds designs were less accurate in both map-reading tasks. Across designs, most errors were misreading a location's uncertainty as medium rather than high or low.  
**Quantitative detail:** Read Off uncertainty, mean % correct (SD): Adjacent 94.9 (15.3), Transparency 88.1 (17.9), Bounds 82.7 (29.1); vs Adjacent, Transparency -6.8 points (95% CI 3.4-10.2), Bounds -12.2 (95% CI 7.5-16.9); 57.6-80.9% of inaccurate responses were 'medium'. Read Between uncertainty: 95.7 (13.2), 87.4 (14.6), 70.0 (19.0); Transparency -8.3 (95% CI 5.5-11.1), Bounds -25.7 (95% CI 22.4-29.0). Six uncertainty trials per task; three ordinal uncertainty levels; Rate Only not asked.  
**Evidence:** [PDF p. 11](../raw/schneider2022effective.md#p011-b002) (passage); [Table 3, PDF p. 12](../raw/schneider2022effective.md#p012-b002) (table); [Figure 5, PDF p. 12](../raw/schneider2022effective.md#p012-b007) (figure)
<a id="claim-schneider-sure-bets-null"></a>

### schneider-sure-bets-null

**Type:** `empirical_finding`  
**Claim:** When two low-uncertainty locations differed in forecasted rate (sure bets), almost all participants in every condition chose the higher-rate location; the confirmatory analysis found no evidence of an effect of visualization condition.  
**Quantitative detail:** % of trials choosing the higher-rate location, mean (SD): Rate Only 97.8 (10.9), Adjacent 92.2 (18.1), Transparency 93.4 (17.4), Bounds 95.0 (14.0) (Table 4); 4 sure-bet trial repetitions per participant. Confidence medians identical across conditions.  
**Evidence:** [PDF p. 11](../raw/schneider2022effective.md#p011-b002) (passage); [Table 4, PDF p. 12](../raw/schneider2022effective.md#p012-b008) (table); [PDF p. 14](../raw/schneider2022effective.md#p014-b002) (passage)
<a id="claim-schneider-surprise-judgments"></a>

### schneider-surprise-judgments

**Type:** `empirical_finding`  
**Claim:** When two locations had the same forecasted rate but different uncertainty (surprises), adjacent and transparency users chose the higher-uncertainty location far less often than rate-only users, most of them consistently choosing the lower-uncertainty location; bounds users chose it slightly more often than rate-only users. The bounds advantage was strongest at low rates; at high rates bounds users chose the higher-uncertainty location mainly when its upper bound showed an extreme value. The exploratory multilevel model gave the same pattern.  
**Quantitative detail:** % of trials choosing the higher-uncertainty location, mean (SD): Rate Only 52.0 (11.7), Adjacent 22.8 (36.3), Transparency 12.8 (24.6), Bounds 58.9 (22.8) (Table 4); vs Rate Only: Bounds +6.9 points (95% CI 3.2-10.5), Adjacent -29.3 (23.8-34.7), Transparency -39.2 (35.3-43.1). 68.0% (Adjacent) and 75.7% (Transparency) of participants chose the lower-uncertainty location in at least 11 of 12 surprise trials. Low-rate trials: Rate Only 85.9%; Bounds +1.7 (95% CI -3.3 to 7.2), Adjacent -59.2 (52.6-65.9), Transparency -72.1 (66.7-77.5). High-rate extreme-upper-bound trials: at least 79.0% of bounds users chose the higher-uncertainty location vs 7.0% or fewer in other high-rate trials.  
**Evidence:** [PDF p. 11](../raw/schneider2022effective.md#p011-b002) (passage); [Table 4, PDF p. 12](../raw/schneider2022effective.md#p012-b008) (table); [Figure 7, PDF p. 13](../raw/schneider2022effective.md#p013-b003) (figure); [PDF p. 13](../raw/schneider2022effective.md#p013-b004) (passage)
<a id="claim-schneider-time-confidence"></a>

### schneider-time-confidence

**Type:** `empirical_finding`  
**Claim:** Showing uncertainty did not meaningfully slow responses: median response times differed from Rate Only by less than 1.5 s in the Read Off and Comparative Judgment tasks; in Read Between, Rate Only participants (asked only for a rate) were slightly faster. In surprise judgments, rate-only participants were less confident than all uncertainty groups; adjacent and transparency users were less confident when they chose the higher-uncertainty location.  
**Quantitative detail:** Median confidence two points lower for Rate Only than for all UVs in surprise judgments; Adjacent and Transparency median confidence at least one point lower when selecting the higher- vs lower-uncertainty location. Response-time figure omitted in the paper; no test statistics.  
**Evidence:** [PDF p. 14](../raw/schneider2022effective.md#p014-b002) (passage); [PDF p. 17](../raw/schneider2022effective.md#p017-b002) (passage)
<a id="claim-schneider-bounds-explanations"></a>

### schneider-bounds-explanations

**Type:** `author_interpretation`  
**Claim:** The authors suggest the bounds design differed because it shows the distribution's extremes explicitly: the upper-bound map may act as an anchor toward higher values. They add that the adjacent and transparency designs may have led users to equate high uncertainty with low forecast quality, that verbal uncertainty labels (adjacent, transparency) vs numeric legends (bounds) may matter, and that lighter colours for higher uncertainty in the adjacent and transparency designs, combined with a dark-is-more bias, may have signalled fewer aftershocks.  
**Quantitative detail:** Not applicable; these explanations were not tested.  
**Evidence:** [PDF p. 16](../raw/schneider2022effective.md#p016-b002) (passage); [PDF p. 16](../raw/schneider2022effective.md#p016-b003) (passage)


## Conclusions

- If accurate reading of uncertainty is the main aim (e.g. technical users), the authors' results support showing uncertainty explicitly in a separate adjacent map; uncertainty was read most accurately from adjacent designs, while rate reading was high for all designs. **Evidence:** [PDF p. 18](../raw/schneider2022effective.md#p018-b003) (passage); [PDF p. 16](../raw/schneider2022effective.md#p016-b002) (passage)
- If the aim is to convey that high-uncertainty locations could have more aftershocks than forecasted, and some inaccuracy in reading uncertainty is acceptable, the authors' results support forecast-interval (bounds) maps; only this design communicated surprises, and the authors suggest a pessimistic map may help rapid risk assessment, a hypothesis for future testing. **Evidence:** [PDF p. 18](../raw/schneider2022effective.md#p018-b002) (passage); [PDF p. 17](../raw/schneider2022effective.md#p017-b002) (passage)

## Limitations

- The judgment task fixed either rate or uncertainty; real decisions often compare locations where both vary, which future studies should test. **Provenance:** `authors`. **Evidence:** [PDF p. 17](../raw/schneider2022effective.md#p017-b002) (passage)
- Geographical features were omitted, lowering similarity to real public forecasts; map features nevertheless influenced some judgments. **Provenance:** `authors`. **Evidence:** [PDF p. 17](../raw/schneider2022effective.md#p017-b003) (passage); [PDF p. 18](../raw/schneider2022effective.md#p018-b002) (passage)
- Map-reading tasks were combined with a single judgment task, so reading problems could not be separated from judgment effects; forecasts came from one model run with a symmetric interval approximation; the MTurk sample does not match the states' populations. **Provenance:** `authors`. **Evidence:** [PDF p. 18](../raw/schneider2022effective.md#p018-b002) (passage); [PDF p. 7](../raw/schneider2022effective.md#p007-b002) (passage); [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage)
- Maps were binned (5-6 rate colours, 3 uncertainty levels) with randomly generated uncertainty; designs differ in more than arrangement (verbal vs numeric legends, uncertainty encoded as lighter in Adjacent/Transparency but darker in the upper-bound map, bounds conveying uncertainty only implicitly), so the judgment results cannot be attributed to juxtaposition vs integration alone. Transparency is an integrated single-map encoding, not a separable overlay. Surprise-trial correctness is defined only for low rates. Lay participants, between-subjects. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 6](../raw/schneider2022effective.md#p006-b002) (passage); [PDF p. 7](../raw/schneider2022effective.md#p007-b002) (passage); [PDF p. 16](../raw/schneider2022effective.md#p016-b002) (passage); [PDF p. 5](../raw/schneider2022effective.md#p005-b002) (passage)
- The extraction of Table 5 (multilevel model coefficients and CIs) is garbled, with values misaligned to effect labels; the coefficients are not transcribed in this record. Consult the PDF. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 15](../raw/schneider2022effective.md#p015-b003) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
