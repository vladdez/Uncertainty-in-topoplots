#import "@preview/ieee-vgtc:0.0.4": journal

// Keep all supplementary content in this separate document.
#show: journal.with(
  review: false,
  submission-id: 0000,
  category: "Supplementary Material",
  title: [The Art of Uncertain Topoplots: Designing and Evaluating Uncertainty
    Visualizations for EEG/ERP Data],
  abstract: [This supplement contains the interview guide, the literature tables, the data
    quality checks, the model specifications, robustness analyses for both tasks, completion
    time and ratings, and the codebook of the open-ended feedback.],
  authors: (
    (
      name: "Vladimir Mikheev",
      organization: [Computational Cognitive Science, Institute for Visualization and Interactive Systems (VIS), University of Stuttgart, Stuttgart, Germany],
      orcid: "0000-0002-4738-6655",
    ),
    (
      name: "Daniel Weiskopf",
      organization: [Visualization Research Center (VISUS) and Institute for Visualization and Interactive Systems (VIS), University of Stuttgart, Stuttgart, Germany],
      orcid: "0000-0003-1174-1026",
    ),
    (
      name: "Benedikt Ehinger",
      organization: [Computational Cognitive Science, Institute for Visualization and Interactive Systems (VIS), Stuttgart Center for Simulation Science (SC SimTech), University of Stuttgart, Stuttgart, Germany],
      orcid: "0000-0002-6276-3332",
    ),
  ),
  // Same terms as journal.typ (keep both lists in step), after "Supplementary material".
  // VGTC style: only the first word of the list capitalized.
  index-terms: (
    "Supplementary material",
    "uncertainty visualization",
    "event-related potentials",
    "electroencephalography",
    "topographic maps",
    "user study",
    "data visualization",
  ),
  teaser: (
    image: box(),
    caption: none,
  ),
  bibliography: none,
)

// Numbers come from numbers.json, written by the analysis pages when they render
// (write_manuscript_numbers() in scripts/analysis_setup.R). Re-render the pages
// and recompile after a data refresh; do not type numbers here.
#let num = json("numbers.json")
#let nq = num.quality
#let nr = num.subjective
#let nt = num.task1
#assert(
  nq.n_participants == nt.n_participants and nq.n_participants == nr.n_participants,
  message: "numbers.json sections come from different samples; re-render the pages",
)
#let cap(word) = upper(word.first()) + word.slice(1)
#let p-eq(p) = if p.starts-with("<") [$p #p$] else [$p = #p$]
#let vis-name = (
  animation: "HOP",
  triple_CI: "CI map",
  adjacent: "Adjacent plots",
  uncert_markers: "Uncertainty markers",
  bivariate_corner: "Bivariate corners",
  bivariate_range: "Bivariate range",
)
#let h1 = nt.hard_targets.at(0)
#let h2 = nt.hard_targets.at(1)
#let refit-effect = if nt.without_hard_any_excludes_zero [at least one interval
  excludes zero] else [no conclusion changes]
#let n2 = num.task2
#let nh = num.hit_miss
#let ntm = num.time
#let nf = num.feedback
#let tbl(body) = {
  set text(size: 7.5pt, hyphenate: false)
  set par(justify: false)
  body
}

// Numbers of this paper's own figures in the main text ("Figure 6"), written by
// scripts/compile-journal.ps1 from journal.typ.
#let journal-numbers = json("journal-numbers.json")
#let jref(key) = journal-numbers.at(key, default: "Figure ??")

// The supplement is built from the parts below. scripts/compile-journal.ps1 writes the
// order in which the paper first cites each label (supp-order.json); with follow-paper,
// each part is placed by the first citation of any of its labels, so tables, figures and
// sections are numbered in the order the paper cites them. A part the paper does not cite
// stays right after the part before it. Every label the paper may cite must be listed in
// its part's labels (checked below).

#let part-interview-participants = [
#figure(
  // Coarse version of data/interviews/interview_participants.csv (you, 9 Dec 2026): broad
  // field, years in bands, no continent, so that no participant can be identified.
  kind: table,
  placement: top,
  scope: "parent",
  caption: [Participants of the formative interviews. Field and years of EEG experience are
    coarsened to protect anonymity.],
  table(
    columns: (auto, auto, 1fr, auto, 1fr),
    align: (center, left, left, center, left),
    inset: (x: 6pt, y: 5pt),
    stroke: 0.4pt + luma(210),
    table.header([*ID*], [*Group*], [*Field*], [*Years*], [*Main software*]),
    [R1], [Researcher], [ERP research], [\>15], [EEGLAB, Unfold, R],
    [R2], [Researcher], [ERP research], [5--15], [MNE-Python, in-house tools],
    [R3], [Researcher], [MEG research], [\<5], [MNE-Python],
    [R6], [Researcher], [ERP and time-frequency research], [5--15], [MNE-Python],
    [R7], [Researcher], [EEG/MEG research], [\>15], [FieldTrip],
    [R8], [Researcher], [EEG/MEG research], [5--15], [MNE-Python],
    [R9], [Researcher], [ERP research], [\>15], [MATLAB],
    [R4], [Clinician], [Clinical EEG], [5--15], [Neurosoft, MITSAR, Encephalan],
    [R5], [Clinician], [Clinical EEG], [5--15], [Neurosoft],
  ),
) <tab:interview-participants>

#place.flush()
]

#let part-interview-guide = [
#figure(
  kind: table,
  placement: top,
  scope: "parent",
  caption: [Semi-structured interview guide used in nine qualitative interviews.],
  table(
    columns: (auto, 1fr),
    align: (center, left),
    inset: (x: 6pt, y: 5pt),
    stroke: 0.4pt + luma(210),

  table.header(
    [*ID*],
    [*Interview question*],
  ),

  table.cell(colspan: 2, fill: luma(240))[*Warm-up*],

  [Q1], [Could you briefly describe your background in EEG/ERP research?],

  [Q2], [What types of EEG visualizations do you most commonly use in your work, and for what purposes?],

  table.cell(colspan: 2, fill: luma(240))[*Thinking About Uncertainty*],

  [Q3], [When you think about quantifying uncertainty in EEG or ERP data, what kinds of methods come to mind?],

  [Q4], [Do you currently include uncertainty information when you visualize EEG/ERP data? If so, what type of uncertainty do you include, and why?],

  table.cell(colspan: 2, fill: luma(240))[*Use of Topoplots*],

  [Q5], [At what stages of your research do you use topoplots, and for which audiences?],

  [Q6], [When you create a topoplot, what purposes does it serve?],

  [Q7], [Why do you think other researchers use topoplots?],

  table.cell(colspan: 2, fill: luma(240))[*Uncertainty in Topoplots*],

  [Q8], [Do you ever show uncertainty in topoplots specifically? If not, why not?],

  [Q9], [If you wanted to show uncertainty in a topoplot, how might you visualize it?],

  table.cell(colspan: 2, fill: luma(240))[*Value and Barriers*],

  [Q10], [Do you think visualizing uncertainty in topoplots would be helpful? Why or why not?],

  [Q11], [Why do you think many researchers currently do not include uncertainty in their topoplots?],

  table.cell(colspan: 2, fill: luma(240))[*Future Needs*],

  [Q12], [Is there anything you wish topoplot tools did better?],

  [Q13], [What requirements would an ideal topoplot need to meet?],

  table.cell(colspan: 2, fill: luma(240))[*Closing*],

    [Q14], [Is there anything I did not ask about that you think is important regarding topoplots or uncertainty visualization?],
  ),
) <tab:interview-guide>

#place.flush()
]

#let part-interview-codes = [
#figure(
  // Print PDF at the full page width (pages/interviews.qmd, interview-code-matrix-3-print).
  image("figures/interview_code_matrix_figure.pdf", width: 100%),
  caption: [Interview codes mentioned by at least three of the nine participants. Each row
    is a code and reads as one sentence, from the question on the left; each column is a
    participant. A dot means the participant mentioned the idea, with or without a prompt.
    The bars on the right show how many participants mentioned each code. Eight of the nine
    found uncertainty on topoplots helpful; the figure shows their reasons. Two kinds of rows
    have two participants: the answers on other EEG plots and the clinical reason.],
  placement: top,
  scope: "parent",
) <fig:interview-codes>

#place.flush()
]

#let part-lit-evaluations = [
#figure(
  placement: top,
  scope: "parent",
  {
    set text(size: 7.5pt, hyphenate: false)
    set par(justify: false)

    table(
      columns: (1.2fr, 1.1fr, auto, 2.1fr, auto, 0.9fr, 1.9fr),
      inset: 3.5pt,
      stroke: 0.4pt + luma(210),
      align: (left, left, center, left, center, left, left),

      table.header(
        [*Paper*],
        [*Study scenario*],
        [*Data*],
        [*Visualizations compared*],
        [*Type*],
        [*N (valid)*],
        [*How it was measured*],
      ),

      [Wainer & Francolini @wainer1980colormaps],
      [Census two-variable maps],
      [R],
      [Univariate and bivariate color maps],
      [PT],
      [*E1:* 16; *E2:* 8],
      [Elementary map-reading error rate; response time],

      [Sanyal et al. @sanyal2009user],
      [Abstract 1D and 2D datasets],
      [S],
      [Error bars, glyph size, glyph color, surface color],
      [PT],
      [27],
      [Search and counting accuracy; response time],

      [MacEachren et al. @maceachren2012semiotics],
      [Regional uncertainty maps],
      [S],
      [*E1* (Series 1): location, size, color hue, color value, color saturation,
       orientation, grain, arrangement, shape, fuzziness, and transparency.#linebreak()
       *E2* (Series 1): fuzziness and color value.],
      [PT, SR],
      [*E1:* 72; *E2:* 30],
      [Intuitiveness ranking (from 1 to 7); comparison accuracy; response time],

      [Correll & Gleicher @correll2014error],
      [Generic mean-and-interval judgments],
      [S],
      [Error bars, box plots, gradients, violin plots],
      [PJ],
      [*E1:* 96; *E2:* 48; *E3:* 96],
      [Adherence to the expected inference strategy; likelihood and effect-size judgments;
       judgment confidence],

      [Scholz & Lu @scholz2014uncertainty],
      [Texas precipitation and crop siting],
      [R],
      [Boundary fuzziness, color lightness, symbol shape, and symbol transparency],
      [SR],
      [37],
      [Subjective ranking],

      [Greis et al. @greis2015investigating],
      [Weather forecasts in a farming game],
      [n.r.],
      [Text: expected value, expected value + SD, and quantiles; graphics: line chart +
       CI, box-and-whisker plot, bar + error bars, histogram bars, stacked histogram,
       area histogram, shaded probability bars, PDF, and CDF],
      [DM, SR],
      [Survey: 90; game: 12],
      [Subjective ratings; farming-game decision choices],

      [Hullman et al. @hullman2015hypothetical],
      [Fictitious seawater-solute concentrations],
      [S],
      [HOPs, error bars, violin plots],
      [PJ],
      [288],
      [Absolute error of mean and probability estimates; completion time],

      [Gschwandtner et al. @gschwandtner2016visual],
      [Abstract uncertain time intervals],
      [S],
      [Gradient plots, violin plots, accumulated probability plots, error bars,
       centered error bars, ambiguation],
      [PT, PJ, SR],
      [72],
      [Start/end-time, duration, and probability-estimation error; completion time;
       five-point preference ratings],

      [Correll et al. @correll2018task],
      [Abstract heatmaps and Battleship game],
      [S],
      [*E1:* VSUP, traditional bivariate, and continuous bivariate maps, each with a
       wedge or square legend; juxtaposed univariate maps with a discrete or continuous
       colorbar.#linebreak()
       *E2:* VSUP and traditional bivariate maps, each with a wedge or square legend.],
      [PT, DM],
      [*E1:* 24; *E2:* 21],
      [Identification accuracy; response time; decision choices],

      [Fernandes et al. @fernandes2018uncertainty],
      [Simulated real-time bus arrivals],
      [S],
      [Dotplots, CDFs, PDFs, intervals, text, baseline],
      [DM],
      [408],
      [Expected reward relative to optimal; variability across trials],

      [Kale et al. @kale2019hypothetical],
      [Simulated monthly jobs-report trends],
      [S],
      [*E1:* bar HOPs, bar chart with error bars.#linebreak()
       *E2:* line HOPs at regular (400 ms/frame) and fast (100 ms/frame) speeds, static
       line ensembles.],
      [PT],
      [*E1:* 50; *E2:* 150 (from released data)],
      [Trend-identification accuracy; perceptual sensitivity (JND); judgment confidence],

      [Kusumastuti et al. @kusumastuti2023practice],
      [Abstract bivariate Gaussian uncertainty],
      [S],
      [Ensemble (scatter), summary (ellipse), and distributional (interlace) displays],
      [DM],
      [*E1:* 118; *E2:* 56],
      [Decision accuracy; response time],

      [Sterzik et al. @sterzik2025],
      [Protein positional uncertainty],
      [M],
      [Color, clouds, ensembles, hulls, sausages, contours, texture, waves, noise],
      [PT, SR, QF],
      [*E1:* 540; *E2:* varies by metaphor (793 total); *E3:* 423; experts: 6],
      [Free-text associations; mapping-direction judgments; uncertainty-estimation error and
       response time; confusion/appeal ratings; qualitative expert feedback],
    )

    // Key to the table, left-aligned below it (kept out of the centred caption).
    v(2pt)
    block(width: 100%, align(left, text(size: 7pt)[
      This table and @tab:uncertainty-ranking summarize only the parts of each study that
      directly compare uncertainty visualizations; they do not describe the studies in
      full.#linebreak()
      Data: S = synthetic or simulated data;
      R = real observational data;
      M = mixed real and simulated data;
      n.r. = data origin not reported in the archived source.#linebreak()
      Task type: PT = perceptual tasks;
      PJ = probability judgments;
      DM = decision-making tasks;
      SR = subjective ratings;
      QF = qualitative feedback.#linebreak()
      N = number of participants analyzed, not recruited; given per experiment where it
      differs.#linebreak()
      *E1–E3* = separate experiments.#linebreak()
      Wainer & Francolini evaluate two-variable (bivariate) color maps rather than an
      uncertainty encoding; they are included as a bivariate-map precedent.
    ]))
  },
  caption: [Empirical evaluations of uncertainty visualization techniques.],
) <tab:uncertainty-evaluations>

#place.flush()
]

#let part-lit-ranking = [
// One row per experiment: the paper spans its rows, so E1, E2, ... line up across the
// task and outcome columns. A darker rule separates papers. The table is too tall for one
// page, so it is split into two floats with the same columns: Table S3 (Wainer to Greis,
// with the key) and its unnumbered continuation (Hullman to Sterzik).
#let dag = super[†]
#let paper-rule = table.hline(stroke: 0.6pt + luma(150))
#let ranking-table(..cells) = {
  set text(size: 7.5pt, hyphenate: false)
  set par(justify: false)
  table(
    // Fixed Exp. width (fits "E3a–b†"), so both halves get the same columns.
    columns: (0.9fr, 30pt, 1.55fr, 1.55fr, 1.9fr),
    inset: (x: 3pt, y: 2.5pt),
    stroke: 0.4pt + luma(210),
    align: left,
    table.header(
      [*Paper*],
      [*Exp.*],
      [*Task*],
      [*Best-performing visualization*],
      [*Other visualizations, in descending order*],
    ),
    ..cells,
  )
}
// Notes under each half: the key, and lettered notes that keep commentary out of the
// outcome cells (which give rankings only).
#let ranking-note(body) = {
  v(2pt)
  block(width: 100%, align(left, text(size: 7pt, body)))
}
#figure(
  placement: top,
  scope: "parent",
  {
    ranking-table(
      table.cell(rowspan: 2)[Wainer & Francolini @wainer1980colormaps],
      [*E1*#dag],
      [Identify the level of both variables at a marked map location.],
      [Paired univariate maps; time: bivariate map.],
      [Bivariate map; time: paired univariate maps.],
      [*E2*#dag],
      [E1 repeated by eight participants, plus one trial per map type without legend.],
      [Paired univariate maps.],
      [Bivariate map.],
      paper-rule,

      table.cell(rowspan: 2)[Sanyal et al. @sanyal2009user],
      [*E1*#dag],
      [Find the least or most uncertain value.],
      [_1D_: glyph size for locating the least uncertain value; glyph color and surface
       color for locating the most uncertain value. _2D_: surface color for locating the
       least uncertain value; surface color (≈ glyph color) for locating the most
       uncertain value.],
      [_1D_ least: error bars > surface color (glyph color not different from either); _1D_ most: glyph size ≈
       error bars; _2D_ least: glyph size ≈ glyph color ≈ error bars; _2D_ most: glyph
       color ≈ glyph size > error bars; surface color > glyph size.],
      [*E2*#dag],
      [Count values matching a data or uncertainty feature.],
      [_1D_: no clear winner. _2D_: surface color for counting uncertainty features; glyph
       size for counting data features.],
      [_1D_: all four performed similarly; _2D_ uncertainty features: glyph size ≈ glyph
       color ≈ error bars; _2D_ data features: glyph color ≈ error bars > surface color.],
      paper-rule,

      table.cell(rowspan: 2)[MacEachren et al. @maceachren2012semiotics],
      [*E1*#dag],
      [Series 1: rate how intuitive 22 symbol sets (11 visual variables × 2 directions) are
       for three uncertainty levels (1–7).],
      [Series 1: fuzziness, location, and value; response time: no clear winner.],
      [Series 1: arrangement, size, and transparency > saturation, hue, orientation, and
       shape.#super[a]],
      [*E2*#dag],
      [Series 1: pick the map region (nine locations each) with more overall
       uncertainty.],
      [Series 1: no clear winner for accuracy or response time.],
      [Series 1: fuzziness ≈ color value.],
      paper-rule,

      table.cell(rowspan: 3)[Correll & Gleicher @correll2014error],
      [*E1*#dag],
      [Given an estimate and a marked outcome: predict higher or lower, judge its
       likelihood, rate confidence.],
      [Gradient ≈ violin.#super[b]],
      [Bar chart with error bars (values inside the bar judged more likely).],
      [*E2*#dag],
      [Judge a proposed outcome, with outcome and/or margin of error given as text.],
      [No clear winner.],
      [Text: less within-bar bias, but lower accuracy and more unjustified confidence.],
      [*E3*#dag],
      [Compare two uncertain groups: predict which is higher, rate confidence, estimate the
       difference.],
      [Gradient ≈ violin ≈ box plot.],
      [Bar chart with error bars (larger predicted differences, higher confidence).],
      paper-rule,

      [Scholz & Lu @scholz2014uncertainty],
      [*E1*#dag],
      [Rank four uncertainty visualizations by preference.],
      [Boundary fuzziness (mean preference score 3.35; 4 = most preferred).],
      [Color lightness (2.97) > symbol transparency (2.38) > symbol shape (1.30).],
      paper-rule,

      table.cell(rowspan: 2)[Greis et al. @greis2015investigating],
      [*E1*#dag],
      [Rate 12 forecast displays on decision support, familiarity, understanding, and
       appeal (1–5; order by overall mean).],
      [Line chart with confidence interval (4.00/5).],
      [Histogram bars (3.87) > PDF (3.71) > expected value (3.63) > stacked histogram
       (3.41) > CDF (3.34) > shaded bars (3.31) > mean + SD (3.26) > bar + error bars
       (3.16) > area histogram (3.04) > boxplot (2.74) > quantiles (2.43).],
      [*E2*],
      [Choose a crop from a forecast in a farming game; pick a preferred display.],
      [Probability-density function (69% optimal; preferred by 8/12).],
      [Decisions: histogram bars (64%) > expected value (60%) > line + CI (57%).],
    )
    ranking-note[
      *E* labels distinguish task groups, experiments, or studies within a paper. Rankings
      follow the authors' estimates and comparisons, not significance: “>” = better for
      the stated task; “≈” = tie or no reliable difference; “no clear winner” = no
      visualization performed better than the others.#linebreak()
      #super[†] Significance test of visualization differences reported (not necessarily for
      every ordering shown).#linebreak()
      #super[a] Grain, not classified in the text, also had a mean below 4 (their
      Fig. 4).#linebreak()
      #super[b] Box plots matched them on strategy adherence and absence of within-bar bias,
      but not on confidence (box = bar).
    ]
  },
  caption: [Task-specific outcomes from the evaluations summarized in
    @tab:uncertainty-evaluations.],
) <tab:uncertainty-ranking>

// Second half of Table S3 (same columns), placed on the next page; not numbered.
#figure(
  kind: table,
  numbering: none,
  outlined: false,
  placement: top,
  scope: "parent",
  {
    ranking-table(
      table.cell(rowspan: 3)[Hullman et al. @hullman2015hypothetical],
      [*E1*#dag],
      [Estimate properties of one uncertain quantity.],
      [No clear winner.],
      [–],
      [*E2*#dag],
      [Estimate how often B > A for two uncertain quantities.],
      table.cell(rowspan: 2)[HOPs (E2 and E3).],
      table.cell(rowspan: 2)[Violin ≈ error bars (E2 and E3).],
      [*E3*#dag],
      [Estimate how often B is largest for three uncertain quantities.],
      paper-rule,

      table.cell(rowspan: 5)[Gschwandtner et al. @gschwandtner2016visual],
      [*E2*#dag],
      [Estimate start and end time.],
      [Ambiguation ≈ error bars ≈ centered error bars.],
      [Gradient > accumulated probability ≈ violin.],
      [*E3a–b*#dag],
      [Estimate maximum and minimum duration.],
      [Ambiguation ≈ error bars ≈ centered error bars ≈ gradient.],
      [Accumulated probability ≈ violin.],
      [*E3c*#dag],
      [Estimate average duration.],
      [Centered error bars (significantly lower error than gradient, accumulated
       probability, and violin); error bars ≈ ambiguation next.],
      [Gradient, accumulated probability, and violin.],
      [*E4*#dag],
      [Estimate probability of start and end time.],
      [Gradient.],
      [Accumulated probability ≈ violin.],
      [*E5*],
      [Rate preference for each visualization.],
      [Ambiguation.],
      [Accumulated probability > centered error bars ≈ error bars > violin > gradient.],
      paper-rule,

      table.cell(rowspan: 2)[Correll et al. @correll2018task],
      [*E1*#dag],
      [Find the cell with a given value and uncertainty.],
      [VSUP + square legend ≈ VSUP + wedge legend ≈ Traditional bivariate + wedge legend
       ≈ Traditional bivariate + square legend.],
      [Juxtaposed univariate + discrete colorbar > Juxtaposed univariate + continuous
       colorbar > Continuous bivariate + wedge legend > Continuous bivariate + square
       legend.],
      [*E2*#dag],
      [Place a ship on high value while avoiding uncertain cells.],
      [No clear winner.#super[c]],
      [Not ranked.],
      paper-rule,

      [Fernandes et al. @fernandes2018uncertainty],
      [*E1*],
      [Decide when to leave for a bus, trading waiting time against missing it.],
      [50-dot quantile dotplot.],
      [CDF ≈ 20-dot quantile dotplot > most remaining displays.#super[d]],
      paper-rule,

      table.cell(rowspan: 2)[Kale et al. @kale2019hypothetical],
      [*E1*#dag],
      [Judge growth or no growth in noisy jobs reports.],
      [HOPs.],
      [Error bars.],
      [*E2*#dag],
      [Same judgment with other displays; rate confidence.],
      [Regular HOPs; no clear winner for confidence calibration.],
      [Fast HOPs ≈ line ensemble.],
      paper-rule,

      table.cell(rowspan: 2)[Kusumastuti et al. @kusumastuti2023practice],
      [*E1*],
      table.cell(rowspan: 2)[Combine two or three location estimates to find a hidden
       location, before and after practice.],
      [Practiced with scatter; post-practice two-source accuracy: ellipse ≈ interlace ≈
       scatter; three-source: scatter ≈ ellipse.],
      [Three-source accuracy: interlace.],
      [*E2*],
      [Practiced with ellipse; post-practice three-source accuracy: ellipse; time in both
       experiments: interlace ≈ scatter.],
      [Three-source accuracy: interlace ≈ scatter; time: ellipse.],
      paper-rule,

      table.cell(rowspan: 3)[Sterzik et al. @sterzik2025],
      [*E1*],
      [Say what each metaphor seems to show (no instruction).],
      [No clear winner.],
      [–],
      [*E2*],
      [Find the most uncertain region.],
      [Noise (approximately 90%).],
      [Filtered: texture ≈ color ≈ waves ≈ contours ≈ hulls (≈ 70%) > ensemble ≈ clouds ≈
       sausages (≈ 50%; sausages lowest).],
      [*E3*],
      [Estimate uncertainty at a marked position.],
      [Texture on tube (MAE 14) and tied with color on SES (MAE 13); color on
       sticks.#super[e]],
      [Order below the best changed by representation (tube: waves ≈ sausages ≈ noise ≈
       contours ≈ color > hulls > ensembles > clouds).],
    )
    ranking-note[
      #super[c] VSUPs reduced very-high-uncertainty placements but produced higher average
      danger than traditional bivariate maps; legend shape had no effect. The others are not
      ranked because of this trade-off between avoiding high uncertainty and expected
      value.#linebreak()
      #super[d] 99% and 60% text intervals approached the 20-dot mean performance (99% with
      higher variability); 85% text resembled the no-uncertainty baseline. No complete
      lower-order ranking was reported.#linebreak()
      #super[e] The authors judge texture the most well-rounded overall.
    ]
  },
  caption: [@tab:uncertainty-ranking, continued.],
)

#place.flush()
]

#let part-lit-reporting = [
#figure(
  table(
    columns: (1.1fr, 1.4fr, 1.8fr, 3fr),
    inset: 5pt,
    align: (left, left, left, left),
    table.header([*Field*], [*Study*], [*Evidence and sample*], [*Main finding*]),
    [Neuroscience],
    [Allen et al. (2012) @allen2012data],
    [Publication audit: 288 articles; 1,451 figures],
    [Only about 20% of visualizations with three features represented
    uncertainty.#footnote[In Allen et al.'s terminology, three-dimensional graphics
    represent three data variables, which can be shown in a flat figure using two axes and
    color; the term does not necessarily imply a 3D spatial rendering
    @allen2012data.]],
    [Ecosystem science],
    [Yanai et al. (2021) @yanai2021current],
    [Publication audit: 132 articles],
    [Studies reported numerical estimates for only 42% of relevant uncertainty sources on average; 
    54% of studies reported such estimates for fewer than half.],
    [ERP visualization practice],
    [Mikheev et al. (2024) @mikheev2024art],
    [Practitioner survey: 157 M/EEG practitioners who had published a paper with an
    ERP plot],
    [Among the 157 respondents who had published an ERP plot, 40% reported not including
    error bars.],
    [Geospatial / public-health mapping],
    [Jain et al. (2026) @jain2026communicating],
    [Publication audit: 66 articles containing maps of
    climate-related infectious diseases
    in the Asia-Pacific region],
    [Only 3 of 66 studies (4.5%) visually integrated uncertainty into their maps;
    26 studies (39%) did not report uncertainty at all.],
    [Visualization software],
    [Petek et al. (2026) @petek2026general],
    [Software comparison: 5 visualization tools: Matplotlib, ggplot2, ggdist, Seaborn,
    and ggdibbler;
    18 example uncertainty visualization ],
    [Only 3 of the 18 visualizations had a tool that both quantified and drew the
     uncertainty; for 2 more, tools drew it but users had to quantify it. For the
     remaining 13 (72%), users had to do both themselves.],
    // Source: petek2026general, Table 3 (PDF p. 18): rows with a ✓ in any tool = 3;
    // best symbol ◦ = 2 (binary heat map, bivariate means); × for all tools = 13.
  ),
  caption: [Representative evidence of incomplete uncertainty reporting and
    visualization across scientific domains and limited software support.],
  kind: table,
  placement: top,
  scope: "parent",
) <tab:uncertainty-reporting>

#place.flush()
]

#let part-hop = [
== HOP animation <sec:hop-animation>

@tab:hop-implementations compares the animation of our HOP with earlier HOPs and with the
animated uncertainty maps of Ehlschlaeger et al. @ehlschlaeger1997visualizing. Our
animation crossfaded between outcomes without pausing on them. A frame that mixes outcomes
$A$ and $B$ with weights $1 - w$ and $w$ deviates from the mean by
$sqrt((1 - w)^2 + w^2)$ SE, because the random deviations of $A$ and $B$ partly cancel.
Halfway ($w = 0.5$) this is 0.71 SE; averaged over the 10 frames of a transition, 0.87 SE.
Ehlschlaeger et al. avoided this with the weights $cos(w pi \/ 2)$ and $sin(w pi \/ 2)$,
whose squares sum to 1, so that every in-between frame keeps the full spread.

#figure(
  kind: table,
  tbl(table(
    columns: (1.1fr, 1.5fr, 0.9fr, 0.8fr, 1.5fr, 1.4fr, 0.9fr),
    align: left,
    inset: (x: 4pt, y: 3pt),
    stroke: 0.4pt + luma(210),
    table.header([*Study*], [*Frames show*], [*Time per outcome*], [*Outcome shown unmixed*],
      [*Transition*], [*In-between frames keep the spread?*], [*Viewer control*]),
    [Ehlschlaeger et al. @ehlschlaeger1997visualizing, "Spatial Autocorrelation Included"
      movie],
    [Shoreline under sea-level rise; spatially autocorrelated random fields],
    [3.9 s (29 realizations in 113 s)],
    [2 s pause],
    [Linear interpolation],
    [No: lower variance and wrong spatial autocorrelation (authors)],
    [Video file],
    [Ehlschlaeger et al. @ehlschlaeger1997visualizing, "Optimal Route Movie"],
    [Elevation surface with route costs; spatially autocorrelated random fields],
    [1.7 s (35 realizations in 61 s)],
    [No pause],
    [Nonlinear interpolation (cos and sin weights), 8 in-between images],
    [Yes: each in-between image is a valid realization],
    [Video file],
    [Hullman et al. @hullman2015hypothetical],
    [Abstract measurements of one or two variables],
    [400 ms],
    [400 ms],
    [None described],
    [No in-between frames],
    [Pause, step back and forward, frame number],
    [Kale et al. @kale2019hypothetical, Exp.~1],
    [Bar charts of 12 monthly job numbers],
    [About 2 s],
    [1.5 s],
    [0.5 s animated transition, cubic easing (following the NYT)],
    [Not discussed],
    [Not reported],
    [Kale et al. @kale2019hypothetical, Exp.~2],
    [Line charts of 12 monthly job numbers],
    [Not reported],
    [100 ms or 400 ms],
    [Not described],
    [Not discussed],
    [Not reported],
    [Our HOP],
    [ERP topoplots; electrode voltages drawn independently, then interpolated over the scalp],
    [0.83 s (10 frames at 12 frames/s)],
    [About 0.17 s (2 of 10 frames)],
    [Linear mix of voltages with sine easing, 8 in-between frames],
    [No: 0.71 SE halfway, 0.87 SE on average],
    [None (GIF)],
  )),
  caption: [Animation choices in earlier HOPs and animated uncertainty maps and in our HOP.
    Time per outcome runs from one outcome to the next and includes the transition.],
  placement: top,
  scope: "parent",
) <tab:hop-implementations>
]

#let part-se-reference = [
== Standard error of the stimuli <sec:se-reference>

The stimulus maps showed average-referenced voltages, but the SE came from ERP CORE's
averaged ERPs, in ERP CORE's reference @kappenman2021erp: the average of all 33 sites for
N170, and the average of P9 and P10 for P3 and MMN. For MMN, the SE of the difference wave
(deviant minus standard) was also computed as the difference of the two conditions' SEs,
instead of $sqrt("SE"_1^2 + "SE"_2^2)$.

We recomputed the SE from ERP CORE's single trials, after average referencing each trial.
In all 30 stimuli, the trials reproduced the stimulus mean and SE exactly, and the SE that
participants saw reproduced the Task 2 answer key. @tab:se-reference compares the two SEs
and the Task 2 peak regions. The correct SE was about 0.7 times the shown SE for P3, about
1.8 times for MMN, and about the same for N170. With the correct SE, the region with the
highest SNR would have been another one in 8 of the 30 stimuli. P3 10 kept only 6 trials
after artifact rejection, so its SE is itself very noisy.

#figure(
  kind: table,
  tbl(table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    align: (left, right, right, left, left, left, right, right),
    inset: (x: 4pt, y: 2pt),
    stroke: 0.4pt + luma(210),
    table.header([*Stimulus*], [*Trials*], [*Correct SE / shown SE*], [*Peak, shown SE*],
      [*Peak, correct SE*], [*Peak changed*], [*Rank of shown peak (score)*],
      [*Spearman $rho$*]),
    [MMN 1], [185 + 552], [1.92 (1.43--2.61)], [R32], [R13/R15], [*Yes*], [7 (0.83)], [0.91],
    [MMN 2], [161 + 468], [1.78 (1.43--2.95)], [R64], [R64], [No], [1 (1.00)], [0.83],
    [MMN 11], [195 + 572], [2.13 (1.45--3.08)], [R63], [R63], [No], [1 (1.00)], [0.90],
    [MMN 15], [194 + 568], [2.13 (1.39--3.94)], [R60], [R14], [*Yes*], [2 (0.98)], [0.85],
    [MMN 16], [194 + 575], [1.82 (1.35--2.44)], [R64], [R31], [*Yes*], [2 (0.98)], [0.95],
    [MMN 19], [200 + 584], [1.69 (1.10--2.73)], [R41], [R41], [No], [1 (1.00)], [0.96],
    [MMN 20], [189 + 554], [1.67 (1.17--2.80)], [R41], [R41], [No], [1 (1.00)], [0.92],
    [MMN 26], [200 + 584], [1.60 (1.24--3.31)], [R55], [R48/R55], [No], [1 (1.00)], [0.81],
    [MMN 29], [184 + 531], [2.21 (1.64--3.23)], [R64], [R64], [No], [1 (1.00)], [0.92],
    [MMN 30], [145 + 465], [1.55 (0.93--2.17)], [R41], [R41], [No], [1 (1.00)], [0.92],
    [N170 6], [57], [0.99 (0.90--1.05)], [R60], [R60], [No], [1 (1.00)], [0.99],
    [N170 7], [76], [1.00 (0.93--1.05)], [R53], [R15/R20/R53], [No], [1 (1.00)], [1.00],
    [N170 8], [69], [0.99 (0.84--1.07)], [R51], [R51], [No], [1 (1.00)], [0.99],
    [N170 10], [59], [0.98 (0.85--1.10)], [R01], [R01], [No], [1 (1.00)], [0.99],
    [N170 12], [66], [0.97 (0.87--1.09)], [R64], [R64], [No], [1 (1.00)], [0.99],
    [N170 15], [66], [0.99 (0.87--1.09)], [R56], [R56], [No], [1 (1.00)], [0.99],
    [N170 16], [77], [0.99 (0.91--1.06)], [R61], [R61], [No], [1 (1.00)], [0.99],
    [N170 24], [62], [0.98 (0.88--1.08)], [R56], [R56], [No], [1 (1.00)], [0.99],
    [N170 26], [77], [1.00 (0.89--1.06)], [R61], [R61], [No], [1 (1.00)], [0.98],
    [N170 27], [59], [0.98 (0.87--1.08)], [R56], [R56], [No], [1 (1.00)], [0.99],
    [P3 4], [29], [0.69 (0.41--1.37)], [R62], [R30], [*Yes*], [10 (0.64)], [0.81],
    [P3 7], [34], [0.68 (0.44--1.05)], [R63], [R63], [No], [1 (1.00)], [0.94],
    [P3 8], [27], [0.47 (0.29--0.98)], [R45/R51], [R45], [No], [1 (1.00)], [0.86],
    [P3 10], [6], [0.57 (0.18--1.32)], [R32], [R40], [*Yes*], [9 (0.48)], [0.78],
    [P3 12], [29], [0.67 (0.46--1.13)], [R41], [R41], [No], [1 (1.00)], [0.91],
    [P3 13], [29], [0.54 (0.30--0.98)], [R60], [R41], [*Yes*], [6 (0.84)], [0.89],
    [P3 16], [39], [0.69 (0.43--1.37)], [R32], [R40], [*Yes*], [9 (0.70)], [0.94],
    [P3 19], [38], [0.68 (0.44--0.95)], [R41], [R41], [No], [1 (1.00)], [0.95],
    [P3 20], [38], [0.62 (0.45--1.27)], [R64], [R44], [*Yes*], [31 (0.48)], [0.81],
    [P3 24], [33], [0.74 (0.44--1.31)], [R43], [R43], [No], [1 (1.00)], [0.91],
  )),
  caption: [SE shown in the survey versus the SE recomputed from the single trials after
    average referencing. Trials: trials after artifact rejection (MMN: deviant + standard).
    Correct SE / shown SE: median over electrodes (range). Peak: Task 2 region with the
    highest SNR; ties are separated by "/", and a tie that includes the shown peak does not
    count as a change. Rank of shown peak: its rank under the correct SE, with its rescaled
    score. Spearman $rho$: rank correlation of the 64 region scores under the two SEs.],
  placement: auto,
  scope: "parent",
) <tab:se-reference>
]

#let part-quality = [
== Data quality checks <sec:quality-checks>

The checks below were not planned in advance. The participant thresholds follow Leiner
@leiner2019too; the item-level check was added after inspecting the data. We excluded no
participant and no trial: every check served as a sensitivity analysis, and the primary
analyses use all data. @tab:quality-summary summarizes the checks.

#figure(
  kind: table,
  {
    set text(size: 7.5pt, hyphenate: false)
    set par(justify: false)
    table(
      columns: (1fr, 1.25fr, 0.8fr, 1.35fr),
      align: left,
      inset: (x: 4pt, y: 3.5pt),
      stroke: 0.4pt + luma(210),

      table.header(
        [*Check*], [*Criterion*], [*Flagged*], [*Action and effect*],
      ),

      [Too fast], [Relative speed index above #nq.speed_cutoff @leiner2019too],
      [#nq.n_speeders participants],
      table.cell(rowspan: 2)[Kept. Ratings re-analyzed without all #nq.n_flagged:
        #if nr.quality_n_changed == 0 [no conclusion changes] else [#nr.quality_n_changed
        of #nr.quality_n_contrasts intervals change] (@sec:sensitivity)],

      [Same rating everywhere], [Same rating on all #nq.n_rating_items rating items],
      [#nq.n_straight_liners participants],

      [Answer key (Task 1)], [Correct option, files and scoring consistent],
      [#nt.n_key_failures of #nt.n_trials trials], [None needed],

      [Target below chance (Task 1)], [Target matched correctly in less than 50% of
        trials], [#nt.hard_targets.len() images (#nt.n_hard_trials trials)],
      [Kept. Exploratory refit without them: #refit-effect (@tab:task1-hard-items)],
    )
  },
  caption: [
    Data quality checks. No participant or trial was excluded.
  ],
) <tab:quality-summary>

=== Participant-level checks

*Too fast.* SoSci Survey's relative speed index (TIME_RSI) @leiner2019too divides, on each
page, the median time of all participants by the participant's own time, caps the value at
3, and averages over pages; 1 means typical speed. Following Leiner @leiner2019too, we
flagged indices above #nq.speed_cutoff. #cap(nq.n_speeders_word) participants exceeded
this threshold (#nq.speed_index_min–#nq.speed_index_max\; median of all participants
#nq.speed_index_median_all). Speed is not a valid indicator of carelessness in tasks that
test knowledge or skill, because experts are faster @leiner2019too, so we treated the flag
only as a hint. #if nq.speeders_above_chance [All #nq.n_speeders_word participants
performed above chance in both tasks] else [Not all of them performed above chance in both
tasks] (Task 1: #nq.speeders_task1_min_number–#nq.speeders_task1_max correct, chance 50%; Task 2:
mean scores #nq.speeders_task2_min–#nq.speeders_task2_max, random clicking
#nq.task2_chance).

*Same rating everywhere.* #cap(nq.n_straight_liners_word) participants gave the same rating
(#nq.straight_liner_values, respectively) to all #nq.n_rating_items subjective rating
items, a pattern known as straight-lining @leiner2019too.

=== Item-level checks <sec:item-checks>

*Answer key.* In #if nt.n_key_failures == 0 [all] else [all but #nt.n_key_failures of the]
#nt.n_trials Task 1 trials, the correct option was the target image, its file belonged to
the target's ERP class, the other option was the logged distractor, and the recorded answer
matched the scoring.

*Target images below chance.* Two MMN target images were matched correctly less often than
chance: #h1.stimulus (#h1.accuracy, $n = #h1.n$) and #h2.stimulus (#h2.accuracy,
$n = #h2.n$). The difficulty was specific to N170 distractors: against an N170 distractor,
these targets were matched correctly in #h1.vs_n170 and #h2.vs_n170 of trials, against a
P3 distractor in #h1.vs_p3 and #h2.vs_p3. The same asymmetry appeared, more mildly, for all
MMN targets (#nt.mmn_vs_n170 correct against N170 and #nt.mmn_vs_p3 against P3
distractors). Both images are single-participant maps with a low voltage range (color
scales of ±1.5 and ±1.7 µV) and a lateral rather than posterior positivity, whereas
several N170 variations resemble the MMN template. The trials with these targets were
spread evenly over the seven visualizations (#nt.hard_trials_per_vis_min–#nt.hard_trials_per_vis_max
per visualization), so they add noise but do not favor any visualization.

=== Sensitivity analyses <sec:sensitivity>

*Without flagged participants.* Without the #nq.n_flagged_word flagged participants, the
subjective-rating contrasts against the basic topoplot changed by at most
#nr.quality_max_shift scale points, and #if nr.quality_n_changed == 0 [none of the
#nr.quality_n_contrasts intervals changed] else [#nr.quality_n_changed of the
#nr.quality_n_contrasts intervals changed] its position relative to zero.

*Without the hard target images.* In an exploratory refit without the #nt.n_hard_trials
trials whose target was #h1.stimulus or #h2.stimulus, the Task 1 estimates are shown in
@tab:task1-hard-items; #if nt.without_hard_any_excludes_zero [at least one
Dunnett-adjusted interval excludes zero] else [all six Dunnett-adjusted intervals still
include zero]. The overall test of visualization type changed from #p-eq(nt.overall_p_all)
to #p-eq(nt.overall_p_without). Because the two images were identified after inspecting
the data, this refit does not replace the primary analysis.

#figure(
  kind: table,
  {
    set text(size: 7.5pt, hyphenate: false)
    set par(justify: false)
    table(
      columns: (1fr, auto, auto, auto, auto),
      align: (left, right, right, right, right),
      inset: (x: 4pt, y: 3.5pt),
      stroke: 0.4pt + luma(210),

      table.header(
        table.cell(rowspan: 2, align: bottom)[*Visualization*],
        table.cell(colspan: 2, align: center)[*All trials*],
        table.cell(colspan: 2, align: center)[*Without hard trials*],
        [*Diff. [95% CI]*], [*$p$*],
        [*Diff. [95% CI]*], [*$p$*],
      ),

      ..nt.comparison
        .map(row => (
          vis-name.at(row.vistype), row.all, row.p_all, row.without, row.p_without,
        ))
        .flatten(),
    )
  },
  caption: [
    Task 1 accuracy difference from the basic topoplot, in percentage points, on all trials
    and without the #nt.n_hard_trials trials whose target was #h1.stimulus or
    #h2.stimulus (exploratory). Intervals are Dunnett-adjusted simultaneous 95% CIs for the
    six comparisons; $p$ values are adjusted in the same way. CI map: confidence interval
    map; HOP: hypothetical outcome plot.
  ],
) <tab:task1-hard-items>
]

#let part-models = [
== Statistical models <sec:models>

@tab:model-specs lists the models. Every comparison with the basic topoplot used
`emmeans` @lenth2026emmeans with Dunnett adjustment for the six comparisons. The overall test
of visualization type was a likelihood-ratio test against the same model without it. For
accuracy, detection score and hits, estimates average over the random intercepts (a new
participant, stimulus and image) at the middle trial position and over the three ERP
patterns. For ratings, estimates are expected ratings for a typical participant.

#figure(
  kind: table,
  tbl(table(
    columns: (1.1fr, 1fr, 1.1fr, 1.2fr),
    align: left,
    inset: (x: 4pt, y: 3.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Outcome*], [*Model*], [*Fixed effects*], [*Random intercepts*]),
    [Task~1 accuracy], [Logistic (lme4, glmmTMB)], [Visualization, pattern, trial position],
    [Participant, target stimulus, distractor stimulus],
    [Task~2 detection score], [Ordered beta (glmmTMB)], [Visualization, pattern, trial position],
    [Participant, stimulus, image (stimulus × visualization)],
    [Exact hit; hit or neighbor hit; hit or runner-up hit], [Logistic (glmmTMB)],
    [Visualization, pattern, trial position], [Participant, stimulus, image],
    [Completion time (log seconds)], [Linear (lme4)], [Visualization, trial position],
    [Participant],
    [Ratings (four items)], [Cumulative link (ordinal)], [Visualization], [Participant],
    [Center bias (exploratory)], [Quasi-Poisson on clicks per region], [Region score (cubic),
      border region], [Fixed intercept per stimulus × visualization],
  )),
  caption: [Model specifications. Software: R @rcoreteam2026r with lme4 @bates2015lme4,
    glmmTMB @brooks2017glmmtmb, ordinal @christensen2026ordinal and emmeans
    @lenth2026emmeans.],
) <tab:model-specs>

*Why Task~2 models have an intercept per image.* Each image (one stimulus in one
visualization) was seen by about 15 participants. Some images were harder than others, so
their answers are not independent. @tab:image-term compares the Task~2 models with and
without an intercept per image. The intercept improved the fit of every model, and no
overall test of visualization type remained significant once it was included.

#let image-rows = (n2.image_term, nh.image_term.Hit, nh.image_term.at("Hit or neighbour hit"))
#assert(
  image-rows.all(x => float(x.aic_with) < float(x.aic_without)),
  message: "The image intercept no longer improves every Task 2 model; update Statistical models",
)
#assert(
  image-rows.all(x => not x.overall_with.p.starts-with("<") and float("0" + x.overall_with.p) >= 0.05),
  message: "An overall test with the image intercept is now significant; update Statistical models",
)

#let it(x) = [#x.aic_without → #x.aic_with]
#let lrt(x) = [$chi^2 (#x.df) = #x.chi$, #p-eq(x.p)]
#figure(
  kind: table,
  tbl(table(
    columns: (1.2fr, 0.9fr, 0.6fr, 1.2fr, 1.2fr),
    align: (left, left, right, left, left),
    inset: (x: 4pt, y: 3.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Outcome*], [*AIC without → with*], [*Image SD*],
      [*Overall test without*], [*Overall test with*]),
    [Detection score], it(n2.image_term), n2.image_term.image_sd,
    lrt(n2.image_term.overall_without), lrt(n2.image_term.overall_with),
    [Exact hit], it(nh.image_term.Hit), nh.image_term.Hit.image_sd,
    lrt(nh.image_term.Hit.overall_without), lrt(nh.image_term.Hit.overall_with),
    [Hit or neighbor hit], it(nh.image_term.at("Hit or neighbour hit")),
    nh.image_term.at("Hit or neighbour hit").image_sd,
    lrt(nh.image_term.at("Hit or neighbour hit").overall_without),
    lrt(nh.image_term.at("Hit or neighbour hit").overall_with),
  )),
  caption: [Task~2 models without and with an intercept per image. Image SD on the logit
    scale. Overall test: likelihood-ratio test of visualization type.],
) <tab:image-term>

*Task~1 needs no intercept per image.* Adding the same term (target stimulus ×
visualization) to the Task~1 model did not improve it: AIC #nt.image_term.aic_without →
#nt.image_term.aic_with, image SD #nt.image_term.image_sd against #nt.image_term.stimulus_sd
for the stimulus, $chi^2 (#nt.image_term.term_df) = #nt.image_term.term_chi$,
$p = #nt.image_term.term_p$. The overall test of visualization type changed only from
$chi^2 (#nt.overall_df) = #nt.overall_chi$, #p-eq(nt.overall_p_all) to
$chi^2 (#nt.image_term.overall_df_with) = #nt.image_term.overall_chi_with$,
#p-eq(nt.image_term.overall_p_with). The Task~1 model therefore keeps intercepts for
participant, target and distractor only.

#assert(
  not nt.image_term.supported,
  message: "The Task 1 image term is now supported; update Statistical models",
)
]

#let part-task2-robustness = [
== Task 2 robustness <sec:task2-robustness>

*Two-part model.* The detection score mixes exact hits with the closeness of misses. A
logistic model of exact peaks and a beta model of the misses gave these overall tests:
#n2.two_part.overall.map(r => [#lower(r.part) $chi^2 (#r.df) = #r.chi$, #p-eq(r.p)]).join("; ").
#if n2.two_part.clear.len() == 0 [No comparison with the basic topoplot excluded zero in
either part.] else [#if n2.two_part.clear.len() == 1 [One comparison] else [#n2.two_part.clear.len() comparisons]
with the basic topoplot excluded zero:
#n2.two_part.clear.map(r => [#r.vistype, #lower(r.model.split(" (").at(0)) model,
#if r.higher [higher] else [lower]]).join("; ").]

*Rank and top-3 outcomes.* The score is rescaled within each stimulus, so we also analyzed
the rank of the chosen region and whether it was among the three strongest.
#if n2.scale_free_n_significant == 0 [For neither outcome did any visualization differ
from the basic topoplot.] else [#n2.scale_free_n_significant comparisons differed from the
basic topoplot.]

*Posterior predictive check.* In #n2.ppc.n_sim data sets simulated from the primary model,
the observed share of exact hits (clicks on the region with the true peak) lay inside the
95% interval for
#n2.ppc.level_inside of #n2.ppc.level_n visualizations, and the observed difference from the
basic topoplot for #n2.ppc.diff_inside of #n2.ppc.diff_n (@fig:ppc).
#if n2.ppc.outside.len() > 0 [Outside the interval:
#n2.ppc.outside.map(r => [#r.vistype #r.statistic (observed #r.observed pp, simulated
#r.lower to #r.upper pp)]).join("; "). The single ordered-beta predictor does not fully
reproduce exact peaks, which is why the two-part model is reported.]

#figure(
  image("figures/task2_peak_ppc_figure.pdf", width: 100%),
  caption: [Posterior predictive check of exact hits in Task~2 (clicks on the region with the
    true peak). Blue: median and 95% interval of #n2.ppc.n_sim data sets simulated from the
    primary model; dots: observed values. A red dot lies outside the interval: the model does
    not reproduce that value; it is not a significant difference.],
  // Print PDF at the full page width (pages/task2.qmd, ggsave_print).
  placement: top,
  scope: "parent",
) <fig:ppc>
]

#let part-hit-miss = [
== Hits, neighbor hits and runner-up hits <sec:hit-miss>

@tab:hit-rates gives the observed rates per visualization. A runner-up region can also
border the peak (#nh.runner_neighbour_share of runner-up regions do), so the neighbor and
runner-up columns overlap. The last column is the center bias per visualization: clicks on
a border region relative to an interior region with the same score.

#let centre-of(vis) = nh.centre_by_vistype.find(r => r.vistype == vis)
#figure(
  kind: table,
  tbl(table(
    columns: (1.3fr, 0.6fr, 0.8fr, 0.8fr, 1.2fr),
    align: (left, right, right, right, left),
    inset: (x: 4pt, y: 3.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Visualization*], [*Hit*], [*Neighbor hit*], [*Runner-up hit*],
      [*Border ÷ interior [95% CI]*]),
    ..nh.rates.map(r => {
      let c = centre-of(r.vistype)
      (r.vistype, r.hit, r.neighbour, r.runner, [#c.ratio [#c.lower, #c.upper]])
    }).flatten(),
    [Random click], nh.chance.hit, nh.chance.neighbour, nh.chance.runner, [--],
  )),
  caption: [Observed share of responses per visualization (#nh.rates.at(0).n responses each)
    and the center bias per visualization (quasi-Poisson choice model; intervals not
    adjusted for comparisons).],
) <tab:hit-rates>
]

#let part-time = [
== Completion time <sec:time-checks>

*Outlier rule.* Trial pages longer than #ntm.cap_sec s were excluded:
#ntm.rule_task1.removed of #ntm.rule_task1.trials pages in Task~1
(#ntm.rule_task1.participants participants) and #ntm.rule_task2.removed of
#ntm.rule_task2.trials in Task~2 (#ntm.rule_task2.participants participants). Refitting with
all pages kept, or with a 1.5 × IQR rule within each visualization, #if ntm.sensitivity_n_changed == 0 [left every comparison with the basic topoplot unchanged] else [changed the result for #ntm.sensitivity_n_changed comparison#if ntm.sensitivity_n_changed > 1 [s]
with the basic topoplot: #ntm.sensitivity_changes.map(r => [#lower(r.vistype) in
#r.task (main rule: #r.cap\; all pages kept: #r.all\; IQR rule: #r.iqr)]).join("; ")].

*Time and accuracy (Task~1).* Within participants, a trial that took twice the usual time
had an odds ratio of #ntm.time_accuracy.log_time_within.odds_ratio for a correct answer (95% CI
#ntm.time_accuracy.log_time_within.lower to #ntm.time_accuracy.log_time_within.upper).
Between participants, twice the typical completion time gave an odds ratio of
#ntm.time_accuracy.log_time_between_c.odds_ratio (#ntm.time_accuracy.log_time_between_c.lower
to #ntm.time_accuracy.log_time_between_c.upper). These are associations, not effects of time.
]

#let part-rating-items = [
== Rating items <sec:rating-items>

@tab:rating-items gives the four rating items as participants saw them. Each item listed the
seven visualizations in the same order, with the basic topoplot last.

#figure(
  kind: table,
  tbl(table(
    columns: (1.1fr, 3.6fr, 1.3fr, 0.7fr),
    align: left,
    inset: (x: 4pt, y: 3pt),
    stroke: 0.4pt + luma(210),
    table.header([*Item*], [*Question, word for word*], [*Response scale*], [*When asked*]),
    [Helpful for Task~1],
    [“Please rate how helpful or unhelpful each plot type was for completing previous tasks
      correctly. The task was: ‘Which of these two plots shows the same underlying dominant
      neural generator as on target example?’”],
    [1 = very unhelpful … 5 = very helpful],
    [After Task~1],
    [Helpful for Task~2],
    [“Please rate how helpful or unhelpful each plot type was for completing previous task
      correctly. The task was: ‘Click on the regions with highest signal-to-noise ratio.’”],
    [1 = very unhelpful … 5 = very helpful],
    [After Task~2],
    [Would use in publication or talk],
    [“I would prefer to use this visualization for representing signal mean and standard
      error in a publication or presentation?”],
    [1 = very unlikely … 5 = very likely],
    [After Task~2],
    [Aesthetically appealing],
    [“Which of these plots seems to you aesthetically appealing?”],
    [1 = very unappealing … 5 = very appealing],
    [After Task~2],
  )),
  caption: [Rating items. The item names are those used in #jref("fig:ratings") of the main text.],
  placement: top,
  scope: "parent",
) <tab:rating-items>
]

#let part-ratings = [
== Subjective ratings <sec:ratings-checks>

*Proportional odds.* A likelihood-ratio test rejected proportional odds for #nr.po_rejected
of #nr.po_n items ($p$ from #nr.po_p_min to #nr.po_p_max): the visualizations differ in how
ratings spread over the scale, not only in their location. We therefore report expected
ratings, which stay within #nr.max_raw_model_difference scale points of the raw means
(@fig:rating-estimates), rather than odds ratios.

*Linear mixed model.* A linear mixed model of the 1--5 ratings, which does not assume
proportional odds, reached the same conclusion (interval excluding zero or not) for
#nr.lmm_agree of #nr.lmm_n comparisons with the basic topoplot.

#figure(
  image("figures/likert_estimate_figure.pdf", width: 100%),
  caption: [Expected rating of a typical participant for each item, with pointwise 95%
    confidence intervals.],
  // The print PDF is made for the full page width (pages/subjective.qmd); in one column
  // its text would shrink to half size.
  placement: top,
  scope: "parent",
) <fig:rating-estimates>
]

#let part-feedback = [
== Open-ended feedback <sec:feedback-codebook>

The coding produced #nf.n_units meaning units from #nf.n_participants_coded participants. A
unit that evaluates several visualizations counts once for each, giving #nf.n_rows coded rows.
@tab:codebook lists the #nf.n_themes themes.

#figure(
  kind: table,
  tbl(table(
    columns: (0.8fr, 2fr),
    align: left,
    inset: (x: 4pt, y: 3pt),
    stroke: 0.4pt + luma(210),
    table.header([*Theme*], [*Definition*]),
    ..nf.codebook.map(r => (r.Theme, r.Explanation)).flatten(),
  )),
  caption: [Codebook of the open-ended feedback.],
) <tab:codebook>
]

#let part-grid = [
== Task~2 response grid <sec:region-grid>

In Task~2, participants clicked one of 64 regions on a grid next to the stimulus. The
regions have nearly equal area (coefficient of variation of the areas 0.3%). They are cells
of a power diagram, a weighted Voronoi partition, whose seeds lie in rows, mirrored left to
right, with one column of seeds on the midline. Midline electrodes fall inside midline
regions, and the grid is aligned with the electrode montage of the stimuli.

We compared six seed layouts with eight or ten midline seeds (@fig:grid-candidates) on three
criteria: equal area, elongation (aspect ratio) and the distance from each electrode to the
nearest region border. All six had nearly equal areas. The selected layout, with ten midline
seeds, kept the electrodes farthest from region borders (minimum distance 0.031 against at
most 0.014 for the others, in head-template units), and its regions were among the least
elongated (mean aspect ratio 1.27, maximum 1.72). @fig:grid-labels shows the final grid with
the region labels used in the data. Participants saw the grid without labels.

#figure(
  // Print PDF from the grid generator (UnfoldMakie worktree, uncertainty_project/working/
  // grid/eeg_aligned_power_grid.jl, candidate_comparison_print_figure), copied to
  // figures/print/task2_grid_candidates.pdf.
  image("figures/task2_grid_candidates.pdf", width: 100%),
  caption: [Six candidate grids of 64 regions, with 8 or 10 cells along the midline and
    three row patterns each. All six have nearly equal region areas (coefficient of
    variation 0.3%). Each panel gives the mean and maximum aspect ratio of the regions and
    the minimum distance from an electrode (dots) to a region border, in head-template
    units. The selected layout is marked with a star.],
  placement: top,
  scope: "parent",
) <fig:grid-candidates>

#figure(
  // Print PDF, one column (pages/hit_miss.qmd, same grid drawing as the center-bias map).
  image("figures/task2_region_grid_labels.pdf", width: 100%),
  caption: [Final Task~2 grid with the region labels R01 (front) to R64 (back).],
) <fig:grid-labels>
]

#let parts = (
  (labels: ("tab:interview-participants",), body: part-interview-participants),
  (labels: ("tab:interview-guide",), body: part-interview-guide),
  (labels: ("fig:interview-codes",), body: part-interview-codes),
  (labels: ("tab:uncertainty-evaluations",), body: part-lit-evaluations),
  (labels: ("tab:uncertainty-ranking",), body: part-lit-ranking),
  (labels: ("tab:uncertainty-reporting",), body: part-lit-reporting),
  (labels: ("sec:hop-animation", "tab:hop-implementations"), body: part-hop),
  (labels: ("sec:se-reference", "tab:se-reference"), body: part-se-reference),
  (labels: ("sec:quality-checks", "tab:quality-summary", "sec:item-checks", "sec:sensitivity",
    "tab:task1-hard-items"), body: part-quality),
  (labels: ("sec:models", "tab:model-specs", "tab:image-term"), body: part-models),
  (labels: ("sec:task2-robustness", "fig:ppc"), body: part-task2-robustness),
  (labels: ("sec:hit-miss", "tab:hit-rates"), body: part-hit-miss),
  (labels: ("sec:time-checks",), body: part-time),
  (labels: ("sec:rating-items", "tab:rating-items"), body: part-rating-items),
  (labels: ("sec:ratings-checks", "fig:rating-estimates"), body: part-ratings),
  (labels: ("sec:feedback-codebook", "tab:codebook"), body: part-feedback),
  (labels: ("sec:region-grid", "fig:grid-candidates", "fig:grid-labels"), body: part-grid),
)

#let follow-paper = true
#let supp-order = json("supp-order.json")
#let all-labels = parts.map(p => p.labels).flatten()
#for key in supp-order {
  assert(key in all-labels, message: "The paper cites " + key + ", which no part of the "
    + "supplement lists; add it to that part's labels in supplement.typ")
}
#let first-citation(p) = {
  let found = p.labels.map(l => supp-order.position(x => x == l)).filter(i => i != none)
  if found.len() == 0 { none } else { calc.min(..found) }
}
#let ordered-parts = if follow-paper {
  let key = -1
  let keyed = ()
  for (i, p) in parts.enumerate() {
    let c = first-citation(p)
    if c != none { key = c }
    keyed.push((sort: key * 1000 + i, part: p))
  }
  keyed.sorted(key: k => k.sort).map(k => k.part)
} else {
  parts
}

= Supplementary Material

#set figure(numbering: n => [S#n])
// The template's empty teaser counts as an image figure; restart at S1.
#counter(figure.where(kind: image)).update(0)

#for p in ordered-parts { p.body }

// Numbers of every labeled table, figure and section, for the paper (supp-numbers.json).
#context {
  for l in all-labels {
    assert(query(label(l)).len() == 1, message: "Label " + l + " is listed in parts but "
      + "missing from (or repeated in) the supplement")
  }
  let index = (:)
  for f in query(figure).filter(f => f.has("label")) {
    let kind = if f.kind == table { "Table" } else { "Figure" }
    index.insert(str(f.label), kind + " S" + str(f.counter.at(f.location()).first()))
  }
  for h in query(heading).filter(h => h.has("label")) {
    let pattern = if type(h.numbering) == str { h.numbering } else { "1.1.1" }
    index.insert(str(h.label), "Section " + numbering(pattern, ..counter(heading).at(h.location())))
  }
  [#metadata(index)<supp-index>]
}

#set text(size: 8pt)
#bibliography(
  "refs.bib",
  style: "ieee",
  title: text(size: 9pt, weight: "bold")[REFERENCES],
)
