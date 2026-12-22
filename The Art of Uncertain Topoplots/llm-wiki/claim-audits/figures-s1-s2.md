# Claim audit — Figures S1 and S2: the seven papers with continuous 2D data

17 December 2026

**Scope (22 December 2026):** this audit covers only the seven papers with continuous 2D data
coded on 17 December, under the figure numbers and data files of that day (the figures are now
S2–S4 and read `literature_2d_screening.csv` and `literature_2d_outcomes.csv`). It is not extended
to the papers added later (Islam, Leitner, Clive and the others) and is kept as history. For all
24 studies, the evidence is in the `source` column of both files (pages) and in
[table-1-setting.md](table-1-setting.md) (data form and participants, with quotes).

**Status:** coding of the seven papers added to `fig:lit-tasks` (Figure S1) and `fig:lit-visualizations` (Figure S2) on 17 December 2026. Not committed, for review. The other 11 papers come from the former Tables S2 and S3: [tables-s2-s3-archive.md](tables-s2-s3-archive.md).
**Data:** [`literature_studies.csv`](../../../data/literature_studies.csv) (tasks, N) and [`literature_visualizations.csv`](../../../data/literature_visualizations.csv) (visualizations, best = 1). Script: [`literature_split_figures.R`](../../../scripts/literature_split_figures.R).

- **Page** = page of the archived PDF. Every quote was found word for word on that page by a script, ignoring spaces, line breaks, and hyphens.
- **Best** = best, or tied for best, in at least one task, by the accuracy, scores, or ratings the authors report. Response time does not count. When nearly all displays did equally well in a task, it has no winner.
- **Judgment** = the quote is correct, but the category is our decision.
- S1, S2 = groups of participants, as in the figures.

## Tasks and N (Figure S1)

| # | Paper | Study | Coded as | Quote (page) | Note |
|---|---|---|---|---|---|
| T1 | Nadav-Greenberg et al. 2008 | S1 | N = 26 | “Participants were 26 students from the University of Washington.” ([p. 5](../raw/nadavgreenberg2008uncertainty.md#page-005)) |  |
| T2 | Nadav-Greenberg et al. 2008 | S2 | N = 8 | “Nine professional weather forecasters” ([p. 14](../raw/nadavgreenberg2008uncertainty.md#page-014))<br>“This participant was eliminated from all comparative analyses.” ([p. 14](../raw/nadavgreenberg2008uncertainty.md#page-014)) | The ninth was completely color-blind and saw only the box plots. |
| T3 | Nadav-Greenberg et al. 2008 | S1, S2 | Perceptual task | “We analyzed participants’ ability to read the predicted wind speeds, estimate the uncertainty level associated with the forecast, make their own wind speed forecasts, and decide whether to post high-wind advisories.” ([p. 10](../raw/nadavgreenberg2008uncertainty.md#page-010)) | Reading the median; rating the uncertainty, scored against the true range. |
| T4 | Nadav-Greenberg et al. 2008 | S1, S2 | Decision-making | “Participants were instructed to post an advisory if wind speeds were expected to be equal to or greater than 20 knots.” ([p. 11](../raw/nadavgreenberg2008uncertainty.md#page-011)) | No differences among the displays in either experiment. |
| T5 | Nadav-Greenberg et al. 2008 | S1, S2 | Rating | “The second two questions asked them to rate the ease of use of each graphic.” ([p. 9](../raw/nadavgreenberg2008uncertainty.md#page-009)) | The interview of Experiment 2 is not reported as a result, so no "Qualitative feedback". |
| T6 | Kubíček & Šašinka 2011 | S1 | N = 104 | “The first group comprised 15 students of the University of Defence” ([p. 6](../raw/kubicek2011thematic.md#page-006))<br>“The second group was created by 39 geography and geoinformatics students” ([p. 6](../raw/kubicek2011thematic.md#page-006))<br>“The third group of 50 participants was tested during the ‘open door day’” ([p. 6](../raw/kubicek2011thematic.md#page-006)) | **Judgment:** one study, because all three groups did the same test and were analyzed together. |
| T7 | Kubíček & Šašinka 2011 | S1 | Perceptual task | “Testers were asked to mark the polygon number exceeding a certain level of soil depth” ([p. 6](../raw/kubicek2011thematic.md#page-006)) | The first part (is whitening intuitive?) tested one method only and is left out. |
| T8 | Viard et al. 2011 | S1 | N = 123 | “Our study involved 123 participants with a background in geology” ([p. 6](../raw/viard2011adjacent.md#page-006)) | Four of them were left out of questions 2 and 3 (p. 8). |
| T9 | Viard et al. 2011 | S1 | Perceptual task | “This question was intended as a simple map reading test” ([p. 7](../raw/viard2011adjacent.md#page-007)) | Question 1. |
| T10 | Viard et al. 2011 | S1 | Decision-making | “We designed this question to study how uncertainty could affect decision in binary choices” ([p. 7](../raw/viard2011adjacent.md#page-007))<br>“involves much more qualitative decision making” ([p. 7](../raw/viard2011adjacent.md#page-007)) | Questions 2 and 3. **Judgment:** the authors’ word; the answers were scored against the highest possible pressure. |
| T11 | Senaratne et al. 2012 | S1 | N = 81 | “81 participants completed the survey” ([p. 12](../raw/senaratne2012usability.md#page-012)) |  |
| T12 | Senaratne et al. 2012 | S1 | Decision-making | “The second stage of the study involved decision making questions” ([p. 11](../raw/senaratne2012usability.md#page-011)) |  |
| T13 | Senaratne et al. 2012 | S1 | Rating | “in the third stage users had to mark their preferred uncertainty visualisation methods” ([p. 11](../raw/senaratne2012usability.md#page-011)) | A choice of preferred methods, coded like the preference ranking of Scholz & Lu. The first stage (do users notice uncertainty?) has no reported result. |
| T14 | Retchless & Brewer 2016 | S1 | N = 274 | “Of the 346 respondents who began the survey, 274 (79%) completed it.” ([p. 12](../raw/retchless2016guide.md#page-012)) |  |
| T15 | Retchless & Brewer 2016 | S1 | Perceptual task | “The first task asked respondents to rank seven regions” ([p. 10](../raw/retchless2016guide.md#page-010))<br>“rank the same seven regions from highest overall certainty (#1) to lowest overall certainty (#7)” ([p. 10](../raw/retchless2016guide.md#page-010)) |  |
| T16 | Retchless & Brewer 2016 | S1 | Rating | “completed a map preference task” ([p. 11](../raw/retchless2016guide.md#page-011)) | Only the eight combined maps were offered. The ranking by harm is not coded: the authors did not analyze it by map. |
| T17 | Schneider et al. 2022 | S1 | N = 884 | “leaving a final sample of 884 participants” ([p. 6](../raw/schneider2022effective.md#page-006)) |  |
| T18 | Schneider et al. 2022 | S1 | Perceptual task | “Two map-reading tasks evaluated how well participants could retrieve and integrate the rate and uncertainty levels from the map(s).” ([p. 7](../raw/schneider2022effective.md#page-007)) |  |
| T19 | Schneider et al. 2022 | S1 | Probability judgment | “participants were asked to select in which one they would expect more aftershocks to occur in the following week” ([p. 9](../raw/schneider2022effective.md#page-009)) | **Judgment:** like "which group will be higher" in Correll & Gleicher, coded the same. Confidence ratings are not coded there either. |
| T20 | Zhao & Berger 2026 | S1 | N = 88 | “We recruited 88 participants in total” ([p. 6](../raw/zhao2026evaluating.md#page-006)) |  |
| T21 | Zhao & Berger 2026 | S1 | Perceptual task | “Our study aims to test how well participants can recognize a spatially correlated region.” ([p. 5](../raw/zhao2026evaluating.md#page-005)) | Recognizing the region and painting it. |

## Visualizations (Figure S2)

| # | Paper | Study | Coded as | Quote (page) | Note |
|---|---|---|---|---|---|
| V1 | Nadav-Greenberg et al. 2008 | S1, S2 | Adjacent maps: **best** | “participants received a margin-of-error chart, which presented the range of wind speeds between the median and the upper bound” ([p. 6](../raw/nadavgreenberg2008uncertainty.md#page-006))<br>“c. The margin-of-error chart was best for detecting relative uncertainty in the forecast.” ([p. 17](../raw/nadavgreenberg2008uncertainty.md#page-017)) | Median map + uncertainty map. S1: better than the upper-bound map (p < .05), close to the box plot (p = .07). S2: better than the box plot (p < .05). |
| V2 | Nadav-Greenberg et al. 2008 | S1, S2 | Box plot: **best** | “b. The box plot was read most accurately and was rated as the easiest to use.” ([p. 17](../raw/nadavgreenberg2008uncertainty.md#page-017)) | S1: better than both maps for reading the median. S2: better than the upper-bound map. |
| V3 | Nadav-Greenberg et al. 2008 | S1, S2 | Maps of interval bounds: compared | “participants received the upper-bound chart, showing the wind speeds at the 90% upper bound of the probability distribution” ([p. 6](../raw/nadavgreenberg2008uncertainty.md#page-006)) | Only the upper bound. Never best. |
| V4 | Kubíček & Šašinka 2011 | S1 | Adjacent maps: **best** | “serial is more time consuming but yielded better quality results (67 of 104 correct answers, 64%, Figure 8a)” ([p. 10](../raw/kubicek2011thematic.md#page-010))<br>“Maps compared achieved slightly better results than maps combined.” ([p. 10](../raw/kubicek2011thematic.md#page-010)) | Task with both variables; not tested. Accuracy is reported only for this task. |
| V5 | Kubíček & Šašinka 2011 | S1 | Bivariate map (continuous): compared | “hue is used to visualize values of thematic space and whiteness (paleness) is used to visualize uncertainty” ([p. 4](../raw/kubicek2011thematic.md#page-004))<br>“only 59 of 104 correct answers, 56%, Figure 8b” ([p. 10](../raw/kubicek2011thematic.md#page-010)) | Whitening. Faster, but time does not count. |
| V6 | Viard et al. 2011 | S1 | Texture, grain, or pattern: **best** | “This suggests that the joint display of uncertainty presented in this paper has the same level of clarity than the map by itself” ([p. 9](../raw/viard2011adjacent.md#page-015)) | Question 3, tied with the map without uncertainty (p = 0.9957). Questions 1 and 2 have no winner. |
| V7 | Viard et al. 2011 | S1 | No uncertainty shown: **best** | “group 1 was closer to the actual pressure ordering than group 3, who in turn performed better than group 2” ([p. 8](../raw/viard2011adjacent.md#page-014)) | Question 3, tie as above. |
| V8 | Viard et al. 2011 | S1 | Adjacent maps: compared | “a separate display of the data and the uncertainty obscures perception when compared to the other methods” ([p. 9](../raw/viard2011adjacent.md#page-015)) |  |
| V9 | Senaratne et al. 2012 | S1 | Adjacent maps: **best** | “A majority of users from the five domains answered correctly for the Adjacent Maps and Symbols methods, with the method Contouring following shortly behind.” ([p. 13](../raw/senaratne2012usability.md#page-013)) | Decision questions. No test. |
| V10 | Senaratne et al. 2012 | S1 | Contours: **best** | “the methods Contouring, Aguila and the Web client remain dominant as a majority choice” ([p. 14](../raw/senaratne2012usability.md#page-014)) | Preference; adjacent maps were the second choice. No test. |
| V11 | Senaratne et al. 2012 | S1 | Left out: symbols, web client, Aguila | “This data was encoded in conformance to the Observations and Measurements standard” ([p. 6](../raw/senaratne2012usability.md#page-006))<br>“a video clip was recorded for a given scenario” ([p. 10](../raw/senaratne2012usability.md#page-010)) | **Judgment:** symbols and web client showed other data (land use, ozone), so they were not compared with the maps. Aguila is an interactive tool, shown as a video. |
| V12 | Retchless & Brewer 2016 | S1 | Adjacent maps: **best** | “it was in fact observed to have the lowest Kendal’s Tau Distance (highest accuracy) for both temperature-change and certainty ranking tasks” ([p. 13](../raw/retchless2016guide.md#page-013)) |  |
| V13 | Retchless & Brewer 2016 | S1 | Texture, grain, or pattern: **best**; Symbol size: **best** | “none of the three patterned styles were significantly different, while all five of the colour-based styles were significantly worse” ([p. 14](../raw/retchless2016guide.md#page-014))<br>“varies the visual variable size for the thematic data at gridded points based on its certainty” ([p. 10](../raw/retchless2016guide.md#page-010)) | Certainty task, tied with adjacent maps. Lines and Spots are patterns. **Judgment:** Squares is symbol size (their Table 1: "Size (small to large)"), although the authors group it with the patterns. |
| V14 | Retchless & Brewer 2016 | S1 | Bivariate map (discrete), Bivariate map (continuous): compared | “The Overlay/Unclassed style did not classify the certainty values used in the grey overlay” ([p. 10](../raw/retchless2016guide.md#page-010)) | Chroma, Chroma & Value, Overlay/Classed and White Mixing have color classes; Overlay/Unclassed does not. |
| V15 | Retchless & Brewer 2016 | S1 | No uncertainty shown: compared | “respondents who performed the task without any certainty information (None) performed worst” ([p. 13](../raw/retchless2016guide.md#page-013)) |  |
| V16 | Retchless & Brewer 2016 | S1 | Temperature task: no clear winner | “Most respondents were quite accurate when ranking the map regions by temperature change, regardless of the map style used.” ([p. 12](../raw/retchless2016guide.md#page-012)) | **Judgment, changes the figure:** three styles were worse than adjacent maps, the other six and the map without uncertainty were not. If such ties counted, both bivariate rows and "No uncertainty shown" would be red too. |
| V17 | Schneider et al. 2022 | S1 | Adjacent maps: **best** | “Compared to the Adjacent condition, which was most accurate” ([p. 11](../raw/schneider2022effective.md#page-011)) | Reading the uncertainty, and finding a place with a given rate and uncertainty. Reading the rate had no winner. |
| V18 | Schneider et al. 2022 | S1 | Maps of interval bounds: **best** | “it was the only one where users demonstrated an understanding that forecasts with high uncertainty could have outcomes worse than forecasted” ([p. 15](../raw/schneider2022effective.md#page-015)) | Lower + upper bound of a 95% interval. Pairs of places with the same rate. |
| V19 | Schneider et al. 2022 | S1 | Transparency, No uncertainty shown: compared | “The Transparency UV (Fig. 3) was developed from the rate map by changing the alpha levels” ([p. 7](../raw/schneider2022effective.md#page-007))<br>“Figure 2a shows the Rate Only condition, which omits forecast uncertainty.” ([p. 6](../raw/schneider2022effective.md#page-006)) | Transparency stands in the row of that name, as in MacEachren 2012 and Scholz & Lu. The map without uncertainty matched the bounds for low rates (85.9% vs 87.6%), but its readers could not see the uncertainty. |
| V20 | Zhao & Berger 2026 | S1 | HOPs (animated): **best** | “We find that the accuracy for animation is significantly” ([p. 7](../raw/zhao2026evaluating.md#page-007))<br>“more accurate than small multiples visualization” ([p. 7](../raw/zhao2026evaluating.md#page-007)) | Painting the region. |
| V21 | Zhao & Berger 2026 | S1 | Static ensemble: compared (was: best) | “small multiples has a significantly” ([p. 6](../raw/zhao2026evaluating.md#page-006))<br>“small multiples can better help humans recognize the existence of correlation” ([p. 9](../raw/zhao2026evaluating.md#page-009)) | 10 samples side by side (small multiples). Recognition, large regions only. **Judgment:** the measure is self-reported frequency; the authors call it better recognition (large regions, p = .00033, p. 6). Not counted as task performance, so the dot is grey (decision of 17 December 2026). |
| V22 | Evans 1997 | S1 | Bivariate map (discrete), Flickering overlay: compared | “A color bivariate map (subsequently referred to as “static”) showing both the mapped data along with the reliability information” ([p. 3](../raw/evans1997dynamic.md#page-003)) | Hue = land-use class, saturation = at least 95% reliable or not. Until 17 December 2026 this map had its own row, "Static reliability overlay". |
| V23 | Blenkinsop et al. 2000 | S1, S2 | HOP: compared; HOP + greyscale, histogram, spectral signatures | “Random animation of possible outcomes of the classification process, as proposed by Fisher (1994, 1996)” ([p. 3](../raw/blenkinsop200alternative.md#page-003)) | **Judgment** (17 December 2026): the paper says "random animation"; the term HOP is from 2015. Hullman et al. 2015 ([p. 4](../raw/hullman2015hypothetical.md#page-004)) list Fisher 1993 and Bastin, Fisher & Wood among earlier displays of individual draws. A book chapter on GIS ([ch. 15](https://www.geos.ed.ac.uk/~gisteac/gis_book_abridged/files/ch15.pdf)) says that Fisher's soil maps use randomization to choose what each pixel shows. Fisher's own papers were not read. Evans' flickering (two fixed maps) and Aerts' toggling are not HOPs. |

## Response time (footnote of Figure S2)

| Paper | Result | Page |
|---|---|---|
| Kubíček & Šašinka 2011 | Whitening was faster than adjacent maps for uncertainty and for both variables together, not for the value (tested) | 6, 8 |
| Schneider et al. 2022 | "no meaningful difference across the UV conditions" in two of three tasks; not tested | 14 |
| The other five | no comparison of the displays by time | |

## Check against the draft rule R1–R5

R1 peer-reviewed, English, full text, R2 user study, R3 compares two or more displays of a value and its uncertainty, R4 this comparison is a main aim, R5 reports task, N, measures, and results per display. Numbers as in Table S2 since 17 December (before: R5, R1, R2, R3, R4). This check used the earlier draft. The approved R1–R6 are in [step 1 of the plan](../../../todo/PLAN-2d-uncertainty-review.md).

| Paper | R1 | R2 | R3 | R4 | R5 | Result |
|---|:-:|:-:|:-:|:-:|:-:|---|
| Nadav-Greenberg et al. 2008 | yes | yes | yes | yes | yes | passes |
| Kubíček & Šašinka 2011 | yes | yes | yes | yes | partly | passes; accuracy only for one of three tasks |
| Viard et al. 2011 | yes | yes | yes | yes | yes | passes |
| Senaratne et al. 2012 | yes | yes | partly | yes | partly | **borderline**; only two methods showed the same data, no tests, results only as a bar chart per domain, questions not printed |
| Retchless & Brewer 2016 | yes | yes | yes | yes | yes | passes |
| Schneider et al. 2022 | yes | yes | yes | yes | yes | passes |
| Zhao & Berger 2026 | yes | yes | yes | yes | yes | passes; shows samples of a distribution, not a value with its uncertainty, like Kale et al., Experiment 2 |

## Significance behind the red dots of Figure S2 (17 December 2026)

Every best result was checked against its paper. Data: columns `significant` and `test` in [`literature_2d_outcomes.csv`](../../../data/literature_2d_outcomes.csv). **Filled** = on at least one task, significantly better than at least one other visualization. **Open** = best, but not significant or not tested. 16 of the 22 red dots are filled, 6 are open. The last column of the figure counts filled dots, so adjacent maps have 5/10 (before: 7/10, with untested results).

| Study | Group | Task | Best | Significant | Evidence |
|---|---|---|---|---|---|
| [maceachren1998reliability](../raw/maceachren1998reliability.md) | S1 | Compare regional reliability | juxtaposed | juxtaposed | p = .011 as printed (p. 11) |
| [blenkinsop200alternative](../raw/blenkinsop200alternative.md) | S1 | Identify the more certain pixel | hist | – | 96% vs 75%; not tested (p. 8) |
| [blenkinsop200alternative](../raw/blenkinsop200alternative.md) | S2 | Identify the more certain pixel | linkedgrey, hist | – | tie at 74.2%; not tested (p. 8); only signatures vs animation alone tested, p = .70 (p. 10) |
| [edwards2001visualizing](../raw/edwards2001visualizing.md) | S1 | Recall certainty | outline | outline | better than the legend statement only (p. 14); other differences not significant (p. 15) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S1 | Read the median | box_plot | box_plot | better than both others; p < .02 and p < .04 (p. 10) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S1 | Estimate the range | juxtaposed | juxtaposed | better than the upper bound; p < .05; box plot p = .07 (p. 11) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S2 | Read the median | box_plot | box_plot | better than the upper bound only; p < .05 (p. 15) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S2 | Estimate the range | juxtaposed | juxtaposed | better than the box plot only; p < .05 (p. 15) |
| [sanyal2009user](../raw/sanyal2009user.md) | S1 | Find minimum uncertainty | surface_color | surface_color | better than all others; p ≤ .0083 (Table 1) |
| [sanyal2009user](../raw/sanyal2009user.md) | S1 | Find maximum uncertainty | surface_color, symbol_color | surface_color, symbol_color | surface color better than size and error bars; symbol color better than error bars (Table 1) |
| [sanyal2009user](../raw/sanyal2009user.md) | S1 | Count uncertainty features | surface_color | surface_color | better than all others; p ≤ .0083 (Table 1) |
| [sanyal2009user](../raw/sanyal2009user.md) | S1 | Count data features | symbol_size | symbol_size | better than all others; p ≤ .0083 (Table 1) |
| [kubicek2011thematic](../raw/kubicek2011thematic.md) | S1 | Find value and uncertainty | juxtaposed | – | accuracy not tested (p. 8) |
| [viard2011adjacent](../raw/viard2011adjacent.md) | S1 | Rank five wells | texture, none | texture, none | both better than separate maps; p = .0043 and p = .0002 (Table 6) |
| [senaratne2012usability](../raw/senaratne2012usability.md) | S1 | Answer PM10 decision questions | juxtaposed | – | no test |
| [retchless2016guide](../raw/retchless2016guide.md) | S1 | Rank certainty | juxtaposed | juxtaposed | better than all five color styles; p < .01; patterns not different (p. 14) |
| [correll2018task](../raw/correll2018task.md) | S1 | Find a target cell | vsup, bivariate | vsup, bivariate | tested as groups: superimposed over juxtaposed p = .01; discrete over continuous p < .01 (pp. 5-6) |
| [schneider2022effective](../raw/schneider2022effective.md) | S1 | Read uncertainty | juxtaposed | juxtaposed | better than both others; 95% CIs exclude zero (p. 11) |
| [schneider2022effective](../raw/schneider2022effective.md) | S1 | Locate given rate and uncertainty | juxtaposed | juxtaposed | better than both others; 95% CIs exclude zero (p. 11) |
| [schneider2022effective](../raw/schneider2022effective.md) | S1 | Compare forecasts at equal rates (low rates only) | bound_maps | – | 87.6% vs 85.9% without uncertainty: not significant (95% CI −3.3 to 7.2); adjacent 26.7%, transparency 13.8%: not tested directly against the bounds (p. 11) |
| [zhao2026evaluating](../raw/zhao2026evaluating.md) | S1 | Mark a correlated region | hops | hops | p < .001 (p. 7) |

- **Corrected, Blenkinsop 2000, S2:** "the success rate increased from 68.3%, using only random animations, to 74.2% for both the map pair and histogram visualizations" (p. 8). The histogram was missing as a joint best result.
- **Corrected, Schneider 2022:** the bound maps were grey because the task was taken to have no correct answer. For low rates the paper defines one (p. 5), and Figure S4 already counts the task as performance (L31, L35). Percentages calculated by us from the differences on p. 11.
- **Open dots re-checked** on the PDF pages, not only in the extracted text: Senaratne reports no tests at all; Kubíček & Šašinka tested response times, not accuracy.
- **Judgment, MacEachren 1998:** filled, because the paper reports p = .011. With the printed χ² = 8.94 and df = 4, p would be .063 (see [table-layout.md](table-layout.md), "Mistakes in the sources").
- **Judgment, Correll 2018:** filled, but no test compares the bivariate map or the VSUP alone with another design. Both belong to the two groups that did significantly better. They did not differ from each other (p = .24).
- **Judgment, Edwards & Nelson 2001:** filled, but the circle outline was significantly better than the legend statement only.

## Significance behind the red dots of Figure S3 (17 December 2026)

Same rule as for Figure S2, by the authors' own tests only, but here **open** = not significant or not tested: 5 of the 12 red dots are filled, 7 are open. Last column: filled dots out of all questions (before: studies): adjacent maps 2/8, texture or pattern 2/3, box plot 1/4, all others 0.

| Study | Group | Question | Top rated | Significant | Evidence |
|---|---|---|---|---|---|
| [maceachren1998reliability](../raw/maceachren1998reliability.md) | S1 | Readability | juxtaposed, texture | juxtaposed, texture | both better than color merger; p < .001 (pp. 12-13) |
| [maceachren1998reliability](../raw/maceachren1998reliability.md) | S1 | Pleasantness | juxtaposed, texture | juxtaposed, texture | both better than color merger; p < .001 (pp. 12-13) |
| [aerts2003testing](../raw/aerts2003testing.md) | S1 | Preference | juxtaposed | – | 72% chose static; not tested (p. 10) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S1 | Ease of use | box_plot | box_plot | better than the margin-of-error map only; p < .02 (p. 12) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S1 | Clarity | juxtaposed | – | no significant difference mentioned (p. 12) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S2 | Ease of use | box_plot | – | approached significance; p < .06 and p < .09 (p. 16) |
| [nadavgreenberg2008uncertainty](../raw/nadavgreenberg2008uncertainty.md) | S2 | Clarity | box_plot | – | no significant difference mentioned (p. 16) |
| [senaratne2012usability](../raw/senaratne2012usability.md) | S1 | Would use | contours | – | no test |
| [scholz2014uncertainty](../raw/scholz2014uncertainty.md) | S1 | Preference | fuzziness | – | agreement on the whole ranking significant; p ≤ .005; pairs not tested (p. 7) |
| [retchless2016guide](../raw/retchless2016guide.md) | S1 | Preference | texture | – | 32% chose Spots; not tested (p. 14) |

- **Open does not mean equal.** Most open dots were never tested (Aerts, Senaratne, Retchless; Scholz & Lu only as a whole ranking). Only the forecasters' ease of use (Nadav-Greenberg, S2) was clearly tested and missed significance.
- **Judgment, Scholz & Lu 2014:** open, as in the layout figures, where one test over all designs does not count as a test of a pair.
