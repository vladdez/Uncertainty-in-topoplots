# Claim audit — journal Table 1 (`tab:setting`): data and participants

15 December 2026, last updated 30 December 2026

**Since 30 December 2026** Table 1 has only the 23 publications of the 2D review, grouped by field (rows) and by lay people, domain-trained people and experts (columns): see [Placement in Table 1](#placement-in-table-1). The 1D and 3D studies and MacEachren et al. 2012 failed the review criteria and left the table; their rows below are kept for the record with the old categories.

**Status before 30 December:** ground truth for Table 1 with 31 papers (Courteille et al. 2025 added 18 December 2026, Clive et al. 2023 on 22 December: D32, P39; Kardos et al. 2007 on 23 December: D33, P40) and §2.4, in [`journal.typ`](../../journal.typ) since 15 December 2026. Kubíček & Šašinka 2011 was added on 16 December (D22, P25, P26). Evans 1997, Blenkinsop et al. 2000 and Aerts et al. 2003 were added on 17 December (D23–D25, P27–P31). Since 23 December all 23 publications of the 2D review (Figure S2, [`literature_2d_screening.csv`](../../../data/literature_2d_screening.csv)) are in the table; the other 8 are the 1D and 3D studies and MacEachren et al. 2012.
**Wainer & Francolini 1980 was removed on 17 December** (your decision): two variables, no uncertainty, as in Figures S2–S4. It stays a precedent in Figure S7 (figure numbers of 22 December). Rows D16 and P15 are kept for the record.
**Not to be confused with** [table-1.md](table-1.md), which audits an earlier Table 1 (`tab:uncertainty-reporting`, now in the supplement).

Every paper in a cell of Table 1 rests on two claims: its data (D rows) and its participants (P rows). Each claim has a verbatim quote here. The T rows support the sentences of §2.4.

- **Page** = page of the archived PDF, not the printed page number. The link opens the extracted text; check the PDF when the layout matters.
- **Check:** *exact* = found word for word on that PDF page by a script, ignoring line breaks and hyphens. Sanyal 2009 (broken font map) and MacEachren 1998 (a scan) have no usable text in the PDF; their quotes are checked against the proofread transcript (`transcripts/maceachren1998reliability.md`).
- **Judgment** = the quote is correct, but the category is our decision.

## Categories

| Category | Rule |
|---|---|
| 1D | values, distributions, intervals or time series |
| 2D continuous | a field with a value everywhere, also when drawn as a raster or in color classes |
| 2D discrete | separate cells, regions or symbols |
| 3D | spatial structures |
| Lay | no training in the field of the data, or at most an introductory course |
| Domain-trained | studied the field of the data (or maps and GIS) beyond an introductory course |
| Experts | work in the field of the data |

The three participant groups replace lay people, students and domain-trained since 30 December 2026 (you). This reverses the students rule of 22 December. A paper that tested several groups stands in several columns.

## Placement in Table 1

Valid since 30 December 2026. The quotes are in the D and P rows.

| Paper | Row | Lay | Domain-trained | Experts | Reason, if a judgment |
|---|---|---|---|---|---|
| Correll et al. 2018 | 2D discrete | x | | | |
| Srabanti et al. 2022 | 2D discrete | x | | | |
| Clive et al. 2023 | 2D discrete | x | | | |
| MacEachren et al. 1998 | 2D discrete | x | | | "University community"; no training reported |
| Islam & Brooks 2024 | 2D discrete | x | | | Students of computer science or ICT, not of the field |
| Edwards & Nelson 2001 | 2D discrete | x | | | Took geography classes, but no cartographic courses or experience were required (p. 8) |
| Evans 1997 | 2D discrete | x | | x | Novices from introductory courses; the authors' "experts" mix professionals and students |
| Scholz & Lu 2014 | 2D discrete | x | x | | 32 students without GIS classes, 28 with three or more GIS, cartography or remote sensing classes (p. 5) |
| Blenkinsop et al. 2000 | 2D discrete | | x | | MSc graduates and MSc students in GIS; Group 2 was at the start of the course |
| Leitner & Buttenfield 2000 | 2D discrete | | x | | Most came from the Department of Geography; undergraduates partly from basic classes (p. 7) |
| Aerts et al. 2003 | 2D discrete | | | x | Mainly planners and decision-makers; about 56% classified as expert |
| Kardos et al. 2007 | 2D discrete | | | x | GIS users, many working in government; 24% expert by self-assessment |
| Retchless & Brewer 2016 | Earth sciences | x | | | Climate |
| Gebauer & Linsen 2019 | Earth sciences | x | | | Climate simulation |
| Schneider et al. 2022 | Earth sciences | x | | | Aftershock forecasts |
| Kubíček & Šašinka 2011 | Earth sciences | x | x | | Soil depth; open-day visitors, and 39 geography and geoinformatics students |
| Nadav-Greenberg et al. 2008 | Earth sciences | | x | x | Wind speed; students with a course in atmospheric sciences (10 of 26 advanced), and professional forecasters |
| Viard et al. 2011 | Earth sciences | | x | | Reservoir pressure; background in geology, only one expert among 123 |
| Senaratne et al. 2012 | Earth sciences | | x | | Air pollution; self-reported background, mostly GIS |
| Courteille et al. 2025 | Earth sciences | | | x | Soil quality; professional users of soil maps |
| Ristovski et al. 2019 | Radiology | x | | x | Ablation simulation; four simulation experts, eight without expertise |
| Sanyal et al. 2009 | Abstract data | x | | | Synthetic data, "to avoid being tied to any specific application domain"; mostly students, field not relevant |
| Zhao & Berger 2026 | Abstract data | x | | | Scalar fields generated with a Gaussian process |

**Counts in the "Data and users" gap (§2.5):** 12 discrete; 5 continuous with lay people only (Retchless, Gebauer, Schneider, Sanyal, Zhao); 6 continuous with domain-trained people or experts (Kubíček, Nadav-Greenberg, Viard, Senaratne, Courteille, Ristovski). 12 + 5 + 6 = 23.

**Our study** spans domain-trained and experts: we recruited "researchers and students with experience in EEG/ERP".

## Data

| # | Paper | Data | Quote (page) | Check | Note |
|---|---|---|---|---|---|
| D1 | Correll & Gleicher 2014 | 1D | “Bar chart with error bars: the height of the bars encodes the sample mean” ([p. 1](../raw/correll2014error.md#page-001)) | exact |  |
| D2 | Greis et al. 2015 | 1D | “All representations show the expected rainfall for the next three days.” ([p. 288](../raw/greis2015investigating.md#page-288))<br>“We use a line chart, a box-and-whisker plot, bar charts, stacked bar charts, stacked area diagrams, shaded bars, and function graphs.” ([p. 288](../raw/greis2015investigating.md#page-288)) | exact |  |
| D3 | Hullman et al. 2015 | 1D | “Scientists have measured the concentration of two chemical solutes (A and B, each measured in parts per million) in many vials of sea water.” ([p. 2](../raw/hullman2015hypothetical.md#page-002)) | exact |  |
| D4 | Fernandes et al. 2018 | 1D | “To develop displays of probabilistic predictions of bus arrival times, we needed a model of probabilistic bus arrival times” ([p. 4](../raw/fernandes2018uncertainty.md#page-004)) | exact |  |
| D5 | Kale et al. 2019 | 1D | “a bar chart of jobs added to the economy each month of a simulated year” ([p. 4](../raw/kale2019hypothetical.md#page-004)) | exact |  |
| D6 | Gschwandtner et al. 2016 | 1D | “Six different visual encodings of start/end uncertainty of temporal intervals used in the user study” ([p. 1](../raw/gschwandtner2016visual.md#page-001)) | exact |  |
| D7 | Sanyal et al. 2009 | 1D | “we chose four visualization techniques that could be applied to both 1D and 2D data.” ([p. 4](../raw/sanyal2009user.md#page-004)) | exact | In two rows: 1D and 2D continuous. |
| D8 | Sanyal et al. 2009 | 2D continuous | “The grid was interpolated (using Matlab interp2 function) along both x and y axes” ([p. 4](../raw/sanyal2009user.md#page-004))<br>“The 2D data surface was rendered with an orthographic projection” ([p. 4](../raw/sanyal2009user.md#page-004)) | exact | Shown as a height surface. |
| D9 | Retchless & Brewer 2016 | 2D continuous | “All maps of temperature change and its certainty were produced using CMIP5 climate model output” ([p. 6](../raw/retchless2016guide.md#page-006)) | exact | Gridded global field in five color classes (Figure 9, p. 8). |
| D10 | Schneider et al. 2022 | 2D continuous | “the spatial rate distribution derived from the model was mapped onto a grid of 20×20 cells” ([p. 6](../raw/schneider2022effective.md#page-006))<br>“it showed a rapid and isotropic spatial decay from higher to lower forecasted aftershock rates” ([p. 6](../raw/schneider2022effective.md#page-006)) | exact | **Judgment:** a smooth field drawn on a coarse grid. |
| D11 | Zhao & Berger 2026 | 2D continuous | “We study different visualization designs of 2D scalar field distributions for the task of spatial correlation perception.” ([p. 1](../raw/zhao2026evaluating.md#page-001)) | exact |  |
| D12 | Nadav-Greenberg et al. 2008 | 2D continuous | “All three groups received the median chart, color-coded with warmer colors indicating higher wind speeds (see Figure 1).” ([p. 5](../raw/nadavgreenberg2008uncertainty.md#page-005)) | exact | Figure 1 (p. 6) is a raster map of wind speed. One of the three added displays was a box plot. |
| D13 | Viard et al. 2011 | 2D continuous | “using 2.5D pressure data for the purposes of well design” ([p. 1](../raw/viard2011adjacent.md#page-001))<br>“Top left: average pressure map (available to groups 1 and 2).” ([p. 7](../raw/viard2011adjacent.md#page-007)) | exact | **Judgment:** 2.5D surface, coded like Sanyal's height surface. |
| D14 | Senaratne et al. 2012 | 2D continuous | “Resulting maps represent attribute uncertainties for continuous data in raster format.” ([p. 6](../raw/senaratne2012usability.md#page-006)) | exact | **Judgment:** only the PM10 map is coded; land-use classes and ozone time series were each shown in one design only. |
| D15 | Correll et al. 2018 | 2D discrete | “we gave participants a 5x5 heatmap” ([p. 5](../raw/correll2018task.md#page-005))<br>“place tokens representing ships on a 5x5 spatial grid” ([p. 6](../raw/correll2018task.md#page-006)) | exact |  |
| D16 | Wainer & Francolini 1980 | 2D discrete | “Univariate Color Map of Fort Wayne Showing Variable H in Blue (U.S. Bureau of the Census)” ([p. 6](../raw/wainer1980colormaps.md#page-006))<br>“All maps were of the same geographic area, but nine different variables were displayed.” ([p. 9](../raw/wainer1980colormaps.md#page-009)) | exact | Regions filled with one color each (Figures F–I). Two variables, no uncertainty. **Not in Table 1 since 17 Dec.** |
| D17 | MacEachren et al. 1998 | 2D discrete | “will use choropleth symbolization to depict the death rates (one cause per map) for each of 798 Health Service Areas (HSAs)” ([p. 4](../raw/maceachren1998reliability.md#p004-b007)) | exact |  |
| D18 | Edwards & Nelson 2001 | 2D discrete | “Sixteen graduated circle maps, an example of which can be seen in Figure 3, were prepared for use in two related experiments.” ([p. 5](../raw/edwards2001visualizing.md#page-005)) | exact |  |
| D19 | MacEachren et al. 2012 | 2D discrete | “Experiment #1 required participants to judge suitability of symbol sets” ([p. 2](../raw/maceachren2012semiotics.md#page-002))<br>“The trial interface presents two map regions to the participant, each with uncertainty signified for nine locations.” ([p. 7](../raw/maceachren2012semiotics.md#page-007)) | exact | Experiment 1 showed symbols without a map. |
| D20 | Scholz & Lu 2014 | 2D discrete | “Symbol size was used to represent the predicted precipitation volume at each weather station.” ([p. 4](../raw/scholz2014uncertainty.md#page-004)) | exact |  |
| D21 | Sterzik et al. 2025 | 3D | “we investigated various methods for representing positional uncertainty in proteins” ([p. 1](../raw/sterzik2025.md#page-001))<br>“our studies were conducted with 2D images, and the results might differ in interactive or stereoscopic 3D environments.” ([p. 12](../raw/sterzik2025.md#page-012)) | exact | 3D structures, shown as 2D images. |
| D22 | Kubíček & Šašinka 2011 | 2D continuous | “A combination of the regular kriging interpolation method and interpolation uncertainty values was used for maps compared.” ([p. 4](../raw/kubicek2011thematic.md#page-004)) | exact | Interpolated soil depth. Added 16 Dec. |
| D23 | Evans 1997 | 2D discrete | “classified into the five most prominent land use/land cover types for that area” ([p. 3](../raw/evans1997dynamic.md#page-003)) | exact | **Judgment:** a raster, but each cell has one of five classes, not a value that changes smoothly. Added 17 Dec. |
| D24 | Blenkinsop et al. 2000 | 2D discrete | “This image shows the fuzzy classification for lawn grass.” ([p. 4](../raw/blenkinsop200alternative.md#page-004)) | exact | **Judgment, weakest of the three:** land-cover classes in pixels, coded like Evans. The grey-scale image shows each pixel's membership in a class, which is a continuous value. See decision 4. Added 17 Dec. |
| D25 | Aerts et al. 2003 | 2D discrete | “The urban growth cells in Figure 3 are cells with values between 1 and 100.” ([p. 4](../raw/aerts2003testing.md#page-004)) | exact | **Judgment:** separate cells that become urban or not; the value is the number of 100 model runs with growth in that cell. Added 17 Dec. |
| D26 | Courteille et al. 2025 | 2D continuous | “we presented users with sections of the four selected maps, at a scale of 1:12 000 and covering an area of approximately 1400 × 1800 m” ([p. 3](../raw/courteille2025best.md#p003-b004)); “a separate raster map” (p. 1); soil quality raster at four aggregation levels (PDF `papers/studies/courteille2025best.pdf`) | exact | Added 18 Dec 2026. |
| D27 | Gebauer & Linsen 2019 | 2D continuous | “we apply our methods to climate simulation ensemble data” (p. 1); height surface vs circular glyphs over the field (PDF `papers/studies/gebauer2019uni.pdf`) | exact | Added 18 Dec 2026. |
| D28 | Srabanti et al. 2022 | 2D discrete | “rainfall indices collected in the 184 cities located in the Brazilian state of Pernambuco” and “taxi trips in 29 regions of Midtown Manhattan” (p. 10); “variations of choropleth maps” ([p. 2](../raw/srabanti2022comparative.md#p002-b003)) (PDF `papers/studies/srabanti2022comparative.pdf`) | exact | Added 18 Dec 2026. |
| D29 | Islam & Brooks 2024 | 2D discrete | “Chromatic aberration is applied on squares in a grid chart” (p. 6), as in Correll et al. 2018 (D15) (PDF `papers/studies/islam2024visualizing.pdf`) | exact | Added 18 Dec 2026. Also a circle chart. |
| D30 | Leitner & Buttenfield 2000 | 2D discrete | “The first test map, (hereafter Mapl) aggregates three classes of wetland areas defined by the World Conservation Monitoring Center” ([p. 5](../raw/leitner2000guidelines.md#p005-b034)) | exact | Wetland regions in classes, with certainty from two data sources. Added 21 Dec 2026. **Judgment, confirmed:** discrete, like Evans and Blenkinsop (you, 22 Dec 2026). |
| D31 | Ristovski et al. 2019 | 2D continuous | “a slice-based visualization of 2D uncertainty glyphs with a perceptually uniform color-coding” (p. 1) (PDF `papers/studies/ristovski2019uncertainty.pdf`) | exact | **Judgment:** the simulation is 3D, but the displays compared in the user study are 2D slices of ablation probability per voxel (Fig. 11). Added 21 Dec 2026. |
| D32 | Clive et al. 2023 | 2D discrete | “a national-scale map of NZ, with areas of potential large severe weather events outlined in colored hashed lines” ([p. 980](../raw/clive2023visual.md#p002-b002)); Experiment B shows the same forecast areas as outlines or solid shapes ([p. 986](../raw/clive2023visual.md#p008-b003)) (PDF `papers/studies/clive2023visual.pdf`) | exact | Forecast regions, each with a weather type and a confidence level. Added 22 Dec 2026. |
| D33 | Kardos et al. 2007 | 2D discrete | “An Internet survey was conducted to assess the usability and effectiveness of six different trustree methods applied to New Zealand 2001 census data.” ([p. 91](../raw/kardos2007assessing.md#page-001)) (PDF `papers/studies/kardos2007assessing.pdf`) | exact | **Judgment:** a choropleth of Dunedin’s 2001 population by census areal units (Fig. 2, p. 98), so discrete areas. Added 23 Dec 2026. |

## Participants

| # | Paper | Participants | Quote (page) | Check | Note |
|---|---|---|---|---|---|
| P1 | Correll & Gleicher 2014 | Lay | “Participants were recruited solely from the North American Turker population.” ([p. 4](../raw/correll2014error.md#page-004)) | exact |  |
| P2 | Greis et al. 2015 | Lay | “We invited participants through social networks to participate in our survey.” ([p. 290](../raw/greis2015investigating.md#page-290))<br>“They had no specialized knowledge about simulations.” ([p. 290](../raw/greis2015investigating.md#page-290)) | exact | Game: 12 participants, "recruited with the help of social networks" (p. 292). |
| P3 | Hullman et al. 2015 | Lay | “Subjects were recruited on Amazon Mechanical Turk (AMT).” ([p. 10](../raw/hullman2015hypothetical.md#page-010)) | exact |  |
| P4 | Fernandes et al. 2018 | Lay | “we deployed our experiment on Amazon Mechanical Turk.” ([p. 7](../raw/fernandes2018uncertainty.md#page-007)) | exact |  |
| P5 | Kale et al. 2019 | Lay | “the perceptual decision-making of Amazon Mechanical Turk (MTurk) workers” ([p. 2](../raw/kale2019hypothetical.md#page-002))<br>“We recruited 62 MTurk Masters workers” ([p. 5](../raw/kale2019hypothetical.md#page-005)) | exact | The second quote is Experiment 1; the first covers both. |
| P6 | Retchless & Brewer 2016 | Lay | “Survey respondents were recruited using Mechanical Turk” ([p. 11](../raw/retchless2016guide.md#page-011)) | exact |  |
| P7 | Schneider et al. 2022 | Lay | “Participants were recruited via Amazon Mechanical Turk (MTurk)” ([p. 5](../raw/schneider2022effective.md#page-005)) | exact |  |
| P8 | Zhao & Berger 2026 | Lay | “Participants were recruited through Prolific” ([p. 6](../raw/zhao2026evaluating.md#page-006)) | exact |  |
| P9 | Correll et al. 2018 | Lay | “We performed two crowdsourced experiments on Amazon's Mechanical Turk” ([p. 5](../raw/correll2018task.md#page-005)) | exact |  |
| P10 | Sterzik et al. 2025 | Lay | “We deliberately recruited participants from the general public for our perceptual studies instead of relying on domain experts.” ([p. 7](../raw/sterzik2025.md#page-007)) | exact |  |
| P11 | Sanyal et al. 2009 | Lay | “The participants of our user study were mostly graduates and under-graduates of Mississippi State University.” ([p. 5](../raw/sanyal2009user.md#page-005)) | exact | Also "two senior participants who are researchers at the university". |
| P12 | Gschwandtner et al. 2016 | Students | “We had 73 participants which we recruited from our bachelor students in computer science” ([p. 4](../raw/gschwandtner2016visual.md#page-004)) | exact |  |
| P13 | Nadav-Greenberg et al. 2008 | Domain-trained | “Participants were 26 students from the University of Washington.” ([p. 5](../raw/nadavgreenberg2008uncertainty.md#page-005)) | exact | Experiment 1. All had a course in atmospheric sciences; 10 of 26 were advanced or graduate students of the field. |
| P14 | Viard et al. 2011 | Domain-trained | “117 MSc students from the Ecole Nationale” ([p. 6](../raw/viard2011adjacent.md#page-006))<br>“could not be considered as domain experts at this step of their training” ([p. 6](../raw/viard2011adjacent.md#page-006)) | exact | The second quote is why they are not experts. |
| P15 | Wainer & Francolini 1980 | Students | “Sixteen graduate students in psychology at Johns Hopkins University participated in sessions lasting about 45 minutes.” ([p. 9](../raw/wainer1980colormaps.md#page-009)) | exact | **Not in Table 1 since 17 Dec.** |
| P16 | MacEachren et al. 1998 | Lay | “were solicited from the university community through advertising posted on campus and in the campus newspaper.” ([p. 7](../raw/maceachren1998reliability.md#p007-b006))<br>“Subject ages, although skewed toward that of college students, had a mean of 25” ([p. 7](../raw/maceachren1998reliability.md#p007-b006)) | exact | **Judgment:** the paper does not say that most were students, and reports no training. |
| P17 | Edwards & Nelson 2001 | Lay | “Eighty students taking geography classes at San Diego State University were recruited for testing.” ([p. 8](../raw/edwards2001visualizing.md#page-008)) | exact |  |
| P18 | MacEachren et al. 2012 | Students | “undergraduate students with a GIScience major, graduate students researching a GIScience topic” ([p. 3](../raw/maceachren2012semiotics.md#page-003)) | exact |  |
| P19 | Scholz & Lu 2014 | Lay, domain-trained | “The participants included 72 undergraduate students from two World Geography classes, one Remote Sensing class, and two Advanced GIS classes.” ([p. 5](../raw/scholz2014uncertainty.md#page-005)) | exact | 28 of them were GIS-experienced (domain-trained), 32 had no GIS classes (lay). |
| P20 | Nadav-Greenberg et al. 2008 | Experts | “Nine professional weather forecasters from the National Oceanic and Atmospheric Administration in Seattle volunteered to participate in this study.” ([p. 14](../raw/nadavgreenberg2008uncertainty.md#page-014)) | exact | Experiment 2. |
| P21 | Viard et al. 2011 | Domain-trained | “Our study involved 123 participants with a background in geology, including one domain expert, 5 PhD students” ([p. 6](../raw/viard2011adjacent.md#page-006)) | exact | **Judgment:** background in the field of the data, but only one professional. |
| P22 | Senaratne et al. 2012 | Domain-trained | “Out of the 81 participants, the frequency of users in GIS domain was 66 (31.7%), map visualisation was 52 (25%), statistics were 47 (22.6%)” ([p. 12](../raw/senaratne2012usability.md#page-012)) | exact | **Judgment:** self-reported; trained in spatial data, not in air pollution. 7 belonged to none of the five domains. |
| P23 | MacEachren et al. 2012 | Domain-trained | “professionals working in GIScience and related fields were recruited for participation” ([p. 3](../raw/maceachren2012semiotics.md#page-003)) | exact |  |
| P24 | Sterzik et al. 2025 | Domain-trained | “we consulted six domain experts” ([p. 5](../raw/sterzik2025.md#page-005)) | exact | Expert interviews, separate from the perceptual studies. |
| P25 | Kubíček & Šašinka 2011 | Lay | “The third group of 50 participants was tested during the 'open door day' and was heterogeneous” ([p. 6](../raw/kubicek2011thematic.md#page-006)) | exact | **Judgment:** visitors of an open day, aged 15–61, with different spatial skills. Added 16 Dec. |
| P26 | Kubíček & Šašinka 2011 | Domain-trained | “The first group comprised 15 students of the University of Defence” ([p. 6](../raw/kubicek2011thematic.md#page-006))<br>“The second group was created by 39 geography and geoinformatics students” ([p. 6](../raw/kubicek2011thematic.md#page-006)) | exact | **Judgment:** the second group studied the field, so domain-trained. Added 16 Dec. |
| P27 | Evans 1997 | Lay | “Novices were solicited from introductory-level geography courses.” ([p. 3](../raw/evans1997dynamic.md#page-003)) | exact | 22 of 66. Added 17 Dec. |
| P28 | Evans 1997 | Experts | “Experts are defined as professionals and students experienced in basing decisions on mapped data.” ([p. 5](../raw/evans1997dynamic.md#page-005)) | exact | 44 of 66. **Judgment:** trained in maps and mostly in remote sensing or GIS; some were students. Added 17 Dec. |
| P29 | Blenkinsop et al. 2000 | Domain-trained | “Participants in the second phase of testing (Group 2) were 12 students” ([p. 4](../raw/blenkinsop200alternative.md#page-004)) | exact | At the start of the MSc course. Added 17 Dec. |
| P30 | Blenkinsop et al. 2000 | Domain-trained | “19 participants who had completed the MSc in Geographical Information Systems at Leicester University (Group 1)” ([p. 4](../raw/blenkinsop200alternative.md#page-004)) | exact | **Judgment:** graduates of the field. The acknowledgments call both groups "cohorts of MSc students" (p. 11). Added 17 Dec. |
| P31 | Aerts et al. 2003 | Experts | “Participants in the survey were mainly recruited among planners and decision-makers.” ([p. 2](../raw/aerts2003testing.md#page-002)) | exact | **Judgment:** "About 56 percent of the participants were classified as expert" (p. 8); the others chose "other experience". The paper does not say that they were students or lay people. Added 17 Dec. |
| P32 | Courteille et al. 2025 | Experts | “The 263 respondents work in a wide diversity of organizations” (p. 6); recruited among “geomaticians, urban planners, consultants and researchers” (p. 4) (PDF `papers/studies/courteille2025best.pdf`) | exact | **Judgment:** professional users of soil maps, coded like Aerts et al. 2003 (planners). Added 18 Dec 2026. “Researchers are overrepresented (25%). Among the 57 respondents who did not indicate where they work, we notice a high share of students (19, or 33%).” (p. 6): 19 students are 7% of 263, so the group stays with the experts. |
| P33 | Gebauer & Linsen 2019 | Lay | “We selected 15 participants (4 female, age 22-26 years with 2 outliers at age 57 …) with no experience in uncertainty/ensemble visualization” (p. 2) (PDF `papers/studies/gebauer2019uni.pdf`) | exact | **Judgment (kept by you, 18 Dec 2026):** neither students nor the source are named; Lay as people without training in the data. Added 18 Dec 2026. |
| P34 | Srabanti et al. 2022 | Lay | “We recruited 78 people … All participants had at least a bachelor's degree, and 46 of them had a graduate degree. Furthermore, all participants attended at least an undergraduate course in statistics” (p. 10) (PDF `papers/studies/srabanti2022comparative.pdf`) | exact | **Judgment (kept by you, 18 Dec 2026):** the source is not named; not students, not trained in rainfall or taxi data. Added 18 Dec 2026. |
| P35 | Islam & Brooks 2024 | Lay | “Most participants (97%) were undergraduate or graduate students” (p. 6) (PDF `papers/studies/islam2024visualizing.pdf`) | exact | Added 18 Dec 2026. |
| P36 | Leitner & Buttenfield 2000 | Domain-trained | “Test subjects for the experiment were drawn from undergraduate and graduate classes at the State University of New York (SUNY) at Buffalo.” ([p. 7](../raw/leitner2000guidelines.md#p007-b001)) | exact | Mostly geography students. Added 21 Dec 2026. |
| P37 | Ristovski et al. 2019 | Lay | “The user study was conducted with 12 participants with a computer science or mathematics background” and “Four of them were simulation experts, the others had no respective expertise.” (p. 9) (PDF `papers/studies/ristovski2019uncertainty.pdf`) | exact | **Judgment:** the eight without expertise, coded Lay like Gebauer & Linsen 2019 (P33); not named as students. Added 21 Dec 2026. |
| P38 | Ristovski et al. 2019 | Experts | “Four of them were simulation experts” (p. 9) (PDF `papers/studies/ristovski2019uncertainty.pdf`) | exact | The four simulation experts, in the same session as P37. A group that mixes both stands in both columns (Categories). Added 21 Dec 2026. |
| P39 | Clive et al. 2023 | Lay | “a purposive sampling online survey approach in order to reach a large national sample of active weather forecast users”, advertised on the MetService web site and social media and “shared with relevant special interest groups” ([p. 985](../raw/clive2023visual.md#p007-b003)) (PDF `papers/studies/clive2023visual.pdf`) | exact | **Judgment:** members of the public who use forecasts, not trained in meteorology; 68% held a university degree ([p. 987](../raw/clive2023visual.md#p009-b003)). Added 22 Dec 2026. |
| P40 | Kardos et al. 2007 | Experts | “Sixty one complete survey responses were received and collated. A significant majority of participants worked in Government (38%), GIS (14%), Education and Training (9%), Science (5%) or were Students (5%)” ([p. 100](../raw/kardos2007assessing.md#page-010)) (PDF `papers/studies/kardos2007assessing.pdf`) | exact | **Judgment:** GIS users recruited through 24 GIS list servers (p. 100); “All apart from one participant had used GI before”, 61% intermediate or advanced and 24% expert by self-assessment (p. 100). Coded like Aerts et al. 2003 (planners); the 5% students are not a group of their own. Added 23 Dec 2026. |

## Claims in the text of §2.4

Since 18 December 2026 §2.4 says "geographic maps" instead of naming each map (your decision); the quotes still give the map of each paper.

| # | Paper | Claim in §2.4 | Quote (page) | Check | Note |
|---|---|---|---|---|---|
| T1 | Nadav-Greenberg et al. 2008 | used geographic maps (wind speed) | “Two studies investigated the effect of visualizations on the understanding and use of wind speed forecast uncertainty.” ([p. 1](../raw/nadavgreenberg2008uncertainty.md#page-001)) | exact |  |
| T2 | Viard et al. 2011 | used geographic maps (reservoir pressure; the authors call it “geospatial”) | “Pictures of the Cloudspin reservoir provided with the user study.” ([p. 7](../raw/viard2011adjacent.md#page-007)) | exact | The maps show pressure (data row above). |
| T3 | Senaratne et al. 2012 | used geographic maps (air pollution) | “The first data set was a residual Kriging analysis of PM10 concentration data in raster format” ([p. 6](../raw/senaratne2012usability.md#page-006)) | exact |  |
| T4 | Nadav-Greenberg et al. 2008 | no bivariate color map, no HOP | “The authors investigated three visualizations: (a) a chart showing the amount of uncertainty, (b) a chart showing the worst-case scenario, and (c) a box plot of likely wind speeds.” ([p. 1](../raw/nadavgreenberg2008uncertainty.md#page-001)) | exact | Complete list of the designs; neither is in it. |
| T5 | Viard et al. 2011 | no bivariate color map, no HOP | “Our experiments study the quality of adjacent versus coincident representations of spatial uncertainty as compared to the presentation of data without uncertainty” ([p. 1](../raw/viard2011adjacent.md#page-001))<br>“in a single display using our pattern transparency visualization method” ([p. 7](../raw/viard2011adjacent.md#page-007)) | exact | The combined map used a transparent pattern, not a two-variable color scale. |
| T6 | Senaratne et al. 2012 | no bivariate color map, no HOP | “The uncertainty visualisation methods subjected in the usability assessment were: Adjacent Maps, Contouring, Symbols, Error Bars and Confidence Intervals, and Aguila.” ([p. 7](../raw/senaratne2012usability.md#page-007)) | exact | Complete list of the designs; neither is in it. Aguila was shown as a video of its interactive use, not as random outcomes. |
| T7 | Courteille et al. 2025 | used geographic maps (soil quality) | “asked to select the map that offered the best support” for decisions on soil quality maps (p. 1, PDF `papers/studies/courteille2025best.pdf`) | exact | Added 18 Dec 2026. |
| T8 | Courteille et al. 2025 | no bivariate color map, no HOP | Two static designs only: a separate uncertainty map (S) and grey dots on the map (D) (p. 3, PDF `papers/studies/courteille2025best.pdf`) | exact | Added 18 Dec 2026. |
| T9 | Ristovski et al. 2019 | used a medical simulation (radiofrequency ablation) | “Uncertainty-aware visual analysis of radiofrequency ablation simulations” (p. 1, title) (PDF `papers/studies/ristovski2019uncertainty.pdf`) | exact | The only continuous 2D study with domain-trained people or experts that is not a geographic map. Added 21 Dec 2026. |
| T10 | Ristovski et al. 2019 | no bivariate color map, no HOP | “The first alternative does not show any aggregated uncertainty information” (individual runs), “The second alternative showed the distribution plots for every voxel”, “The third alternative split the mean and standard deviation information into two separate images” (p. 9) (PDF `papers/studies/ristovski2019uncertainty.pdf`) | exact | Complete list: ring glyphs and these three alternatives. Single runs are compared by the user, not animated. Added 21 Dec 2026. |

**Gaps in §2.4 since 29 December 2026** (bullet list; counts from [`literature_2d_outcomes.csv`](../../../data/literature_2d_outcomes.csv), 25 studies):

- *Fewer clusters with uncertainty:* MacEachren et al. 1998, “Fewer clusters were seen on maps that included reliability depiction than on maps that did not (F = 2.76; df = 3; p = 0.041) (with most of the difference attributable to those maps using integral colors).” The maps without reliability come from the authors' earlier experiment (Brewer et al. 1997), so this study is not one of the 5 below. For the whole map, ratings of clustering and number of clusters did not differ from maps without reliability.
- *5 of 25 studies with a map without uncertainty* (`none` in `compared`): Leitner, Viard, Retchless, Ristovski (single runs without aggregated uncertainty), Schneider.
- *None tested recognition of a familiar pattern:* rests on the task coding and a keyword search, not on a full reread.
- *HOP in three publications* (`hops`): Blenkinsop, Srabanti, Zhao; none of them also has `juxtaposed` or a bivariate map. T4–T6, T8 and T10 no longer support a sentence of §2.4.

**Claims without a quote.** "No controlled study has compared uncertainty visualizations on topoplots" and "no convention guides the choice" are statements about absence, so no quote can prove them. They rest on our search and stay marked "to our knowledge". That none of the 30 papers tested topoplots follows from the D rows (rechecked 22 December 2026).

## To decide

**Decisions 1 and 2 were replaced on 30 December 2026** by the groups in [Placement in Table 1](#placement-in-table-1): MacEachren 1998 is lay, Viard 2011 only domain-trained. Decisions 3 and 4 still hold. The table and the recommendation below are kept as history.

| # | Question | Now | Alternative | If you choose the alternative | Your decision |
|---|---|---|---|---|---|
| 1 | MacEachren 1998 (P16): who were the participants? The paper says "university community", not "students". | students | lay people | The citation moves one column to the left. §2.4 stays the same. | **Students** (you, 22 Dec 2026) |
| 2 | Viard 2011 (P14, P21): one column or two? Geology background, but only one professional; the authors say the MSc students are not yet domain experts. | students **and** domain-trained | students only | §2.4 drops the citation of Viard. | **Students and domain-trained, as now** (you, 22 Dec 2026): the 117 MSc students were not domain experts and were selected for logistical reasons (p. 6), so students; the professional and the 5 PhD students are domain-trained |
| 3 | Senaratne 2012 (P22): domain-trained? Self-reported training, mostly GIS or statistics, not air pollution. | domain-trained | leave the paper out of Table 1 | No longer possible since 22 December: the caption says that all 22 publications of Figure S2 are in the table. The only alternative left is another participant column, which the paper does not name. Either way §2.4 drops the citation of Senaratne. | **Domain-trained** (you, 22 Dec 2026) |
| 4 | Blenkinsop 2000 (D24): discrete or continuous? Classes in pixels, shown as a continuous membership value. | 2D discrete | 2D continuous | Moves to the row of our study, in the same two columns. §2.4 then also cites Blenkinsop among the geographic maps tested with domain-trained people. | **2D discrete** (you, 22 Dec 2026) |

**Recommendation:** keep all four as they are. They follow the same rule as MacEachren 2012 (P18, P23). If 2 and 3 both change, Nadav-Greenberg 2008, Courteille 2025 and Ristovski 2019 are still left as studies of continuous 2D data with domain-trained participants, so the sentence in §2.4 still holds with three citations (22 December 2026).
