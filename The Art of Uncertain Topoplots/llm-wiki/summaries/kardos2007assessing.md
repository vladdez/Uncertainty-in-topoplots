---
id: "kardos2007assessing"
title: "Assessing Different Approaches to Visualise Spatial and Attribute Uncertainty in Socioeconomic Data Using the Hexagonal or Rhombus (HoR) Trustree"
year: "2007"
topics: ["uncertainty visualization", "empirical evaluation", "geospatial visualization"]
---

# Assessing Different Approaches to Visualise Spatial and Attribute Uncertainty in Socioeconomic Data Using the Hexagonal or Rhombus (HoR) Trustree

**Citation:** J. Kardos, G. L. Benwell and A. B. Moore (2007)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `geospatial visualization`  
**Drill down:** [paper index](../index/kardos2007assessing.md) · [full extracted text](../raw/kardos2007assessing.md)

## Why this paper matters

Internet survey of six displays that show attribute and choropleth spatial boundary uncertainty of Dunedin City (New Zealand) 2001 census population with the HoR (hexagonal) trustree, a quadtree tessellation whose cells subdivide more where uncertainty is lower: attribute uncertainty is shown by cell size, boundary uncertainty by cell location. Attribute uncertainty was a relative error (standard deviation / mean) from Monte Carlo simulations of census and undercount error. Displays: (1) transparent trustree over the choropleth; (2) display 1 next to the plain choropleth ('map adjacency'); (3) a value-by-area trustree map (population classed on trustree cells) with the original areal unit boundaries overlain, which the authors call an emulation of texture overlay; (4) the value-by-area map without boundaries next to the choropleth; (5) the value-by-area map with boundaries next to the choropleth; (6) blinking between the value-by-area map and the choropleth at 12 user-selectable speeds (0.2-10 s). The survey was posted to 24 GIS list servers (mainly USA, some England); 61 complete responses, mostly from government and GIS backgrounds. For each display participants said whether it was usable; if so, they rated its ability to express attribute, spatial and overall uncertainty on a 1 (ineffective) to 5 (effective) scale; if not, they chose reasons. Results are descriptive percentages compared with a stated 5.7% margin of error; no significance tests between displays are reported.

## Key findings

- Share of the 61 participants who found each display usable: (1) overlay 58%, (2) overlay next to the choropleth 85%, (3) value-by-area with boundaries 80%, (4) value-by-area next to the choropleth 70%, (5) value-by-area with boundaries next to the choropleth 65%, (6) blinking 73% (text and Table 1).
- Among those who found a display usable, the share rating its ability to express spatial / attribute uncertainty as 'moderate, good or excellent': (1) 80/74%, (2) 82/82% in the text but 82/72% in Table 1, (3) 85/85%, (4) 97/95%, (5) 83/88%, (6) 82/87%. Ratings of overall uncertainty and reasons for 'not usable' are shown only in Fig. 3.
- Hypothesis verdicts (Table 1): H1 and H2 correct, H3, H4 and H6 partly correct, H5 disproved. Each of H2-H6 states that a display is more usable and effective than the previous one; the verdicts compare percentages, with a stated 5.7% margin of error at 95% confidence and no significance tests between displays.
- The authors conclude that display 2 (map adjacency) was the most usable and most effective, display 3 (value-by-area with boundaries) second. Blinking, expected to rate best from earlier surveys, did not; the most popular blinking interval was 1-2 s.
- All six displays were rated usable by more than half of the participants, unlike the methods in the authors' two earlier surveys. The authors note that displays further from the original areal unit boundaries were judged less usable.

## Scope and cautions

- Opinion survey of 61 self-selected GIS users (mainly from list servers in the USA), one map and one dataset, with no task accuracy or response times. Every participant judged all six displays; the authors name a possible positive bias toward the early displays and the lack of comparison methods in the same survey. Verdicts rest on percentage differences of a few points without significance tests; how the 5.7% margin of error was computed is not stated. Consecutive displays often differ in more than one feature (for example display 2 vs 3 changes both the uncertainty encoding and the layout). The text and Table 1 disagree on display 2's attribute rating (82% vs 72%).
