---
id: "courteille2025best"
title: "What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey"
year: "2025"
topics: ["uncertainty visualization", "empirical evaluation", "geospatial visualization", "decision making", "climate and ecology"]
---

# What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey

**Citation:** Léa Courteille, Léa Tardieu, Nadia Boukhelifa, Evelyne Lutton and Philippe Lagacherie (2025)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `geospatial visualization`, `decision making`, `climate and ecology`  
**Drill down:** [paper index](../index/courteille2025best.md) · [full extracted text](../raw/courteille2025best.md)

## Why this paper matters

Web-based survey (LimeSurvey, March-July 2024) of 263 end-users of soil maps in France and 11 other countries (geomaticians, urban planners, consultants, researchers; 280 completed the decision stage, 17 excluded). It tested two levers for communicating the uncertainty of a soil quality map (Agri-SPMI, near Nîmes): uncertainty visualization and spatial aggregation. Two static uncertainty displays: S, a separate greyscale uncertainty map shown beside the soil quality map (adjacent), and D, a dot pattern on the soil quality map whose dots vary in grey level (coincident). Both used the same 4-level greyscale; soil quality used a BrBG diverging palette. Each was shown at four aggregation levels (raster, slightly, moderately, heavily aggregated) for 15 spatial contexts, giving 120 maps. After a tutorial and ten land-planning decisions, each respondent made ten paired choices of the map 'more adapted for making land planning decisions', with two no-preference options. Choices were turned into Elo scores per map, compared by one-way ANOVA and Tukey tests. A thematic analysis coded 98 end-of-survey comments.

## Key findings

- Maps with the separate uncertainty map (S) had significantly higher Elo scores than maps with the dot pattern (D) (one-way ANOVA on the Elo scores of the 120 maps, p = 1.6e-13 printed in Fig. 7). This is a stated preference, not a performance measure.
- Moderately aggregated maps (level 2) were preferred over raster (level 0) and heavily aggregated maps (level 3) (ANOVA p = 0.00079 in Fig. 7, Tukey tests); slightly aggregated maps (level 1) did not differ significantly from the others, according to the text.
- No difference in preferences was found across end-user groups (researchers vs practitioners, expertise, confidence) or between the convert and conserve scenarios; no computed map descriptor had a clear link with Elo scores. Test statistics for these checks are not reported.
- In 10 of 15 spatial contexts the preferred map was one of the two best maps on the authors' information-minus-uncertainty (I - U) trade-off; the raw raster map was preferred in only one context, which had very low uncertainty.
- Comments on the dot pattern came from 18 respondents with negative and 4 with positive views (Table 1); the authors attribute the preference for S to readability problems of D (small map size, colour interactions).

## Scope and cautions

- Results are stated preferences from paired choices, not task accuracy or time. Only one coincident display (grey-level dots) was compared with the separate map; the two shared the same greyscale, and in the survey S filled the full screen width while D filled half of it, so layout is confounded with display size. The ANOVA compares Elo scores of maps (60 per display), not respondents; the number of S-versus-D pairs, of no-preference answers, effect sizes and exact Tukey p-values are not reported.
