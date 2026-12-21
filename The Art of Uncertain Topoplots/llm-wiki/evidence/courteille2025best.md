---
id: "courteille2025best"
title: "What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey"
source_type: "web-based user survey with paired preference choices (within-subjects), plus thematic analysis of comments"
topics: ["juxtaposition versus superposition", "separate versus combined display", "geospatial uncertainty", "preference", "expertise", "spatial aggregation"]
---

# Research evidence: What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey

[Concise summary](../summaries/courteille2025best.md) · [Paper index](../index/courteille2025best.md) · [Full extracted text](../raw/courteille2025best.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** web-based user survey with paired preference choices (within-subjects), plus thematic analysis of comments  
**Evidence topics:** `juxtaposition versus superposition`, `separate versus combined display`, `geospatial uncertainty`, `preference`, `expertise`, `spatial aggregation`

## Research question

- What are end-users' preferences regarding the visualization of soil-map uncertainty (a separate map versus a coincident dot pattern), and where do their preferences lie along the trade-off between uncertainty and spatial resolution (aggregation level)? **Evidence:** [PDF p. 1](../raw/courteille2025best.md#p001-b009) (passage); [PDF p. 2](../raw/courteille2025best.md#p002-b002) (passage)

## Contributions

- The authors describe the study as the first in digital soil mapping to involve a large number of end-users (263) in evaluating uncertainty representations. It compares a separate uncertainty map with a dot-pattern coincident display at four aggregation levels, ranks 120 maps with Elo scores from paired choices, and relates preferences to an information-minus-uncertainty trade-off metric. **Evidence:** [PDF p. 1](../raw/courteille2025best.md#p001-b009) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b005) (passage); [PDF p. 5](../raw/courteille2025best.md#p005-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b010) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b010) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Online survey (LimeSurvey) in four parts: (1) socio-demographics and experience with soil maps; (2) tutorial with map reading (12 questions in total, used to detect reading errors) and two practice decisions, each followed by corrections; (3) ten land-planning decisions on outlined plots, in one of two randomly assigned variants (convert plots to artificial land, or conserve them; options Yes/No/I am unable to decide); (4) ten paired choices between two representations of the same spatial context. Each respondent saw both uncertainty displays (within-subjects). How the ten pairs were drawn for each respondent is not reported. Open comments were collected at the end. |
| Sample | Distributed March-July 2024 through French professional networks (mailing lists, forums, workshops, snowball via network coordinators; Table A.1) targeting geomaticians, urban planners, consultants and researchers. 1738 clicked the link, 280 completed the decision stage, 17 were excluded (14 for reading errors with an Isolation Forest, 3 for taking under 15 min), leaving 263. 237 from France, 25 from 11 other countries. Workplaces (Fig. 6): research institute or university 66 (25%), ministry or decentralized state service 30, parapublic sector 24, other categories smaller, unknown 57 (19 of them students). The sample slightly over-represents male and highly educated respondents, as do the AFES and GeoRezo networks it was compared with (Fig. 5). |
| Conditions | Soil quality index Agri-SPMI (score 15-20 in the study area) for about 2500 km2 around Nîmes, France. Four aggregation levels selected from 14 (Ward agglomerative clustering): 0 raster, 1 slightly, 2 moderately, 3 heavily aggregated; aggregated maps show the proportion of high-quality soils (0-100%). Soil quality in the BrBG diverging palette (11 intervals per the methods). Uncertainty (prediction error) in a 4-level greyscale. Two static uncertainty displays: S, a separate uncertainty map shown alongside the soil quality map (adjacent view); D, dot glyphs on the soil quality map whose grey level varies with uncertainty (coincident view), chosen to use the same visual variable (colour value) as S. Map sections at 1:12 000, about 1400 x 1800 m, with outlined plots, no real location. 15 spatial contexts sampled by Latin Hypercube Sampling on mean and heterogeneity of soil quality and of uncertainty; 15 x 4 x 2 = 120 maps. In the survey, S maps took the full screen width and D maps half of it. Thumbnails above the legend indicated each map's visualization and aggregation level. |
| Measurements | Paired choice of the option 'more adapted for making land planning decisions in the frame of the directive [they] had previously applied', or one of two no-preference answers (both suitable, neither suitable). 263 x 10 = 2630 choices; time per choice. Elo score per map. Map descriptors (mean spatial resolution, mean and variance of uncertainty and of soil quality) and per-map information content I and total uncertainty U. Self-reported understanding, expertise, confidence and ease. Open comments (98). |
| Analysis | Elo rating from pairwise matches (win 1, loss 0, tie 0.5; k = 32), computed in 15 round-robin tournaments (one per spatial context), with the match sequence shuffled 100 times and the Elo scores averaged. One-way ANOVAs of map Elo scores by uncertainty visualization and by aggregation level, Tukey post-hoc tests; p-values printed in Fig. 7 only. Descriptive analysis (scatter plots, boxplots) of Elo scores against map descriptors and respondent groups. Per-context ranking of aggregation levels using only choices between S-maps, compared with the standardized I - U metric. Thematic analysis (Clarke and Braun) of comments, discussed among three authors. 240 choices made in under 1 s were kept; the authors state results did not change without them. Effect sizes, Elo start value and the number of S-versus-D pairs or no-preference answers are not reported. |
| Evidence | [PDF p. 2](../raw/courteille2025best.md#p002-b002) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b002) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b004) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b005) (passage); [PDF p. 4](../raw/courteille2025best.md#p004-b003) (passage); [PDF p. 4](../raw/courteille2025best.md#p004-b004) (passage); [PDF p. 5](../raw/courteille2025best.md#p005-b003) (passage); [PDF p. 5](../raw/courteille2025best.md#p005-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b003) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b005) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b007) (passage); [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b006) (passage) |

## Claim-level evidence

<a id="claim-courteille-separate-vs-dot-displays"></a>

### courteille-separate-vs-dot-displays

**Type:** `descriptive_documentation`  
**Claim:** Two static uncertainty displays were compared. S placed a separate greyscale uncertainty map alongside the soil quality map (an adjacent view, the usual display in digital soil mapping). D placed dot glyphs on the soil quality map whose grey level varies with uncertainty (a coincident view), chosen so that both displays use the same visual variable, colour value. In the survey, S maps took the full screen width and D maps half of it.  
**Quantitative detail:** Uncertainty in a 4-level greyscale in both displays; soil quality in the BrBG palette.  
**Evidence:** [PDF p. 3](../raw/courteille2025best.md#p003-b005) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b004) (passage); [Fig. 1, PDF p. 3](../raw/courteille2025best.md#p003-b002) (figure); [Fig. 3, PDF p. 4](../raw/courteille2025best.md#p004-b002) (figure); [Fig. 4, PDF p. 5](../raw/courteille2025best.md#p005-b002) (figure)
<a id="claim-courteille-paired-choice-design"></a>

### courteille-paired-choice-design

**Type:** `descriptive_documentation`  
**Claim:** Each of 15 spatial contexts was shown in 8 versions (4 aggregation levels x 2 uncertainty displays), giving 120 maps. Respondents made ten choices, each between two maps of the same spatial context, of the one more adapted for a land-planning decision; two no-preference answers were allowed. Before this, they completed a tutorial and ten land-planning decisions in a convert or conserve variant.  
**Quantitative detail:** 15 x 4 x 2 = 120 maps; 10 choices per respondent; 2630 choices in total. Number of S-versus-D pairs not reported.  
**Evidence:** [PDF p. 4](../raw/courteille2025best.md#p004-b004) (passage); [PDF p. 2](../raw/courteille2025best.md#p002-b002) (passage); [PDF p. 5](../raw/courteille2025best.md#p005-b004) (passage); [PDF p. 5](../raw/courteille2025best.md#p005-b003) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b005) (passage)
<a id="claim-courteille-elo-ranking-method"></a>

### courteille-elo-ranking-method

**Type:** `methodological_claim`  
**Claim:** Choices were converted into an Elo score per map: the chosen map wins, a no-preference answer is a tie. Because Elo scores depend on match order, the sequence was shuffled 100 times and the scores averaged. Only maps of the same spatial context met, so scores came from 15 round-robin tournaments. Mean Elo scores were compared between displays and between aggregation levels with one-way ANOVAs and Tukey post-hoc tests.  
**Quantitative detail:** k = 32; win 1, loss 0, tie 0.5; 100 shuffles. The unit of the ANOVA is the map (120 maps), not the respondent.  
**Evidence:** [PDF p. 5](../raw/courteille2025best.md#p005-b003) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b007) (passage); [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage)
<a id="claim-courteille-end-user-sample"></a>

### courteille-end-user-sample

**Type:** `descriptive_documentation`  
**Claim:** The final sample was 263 end-users recruited through professional networks of geomaticians, urban planners, consultants and researchers. Researchers were over-represented, and some respondents who gave no workplace were students. The sample slightly over-represents male and highly educated respondents, a bias also seen in two professional networks used for comparison.  
**Quantitative detail:** 1738 clicked the link; 280 completed the decision stage; 17 excluded (14 reading errors, 3 under 15 min); 263 analysed. 237 from France, 25 from 11 other countries. Research institute or university 66 (25%); workplace unknown 57, of whom 19 (33%) students. Median survey time 31 min 4 s.  
**Evidence:** [PDF p. 6](../raw/courteille2025best.md#p006-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b007) (passage); [PDF p. 4](../raw/courteille2025best.md#p004-b003) (passage); [Fig. 5, PDF p. 7](../raw/courteille2025best.md#p007-b002) (figure); [Fig. 6, PDF p. 7](../raw/courteille2025best.md#p007-b003) (figure)
<a id="claim-courteille-separate-map-preferred"></a>

### courteille-separate-map-preferred

**Type:** `empirical_finding`  
**Claim:** Maps with the separate uncertainty map (S) had significantly higher Elo scores than maps with the dot pattern (D): end-users preferred the separate map as more adapted for the land-planning decision. This is a stated preference; accuracy or time of reading each display was not measured in this comparison.  
**Quantitative detail:** One-way ANOVA, p = 1.6e-13 (printed in Fig. 7, not in the text); Tukey letters a (D) and b (S). Medians read from Fig. 7 (approximate): D about 1235, S about 1325. 60 maps per display by design. F statistic, degrees of freedom and effect size not reported.  
**Evidence:** [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [Fig. 7, PDF p. 8](../raw/courteille2025best.md#p008-b006) (figure); [PDF p. 1](../raw/courteille2025best.md#p001-b009) (passage)
<a id="claim-courteille-moderate-aggregation-preferred"></a>

### courteille-moderate-aggregation-preferred

**Type:** `empirical_finding`  
**Claim:** End-users preferred moderately aggregated maps (level 2) over raster (level 0) and heavily aggregated maps (level 3). According to the text, slightly aggregated maps (level 1) did not have significantly higher or lower Elo scores than the other levels.  
**Quantitative detail:** One-way ANOVA, p = 0.00079 (printed in Fig. 7). Tukey letters in Fig. 7: level 0 a, level 1 ab, level 2 b, level 3 c. Exact pairwise p-values not reported.  
**Evidence:** [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [Fig. 7, PDF p. 8](../raw/courteille2025best.md#p008-b006) (figure)
<a id="claim-courteille-no-group-or-scenario-differences"></a>

### courteille-no-group-or-scenario-differences

**Type:** `empirical_finding`  
**Claim:** The authors found no difference in preferences across end-user groups, including researchers versus practitioners, and no significant effect of expertise in producing or using soil maps and uncertainty, confidence or ease. Preference patterns were consistent between the convert and conserve scenarios. None of the map descriptors had a clear link with Elo scores.  
**Quantitative detail:** Tests, statistics and group sizes not reported.  
**Evidence:** [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b006) (passage); [PDF p. 12](../raw/courteille2025best.md#p012-b002) (passage)
<a id="claim-courteille-preferences-by-spatial-context"></a>

### courteille-preferences-by-spatial-context

**Type:** `empirical_finding`  
**Claim:** Using only choices between S-maps, the preferred aggregation level was among the two best on the information-minus-uncertainty (I - U) trade-off in 10 of the 15 spatial contexts. In three contexts (B, L, O) a more aggregated map was preferred, and in two (D, E) a higher-resolution one. The raster map was preferred only in context D, which had very low uncertainty. The authors consider preferences unexplained in 3 of 15 contexts.  
**Quantitative detail:** 10/15 contexts matched the trade-off; 3 more aggregated, 2 less aggregated. The test behind 'significantly preferred' per context is not described.  
**Evidence:** [PDF p. 8](../raw/courteille2025best.md#p008-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b004) (passage); [Fig. 10, PDF p. 10](../raw/courteille2025best.md#p010-b002) (figure)
<a id="claim-courteille-comments-on-dot-pattern"></a>

### courteille-comments-on-dot-pattern

**Type:** `empirical_finding`  
**Claim:** In the thematic analysis, comments on the dot-pattern display were mostly negative. The authors report that these comments indicate S-maps were preferred over D-maps because of readability problems. A few respondents liked seeing both variables on one map without switching between two maps.  
**Quantitative detail:** 98 comments, 178 snippets, 9 labels, 3 themes. Table 1, respondents contributing: D visualization positive 4, negative 18; aggregated maps positive 6, negative 6. The discussion text says three respondents found the coincident display convenient.  
**Evidence:** [PDF p. 8](../raw/courteille2025best.md#p008-b006) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b007) (passage); [Table 1, PDF p. 11](../raw/courteille2025best.md#p011-b002) (table); [PDF p. 11](../raw/courteille2025best.md#p011-b003) (passage); [PDF p. 11](../raw/courteille2025best.md#p011-b005) (passage)
<a id="claim-courteille-dot-readability-explanation"></a>

### courteille-dot-readability-explanation

**Type:** `author_interpretation`  
**Claim:** The authors attribute the preference for the separate map to difficulties in reading the dot pattern: the maps were too small to read point values comfortably (map size was constrained by LimeSurvey), and the background and dot colours interacted. They add that the coincident display was unfamiliar to end-users used to separate soil quality and uncertainty maps.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 11](../raw/courteille2025best.md#p011-b005) (passage)
<a id="claim-courteille-aggregation-caution"></a>

### courteille-aggregation-caution

**Type:** `author_interpretation`  
**Claim:** The authors read the results as support for their hypothesis that end-users prefer intermediate aggregation with much lower uncertainty but enough spatial detail. Because aggregated maps were sometimes chosen although too coarse for plot-level decisions, they caution against using aggregation to make decisions artificially easier, and suggest facing uncertainty instead.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 12](../raw/courteille2025best.md#p012-b002) (passage)
<a id="claim-courteille-no-single-representation"></a>

### courteille-no-single-representation

**Type:** `author_interpretation`  
**Claim:** The authors conclude that the study found overall trends (a separate uncertainty map, intermediate aggregation) but that much of the preference pattern is unexplained and no single map representation works for everyone. They therefore suggest interactive maps that let users choose a representation, with education to avoid misuse.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 12](../raw/courteille2025best.md#p012-b002) (passage); [PDF p. 13](../raw/courteille2025best.md#p013-b002) (passage)
<a id="claim-courteille-preference-not-performance"></a>

### courteille-preference-not-performance

**Type:** `methodological_claim`  
**Claim:** The authors state that their results rely on stated preferences, which are not a good indicator of task performance, and that accuracy is hard to evaluate for environmental map decisions because there is rarely a right answer. They call for revealed-preference studies of whether displays lead to different conclusions in real decision tasks.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 13](../raw/courteille2025best.md#p013-b002) (passage)


## Conclusions

- End-users prefer uncertainty shown on a separate map rather than as a dot pattern on the soil map, and prefer moderately aggregated maps over raster and heavily aggregated ones. Precise design guidance is not possible because much of the preference pattern is unexplained; interactive maps that let users choose, with training in cartographic uncertainty, are suggested. **Evidence:** [PDF p. 1](../raw/courteille2025best.md#p001-b009) (passage); [PDF p. 11](../raw/courteille2025best.md#p011-b005) (passage); [PDF p. 13](../raw/courteille2025best.md#p013-b002) (passage)

## Limitations

- Only one alternative uncertainty visualization (the dot pattern) was evaluated; more options would need more comparisons, participants and tutorial time. The dot maps were too small to read comfortably because map size was constrained by LimeSurvey. **Provenance:** `authors`. **Evidence:** [PDF p. 11](../raw/courteille2025best.md#p011-b005) (passage)
- Results rely on stated preferences, which are not a good indicator of task performance; revealed-preference studies of real decisions are needed. **Provenance:** `authors`. **Evidence:** [PDF p. 13](../raw/courteille2025best.md#p013-b002) (passage)
- Preferences could only be compared between broad respondent groups, because Elo scores need many choices; personal factors may also shape preferences. **Provenance:** `authors`. **Evidence:** [PDF p. 12](../raw/courteille2025best.md#p012-b002) (passage)
- The S versus D comparison is confounded with display size and number of panels: S showed two maps side by side across the full screen width, D one map in half of it. Only one adjacent and one coincident design were tested, both with the same greyscale. The ANOVA compares Elo scores of 120 maps (60 per display), not respondents, with no model of respondent or spatial-context effects; the number of S-versus-D pairs, no-preference answers, Elo start value, effect sizes and exact Tukey p-values are not reported. No accuracy or response-time comparison of the two displays is reported. The per-context 'significantly preferred' statements have no described test. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 3](../raw/courteille2025best.md#p003-b002) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b005) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b007) (passage); [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b004) (passage)
- Internal inconsistencies: Fig. 7 gives level 3 its own Tukey letter (c), which would imply it differs from level 1 (ab), but the text says level 1 does not differ from any level. The methods describe an 11-interval soil quality palette, the discussion a 7-colour palette. Table 1 lists 4 respondents with positive comments on the dot pattern, the discussion three. The text names a 'General comments' theme, Table 1 'Relevance of the study'. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 7](../raw/courteille2025best.md#p007-b004) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b006) (passage); [PDF p. 3](../raw/courteille2025best.md#p003-b004) (passage); [PDF p. 11](../raw/courteille2025best.md#p011-b005) (passage); [PDF p. 11](../raw/courteille2025best.md#p011-b002) (passage)
- The raw extraction interleaves the two columns on most pages (e.g. pp. 1-2, 4-6, 8, 11-12) and splits the Elo formulas across several blocks. Table 1 (thematic analysis) is scrambled and Table A.1 (continued) mixes its columns. The ANOVA p-values and Tukey letters of Fig. 7 and the values of Figs. 5 and 6 appear only in the images. Pages 3, 5, 7, 8 and 11 were checked against the rendered PDF. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 5](../raw/courteille2025best.md#p005-b004) (passage); [PDF p. 6](../raw/courteille2025best.md#p006-b003) (passage); [PDF p. 8](../raw/courteille2025best.md#p008-b006) (passage); [PDF p. 11](../raw/courteille2025best.md#p011-b003) (passage); [PDF p. 14](../raw/courteille2025best.md#p014-b001) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
