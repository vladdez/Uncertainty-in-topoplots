#import "@preview/ieee-vgtc:0.0.4": journal

// Keep all supplementary content in this separate document.
#show: journal.with(
  review: false,
  submission-id: 0000,
  category: "Supplementary Material",
  title: [The Art of Uncertain Topoplots: Designing and Evaluating Uncertainty
    Visualizations for EEG/ERP Data],
  abstract: [This supplement provides the evidence, materials, and additional analyses behind
    our study of six uncertainty visualizations for EEG/ERP topoplots. We first review how
    often uncertainty is missing from publications, which software can show it, and how 2D
    uncertainty visualizations and juxtaposed and superimposed maps were evaluated. We then
    describe the nine expert interviews, with the interview guide and codes. For the user
    study, we report the data quality checks and sensitivity analyses, and document the
    stimuli, the Task~2 response grid, and the wording of the rating items. Finally, we give the
    statistical models, robustness checks, and completion time analysis, followed by the
    detailed ratings, the codebook of the open-ended feedback, and the design changes that
    participants suggested.],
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
#let nfr = num.flagged_refit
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
  uncert_markers: "Marker size",
  bivariate_corner: "Bivariate corners",
  bivariate_range: "Bivariate range",
)
#let h1 = nt.hard_targets.at(0)
#let h2 = nt.hard_targets.at(1)
#let refit-effect = if nt.without_hard_any_excludes_zero [at least one interval
  excludes zero] else if float("0" + nt.overall_p_without) < 0.05 [the overall test becomes
  significant, but no single comparison does] else [no conclusion changes]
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
// Dots of the literature figures, for their captions: same colors as in the R scripts.
#let caption-dot(color, open: false) = box(baseline: -0.7pt, inset: (x: 0.5pt), circle(
  radius: 2pt, stroke: 0.7pt + color, fill: if open { white } else { color },
))
#let red-dot = caption-dot(rgb("#C8102E"))
#let red-ring = caption-dot(rgb("#C8102E"), open: true)
#let grey-dot = caption-dot(rgb("#595959"))
#let grey-ring = caption-dot(rgb("#595959"), open: true)

#let journal-numbers = json("journal-numbers.json")
#let jref(key) = journal-numbers.at(key, default: "Figure ??")

// The supplement is built from the parts below, grouped into eight chapters in a fixed order
// (chapters, near the end). scripts/compile-journal.ps1 writes the order in which the paper
// first cites each label (supp-order.json); with follow-paper, the parts inside a chapter
// are placed by the first citation of any of their labels. A part the paper does not cite
// stays right after the part before it. Every label the paper may cite must be listed in
// its part's labels (checked below).

// Each chapter starts on a new page, so no figure or table floats into the next chapter.
// The template sets the body in columns(2), where pagebreak() is not allowed: place the
// chapter's pending floats, then break to the next column, twice from the left column.
#let chapter-break = place.flush() + context {
  if here().position().x < page.width / 2 { colbreak(); colbreak() } else { colbreak() }
}

#let part-interview-participants = [
#figure(
  // Coarse version of data/interviews/interview_participants.csv (you, 9 Dec 2026): broad
  // field and no continent. R7 reported a start year and unspecified breaks.
  // Use the transcript year for the elapsed span, not the current year.
  kind: table,
  placement: top,
  scope: "parent",
  caption: [Interviewed experts. Years of EEG experience are
    approximate. For R7, the span from 2008 to 2026 includes breaks. Fields are
    grouped to protect anonymity.],
  table(
    columns: (auto, auto, 1fr, auto, 1fr),
    align: (center, left, left, center, left),
    inset: (x: 6pt, y: 5pt),
    stroke: 0.4pt + luma(210),
    table.header([*ID*], [*Group*], [*Field*], [*Years with EEG*], [*Main software*]),
    [R1], [Researcher], [ERP research], [18], [EEGLAB, Unfold, R],
    [R2], [Researcher], [ERP research], [15], [MNE-Python, in-house tools],
    [R3], [Researcher], [MEG research], [1], [MNE-Python],
    [R6], [Researcher], [ERP and time-frequency research], [13], [MNE-Python],
    [R7], [Researcher], [EEG/MEG research], [#(2026 - 2008)], [FieldTrip],
    [R8], [Researcher], [EEG/MEG research], [10], [MNE-Python],
    [R9], [Researcher], [ERP research], [26], [MATLAB],
    [R4], [Clinician], [Clinical EEG], [10], [Neurosoft, MITSAR, Encephalan],
    [R5], [Clinician], [Clinical EEG], [8], [Neurosoft],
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
  caption: [Main interview codes, mentioned by at least three of the nine
    experts.#footnote[Three codes mentioned by only two experts are also shown: "Shown
    inconsistently" and "Never shown", to complete the answers on other EEG plots, and "To
    locate abnormal brain areas in patients", a reason given by both clinicians. One code is
    left out: eight experts said that uncertainty on topoplots would help, and the figure
    shows only their reasons.] Each row
    is a code and reads as one sentence, from the question on the left; each column is an
    expert. A dot means the expert mentioned the idea, with or without a prompt.
    The bars on the right show how many experts mentioned each code.],
  placement: top,
  scope: "parent",
) <fig:interview-codes>

#place.flush()
]

// R1–R6 screening and separate outcomes: data/literature_2d_{screening,outcomes}.csv.
// Regenerate all three print PDFs with scripts/literature_split_figures.R.
#let part-lit-evaluations = [
// Keep the sources named in the study matrix in the supplement bibliography.
#for paper in (
  <evans1997dynamic>, <maceachren1998reliability>, <blenkinsop200alternative>,
  <edwards2001visualizing>, <aerts2003testing>, <nadavgreenberg2008uncertainty>,
  <sanyal2009user>, <kubicek2011thematic>, <viard2011adjacent>,
  <senaratne2012usability>, <scholz2014uncertainty>, <retchless2016guide>,
  <correll2018task>, <gebauer2019uni>, <schneider2022effective>,
  <srabanti2022comparative>, <islam2024visualizing>, <courteille2025best>,
  <zhao2026evaluating>, <leitner2000guidelines>, <ristovski2019uncertainty>,
  <clive2023visual>, <kardos2007assessing>,
) { cite(paper, form: none) }

// Criteria and flow chart in one float, so they share a page (18 Dec 2026).
#place(top, scope: "parent", float: true, block(width: 100%)[
  #figure(
    kind: table,
    caption: [Selection criteria for studies of uncertainty visualization in 2D data.
      Of 74 publications read in full, 23 met all six criteria. @fig:lit-flow shows how the
      publications were found and screened. @fig:lit-tasks summarizes
      tasks and sample sizes, @fig:lit-visualizations task performance, and
      @fig:lit-preferences subjective ratings.],
    {
      set text(size: 8pt)
      set par(justify: false)
      table(
        columns: (auto, auto),
        align: left,
        inset: (x: 6pt, y: 4pt),
        stroke: none,
        table.hline(),
        table.header([*Rule*], [*Selection criterion*]),
        table.hline(stroke: 0.5pt),
        [R1], [Peer-reviewed publication with full text in English],
        [R2], [User study measuring task performance, subjective ratings of the visualization, or both],
        [R3], [At least two visual encodings from which a value and its uncertainty can be read separately],
        [R4], [Comparing encodings as a main study aim],
        [R5], [At least one eligible outcome],
        [R6], [2D data],
        table.hline(),
      )
    },
  ) <tab:lit-criteria>

  // Flow chart and study matrix side by side, one column each, under the criteria
  // (23 Dec 2026).
  #v(10pt)
  #grid(
    columns: (246pt, 246pt),
    column-gutter: 12pt,
    align: bottom,
    [#figure(
      // Print PDF at one column width (scripts/literature_2d_flow_figure.R); counts come
      // from data/literature_2d_candidates.csv and data/literature_2d_screening.csv.
      image("figures/literature_2d_flow_figure.pdf", width: 246pt),
      caption: [Search and screening of studies of uncertainty visualization in 2D data,
        with the rules of @tab:lit-criteria. Publications came from the reference lists of
        four reviews @hullman2019pursuit @kinkeldey2014assess @kinkeldey2017evaluating
        @tennant2025human, from papers citing Hullman et al. @hullman2019pursuit, from
        web searches, and from those already cited in the paper.],
    ) <fig:lit-flow>],
    [#figure(
      image("figures/literature_tasks_figure.pdf", width: 246pt),
      caption: [Tasks and sample sizes (N) of the 25 reviewed studies and our study.
        Gray columns: used in our study.],
    ) <fig:lit-tasks>],
  )
])

#figure(
  image("figures/literature_visualizations_figure.pdf", width: 100%),
  caption: [Comparison of visualizations in 19 of the 21 studies that measured task performance#footnote[Nadav-Greenberg et al. showed the median map next to an upper-bound map or a
    margin-of-error map. Both are adjacent maps, so their two studies compare no two
    visualizations here and are left out.], out of the 25
    selected according to @tab:lit-criteria. "Best" means the highest performance on at least
    one task (accuracy, score, or lowest error).#footnote[In Leitner and Buttenfield's study, lighter areas showed more certain
    data. In the easier of the two tasks, choosing a place for a park, the reverse direction,
    darker for more certain, had the fewest correct choices of the six maps with uncertainty
    (71% vs 97%). In the harder task, choosing a place for an airport, it had more correct
    choices than lighter for more certain (50% vs 38%).] A filled red dot (#red-dot) means that the difference
    from at least one other visualization was significant; an open red dot (#red-ring)
    means that it was not significant or not tested. The last column counts winners among the studies that
    compared each visualization; only significant ones (#red-dot) are
    counted. Several visualizations can be best in
    one study. Within each group, rows are ordered by the number of significant wins, then by the
    number of studies. @tab:lit-glossary explains each visualization.#footnote[Blenkinsop et al. used a "random animation of possible outcomes." We count it as a HOP,
    although the term was introduced later @hullman2015hypothetical.] A column without a red
    dot had no clear leader.],
  placement: top,
  scope: "parent",
) <fig:lit-visualizations>

#figure(
  image("figures/literature_preferences_figure.pdf", width: 100%),
  caption: [Comparison of visualizations in 11 of the 13 studies that collected subjective ratings#footnote[Nadav-Greenberg et al. showed the median map next to an upper-bound map or a
    margin-of-error map. Both are adjacent maps, so their two studies compare no two
    visualizations here and are left out.], out
    of the 25 selected according to @tab:lit-criteria. Each column represents one
    rating question or scale.#footnote[For Islam and Brooks, "Usable" is the overall score on the
    ten-item System Usability Scale (SUS), "Workload" the six subscales of the NASA Task Load
    Index (NASA-TLX). For Courteille et al., "Preferred" means better for a planning
    decision.] "Top
    rated" means the highest rating or the most frequent choice. A filled red dot (#red-dot) means that
    the difference from at least one other visualization was significant; an open red dot (#red-ring)
    means that it was not significant or not tested. The last column counts winners among
    the questions that compared each visualization; only significant ones (#red-dot) are
    counted. One study can count several times. Several visualizations can be top rated for one question.
    Within each group, rows are ordered by the number of significant wins, then by the number
    of questions.
    @tab:lit-glossary explains each visualization. A
    column without a red dot had no clear leader.],
  placement: top,
  scope: "parent",
) <fig:lit-preferences>

#place.flush()

// One row per visualization of Figures S3 and S4, in the figures' order (23 Dec 2026), checked
// against each paper; coding notes in llm-wiki/claim-audits/structured-review.md.
#figure(
  kind: table,
  caption: [Glossary of uncertainty visualization methods, with the reviewed studies that tested
    each.#footnote[In
    Scholz et al.'s maps, the legend did not say which direction meant more uncertain;
    participants judged it. Leitner and Buttenfield tested lightness, saturation and texture
    in both directions.]],
  {
    set text(size: 7.5pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 2.6fr, 1fr),
      align: left,
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(),
      table.header([*Group*], [*Visualization*], [*What it does*], [*Studies*]),
      table.hline(stroke: 0.5pt),
      [*Maps*], [Adjacent maps], [A map of the value next to a separate map of its uncertainty.], [@aerts2003testing @correll2018task @courteille2025best @edwards2001visualizing @kardos2007assessing @kubicek2011thematic @maceachren1998reliability @retchless2016guide @ristovski2019uncertainty @schneider2022effective @senaratne2012usability @viard2011adjacent],
      [], [Bivariate map (discrete)], [One map with a two-dimensional color scale: hue shows the value, classes of saturation or lightness the uncertainty.], [@correll2018task @evans1997dynamic @maceachren1998reliability @retchless2016guide],
      [], [Bivariate map (continuous)], [The same with a continuous uncertainty dimension: paler or grayer for more uncertainty.], [@correll2018task @kubicek2011thematic @retchless2016guide],
      [], [Value-suppressing palette (VSUP)], [A bivariate color scale in which values share fewer, lighter and grayer colors as uncertainty rises.], [@correll2018task @islam2024visualizing],
      [], [Dual map], [A colored marker in each region shows the value; the gray shade of the region around it shows the uncertainty.], [–],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Color*], [Lightness of areas], [The lightness of colored areas shows the uncertainty.], [@gebauer2019uni @leitner2000guidelines],
      [], [Lightness of markers], [The lightness of point symbols, or of gray dots over the map, shows the uncertainty.], [@courteille2025best @edwards2001visualizing @scholz2014uncertainty],
      [], [Lightness of marker outlines], [The lightness of a circle's outline shows the uncertainty; the circle's size shows the value.], [@edwards2001visualizing],
      [], [Saturation of areas], [Paler, less saturated areas show more uncertainty.], [@clive2023visual @leitner2000guidelines @sanyal2009user],
      [], [Saturation of markers], [Paler glyphs on a surface show more uncertainty.], [@sanyal2009user],
      [], [Transparency of areas], [The value color fades toward white with more uncertainty.], [@schneider2022effective],
      [], [Transparency of markers], [The transparency of point symbols shows the uncertainty.], [@scholz2014uncertainty],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Size*], [Marker size], [The size of glyphs or colored squares shows the uncertainty.], [@retchless2016guide @sanyal2009user],
      [], [Hexagonal cell size], [A hexagonal grid over the map, with larger cells for more uncertainty.], [@kardos2007assessing],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Edges*], [Fuzziness], [Blurred symbol edges show the uncertainty.], [@scholz2014uncertainty],
      [], [Shape angularity], [Symbols change from circle to octagon to pentagon with the uncertainty.], [@scholz2014uncertainty],
      [], [Chromatic aberration], [Red, green and blue copies of a mark are pushed apart; a wider colored edge shows more uncertainty.], [@islam2024visualizing],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Lines*], [Contour thickness], [Contour lines of the uncertainty over the value map, thicker for more uncertainty.], [@senaratne2012usability],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Fill*], [Pattern fading], [A grid pattern over the value colors, more visible with more uncertainty.], [@viard2011adjacent],
      [], [Pattern density], [A texture or line pattern over the value colors whose density changes with the uncertainty.], [@leitner2000guidelines @retchless2016guide],
      [], [Hatching], [Black-and-white diagonal lines mark the unreliable areas.], [@maceachren1998reliability],
      [], [Spots], [Four certainty classes, from most to least certain: a grid of black dots, plain color, random white spots, and areas whited out.], [@retchless2016guide],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Dynamic*], [Interactive range], [The user sets a range of values with a slider; each region is colored by the probability that its value falls in it.], [@srabanti2022comparative],
      [], [Flickering], [The map alternates four times a second with a copy in which the reliable cells are darker and more saturated, so only these cells flicker.], [@evans1997dynamic],
      [], [Alternating maps], [The value map and the uncertainty map take turns in the same place.], [@aerts2003testing @kardos2007assessing],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Samples*], [Hypothetical outcome plot (HOP)], [An animation of possible outcomes; the more the colors change, the more uncertain.], [@blenkinsop200alternative @srabanti2022comparative @zhao2026evaluating],
      [], [HOP + static visualization], [A HOP with a second, static visualization of the same data, shown separately: a gray-scale map of certainty, stacked bars, or a line chart with uncertainty bands.], [@blenkinsop200alternative],
      [], [Dot map], [Dots at random positions fill each region; each dot is one sample, colored by its value.], [@srabanti2022comparative],
      [], [Pixel map], [Small pixels or stripes fill each region or heatmap cell; each is one sample, colored by its value. The more the colors in a region or cell vary, the more uncertain.], [–],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Small multiples*], [Small-multiple distributions], [A small plot of the probability distribution replaces each voxel.], [@ristovski2019uncertainty],
      [], [Static ensemble], [Ten sampled maps shown at once, as a 2 × 5 grid.], [@zhao2026evaluating],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Intervals*], [Interval rings], [Rings like a bullseye: the inner disc shows mean − SD, the ring the mean, and the corners mean + SD.], [@gebauer2019uni @ristovski2019uncertainty],
      [], [Error bars], [Bars on a surface, longer for more uncertainty.], [@sanyal2009user],
      [], [Interval heatmaps], [Two heatmaps, one of the lower and one of the upper bound (forecast ± 2 SD); their difference shows the uncertainty.], [@schneider2022effective],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Text*], [Text], [Words in the legend or on the map describe the uncertainty.], [@clive2023visual @edwards2001visualizing],
      table.hline(stroke: 0.3pt + luma(180)),
      [*Baseline*], [No uncertainty shown], [The value map alone.], [@leitner2000guidelines @retchless2016guide @ristovski2019uncertainty @schneider2022effective @viard2011adjacent],
      table.hline(),
    )
  },
  placement: top,
  scope: "parent",
) <tab:lit-glossary>
]

// No footnote marks inside the figure (17 Dec): each note stands at its citation. Quotes and
// reasons for every dot: llm-wiki/claim-audits/table-layout.md.
// Rules behind both layout figures: llm-wiki/claim-audits/table-layout.md, "Selection criteria".
#let part-lit-layout = [
// Keep the sources named in the figure in the supplement bibliography.
#for paper in (
  <maceachren1998reliability>, <edwards2001visualizing>, <kubicek2011thematic>,
  <viard2011adjacent>, <senaratne2012usability>, <retchless2016guide>, <correll2018task>,
  <schneider2022effective>, <courteille2025best>, <wainer1980colormaps>,
  <olson1981spectrally>, <leonowicz2006two>, <ristovski2019uncertainty>,
) { cite(paper, form: none) }

// Criteria and flow chart in one float, so they share a page (18 Dec 2026).
#place(top, scope: "parent", float: true, block(width: 100%)[
  #figure(
    kind: table,
    caption: [Selection criteria for studies comparing juxtaposed and superimposed maps.
      @fig:lit-layout-flow shows how the publications were found and screened.
      @fig:lit-layout shows task performance in 12 of the 13 publications, and @fig:lit-ratings
      shows subjective ratings from six of them.],
    {
      set text(size: 8pt)
      set par(justify: false)
      table(
        columns: (auto, auto),
        align: left,
        inset: (x: 6pt, y: 4pt),
        stroke: none,
        table.hline(),
        table.header([*Rule*], [*Selection criterion*]),
        table.hline(stroke: 0.5pt),
        [C1], [Peer-reviewed publication with full text in English],
        [C2], [User study measuring task performance, subjective ratings of the maps, or both],
        [C3], [The same kind of data shown in juxtaposed maps and in a superimposed
          map#footnote[Ristovski et al. showed each layout with a different data set, to avoid a
          learning effect.]],
        [C4], [Results comparing the two layouts for at least one task or rating, other than response time],
        [C5], [2D data showing a value and its uncertainty, or two variables without uncertainty (precedents)],
        table.hline(),
      )
    },
  ) <tab:layout-criteria>

  #figure(
    // Print PDF at the full page width (scripts/literature_layout_flow_figure.R); counts come
    // from data/literature_layout_candidates.csv.
    image("figures/literature_layout_flow_figure.pdf", width: 100%),
    caption: [Search and screening of studies comparing juxtaposed and superimposed maps, with
      the rules of @tab:layout-criteria. Publications came from a web search, from those already
      cited in the paper, and from the review of studies of uncertainty visualization in 2D data
      (@tab:lit-criteria).],
  ) <fig:lit-layout-flow>
])

#figure(
  // Print PDF at the full page width (scripts/literature_layout_figure.R).
  image("figures/literature_layout_figure.pdf", width: 100%),
  caption: [Comparison of task performance with juxtaposed maps (two maps side by side) and
    superimposed maps (both variables in one map) in 12 of the 13 publications selected
    according to @tab:layout-criteria. Superimposed maps are named as in @fig:lit-visualizations and
    @fig:lit-preferences; @tab:lit-glossary explains them. Each row is one task; the position of the dot shows
    which layout was better. A filled dot (#grey-dot) means that the difference between the two layouts
    was tested; an open dot (#grey-ring) means that it was not tested directly. The sums count wins of each
    layout; only significant ones (#grey-dot) are counted. One study can count several
    times. A point is one location with a single value; a region is a larger area with many
    values.#footnote[Wainer and Francolini tested the task without a legend only together with
    the rounds with a legend. We tested it separately (exact signed-rank test on their
    Table 5, $p = .008$).]],
  placement: top,
  scope: "parent",
) <fig:lit-layout>

#place.flush()
]

// Everything people rated, taken out of fig:lit-layout on 17 Dec 2026.
#let part-lit-ratings = [
// Keep the sources named in the figure in the supplement bibliography.
#for paper in (
  <maceachren1998reliability>, <senaratne2012usability>, <courteille2025best>,
  <olson1981spectrally>, <leonowicz2006two>, <ristovski2019uncertainty>,
) { cite(paper, form: none) }

#figure(
  // Print PDF at the full page width (scripts/literature_ratings_figure.R).
  image("figures/literature_ratings_figure.pdf", width: 100%),
  caption: [Comparison of subjective ratings of juxtaposed maps (two maps side by side)
    and superimposed maps (both variables in one map) in the six publications with such
    ratings among the 13 selected according to @tab:layout-criteria. Superimposed maps are named as in @fig:lit-visualizations and
    @fig:lit-preferences; @tab:lit-glossary explains them. Each row is one subjective rating; the position of
    the dot shows which layout was rated higher. A filled dot (#grey-dot) means that the difference between the two
    layouts was tested; an open dot (#grey-ring) means that it was not tested. The sums count how often
    each layout was rated higher; only significant differences (#grey-dot) are counted. One
    study can count several times.#footnote[Olson reported medians without a test. We count a
    difference of at least 2 points on the scale from 0 to 10. Of the 21 ratings, we show the five that
    Leonowicz also asked. Olson also tested the superimposed map with an explanatory note,
    which is not shown because the juxtaposed maps had none; with it, "Interesting method" and
    "Unusual method" were rated higher for the superimposed map.]],
  placement: top,
  scope: "parent",
) <fig:lit-ratings>

#place.flush()
]

// Tools that draw a value and its uncertainty for 2D data (29 Dec 2026). Searched: Scopus (17 results) and IEEE Xplore (10; exports in
// data/*_tools_search_2026-12-29.csv), CRAN,
// PyPI, QGIS plugins, GitHub, arXiv, PubMed, web; all candidates with reasons are in
// data/literature_tools_candidates.csv. Update the counts in Section 2.1 of the paper when a
// tool is added. Year = first public release that could show uncertainty in 2D: Vizumap v1.0.0
// (GitHub, Oct 2017), pixelate (first GitHub commits, Oct 2019), bootplot (PyPI, 2022), bartMan
// 0.1.0 (CRAN, Apr 2024), ggdibbler 0.1.0 (CRAN, Jul 2025), diegr 0.1.0 (CRAN, Sep 2025),
// ggincerta 0.1.0 (CRAN, Nov 2025); SAAR (GitHub, Apr 2018);
// ncWMS2 (GitHub, edal-1.0-ALPHA, Sep 2014; all listed displays are already in it);
// AGUILA: 2006 paper says it is freely available; vsup 1.0.1 (GitHub, Jan 2018), multiscales
// (GitHub, Jun 2018), uncertaincolors (GitHub, Apr 2018), vsup for Python 0.1.0 (PyPI, May 2025).
#let part-lit-tools = [
#set par(justify: false)
#set text(hyphenate: false)
#figure(
  table(
    columns: (1.3fr, 0.65fr, 0.9fr, 1.5fr, 2.6fr, 1.05fr, 0.9fr),
    inset: 5pt,
    align: left,
    table.header([*Tool*], [*First release*], [*Platform*], [*Data*],
      [*How uncertainty is shown*], [*Layout*], [*User study*]),
    [_AGUILA_ @pebesma2006dynamic], [2006], [Standalone application], [Geographic grids],
    [Interactive: quantile map; exceedance probability map; threshold comparison map],
    [Juxtaposed, linked], [@senaratne2012usability#footnote[Participants watched a video of the tool instead of using it.]],
    [_ncWMS2_ @blower2015communicating], [2014], [Web map server (Java)], [Geographic grids],
    [Bivariate map; lightness of areas; pattern density; contour lines of the uncertainty; interval triangles (lower and upper bound)],
    [Superimposed], [–],
    [_Vizumap_ @lucchesi2021vizumap], [2017], [R], [Geographic regions],
    [Bivariate map; pixel map#super[†] (also animated); rotated markers; exceedance probability map], [Superimposed], [@kuhnert2026lens],
    [_SAAR_ @koo2018geovisualizing @koo2018integrating], [2018], [Standalone application], [Geographic regions],
    [Lightness of markers; saturation of markers; marker size; pattern density; interval rings; interval bars],
    [Superimposed], [–],
    [_vsup_ @correll2018task], [2018], [JavaScript (D3)], [Any plot with a color scale],
    [Value-suppressing palette], [Superimposed], [@correll2018task],
    [_multiscales_ @wilke2018multiscales], [2018], [R], [Any plot with a color scale],
    [Bivariate map; value-suppressing palette], [Superimposed], [–],
    [_uncertaincolors_ @buchner2018uncertaincolors], [2018], [Python], [Heatmaps],
    [Saturation of areas], [Superimposed], [–],
    [_pixelate_ @taylor2020pixelate], [2019], [R], [Geographic grids],
    [Pixel size (larger for more uncertainty)], [Superimposed], [–],
    [_bootplot_ @petek2026general], [2022], [Python], [Heatmaps of yes/no values],
    [Averaged cells (mean color over samples)], [Superimposed], [–],
    [_bartMan_ @inglis2024visualisations], [2024], [R], [Heatmaps of regression-tree models],
    [Value-suppressing palette], [Superimposed], [–],
    [_ggdibbler_ @mason2026ggdibbler], [2025], [R], [Any map of regions; heatmaps; contour plots],
    [Pixel map#super[†]\; overlaid contour lines (one set per sample)],
    [Superimposed], [–],
    [_vsup_ @goertz2025vsup], [2025], [Python], [Any plot with a color scale],
    [Value-suppressing palette], [Superimposed], [–],
    [_diegr_ @gerslova2026diegr], [2025], [R], [EEG topoplots],
    [Confidence interval map], [Juxtaposed], [–],
    [_ggincerta_ @ma2026reframing], [2025], [R], [Any map of regions; heatmaps],
    [Bivariate map; value-suppressing palette; lightness, saturation or transparency of areas; pixel map#super[†]\; rotated markers; face markers; dual map#super[†]], [Superimposed], [–],
  ),
  caption: [Software we found that shows a value and its uncertainty in 2D data, by the year
    of the first release with this function. We searched Scopus, IEEE Xplore, PubMed, arXiv, CRAN,
    PyPI, GitHub, the QGIS plugins and the web in December 2026. Tools that show only statistical significance, general tools for bivariate colors and research prototypes without a public release are not included. †: explained in @tab:lit-glossary.],
  kind: table,
  placement: top,
  scope: "parent",
) <tab:tools>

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
    [Data journalism and public statistics],
    [Hullman (2020) @hullman2020why],
    [Publication audit: 121 online articles; 612 visualizations],
    [Of the 449 visualizations presenting data intended for inference, only 14 (3%) showed
    uncertainty.],
    [Visualization software],
    [Petek et al. (2026) @petek2026general],
    [Software comparison: 5 visualization tools: Matplotlib, _ggplot2_, _ggdist_, Seaborn,
    and _ggdibbler_;
    18 example uncertainty visualizations],
    [Only 3 of the 18 visualizations had a tool that both quantified and drew the
     uncertainty; for 2 more, tools drew it but users had to quantify it. For the
     remaining 13 (72%), users had to do both themselves.],
    // Source: petek2026general, Table 3 (PDF p. 18): rows with a ✓ in any tool = 3;
    // best symbol ◦ = 2 (binary heat map, bivariate means); × for all tools = 13.
  ),
  caption: [Representative evidence of incomplete uncertainty reporting and
    visualization across domains and limited software support.],
  kind: table,
  placement: top,
  scope: "parent",
) <tab:uncertainty-reporting>

#place.flush()
]

// Chapter 5: one full-width block per section, so that a figure or table always follows the
// text it belongs to. The blocks are floats across both columns; one that does not fit on the
// page moves to the next as a whole.
#let section-block(body) = place(top + left, float: true, scope: "parent", clearance: 1em,
  block(width: 100%, body))
// Text in two columns of about equal height (Typst does not balance columns itself).
#let two-columns(body) = layout(size => {
  let gutter = 12.24pt  // as in the template
  let height = measure(block(width: (size.width - gutter) / 2, body)).height
  block(height: height / 2 + 5pt, below: 10pt, columns(2, gutter: gutter, body))
})

#let part-hop = section-block[
== HOP animation <sec:hop-animation>

#two-columns[
@tab:hop-implementations compares the animation of our HOP with earlier HOPs and with the
animated uncertainty maps of Ehlschlaeger et al. @ehlschlaeger1997visualizing. Two choices
made our HOP show the uncertainty inaccurately: the transition between outcomes, and drawing
the outcomes independently at each electrode. Our
animation crossfaded between outcomes without pausing on them. A frame that mixes outcomes
$A$ and $B$ with weights $1 - w$ and $w$ deviates from the mean by
$sqrt((1 - w)^2 + w^2)$ SE, because the random deviations of $A$ and $B$ partly cancel.
Halfway ($w = 0.5$) this is 0.71 SE; averaged over the 10 frames of a transition, 0.87 SE.
Ehlschlaeger et al. avoided this in their "Optimal Route" movie with the weights
$cos(w pi \/ 2)$ and $sin(w pi \/ 2)$, whose squares sum to 1, so that every in-between
frame keeps the full spread.
]

#figure(
  kind: table,
  tbl(table(
    columns: (1.5fr, 1.7fr, 0.8fr, 0.8fr, 1.5fr, 0.9fr, 1.1fr),
    align: left,
    inset: (x: 4pt, y: 2pt),
    stroke: 0.4pt + luma(210),
    // One rule per column: "Not reported" if the paper does not say; times in s with one
    // decimal; "time shown unmixed" counts every frame that shows a single outcome.
    table.header([*Study*], [*Frames show*], [*Time per outcome*], [*Time shown unmixed*],
      [*Transition*], [*Spread kept in between*], [*Viewer control*]),
    // 29 realizations in 113 s, 2 s pause on each.
    [Ehlschlaeger et al. @ehlschlaeger1997visualizing, "Spatial Autocorrelation Included"
      movie],
    [Shoreline maps; outcomes spatially correlated],
    [3.9 s], [2.0 s], [Linear blend], [No], [Not reported],
    // 35 realizations in 61 s; 306 images, so one unmixed image lasts 61 / 306 = 0.2 s.
    [Ehlschlaeger et al. @ehlschlaeger1997visualizing, "Optimal Route" movie],
    [Elevation and route-cost maps; outcomes spatially correlated],
    [1.7 s], [0.2 s], [Cosine and sine weights, 8 in-between frames], [Yes], [Not reported],
    // Every frame is one outcome; the animation advances every 400 ms.
    [Hullman et al. @hullman2015hypothetical],
    [Plots of one or two variables],
    [0.4 s], [0.4 s], [None], [Not applicable], [Pause, step back and forward],
    // 1500 ms per sample, then a 500 ms transition.
    [Kale et al. @kale2019hypothetical, Exp.~1],
    [Bar charts of monthly job numbers],
    [2.0 s], [1.5 s], [Cubic easing], [Not reported], [Not reported],
    // 400 ms (regular) or 100 ms (fast) per sample; the paper mentions no transition.
    [Kale et al. @kale2019hypothetical, Exp.~2],
    [Line charts of monthly job numbers],
    [0.4 s or 0.1 s], [0.4 s or 0.1 s], [Not reported], [Not reported], [Not reported],
    // 10 frames per outcome at 12 frames/s = 0.83 s; the first and last are unmixed = 0.17 s.
    [Our HOP],
    [ERP topoplots; outcomes independent at each electrode],
    [0.8 s], [0.2 s], [Linear blend with sine easing, 8 in-between frames], [No], [None],
  )),
  caption: [Animation choices in earlier animations of uncertainty and in our HOP. Time per
    outcome runs from one outcome to the next and includes the transition. Times are rounded
    to 0.1 s.],
) <tab:hop-implementations>
]

#let part-bivariate = section-block[
== Bivariate color maps <sec:bivariate-maps>

#two-columns[
@fig:bivariate-pipeline shows how the bivariate corners map is made. Voltage and SE are first
interpolated over the head, separately. Each point of the map then has two values, which
together pick one cell of the legend, and the point gets the color of that cell. Colors
themselves are never interpolated, so the map contains only the 25 colors of the legend. The
bivariate range map is made in the same way, with other colors. @tab:corners-palette and
@tab:range-palette list the colors of both maps.
]

#figure(
  // Print PDF from the UnfoldMakie worktree: uncertainty_project/working/debug/illustrations/
  // illustrate_bivariate.jl, copied to figures/print/bivariate_pipeline.pdf.
  image("figures/bivariate_pipeline.pdf", width: 90%),
  caption: [How a bivariate map is made, for the example of #jref("teaser") of the main text. Voltage and SE at the
    electrodes (1) are interpolated over the head (2). The two values of each map point pick a
    cell of the legend (3), whose color is drawn in the map (4). The ring follows one electrode
    (Pz) through all steps. Dots: electrodes. Hatched cells do not occur in the map.],
) <fig:bivariate-pipeline>

// Hex colours of _colorbox_corner_teuling3 and _colorbox_range_2_light (UnfoldMakie worktree,
// plot_fitting/individual_uncert.jl); L*, C* and h measured from them on 30 Dec 2026 (CIELAB,
// D65), Delta E = CIE76 between neighbouring columns, smallest to largest of the four pairs.
#let c(hex, body) = table.cell(fill: rgb(hex), text(fill: black, body))
#v(8pt)
#figure(
  kind: table,
  tbl(table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, auto),
    stroke: 0.4pt + luma(210),
    align: (left, center, center, center, center, center, center),
    table.header([*SE bin*], [*Strong negative*], [*Weak negative*], [*Near zero*],
      [*Weak positive*], [*Strong positive*], [*$Delta E$ between neighbors*]),
    [1 (lowest)],
    c("#009BCB", [60 / 38 / 244]),
    c("#687FF5", [57 / 67 / 293]),
    c("#9482FC", [61 / 69 / 301]),
    c("#AF5FE2", [55 / 77 / 315]),
    c("#BD2EBB", [47 / 83 / 328]),
    [11--51],
    [2],
    c("#55C7F0", [75 / 36 / 236]),
    c("#97CCFE", [80 / 30 / 261]),
    c("#CAC1FD", [81 / 32 / 298]),
    c("#DE98DD", [72 / 45 / 327]),
    c("#E35EAC", [59 / 62 / 345]),
    [16--27],
    [3],
    c("#6EEAD4", [85 / 40 / 180]),
    c("#B7F4E8", [92 / 22 / 181]),
    c("#FDFEFA", [99 / 2 / 120]),
    c("#FEC0C7", [83 / 24 / 13]),
    c("#FC8191", [68 / 50 / 15]),
    [19--30],
    [4],
    c("#75FBA7", [90 / 62 / 152]),
    c("#B7FFB4", [94 / 46 / 141]),
    c("#E9F3B2", [94 / 33 / 114]),
    c("#FECB93", [85 / 36 / 72]),
    c("#FF9264", [71 / 56 / 49]),
    [19--30],
    [5 (highest)],
    c("#6FFF6C", [90 / 88 / 139]),
    c("#A9FA71", [91 / 74 / 130]),
    c("#D4E869", [88 / 63 / 112]),
    c("#EFC64F", [81 / 63 / 88]),
    c("#FE9629", [72 / 76 / 65]),
    [19--32],
  )),
  caption: [Colors of the bivariate corners map. Each cell has the color of the legend cell and
    gives its _lightness_ / _chroma_ / _hue_ angle in degrees (CIELAB). $Delta E$ is the color
    difference between neighboring voltage bins in the same row (smallest to largest).],
) <tab:corners-palette>

#v(8pt)
#figure(
  kind: table,
  tbl(table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, auto),
    stroke: 0.4pt + luma(210),
    align: (left, center, center, center, center, center, center),
    table.header([*SE bin*], [*Strong negative*], [*Weak negative*], [*Near zero*],
      [*Weak positive*], [*Strong positive*], [*$Delta E$ between neighbors*]),
    [1 (lowest)],
    c("#5D92DD", [60 / 44 / 276]),
    c("#94B7BA", [72 / 12 / 206]),
    c("#D5D597", [84 / 32 / 107]),
    c("#E4A36F", [72 / 41 / 63]),
    c("#ED673E", [60 / 69 / 44]),
    [31--43],
    [2],
    c("#8AA6DB", [68 / 30 / 276]),
    c("#B3CBCD", [80 / 9 / 206]),
    c("#EBEAC0", [92 / 22 / 107]),
    c("#EDBD99", [80 / 28 / 63]),
    c("#ED8C6D", [68 / 47 / 44]),
    [23--31],
    [3],
    c("#ABBCE0", [76 / 20 / 276]),
    c("#D0E0E1", [88 / 6 / 204]),
    c("#FCFBDE", [98 / 15 / 108]),
    c("#F9D7BE", [88 / 19 / 64]),
    c("#F0AB94", [76 / 31 / 44]),
    [16--22],
    [4],
    c("#C7D2EA", [84 / 13 / 275]),
    c("#EBF6F7", [96 / 4 / 207]),
    c("#FBFAE7", [98 / 10 / 107]),
    c("#FFF0DF", [96 / 10 / 77]),
    c("#F7C7B7", [84 / 21 / 44]),
    [6--18],
    [5 (highest)],
    c("#E2E8F7", [92 / 8 / 276]),
    c("#F4FBFB", [98 / 2 / 199]),
    c("#FBFAEE", [98 / 6 / 106]),
    c("#FFF7ED", [98 / 6 / 80]),
    c("#FFE2D8", [92 / 12 / 46]),
    [3--10],
  )),
  caption: [Colors of the bivariate range map: how each voltage color fades as the SE
    increases. Each cell has the color of the legend cell and gives its _lightness_ / _chroma_ /
    _hue_ angle in degrees (CIELAB). $Delta E$ is the color difference between neighboring
    voltage bins in the same row (smallest to largest).],
) <tab:range-palette>
]

#let part-se-reference = section-block[
== Standard error of the stimuli <sec:se-reference>

#grid(columns: (1fr, 1fr), column-gutter: 12.24pt, [
The stimulus maps showed average-referenced voltages, but the SE came from ERP CORE's
averaged ERPs, in ERP CORE's reference @kappenman2021erp: the average of all 33 sites for
N170, and the average of P9 and P10 for P3 and MMN. For MMN, the SE of the difference wave
(deviant minus standard) was also computed as the difference of the two conditions' SEs,
instead of $sqrt("SE"_1^2 + "SE"_2^2)$.

We recomputed the SE from ERP CORE's single trials, after average referencing each trial.
In all 30 stimuli, the trials reproduced the stimulus mean and SE exactly, and the SE that
participants saw reproduced the Task 2 answer key.
], [
#h(1em)@tab:se-reference compares the two SEs: the shown SE was too large for P3, too small for
MMN, and correct for N170. With the correct SE, another region would have had the highest
SNR in 8 of the 30 stimuli.

#figure(
  // Summary of the table with one row per stimulus on the audit site (reports/limitations.md,
  // "Standard error"); numbers from se_reference_check.jl in the UnfoldMakie worktree.
  kind: table,
  tbl(table(
    columns: (auto, 1fr, auto),
    align: (left, right, right),
    inset: (x: 4pt, y: 3.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*ERP pattern*], [*Correct SE / shown SE*], [*Peak region changed*]),
    [N170], [0.99 (0.97--1.00)], [0 of 10 stimuli],
    [P3], [0.68 (0.47--0.74)], [5 of 10 stimuli],
    [MMN], [1.80 (1.55--2.21)], [3 of 10 stimuli],
  )),
  caption: [Correct SE divided by the SE shown in the survey: median over electrodes for each
    stimulus, then median (range) over stimuli. Peak region: the one with the highest SNR.],
) <tab:se-reference>
#v(-8pt)  // the template's space below a figure; here the block ends
])
]

#let part-quality = [
// The chapter heading, labeled sec:quality-checks, comes from chapters below.
#assert(
  nr.quality_n_changed == 0 and not nt.without_hard_any_excludes_zero
    and nfr.task1.n_changed == 0 and nfr.task2.n_changed == 0,
  message: "Sensitivity results changed; update the first sentence of Data quality",
)
Leaving out doubtful data did not change which comparisons with the basic topoplot
were significant, in the ratings or in either task. The doubtful data came from
#nq.n_flagged_word participants, who completed the questionnaire unusually fast or gave the same
rating to every rating item, and from two Task 1 stimuli that participants got wrong more often
than right. One result did change: without the two stimuli, the overall test of visualization
in Task 1 became significant (@sec:sensitivity). None of
these checks was planned in advance, and we added the check for hard stimuli after inspecting
the data. We excluded no participant or trial because of the checks (@tab:quality-summary).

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
        [*Quality check*], [*Criterion for flagging*], [*Flagged cases*], [*Decision*],
      ),

      [Participants who completed the whole questionnaire unusually fast], [Speed index, averaged over all pages, above #nq.speed_cutoff (1 is typical speed) @leiner2019too],
      [#nq.n_speeders of #nq.n_participants participants],
      table.cell(rowspan: 2)[Kept. Ratings and both tasks re-analyzed without these
        #nq.n_flagged participants:
        #if nr.quality_n_changed == 0 [no conclusion changes] else [#nr.quality_n_changed
        of #nr.quality_n_contrasts intervals change] (@sec:sensitivity)],

      [Participants who gave the same rating to every rating item], [Same rating on all #nq.n_rating_items rating items],
      [#nq.n_straight_liners of #nq.n_participants participants],

      [Mistakes we made in scoring Task 1 answers], [Wrong image file recorded for an option, wrong option stored as correct, or answer scored wrongly],
      [#nt.n_key_failures of #nt.n_trials trials], [No action needed],

      [Task 1 stimuli that participants got wrong more often than right], [Correct answers in less than
        50% of trials (guessing level)], [#nt.hard_targets.len() of 30 stimuli (#nt.n_hard_trials of #nt.n_trials trials)],
      [Kept. Exploratory refit without them: #refit-effect (@tab:task1-hard-items)],
    )
  },
  caption: [
    Data quality checks. No participant or trial was excluded because of these checks.
  ],
) <tab:quality-summary>

== Participant-level checks

*Participants who completed the whole questionnaire unusually fast.* #cap(nq.n_speeders_word) participants completed the questionnaire unusually fast, #if nq.speeders_above_chance [but
all of them performed above chance in both tasks] else [and not all of them performed above
chance in both tasks] (Task 1: #nq.speeders_task1_min_number–#nq.speeders_task1_max correct, chance 50%; Task 2:
mean scores #nq.speeders_task2_min–#nq.speeders_task2_max, random clicking
#nq.task2_chance). SoSci Survey's relative speed index (TIME_RSI) @leiner2019too divides, on each
page, the median time of all participants by the participant's own time, caps the value at
3, and averages over all pages of the questionnaire, including both tasks and the ratings; 1 means typical speed. Following Leiner @leiner2019too, we
flagged indices above #nq.speed_cutoff. The flagged participants had indices of
#nq.speed_index_min–#nq.speed_index_max (median of all participants:
#nq.speed_index_median_all). Leiner @leiner2019too warns that speed does
not indicate carelessness when a questionnaire asks for facts or knowledge, because experts
answer faster. The same may hold for our tasks, so we treated the flag only as a hint.

*Participants who gave the same rating to every rating item.* #cap(nq.n_straight_liners_word) participants gave the same rating
to all #nq.n_rating_items rating items: one always chose #nq.straight_liner_values.split(" and ").at(0), the
other always #nq.straight_liner_values.split(" and ").at(1). This pattern is known as straight-lining @leiner2019too.

== Item-level checks <sec:item-checks>

*Mistakes we made in scoring Task 1 answers.* We found #if nt.n_key_failures == 0 [none] else [#nt.n_key_failures]. In
#if nt.n_key_failures == 0 [all] else [all but #nt.n_key_failures of the] #nt.n_trials trials, the
recorded image files, the stored correct option and the score agreed.

*Task 1 stimuli that participants got wrong more often than right.* For two MMN stimuli, participants chose the wrong map more often than the right one,
mainly when the wrong map was an N170 map: #h1.stimulus (#h1.accuracy correct, $n = #h1.n$) and #h2.stimulus (#h2.accuracy correct, $n = #h2.n$). #if nt.n_key_failures == 0 [We found no scoring mistakes that could explain this.] Against an N170 distractor, participants chose the right map in #h1.vs_n170 and #h2.vs_n170 of trials, but in
#h1.vs_p3 and #h2.vs_p3 against a P3 distractor. The same asymmetry appeared, more mildly, for all
MMN stimuli (#nt.mmn_vs_n170 correct against N170 and #nt.mmn_vs_p3 against P3
distractors). Both stimuli have a low voltage range (color
scales of ±1.5 and ±1.7 µV) and a lateral rather than posterior positivity, whereas
several N170 stimuli resemble the MMN target map. Each visualization had
#nt.hard_trials_per_vis_min–#nt.hard_trials_per_vis_max trials with these stimuli.
@sec:sensitivity repeats the Task 1 analysis without them.

== Sensitivity analyses <sec:sensitivity>

*Ratings without the flagged participants.* Without the #nq.n_flagged_word flagged participants, the
subjective-rating contrasts against the basic topoplot changed by at most
#nr.quality_max_shift scale points, and #if nr.quality_n_changed == 0 [none] else [#nr.quality_n_changed] of the
#nr.quality_n_contrasts comparisons became or stopped being significant.

#assert(
  nfr.n_participants == nq.n_participants - nq.n_flagged
    and nfr.task1.n_significant == 0 and nfr.task2.n_significant == 0
    and not nfr.task1.overall_significant and not nfr.task2.overall_significant,
  message: "Refit without flagged participants changed; update the paragraph on both tasks",
)
*Tasks 1 and 2 without the flagged participants.* Without the #nq.n_flagged_word flagged participants,
no comparison with the basic topoplot was significant in either task, as in the primary
analyses. The differences from the basic topoplot changed by at most #nfr.task1.max_shift percentage
points in Task 1 and #nfr.task2.max_shift in Task 2. The overall test of visualization also
remained non-significant (Task 1: #p-eq(nfr.task1.overall_p)\; Task 2: #p-eq(nfr.task2.overall_p)).

#assert(
  float("0" + nt.overall_p_all) >= 0.05 and float("0" + nt.overall_p_without) < 0.05,
  message: "Task 1 refit changed; update the paragraph on the hard stimuli",
)
*Task 1 without the two hard stimuli.* Without the two hard stimuli, still no comparison
with the basic topoplot was significant, although the overall test became significant. This
exploratory refit left out the #nt.n_hard_trials trials in which #h1.stimulus or
#h2.stimulus was the correct map (@tab:task1-hard-items). The overall test of visualization changed from #p-eq(nt.overall_p_all)
to #p-eq(nt.overall_p_without). Because the two stimuli were identified after inspecting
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
        table.cell(colspan: 2, align: center)[*Without hard stimuli*],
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
    Task 1 accuracy difference from the basic topoplot in percentage points, with and
    without the two hard stimuli. Intervals and $p$ values are Dunnett-adjusted.
  ],
) <tab:task1-hard-items>
]

#let part-models = [
== Statistical models <sec:models>

@tab:model-specs lists the models. Every comparison with the basic topoplot used
_emmeans_ @lenth2026emmeans with Dunnett adjustment for the six comparisons. The overall test
of visualization was a likelihood-ratio test against the same model without it. For
accuracy, detection score and hits, estimates average over the random intercepts (a new
participant, stimulus and stimulus–design pair) at the middle trial position and over the three ERP
patterns. For ratings, estimates are expected ratings for a typical participant.

#figure(
  kind: table,
  tbl(table(
    columns: (1.1fr, 1fr, 1.1fr, 1.2fr),
    align: left,
    inset: (x: 4pt, y: 3.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Outcome*], [*Model*], [*Fixed effects*], [*Random intercepts*]),
    [Task~1 accuracy], [Logistic (_lme4_, _glmmTMB_)], [Visualization, pattern, trial position],
    [Participant, correct stimulus, distractor stimulus],
    [Task~2 detection score], [Ordered beta (_glmmTMB_)], [Visualization, pattern, trial position],
    [Participant, stimulus, stimulus–design pair],
    [Exact hit; hit or neighbor hit; hit or runner-up hit], [Logistic (_glmmTMB_)],
    [Visualization, pattern, trial position], [Participant, stimulus, stimulus–design pair],
    [Completion time (log seconds)], [Linear (_lme4_)], [Visualization, trial position],
    [Participant],
    [Ratings (four items)], [Cumulative link (_ordinal_)], [Visualization], [Participant],
    [Center bias (exploratory)], [Quasi-Poisson on clicks per region], [Region score (cubic),
      border region], [Fixed intercept per stimulus × visualization],
  )),
  caption: [Model specifications. Software: R @rcoreteam2026r with _lme4_ @bates2015lme4,
    _glmmTMB_ @brooks2017glmmtmb, _ordinal_ @christensen2026ordinal and _emmeans_
    @lenth2026emmeans.],
) <tab:model-specs>

*Why Task~2 models have an intercept per stimulus–design pair.* Each pair (one stimulus in one
visualization) was seen by about 15 participants. Some pairs were harder than others, so
their answers are not independent. @tab:image-term compares the Task~2 models with and
without an intercept per pair. The intercept improved the fit of every model, and no
overall test of visualization remained significant once it was included.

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
    table.header([*Outcome*], [*AIC without → with*], [*Pair SD*],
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
  caption: [Task~2 models without and with an intercept per stimulus–design pair. Pair SD on the logit
    scale. Overall test: likelihood-ratio test of visualization.],
) <tab:image-term>

*Task~1 needs no intercept per stimulus–design pair.* Adding the same term (correct stimulus ×
visualization) to the Task~1 model did not improve it: AIC #nt.image_term.aic_without →
#nt.image_term.aic_with, pair SD #nt.image_term.image_sd against #nt.image_term.stimulus_sd
for the stimulus, $chi^2 (#nt.image_term.term_df) = #nt.image_term.term_chi$,
$p = #nt.image_term.term_p$. The overall test of visualization changed only from
$chi^2 (#nt.overall_df) = #nt.overall_chi$, #p-eq(nt.overall_p_all) to
$chi^2 (#nt.image_term.overall_df_with) = #nt.image_term.overall_chi_with$,
#p-eq(nt.image_term.overall_p_with). The Task~1 model therefore keeps intercepts for
participant, correct stimulus and distractor only.

#assert(
  not nt.image_term.supported,
  message: "The Task 1 image term is now supported; update Statistical models",
)
]

#let part-task2-robustness = [
// Keeps the two headings with their text (they were left alone at the column end).
#colbreak(weak: true)
== Task~2

=== Robustness <sec:task2-robustness>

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
  caption: [Posterior predictive check of exact hits in Task~2. Blue: median and 95%
    interval of #n2.ppc.n_sim simulated data sets; dots: observed values. A red dot marks a
    value that the model does not reproduce, not a significant difference.],
  // Print PDF, one column (pages/task2.qmd, ggsave_print).
) <fig:ppc>
]

#let part-hit-miss = [
=== Hits, neighbor hits and runner-up hits <sec:hit-miss>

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
]

#let part-rating-items = section-block[
== Rating items <sec:rating-items>

@tab:rating-items gives the four rating items as participants saw them. Each item listed the
seven visualizations in the same order, with the basic topoplot last.
#v(4pt)

#figure(
  kind: table,
  tbl(table(
    columns: (1fr, 2.7fr, auto, auto),
    align: left + top,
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
      correctly. The task was: ‘Click on the region with highest signal-to-noise ratio.’”],
    [1 = very unhelpful … 5 = very helpful],
    [After Task~2],
    [Would use in publication or presentation],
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
) <tab:rating-items>
]

// First section of chapter 7; the open-ended feedback (part-feedback) follows it.
#let part-ratings = [
== Ratings <sec:ratings-checks>

*Proportional odds.* A likelihood-ratio test rejected proportional odds for #nr.po_rejected
of #nr.po_n items ($p$ from #nr.po_p_min to #nr.po_p_max). We therefore report
expected ratings (@fig:rating-estimates) instead of odds ratios. They stay within
#nr.max_raw_model_difference scale points of the raw means.

*Linear mixed model.* A linear mixed model, which does not assume proportional odds, led to
the same conclusion for #nr.lmm_agree of #nr.lmm_n comparisons with the basic topoplot.

#figure(
  image("figures/likert_estimate_figure.pdf", width: 100%),
  caption: [Expected rating of a typical participant for each item, with pointwise 95%
    confidence intervals. For differences from the basic topoplot, see #jref("fig:ratings")
    of the main text.],
  // The print PDF is made for the full page width (pages/subjective.qmd); in one column
  // its text would shrink to half size.
  placement: top,
  scope: "parent",
) <fig:rating-estimates>
]

#let part-feedback = [
== Open-ended feedback <sec:feedback-codebook>

The coding produced #nf.n_units meaning units from #nf.n_participants_coded participants. @tab:codebook lists
the #nf.n_themes themes.

#figure(
  kind: table,
  tbl(table(
    columns: (auto, 1fr),
    align: left,
    inset: (x: 4pt, y: 2.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Theme*], [*Definition*]),
    ..nf.codebook.map(r => (r.Theme, r.Explanation)).flatten(),
  )),
  caption: [Codebook of the open-ended feedback.],
  // Full width: one line per theme, so that both feedback tables fit on one page.
  placement: top,
  scope: "parent",
) <tab:codebook>

Suggestions for changing a design were not coded. @tab:suggestions lists those of
#nf.n_participants_suggestions participants.

#figure(
  kind: table,
  tbl(table(
    columns: (0.8fr, 2.4fr, 0.7fr),
    align: (left, left, right),
    inset: (x: 4pt, y: 2.5pt),
    stroke: 0.4pt + luma(210),
    table.header([*Design*], [*Suggestion*], [*Participants*]),
    ..nf.suggestions.map(r => r.Design).dedup().map(d => {
      let rows = nf.suggestions.filter(r => r.Design == d)
      (table.cell(rowspan: rows.len(), d),
        ..rows.map(r => (r.Suggestion, str(r.n))).flatten())
    }).flatten(),
  )),
  caption: [Changes that participants suggested, by design. One participant can appear in
    several rows.],
) <tab:suggestions>
]

#let part-grid = section-block[
== Task~2 response grid <sec:region-grid>

#grid(columns: (1fr, 1fr), column-gutter: 12.24pt, [
In Task~2, participants clicked one of 64 regions on a grid next to the stimulus.
@fig:grid-labels shows this grid with the region labels used in the data; participants saw it
without labels. The regions have nearly equal area (coefficient of variation of the areas 0.3%). They are cells
of a power diagram, a weighted Voronoi partition, whose seeds lie in rows, mirrored left to
right, with one column of seeds on the midline. Midline electrodes fall inside midline
regions, and the grid is aligned with the electrode montage of the stimuli.

We compared six seed layouts with eight or ten midline seeds (@fig:grid-candidates) on three
criteria: equal area, elongation (aspect ratio) and the distance from each electrode to the
nearest region border. All six had nearly equal areas. The selected layout, with ten midline
seeds, kept the electrodes farthest from region borders (minimum distance 0.031 against at
most 0.014 for the others, in head-template units), and its regions were among the least
elongated (mean aspect ratio 1.27, maximum 1.72).
], [
#figure(
  // Print PDF, one column (pages/hit_miss.qmd, same grid drawing as the center-bias map).
  // Negative padding hides the empty margin inside the PDF.
  pad(y: -6pt, image("figures/task2_region_grid_labels.pdf", width: 75%)),
  gap: 4pt,
  caption: [Final Task~2 grid with the region labels R01 (front) to R64 (back).],
) <fig:grid-labels>
])
#v(4pt)

#figure(
  // Print PDF from the grid generator (UnfoldMakie worktree, uncertainty_project/working/
  // grid/eeg_aligned_power_grid.jl, candidate_comparison_print_figure), copied to
  // figures/print/task2_grid_candidates.pdf.
  image("figures/task2_grid_candidates.pdf", width: 85%),
  caption: [Six candidate grids of 64 regions, with 8 or 10 cells along the midline and
    three row patterns each. All six have nearly equal region areas (coefficient of
    variation 0.3%). Each panel gives the mean and maximum aspect ratio of the regions and
    the minimum distance from an electrode (dots) to a region border, in head-template
    units. The selected layout is marked with a star.],
) <fig:grid-candidates>
]

// Eight chapters in a fixed order (22 Dec 2026; Subjective ratings own chapter 23 Dec, with
// the open-ended feedback since 27 Dec; Design details own chapter 31 Dec). Inside a chapter,
// parts follow the paper.
// A chapter's label, if any, sits on its heading; list it in one of its parts' labels too.
#let chapters = (
  (title: [Review of 2D uncertainty visualization studies], label: none, parts: (
    (labels: ("tab:uncertainty-reporting",), body: part-lit-reporting),
    (labels: ("tab:tools",), body: part-lit-tools),
    (labels: ("tab:lit-criteria", "fig:lit-flow", "fig:lit-tasks", "fig:lit-visualizations",
      "fig:lit-preferences", "tab:lit-glossary"), body: part-lit-evaluations),
  )),
  (title: [Review of juxtaposed and superimposed layouts], label: none, parts: (
    (labels: ("tab:layout-criteria", "fig:lit-layout-flow", "fig:lit-layout"),
      body: part-lit-layout),
    (labels: ("fig:lit-ratings",), body: part-lit-ratings),
  )),
  (title: [Expert interviews], label: none, parts: (
    (labels: ("tab:interview-participants",), body: part-interview-participants),
    (labels: ("tab:interview-guide",), body: part-interview-guide),
    (labels: ("fig:interview-codes",), body: part-interview-codes),
  )),
  // Before the data quality, because the paper cites these tables first (Section 4).
  (title: [Design details], label: none, parts: (
    (labels: ("sec:bivariate-maps", "fig:bivariate-pipeline", "tab:corners-palette",
      "tab:range-palette"),
      body: part-bivariate),
    (labels: ("sec:hop-animation", "tab:hop-implementations"), body: part-hop),
  )),
  (title: [Data quality], label: "sec:quality-checks", parts: (
    (labels: ("sec:quality-checks", "tab:quality-summary", "sec:item-checks",
      "sec:sensitivity", "tab:task1-hard-items"), body: part-quality),
  )),
  (title: [Survey materials], label: none, parts: (
    (labels: ("sec:se-reference", "tab:se-reference"), body: part-se-reference),
    (labels: ("sec:region-grid", "fig:grid-candidates", "fig:grid-labels"), body: part-grid),
    (labels: ("sec:rating-items", "tab:rating-items"), body: part-rating-items),
  )),
  (title: [Analysis of Tasks 1 and 2], label: none, parts: (
    (labels: ("sec:models", "tab:model-specs", "tab:image-term"), body: part-models),
    // One Task 2 section: robustness and hit rates (part-task2-robustness opens it).
    (labels: ("sec:task2-robustness", "fig:ppc", "sec:hit-miss", "tab:hit-rates"),
      body: [#part-task2-robustness #part-hit-miss]),
    (labels: ("sec:time-checks",), body: part-time),
  )),
  (title: [Subjective ratings and open-ended feedback], label: none, parts: (
    // One part, so that the ratings stay first, as in the paper's Results.
    (labels: ("sec:ratings-checks", "fig:rating-estimates", "sec:feedback-codebook",
      "tab:codebook", "tab:suggestions"), body: [#part-ratings #part-feedback]),
  )),
)
#let parts = chapters.map(c => c.parts).flatten()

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
// Order the parts of one chapter by the paper's first citations.
#let order-parts(ps) = if follow-paper {
  let key = -1
  let keyed = ()
  for (i, p) in ps.enumerate() {
    let c = first-citation(p)
    if c != none { key = c }
    keyed.push((sort: key * 1000 + i, part: p))
  }
  keyed.sorted(key: k => k.sort).map(k => k.part)
} else {
  ps
}

#set figure(numbering: n => [S#n])
// The template's empty teaser counts as an image figure; restart at S1.
#counter(figure.where(kind: image)).update(0)

#for (i, c) in chapters.enumerate() {
  if i > 0 { chapter-break }
  let h = if c.label == none { heading(level: 1, c.title) } else [
    #heading(level: 1, c.title) #label(c.label)
  ]
  // Chapter heading above the chapter's floats: a full-width float, queued first. The
  // template already floats the first chapter's heading.
  if i == 0 { h } else { place(top + left, float: true, scope: "parent", h) }
  for p in order-parts(c.parts) { p.body }
}
// The last chapter's floats come before the references.
#place.flush()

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
