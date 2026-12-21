---
id: "islam2024visualizing"
title: "Visualizing Uncertainty with Simulated Chromatic Aberration"
source_type: "new technique (simulated chromatic aberration) plus online within-subject user study comparing it with VSUP"
topics: ["bivariate uncertainty encoding", "value-suppressing palettes", "joint value-uncertainty display", "perceptual evaluation", "preference"]
---

# Research evidence: Visualizing Uncertainty with Simulated Chromatic Aberration

[Concise summary](../summaries/islam2024visualizing.md) · [Paper index](../index/islam2024visualizing.md) · [Full extracted text](../raw/islam2024visualizing.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** new technique (simulated chromatic aberration) plus online within-subject user study comparing it with VSUP  
**Evidence topics:** `bivariate uncertainty encoding`, `value-suppressing palettes`, `joint value-uncertainty display`, `perceptual evaluation`, `preference`

## Research question

- Does simulated chromatic aberration, with value in colour and uncertainty in the spatial separation of RGB channels, let users find cells with a given value and uncertainty more accurately and faster than VSUP, and do users rate it differently (SUS, NASA-TLX)? **Evidence:** [PDF p. 1](../raw/islam2024visualizing.md#p001-b005) (passage); [PDF p. 2](../raw/islam2024visualizing.md#p002-b002) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (passage)

## Contributions

- Introduces simulated chromatic aberration as an encoding for a value and its uncertainty on circles and squares, implementable with standard web graphics (for example D3), and compares it with VSUP on circle and grid charts in a within-subject study with accuracy, time, SUS and NASA-TLX. **Evidence:** [PDF p. 1](../raw/islam2024visualizing.md#p001-b005) (passage); [PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (passage); [PDF p. 15](../raw/islam2024visualizing.md#p015-b002) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Online within-subject study (MS Teams session with a researcher, Firefox or Edge). Four components: CA + Circle, CA + Grid, VSUP + Circle, VSUP + Grid, ordered by a balanced Latin square so that each component came first for 8 of 32 participants. Each component started with one example question and then eight questions in random order, shown one at a time. Each question asked the participant to click the cell (bubble or square) matching a given value and uncertainty (CA) level. After the four components: SUS and then NASA-TLX, each answered once for CA (both chart types shown together) and once for VSUP. Screen video, audio and timing were recorded. |
| Sample | 32 participants; 97% undergraduate or graduate students with a background in computer science or information and communication technology, a few working professionals. Colour vision tested with Ishihara plates; those who failed were asked to withdraw (number not reported). Background questions (education, profession, computer, mathematics, visualization, gaming and measurement knowledge) were asked; their results, and age and gender, are not reported. |
| Conditions | Data: values and uncertainties derived from MLP forecasts of COVID-19 new cases (WHO data, 100 most affected countries, 200 days); uncertainty from the range of predictions, averaged per country and normalized to the maximum, then mapped to a radial displacement of 0-9 px. For the study, values were rescaled to the eight colours of the VSUP palette and CA uncertainty was quantized to four equidistant levels (33, 52, 71, 90) to match VSUP's four uncertainty levels. CA: three copies of each mark in (R,255,255), (255,G,255) and (255,255,B), shifted in three directions by the displacement and blended with a darken mode; centre colour = value, colour fringes = uncertainty; legend = VSUP value arc plus four CA sample marks. VSUP: value and uncertainty both in colour, with fewer value colours at higher uncertainty; pie-shaped legend. Chart types: a circle (bubble) chart and a grid chart of squares; the number of cells is not stated in the text (about 25 in Figures 7-10). |
| Measurements | Accuracy: 1 point per correct answer, 0-8 per component. Response time per component (Figure 14 in minutes). SUS (ten items, 1-5, converted to 0-100). NASA-TLX six subscales (1-21, converted by (rating - 1) x 5). Volunteered verbal comments. |
| Analysis | One-way ANOVA of accuracy over the four components (df 3 and 124). Then CA (CA + Circle and CA + Grid) vs VSUP (VSUP + Circle and VSUP + Grid) with one-sided paired t-tests at alpha = 0.05 (critical t = -1.696 for accuracy, 1.696 for time); in both the null hypothesis was the direction favouring CA and was not rejected. Shapiro-Wilk tests, then Kruskal-Wallis tests (df = 1) for SUS and each NASA-TLX subscale. Exact p-values for the t-tests, effect sizes, confidence intervals and multiple-comparison correction are not reported; chart type was not analysed separately. |
| Evidence | [PDF p. 4](../raw/islam2024visualizing.md#p004-b003) (passage); [PDF p. 4](../raw/islam2024visualizing.md#p004-b004) (passage); [PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b003) (passage); [PDF p. 7](../raw/islam2024visualizing.md#p007-b003) (passage); [PDF p. 8](../raw/islam2024visualizing.md#p008-b004) (passage); [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [PDF p. 10](../raw/islam2024visualizing.md#p010-b004) (passage); [PDF p. 11](../raw/islam2024visualizing.md#p011-b003) (passage); [PDF p. 12](../raw/islam2024visualizing.md#p012-b003) (passage); [PDF p. 13](../raw/islam2024visualizing.md#p013-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b006) (passage) |

## Claim-level evidence

<a id="claim-islam-ca-encoding"></a>

### islam-ca-encoding

**Type:** `descriptive_documentation`  
**Claim:** CA represents a value and its uncertainty in one mark. Three copies of the circle or square, one per colour channel, are shifted outward from the centre by a radial offset that grows with uncertainty and blended together. The centre colour shows the predicted value and the colour-separated edges show the uncertainty.  
**Quantitative detail:** Radial displacement 0-9 px in the design; four quantized levels (33, 52, 71, 90) in the study.  
**Evidence:** [PDF p. 4](../raw/islam2024visualizing.md#p004-b004) (passage); [PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (passage); [Figure 3, PDF p. 5](../raw/islam2024visualizing.md#p005-b002) (figure); [Figure 4, PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (figure); [Figure 6, PDF p. 7](../raw/islam2024visualizing.md#p007-b002) (figure)
<a id="claim-islam-uncertainty-data"></a>

### islam-uncertainty-data

**Type:** `descriptive_documentation`  
**Claim:** The values and uncertainties came from MLP forecasts of daily COVID-19 new cases (WHO data) for the 100 most affected countries over 200 days. Uncertainty was the range of predicted values, averaged per country and divided by the maximum country average. For the study, values were rescaled to VSUP's eight colour levels; the authors favoured fairness to VSUP over showing absolute numbers.  
**Quantitative detail:** 100 countries, 200 forecast days; eight value colours.  
**Evidence:** [PDF p. 3](../raw/islam2024visualizing.md#p003-b003) (passage); [PDF p. 4](../raw/islam2024visualizing.md#p004-b003) (passage); [PDF p. 4](../raw/islam2024visualizing.md#p004-b004) (passage); [PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (passage)
<a id="claim-islam-four-components"></a>

### islam-four-components

**Type:** `descriptive_documentation`  
**Claim:** The study crossed encoding (CA, VSUP) with chart type (circle chart, grid chart) in four components. To match VSUP, CA uncertainty was quantized to four levels and CA marks were filled with VSUP's eight value colours. CA used a composite legend (value colours plus four CA sample marks); VSUP used its pie-shaped legend. The value colours were the same in both.  
**Quantitative detail:** 2 encodings x 2 chart types; four uncertainty levels (33, 52, 71, 90); eight value colours.  
**Evidence:** [PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b003) (passage); [PDF p. 8](../raw/islam2024visualizing.md#p008-b004) (passage); [Figure 7, PDF p. 8](../raw/islam2024visualizing.md#p008-b002) (figure); [Figure 8, PDF p. 8](../raw/islam2024visualizing.md#p008-b003) (figure); [Figure 9, PDF p. 9](../raw/islam2024visualizing.md#p009-b002) (figure); [Figure 10, PDF p. 9](../raw/islam2024visualizing.md#p009-b003) (figure)
<a id="claim-islam-task-procedure"></a>

### islam-task-procedure

**Type:** `descriptive_documentation`  
**Claim:** Each participant did all four components in a balanced Latin square order. A component had one example question and then eight questions in random order; each asked the participant to click the cell with a given value and uncertainty level. A correct answer scored 1 point, with no penalty for errors. SUS and NASA-TLX followed the four components and were answered once per encoding, with both chart types shown together.  
**Quantitative detail:** 8 questions per component, maximum 8 points; each component first for 8 of 32 participants.  
**Evidence:** [PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (passage); [PDF p. 6](../raw/islam2024visualizing.md#p006-b003) (passage); [PDF p. 7](../raw/islam2024visualizing.md#p007-b003) (passage); [PDF p. 8](../raw/islam2024visualizing.md#p008-b004) (passage); [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [Figure 5, PDF p. 6](../raw/islam2024visualizing.md#p006-b002) (figure); [Figure 11, PDF p. 10](../raw/islam2024visualizing.md#p010-b002) (figure); [Figure 12, PDF p. 10](../raw/islam2024visualizing.md#p010-b003) (figure)
<a id="claim-islam-sample"></a>

### islam-sample

**Type:** `descriptive_documentation`  
**Claim:** 32 participants took part online. Most (97%) were undergraduate or graduate students with a background in computer science or information and communication technology. Participants who failed an Ishihara colour vision test were asked to withdraw.  
**Quantitative detail:** N = 32; 97% students. Number excluded by the colour test, age and gender not reported.  
**Evidence:** [PDF p. 6](../raw/islam2024visualizing.md#p006-b003) (passage); [PDF p. 7](../raw/islam2024visualizing.md#p007-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b003) (passage)
<a id="claim-islam-accuracy-anova"></a>

### islam-accuracy-anova

**Type:** `empirical_finding`  
**Claim:** A one-way ANOVA found that accuracy was not equal across the four components. Means per component and post hoc comparisons are not reported.  
**Quantitative detail:** F(3, 124) = 3.850, p = 0.0113; between-groups SS 19.588, within-groups SS 210.285.  
**Evidence:** [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [Table I, PDF p. 10](../raw/islam2024visualizing.md#p010-b004) (table)
<a id="claim-islam-accuracy-ca-vs-vsup"></a>

### islam-accuracy-ca-vs-vsup

**Type:** `empirical_finding`  
**Claim:** With the two chart types combined, participants answered more questions correctly with CA than with VSUP. The authors set up a left-tailed paired t-test with the null hypothesis that CA performs at least as well as VSUP; t = 3.61 did not fall in the rejection region, and they conclude that CA's accuracy surpassed VSUP's. They describe the gain as about 10% and note that some participants did better with VSUP.  
**Quantitative detail:** CA mean 5.938 (SD 1.105, SEM 0.195) vs VSUP 5.422 (SD 1.078, SEM 0.191) of 8, N = 32 each; t = 3.61, critical t = -1.696; p-value not reported.  
**Evidence:** [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [PDF p. 10](../raw/islam2024visualizing.md#p010-b004) (passage); [PDF p. 11](../raw/islam2024visualizing.md#p011-b003) (passage); [Figure 13, PDF p. 11](../raw/islam2024visualizing.md#p011-b002) (figure)
<a id="claim-islam-time-ca-vs-vsup"></a>

### islam-time-ca-vs-vsup

**Type:** `empirical_finding`  
**Claim:** Response times were shorter with CA than with VSUP. The right-tailed paired t-test had the null hypothesis that CA was equal or faster; t = -2.656 did not fall in the rejection region, and the authors conclude CA was faster, by about 11%. Some participants were faster with VSUP, and some had markedly longer VSUP times.  
**Quantitative detail:** CA mean 8.675 (SD 2.320) vs VSUP 9.647 (SD 3.123), N = 32 each; t = -2.656, critical t = 1.696; p-value not reported. Units of the combined means not stated; Figure 14 plots per-chart times in minutes.  
**Evidence:** [PDF p. 11](../raw/islam2024visualizing.md#p011-b003) (passage); [PDF p. 12](../raw/islam2024visualizing.md#p012-b003) (passage); [Figure 14, PDF p. 12](../raw/islam2024visualizing.md#p012-b002) (figure)
<a id="claim-islam-sus"></a>

### islam-sus

**Type:** `empirical_finding`  
**Claim:** SUS scores were similar for the two encodings and did not differ significantly. Because both distributions failed the Shapiro-Wilk test, a Kruskal-Wallis test was used.  
**Quantitative detail:** CA 60.078 (SD 16.307) vs VSUP 61.094 (SD 14.227), N = 32 each; Shapiro-Wilk CA W = 0.913, p = 0.013, VSUP W = 0.889, p = 0.003; H = 0.146, df = 1, critical chi-square 3.841.  
**Evidence:** [PDF p. 12](../raw/islam2024visualizing.md#p012-b003) (passage); [PDF p. 13](../raw/islam2024visualizing.md#p013-b003) (passage); [Figure 15, PDF p. 13](../raw/islam2024visualizing.md#p013-b002) (figure)
<a id="claim-islam-nasa-tlx"></a>

### islam-nasa-tlx

**Type:** `empirical_finding`  
**Claim:** No NASA-TLX subscale differed significantly between CA and VSUP (Kruskal-Wallis, alpha = 0.05). Performance came closest; the other subscales had p > 0.66. Only temporal demand passed the normality check in both encodings.  
**Quantitative detail:** Mental demand H = 0.190, p = 0.6626; temporal demand H = 0.018, p = 0.8932; performance H = 3.610, p = 0.0574; effort H = 0.062, p = 0.8038; mental frustration H = 0.173, p = 0.6772; the second row (labelled 'Within groups') H = 0.062, p = 0.8038.  
**Evidence:** [Table II, PDF p. 14](../raw/islam2024visualizing.md#p014-b002) (table); [PDF p. 14](../raw/islam2024visualizing.md#p014-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b006) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b007) (passage); [Figure 15, PDF p. 13](../raw/islam2024visualizing.md#p013-b002) (figure)
<a id="claim-islam-volunteered-comments"></a>

### islam-volunteered-comments

**Type:** `empirical_finding`  
**Claim:** Few verbal comments were offered. Two participants called the CA representation 'deterministically difficult' although they performed better with CA; two said it is complex but gives more confidence to find the target; three said VSUP colours are very close, which puzzled them when selecting the target.  
**Quantitative detail:** Participants 4 and 21; 19 and 24; 14, 25 and 31 (of 32).  
**Evidence:** [PDF p. 14](../raw/islam2024visualizing.md#p014-b002) (passage)
<a id="claim-islam-vsup-critique"></a>

### islam-vsup-critique

**Type:** `theoretical_argument`  
**Claim:** The authors argue that VSUP suppresses values at high uncertainty by grouping them, and that putting value and uncertainty both in colour strains a limited budget of distinguishable hues, which forces quantization. CA instead keeps value in colour and shows uncertainty by spatial separation.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 2](../raw/islam2024visualizing.md#p002-b002) (passage); [PDF p. 3](../raw/islam2024visualizing.md#p003-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage)
<a id="claim-islam-colour-vision-speculation"></a>

### islam-colour-vision-speculation

**Type:** `author_interpretation`  
**Claim:** The authors speculate that CA may adapt better than VSUP to limited colour vision, because uncertainty is encoded by spatial separation and colour could be left to the value. They did not design or test CA for colour-blind users, who were excluded, and say this needs further study.  
**Quantitative detail:** Not tested.  
**Evidence:** [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage)
<a id="claim-islam-spatial-requirements"></a>

### islam-spatial-requirements

**Type:** `author_interpretation`  
**Claim:** CA needs space around each mark: chromatic copies must not overlap neighbouring objects, zooming needs extra care, and interaction with other glyph shapes is open. For choropleth maps the authors suggest a buffer between regions or shrinking the channel copies inside each region's boundary; lines, curves and silhouette-based charts would need CA applied locally.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage); [PDF p. 15](../raw/islam2024visualizing.md#p015-b002) (passage)
<a id="claim-islam-conclusion"></a>

### islam-conclusion

**Type:** `author_interpretation`  
**Claim:** The authors conclude that CA is statistically more accurate (10%) and faster (11%) than VSUP, while subjective assessments do not differ significantly. They propose further work on task-specific uses, more uncertainty levels, the scaling of displacement to uncertainty, and more realistic, continuous aberration.  
**Quantitative detail:** About 10% more accurate, 11% faster.  
**Evidence:** [PDF p. 1](../raw/islam2024visualizing.md#p001-b005) (passage); [PDF p. 15](../raw/islam2024visualizing.md#p015-b002) (passage)


## Conclusions

- The authors conclude that simulated chromatic aberration lets users identify targets defined by value and uncertainty more accurately and faster than VSUP, with no significant difference in SUS or NASA-TLX, and present it as a basic visual element that may extend to other charts and maps. **Evidence:** [PDF p. 1](../raw/islam2024visualizing.md#p001-b005) (passage); [PDF p. 15](../raw/islam2024visualizing.md#p015-b002) (passage)

## Limitations

- Most participants were university students, so results may not generalize to younger or older groups. Colour-blind people were excluded and CA was not designed or tested for them; other visual impairments (myopia, presbyopia, astigmatism) may matter. Chromatic copies must not overlap adjacent objects, zooming needs care, other glyph shapes are untested, and the simplified CA differs from real, continuous aberration. **Provenance:** `authors`. **Evidence:** [PDF p. 14](../raw/islam2024visualizing.md#p014-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage); [PDF p. 15](../raw/islam2024visualizing.md#p015-b002) (passage)
- Statistics: both one-sided t-tests were specified with the null hypothesis in the direction of the conclusion (CA at least as accurate; CA at least as fast) and were not rejected, so the reported superiority is not a formal rejection of a null hypothesis; the t values point in CA's favour, but p-values, effect sizes and confidence intervals are not reported. The ANOVA (df 3, 124) and the Kruskal-Wallis tests treat the within-subject scores as independent groups. Chart type was not analysed separately, and SUS and NASA-TLX were asked once per encoding for both chart types together. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [PDF p. 10](../raw/islam2024visualizing.md#p010-b004) (passage); [PDF p. 11](../raw/islam2024visualizing.md#p011-b003) (passage); [PDF p. 12](../raw/islam2024visualizing.md#p012-b003) (passage); [PDF p. 13](../raw/islam2024visualizing.md#p013-b003) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b004) (passage); [PDF p. 8](../raw/islam2024visualizing.md#p008-b004) (passage)
- Scope: a single lookup task (click the cell matching a given value and uncertainty with a legend), eight questions per component, four uncertainty levels and eight value colours on discrete circle and grid charts of about 25 cells; no decision task and no continuous field. How VSUP questions were scored where VSUP merges value colours at higher uncertainty is not reported. N = 32, mostly computer-science students; age, gender and the number excluded by the colour vision test are not reported. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 6](../raw/islam2024visualizing.md#p006-b003) (passage); [PDF p. 7](../raw/islam2024visualizing.md#p007-b003) (passage); [PDF p. 8](../raw/islam2024visualizing.md#p008-b004) (passage); [PDF p. 9](../raw/islam2024visualizing.md#p009-b004) (passage); [PDF p. 3](../raw/islam2024visualizing.md#p003-b003) (passage)
- The raw extraction interleaves the two columns line by line and scrambles Table I and Table II; both were checked against the rendered PDF. In the PDF itself: Table II labels its second row 'Within groups' where physical demand is expected; Section 5.5 refers to 'Figs. 3 and 4' for the component questions shown in Figures 7 and 8; the example displacements (0.8 maps to 6.4 px) do not match the stated 9 px scaling; Figure 15 plots NASA-TLX on a 0-20 axis although the text converts ratings to 0-100; and some in-text reference numbers point to unrelated entries ([6] for SUS is Brodlie et al.; [21] for tidybayes is Wickham's 'Tidy data'; [24] for image distortion is Hullman et al.). Figure 14 is in minutes, but the units of the combined timing means are not stated. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 10](../raw/islam2024visualizing.md#p010-b004) (passage); [PDF p. 14](../raw/islam2024visualizing.md#p014-b002) (passage); [PDF p. 7](../raw/islam2024visualizing.md#p007-b003) (passage); [PDF p. 5](../raw/islam2024visualizing.md#p005-b003) (passage); [PDF p. 13](../raw/islam2024visualizing.md#p013-b002) (passage); [PDF p. 12](../raw/islam2024visualizing.md#p012-b003) (passage); [PDF p. 3](../raw/islam2024visualizing.md#p003-b003) (passage); [PDF p. 2](../raw/islam2024visualizing.md#p002-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
