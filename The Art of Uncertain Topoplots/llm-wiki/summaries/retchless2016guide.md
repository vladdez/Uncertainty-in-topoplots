---
id: "retchless2016guide"
title: "Guidance for representing uncertainty on global temperature change maps"
year: "2016"
topics: ["uncertainty visualization", "empirical evaluation", "geospatial visualization", "bivariate color maps", "climate and ecology", "non-expert communication"]
---

# Guidance for representing uncertainty on global temperature change maps

**Citation:** David P. Retchless and Cynthia A. Brewer (2016)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `geospatial visualization`, `bivariate color maps`, `climate and ecology`, `non-expert communication`  
**Drill down:** [paper index](../index/retchless2016guide.md) · [full extracted text](../raw/retchless2016guide.md)

## Why this paper matters

Reviews colour and pattern combinations for coincident-bivariate maps and tests eight coincident styles for global temperature change (CMIP5, RCP8.5 and RCP4.5) and its certainty in an online between-subjects survey of US Mechanical Turk workers (274 completed of 346 who began). Five styles show certainty with colour (Chroma, Chroma & Value, Overlay/Classed, Overlay/Unclassed, White Mixing) and three with pattern over colour-coded temperature (Lines, Spots, Squares). Two controls: an Adjacent style (large temperature map plus a small greyscale certainty map) and a temperature-only style (None). Maps used 20 classes: five temperature classes by four certainty classes (Overlay/Unclassed left certainty unclassed). Participants ranked seven rectangular regions by average temperature change and then by average certainty; accuracy was Kendall's tau distance to the correct order (0-21), analysed by negative binomial regression with Adjacent as reference. Users of coincident styles then chose a preferred style from a gallery of all eight.

## Key findings

- An adjacent control was tested: a large temperature map with a small greyscale certainty map beside it. It had the lowest Kendall's tau distance on both ranking tasks and served as the regression reference; no coincident style was significantly better than it.
- Temperature ranking was accurate for all styles (each style group's median distance < 2, IQR including 0). Only Chroma & Value (distance ratio 6.08), Overlay/Classed (4.62) and Lines (4.34) were significantly worse than Adjacent (p < .01, Bonferroni-corrected); the authors note the absolute differences are small because Adjacent distances are near zero.
- Certainty ranking was less accurate than temperature ranking. All five colour-based styles (ratios 1.67-1.98) and the temperature-only control (2.18) were significantly worse than Adjacent; the three patterned styles (Lines 1.29, Spots 1.42, Squares 1.45) did not differ significantly from Adjacent.
- Preference among coincident users: Spots 32.23% (plurality), White Mixing 16.94%, Overlay/Unclassed 14.05%, Chroma 8.26%, Overlay/Classed 7.85%, Chroma & Value 7.44%, Squares 6.61%, Lines 5.37%, NA 1.24%. No statistical test of preferences was reported.

## Scope and cautions

- Coincident styles were compared only with the Adjacent reference, not with each other; per-style n, exact p-values and model fit are not reported. Tasks asked for temperature and certainty separately, never jointly. The adjacent certainty map was small and greyscale, so layout is confounded with map size and encoding. The text calls Spots best for certainty ranking although Lines has the lower coefficient in Table 6.
