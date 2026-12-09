# Juxtaposed vs superimposed uncertainty displays: empirical literature

**DONE (7 Dec 2026). Historical page.** Current state: [juxtaposed-superimposed-uncertainty.md](juxtaposed-superimposed-uncertainty.md).
The 3 Dec version is in git (commit 6695333); on 7 Dec this page was partly corrected and narrowed
before the new page was started.

Search done 3 Dec 2026. Context: our six topoplot designs. Adjacent maps (value map + SE map) and the
CI triad (mean−SE, mean, mean+SE) are juxtaposed. Bivariate color maps are integrated (superimposed,
one color for both). Uncertainty markers (glyph size on the value map) are superimposed but separable.
The HOP animation is temporal. Our results: people preferred adjacent maps, rated bivariate maps less
helpful, and no design beat the basic map on accuracy.

Every paper below was checked against a real record (Crossref, OpenAlex, Semantic Scholar, publisher
or repository page). Where a result comes only from a secondary source (mostly the Kinkeldey et al.
2014 review, which we already cite), this is said in the entry. "Supports" is my synthesis, not the
authors' wording.

## Summary

- There is no overall winner. The evidence splits by task, and by how the two variables are combined.
- **Reading one value at one place** (the value, or the uncertainty): adjacent maps do as well or better.
  Schneider et al. 2022 (N = 884): adjacent maps gave the most accurate uncertainty readings. Gerharz &
  Pebesma 2009: uncertainty was read better from adjacent maps than from a bivariate map.
- **Reading the value is rarely harmed by adding uncertainty**, in any arrangement (Edwards & Nelson
  2001; Schneider et al. 2022; MacEachren et al. 1998 for the separable overlay). This fits our null
  result for accuracy.
- **Combining value and uncertainty in one judgment** (rank areas, pick a site, decide) tends to favor
  one integrated map. Viard et al. 2011: adjacent maps were less accurate in a complex ranking task.
  Correll et al. 2018 points the same way. Kinkeldey et al. 2014 explain it by the eye
  movements needed between two maps.
- **How the map is integrated matters more than whether it is integrated.** Color-only bivariate maps
  (hue/lightness/saturation for both variables) do worst. MacEachren et al. 1998: an integral color
  map hid clusters and made it hard to read the two variables apart. Retchless & Brewer 2016:
  color-based bivariate maps were worse than adjacent maps for ranking uncertainty and interfered with
  reading the value. Separable overlays (texture, pattern, spots, glyphs) did about as
  well as adjacent maps. This matches our low ratings for the bivariate maps.
- **Preference** often goes to adjacent maps: MacEachren et al. 1998 ("more pleasant and easier to
  use", per Kinkeldey), Gerharz & Pebesma 2009, Senaratne et al. 2012/2013. This matches our preference result. Preference and accuracy do not always agree.
- **Bounds displays** (like our CI triad) are a special case. Schneider et al. 2022: lower/upper bound
  maps were the worst for reading the uncertainty level, but the only design that made people expect
  "surprises" in uncertain areas.
- **HOP vs side by side:** only Zhao & Berger 2025 compare an animation of samples (a HOP, in their
  words) with small multiples of samples, on 2D scalar fields. Small multiples gave more self-reported
  detections of a correlated region (large regions only); the animation located the region more
  accurately. Animations of time or of a change between two datasets are left out (not HOPs).
  Lundström et al. 2007 (radiologists) found a probabilistic animation more accurate than a static
  rendering without uncertainty; not a layout test, but a candidate for the paper's HOP section.
- **Maps and heatmaps:** almost all direct adjacent-vs-coincident uncertainty evidence comes from
  cartography (choropleths, rasters, forecast maps). Direct heatmap evidence is thin (Zhao & Berger
  2025).
- **Neuroimaging:** I found no user study that compares juxtaposed and superimposed uncertainty displays
  for EEG, MEG or fMRI maps. Engel & Burton 2013 and Allen et al. 2012 (both cited) remain the closest.

## Table (sorted by relevance)

| # | Paper | Data | Juxtaposed vs superimposed | N | Supports (my synthesis) | Rel. |
|---|---|---|---|---|---|---|
| 1 | Schneider et al. 2022, NHESS | Forecast raster map | Adjacent maps vs transparency map vs lower/upper bound maps vs no uncertainty | 884 (MTurk) | Depends on task | High |
| 2 | MacEachren, Brewer & Pickle 1998, Env. Plan. A | Choropleth | Adjacent maps vs coincident separable (texture) vs coincident integral (color) | n/a in abstract | Juxtaposed or separable overlay; against integral color | High |
| 3 | Retchless & Brewer 2016, Int. J. Climatol. | Global raster map | 8 coincident bivariate styles (+ adjacent control, see note) | n/a in abstract | Separable pattern ≈ adjacent; color-only worse | High |
| 4 | Viard, Caumon & Lévy 2011, Comput. Geosci. | 2.5D surface map | Adjacent vs coincident (texture/transparency) vs no uncertainty | 123 geology students | Superimposed for complex tasks; no difference for simple | High |
| 5 | Gerharz & Pebesma 2009, Geoinformatik | Raster (air quality) | Adjacent maps vs whitening bivariate map vs interactive tool | 10 geoscientists | Juxtaposed | High |
| 6 | Senaratne et al. 2012 (AGILE) + Senaratne, Reusser & Schreck 2013 (GeoViz) | Raster/spatial | Adjacent maps vs contouring, symbols, error bars, interactive tools | 48 (2013) | Juxtaposed (preference and performance) | High |
| 7 | Zhao & Berger 2025, arXiv / IEEE VIS 2025 | 2D scalar fields (color-mapped) | Small multiples vs animation | 88 (Prolific) | Juxtaposed over animation (some conditions) | High |
| 11 | Edwards & Nelson 2001, Cartogr. Perspect. | Graduated circles | Bivariate symbols vs legend diagram/statements | n/a | Superimposed (vs legend) | Medium |
| 21 | Lundström et al. 2007, TVCG | Medical volume rendering | Probabilistic animation (HOP-like) vs static rendering; not a layout test | Radiologists | Animation; for the paper's HOP section | Low |

## Per-paper details

### 1. Schneider, McDowell, Guttorp, Steel & Fleischhut 2022

- **Reference:** Schneider, M., McDowell, M., Guttorp, P., Steel, E. A., & Fleischhut, N. (2022).
  Effective uncertainty visualization for aftershock forecast maps. *Natural Hazards and Earth System
  Sciences*, 22, 1499–1518. https://doi.org/10.5194/nhess-22-1499-2022
- **Data:** Raster forecast map (aftershock rate) with its uncertainty. Close to a heatmap.
- **Compared:** Adjacent forecast and uncertainty maps (juxtaposed); one color map with uncertainty as
  transparency (superimposed); lower- and upper-bound maps of a ~95% interval (juxtaposed bounds, close
  to our CI triad); baseline map without uncertainty.
- **Task:** Read off rate and uncertainty at a point; find a location with a given combination; choose
  which of two locations will have more aftershocks ("sure bet" and "surprise" trials).
- **Participants:** 884 US MTurk workers (California, Oregon, Washington); about 220 per condition;
  pre-registered, between subjects.
- **Main result:** Rate reading was about equal in all designs and equal to the baseline. Adjacent maps
  were the most accurate for reading uncertainty; transparency was 6.8 points lower and bounds 12.2
  points lower. All designs did equally well for "sure bets". Only the bounds design made people pick
  the high-uncertainty location in "surprise" trials; adjacent and transparency designs did not. No
  time differences that mattered.
- **Supports:** Depends on task. Adjacent best for reading; bounds best for anticipating risk; the
  integrated transparency map did not win any task.
- **Relevance: High.** Same three families as our study (adjacent, integrated, bounds), on a continuous
  map, with a large sample and a null result for value reading like ours. Already discussed in Tennant
  & Randall 2025 (which we cite), but not in refs.bib.

### 2. MacEachren, Brewer & Pickle 1998

- **Reference:** MacEachren, A. M., Brewer, C. A., & Pickle, L. W. (1998). Visualizing georeferenced
  data: Representing reliability of health statistics. *Environment and Planning A*, 30(9), 1547–1561.
  https://doi.org/10.1068/a301547
- **Data:** Choropleth mortality maps with reliability.
- **Compared:** Adjacent maps (one for data, one for reliability) vs coincident visually separable
  (color fill + texture overlay) vs coincident visually integral (color characteristics for both).
- **Task:** Recognize unreliable data; notice clusters; characterize patterns.
- **Participants:** Not stated in the abstract.
- **Main result (abstract):** The separable texture overlay let readers spot unreliable data without
  hurting cluster detection. The integral color map inhibited perception of clusters with some
  unreliable units and made it hard to consider data and reliability independently. Per Kinkeldey et
  al. 2014: adjacent maps were judged "more pleasant and easier to use", and the texture overlay gave
  performance comparable to adjacent maps.
- **Supports:** Juxtaposed or separable superimposed; against integral bivariate color.
- **Relevance: High.** Directly parallels our finding that bivariate color maps were rated less helpful
  while adjacent maps were preferred. Our markers are a separable overlay, like the texture here.

### 3. Retchless & Brewer 2016

- **Reference:** Retchless, D. P., & Brewer, C. A. (2016). Guidance for representing uncertainty on
  global temperature change maps. *International Journal of Climatology*, 36(3), 1143–1159.
  https://doi.org/10.1002/joc.4408
- **Data:** Global raster maps of projected temperature change (CMIP5) with model uncertainty.
- **Compared:** Eight coincident-bivariate styles (color for both vs color + pattern). A search-engine
  summary also lists an adjacent-map control and a temperature-only control (ten styles); I could not
  confirm this in the full text.
- **Task:** Rank map regions by temperature change and by uncertainty (Kendall's tau distance).
- **Participants:** Not in the abstract. The same summary reports 346 respondents, 274 completed
  (unverified).
- **Main result (abstract):** Color for temperature plus pattern for uncertainty kept the two variables
  most separable. Spot symbols over hue/lightness were best for uncertainty ranking, second for
  temperature ranking, and preferred. A color-only overlay (lightness/saturation for uncertainty) did
  well on uncertainty ranking but interfered with temperature ranking. Unverified summary: compared to
  the adjacent style, patterned styles were not significantly different on uncertainty ranking, while
  color-based styles were significantly worse.
- **Supports:** Separable superimposed ≈ juxtaposed; color-only bivariate worse.
- **Relevance: High.** Continuous raster maps; color-only bivariate hurts the value reading, which
  supports why our bivariate maps did poorly. Check the adjacent-control result in the full text before
  citing it.

### 4. Viard, Caumon & Lévy 2011

- **Reference:** Viard, T., Caumon, G., & Lévy, B. (2011). Adjacent versus coincident representations
  of geospatial uncertainty: Which promote better decisions? *Computers & Geosciences*, 37(4), 511–520.
  https://doi.org/10.1016/j.cageo.2010.08.004
- **Data:** 2.5D pressure surface of an oil and gas reservoir (a continuous field).
- **Compared:** Adjacent data and uncertainty maps vs coincident display (texture with varying
  transparency) vs data without uncertainty.
- **Task:** Decisions for well placement; simple comparison and more complex ranking.
- **Participants:** 123 geology graduate students.
- **Main result:** The abstract gives design only. Per Kinkeldey et al. 2014: the simple comparison
  task gave similar results for both; in the complex ranking task, adjacent views led to less accurate
  answers than the coincident view.
- **Supports:** Superimposed for complex tasks; no difference for simple tasks.
- **Relevance: High.** The main counterweight to the "adjacent is fine" studies, on a continuous field.
  Our tasks were mostly simple readings, which may explain why adjacent did not lose.

### 5. Gerharz & Pebesma 2009

- **Reference:** Gerharz, L. E., & Pebesma, E. J. (2009). Usability of interactive and non-interactive
  visualisation of uncertain geospatial information. In W. Reinhardt, A. Krüger & M. Ehlers (Eds.),
  *Geoinformatik 2009 Konferenzband* (ifgiprints 35, pp. 223–230). Osnabrück. No DOI. Record:
  https://cris.uni-muenster.de/portal/en/publication/24302922
- **Data:** Interpolated air-quality raster with uncertainty.
- **Compared:** Adjacent maps (value and uncertainty) vs bivariate coincident map with whitening vs an
  interactive expert tool (Aguila).
- **Task:** Retrieve data values and uncertainty values; give opinions.
- **Participants:** 10 interviewees with a geoscience background.
- **Main result:** Abstract: "a clear preference for the simplest method of displaying value and
  uncertainty in adjacent maps". Per Kinkeldey et al. 2014: uncertainty retrieval was more successful
  with adjacent maps, no difference for data retrieval; all ten found adjacent maps easy, only five
  found the coincident map easy.
- **Supports:** Juxtaposed.
- **Relevance: High.** Same pattern as ours: preference for adjacent, no difference in value reading.
  Small sample.

### 6. Senaratne et al. 2012 and Senaratne, Reusser & Schreck 2013

- **References:** Senaratne, H., Gerharz, L., Pebesma, E., & Schwering, A. (2012). Usability of
  spatio-temporal uncertainty visualisation methods. In *Bridging the Geographic Information Sciences*
  (Lecture Notes in Geoinformation and Cartography, pp. 3–23). Springer.
  https://doi.org/10.1007/978-3-642-29063-3_1
  — Senaratne, H., Reusser, D., & Schreck, T. (2013). Usability of uncertainty visualisation methods:
  A comparison between different user groups. GeoViz 2013 abstract.
  https://bib.dbvis.de/uploadedFiles/Abstract_GeoViz2013.pdf
- **Data:** PM10 raster (contouring, adjacent maps), ozone, land use (symbols).
- **Compared:** Adjacent maps vs contouring vs symbols (static), plus interactive error-bar and GIS tools.
- **Task:** Decision questions (performance as proportion correct), then preference.
- **Participants:** 48 in the 2013 web study, from eight user domains. N for 2012 not verified.
- **Main result:** 2013 abstract: most users from all domains performed well with adjacent maps,
  symbols and contouring; the interactive tools were hardest. Several domains chose adjacent maps as
  their first preference. Per Kinkeldey et al. 2014, the 2012 study found static methods outperformed
  dynamic ones, with preference matching performance for the static methods.
- **Supports:** Juxtaposed (preference; performance equal to the other static methods).
- **Relevance: High** for the preference result. The 2013 item is a conference abstract.

### 7. Zhao & Berger 2025

- **Reference:** Zhao, Y., & Berger, M. (2025). Evaluating judgment of spatial correlation in visual
  displays of scalar field distributions. arXiv:2507.17997; presented at IEEE VIS 2025.
  https://doi.org/10.48550/arXiv.2507.17997
- **Data:** Distributions of color-mapped 2D scalar fields (samples from a random field), i.e. heatmaps.
- **Compared:** Juxtaposed small multiples of samples vs animation of samples; viridis vs single-hue
  color scale.
- **Task:** Find a region that is strongly correlated across samples.
- **Participants:** 88 (Prolific), 22 per between-subject cell.
- **Main result:** "Under certain conditions, small multiples leads to higher recognition compared to
  animation", mainly for large regions. Viridis helped only for weak correlation. Localization accuracy
  (IoU) was lower with small multiples.
- **Supports:** Juxtaposed over animation, depending on condition.
- **Relevance: High.** The closest stimulus to our HOP animation (samples of a 2D field shown as frames
  vs side by side).

### 11. Edwards & Nelson 2001

- **Reference:** Edwards, L. D., & Nelson, E. S. (2001). Visualizing data certainty: A case study
  using graduated circle maps. *Cartographic Perspectives*, 38, 19–36.
  https://doi.org/10.14714/cp38.793
- **Data:** Graduated circle (point symbol) maps.
- **Compared:** Bivariate symbols (value-size; "focus" by circle line value) vs reliability diagram in
  the legend vs legend statements. No adjacent map.
- **Task:** Identify and extract certainty and thematic values; confidence.
- **Participants:** N not found.
- **Main result (abstract):** Hardest with legend statements. Best when certainty was "wedded to
  thematic data on the map" with the focus symbol. Thematic value reading was not significantly
  affected by the indicator.
- **Supports:** Superimposed (but vs legend, not vs adjacent maps).
- **Relevance: Medium.** Value reading unaffected; glyph-based integration works, like our markers.

### 21. Lundström, Ljung, Persson & Ynnerman 2007

- **Reference:** Lundström, C., Ljung, P., Persson, A., & Ynnerman, A. (2007). Uncertainty
  visualization in medical volume rendering using probabilistic animation. *IEEE TVCG*, 13(6),
  1648–1655. https://doi.org/10.1109/TVCG.2007.70518
- **Main result (abstract):** In a radiologist study of stenosis assessment, the animation "outperform[ed]
  traditional rendering in terms of assessment accuracy". N not in abstract.
- **Supports:** Animation (vs a display without uncertainty). Not a juxtaposed vs superimposed test.
  **Relevance: Low** for the layout question (medical, 3D). **Use:** mention in the paper's HOP
  section, as an early animation of uncertainty samples with a positive result for clinical experts.
  Full text not yet obtained.

## Already in refs.bib and relevant (do not re-propose)

- `wainer1980colormaps`: two separate maps beat one bivariate map (error .08 vs .24). Juxtaposed.
- `correll2018task`: VSUP; E1 superimposed beat juxtaposed (58% vs 51%) on identification. Superimposed.
- `olson1981spectrally`: four experiments on Census two-variable choropleths; people can read them with
  a legend, but no spontaneous color logic.
- `kubicek2011thematic`: map pairs vs combined (whitening) map; similar accuracy, combined faster.
- `scholz2014uncertainty`: preference among bivariate map variables; cites studies favoring bivariate
  maps over map pairs.
- `kinkeldey2014assess`: review; section "Coincident/adjacent" is the best summary of items 2–9 above.
- `tennant2025human`: scoping review; discusses Schneider et al. 2022 and Viard et al. 2011.
- `blenkinsop200alternative`: static grey-scale beat serial and random animation.
- `sanyal2009user`, `maceachren2012semiotics`: integrated encodings for 1D/2D data and symbols.
- `strode2019operationalizing`, `teuling2011bivariate`, `meyer1975census`: bivariate map design.
- `hullman2015hypothetical`, `kale2019hypothetical`: HOPs.
- `allen2012data`, `engel2013confidence`: neuroimaging uncertainty display.
- `padilla2017binning`, `kusumastuti2023practice`, `correll2014error`, `hullman2019pursuit`: related
  evaluation background.
- Note: Gleicher et al. 2011 ("Visual comparison for information visualization") is in `papers/` but
  not in refs.bib.

## Useful for the paper, not a layout test (how to use: to rethink)

Checked against the full texts on 7 Dec 2026; PDFs kept in `papers/candidates/juxtaposed-superimposed/`.
The uses below are first ideas, not decisions. Line numbers refer to `journal.typ` on 7 Dec 2026.

Strong fit:

- 15 Robertson et al. 2008: animation was fastest for presentation but slowest for analysis;
  participants found it "enjoyable and exciting" but it led to "many participant errors" (N = 36).
  Idea: back the recommendation "HOP: talks, web pages and teaching" (l. 1078) and "HOP divided
  participants" (l. 1043). Caveat: animates time, not samples.
- 8 Evans 1997: an animated (flicker) reliability display was no better than a static combined map
  in accuracy or viewing time (N = 66, experts and novices); some found the flicker annoying. Idea:
  a primary source next to Kinkeldey et al. 2014 for "no consistent advantage for dynamic displays"
  (l. 249–251). Caveat: not a HOP.
- 9 Aerts et al. 2003: 72% of 66 planners preferred static side-by-side maps over an automatic
  value/uncertainty toggle (untested); some were annoyed by the toggling. Idea: same Related Work
  paragraph, or the preference discussion (l. 1036–1044). Caveat: no objective accuracy measure.
- 13 Nadav-Greenberg et al. 2008: an upper-bound map alone may bias value estimates (one-sample test
  only); the authors suggest showing both bounds may counteract this. They chose map pairs because
  untrained readers struggle with bivariate maps. Idea: CI map section (l. 494–509) or the
  bivariate paragraph (l. 216–222).
- 12 Hagh-Shenas et al. 2007: values encoded in one blended color were read worse than the same
  colors kept apart in a fine texture. Idea: a perceptual reason for "do not mix uncertainty into
  the voltage color scale" (l. 1057–1058). Caveat: multivariate census data, not uncertainty.

Possible fit:

- 10 Leonowicz 2006: one-variable maps read better for each variable's distribution, the
  two-variable map for their relationship. Idea: next to Wainer and Olson (l. 220–222).
- 24 Kraus et al. 2020: juxtaposed 2D heatmaps better for whole-map comparison, close to our Task 1.
  No uncertainty.
- 17 Ondov et al. 2019: only if the design-space section names juxtaposition and superposition; then
  Gleicher et al. 2011 (in `papers/`, not in refs.bib) is the standard citation.

## Checked, not included (no juxtaposed vs superimposed test, or not a user study)

Removed 7 Dec 2026 after reading the full texts (former numbers kept):

- 8 Evans 1997, *Comput. Geosci.* 23(4), 409–422: combined static map vs a flicker between the data
  map and the combined map (not a HOP); no side-by-side condition. N = 66.
- 9 Aerts, Clarke & Keuper 2003, *CaGIS* 30(3), 249–261: side-by-side maps vs an automatic loop
  between the value map and the uncertainty map (not a HOP); no superimposed condition. N = 66.
- 12 Hagh-Shenas et al. 2007, *TVCG* 13(6), 1270–1277: blending vs weaving; both put all colors in the
  same region, so both are superimposed.
- 13 Nadav-Greenberg, Joslyn & Taing 2008, *JCEDM* 2(1), 24–47: every condition is a value map plus a
  separate second display; all juxtaposed.
- 16 Griffin et al. 2006, *Ann. AAG* 96(4), 740–753: small multiples vs animation over time (not a
  HOP); no superimposed condition.
- 20 Brehmer et al. 2020, *TVCG* 26(1), 364–374: small multiples vs animation over time (not a HOP);
  no superimposed condition.

Removed 7 Dec 2026 because they do not show uncertainty (juxtaposed vs superimposed layouts of two
ordinary variables or datasets):

- 10 Leonowicz 2006, *Geografija* 42(1), 33–37: two-variable vs one-variable choropleths.
- 14 Besançon et al. 2020, arXiv:2005.00324: population statistics on choropleths.
- 15 Robertson et al. 2008, *TVCG* 14(6), 1325–1332: overlaid traces vs small multiples showed no
  difference in accuracy or time (full text; N = 36).
- 17 Ondov et al. 2019, *TVCG* 25(1), 861–871: overlaid vs juxtaposed bar, slope and donut charts.
- 18 Javed, McDonnel & Elmqvist 2010, *TVCG* 16(6), 927–934: time series.
- 19 Peña-Araya et al. 2020, doi:10.1109/TVCG.2019.2934807: geo-temporal correlation.
- 22 Xiong et al. 2022, *TVCG* 28(1), 955–965: bar arrangements; measured which comparisons people
  make, not accuracy (full text; N = 74 + 45 experts).
- 23 Srinivasan et al. 2018, CHI: multi-series bar charts.
- 24 Kraus et al. 2020, CHI, doi:10.1145/3313831.3376675: juxtaposed 2D vs superimposed 3D heatmaps;
  task-dependent (full text, wiki `kraus2020assessing`).

- Kübler, Richter & Fabrikant 2020, *Ann. AAG* 110(3), 661–683, doi:10.1080/24694452.2019.1644992:
  color value vs focus vs texture vs no uncertainty; no adjacent condition found.
- Kunz, Grêt-Regamey & Hurni 2011, *Natural Hazards* 59, 1735–1751, doi:10.1007/s11069-011-9864-y:
  abstract describes an expert survey. Kinkeldey et al. 2014 list it as finding no general
  adjacent/coincident difference; I could not check the full text.
- Slocum et al. 2003 (doi:10.1559/152304003322606210) and Cliburn et al. 2002
  (doi:10.1016/S0097-8493(02)00181-4): integrated color, transparency and glyph schemes only.
- Cheong et al. 2016, *IJGIS* 30(7), doi:10.1080/13658816.2015.1131829: five map designs, 180 people;
  little difference without time pressure; no adjacent condition stated.
- Alper et al. 2013, CHI, doi:10.1145/2470654.2470724: brain connectivity matrices beat node-link for
  weighted graph comparison; could not confirm a juxtaposed condition.
- Elmer 2012, MSc thesis, UW–Madison: 8 bivariate map types, 55 people, all fairly usable; no
  side-by-side condition.
- Viau et al. 2025, *Information Visualization* 24(3), doi:10.1177/14738716251325133: five single-map
  hybrids; symbol + choropleth best.
- Srivastava et al. 2026, arXiv:2602.00248: uncertainty display lowers trust in thematic maps (N = 161);
  design type not stated.
- Coninx et al. 2011 (doi:10.1145/2077451.2077462): psychophysics of noise overlay, not a comparison.
- Lucchesi & Wikle 2017 (doi:10.1002/sta4.150), Kaye et al. 2012 (doi:10.5194/gmd-5-245-2012): methods
  and guidance, no user study.
- Kause et al. 2020 (doi:10.3390/su12072955): interviews (N = 24) on UKCP18 rainfall maps; no layout
  comparison.
- Lorenz et al. 2015: graph formats, not maps.

## Searches run

WebSearch (and WebFetch / Crossref / OpenAlex / Semantic Scholar lookups for verification):

1. Evans 1997 dynamic display of spatial data reliability
2. Edwards Nelson 2001 visualizing data certainty
3. Aerts Clarke Keuper 2003 testing popular visualization techniques
4. Retchless Brewer 2016 uncertainty on global temperature change maps (+ two follow-ups on the
   adjacent control)
5. Kunz Grêt-Regamey Hurni 2011 natural hazards uncertainty
6. Ondov et al. Face to face visual comparison
7. Viard Caumon Lévy 2011 adjacent versus coincident (+ follow-up on results)
8. MacEachren Brewer Pickle 1998 reliability of health statistics
9. Kübler Richter Fabrikant 2020 hazard prediction maps (+ follow-up on adjacent designs)
10. Gerharz Pebesma 2009 usability of uncertain geospatial information
11. Senaratne et al. 2012 spatio-temporal uncertainty usability (+ follow-up)
12. Slocum et al. 2003 global water balance; Cliburn et al. 2002
13. Griffin et al. 2006 animated vs small-multiple maps
14. Javed McDonnel Elmqvist 2010 multiple time series
15. Srinivasan et al. 2018 multi-series bar charts
16. Robertson et al. 2008 animation in trend visualization
17. Leonowicz 2006 two-variable choropleth maps (+ follow-up)
18. fMRI statistical brain map uncertainty user study
19. EEG/MEG topographic map uncertainty user study
20. Brain activation maps side-by-side vs overlay study
21. Brus et al. 2013 interpolated meteorological data
22. Elmer bivariate thematic maps thesis
23. Lucchesi Wikle 2017 bivariate choropleth uncertainty
24. Side-by-side vs overlay heatmaps / 2D scalar field comparison
25. Dunn two-variable color mapping
26. Kraus et al. 2020 2D vs 3D heatmaps
27. Hagh-Shenas et al. 2007 weaving vs blending
28. Cheong et al. 2016 wildfire uncertainty
29. Xiong et al. bar chart arrangements
30. Coninx et al. 2011 uncertain scalar fields noise
31. Zhao Berger spatial correlation scalar field distributions
32. Šašinka/Kubíček eye-tracking adjacent vs coincident
33. Bivariate choropleth vs two univariate maps, recent studies
34. Alper et al. 2013 brain connectivity comparison
35. Nadav-Greenberg et al. 2008 weather forecast uncertainty
36. Lundström et al. 2007 probabilistic animation
37. Kaye et al. 2012 mapping the climate
38. Lorenz et al. 2015; Kause et al. 2020 climate projection visuals
39. Brehmer et al. 2020 animation vs small multiples on phones
40. Nelson 2000 bivariate symbol design
41. Separate maps vs bivariate for estimate and margin of error
42. Juxtaposed vs superimposed value-uncertainty experiments 2022–2025
43. Heatmap uncertainty separate vs combined
44. Aftershock forecast map uncertainty (Schneider et al. 2022)

Not available in this session: the Consensus, Scite and Wiley Scholar Gateway connectors (need
authorization), so citation-network searches were not run.
