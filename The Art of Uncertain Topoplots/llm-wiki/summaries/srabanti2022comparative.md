---
id: "srabanti2022comparative"
title: "A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data"
year: "2022"
topics: ["uncertainty visualization", "empirical evaluation", "geospatial visualization", "geospatial uncertainty", "sample-based visualization", "animation", "decision making"]
---

# A Comparative Study of Methods for the Visualization of Probability Distributions of Geographical Data

**Citation:** Sanjana Srabanti, Carolina Veiga, Edcley Silva, Marcos Lage, Nivan Ferreira and Fabio Miranda (2022)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `geospatial visualization`, `geospatial uncertainty`, `sample-based visualization`, `animation`, `decision making`  
**Drill down:** [paper index](../index/srabanti2022comparative.md) · [full extracted text](../raw/srabanti2022comparative.md)

## Why this paper matters

Adapts three non-spatial techniques for showing probability distributions to choropleth-style maps of regions and compares them in an in-person between-subjects user study (N = 78, 26 per technique). Distribution Dot Map (DDM): dots on a grid inside each region, placed at random and coloured by a sampled value. Hypothetical Outcome Maps (HOM): an animation of choropleth maps, each frame one sample of the regional distributions (660 ms per frame). Distribution Interaction Map (DIM): an interactive map in which a slider sets an interval and the map shows the probability of each region's value falling in it; double-clicking a region colours the others by the probability of being larger than it. Each region held an empirical distribution: monthly rainfall 2016-2018 in 184 cities of Pernambuco (36 values each) or monthly taxi trips in 29 Midtown Manhattan regions (12 values each). Participants answered 26 questions (13 per data set) in four tasks: retrieve value (probability of an interval), find extremes, compare two regions, and estimate the mean. Measures were relative error, completion time and five-point confidence; tests were Kruskal-Wallis with pairwise Mann-Whitney-Wilcoxon tests at alpha 0.01 after Bonferroni correction. The comparison questions varied region distance, region size and data variance. Comments were collected at the end and by thinking aloud.

## Key findings

- For retrieve value, find extremes and compare, DIM had significantly lower relative error than both DDM and HOM, and significantly higher confidence. For compare, DIM was also significantly faster than both; DDM and HOM did not differ in time.
- For estimating the mean, which DIM did not support with its own interaction, DIM had the largest error and longest time and the lowest confidence. Error differed significantly between all pairs except DIM and DDM; time and confidence differed between all pairs except DDM and HOM. The authors report that HOM had the highest accuracy for the mean.
- In the comparison task, a larger distance between the two regions significantly increased relative error with DDM and with HOM, but not with DIM (median error 0 in both conditions). Distance had no significant effect on time or confidence. Region size and data variance had no significant effect over both data sets; both mattered for DDM in the taxi data only.
- The authors report median relative errors above 0.25 for both DDM and HOM in the retrieve value task, which they consider likely too large for real applications. Exact medians, test statistics and p-values are not reported.

## Scope and cautions

- A single between-subjects study with 78 participants, all with at least a bachelor's degree and some statistics training; recruitment source not reported. Only significance at alpha 0.01 is reported, without test statistics, exact p-values, effect sizes or numeric medians; per-condition results are given only as box plots and stacked confidence bars. DIM computed the asked probability for three of the four tasks, so its advantage there reflects automated answers rather than reading a display. Completion-time results for find extremes are not reported, although the Discussion includes that task. The authors note limited regions and data sets and untested dot size and sampling choices for DDM.
