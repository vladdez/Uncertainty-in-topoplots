#import "@preview/ieee-vgtc:0.0.4": journal
#import "@preview/wrap-it:0.1.1": wrap-content

// Small map at the start of a Design Space subsection, text flowing around it on the
// right (as in Fernandes et al. 2018). No number, caption or frame. The maps come from
// scripts/compose-design-maps.ps1 (figures/print/design_map_<name>.pdf, 40 pt high).
// Pass the image with its path written out in full, so compile-journal.ps1 copies it.
// The body is the whole subsection. Only its first `n` paragraphs wrap around the map
// (wrap-it cannot reliably split longer content with citations); the rest follows, with
// the first-line indent a paragraph after a block would otherwise lose.
#let design-map(img, body, n: 1) = {
  let kids = if body.has("children") { body.children } else { (body,) }
  let breaks = range(kids.len()).filter(i => kids.at(i).func() == parbreak)
  let cut = if breaks.len() >= n { breaks.at(n - 1) } else { kids.len() }
  wrap-content(box(img, inset: (top: 2pt, bottom: 2pt)), kids.slice(0, cut).join(),
    align: top + left, column-gutter: 6pt)
  if cut < kids.len() {
    context {
      let fli = par.first-line-indent
      let amount = if type(fli) == dictionary { fli.amount } else { fli }
      set par(first-line-indent: (amount: amount, all: true))
      kids.slice(cut).join()
    }
  }
}

// Numbers come from numbers.json, written by the analysis pages when they render
// (write_manuscript_numbers() in scripts/analysis_setup.R); do not type them here.
#let num = json("numbers.json")
#let ns = num.sample
#let nq = num.quality
#let nr = num.subjective
#let nt = num.task1
#let n2 = num.task2
#let nh = num.hit_miss
#let ntm = num.time
#let nf = num.feedback

// References into the supplement: write #sref("tab:rating-items"), never "Table S7".
// scripts/compile-journal.ps1 orders the supplement by the first citation here and writes
// the resulting numbers to supp-numbers.json ("Table S7", "Section 1.3", ...). Each call
// also leaves a <supp-cite> marker that the script reads to get the citation order.
#let supp-numbers = json("supp-numbers.json")
#let sref(key) = [#metadata(key)<supp-cite>#supp-numbers.at(key, default: "S??")]

// TVCG regular-paper target: no more than 12 double-column pages,
// including references.
#show: journal.with(
  // Set review to true when preparing an anonymized submission.
  review: false,
  submission-id: 0000,
  category: "Regular Paper",
  title: [
    The Art of Uncertain Topoplots: Designing and Evaluating Uncertainty
    Visualizations for EEG/ERP Data
  ],
  abstract: [
    Topographic maps (topoplots) are among the most common EEG/ERP visualizations, yet
    scientists rarely show the uncertainties of the estimated voltages. We evaluated how
    uncertainty can be added to a topoplot without hiding the pattern that researchers know
    how to read. Interviews with nine EEG/ERP experts informed a design space, from which we
    selected six uncertainty visualizations: adjacent plots, two bivariate color maps,
    uncertainty markers, a confidence interval map and a hypothetical outcome plot. In an
    online study, #ns.n_participants participants with EEG/ERP experience compared ERP
    patterns, searched for the region with the highest signal-to-noise ratio (SNR), rated
    each design and commented on it. The study showed that, while no design hindered pattern
    comparison, none improved performance in finding the region with the highest SNR.
    Decisions took longer with every uncertainty visualization than with the basic topoplot
    alone. Preferences differed much more than performance: adjacent plots and the confidence
    interval map were preferred, whereas bivariate maps and uncertainty markers were rated
    less helpful for comparison and less appealing. In general, we found evidence in favor of
    juxtaposed over superimposed uncertainty visualizations for topoplots. We conclude with
    recommendations for uncertainty-aware topoplots.
  ],
  authors: (
    (
      name: "Vladimir Mikheev",
      organization: [
        Computational Cognitive Science, Institute for Visualization and Interactive
        Systems (VIS), University of Stuttgart, Stuttgart, Germany
      ],
      orcid: "0000-0002-4738-6655",
    ),
    (
      name: "Daniel Weiskopf",
      organization: [
        Visualization Research Center (VISUS) and Institute for Visualization and
        Interactive Systems (VIS), University of Stuttgart, Stuttgart, Germany
      ],
      orcid: "0000-0003-1174-1026",
    ),
    (
      name: "Benedikt Ehinger",
      organization: [
        Computational Cognitive Science, Institute for Visualization and Interactive
        Systems (VIS), Stuttgart Center for Simulation Science (SC SimTech), University
        of Stuttgart, Stuttgart, Germany
      ],
      orcid: "0000-0002-6276-3332",
    ),
  ),
  // VGTC journal style: free keywords, only the first word of the list capitalized, no
  // final period (the template joins them with commas as written).
  index-terms: (
    "Uncertainty visualization",
    "event-related potentials",
    "electroencephalography",
    "topographic maps",
    "user study",
    "data visualization",
  ),
  teaser: (
    image: image("figures/example_topoplots.pdf", width: 100%),
    caption: [The six uncertainty designs for one example ERP (a single-participant P3).
      (f) represents an animation. Std Error: standard error of the voltage, in µV.],
  ),
  bibliography: bibliography("refs.bib"),
)

= Introduction

Scientific estimates are often accompanied by uncertainty, but representing uncertainty for
spatial and multivariate data is challenging task. For individual estimates and curves,
familiar techniques such as error bars and confidence bands provide relatively direct ways
to communicate uncertainty @wilke2019fundamentals. But in spatial visualizations the
estimated signal and its uncertainty vary across space and need to be shown at the same
time.

EEG/ERP topographic plots are a useful case for studying this problem. EEG measures
electrical potentials at electrodes distributed across the scalp. ERP or event-related
potentials are averaged and time-locked EEG trials. A topographic plot or *topoplot* is a
figure with ERP over a two-dimensional representation of the head, often interpolated. Color
usually represents the sign and magnitude of the estimated voltage, allowing researchers to
inspect the spatial distribution of signals. Topoplots are also one of the most familiar
visualization types in the EEG/ERP community. In our previous survey of 213 M/EEG
researchers, 82% of respondents (175) reported having previously plotted a topoplot, second
only to conventional ERP waveform plots (88%, 187) @mikheev2024art.
// Source: mikheev2024art, Fig. 6 (PDF p. 9), "previously plotted" bars; N = 213.

Conventional topoplots generally show the estimated voltage without an accompanying measure
of its precision. There is no established visual convention for integrating uncertainty into
these maps. Although there are some software solutions for representation of uncertainty in
EEG visualization @gerslova2026diegr.

Showing uncertainty could help researchers distinguish regions with relatively stable
estimates from regions with larger variability and provide a visual impression of the local
signal-to-noise structure. On the other hand, adding another visual variable to an already
familiar spatial representation may hinder the perception of the underlying ERP pattern.
This creates a broader visualization question: #strong[how can uncertainty be added to an
established spatial visualization while preserving the primary signal that users already
know how to read?] This difficulty is reflected by @allen2012data. They reviewed 1,451
figures from six neuroscience journals. Figures of three-variable data showed uncertainty
less often than figures of two-variable data: only 20% of them did. These are 2D plots in
which color or another feature shows a third variable, the same structure as a topoplot.

Before the quantitative evaluation, we conducted qualitative interviews with nine EEG/ERP
experts to understand how topoplots are used in practice, how researchers think about
uncertainty, and what they expect from an uncertainty-aware representation. The interviewed
researchers valued uncertainty representation on topoplots but reported a lack of clear
conventions or guidance for doing so. These findings helped us formulate the research gap,
select the visualization approaches, and design the later experimental tasks.

Building on prior uncertainty-visualization work and our qualitative interviews with EEG/ERP
experts, we created several uncertainty representations and compared them with the
conventional topoplot in a user study. We tested whether showing uncertainty changes
participants' ability to recognize the underlying spatial ERP pattern, how well different
representations support judgments that require combining signal and uncertainty, and how
participants experience and interpret the different designs. The study combines formative
expert interviews, controlled performance evaluation, subjective ratings, and open-ended
qualitative explanations of participants' judgments and decisions.

To our knowledge, this is the first systematic study to compare multiple
uncertainty-visualization strategies for EEG/ERP topoplots in a controlled user study. While
uncertainty has occasionally been represented in EEG visualization, there is no established
practice for integrating it into scalp topographies, and the relative effectiveness of
alternative representations has not been systematically evaluated.

Our contributions are fourfold. First, we report qualitative insights from EEG/ERP experts
on current topoplot practices and the challenges of communicating uncertainty in them.
Second, we created a design pool of uncertainty representations for EEG/ERP topoplots.
Third, we provide empirical evidence of how different plot types affect participants’
ability to interpret the underlying spatial ERP pattern and make judgments that combine
signal and uncertainty. This is complemented by participants’ subjective ratings and
open-ended feedback explaining their preferences and interpretation difficulties. Finally,
we derive practical recommendations for the usage of uncertainty-aware EEG/ERP topoplots.

= Related Work

== Uncertainty Is Often Missing from Scientific Reporting and Visualization

Uncertainty is routinely omitted or incompletely communicated across scientific domains.
Boukhelifa and Duke describe a persistent divide between the recognized importance of
uncertainty in visualization research and its limited adoption in practice
@boukhelifa2009uncertainty. Similarly, Hullman's survey of visualization authors found that,
although authors generally acknowledged the value of communicating uncertainty, direct
uncertainty depiction was routinely omitted @hullman2020why.
#sref("tab:uncertainty-reporting") of the supplementary material summarizes this observation
with evidence from neuroscience, ecosystem science, geospatial mapping, data journalism, and
visualization software.

Limited software support is one practical reason why uncertainty visualizations may remain
uncommon. Although many uncertainty visualization techniques have been proposed, they are
not necessarily available as standard functionality in commonly used visualization systems.
Petek et al. compared five visualization tools across 18 example uncertainty visualizations:
for 13 of these examples, all five tools required users to quantify uncertainty themselves
and implement its visual encoding through custom plotting code, rather than relying on
dedicated uncertainty-visualization functionality (their Table 3) @petek2026general.

This software gap has been reported across multiple visualization ecosystems and application
domains. Kay notes that support for uncertainty visualization in existing
Grammar-of-Graphics implementations remains largely limited to conventional representations
such as error bars, uncertainty bands, and density plots, while many techniques proposed in
visualization research remain difficult to construct @kay2024ggdist. In R, the packages
ggdist and tidybayes make common uncertainty charts, such as intervals and densities, easier
to build @kay2024ggdist @kay2024tidybayes. In geospatial visualization, Koo et al. identify
a lack of uncertainty-visualization tools in standard GIS environments and implement
dedicated uncertainty encodings as an ArcGIS extension @koo2018geovisualizing. Earlier work
in GIS likewise observed that, despite a broad conceptual literature on uncertainty
visualization, implemented tools and pilot projects remained rare @kubicek2011thematic. In
medical visualization, Gillmann et al. further reported that, to their knowledge, no
commercially available uncertainty-aware visualization technique was available in medical
workstations @gillmann2021uncertainty.

== Evaluating Uncertainty Visualizations


Previous studies have evaluated uncertainty visualizations using perceptual tasks,
probability judgments, decision-making tasks, and subjective assessments. For 2D data, we
collected 426 publications from the reference lists of four reviews @hullman2019pursuit
@kinkeldey2014assess @kinkeldey2017evaluating @tennant2025human, from papers citing Hullman
et al. @hullman2019pursuit, from web searches, and from those already cited in this paper
(#sref("fig:lit-flow")). After screening titles and abstracts, we read 75 in full and applied the criteria in
#sref("tab:lit-criteria").
#sref("fig:lit-tasks") summarizes the 25 studies from the 23 eligible publications. Following
Kinkeldey et al. @kinkeldey2014assess, we counted each participant group as one study.
#sref("fig:lit-visualizations") shows task performance and
#sref("fig:lit-preferences") shows how participants rated the visualizations.

_Perceptual studies_ assess how accurately and quickly participants identify areas with high
uncertainty or compare its magnitude across different areas, typically measuring accuracy
and response time @sanyal2009user. Whereas perceptual studies ask _where_ uncertainty is
high, _probability-judgment studies_ ask participants to estimate properties of the depicted
distributions, such as how likely one value is to exceed another, and score these estimates
against the true values @hullman2015hypothetical. Both approaches provide objective
measures, but they test different abilities: reading uncertainty is not the same as using it
to make a decision.

_Decision-making studies_ go beyond interpretation accuracy. Correll et al. @correll2018task
examined whether uncertainty affected participants' choices, whereas Fernandes et al.
@fernandes2018uncertainty measured decision quality through expected payoffs. This
distinction matters because a visualization can change how cautiously people behave without
necessarily improving their decisions. _Subjective assessments_ address another question:
whether a visualization is understandable, useful, or preferred. Studies combining ratings
with behavioral tasks, such as Greis et al. @greis2015investigating, allow these outcomes to
be examined separately.

No single evaluation measure captures all aspects of uncertainty visualization
effectiveness. Reviews by Kinkeldey et al. @kinkeldey2014assess and Hullman et al.
@hullman2019pursuit emphasize the importance of task selection and distinguishing perceptual
performance from decision quality. Accordingly, our study combines two tasks: pattern
comparison, assessing whether users can recognize EEG scalp patterns, and signal-to-noise
integration, assessing whether they can use voltage and standard error together. Subjective
ratings and open-ended feedback complement these performance measures by examining
participants' experiences with each visualization design.
== Uncertainty in EEG/ERP Visualization

In ERP waveforms, uncertainty can be shown, for example, with error bars or shaded bands for
the standard error or a confidence interval @allen2012data @kappenman2021erp
@pernet2011limo, although many published ERP plots omit it @mikheev2024art. EEG scalp maps
can also display statistical results, such as test statistics or significance markers, but
these do not directly show uncertainty in the estimated voltage @pernet2011limo.

Some EEG tools already provide ways to visualize uncertainty. LIMO EEG calculates bootstrap
confidence intervals for individual electrodes and time points, but its published examples
show statistical scalp maps and confidence intervals on selected waveforms separately
@pernet2011limo. The R package `diegr` offers a more direct approach: its `plot_topo_mean()`
function displays three scalp maps showing the lower confidence bound, mean, and upper
confidence bound @gerslova2026diegr.

Although these approaches exist, it remains unclear which uncertainty visualizations work
best for EEG/ERP topoplots. Neither publication systematically evaluates how users interpret
different visualization designs. Our study addresses this gap by comparing ways to display
uncertainty alongside estimated scalp voltage, rather than uncertainty in interpolation or
source localization.


== Research Gap

To our knowledge, no controlled study has compared uncertainty visualizations on topoplots,
and no convention guides the choice. Results from other settings may not transfer
(@tab:setting). Many studies used 1D or discrete 2D data (separate cells, regions, or
symbols) or tested lay people or students. Studies that tested continuous 2D data with
people trained in the field of the data (domain-trained) used geoscience maps
@nadavgreenberg2008uncertainty @viard2011adjacent @senaratne2012usability
@courteille2025best or a medical simulation @ristovski2019uncertainty, not EEG. These
studies did not test bivariate color maps or hypothetical outcome plots. We therefore test
whether each design keeps the voltage pattern readable and helps participants use
uncertainty, and ask which designs they prefer.

#figure(
  {
  set text(size: 8pt)
  set par(justify: false)
  // Coding and quotes: llm-wiki/claim-audits/table-1-setting.md.
  // Papers can appear in more than one data or participant category.
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: left,
    stroke: none,
    inset: (x: 3pt, y: 2.5pt),
    table.hline(),
    table.header([*Data*], [*Lay people*], [*Students*], [*Domain-trained*]),
    table.hline(stroke: 0.5pt),
    [1D],
    [@correll2014error @greis2015investigating @hullman2015hypothetical
      @fernandes2018uncertainty @kale2019hypothetical],
    [@sanyal2009user @gschwandtner2016visual], [–],
    [2D continuous],
    [@kubicek2011thematic @retchless2016guide @gebauer2019uni
      @ristovski2019uncertainty @schneider2022effective @zhao2026evaluating],
    [@sanyal2009user @nadavgreenberg2008uncertainty @viard2011adjacent
      @kubicek2011thematic],
    table.cell(fill: luma(225))[@nadavgreenberg2008uncertainty @viard2011adjacent
      @senaratne2012usability @ristovski2019uncertainty @courteille2025best \ *Our study*],
    [2D discrete], [@correll2018task @srabanti2022comparative @clive2023visual],
    [@evans1997dynamic @maceachren1998reliability
      @blenkinsop200alternative @leitner2000guidelines @edwards2001visualizing
      @maceachren2012semiotics
      @scholz2014uncertainty @islam2024visualizing],
    [@evans1997dynamic @blenkinsop200alternative @aerts2003testing
      @kardos2007assessing @maceachren2012semiotics],
    [3D], [@sterzik2025], [–], [@sterzik2025],
    table.hline(),
  )
  },
  kind: table,
  caption: [Data and participants in 31 publications across data types, including
    all 23 publications in #sref("fig:lit-tasks"). A publication can appear in
    several cells. None tested EEG topoplots.],
  placement: auto,
) <tab:setting>

= Formative Qualitative Study <sec:formative>

At the beginning we conducted a formative qualitative study to understand how EEG/ERP
researchers currently use topoplots, how they conceptualize uncertainty, and which barriers
they encounter when communicating it in spatial EEG representations. The interviews also
served to identify relevant user tasks and requirements for the subsequent visualization
design and quantitative study.

== Experts

We conducted semi-structured interviews with nine experts with experience in EEG/ERP
research or clinical EEG. The sample covered different application contexts, including
fundamental neuroscience, brain-computer interface research, and clinical EEG practice
(#sref("tab:interview-participants") of the supplementary material).

== Interview Guide

We used a semi-structured interview guide consisting of 14 main questions; the complete
guide is provided in the supplementary material. A shortened version containing the main
questions was provided to the experts, while the interviewer used an extended version
containing optional probes.

The interview covered six main topics: the experts' EEG/ERP background and visualization
practices; their understanding and current use of uncertainty; the purposes and audiences
for which they use topoplots; current and potential approaches to showing uncertainty on
topoplots; perceived value and barriers to uncertainty visualization; and requirements for
future topoplot tools.

Questions were deliberately open-ended, and the order and depth of follow-up questions could
vary depending on the expert's responses. The interviewer maintained a neutral stance and
did not suggest that uncertainty should or should not be visualized.

== Procedure and Transcription

The interviews lasted approximately 15--30 minutes and were audio-recorded. The full
interview guide is provided in #sref("tab:interview-guide") of the supplementary material.
At the beginning of each interview, the experts explicitly consented to the recording, to
public sharing of an anonymized transcript for research purposes, and to the use of
anonymized quotations in publications.

Audio recordings were transcribed using Voice AI, the speech-to-text service provided
through the Academic Cloud/GWDG @gwdgVoiceAI. Transcripts were anonymized before analysis.

== Analysis and Implications for the Visualization Design

The interviews were analyzed using a structured qualitative content-analysis approach.
Responses were first organized according to the interview questions and then compared across
experts to identify recurring practices, concerns, and requirements.
#sref("fig:interview-codes") of the supplementary material shows the codes that at least
three of the nine experts mentioned.

The experts saw value in communicating uncertainty, but rarely visualized spread-related
uncertainty directly on topoplots. They reported ambiguity about how to represent it,
limited support in the software they used, and a lack of clear conventions or guidance.
Together with the individual implementations described in the related work, these findings
motivate evaluating alternative representations and developing practical guidance for
communicating uncertainty spatially.

The experts' accounts referred both to variability or precision, such as standard deviation
or standard error, and to statistical evidence or signal reliability, such as
signal-to-noise ratios, test statistics, or significance values. These quantities answer
different questions: significance does not directly describe the precision of a voltage
estimate. We focused the subsequent study on representing standard error alongside estimated
voltage.

The two tasks of the quantitative study follow the most common uses of topoplots
(#sref("fig:interview-codes")). Seven of the nine interviewed experts used topoplots as sanity
checks against known spatial patterns, and three to compare conditions. Task 1 (pattern
comparison) therefore asks participants to recognize an ERP pattern. Four experts used
topoplots to localize brain activity, and five said that showing uncertainty would show how
robust a result is. Task 2 (uncertainty integration) therefore asks participants to find the
region where the signal is most reliable.

The experts also proposed possible uncertainty representations. For example, R1 suggested
showing three topoplots representing an uncertainty interval together with the estimate.
This suggestion helped motivate the inclusion of the confidence interval map, a design with
precedent in EEG visualization. We combined these interview-derived requirements with
existing visualization approaches to construct the design pool evaluated in the subsequent
study.

= Design Space of Uncertainty Visualizations <sec:design>

To locate the highest signal-to-noise ratio, readers must judge voltage and uncertainty
together. Yet adding uncertainty to a topoplot can make the voltage pattern harder to
recognize. We tested six designs that distribute this information across maps, within one
map, or across animation frames @maceachren1992visualizing @kinkeldey2014assess.

_Juxtaposed_ displays show estimated voltage and its uncertainty on separate maps. This
leaves the voltage map unchanged, but readers must match locations across maps. We paired
the voltage map with either a map of the standard error (SE) or two maps showing the lower
and upper bounds of the confidence interval (CI).

_Superimposed_ displays encode voltage and uncertainty at the same location on a single map.
Readers no longer need to match locations, but the visual cues for voltage and uncertainty
may interfere with each other. Two designs encoded both quantities in color. A third used
color for voltage and marker size for SE.

Earlier studies that compared the two layouts on the same kind of data found no general
winner
(#sref("tab:layout-criteria") and #sref("fig:lit-layout")). Juxtaposed maps were more often
significantly better for reading the value or the uncertainty alone. For tasks that needed
both, only three uncertainty studies found a significant difference, two of them in favor of
superimposed maps. In the uncertainty studies, all significant rating differences favored
juxtaposed maps
(#sref("fig:lit-ratings")).

The sixth design, a hypothetical outcome plot (HOP), animates a sequence of possible voltage
maps. Readers judge uncertainty at each location by how much the voltage varies from frame
to frame.

A basic topoplot showing voltage alone served as the baseline for all six designs. Across
all seven conditions, we used binned color scales. Wherever possible, we mapped voltage to
10 colors from the diverging red--blue _RdBu_ scheme. The basic topoplot used 10 colors from
_RdYlBu_. Both bivariate designs used a $5 times 5$ grid: five bins each for voltage and SE,
25 colors in all. We binned the colors because binning can improve accuracy for value lookup
and for finding the highest point in 2D scalar fields @padilla2017binning.

== Basic topoplot

#design-map(image("figures/design_map_basic.pdf"))[
The basic topoplot shows only the estimated EEG/ERP voltage. A diverging color scale shows
both the sign and the size of the signal. The map shows no standard error (SE).

In our study, the basic topoplot was the baseline.
]

== Adjacent plots

#design-map(image("figures/design_map_adjacent.pdf"))[
Adjacent plots show the signal and its SE as two spatially aligned topoplots side by side.
The signal map uses a diverging color scale, because voltage can be negative or positive.
The SE map uses a sequential color scale, because SE is never negative. Each map is easy to
read on its own. But viewers must match the same regions across the two maps. Such displays
are also called juxtaposed maps or map pairs @maceachren1992visualizing @brodlie2012review.

In our study, the voltage and SE maps stood side by side, each with its own color bar
(Figure~1a). The voltage map was on the left. The SE map was on the right, in the _viridis_
color scale. The design was inspired by the EEGVIS toolbox @ehinger2018eegvis.
]

== Bivariate corners

#design-map(image("figures/design_map_corners.pdf"))[
Bivariate color maps show two variables in one map, but readers have long found them hard to
read. A two-dimensional color legend links each color to a pair of values
@strode2019operationalizing. The U.S. Census Bureau used such maps for the 1970 Census
@meyer1975census. Their colors were hard to tell apart and to match to the legend
@strode2019operationalizing. Early studies found that readers made more errors reading
values at specific locations than with two separate maps. They also had more difficulty
judging correlations between the variables @wainer1980colormaps @olson1981spectrally.

The corners model of Strode et al. makes extreme combinations of two variables stand out,
but its colors are hard to tell apart @strode2019operationalizing. Each corner of the legend
has its own hue, and middle values fade. The model suits analyses that focus on such
extremes. Strode et al. give two warnings. First, readers may need to check the legend more
often. Second, the authors could not build a $4 times 4$ palette with clearly distinct
colors. They used a $3 times 3$ grid instead.

In our study, the corners model fit our tasks, which focused on extreme combinations of
voltage and SE. Viewers had to find and compare regions with strong positive or negative
voltage and low or high SE. We adapted the model to a continuous topoplot of signed voltage
and SE. This bivariate topoplot is our own design.

We chose the TeulingFig3 four-corner palette @teuling2011bivariate because Bernard et al.
rated it highly for such tasks @bernard2015colormaps. It was in their top category for
elementary localization and identification (ER1), equal visual importance (ER2), and
elementary comparison (ER3). This rating holds on black backgrounds. On white backgrounds,
they did not rate it as suitable for ER1 and ER3. Our stimuli used a white background, as
most EEG publications do. We expect the background to matter little. Inside a filled
topoplot, most colors border other colors. The background touches only the rim of the head.
Our $5 times 5$ grid makes the colors harder to tell apart than a $3 times 3$ grid. We also
adjusted the palette so that neighboring colors differ more. Strode et al. warn that
blue--violet mixtures are hard to tell apart @strode2019operationalizing. Hatched legend
cells mark combinations that do not occur in the map (Figure~1b).
]

== Bivariate range

#design-map(image("figures/design_map_range.pdf"), n: 2)[
The range model of Strode et al. shows how one variable varies within the levels of another
@strode2019operationalizing. MacEachren proposed a similar idea for uncertainty: hue shows
the data, and saturation shows the uncertainty @maceachren1992visualizing.

In our study, SE faded the voltage colors while keeping their hue about the same, so the
spatial pattern stayed readable. Voltage set the hue, from cool (negative) to warm
(positive), as in a usual EEG/ERP topoplot. SE set the lightness and chroma: the higher the
SE, the lighter and paler the color, as in Correll et al.'s Value-Suppressing Uncertainty
Palettes @correll2018task. Viewers can thus see how SE varies within positive and negative
regions. Like the corners design, this adaptation of the range model to a continuous
topoplot is our own design. Hatched legend cells again mark combinations that do not occur
in the map (Figure~1c).
]

== Uncertainty markers

#design-map(image("figures/design_map_markers.pdf"))[
Uncertainty markers add a second visual channel to the topoplot: color shows the signal, and
marker size shows SE. The markers are drawn on top of the voltage topoplot. Larger markers
mean higher SE. Besides size, marker color or opacity can also encode uncertainty
independently of the data @maceachren1992visualizing @brodlie2012review.

In our study, each electrode had an open black ring. The ring diameter grew linearly from
the smallest to the largest SE of each map. A legend gave the SE for five ring sizes
(Figure~1d). We included this design to test how an added size channel affects reading the
voltage pattern and its uncertainty.
]

== Confidence interval map (CI map)

#design-map(image("figures/design_map_ci.pdf"))[
A confidence interval (CI) map shows uncertainty as a range of plausible voltages, using
three topoplots: the estimate and the lower and upper bounds of its confidence interval. The
distance between the bounds depends on the SE and the chosen confidence level; for a 95%
interval, they lie about 1.96 SE below and above the estimate. The SE itself is not drawn,
so viewers must infer it from how much the color at a given location changes between the
maps: the larger the change, the higher the uncertainty.

Few studies of 2D data have tested interval displays, and none of these displays was
consistently better than other uncertainty visualizations (#sref("fig:lit-visualizations")).
Interval heatmaps, tested in one study about earthquake forecasts, show the lower and the
upper bound as two separate maps. For reading the uncertainty, they were worse than adjacent
maps @schneider2022effective. Interval rings, tested in two studies, show the lower bound,
the estimate and the upper bound in one symbol. For reading the uncertainty, they were
better than adjacent maps @ristovski2019uncertainty and worse than a map that shows
uncertainty by lightness @gebauer2019uni.

In neuroscience, CI maps are rare, and we found no study that tested them with users. For
EEG, the R package `diegr` shows maps of the mean and of its lower and upper confidence
bounds side by side @gerslova2026diegr. For fMRI, Engel and Burton proposed a similar
display: a thresholded activation map with maps of the lower and upper confidence bounds
@engel2013confidence. They tested two other designs with students, but left this one
untested.

In our study, the bounds were the mean minus one SE and the mean plus one SE. This is a 68%
confidence interval. The three maps formed a triangle: the mean on top, the two bounds below
(Figure~1e). All three maps shared one color scale.
]

== Hypothetical outcome plot (HOP)

#design-map(image("figures/design_map_hop.pdf"))[
A hypothetical outcome plot (HOP) shows uncertainty as an animated sequence of plausible
outcomes, each drawn at random from the distribution given by the estimate and its SE
@hullman2015hypothetical. In a topoplot, the animation can look like voltage changing over
time, but the order of the outcomes carries no meaning. Viewers infer the uncertainty from
how much the color at a given location varies across outcomes: stable regions have a low SE,
and flickering regions a high SE.

The benefit of HOPs depends on the task, and the evidence is stronger for one-dimensional
data than for maps. With one-dimensional data, HOPs made it easier than error bars to judge
the order of two or three uncertain quantities @hullman2015hypothetical and to tell trends
apart @kale2019hypothetical, but harder to read the mean of a high-variance distribution
@hullman2015hypothetical. For maps, a systematic review found little evidence that animated
displays work better than static ones @kinkeldey2014assess. In two later studies, HOPs were
the best design for some tasks: locating a region whose values vary together
@zhao2026evaluating and estimating the mean of a region @srabanti2022comparative. For
reading probabilities, an interactive map was better @srabanti2022comparative.

In our study, we adapted HOPs to topoplots. Our HOP showed 10 outcomes. In each, the voltage
at every electrode was drawn independently from a normal distribution with the estimated
mean and SE. The animation crossfaded from one outcome to the next. Each frame mixed the
voltages of two consecutive outcomes, with a smooth (sine) easing. A transition took 10
frames at 12 frames per second, about 0.8 s, and the animation did not pause on an outcome.
All frames shared one color scale. Figure~1f and the map in this section show corrected
outcomes instead, resampled from the single trials (@sec:limitations).
]

= Quantitative User Study

Following Lam et al.'s evaluation framework @lam2012seven, the formative interviews
(@sec:formative) addressed environments and work practices, and this study addressed user
performance and user experience. Following design-study guidance @sedlmair2012design, we
consulted experts before fixing the designs (PF-1), compared six alternatives instead of
committing to one (PF-20), kept the conventional topoplot as the baseline (PF-15), and did
not treat preference alone as evidence of effectiveness (PF-26).

== Research Questions

The quantitative study addressed three research questions:

#emph[RQ1. Pattern comparison:] To what extent do uncertainty visualizations preserve the
ability to recognize the underlying spatial pattern in an EEG/ERP topoplot?

#emph[RQ2. Uncertainty integration:] How well can users integrate the estimated signal and
its uncertainty to identify spatial regions with a high signal-to-noise ratio, and how does
performance depend on the visualization technique?

#emph[RQ3. Subjective evaluation:] How do users subjectively evaluate the different
approaches to visualizing uncertainty in EEG/ERP topoplots?

== Participants

We recruited participants with experience in EEG/ERP research or analysis. The study
targeted researchers and students familiar with EEG/ERP data and topographic visualizations.
Participation was voluntary.

#assert(
  ns.n_participants == nq.n_participants and ns.n_participants == nr.n_participants
    and ns.n_participants == nt.n_participants and ns.n_participants == n2.n_participants
    and ns.n_participants == nh.n_participants and ns.n_participants == ntm.n_participants
    and ns.n_participants == nf.n_participants_total,
  message: "numbers.json sections come from different samples; re-render the pages",
)
#assert(ns.n_country_missing == 0, message: "Some country answers are missing; update the Participants text")

#assert(
  ns.n_started_after_launch == ns.n_participants + ns.n_incomplete_after_launch,
  message: "Started, included and incomplete records do not add up; re-render pages/sample.qmd",
)

The survey was open from #ns.launch_date to #ns.close_date. Earlier records were test runs
and were excluded. Of the #ns.n_started_after_launch records started in this period,
#ns.n_participants reached the last questionnaire page and were included in the analysis.
Country-of-work percentages were calculated from #ns.n_country_valid valid responses:
#ns.n_country_refused_word participants selected "Prefer not to say," and
#ns.n_country_occupation_word entered occupations rather than countries. @fig:sample shows the participants' experience, research fields, countries of work, and software.

// Print version from pages/sample.qmd (export_artifacts: true), full journal width.
#figure(
  image("figures/participant_characteristics_icons_compact.pdf", width: 100%),
  caption: [Participants (N = #ns.n_participants). (a) Self-assessed visualization experience
    and research field. (b) Country of work, as a share of the #ns.n_country_valid valid
    answers; flags show the country of work, not nationality. (c) Software used; several
    answers were allowed, and an asterisk marks the answer "My own code in ...".],
  placement: top,
  scope: "parent",
) <fig:sample>

We screened for careless responding with two checks that were not planned in advance:
unusually fast completion (relative speed index above #nq.speed_cutoff @leiner2019too;
#nq.n_speeders_word participants) and the same rating on all #nq.n_rating_items rating items
(#nq.n_straight_liners_word participants). We kept all participants and repeated the rating
analyses without the #nq.n_flagged_word flagged ones; #if nr.quality_n_changed == 0 [no
conclusion changed] else [#nr.quality_n_changed of #nr.quality_n_contrasts comparisons
changed] (#sref("sec:quality-checks") and #sref("tab:quality-summary") of the supplementary
material).

== Stimuli

We used three characteristic ERP topographic patterns: mismatch negativity (MMN), P3, and
N170 @kappenman2021erp. For each pattern, we prepared a pool of ten pattern variations, from
which individual stimuli were selected during the experiment. Some single-participant MMN
and N170 variations look alike, which made a few Task 1 items hard (#sref("sec:item-checks")
and #sref("tab:task1-hard-items") of the supplementary material).

The patterns were displayed using seven visualization conditions: a basic topoplot and six
uncertainty visualizations selected from the design pool described above. Each visualization
technique was combined with each of the three ERP patterns, forming a $7 times 3$
within-participant design.

All visualization types were implemented in Julia using Makie @danisch2021makie. We used
this implementation to render the static plots and the HOP animations presented as stimuli
in the online survey. #sref("tab:hop-implementations") of the supplementary material
compares our HOP animation with earlier ones.

Each stimulus had its own color scale, fitted to its data. This showed each pattern at full
contrast. The voltage scale was symmetric around zero. A diverging color map shows the sign
of a voltage by its hue: red for positive, blue for negative, and a neutral color for zero.
This works only if zero lies at the center of the map @kovesi2015good. A symmetric scale
follows the advice for diverging data @wilke2019fundamentals and is the default in EEGLAB's
topoplot @delorme2004eeglab. The limits of our voltage scale were ± the larger absolute
value of the 1st and 99th percentiles of the electrode voltages. Percentiles instead of the
maximum kept a single extreme electrode from compressing the scale. The SE scale ran from
the smallest to the largest SE of the stimulus, again for full contrast.
#sref("tab:se-reference") of the supplementary material checks this SE against ERP CORE's
single trials. In Task 1, the target and the two alternatives therefore had different
scales. The task asked only about the shape of the pattern, so the scales did not need to
match.

== Tasks

=== Task 1: Pattern comparison

Task 1 tested whether adding uncertainty information interfered with recognition of the
underlying spatial pattern. In each trial, participants saw a target ERP pattern and two
alternative topoplots and selected the alternative that matched the target most closely. One
alternative belonged to the same ERP-pattern class as the target, whereas the other was
drawn from one of the two remaining classes.

Each visualization technique was shown once with MMN, P3, and N170, resulting in 21 trials.
Each trial was shown on a separate page, and trial order was randomized for each
participant. For each trial, the correct and distractor pattern variations were sampled from
their respective stimulus pools. The distractor class was randomly selected from the two
non-target classes. The position of the correct response alternated between the first and
second alternative across the predefined trials.

=== Task 2: Uncertainty integration

Task 2 tested whether participants could combine information about the estimated voltage and
its uncertainty to identify a relevant spatial region. On each trial, participants saw one
topographic visualization and were asked to select the region with the highest
signal-to-noise ratio (SNR), defined in the study as

$ "SNR" = abs("Voltage" / "Standard Error"). $

Responses were collected using a separate 64-region selectable scalp layout displayed next
to the stimulus. We constructed this layout as a fixed SVG representation of the scalp
divided into 64 individually selectable polygonal regions, labeled internally from R01 to
R64. The regions have nearly equal area, are mirrored left to right, and are aligned with
the electrode montage; the same layout was used for every trial. #sref("sec:region-grid")
and #sref("fig:grid-candidates") of the supplementary material show how the layout was
chosen. Participants selected one region by clicking directly on the corresponding polygon.

As in Task 1, the complete design contained each combination of the seven visualization
techniques and three ERP patterns, giving 21 trials, each presented on a separate page. For
each ERP pattern, seven distinct variations were randomly selected from its pool and
assigned across the seven visualization techniques. Trial order was randomized for each
participant. The interfaces for both tasks are shown in @fig:task-examples.

// The *_panel.pdf files (figures/print) are figures/screenshots/example_task*_cropped.pdf
// without the instruction text (cut with pdfcrop --bbox, 30 Nov 2026); the instructions
// are in the panel titles. example_task2_panel.pdf was changed by hand on 4 Dec 2026, and
// re-cutting it from the survey screenshot undoes these changes: a mouse pointer is drawn
// on the selected (grey) region (vector arrow, about 7 pt tall); the grid was moved left so
// it is 4 pt from the colour bar label instead of 13 pt (now 140.50 x 64.85 pt); and the
// grid lines are thicker (region borders 0.16 -> about 0.4 pt in the paper, head outline
// about 0.6 pt), because hairlines looked jagged on screen and are too thin for print.
// Column widths follow the panels' width/height ratios (153.7/91.7 = 1.676 and
// 140.50/64.85 = 2.167), so both panels are equally tall and (b) leaves no white space
// under it (4 Dec 2026). Update them if a panel's size changes.
#figure(
  grid(
    columns: (1.676fr, 2.167fr),
    gutter: 10pt,
    [
      #align(center)[#set par(justify: false)
        (a) Task~1: Pattern comparison \
        "Which of these two plots shows the same dominant neural generator as the target
        example?"]
      #image("figures/example_task1_panel.pdf", width: 100%)
    ],
    [
      #align(center)[#set par(justify: false)
        (b) Task~2: Uncertainty integration \
        "Click on the region with highest signal-to-noise ratio. SNR = abs(Voltage /
        Standard Error). You can select 1 region. Multiple regions with highest score are
        possible."]
      #image("figures/example_task2_panel.pdf", width: 100%)
    ],
  ),
  caption: [Examples of the two objective tasks: (a) selecting the topoplot that shows the same dominant neural generator as the target, and (b) integrating voltage and standard error information while selecting a region on the 64-region grid.],
  placement: top,
  scope: "parent",
) <fig:task-examples>

=== Task 3: Subjective evaluation

Participants rated each of the seven visualization techniques on four 5-point items:
_helpful for Task~1_, _helpful for Task~2_, _would use in publication or talk_, and
_aesthetically appealing_. The two helpfulness items asked how helpful each visualization
had been for completing that task correctly. The Task~1 item was asked directly after
Task~1; the other three were asked after Task~2. Within each item the visualizations were
listed in the same order for all participants, with the basic topoplot last.
#sref("tab:rating-items") of the supplementary material gives each question word for word,
with its response scale.

== Procedure

The study was conducted online. The first page told participants that participation was
voluntary and that they could withdraw at any time without giving reasons. Responses were
anonymous and stored on servers in Germany, and the data would be shared publicly. Because
responses could not be linked to a person, they could not be deleted after submission.
Participants confirmed that they had read the privacy policy and agreed to participate. They
then answered background questions concerning their experience with EEG/ERP analysis.

Participants then received an explanation of the visualization techniques, completed Task 1
(pattern comparison), and rated how helpful each visualization had been for it. They next
received instructions for Task 2 (uncertainty integration), completed its randomized trials,
and gave the remaining three ratings of Task 3.

At the end, participants were asked to leave feedback about each plot type. The task was:
"Do you have any comments about the visualisations shown below? For example, please explain why you liked or disliked a particular visualisation, or why you found it helpful or unhelpful."

== Measures

@tab:measures defines the outcome measures.

#figure(
  {
  set text(size: 8pt)
  set par(justify: false)
  table(
    columns: (auto, auto, 1fr),
    align: left,
    stroke: none,
    inset: (x: 3pt, y: 2pt),
    table.hline(),
    table.header([*Measure*], [*Task*], [*Definition*]),
    table.hline(stroke: 0.5pt),
    [Accuracy], [1], [Correct when the selected alternative showed the same ERP pattern as the target],
    [Detection score], [2], [SNR of the selected region, rescaled within each stimulus from 0 (weakest region) to 1 (strongest region)],
    [Exact hit], [2], [The selected region is the peak region],
    [Neighbor hit], [2], [The selected region shares a border with the peak region],
    [Runner-up hit], [2], [The selected region is one of the four next-strongest; it can also be a neighbor],
    [Completion time], [1, 2], [Time spent on each trial page; pages over 3 minutes excluded (#sref("sec:time-checks") of the supplementary material)],
    [Rating], [3], [Answer to one of the four 5-point items],
    [Feedback entry], [--], [Median evaluation intensity of the coded meaning units (@sec:content-analysis) for one participant, visualization and theme],
    table.hline(),
  )
  },
  kind: table,
  caption: [Outcome measures.],
  placement: auto,
) <tab:measures>

== Statistical Analysis

We analyzed each outcome with a mixed-effects model. Visualization type was the predictor of
interest. The models of accuracy, detection score and hits also included the ERP pattern and
the trial position. Every model had a random intercept for each participant. The Task 1
model added random intercepts for the target and the distractor stimulus. The Task 2 models
added random intercepts for the stimulus and for each image, that is, a stimulus shown with
one visualization. About 15 participants saw each image, so their answers are not
independent.

Accuracy and the hit outcomes used logistic models. The detection score used an ordered beta
model, which allows scores of exactly 0 and 1. Completion time used a linear model of log
time with trial position, so we report ratios of geometric means. Ratings used cumulative
link models.

We tested visualization type with a likelihood-ratio test against the same model without it.
We then compared each visualization with the basic topoplot and adjusted for the six
comparisons (Dunnett). When the overall test was not significant, we treat single
comparisons as exploratory. Accuracy, scores and hit rates are averaged over participants,
stimuli and images. Ratings are expected values for a typical participant on the 1--5 scale.

The center-bias analysis was exploratory. A quasi-Poisson model of the clicks per region,
with one intercept per stimulus and visualization, asked whether regions on the edge of the
head were chosen less often than their score predicts.

#sref("sec:models") and #sref("tab:model-specs") of the supplementary material list the models. #sref("tab:image-term") shows why
the Task~2 models need the intercept per image and the Task~1 model does not. All analyses
were run in R @rcoreteam2026r with lme4 @bates2015lme4, glmmTMB @brooks2017glmmtmb, ordinal
@christensen2026ordinal and emmeans @lenth2026emmeans.

== Open-ended Feedback Content Analysis <sec:content-analysis>

Responses to the open-ended feedback question were coded with large language model
assistance (GPT-5.6 Sol @openai2026gpt56sol and Claude Opus 5.5 @anthropic2026opus55),
following one fixed prompt with coding rules and a codebook, archived with the study
materials. The models divided responses into evaluative meaning units, retaining
participants' wording. Each unit was assigned to the visualization it evaluated (or to each
of several visualizations, if it evaluated them together), one primary theme from the
codebook, and an evaluation intensity from -2 (strongly negative) to +2 (strongly positive).
For example, the meaning unit "couldn't distinguish colors mapping from legend to scalp" was
assigned to "Bivariate corners", coded under "Legend/color mapping", and given an evaluation
intensity of -2. Missing, blank, and non-substantive responses were excluded. All codes were
then checked for compliance with the coding rules, and units that violated a rule were
recoded (#nf.n_recoded of #nf.n_units). The codebook is given in
#sref("sec:feedback-codebook") and #sref("tab:codebook") of the supplementary material.

= Results

// Every number below comes from numbers.json (written by the analysis pages). The
// asserts stop the build when new data would make a sentence wrong.
#assert(
  nt.comparison.all(c => c.p_all.starts-with("1") or float("0" + c.p_all) >= 0.05),
  message: "A Task~1 contrast with Basic is now below .05; update Task Performance",
)
#assert(
  not n2.overall_significant and n2.n_contrasts_significant == 0,
  message: "A Task~2 detection-score test is now significant; update Task Performance",
)
#assert(
  not (nh.overall_hit.significant or nh.overall_neighbour.significant
    or nh.overall_runner.significant),
  message: "A hit-or-miss overall test is now significant; update Task Performance",
)
// Since N = 153 (1 Dec 2026) no adjusted hit-or-miss contrast with the basic topoplot is
// clear (adjacent plots, exact hit: p = .06, was .032 with N = 150).
#assert(
  nh.clear_contrasts.len() == 0,
  message: "A hit-or-miss contrast with the basic topoplot is now clear; update Task Performance",
)
#assert(
  not nt.overall_p_all.starts-with("<") and float("0" + nt.overall_p_all) >= 0.05,
  message: "The Task 1 overall test is now significant; update Task Performance",
)
#assert(
  n2.two_part.overall.all(r => not r.p.starts-with("<") and float("0" + r.p) >= 0.05)
    and n2.scale_free_n_significant == 0,
  message: "Task 2 robustness checks now disagree; update Task Performance",
)
#assert(
  ntm.sensitivity_n_changed == 1,
  message: "The number of time comparisons that depend on the outlier rule changed; update Completion Time",
)
#let nc = nh.centre
#assert(
  int(nc.peak_border_stimuli) * 2 > int(nc.n_stimuli),
  message: "Most peaks no longer lie on the border; update Abstract and Limitations",
)
#assert(
  nc.ratio_below_one and nc.all_vistypes_below_one,
  message: "The center bias no longer holds for all visualizations; update Center Bias",
)
#assert(
  ntm.task1.all_slower and ntm.task2.all_slower and ntm.task1.slowest == "Bivariate corners"
    and ntm.task2.slowest == "Bivariate corners",
  message: "Completion-time results changed; update Completion Time",
)
#let rating-set(item, higher) = nr.items.at(item).clear.filter(c => c.higher == higher).map(c => c.vistype).sorted()
#let rating(item, vis) = nr.items.at(item).clear.find(c => c.vistype == vis).difference
#assert(
  rating-set("A302", true).len() == 6 and nr.items.A302.n_lower == 0
    and rating-set("A301", false) == ("Bivariate corners", "Bivariate range", "Uncertainty markers")
    and nr.items.A301.n_higher == 0
    and rating-set("A303", true) == ("Adjacent plots", "CI map")
    and nr.items.A303.n_lower == 0
    and rating-set("A304", true) == ("Adjacent plots", "HOP")
    and rating-set("A304", false) == ("Bivariate corners", "Bivariate range", "Uncertainty markers"),
  message: "Rating contrasts changed; update Subjective Evaluation",
)
#let fdir(vis) = nf.direction.find(r => r.vistype == vis)
#let fcell(key) = nf.cells.at(key)
#assert(
  fdir("Adjacent plots").direction == "mostly positive"
    and fdir("CI map").direction == "mostly positive"
    and fdir("Uncertainty markers").direction == "mixed"
    and fdir("HOP").direction == "mixed"
    and fdir("Bivariate corners").direction == "mostly negative"
    and fcell("Interpretability | Bivariate corners").positive == 0
    and fcell("Interpretability | Adjacent plots").positive == fcell("Interpretability | Adjacent plots").n
    and fcell("Interpretability | HOP").negative > 0
    and fcell("Interpretability | HOP").at_plus2 > 0,
  message: "Feedback directions or cells changed; update Open-ended Feedback",
)

== Task Performance

The seven visualizations performed similarly in both tasks (@fig:performance).

In Task~1, the overall test of visualization type was not significant ($chi^2
(#nt.overall_df) =
#nt.overall_chi$, _p_~=~#nt.overall_p_all). No comparison with the basic topoplot was
significant.

In Task~2, the overall test on the detection score was not significant ($chi^2
(#n2.overall_df) = #n2.overall_chi$, _p_~=~#n2.overall_p), and no comparison with the basic
topoplot was. Expected scores ranged from #n2.score_lowest for
#lower(n2.score_lowest_vistype) to
#n2.score_highest for #lower(n2.score_highest_vistype)\; the basic topoplot reached #n2.score_basic. A two-part model of exact peaks and misses and the rank of the chosen region led to the same conclusion (#sref("sec:task2-robustness") of the supplementary material).

Exact hits were rare for every visualization (#nh.hit_min to #nh.hit_max), although far
above chance (#nh.hit_chance). The overall test was not significant ($chi^2
(#nh.overall_hit.df) =
#nh.overall_hit.chi$, _p_~=~#nh.overall_hit.p). Counting neighbor hits or runner-up hits did
not change this (_p_~=~#nh.overall_neighbour.p and _p_~=~#nh.overall_runner.p). No
comparison with the basic topoplot was significant. The stimulus mattered more than the
visualization: hit rates ranged from
#nh.stimulus_hit_min to #nh.stimulus_hit_max across stimuli. #sref("tab:hit-rates") of the supplementary
material gives the rates per visualization.

#figure(
  // Two PDFs at their own widths (504 pt with the gap): (a) also holds the visualization
  // names of both panels, so the data areas and x axes have the same scale.
  grid(
    columns: (279fr, 213fr),
    column-gutter: 12pt,
    image("figures/comparison_accuracy_contrast_panel.pdf", width: 100%),
    image("figures/detection_score_contrast_panel.pdf", width: 100%),
  ),
  caption: [Difference from the basic topoplot in accuracy (a, Task~1) and in expected
    detection score (b, Task~2), in percentage points, averaged over participants and
    stimuli. Bars: Dunnett-adjusted 95% confidence intervals for the six comparisons.
    Dashed line: no difference. Intervals that cross it are not significant.],
  placement: top,
  scope: "parent",
) <fig:performance>

== Completion Time

Every uncertainty visualization took longer than the basic topoplot (@fig:time). The basic
topoplot took #ntm.task1.basic_time s per trial in Task~1 and #ntm.task2.basic_time s in
Task~2 . The other visualizations took #ntm.task1.longer_min to #ntm.task1.longer_max longer
in Task~1
 and #ntm.task2.longer_min to #ntm.task2.longer_max longer in Task~2. Bivariate corners was
the slowest in both tasks (#sym.times#ntm.task1.slowest_ratio and
#sym.times#ntm.task2.slowest_ratio). Only one comparison depended on the outlier rule (#sref("sec:time-checks") of the supplementary material).

// Layout before number order (you, 15 Dec 2026): defined before its text, this figure fits on
// the page of the Center Bias section. It is then Figure 5 and completion time Figure 6,
// although the text cites completion time first. Defined later, it shares a page with the
// completion-time and ratings figures, has too little room there and is cut off.
#figure(
  // Fixed size (the PDF's own, 246 x 169 pt): with an automatic height Typst shrinks the
  // frame to the space left in the column and cuts off the top and bottom of the head.
  image("figures/centre_bias_head_map.pdf", width: 246pt, height: 169pt),
  caption: [Clicks on each region relative to what its score predicts, pooled over all
    stimuli and visualizations. Green: chosen more often than the score predicts; brown:
    less often.],
  placement: auto,
) <fig:center-bias>

== Additional Finding: Center Bias <sec:center-bias>

Participants avoided the edge of the head (@fig:center-bias). In #nc.peak_border_stimuli of
the #nc.n_stimuli stimuli, the peak lay on the border of the head. Yet border regions
received only #nc.border_click_share of the clicks, about their share of the grid
(#nc.border_region_share). For regions with the same score, a border region received
#nc.ratio times as many clicks as an interior one (95% CI #(nc.lower)--#(nc.upper)). Every
visualization showed this bias, from #nc.vistype_min for #lower(nc.vistype_min_name) to
#nc.vistype_max for #lower(nc.vistype_max_name) (#sref("tab:hit-rates") of the supplementary material). This center bias likely explains much of why exact
hits were rare.

#figure(
  image("figures/time_ratio_figure.pdf", width: 100%),
  caption: [Ratio of each visualization's geometric mean completion time to the basic
    topoplot (log axis) in Task~1 (a) and Task~2 (b). Bars: Dunnett-adjusted 95% confidence
    intervals. Dashed line: no difference. Intervals that cross it are not significant.],
  placement: top,
  scope: "parent",
) <fig:time>

== Subjective Evaluation

Ratings differed much more than performance (@fig:ratings). All six uncertainty
visualizations were rated more helpful for Task~2 than the basic topoplot (from
#nr.items.A302.clear.last().difference to #nr.items.A302.clear.first().difference points on
the 1--5 scale). For Task~1, however, the two bivariate maps and uncertainty markers were
rated less helpful (corner #rating("A301", "Bivariate corners"), range
#rating("A301", "Bivariate range"), markers #rating("A301", "Uncertainty markers")).

Only adjacent plots (#rating("A303", "Adjacent plots")) and the CI map
(#rating("A303", "CI map")) were more likely to be used in a publication or presentation.
Adjacent plots (#rating("A304", "Adjacent plots")) and HOP
(#rating("A304", "HOP")) were rated more appealing. Uncertainty markers
(#rating("A304", "Uncertainty markers")) and both bivariate maps (corner
#rating("A304", "Bivariate corners"), range #rating("A304", "Bivariate range")) were rated less appealing. Expected ratings and model checks are given in #sref("sec:ratings-checks") and #sref("fig:rating-estimates") of the supplementary material.

#figure(
  image("figures/likert_contrast_figure.pdf", width: 100%),
  caption: [Difference in expected rating from the basic topoplot for each item.
    Dunnett-adjusted 95% confidence intervals; filled points: the interval excludes zero.
    Dashed line: no difference. Intervals that cross it are not significant.],
  placement: top,
  scope: "parent",
) <fig:ratings>

== Open-ended Feedback

#nf.n_participants_coded of #nf.n_participants_total participants commented on the
visualizations (@fig:feedback). Comments were mostly positive for adjacent plots
(#fdir("Adjacent plots").positive positive and #fdir("Adjacent plots").negative negative
entries) and the CI map (#fdir("CI map").positive and
#fdir("CI map").negative). They were mixed for uncertainty markers
(#fdir("Uncertainty markers").positive and #fdir("Uncertainty markers").negative) and
HOP (#fdir("HOP").positive and #fdir("HOP").negative), and mostly negative for bivariate
corners (#fdir("Bivariate corners").positive and
#fdir("Bivariate corners").negative).

Some judgments were nearly unanimous. Of the
#fcell("Interpretability | Bivariate corners").n participants who discussed the
interpretability of bivariate corners,
#fcell("Interpretability | Bivariate corners").at_minus2 gave the strongest negative rating.
All #fcell("Interpretability | Adjacent plots").n who discussed the interpretability of
adjacent plots were positive. HOP split opinion: on interpretability,
#fcell("Interpretability | HOP").negative participants were negative and
#fcell("Interpretability | HOP").at_plus2 strongly positive.

#figure(
  image("figures/a305_intensity_distribution_figure.pdf", width: 100%),
  caption: [Open-ended comments by theme and visualization. Each dot is one participant, in
    the row of their median evaluation intensity (+2 at the top, −2 at the bottom); cell
    color is the median across participants. Gray cells have only one or two participants.],
  placement: top,
  scope: "parent",
) <fig:feedback>

= Discussion

== Uncertainty Kept the Pattern Readable but Did Not Help Integration

None of the six uncertainty visualizations measurably impaired pattern comparison. Adding
uncertainty to a topoplot therefore need not break the map that EEG researchers know how to
read. However, no design clearly helped participants find the region with the strongest
signal either. Earlier studies also found no single best design: the winner changed with the
task, even within one study @sanyal2009user @gschwandtner2016visual @sterzik2025. We see
three likely reasons for our result. First, participants avoided the edge of the head, where
#nc.peak_border_stimuli of the #nc.n_stimuli peaks lay (@sec:center-bias). Second, some
participants may have looked for the voltage peak rather than the SNR peak: for
#n2.p3_low_modal_n of #n2.p3_n P3 stimuli, the most chosen region ranked only
#n2.p3_rank_min to #n2.p3_rank_max by score. Third, participants are practiced at reading
plain topoplots and had little time to learn the new designs.

Uncertainty did cost time: every design was slower than the basic topoplot, by up to
#ntm.task2.longer_max. Uncertainty displays are therefore most useful where uncertainty can
change a decision.

== Preferences Diverged from Performance

Ratings and comments differed much more than performance. Designs that keep the familiar
voltage map intact, adjacent plots and the CI map, were preferred. Designs that change its
colors or cover it, the bivariate maps and uncertainty markers, were rated less helpful for
comparison and less appealing. The preferred designs are juxtaposed and the less liked ones
superimposed; in earlier uncertainty studies, all significant rating differences also
favored juxtaposed maps (#sref("fig:lit-ratings")). Other studies also found that people do
not always prefer what works best. Gradient plots were best for judging probabilities but
liked least @gschwandtner2016visual. The forecast display rated highest in a survey
performed worst in a farming game @greis2015investigating. Since accuracy hardly differed in
our study, these preferences likely reflect familiarity, reading effort and legend
complexity. Sterzik et al. expected such a bias toward familiar visualizations in domain
experts and therefore ran their perceptual studies with lay participants @sterzik2025. The
preferences still matter: a display that researchers find hard to read is unlikely to be
used. HOP divided participants, and its value depends on the medium.

== Reading the Edge of a Topoplot

The center bias has two possible explanations, which our study cannot separate. Participants
may have avoided the edge regardless of the data. In one study, people marked cells in an
empty 5 × 5 grid, for example to guess where another player had hidden a ship, and generally
preferred the inner cells to those at the edge @falk2009subjective. In a similar game with
four boxes in a row, most players searched in one of the two middle boxes
@barhillel2015position. Neither game showed a heatmap or other data, but our participants
may have done the same when they were unsure where the peak was. The other explanation is
that, as EEG researchers, they discounted maxima at the rim. This may be sensible, because
values there are extrapolated beyond the outermost electrodes. Designs could make this
explicit, for example by marking the extrapolated area. Future studies of topoplot reading
should balance target positions between the center and the rim.

== Recommendations

@tab:recommendations summarizes when to use each design. Because performance hardly
differed, the recommendations rest mainly on completion time, ratings and comments. Two
general rules follow: keep the familiar voltage map intact, and do not mix uncertainty into
the voltage color scale.

#figure(
  {
  set text(size: 8pt)
  set par(justify: false)
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    stroke: none,
    inset: (x: 3pt, y: 2pt),
    table.hline(),
    table.header([*Design*], [*Recommended use*], [*Main drawback*]),
    table.hline(stroke: 0.5pt),
    [Basic topoplot], [Uncertainty shown elsewhere; quick pattern comparison], [Shows no uncertainty],
    [Adjacent plots], [Default for papers and reports], [Slower; two maps to compare],
    [Bivariate corners], [Not recommended], [Hardest to read; slowest],
    [Bivariate range], [Only when a single map is required], [Less helpful for comparison],
    [Uncertainty markers], [Exploring where effects are reliable], [Least appealing; markers cover the map],
    [CI map], [When the range of plausible maps matters], [Three maps; state that bounds are ±1 SE],
    [HOP], [Talks, web pages and teaching], [Unsuited to print; divides opinion],
    table.hline(),
  )
  },
  kind: table,
  caption: [When to use each design. These recommendations are interpretations of the
    completion times, ratings and comments.],
  placement: auto,
) <tab:recommendations>

= Limitations <sec:limitations>

_Setting._ Participants were a self-selected online sample and used their own screens, so
display size and color rendering varied. The tasks were controlled and do not reproduce full
EEG/ERP analysis workflows, so the study is not a real-world case study @sedlmair2012design
(PF-25). Participants also saw each design only briefly and without training. Performance
after practice may differ.

_Stimuli._ The stimuli were #nc.n_stimuli sampled ERP topographies, ten per pattern. The
conclusions generalize to new stimuli only as far as these represent the topographies that
researchers encounter. Most peaks lay on the rim of the head (@sec:center-bias), which
limits the hit rates.

_Standard error of the stimuli._ The SE came from ERP CORE's averaged ERPs
@kappenman2021erp. For P3 and MMN, it used a different reference than the voltages, and for
MMN the SEs of the two conditions were subtracted instead of combined. The SE was therefore
about 1.5 times too large for P3, 1.8 times too small for MMN, and correct for N170
(#sref("tab:se-reference") of the supplementary material). Scoring
is unaffected, because the answer key used the SE that participants saw, and all designs
showed the same SE. For P3 and MMN, however, the uncertainty participants judged differed
from that of the data.

_Ratings._ The visualizations were listed in the same order in every rating item, with the
basic topoplot last. Position effects therefore cannot be separated from differences between
designs, and this affects the basic topoplot, the reference for all comparisons. The Task~1
item was asked right after Task~1, the other three after Task~2.

_Corner palette._ Bernard et al. rated the palette for black backgrounds, whereas our
stimuli used a white one. We expect little effect, because the background touches only the
rim of the head, but we cannot rule it out.

_Marker scale._ Ring size was scaled per map, from its smallest to its largest SE. The same
ring size could therefore stand for different SEs in different stimuli. The scaling also
exaggerated differences: in Figure~1d, SE varies 2.1-fold, but the largest ring is four
times as wide as the smallest.

_Bivariate color range._ In the two bivariate designs, the map colors spanned the 0.5--99.5%
range of each stimulus's voltages, while the legend labels assumed a range symmetric around
zero. Across the #nc.n_stimuli stimuli, the colors were shifted against their labels by a
median of 0.3 color columns (maximum 0.6); in 7 stimuli, 0 µV fell outside the column
labeled 0.0. Figure~1 and the maps in @sec:design show the corrected colors. Neither
bivariate design differed significantly from the basic topoplot in Task~1 or Task~2, but the
offset may have added to the difficulty participants reported in matching colors to the
legend, and to the lower ratings of these designs.

_Color vision._ About 8% of men have a color-vision deficiency, most often of the red--green
type @wilke2019fundamentals. With simulated deuteranopia, the corners palette lost the sign
of the voltage: strong negative and strong positive became nearly identical (CIEDE2000 color
difference 6 at low SE and 10 at high SE, versus 49 and 53 for normal vision). Finding a
usable four-corner palette was already difficult, so we did not optimize it for color-vision
deficiency.

_HOP transitions._ Our HOP crossfaded between outcomes without pausing on them, so 8 of
every 10 frames mixed two outcomes. Earlier HOPs cut between outcomes every 400 ms
@hullman2015hypothetical or held each outcome for 1.5 s before a 0.5 s transition
@kale2019hypothetical (#sref("tab:hop-implementations") of the supplementary material).
Mixing two outcomes linearly lowers the variance of the in-between frames
@ehlschlaeger1997visualizing. Halfway between two outcomes, the voltages deviated from the
mean by 0.71 SE instead of 1 SE; averaged over the animation, by 0.87 SE. HOP viewers judge
uncertainty from how much the map changes, so our HOP understated it. The smooth transitions
also had a benefit: they let viewers see the size and pattern of the changes between
outcomes @ehlschlaeger1997visualizing. Weighting the two outcomes by a cosine and a sine
keeps that benefit and the full spread in every frame @ehlschlaeger1997visualizing.

_HOP outcomes._ Each outcome added independent random deviations to the mean at every
electrode. In real EEG, neighboring electrodes are strongly correlated, because each source
spreads over a large part of the scalp @luck2014introduction. Our outcomes therefore showed
small local patches that real data would not show, and the HOP exaggerated how much
neighboring regions differ. Ehlschlaeger et al. make the same point for maps: outcomes
without spatial correlation keep the right error at each point but give unrealistic shapes
@ehlschlaeger1997visualizing. Correlated outcomes need the covariance between electrodes; we
used only the SE of each electrode. Figure~1f shows corrected outcomes: each is the average
of resampled single trials, which keeps the correlation. They vary about half as much as the
SE in Figure~1a suggests, because that SE used a different reference.

_Exploratory analyses._ The center-bias analysis was not planned. It should be confirmed
with stimuli whose peaks are balanced between the center and the rim.

= Conclusion

Uncertainty can be added to EEG/ERP topoplots without measurably impairing pattern
comparison. However, none of the six designs helped participants find the region with the
highest signal-to-noise ratio, and all of them cost time. Participants preferred designs
that leave the familiar voltage map intact, adjacent plots and the CI map, over designs that
recolor or cover it. We therefore recommend showing uncertainty next to the voltage map
rather than inside it. Future studies should test the designs after practice, balance peak
positions between the center and the rim of the head, and evaluate uncertainty displays in
real analysis workflows.

#heading(numbering: none)[Supplementary Material]

The supplement reviews prior studies and includes our interview guide and rating questions.
It details our sensitivity analyses (#sref("sec:sensitivity")) and statistical models
(#sref("sec:models")).

// References are generated automatically from refs.bib by the journal template.
// TODO: Add and cite all manuscript references.

#heading(numbering: none)[Acknowledgments]

Funded by the Deutsche Forschungsgemeinschaft (DFG, German Research Foundation) --
Project-ID 251654672 -- TRR 161, and the Emmy Noether Programme -- Project-ID 538578433.

#heading(numbering: none)[Ethics Statement]

The study was approved by the local ethics committee of the University of Stuttgart
(approved on 27 November 2025). Participants gave written informed consent.

#heading(numbering: none)[Declaration of Competing Interests]

No competing interests.

// TODO: Add further acknowledgments if needed (funding above is final).
// TODO: Add data and code availability statement.
// TODO: Add an AI-use disclosure if required by IEEE or the venue.

// For scripts/compile-journal.ps1: the order in which this paper first cites each
// supplement label (supp-order.json), and the numbers of this paper's labeled figures and
// tables (journal-numbers.json, used by #jref in the supplement).
#context {
  [#metadata(query(<supp-cite>).map(m => m.value).dedup())<supp-order>]
  let index = (:)
  for f in query(figure).filter(f => f.has("label")) {
    let kind = if f.kind == table { "Table" } else { "Figure" }
    index.insert(str(f.label), kind + " " + str(f.counter.at(f.location()).first()))
  }
  [#metadata(index)<journal-index>]
}
