# Archive — former supplementary Tables S2 and S3

15 December 2026

**Status:** both tables were removed from `supplement.typ` on 15 December 2026. Figures S1 (`fig:lit-tasks`) and S2 (`fig:lit-visualizations`) replace them. This file keeps their last version for history and for checking the figures. It is an authored project record, not primary evidence: verify claims in the linked records and raw passages.

**Former labels:** `tab:uncertainty-evaluations` (S2) and `tab:uncertainty-ranking` (S3). The last committed Typst source is in commit `29ffd55`. "Table S2" and "Table S3" below mean these two tables, not the tables that now carry those numbers.

**Related:** [evidence ledger for Table S2](table-2.md) (cell-level sources and cautions).

## How the figures use these tables

- Data: `data/literature_studies.csv` (tasks, N) and `data/literature_visualizations.csv` (visualizations, winners); script: `scripts/literature_split_figures.R`.
- **Labels differ.** S1, S2, … in the figures are groups of participants; E1, E2, … below are the papers' experiments or task groups. For example, Sanyal E1 and E2 are one study (S1).
- **Red dots** (Figure S2) come from the column "Best-performing visualization" of Table S3: best, or tied for best, in at least one task of the study, by accuracy, score or rating. Response time does not count, so Wainer & Francolini's bivariate map is not red although it was faster.
- **No red dot:** MacEachren S2, Correll & Gleicher S2, Correll et al. S2 and Sterzik S1 (no clear winner); Sterzik S4 (expert interviews, no ranking).
- **Pooled variants:** a row is red if one variant won: regular, not fast, HOPs (Kale E2); 50, not 20, dots (Fernandes).
- Only in the tables, not in the figures: study scenario, data origin, measures, the order below the winner, and notes (a)–(e).

Conventions: † = significance test reported; (a)–(e) = notes under each half of Table S3. In Table S3, an empty Paper cell continues the paper above.

---

## Table S2. Empirical evaluations of uncertainty visualization techniques

| Paper | Study scenario | Data | Visualizations compared | Type | N (valid) | How it was measured |
|---|---|:-:|---|:-:|---|---|
| Wainer & Francolini [[record](../evidence/wainer1980colormaps.md)] | Census two-variable maps | R | Univariate and bivariate color maps | PT | **E1:** 16; **E2:** 8 | Elementary map-reading error rate; response time |
| Sanyal et al. [[record](../evidence/sanyal2009user.md)] | Abstract 1D and 2D datasets | S | Error bars, glyph size, glyph color, surface color | PT | 27 | Search and counting accuracy; response time |
| MacEachren et al. [[record](../evidence/maceachren2012semiotics.md)] | Regional uncertainty maps | S | **E1** (Series 1): location, size, color hue, color value, color saturation, orientation, grain, arrangement, shape, fuzziness, and transparency.<br>**E2** (Series 1): fuzziness and color value. | PT, SR | **E1:** 72; **E2:** 30 | Intuitiveness ranking (from 1 to 7); comparison accuracy; response time |
| Correll & Gleicher [[record](../evidence/correll2014error.md)] | Generic mean-and-interval judgments | S | Error bars, box plots, gradients, violin plots | PJ | **E1:** 96; **E2:** 48; **E3:** 96 | Adherence to the expected inference strategy; likelihood and effect-size judgments; judgment confidence |
| Scholz & Lu [[record](../evidence/scholz2014uncertainty.md)] | Texas precipitation and crop siting | R | Boundary fuzziness, color lightness, symbol shape, and symbol transparency | SR | 37 | Subjective ranking |
| Greis et al. [[record](../evidence/greis2015investigating.md)] | Weather forecasts in a farming game | n.r. | Text: expected value, expected value + SD, and quantiles; graphics: line chart + CI, box-and-whisker plot, bar + error bars, histogram bars, stacked histogram, area histogram, shaded probability bars, PDF, and CDF | DM, SR | Survey: 90; game: 12 | Subjective ratings; farming-game decision choices |
| Hullman et al. [[record](../evidence/hullman2015hypothetical.md)] | Fictitious seawater-solute concentrations | S | HOPs, error bars, violin plots | PJ | 288 | Absolute error of mean and probability estimates; completion time |
| Gschwandtner et al. [[record](../evidence/gschwandtner2016visual.md)] | Abstract uncertain time intervals | S | Gradient plots, violin plots, accumulated probability plots, error bars, centered error bars, ambiguation | PT, PJ, SR | 72 | Start/end-time, duration, and probability-estimation error; completion time; five-point preference ratings |
| Correll et al. [[record](../evidence/correll2018task.md)] | Abstract heatmaps and Battleship game | S | **E1:** VSUP, traditional bivariate, and continuous bivariate maps, each with a wedge or square legend; juxtaposed univariate maps with a discrete or continuous colorbar.<br>**E2:** VSUP and traditional bivariate maps, each with a wedge or square legend. | PT, DM | **E1:** 24; **E2:** 21 | Identification accuracy; response time; decision choices |
| Fernandes et al. [[record](../evidence/fernandes2018uncertainty.md)] | Simulated real-time bus arrivals | S | Quantile dotplots (20 or 50 dots), complementary CDF, PDF, PDF with central 50% interval, interval plot (50% and 95%), text (60%, 85% or 99% interval), no-uncertainty baseline | DM | 408 | Expected reward relative to optimal; variability across trials |
| Kale et al. [[record](../evidence/kale2019hypothetical.md)] | Simulated monthly jobs-report trends | S | **E1:** bar HOPs, bar chart with error bars.<br>**E2:** line HOPs at regular (400 ms/frame) and fast (100 ms/frame) speeds, static line ensembles. | PT | **E1:** 50; **E2:** 150 (from released data) | Trend-identification accuracy; perceptual sensitivity (JND); judgment confidence |
| Sterzik et al. [[record](../evidence/sterzik2025.md)] | Protein positional uncertainty | M | Color, clouds, ensembles, hulls, sausages, contours, texture, waves, noise | PT, SR, QF | **E1:** 540; **E2:** varies by metaphor (793 total); **E3:** 423; experts: 6 | Free-text associations; mapping-direction judgments; uncertainty-estimation error and response time; confusion/appeal ratings; qualitative expert feedback |

**Key (below the table):**
This table and Table S3 summarize only the parts of each study that directly compare
uncertainty visualizations; they do not describe the studies in full.
Data: S = synthetic or simulated data; R = real observational data; M = mixed real and
simulated data; n.r. = data origin not reported in the archived source.
Task type: PT = perceptual tasks; PJ = probability judgments; DM = decision-making tasks;
SR = subjective ratings; QF = qualitative feedback.
N = number of participants analyzed, not recruited; given per experiment where it differs.
**E1–E3** = separate experiments.
Wainer & Francolini evaluate two-variable (bivariate) color maps rather than an uncertainty
encoding; they are included as a bivariate-map precedent.

---

## Table S3. Task-specific outcomes from the evaluations summarized in Table S2

### First half (with the key)

| Paper | Exp. | Task | Best-performing visualization | Other visualizations, in descending order |
|---|---|---|---|---|
| Wainer & Francolini [[record](../evidence/wainer1980colormaps.md)] | **E1**† | Identify the level of both variables at a marked map location. | Paired univariate maps; time: bivariate map. | Bivariate map; time: paired univariate maps. |
| | **E2**† | E1 repeated by eight participants, plus one trial per map type without legend. | Paired univariate maps. | Bivariate map. |
| Sanyal et al. [[record](../evidence/sanyal2009user.md)] | **E1**† | Find the least or most uncertain value. | *1D*: glyph size for locating the least uncertain value; glyph color and surface color for locating the most uncertain value. *2D*: surface color for locating the least uncertain value; surface color (≈ glyph color) for locating the most uncertain value. | *1D* least: error bars > surface color (glyph color not different from either); *1D* most: glyph size ≈ error bars; *2D* least: glyph size ≈ glyph color ≈ error bars; *2D* most: glyph color ≈ glyph size > error bars; surface color > glyph size. |
| | **E2**† | Count values matching a data or uncertainty feature. | *1D*: no clear winner. *2D*: surface color for counting uncertainty features; glyph size for counting data features. | *1D*: all four performed similarly; *2D* uncertainty features: glyph size ≈ glyph color ≈ error bars; *2D* data features: glyph color ≈ error bars > surface color. |
| MacEachren et al. [[record](../evidence/maceachren2012semiotics.md)] | **E1**† | Series 1: rate how intuitive 22 symbol sets (11 visual variables × 2 directions) are for three uncertainty levels (1–7). | Series 1: fuzziness, location, and value; response time: no clear winner. | Series 1: arrangement, size, and transparency > saturation, hue, orientation, and shape.(a) |
| | **E2**† | Series 1: pick the map region (nine locations each) with more overall uncertainty. | Series 1: no clear winner for accuracy or response time. | Series 1: fuzziness ≈ color value. |
| Correll & Gleicher [[record](../evidence/correll2014error.md)] | **E1**† | Given an estimate and a marked outcome: predict higher or lower, judge its likelihood, rate confidence. | Gradient ≈ violin.(b) | Bar chart with error bars (values inside the bar judged more likely). |
| | **E2**† | Judge a proposed outcome, with outcome and/or margin of error given as text. | No clear winner. | Text: less within-bar bias, but lower accuracy and more unjustified confidence. |
| | **E3**† | Compare two uncertain groups: predict which is higher, rate confidence, estimate the difference. | Gradient ≈ violin ≈ box plot. | Bar chart with error bars (larger predicted differences, higher confidence). |
| Scholz & Lu [[record](../evidence/scholz2014uncertainty.md)] | **E1**† | Rank four uncertainty visualizations by preference. | Boundary fuzziness (mean preference score 3.35; 4 = most preferred). | Color lightness (2.97) > symbol transparency (2.38) > symbol shape (1.30). |
| Greis et al. [[record](../evidence/greis2015investigating.md)] | **E1**† | Rate 12 forecast displays on decision support, familiarity, understanding, and appeal (1–5; order by overall mean). | Line chart with confidence interval (4.00/5). | Histogram bars (3.87) > PDF (3.71) > expected value (3.63) > stacked histogram (3.41) > CDF (3.34) > shaded bars (3.31) > mean + SD (3.26) > bar + error bars (3.16) > area histogram (3.04) > boxplot (2.74) > quantiles (2.43). |
| | **E2** | Choose a crop from a forecast in a farming game; pick a preferred display. | Probability-density function (69% optimal; preferred by 8/12). | Decisions: histogram bars (64%) > expected value (60%) > line + CI (57%). |

**Notes under the first half:**
**E** labels distinguish task groups, experiments, or studies within a paper. Rankings
follow the authors' estimates and comparisons, not significance: ">" = better for the stated
task; "≈" = tie or no reliable difference; "no clear winner" = no visualization performed
better than the others.
† Significance test of visualization differences reported (not necessarily for every
ordering shown).
(a) Grain, not classified in the text, also had a mean below 4 (their Fig. 4).
(b) Box plots matched them on strategy adherence and absence of within-bar bias, but not on
confidence (box = bar).

### Second half (continued, unnumbered)

| Paper | Exp. | Task | Best-performing visualization | Other visualizations, in descending order |
|---|---|---|---|---|
| Hullman et al. [[record](../evidence/hullman2015hypothetical.md)] | **E1**† | Estimate properties of one uncertain quantity. | No clear winner. | – |
| | **E2**† | Estimate how often B > A for two uncertain quantities. | HOPs (E2 and E3). *[one cell spanning E2–E3]* | Violin ≈ error bars (E2 and E3). *[one cell spanning E2–E3]* |
| | **E3**† | Estimate how often B is largest for three uncertain quantities. | *(spanned from E2)* | *(spanned from E2)* |
| Gschwandtner et al. [[record](../evidence/gschwandtner2016visual.md)] | **E2**† | Estimate start and end time. | Ambiguation ≈ error bars ≈ centered error bars. | Gradient > accumulated probability ≈ violin. |
| | **E3a–b**† | Estimate maximum and minimum duration. | Ambiguation ≈ error bars ≈ centered error bars ≈ gradient. | Accumulated probability ≈ violin. |
| | **E3c**† | Estimate average duration. | Centered error bars (significantly lower error than gradient, accumulated probability, and violin); error bars ≈ ambiguation next. | Gradient, accumulated probability, and violin. |
| | **E4**† | Estimate probability of start and end time. | Gradient. | Accumulated probability ≈ violin. |
| | **E5** | Rate preference for each visualization. | Ambiguation. | Accumulated probability > centered error bars ≈ error bars > violin > gradient. |
| Correll et al. [[record](../evidence/correll2018task.md)] | **E1**† | Find the cell with a given value and uncertainty. | VSUP + square legend ≈ VSUP + wedge legend ≈ Traditional bivariate + wedge legend ≈ Traditional bivariate + square legend. | Juxtaposed univariate + discrete colorbar > Juxtaposed univariate + continuous colorbar > Continuous bivariate + wedge legend > Continuous bivariate + square legend. |
| | **E2**† | Place a ship on high value while avoiding uncertain cells. | No clear winner.(c) | Not ranked. |
| Fernandes et al. [[record](../evidence/fernandes2018uncertainty.md)] | **E1** | Decide when to leave for a bus, trading waiting time against missing it. | 50-dot quantile dotplot. | Complementary CDF ≈ 20-dot quantile dotplot > most remaining displays.(d) |
| Kale et al. [[record](../evidence/kale2019hypothetical.md)] | **E1**† | Judge growth or no growth in noisy jobs reports. | HOPs. | Error bars. |
| | **E2**† | Same judgment with other displays; rate confidence. | Regular HOPs; no clear winner for confidence calibration. | Fast HOPs ≈ line ensemble. |
| Sterzik et al. [[record](../evidence/sterzik2025.md)] | **E1** | Say what each metaphor seems to show (no instruction). | No clear winner. | – |
| | **E2** | Find the most uncertain region. | Noise (approximately 90%). | Filtered: texture ≈ color ≈ waves ≈ contours ≈ hulls (≈ 70%) > ensemble ≈ clouds ≈ sausages (≈ 50%; sausages lowest). |
| | **E3** | Estimate uncertainty at a marked position. | Texture on tube (MAE 14) and tied with color on SES (MAE 13); color on sticks.(e) | Order below the best changed by representation (tube: waves ≈ sausages ≈ noise ≈ contours ≈ color > hulls > ensembles > clouds). |

**Notes under the second half:**
(c) VSUPs reduced very-high-uncertainty placements but produced higher average danger than
traditional bivariate maps; legend shape had no effect. The others are not ranked because of
this trade-off between avoiding high uncertainty and expected value.
(d) 99% and 60% text intervals approached the 20-dot mean performance (99% with higher
variability); 85% text resembled the no-uncertainty baseline. No complete lower-order
ranking was reported.
(e) The authors judge texture the most well-rounded overall.

---

## Data form and participants (coded 14–15 December 2026)

Coded from the papers for the planned claim that results from the literature cannot simply be adopted for topoplots. Not shown in either figure.

| Study | Data form | Participants | Evidence |
|---|---|---|---|
| Wainer & Francolini 1980 | 2D map (choropleth) | students | [p009-b004](../raw/wainer1980colormaps.md#p009-b004): "Sixteen graduate students in psychology at Johns Hopkins University" |
| Sanyal et al. 2009 | 1D chart **and** 2D field (rendered height surface) | students | PDF p. 1213, §4.3 (text layer garbled): "mostly graduates and under-graduates of Mississippi State University", plus "two senior participants who are researchers at the university" |
| MacEachren et al. 2012 | 2D map (E2: map regions; E1: symbol sets) | students **and** domain-trained (GIScience) | [p003-b003](../raw/maceachren2012semiotics.md#p003-b003) (E1) and [p007-b003](../raw/maceachren2012semiotics.md#p007-b003) (E2): "undergraduate students with a GIScience major, graduate students researching a GIScience topic, and professionals working in GIScience and related fields" |
| Correll & Gleicher 2014 | 1D chart | lay (crowd) | [p004-b004](../raw/correll2014error.md#p004-b004): Mechanical Turk, "recruited solely from the North American Turker population" |
| Scholz & Lu 2014 | 2D map (precipitation) | students | [p005-b002](../raw/scholz2014uncertainty.md#p005-b002): "72 undergraduate students from two World Geography classes, one Remote Sensing class, and two Advanced GIS classes" (28 experienced GIS users, 32 novices) |
| Greis et al. 2015 | 1D chart (3-day rainfall) | lay (general public) | [p290-b003](../raw/greis2015investigating.md#p290-b003): invited "through social networks"; ages 18–82; "no specialized knowledge about simulations". Game ([p292-b002](../raw/greis2015investigating.md#p292-b002)): 12, "recruited with the help of social networks" |
| Hullman et al. 2015 | 1D chart (distributions) | lay (crowd) | [p010-b003](../raw/hullman2015hypothetical.md#p010-b003): "Subjects were recruited on Amazon Mechanical Turk" |
| Gschwandtner et al. 2016 | 1D chart (time intervals) | students | [p004-b004](../raw/gschwandtner2016visual.md#p004-b004): "73 participants which we recruited from our bachelor students in computer science" |
| Correll et al. 2018 | 2D field (abstract heatmaps) | lay (crowd) | [p005-b003](../raw/correll2018task.md#p005-b003): "two crowdsourced experiments on Amazon's Mechanical Turk" |
| Fernandes et al. 2018 | 1D chart (arrival-time distributions) | lay (crowd) | [p007-b002](../raw/fernandes2018uncertainty.md#p007-b002): Mechanical Turk, "only Master Turkers … reside in the United States" |
| Kale et al. 2019 | 1D chart (bars, lines) | lay (crowd) | [p005-b004](../raw/kale2019hypothetical.md#p005-b004): "62 MTurk Masters workers, each located in the United States" |
| Sterzik et al. 2025 | 3D structure (proteins) | lay (crowd; S1–S3) **and** domain-trained (S4: six domain experts) | [p007-b002](../raw/sterzik2025.md#p007-b002): Prolific; "deliberately recruited participants from the general public … instead of relying on domain experts". The six domain experts ([p005-b002](../raw/sterzik2025.md#p005-b002)) took part in a separate qualitative assessment; coded as their own study, S4 |
| **Our study** | 2D field (topoplot) | domain-trained (EEG/ERP researchers and students) | journal.typ:593–594: "researchers and students familiar with EEG/ERP data and topographic visualizations"; data: real ERP CORE recordings |

**Update, 15 December 2026:** in Table 1 of the paper (`tab:setting`; coding in `data/literature_studies.csv`), 2D is split into *continuous* (values change smoothly across the plot: Sanyal, our study) and *discrete* (separate values for cells, regions or symbols: Correll et al. 2018, Wainer & Francolini, Scholz & Lu, MacEachren). This replaces "2D map" and "2D field" in the table above.

### Counts (12 papers)

- Data form: 1D chart 7 (Sanyal, Correll & Gleicher, Greis, Hullman, Gschwandtner, Fernandes,
  Kale) · 2D 5 (Wainer, Sanyal, MacEachren, Scholz & Lu, Correll 2018; Sanyal counted in
  both) · 3D 1 (Sterzik). Of the 2D ones, a scalar field: Sanyal (smooth,
  interpolated surface) and Correll 2018 (heatmap of 5 × 5 cells in E1, not smooth).
- Participants: lay 7 (Correll & Gleicher, Greis, Hullman, Correll 2018, Fernandes, Kale,
  Sterzik's crowd studies) · students 5 (Wainer, Sanyal, MacEachren, Scholz & Lu,
  Gschwandtner) · domain-trained 2 (MacEachren, mixed with students; Sterzik S4, six
  experts, qualitative only; Sterzik counted in both).
- Rule: every separate group of participants is coded, also in qualitative parts (Sterzik's
  six experts = S4).
- No study combines a 2D scalar field with domain-trained readers. MacEachren comes closest
  (maps, partly GIS professionals).
