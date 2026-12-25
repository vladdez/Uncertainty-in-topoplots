# Structured review: patterns so far, criteria and coding axes

Draft of 1 December 2026. The patterns come from the former Table S3 (13 studies; [tables-s2-s3-archive.md](tables-s2-s3-archive.md)); Figures S1 and S2 now show 28 studies from 18 publications ([figures-s1-s2.md](figures-s1-s2.md)).

## What the former Table S3 showed

No single winner; the best design depends on the task. Five patterns across the 13 studies:

1. **The winner changes with the task**, even within one study (Sanyal, Gschwandtner,
   Sterzik). Full rankings are rare; many "≈" and "no clear winner".
2. **Error bars lose for probability and decisions** (Correll & Gleicher; Hullman and Kale:
   HOPs beat them; Sanyal), but do fine for reading an interval (Gschwandtner E2–E3).
3. **Distribution and outcome displays win for probability and decisions**: HOPs, quantile
   dotplots, CDFs, gradient. Our animation is a HOP.
4. **Preference differs from performance** (Gschwandtner; Correll & Gleicher) → supports
   Discussion 7.2.
5. **Maps point both ways**: Wainer (juxtaposed wins) and Correll 2018 (superimposed wins), but they
   asked opposite questions (see [table-layout.md](table-layout.md));
   MacEachren, Scholz: fuzziness most intuitive and preferred.

S3 cannot name an overall winner (tasks, data, measures and statistics differ). The lesson
is how to compare: per task, performance and preference separately, as we do.

Draft synthesis table (after the reading):

| Task                      | Tends to win                      | Tends to lose             |
|---------------------------|-----------------------------------|---------------------------|
| Read an interval or value | error bars, ambiguation           | —                         |
| Find extreme uncertainty  | depends (glyph size/color, noise) | —                         |
| Probability or decision   | HOPs, dotplots, gradient          | error bars                |
| Preference                | ambiguation, fuzziness, line + CI | often the best performers |
| Maps: two variables       | contested                         | —                         |

## Structured review

### Selection criteria (draft; confirm after reading)

Include a study only if:

- C1 empirical user study
- C2 compares two or more encodings of a value plus its uncertainty
- C3 2D/spatial data or an encoding from our design space
- C4 results per design
- C5 peer-reviewed, English, task, N and measures stated

Open: C2 wording, "plus its uncertainty" or "plus a second quantity"? The second keeps Wainer
(two census variables) without an exception; Padilla 2017 drops out either way.

### Coding axes (draft)

Code every study, then organize by design question.

| Axis                | Values                                                                  | Our designs                                               | Status (23 Dec 2026) |
|---------------------|-------------------------------------------------------------------------|-----------------------------------------------------------|----------------------|
| A1 Composition      | juxtaposed · superimposed · dynamic · text (none for the baseline)      | adjacent, interval triad · bivariate, markers · HOP animation · — | Done: by display, see [A1 by display](#a1-by-display) |
| A2 Encoding         | Maps · Color · Size · Symbols · Blur and texture · Dynamic · Samples · Intervals · Distributions · Text · Baseline (as in Figures S3–S4) | adjacent, bivariate (Maps) · markers (Size) · animation (Samples, HOP) · interval triad (Intervals, lower and upper bounds) | Done: Figures S3–S4, every compared display of the 25 studies (`compared` in `literature_2d_outcomes.csv`; groups in `scripts/literature_split_figures.R`). Adjacent maps and the Dynamic group also carry A1 |
| A3 Data             | 1D · 2D continuous · 2D discrete · 3D (as in Table 1)                   | 2D continuous                                             | Done: Table 1, all 23 publications (1D and 3D only outside the review, R3) |
| A4 Task             | Operation: retrieve · aggregate · compare · rank · search · count · decide; Target: value · uncertainty · both (after Kinkeldey et al. 2014, p. 7) | Task 1 (two-alternative forced choice, 2AFC): compare, value; Task 2 (selection on a grid): search, both | Done: `operation` and `target` in `literature_2d_outcomes.csv`, all 50 performance rows (A6 PT, PJ, DM) of 21 studies; subjective ratings stay with A6 (Aerts, Kardos, Scholz and Courteille have none). See [A4 by task](#a4-by-task) |
| A5 Participants     | lay people · students · domain-trained (as in Table 1)                  | domain-trained (EEG researchers)                          | Done: Table 1, all 23 publications |
| A6 Measures         | perceptual task · subjective rating · open-ended feedback · expert interviews · probability judgment · decision-making (as in Figure S2) | perceptual task, subjective rating, open-ended feedback (survey); expert interviews | Done: Figure S2, all 25 studies (`type` in `literature_2d_outcomes.csv`; feedback and interview columns of `literature_2d_screening.csv`) |

Status refers to the 25 included studies (23 publications) of the 2D review. Data origin (plan, "Later")
is coded only in the archive.

Design questions: juxtaposed vs superimposed · Intervals vs Samples · static vs dynamic ·
preference vs performance · lay vs domain-trained participants · value-only vs uncertainty-only
vs combined tasks.

A1 framework: Gleicher et al. 2011 (PDF in papers/), Javed & Elmqvist 2012.

A4 framework: Kinkeldey et al. 2014, p. 7 ([raw](../raw/kinkeldey2014assess.md#p007-b002)): value
retrieval of data, uncertainty or both at once; aggregation of uncertainty over an area (Evans 1997
among its examples); comparison; ranking; search for entities with a
given characteristic (extremes, clusters), extended to counting. The review leaves out decision
tasks and ranking "by combined data value and uncertainty", which "require interpretation"; our
Task 2 is such a combined task. Decide is added for the decision-making rows (A6 DM).

### A1 by display

How each display in Figures S3–S4 combines value and uncertainty. A study gets the A1 codes of the
displays it compares (`compared` in `literature_2d_outcomes.csv`). Values after Kinkeldey et al.
2014 (p. 3) and 2017 (p. 3): coincident (superimposed) or adjacent (juxtaposed) views, static or
dynamic ("animation and/or user interaction"); text is a fourth value. Decided 22 Dec 2026.

| Group            | Display                         | A1           | Studies | Basis |
|------------------|---------------------------------|--------------|---------|-------|
| Maps             | Adjacent maps                   | juxtaposed   | MacEachren 1998, Edwards, Aerts, Kardos, Nadav-Greenberg, Kubíček, Viard, Senaratne, Retchless, Correll, Ristovski, Schneider, Courteille | |
| Maps             | Bivariate map (discrete)        | superimposed | Evans, MacEachren 1998, Retchless, Correll | |
| Maps             | Bivariate map (continuous)      | superimposed | Kubíček, Retchless, Correll | |
| Maps             | Value-suppressing palette       | superimposed | Correll, Islam | |
| Color            | Lightness of areas              | superimposed | Leitner, Gebauer | Leitner: wetland areas, lighter = more certain (S3 footnote); Gebauer: heat scale on the height surface (Fig. 1, p. 3), was "Surface color". Rows name feature and carrier since 23 Dec 2026; areas and surfaces merged (you, 23 Dec 2026) |
| Color            | Lightness of markers            | superimposed | Edwards, Scholz, Courteille | Edwards: fill value of the graduated circle (p. 4), was "Circle fill"; Scholz: symbol lightness, was "Lightness"; Courteille: grey level of dots, was "Marker color" (you, 23 Dec 2026) |
| Color            | Lightness of marker outlines    | superimposed | Edwards | Value of the outline, "focus" (p. 4); was "Circle outline" (you, 23 Dec 2026) |
| Color            | Saturation of areas             | superimposed | Leitner, Clive, Sanyal | Sanyal: saturated to pale blue on the height surface (p. 5), was "Surface color" (you, 23 Dec 2026) |
| Color            | Saturation of markers           | superimposed | Sanyal | Glyphs saturated to pale blue (p. 5); was "Marker color" (you, 23 Dec 2026) |
| Color            | Transparency of areas           | superimposed | Schneider | Rate color faded by transparency, so paler on the page; was "Transparency" under Fill (you, 23 Dec 2026) |
| Color            | Transparency of markers         | superimposed | Scholz | Station symbols more transparent for more uncertainty; was "Transparency" under Fill (you, 23 Dec 2026) |
| Size             | Marker size                     | superimposed | Sanyal, Retchless | Was "Symbol size" (you, 23 Dec 2026) |
| Size             | Hexagonal cell size             | superimposed | Kardos | Transparent HoR trustree over the choropleth, or value-by-area trustree; cell size shows attribute uncertainty (Fig. 2, p. 98). New row; group Size with symbol size; "Tessellation size" became "Hexagonal cell size" (you, 23 Dec 2026) |
| Edges            | Fuzziness                       | superimposed | Scholz | Blurred symbol boundary |
| Edges            | Shape angularity                | superimposed | Scholz | Circle, octagon, pentagon: more angular for more uncertainty (PDF p. 15, Map 3); was "Symbol shape" (you, 23 Dec 2026) |
| Edges            | Chromatic aberration            | superimposed | Islam | "Color separated edges represent the amount of uncertainty" (p. 6). Group "Edges" (outline of a mark), "Lines" (line overlays) and "Fill" since 23 Dec 2026, were "Edges and lines" and "Fill" (you, 23 Dec 2026) |
| Lines            | Contour thickness               | superimposed | Senaratne | Uncertainty isolines over the PM10 raster, thicker for more uncertainty (p. 10, Fig. 3); was "Contours" (you, 23 Dec 2026). Groups "Edges and lines" (uncertainty on the outline of a mark, or lines) and "Fill" (inside the fill) replace "Blur and texture" and "Symbols" (you, 23 Dec 2026) |
| Fill             | Pattern fading                  | superimposed | Viard | Grid crosshatch over unchanged pressure colors, more visible with more uncertainty (Fig. 5, p. 517; implemented as pattern transparency); briefly under Transparency and Hatching (you, 23 Dec 2026) |
| Fill             | Hatching                        | superimposed | MacEachren 1998 | Diagonal black-and-white lines in the fill of unreliable areas only (binary; Plate 1, p. 1552); part of "Texture or pattern" until 23 Dec 2026 (you, 23 Dec 2026) |
| Fill             | Pattern density                 | superimposed | Leitner, Retchless | Leitner: finer or coarser texture; Retchless "Lines": denser, darker lines for lower certainty (Fig. 11f); from "Texture or pattern" (you, 23 Dec 2026) |
| Fill             | Spots                           | superimposed | Retchless | Retchless "Spots" (Fig. 11g, p. 11): black dot grid, plain, random white speckle, white-out; dots change order, lightness and presence together, so the row keeps the paper's name (you, 23 Dec 2026) |
| Dynamic          | Alternating maps                | dynamic      | Aerts, Kardos | Value map and uncertainty map take turns in one place. Aerts: model result and its uncertainty at 4 frames/s (p. 7). Kardos: blinking between the value-by-area trustree and the plain choropleth (Fig. 2, p. 98) |
| Dynamic          | Flickering                      | dynamic      | Evans | Land-use map and composite alternating at 4 frames/s; only the ≥95%-reliable cells change, so they flicker (p. 3). Split from Alternating maps again (you, 23 Dec 2026) |
| Dynamic          | Animated surface                | dynamic      | Gebauer | Removed with its only outcome, the multi-modal comparison with the glyphs (you, 23 Dec 2026) |
| Dynamic          | Interactive range              | dynamic      | Srabanti | Interactive; "user interaction" in Kinkeldey 2017's dynamic (p. 3); Srabanti's DIM; renamed "Interactive range" (you, 23 Dec 2026) |
| Samples          | HOP                             | dynamic      | Blenkinsop, Srabanti, Zhao | |
| Samples          | HOP + lightness                 | dynamic      | Blenkinsop | Linked grey-scale membership image; renamed from "HOP + greyscale" (you, 23 Dec 2026) |
| Samples          | HOP + bar height                | dynamic      | Blenkinsop | Linked membership histograms (Fig. 6); renamed from "HOP + histogram" (you, 23 Dec 2026) |
| Samples          | HOP + band width                | dynamic      | Blenkinsop | Linked fuzzy spectral signatures, spread bands per spectral band (Fig. 5); renamed from "HOP + spectral signatures" (you, 23 Dec 2026) |
| Small multiples  | Static ensemble                 | juxtaposed   | Zhao | 2 × 5 small multiples ([summary](../summaries/zhao2026evaluating.md)). Moved to Small multiples (you, 23 Dec 2026) |
| Samples          | Dot map                         | superimposed | Srabanti | |
| Intervals        | Upper-bound map                 | juxtaposed   | Nadav-Greenberg | All bounds juxtaposed (decision); shown beside the median chart in every condition ([p. 6](../raw/nadavgreenberg2008uncertainty.md#page-006)). Coded as Adjacent maps: one 90th-percentile map beside the median map, like the margin-of-error map, so Nadav-Greenberg compares nothing and has no column (you, 23 Dec 2026) |
| Intervals        | Interval heatmaps               | juxtaposed   | Schneider | All bounds juxtaposed (decision); "adjacent displays showing the lowest and highest likelihoods" (Tennant & Randall 2025, [p. 6](../raw/tennant2025human.md#page-006)). Kept: two bound maps, no most-likely map; uncertainty only in their difference (Fig. 4, p. 7) (you, 23 Dec 2026). Was "Lower and upper bounds"; the new name says what the maps look like (you, 25 Dec 2026) |
| Intervals        | Error bars                      | superimposed | Sanyal | |
| Intervals        | Interval rings                  | superimposed | Gebauer, Ristovski | Inner disc µ − σ, ring µ, corners µ + σ on one color scale (Ristovski Fig. 3, p. 5); multi-peak variants with one slice or ring per peak (Gebauer Fig. 3, p. 4), footnote in Figure S3. Was "Circular glyph" under Symbols, then "Bullseye" (you, 23 Dec 2026); "bull's-eye plot" is a heart map in medical imaging. "Rings: mean ± SD" for a short time, then "Interval rings", which is easier to say; "CI rings" would be wrong, because they show the SD and neither paper calls it a confidence interval (you, 25 Dec 2026) |
| Distributions    | Box plot                        | juxtaposed   | Nadav-Greenberg | "a box plot graph for each forecast location", beside the median chart ([pp. 6](../raw/nadavgreenberg2008uncertainty.md#page-006) and [8](../raw/nadavgreenberg2008uncertainty.md#page-008), Figure 4). Dropped from Figures S3 and S4: three box plots beside the map, not a 2D display (you, 23 Dec 2026) |
| Small multiples  | Small-multiple distributions    | superimposed | Ristovski | One plot per voxel in place of the image (Fig. 1, p. 2; panning "the image with the plots", [p. 10](../raw/ristovski2019uncertainty.md#page-010)). Renamed from "Distribution plot", moved to Small multiples (you, 23 Dec 2026) |
| Text             | Text                            | text         | Edwards, Clive | Edwards: "a verbal description of how data certainty varied across the mapped region" in the legend ([p. 8](../raw/edwards2001visualizing.md#page-008)). Clive: On the map: "Heavy Rain / Confidence Low" with an arrow to each forecast area ("a text label defining the confidence level", [p. 8](../raw/clive2023visual.md#page-008); Fig. 3a–b, p. 6). Legend statement and Text label merged as "Text" (you, 23 Dec 2026) |
| Baseline         | No uncertainty shown            | none         | Leitner, Viard, Retchless, Ristovski, Schneider | |

Our designs: adjacent maps and interval triad juxtaposed; bivariate map and markers superimposed;
HOP dynamic. The group "Dynamic" in Figures S3–S4 was "Animation" until 22 Dec 2026; the interactive
probability map moved there from "Maps".

### A4 by task

Coded 22 Dec 2026 from the task wording in each paper. A row that pools several tasks gets every
code, separated by ";". Targets over the 50 rows: value 13, uncertainty 18, both 16, mixed 3.
Our Task 1 is compare, value; Task 2 is search, both.

Judgment calls:

- Value is the mapped quantity even when it is itself a probability: Ristovski's ablation
  probability is value, its uncertainty is uncertainty (T1–T3, [evidence](../evidence/ristovski2019uncertainty.md)).
- A probability judged from the distribution is both: Srabanti's probability, extreme and
  comparison questions; Schneider's comparative judgment ("where will there be more aftershocks",
  equal rates, different uncertainty).
- Clive's chance of rain from a confidence level is retrieve, uncertainty: the confidence level is
  read and turned into a number.
- Decide only where no other operation fits: Viard's two DM questions are compare and rank (worst
  possible overpressure, so both); Nadav-Greenberg, Senaratne, Leitner and Clive's walk are decide.
- Evans: questions 2–5 pooled (Fig. 12): a site choice (decide) and area proportions of reliable
  land cover (aggregate); both ([p. 8](../raw/evans1997dynamic.md#p008-b009), [p. 9](../raw/evans1997dynamic.md#page-009)).
- Edwards: recall from memory of the value at X and the certainty at Y on an outline map (Figure 7,
  PDF p. 13) is retrieve.
- MacEachren's local task asked for rate and reliability categories separately: retrieve,
  value;uncertainty. Kubíček asked for value, uncertainty and their combination: search,
  value;uncertainty;both ([p. 6](../raw/kubicek2011thematic.md#p006-b003)). Gebauer's multi-modal tasks
  (7–12): search;retrieve;compare, value;uncertainty.
- Zhao's correlated region is a structure of the ensemble, so uncertainty; marking it is search.

### Source pool

The reviews' studies + the current 13 + a forward search for 2019–2026 (papers citing
Hullman 2019; TVCG/CHI/EuroVis). Experts: `gillmann2021uncertainty`.

First candidates (verify): Evans 1997, Aerts et al. 2003, Ruginski et al. 2016, Padilla et
al. 2017 (hurricanes), Coninx et al. 2011, Kale et al. 2021. Evans 1997 and Aerts 2003 were
read in the full text on 7 Dec: not layout tests, see
[layout-related-papers.md](layout-related-papers.md).
