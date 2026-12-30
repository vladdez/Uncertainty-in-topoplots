#import "@preview/ieee-vgtc:0.0.4": journal
#import "@preview/wrap-it:0.1.1": wrap-content

// wrap-it handles each source line as its own piece of text and moves a whole line below the
// map when only its last word does not fit. Joining the lines first avoids that gap. Spaces
// on their own stay as they are, so that neighboring citations are still grouped ("[9, 49]").
#let join-lines(kids) = {
  let out = ()
  let run = ""
  for kid in kids + (none,) {
    if kid != none and kid.func() == text { run += kid.text }
    else if kid != none and kid.func() == [ ].func() { run += " " }
    else {
      if out.len() == 0 { run = run.trim(at: start) }
      if run.trim() != "" { out.push(text(run)) } else if run != "" { out.push([ ]) }
      run = ""
      if kid != none { out.push(kid) }
    }
  }
  out
}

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
  wrap-content(box(img, inset: (top: 2pt, bottom: 2pt)), join-lines(kids.slice(0, cut)).join(),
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
// Sections print as "Supplement 6.4.1", so they are not mistaken for this paper's sections;
// "Table S7" and "Figure S3" need no addition.
#let sref(key) = [#metadata(key)<supp-cite>#supp-numbers.at(key, default: "S??").replace("Section ", "Supplement ")]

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
    scientists rarely show the uncertainties of the estimated voltages. We evaluated how to show uncertainty in a topoplot without obscuring the voltage pattern. Based on interviews with nine EEG/ERP experts and prior literature, we defined a
    design space of six uncertainty visualizations: adjacent plots, two bivariate color maps,
    marker size, a confidence interval map and a hypothetical outcome plot. In an online study, #ns.n_participants participants with EEG/ERP experience used these designs and a
    basic topoplot without uncertainty in two tasks: comparing ERP patterns and finding the
    region with the highest signal-to-noise ratio (SNR). They also rated each design and gave
    open-ended feedback. No design differed significantly from the basic topoplot in task
    performance, but participants took longer with every uncertainty visualization. Subjective ratings also differed: participants would rather use adjacent plots and the confidence interval map in a publication or presentation, whereas bivariate maps and marker size were rated
    less helpful for comparison and less appealing. Overall, participants preferred uncertainty next to the voltage map rather than inside it. From these results, we derive recommendations for showing uncertainty in topoplots.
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
    caption: [The six uncertainty designs for one example ERP (a single-participant P3). Std Error: standard error of the voltage [µV].],
  ),
  bibliography: bibliography("refs.bib"),
)

// Less white space around figures and tables than the template (caption gap 10pt, and
// 1.5em between a figure at the top of a page and what follows).
#set figure(gap: 6pt)

= Introduction

// After the first heading: the template sets that heading as a float too, and with the smaller
// clearance it touched the text below.
#set place(clearance: 0.8em)

Every scientific estimate is uncertain, but maps of estimates rarely show it. For single
values and curves, there are established ways to show uncertainty, such as error bars and
confidence bands @wilke2019fundamentals. For heatmaps and other color-coded maps, many
solutions have been proposed, but none has become a standard (@sec:evaluating). The
difficulty is that color already shows the estimate. Uncertainty can be shown in a second
map, but then readers must compare two maps. Or it can be added to the same map, but then
the estimate may become harder to read.

Topographic plots, or _topoplots_, of electroencephalography (EEG) data are a good case for
studying this problem: they are color-coded maps, and many researchers use them. In our
previous survey of 213 MEG and EEG researchers, 82% (175) had plotted a topoplot
@mikheev2024art. EEG measures voltage at electrodes on the scalp. An event-related potential
(ERP) is the average of many EEG segments, called trials, aligned to an event, for example
the onset of an experimental stimulus. A topoplot shows the ERP voltage as colors on a flat
drawing of the head, usually interpolated between electrodes. Many ERPs have a typical
pattern of positive and negative voltage across the head, and researchers often check
topoplots against the patterns they know.
// Source: mikheev2024art, Fig. 6 (PDF p. 9), "previously plotted" bars; N = 213.

Topoplots usually show only the voltage, not its uncertainty, and there is no convention for
adding it. Similar figures in neuroscience have the same problem. In a review of 1,451
figures published in 2010, only 20% of those with three data variables showed uncertainty
@allen2012data. A topoplot is such a figure: two variables give the position on the head,
and color gives the voltage.

The ERP voltage is an average over trials, so it is uncertain at every electrode. A strongly
colored region can therefore be a reliable effect or mostly noise, and a topoplot without
uncertainty does not show which. Showing uncertainty could make this difference visible.
However, if uncertainty is added to the map, the familiar pattern can become harder to
recognize. This leads to a broader question: #strong[#emph[how can uncertainty be added to a
familiar map without making its main pattern harder to read?]]

To answer this question, we first interviewed nine EEG/ERP experts. They valued uncertainty
in topoplots, but reported a lack of clear conventions and guidance for showing it. Based on
the interviews and prior literature, we created six uncertainty designs and compared them
with a basic topoplot, which shows only the voltage, in an online user study. We tested
whether participants could still recognize the ERP pattern, how well they could combine
voltage and uncertainty, and which designs they preferred and why. To our knowledge, this is
the first controlled user study to compare uncertainty visualizations for EEG/ERP topoplots.
Performance did not differ significantly between the designs and the basic topoplot, but
participants had clear preferences.

We make four contributions:

+ interviews with nine EEG/ERP experts on how they use topoplots and why they rarely show uncertainty in them, which guided our designs and tasks;
+ a design space of six uncertainty visualizations for topoplots;
+ a user study with #ns.n_participants participants, measuring performance, completion time, ratings and open-ended feedback;
+ recommendations on when to use each design.

= Related Work

== Uncertainty Is Often Missing from Scientific Reporting and Visualization <sec:missing>

Uncertainty is often missing from published visualizations. In a review of online articles,
only 14 of 449 visualizations of data intended for inference (3%) showed uncertainty,
although many visualization authors consider it important @hullman2020why.
#sref("tab:uncertainty-reporting") shows similar evidence from other fields, including
neuroscience.

Common plotting software can show uncertainty in 1D data, for example with error bars and
confidence bands @petek2026general. Packages such as _ggdist_ add intervals and whole
distributions @kay2024ggdist. For 2D data, such as heatmaps and geographic maps, there is
much less support. We found only 14 specialized tools (#sref("tab:tools")), first released
between 2006 and 2025. Five are only for geographic maps, eight are for heatmaps or several
plot types, and only one is for topoplots (@sec:eeg-uncertainty). Twelve of the 14 tools add
uncertainty to the plot itself, most often with bivariate colors, but also by reducing the
resolution of uncertain regions or overlaying symbols. The other two show it on separate
maps, for example _AGUILA_ in linked, interactive views.

Only three of the 14 tools have been tested in user studies that we could find, and none was
clearly better than the maps it was compared with. Participants, who saw _AGUILA_ only in a
video, found its interactive maps harder to interpret than static maps
@senaratne2012usability. The value-suppressing palettes of _vsup_ steered participants away
from very uncertain places, but did not make reading the map more accurate than ordinary
bivariate colors @correll2018task. The bivariate maps of _Vizumap_ changed some decisions
compared with maps without uncertainty, but the study could not show whether these decisions
were better @kuhnert2026lens.

== Evaluating Uncertainty Visualizations <sec:evaluating>


Some ways to show uncertainty in 2D data work better than others, but none is best for every
task. We reviewed 25 studies from 23 publications. #sref("fig:lit-flow") shows how we found
and screened them, and
#sref("tab:lit-criteria") lists the selection criteria. Two visualizations stand out: color lightness
and adjacent maps. Making map areas or marker outlines lighter or darker to show uncertainty
led to significantly better performance than another visualization in all three studies that
measured its performance (performance results in
#sref("fig:lit-visualizations")), but participants never rated it best (ratings in
#sref("fig:lit-preferences")). Adjacent maps, the most frequently tested, led to
significantly better performance in 3 of 9 studies and were rated significantly higher in 2
of 6.

These results are also hard to compare, because studies of uncertainty visualization, for 1D
or 2D data, measure different things @hullman2019pursuit. _Perceptual studies_ measure how
accurately and quickly people find areas with high uncertainty or compare it between areas
@sanyal2009user. _Probability-judgment studies_ ask people to estimate properties of the
shown distribution, such as how likely one value is to exceed another
@hullman2015hypothetical. _Decision-making studies_ test whether uncertainty changes
people's choices @correll2018task or how good these choices are @fernandes2018uncertainty.
_Subjective assessments_ ask whether a visualization is understandable, useful or preferred,
and some studies combine them with tasks @greis2015investigating. _Expert interviews_ ask
what experts need @schneider2022effective or how they would use the visualizations in their
work @ristovski2019uncertainty. Most of the 25 studies we reviewed used perceptual tasks
(18) or subjective ratings (13); #sref("fig:lit-tasks") shows the tasks of each study.

We combined several methods to learn both how well people perform with each design and what
they think of it. We first interviewed experts to learn how they use topoplots and what they
need. From the interviews, we derived two tasks: pattern comparison, assessing whether users
can recognize EEG scalp patterns, and uncertainty integration, assessing whether they can
use voltage and standard error together to detect the region with the highest
signal-to-noise ratio. Subjective ratings measure participants' preferences, and open-ended
feedback helps to understand them.

== Layouts for Showing Uncertainty <sec:layouts>

Uncertainty can be shown in different layouts @maceachren1992visualizing
@kinkeldey2014assess. _Juxtaposed_ displays show the data and their uncertainty on separate
maps @brodlie2012review. This leaves the data map unchanged, but readers must match
locations across maps. _Superimposed_ displays encode both at the same location on a single
map. Readers no longer need to match locations, but the visual cues for the data and the
uncertainty may interfere with each other. A third option is _animation_: hypothetical
outcome plots show a sequence of possible outcomes @hullman2015hypothetical. Readers judge
the uncertainty at each location by how much the values vary from frame to frame.

We reviewed 13 publications that compared juxtaposed and superimposed maps on the same kind
of data; #sref("tab:layout-criteria") lists the criteria for selecting them. Ten showed a
value and its uncertainty, and three showed two variables without uncertainty. In the
uncertainty studies, the layout that performed better depended on the task
(#sref("fig:lit-layout")). Juxtaposed maps were more often significantly better for reading
the value or the uncertainty alone. For tasks that needed both, only three studies found a
significant difference, two of them in favor of superimposed maps.

Subjective ratings were less mixed: all significant differences in the uncertainty studies
favored juxtaposed maps, but they came from only two studies (#sref("fig:lit-ratings")).
Better performance and higher ratings therefore do not always go together. We tested both
layouts and measured both performance and ratings.

== Uncertainty in EEG/ERP Visualization <sec:eeg-uncertainty>

Showing uncertainty in topoplots is important, because plots without it can be
misinterpreted @mikheev2024art. The noise in an ERP depends on the number of trials and can
differ strongly between participants @kappenman2021erp, so two topoplots that look alike may
not be equally reliable. EEG scalp maps can display statistical results, such as test
statistics or significance markers, but these do not directly show uncertainty in the
estimated voltage @pernet2011limo.

Yet uncertainty is uncommon in topoplots. In ERP waveforms, it can be shown, for example,
with error bars or shaded bands for the standard error or a confidence interval
@allen2012data @kappenman2021erp @pernet2011limo, although many published ERP plots omit it
@mikheev2024art. For scalp maps, apart from our own package _UnfoldMakie.jl_
@mikheev2025unfoldmakie (@sec:conclusion), we found only one EEG tool that shows
uncertainty: the R package _diegr_. Its `plot_topo_mean()` function displays three maps with
the lower confidence bound, the mean and the upper confidence bound @gerslova2026diegr.

== Research Gap <sec:gap>

To our knowledge, no controlled study has compared uncertainty visualizations on topoplots.
We see four gaps:

- *Data and users.* None of the 23 publications used EEG data (@tab:setting), and their results may not transfer to EEG experts. Twelve used discrete data (separate cells, regions, or symbols), and five tested continuous data only with lay people. The other six tested continuous data with domain-trained people or experts, but used geoscience maps @nadavgreenberg2008uncertainty @kubicek2011thematic @viard2011adjacent @senaratne2012usability @courteille2025best or a medical simulation @ristovski2019uncertainty.
- *Pattern recognition.* Adding uncertainty can change the pattern people see: in one study, they saw fewer clusters within map regions when uncertainty was shown @maceachren1998reliability. But only 5 of the 25 studies in #sref("fig:lit-tasks") included a map without uncertainty, and none tested whether people still recognize a familiar pattern.
- *Designs.* Hypothetical outcome plots were tested in three of the 23 publications @blenkinsop200alternative @srabanti2022comparative @zhao2026evaluating, but not compared with adjacent or bivariate maps in any of them.
- *Expert needs.* Only three of the 23 publications included expert interviews (#sref("fig:lit-tasks")), and only one used them to design the tasks @schneider2022effective.

We address these gaps: we interviewed EEG/ERP experts, and then compared six uncertainty
designs with a basic topoplot in two tasks, one of them on pattern recognition.

#v(6pt)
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
    inset: (x: 3pt, top: 3pt, bottom: 4.5pt),  // room for the brackets below the baseline
    table.hline(),
    table.header([*Data*], [*Lay people*], [*Domain-trained*], [*Experts*]),
    table.hline(stroke: 0.5pt),
    [2D discrete],
    [@correll2018task @srabanti2022comparative @clive2023visual @evans1997dynamic
      @maceachren1998reliability @edwards2001visualizing @scholz2014uncertainty
      @islam2024visualizing],
    [@blenkinsop200alternative @leitner2000guidelines @scholz2014uncertainty],
    [@evans1997dynamic @aerts2003testing @kardos2007assessing],
    table.hline(stroke: 0.3pt + gray),
    table.cell(colspan: 4)[2D continuous],
    pad(left: 8pt)[Earth sciences],
    [@kubicek2011thematic @retchless2016guide @gebauer2019uni @schneider2022effective],
    [@nadavgreenberg2008uncertainty @viard2011adjacent @kubicek2011thematic
      @senaratne2012usability],
    [@nadavgreenberg2008uncertainty @courteille2025best],
    pad(left: 8pt)[Radiology], [@ristovski2019uncertainty], [–], [@ristovski2019uncertainty],
    pad(left: 8pt)[Abstract data], [@zhao2026evaluating @sanyal2009user], [–], [–],
    pad(left: 8pt)[*EEG*], [–],
    table.cell(colspan: 2, fill: luma(225), align: center)[*Our study*],
    table.hline(),
  )
  },
  kind: table,
  caption: [Data and participants in our study in the context of 23 similar publications.
    For more details, see #sref("fig:lit-tasks").],
  placement: none,  // stays in the Research Gap section, before Section 3
) <tab:setting>

= Expert Interviews <sec:formative>

We interviewed experts about how they use topoplots and why they rarely show uncertainty on
them. Their answers guided the designs and tasks of our user study.

== Participants and Analysis

We conducted semi-structured interviews with nine experts: seven researchers working with
EEG or MEG and two clinicians using EEG for diagnosis.
#sref("tab:interview-participants") lists their fields, years of experience with EEG and main software.

The interview guide had 14 open-ended main questions, from the experts' use of topoplots to
ways of showing uncertainty on them (#sref("tab:interview-guide")). The experts were asked
these questions, and the interviewer also had optional follow-ups and sometimes gave
examples.

The interviews lasted about 15--30 minutes. The experts consented to the recording, to
public sharing of an anonymized transcript and to anonymized quotations. The recordings were
transcribed with Voice AI, the speech-to-text service of the Academic Cloud/GWDG
@gwdgVoiceAI, and the transcripts were anonymized before analysis.

The transcripts were coded with the assistance of a large language model (Claude Opus 5.5
@anthropic2026opus55). Its prompt contained the coding rules and a codebook. The model
divided the experts' answers into meaning units, each expressing one idea, and assigned one
code to each unit. Two interviews were coded first as a pilot, and the rules and the
codebook were revised before the other seven were coded. One author then checked the codes
against the transcripts and corrected the coding and the codebook where needed. The final
codebook had 71 codes in nine categories. We then counted how many experts mentioned each
code.

== Findings and Implications for the Visualization Design <sec:findings>

The main ideas from the interviews are summarized below; #sref("fig:interview-codes") shows
which expert mentioned each of them.

All 9 experts used topoplots in their research or clinical work. They valued uncertainty on
topoplots, but rarely showed it: 8 said that showing it would help, but 7 did not show it on
the topoplots they made. On their other EEG plots, 4 experts always showed uncertainty and 2
showed it sometimes. They named three main reasons why topoplots lack uncertainty:
researchers do not know a good way to show it, the software does not offer it, and it is
neither a standard nor requested by reviewers (4 experts each). We therefore compared
several ways to show uncertainty on topoplots, to give researchers practical guidance on
which one to use.

The experts had different ideas of uncertainty, but most understood it as the spread around
an estimate. Seven named measures of spread, such as the standard deviation or standard
error; some of them also used significance tests (3) or plotted single participants (3). The
term was unfamiliar to 3 experts, including both clinicians. In our study tasks, we
therefore used the spread around an estimate. It also keeps the voltage and its uncertainty
separate, so we could test how people read both together, whereas a significance test
combines them in one value. We measured the spread with the standard error, which describes
how precise the average voltage shown on a topoplot is.

The two tasks of the quantitative study are based on how the experts use topoplots. Most
experts used them for sanity checks against known spatial patterns and for communicating
results (7 each), and 3 used them to compare conditions or groups. Task 1 (pattern
comparison) therefore asks participants to recognize an ERP pattern. Topoplots helped 4
experts to localize brain activity, and 5 said that showing uncertainty would show how
robust a result is. Task 2 (uncertainty integration) combines both needs: participants
search for the region with the highest signal-to-noise ratio (SNR), where the voltage is
largest relative to its standard error. To find it, they need to read both the voltage and
its uncertainty.

The experts also mentioned ways to show uncertainty, and several resemble designs we tested:
a second map of the uncertainty next to the voltage map (4 experts), fading uncertain areas
through transparency or saturation (4), and maps of the lower and upper bounds of the
confidence interval (1). We combined these ideas with existing visualizations to define our
design space.

= Design Space of Uncertainty Visualizations <sec:design>

We compared six uncertainty designs with a baseline, a basic topoplot showing voltage alone.
Together, the six designs:

- *Cover all three layouts* (@sec:layouts). Two designs are juxtaposed (adjacent plots and the confidence interval map), three are superimposed (bivariate corners, bivariate range and marker size), and one is animated (the hypothetical outcome plot, HOP).
- *Include the experts' most frequent ideas* (@sec:findings): an adjacent uncertainty map and fading uncertain areas, as in bivariate range.
- *Represent common and successful approaches* (@sec:missing and @sec:evaluating). Adjacent maps were tested most often (9 studies) and were significantly better than another visualization in 3 of them. Lightness, which shows uncertainty in bivariate range, was significantly better in all 3 studies that measured its performance. Among animated displays, only HOPs were significantly better (2 of 4 studies). Bivariate colors are the most common approach in existing tools (7 of 14).
- *Fill gaps* (@sec:eeg-uncertainty and @sec:gap). Confidence interval maps were proposed for EEG @gerslova2026diegr and fMRI @engel2013confidence, but we found no study in these fields that tested them with users or compared them with other designs. HOPs have been tested on maps @blenkinsop200alternative @srabanti2022comparative @zhao2026evaluating, but we found no study comparing them with adjacent or bivariate maps.

In all seven conditions, voltage was shown in binned colors. Wherever possible, we mapped
voltage to 10 colors from the diverging red--blue _RdBu_ scheme. Both bivariate designs used
a $5 times 5$ grid: five bins each for voltage and standard error (SE), 25 colors in all. We
binned the colors because binning can improve accuracy for value lookup and for finding the
highest point in 2D scalar fields @padilla2017binning.

== Basic topoplot

#design-map(image("figures/design_map_basic.pdf"))[
The basic topoplot shows only the estimated voltage, using a diverging color map: one color
for positive voltages, another for negative ones and a light color for zero. The further the
voltage is from zero, the darker the color. Most EEG/ERP researchers know this map well, but
it does not show how reliable the voltage is.

In our study, the basic topoplot used 10 colors from _RdYlBu_: red for positive voltages,
blue for negative ones and pale yellow near zero. The other voltage maps used _RdBu_, which
is nearly white near zero. This made the basic topoplot recognizable as a separate design,
because four of the uncertainty designs also contain a complete voltage map.
]

== Adjacent plots

#design-map(image("figures/design_map_adjacent.pdf"))[
Adjacent plots, also called map pairs @maceachren1992visualizing, show the voltage and its
SE as two topoplots side by side. Nothing is added to the voltage map, and each topoplot has
its own color scale. To judge the SNR, however, readers must find the same location in both
maps and combine the two values.

In our study, the voltage map was on the left and the SE map on the right (Figure~1a).
Because SE is never negative, its map used a sequential color scale, the continuous
_viridis_. The side-by-side layout was inspired by the EEGVIS toolbox @ehinger2018eegvis.
]

== Bivariate corners

#design-map(image("figures/design_map_corners.pdf"))[
A bivariate color map shows two variables in one map by giving each pair of values its own
color, explained in a two-dimensional legend. The U.S. Census Bureau @meyer1975census
introduced such maps in the 1970s @strode2019operationalizing. In neuroscience, Ma et al.
used one to show fMRI activity together with its reliability, but did not test it with users
@ma2026reframing.

Whether a bivariate map works better than two separate maps depends on the task and the
colors. Bivariate maps were better for finding a place with a given value and uncertainty
@correll2018task, but worse for reading values at specific locations @wainer1980colormaps.
For judging how two variables relate, the results differed: readers made more errors with
the rainbow-like colors of the Census maps @olson1981spectrally, but fewer with two
complementary hues that mix to gray @leonowicz2006two. The Census colors were criticized as
hard to tell apart and to match to the legend @strode2019operationalizing. More colors make
this worse: Strode et al. could not find clearly distinct colors for a $4 times 4$ grid and
used a $3 times 3$ grid instead @strode2019operationalizing.

In our study, we used the corners model of Strode et al., in which each corner of the legend
has its own hue and the middle values fade @strode2019operationalizing. Regions with strong
voltage and low SE, which matter most for SNR, therefore differ clearly from the rest.
Adapting this model to a continuous topoplot of signed voltage and SE is our own design.
#sref("fig:bivariate-pipeline") shows how the map is made.

We chose the grid size, palette and legend to make the colors easier to read. With only
three voltage bins (negative, near zero and positive), a weak and a strong positive voltage
would look the same. We therefore used five bins, which separate weak from strong voltages
on both sides of zero. We also limited SE to five bins, because a finer grid would have made
the colors harder to tell apart. The 25 colors approximate the _TeulingFig3_ palette
@teuling2011bivariate: we estimated them from an image of it. In a pilot (@sec:procedure),
the color for weak negative voltages at the lowest SE stood out more than the color for
strong ones, which led to wrong answers in Task~2. We therefore made these two blues more
distinct
(#sref("tab:corners-palette")). The original palette scored well for similar tasks in a
computational comparison @bernard2015colormaps, although on black backgrounds, not on white
ones like ours
(@sec:limitations). In the legend, we hatched the cells of combinations that do not occur in
the map, so that readers can ignore them
(Figure~1b).
]

== Bivariate range

// Fading numbers: measured on 30 Dec 2026 from the 25 hex colours of _colorbox_range_2_light
// (UnfoldMakie worktree, plot_fitting/individual_uncert.jl), CIELAB D65, Delta E = CIE76.

#design-map(image("figures/design_map_range.pdf"), n: 2)[
This design uses the range model, another bivariate model of Strode et al., which shows how
one variable varies within each level of another @strode2019operationalizing. Here, it shows
the SE within each voltage level: hue shows the voltage, and the color fades as the SE
increases. MacEachren proposed a similar idea for uncertainty: pure colors for certain
values and grayish ones for uncertain values @maceachren1992visualizing.

In our study, the hue went from cool (negative) to warm (positive), as in a usual EEG/ERP
topoplot, to keep the spatial pattern readable. The higher the SE, the lighter and paler the
color, as in the bivariate maps of Correll et al. @correll2018task. The 25 colors were fixed
in advance (#sref("tab:range-palette")). From the lowest to the highest SE, strong voltage
colors went from a lightness of 60 to 92, where 0 is black and 100 is white. All colors lost
80--86% of their color strength (chroma), but their hue stayed nearly the same. As with the
corners design, adapting the model to a continuous topoplot is our own design. Hatched
legend cells again mark combinations that do not occur in the map (Figure~1c).
]

== Marker size

#design-map(image("figures/design_map_markers.pdf"))[
In this design, color shows the voltage, and markers drawn on top show the SE: the larger
the marker, the higher the SE. The voltage colors stay unchanged, but the markers cover part
of the map. In a study with 2D data, marker size was better than coloring the surface by its
uncertainty for counting peaks in the data, but worse for finding the places with the lowest
or highest uncertainty @sanyal2009user.

In our study, each electrode was marked with a black ring, left open so that the voltage
colors inside it stayed visible. The rings showed the SE only at the electrodes, where it
was measured, without interpolation. Their diameter grew linearly with the SE, and the
largest ring in each map was four times as wide as the smallest. Larger rings also had
thicker lines. A legend gave the SE for five ring sizes (Figure~1d).
]

== Confidence interval map (CI map)

#design-map(image("figures/design_map_ci.pdf"))[
A confidence interval (CI) map shows uncertainty as a range of plausible voltages, using
three topoplots: the estimate and the lower and upper bounds of its confidence interval. All
three maps show voltage, so readers can use the color scale they already know and see
directly how different the pattern could be. The SE itself is not drawn. Viewers must infer
it from how much the color at a given location changes between the maps: the larger the
change, the higher the uncertainty.

Other interval displays put both bounds into one map (#sref("tab:tools")). Interval rings
and interval bars, offered by _SAAR_, show the lower bound, the estimate and the upper bound
in one symbol @koo2018geovisualizing. Interval triangles, offered by _ncWMS2_, split each
small square into two triangles, colored by the lower and the upper bound
@blower2015communicating.

Few studies of 2D data have tested interval displays, and none of these displays was
consistently better than other uncertainty visualizations (#sref("fig:lit-visualizations")).
Interval heatmaps, tested in one study about earthquake forecasts, show the lower and the
upper bound as two separate maps. For reading the uncertainty, they were worse than adjacent
maps @schneider2022effective. Interval rings, tested in two studies, were better than
adjacent maps @ristovski2019uncertainty and worse than a map that shows uncertainty by
lightness @gebauer2019uni. We found no study that compared interval bars or interval
triangles with other displays.

In neuroscience, CI maps are rare, and we found no study that tested them with users. For
EEG, the R package _diegr_ offers them @gerslova2026diegr. For fMRI, Engel and Burton
proposed a similar display: a thresholded activation map with maps of the lower and upper
confidence bounds @engel2013confidence. They tested two other designs with students, but
left this one untested.

In our study, the bounds were one SE below and one SE above the mean, which corresponds to a
68% confidence interval. The three maps formed a triangle, with the mean on top and the two
bounds below (Figure~1e), and shared one color scale so that their colors could be compared
directly.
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

The user study measured how well participants performed with each design and how they
experienced it, two of the evaluation goals described by Lam et al. @lam2012seven. Following
design-study guidance @sedlmair2012design, we consulted experts before fixing the designs,
compared six alternatives with the conventional topoplot, and did not treat preference alone
as evidence of effectiveness.

== Research Questions

The quantitative study addressed three research questions:

#emph[RQ1. Pattern comparison:] To what extent do uncertainty visualizations preserve the
ability to recognize the underlying spatial pattern in an EEG/ERP topoplot?

#emph[RQ2. Uncertainty integration:] How well can users integrate the estimated signal and
its uncertainty to identify spatial regions with a high signal-to-noise ratio, and how does
performance depend on the visualization?

#emph[RQ3. Subjective evaluation:] Which designs do users find helpful and appealing, which would they use in a publication or presentation, and why?

== Participants

We recruited researchers and students with experience in EEG/ERP through the EEGLAB mailing
list, two online forums#footnote[The forums of MNE and Brainstorm.] and posts on five social
media platforms.#footnote[LinkedIn, Mastodon, Threads, Telegram and Weibo.] Participants
were not paid, but could enter an optional raffle of two Muse~2 EEG headsets by leaving
their email address after the survey. The email addresses were stored separately from the
answers.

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
 @fig:sample shows the participants' experience, research fields, countries of work, and software.

// Print version from pages/sample.qmd (export_artifacts: true), full journal width.
#figure(
  image("figures/participant_characteristics_icons_compact.pdf", width: 100%),
  caption: [Participants (N = #ns.n_participants). (a) Self-assessed visualization experience
    and research field. (b) Country of work, as a share of the #ns.n_country_valid valid answers (#(ns.n_participants - ns.n_country_valid) participants gave no country); flags show the country of work, not nationality. (c) Software used; several
    answers were allowed, and an asterisk marks the answer "My own code in ...".],
  placement: top,
  scope: "parent",
) <fig:sample>

We screened for careless responding with two checks that were not planned in advance:
unusually fast completion (relative speed index above #nq.speed_cutoff @leiner2019too;
#nq.n_speeders_word participants) and the same rating on all #nq.n_rating_items rating items
(#nq.n_straight_liners_word participants). We kept all participants and repeated the rating, Task 1 and Task 2 analyses without the #nq.n_flagged_word flagged ones; #if nr.quality_n_changed == 0 [no
conclusion changed] else [#nr.quality_n_changed of #nr.quality_n_contrasts comparisons
changed] (#sref("sec:quality-checks") and #sref("tab:quality-summary")).

== Stimuli

The stimuli needed scalp patterns that look different from each other and are biologically
plausible, so we took them from real EEG data. We used three patterns from ERP CORE, a
public dataset of ERP experiments @kappenman2021erp, and named each after the experiment it
came from: mismatch negativity (MMN), P3 and N170. The names are only labels, because our
aim was not to reproduce these components. For each pattern, we manually selected ten
participants with clear maps and left out maps that were noisy or had their peak far from
the expected location. Each of the 30 stimuli shows one participant's average voltage at one
time point, together with its SE. Some MMN and N170 variations look alike, which made a few
Task 1 items hard (#sref("sec:item-checks") and #sref("tab:task1-hard-items")).

The patterns were displayed using seven visualizations: a basic topoplot and the six
uncertainty designs from @sec:design. Each visualization was combined with each of the three
ERP patterns, forming a $7 times 3$ within-participant design.

All visualizations were implemented in Julia using _Makie_ @danisch2021makie. We used this
implementation to render the static plots and the HOP animations presented as stimuli in the
online survey. #sref("tab:hop-implementations") compares our HOP animation with earlier
ones.

Each stimulus had its own color scale, fitted to its data. This showed each pattern at full
contrast. The voltage scale was symmetric around zero, because a diverging color map shows
the sign correctly only if zero lies at its center @kovesi2015good @wilke2019fundamentals.
This is also the default in EEGLAB's topoplot @delorme2004eeglab. Our voltage scale ran from
$-m$ to $+m$, where $m$ is the larger absolute value of the 1st and 99th percentiles of the
electrode voltages. Percentiles instead of the maximum kept a single extreme electrode from
compressing the scale. The SE scale ran from the smallest to the largest SE of the stimulus,
again for full contrast.
#sref("tab:se-reference") checks this SE against ERP CORE's
single trials. In Task 1, the target and the two alternatives therefore had different
scales. The task asked only about the shape of the pattern, so the scales did not need to
match.

== Tasks

=== Task 1: Pattern comparison

Task 1 tested whether adding uncertainty makes the voltage pattern harder to recognize. In
each trial, participants saw a target map without uncertainty and two alternatives drawn in
the same design (@fig:task-examples\a). The target had a rainbow-like color map that none of
the designs used, so participants had to compare the patterns, not the colors. One
alternative showed the same pattern as the target
(MMN, P3 or N170), and the other showed one of the other two patterns. Participants chose
the one with "the same dominant neural generator as the target example", that is, the same
overall voltage pattern.

Each design was shown once with each pattern, resulting in 21 trials. Each trial had its own
page, and the page order was random for each participant. The two maps in a trial were drawn
at random from the ten variations of their patterns, and the pattern of the wrong map was
also chosen at random. The correct map was on the left in about half of the trials.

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
and #sref("fig:grid-candidates") show how the layout was chosen. Participants selected one
region by clicking directly on the corresponding polygon.

As in Task 1, the complete design contained each combination of the seven visualizations and
three ERP patterns, giving 21 trials, each presented on a separate page. For each ERP
pattern, seven distinct variations were randomly selected from its pool and assigned across
the seven visualizations. Trial order was randomized for each participant. The interfaces
for both tasks are shown in @fig:task-examples.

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
  caption: [Examples of the two objective tasks: (a) selecting the topoplot that shows the same dominant neural generator as the target, and (b) integrating voltage and standard error information while selecting a region on the 64-region grid. The questions are quoted word for word.],
  placement: top,
  scope: "parent",
) <fig:task-examples>

=== Subjective ratings

Participants rated each of the seven visualizations on four 5-point items: _helpful for
Task~1_, _helpful for Task~2_, _would use in publication or presentation_, and
_aesthetically appealing_. The two helpfulness items asked how helpful each visualization
had been for completing that task correctly. Within each item the visualizations were listed
in the same order for all participants, with the basic topoplot last.
#sref("tab:rating-items") gives each question word for word,
with its response scale.

== Procedure <sec:procedure>

The study was conducted online. The first page told participants that participation was
voluntary and that they could withdraw at any time without giving reasons. Responses were
anonymous and stored on servers in Germany, and the data would be shared publicly. Because
responses could not be linked to a person, they could not be deleted after submission.
Participants confirmed that they had read the privacy policy and agreed to participate. They
then answered background questions concerning their experience with EEG/ERP analysis.

Participants then received an explanation of the visualizations, completed Task 1
(pattern comparison), and rated how helpful each visualization had been for it. They next
received instructions for Task 2 (uncertainty integration), completed its randomized trials,
and gave the remaining three ratings.

At the end, participants were asked to leave feedback about each visualization. The question
was:
"Do you have any comments about the visualisations shown below? For example, please explain why you liked or disliked a particular visualisation, or why you found it helpful or unhelpful."

Before the study, five people completed the full survey as a pilot. Afterwards, we put each
Task~1 trial on its own page, clarified the Task~2 instructions and changed two colors of
the bivariate corners map (@sec:design). The pilot answers were not analyzed.

== Measures and Statistical Analysis

We tested whether the outcome measures (@tab:measures) differed between designs, using a
mixed-effects model for each measure with a random intercept for each participant.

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
    [Completion time], [1, 2], [Time spent on each trial page; pages over 3 minutes excluded (#sref("sec:time-checks"))],
    [Rating], [Ratings], [Answer to one of the four 5-point items],
    [Feedback entry], [--], [Median evaluation intensity of the coded meaning units (@sec:content-analysis) for one participant, visualization and theme],
    table.hline(),
  )
  },
  kind: table,
  caption: [Outcome measures.],
  placement: auto,
) <tab:measures>

#sref("sec:models") and #sref("tab:model-specs") list all
models. The analyses were run in R @rcoreteam2026r with _lme4_ @bates2015lme4, _glmmTMB_
@brooks2017glmmtmb, _ordinal_ @christensen2026ordinal and _emmeans_ @lenth2026emmeans.

_Tasks 1 and 2._ For Task~1, accuracy was analyzed with a logistic model. For Task~2, the
detection score was analyzed with an ordered beta model, which allows scores of exactly 0
and 1, and the hits with logistic models. The models of both tasks also included the ERP
pattern, the trial position and random intercepts for the stimuli. The Task~2 models had an
additional random intercept for each stimulus–design pair, because some pairs were harder
than others (#sref("tab:image-term")).

_Completion time and ratings._ Completion times were skewed, because some trials took much
longer than most. We therefore analyzed log time with a linear model that included trial
position, and report ratios of geometric means, which such long trials affect less than
ordinary means. To relate time to accuracy in Task~1, we added each participant's mean log
time and each trial's deviation from it to the accuracy model. Ratings were analyzed with
cumulative link models.

_Comparisons._ For each outcome, we first tested the overall effect of design with a
likelihood-ratio test and then compared each design with the basic topoplot, adjusting for
the six comparisons (Dunnett). Accuracy, scores and hit rates are averaged over
participants, stimuli and stimulus–design pairs. Ratings are expected values for a typical
participant on the 1--5 scale.

_Center bias._ This analysis was exploratory. We used a quasi-Poisson model to test whether
regions along the edge were clicked less often than their SNR scores predict.


== Open-ended Feedback Content Analysis <sec:content-analysis>

Responses to the open-ended feedback question were coded with large language model
assistance (GPT-5.6 Sol @openai2026gpt56sol, Claude Opus 5.5 @anthropic2026opus55 and Claude
Opus 5.6 @anthropic2026opus56), following one fixed prompt with coding rules and a codebook,
archived with the study materials. The models divided responses into evaluative meaning
units, retaining participants' wording. Each unit was assigned to the visualization it
evaluated (or to each of several visualizations, if it evaluated them together), one primary
theme from the codebook, and an evaluation intensity from -2 (strongly negative) to +2
(strongly positive). For example, the meaning unit
"couldn't distinguish colors mapping from legend to scalp" was assigned to
"Bivariate corners", coded under "Colors easy to read", and given an evaluation intensity of
-2. Missing, blank, and non-substantive responses were excluded. All codes were then checked
against the coding rules and the full responses. Of the final #nf.n_units units,
#nf.n_recoded had been moved from a single bivariate map to bivariate maps in general, and
#nf.n_added had been missed or split from another unit. We removed
#nf.n_removed units, for example because they named no design. After this first coding,
three themes were added ("Mistaken for time course", "Confusing scale direction" and
"Visual clutter"), two were narrowed ("Accessibility" to "Color blindness accessibility" and
"Space/scalability" to "Space on the page"), and five were given plainer names. Comments
that named a reason why a design is easy or hard were coded under that reason. The affected
units were reassigned. The codebook and the suggestions are given in
#sref("sec:feedback-codebook").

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
  ntm.sensitivity_n_changed == 1 and ntm.sensitivity_changes.at(0).task == "Task 1"
    and ntm.sensitivity_changes.at(0).vistype == "Marker size",
  message: "The time comparisons that depend on the outlier rule changed; update Completion Time",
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
    and rating-set("A301", false) == ("Bivariate corners", "Bivariate range", "Marker size")
    and nr.items.A301.n_higher == 0
    and rating-set("A303", true) == ("Adjacent plots", "CI map")
    and nr.items.A303.n_lower == 0
    and rating-set("A304", true) == ("Adjacent plots", "HOP")
    and rating-set("A304", false) == ("Bivariate corners", "Bivariate range", "Marker size"),
  message: "Rating contrasts changed; update Subjective Evaluation",
)
#let fdir(vis) = nf.direction.find(r => r.vistype == vis)
#let fcell(key) = nf.cells.at(key)
// Counts from the feedback codes, as words in running text ("six") or at a sentence start.
#let nword(n) = ("zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
  "ten", "eleven", "twelve").at(n, default: str(n))
#let Nword(n) = { let w = nword(n); upper(w.first()) + w.slice(1) }
#let fdetail(key) = nf.details.at(key)
// Participants who made a suggestion, found by design and the start of its wording.
#let fsug(design, start) = {
  let hits = nf.suggestions.filter(r => r.Design == design and r.Suggestion.starts-with(start))
  assert(hits.len() == 1, message: "Suggestion not found once: " + design + ", " + start)
  hits.first().n
}
#assert(
  fdir("Adjacent plots").direction == "mostly positive"
    and fdir("CI map").direction == "mostly positive"
    and fdir("Marker size").direction == "mixed"
    and fdir("HOP").direction == "mixed"
    and fdir("Bivariate corners").direction == "mostly negative"
    and fcell("Easy to understand | Bivariate corners").negative > 0.9 * fcell("Easy to understand | Bivariate corners").n
    and fcell("Easy to understand | Bivariate range").negative > 0.7 * fcell("Easy to understand | Bivariate range").n
    and fcell("Easy to understand | Adjacent plots").positive == fcell("Easy to understand | Adjacent plots").n
    and fdir("Basic topoplot").direction == "mostly positive"
    and fdir("Bivariate range").direction == "mixed"
    // The text prints the counts themselves; these lines only guard the wording around them.
    and ("Visual clutter", "Color blindness accessibility", "Voltage and SE both visible", "Learnability").all(t =>
      fcell(t + " | Bivariate corners").negative < fcell("Colors easy to read | Bivariate corners").negative)
    and fcell("Aesthetics | Bivariate corners").positive > fcell("Aesthetics | Bivariate corners").negative
    and fcell("SNR visibility | Bivariate range").negative == 0
    and nf.bivariate.at("Learnability").positive > nf.bivariate.at("Learnability").negative
    and fcell("Preference | CI map").positive == fcell("Preference | CI map").n
    and fsug("Marker size", "Reverse the scale") == calc.max(..nf.suggestions.map(r => r.n))
    
    and fcell("Medium compatibility | HOP").negative * 2 > fcell("Medium compatibility | HOP").n,
  message: "Feedback directions or cells changed; update Open-ended Feedback",
)

// Bivariate range vs basic topoplot, Task 1: estimate and lower bound, "−5.2 [−11.3, …]".
#let range-row = nt.comparison.find(r => r.vistype == "bivariate_range")
#let range-loss = range-row.all.matches(regex("\d+\.\d")).map(m => str(calc.round(float(m.text))))
#assert(
  range-row.all.starts-with("\u{2212}") and range-row.all.contains("[\u{2212}")
    and float("0" + nt.overall_p_all) > 0.05 and float("0" + nt.overall_p_without) < 0.05
    and not nt.without_hard_any_excludes_zero,
  message: "Task 1 results changed; update Task Performance and Section 7.1",
)

== Task Performance

The seven visualizations performed similarly in both tasks (@fig:performance).

In Task~1, the overall test of visualization was not significant ($chi^2
(#nt.overall_df) =
#nt.overall_chi$, _p_~=~#nt.overall_p_all). No comparison with the basic topoplot was significant. This does not prove that the designs are equally accurate. With bivariate range, for example, participants were #range-loss.at(0) percentage points less accurate than with the basic topoplot, and the true difference could be as large as #range-loss.at(1) points (@fig:performance\a). Two stimuli were unusually hard. Without them, the overall test was significant (_p_~=~#nt.overall_p_without), but still no single design differed from the basic topoplot (#sref("sec:sensitivity")).

In Task~2, the overall test on the detection score was not significant ($chi^2
(#n2.overall_df) = #n2.overall_chi$, _p_~=~#n2.overall_p), nor was any comparison with the basic
topoplot. Expected scores ranged from #n2.score_lowest for
#lower(n2.score_lowest_vistype) to
#n2.score_highest for #lower(n2.score_highest_vistype)\; the basic topoplot reached #n2.score_basic. Other ways of scoring the answers led to the same conclusion (#sref("sec:task2-robustness")).

Exact hits were rare for every visualization (#nh.hit_min to #nh.hit_max), although far
above chance (#nh.hit_chance). The overall test was not significant ($chi^2
(#nh.overall_hit.df) =
#nh.overall_hit.chi$, _p_~=~#nh.overall_hit.p). Counting neighbor hits or runner-up hits did
not change this (_p_~=~#nh.overall_neighbour.p and _p_~=~#nh.overall_runner.p). No
comparison with the basic topoplot was significant. The stimulus mattered more than the
visualization: hit rates ranged from
#nh.stimulus_hit_min to #nh.stimulus_hit_max across stimuli. #sref("tab:hit-rates") gives the rates per visualization.

In an exploratory analysis, we compared the clicks of all participants who saw the same
stimulus in different designs. With the basic topoplot, the CI map and HOP,
#nh.same_regions.no_se of all pairs of clicks fell on the same region. When one click of the
pair came from a design that draws the SE itself, only #nh.same_regions.one_drawn did
(shuffle test, _p_~=~#nh.same_regions.p).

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
Task~2. The other visualizations took #ntm.task1.longer_min to #ntm.task1.longer_max longer
in Task~1
 and #ntm.task2.longer_min to #ntm.task2.longer_max longer in Task~2. Bivariate corners was
the slowest in both tasks (#sym.times#ntm.task1.slowest_ratio and
#sym.times#ntm.task2.slowest_ratio). Only one comparison, marker size in Task~1, depended on the outlier rule (#sref("sec:time-checks")).

#let time-within = ntm.time_accuracy.log_time_within
#let time-between = ntm.time_accuracy.log_time_between_c
#assert(
  time-within.excludes_one and float(time-within.odds_ratio) < 1 and not time-between.excludes_one,
  message: "Time and accuracy changed; update Completion Time",
)
In Task~1, participants were less often correct on trials that took them longer than usual:
twice the usual time went with an odds ratio of #time-within.odds_ratio for a correct answer
(95% CI #time-within.lower to #time-within.upper). Longer times may therefore reflect harder
trials. Participants who were slower overall were not clearly more or less accurate
(#time-between.odds_ratio, #time-between.lower to #time-between.upper).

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
the #nc.n_stimuli stimuli, the region with the highest SNR lay along the edge. Regions along
the edge received #nc.border_click_share of all clicks, whereas their SNR scores predicted
about #nc.border_click_expected. Every visualization showed this bias
(#sref("tab:hit-rates")). It likely explains much of why exact
hits were rare.

#figure(
  image("figures/time_ratio_figure.pdf", width: 100%),
  caption: [Ratio of each visualization's geometric mean completion time to the basic
    topoplot (log axis) in Task~1 (a) and Task~2 (b). The basic topoplot took #ntm.task1.basic_time s in Task~1 and #ntm.task2.basic_time s in Task~2. Bars: Dunnett-adjusted 95% confidence
    intervals. Dashed line: no difference. Intervals that cross it are not significant.],
  placement: top,
  scope: "parent",
) <fig:time>

== Subjective Evaluation

Participants rated the designs clearly differently from the basic topoplot, although no
design differed significantly from it in performance (@fig:ratings). All six uncertainty
visualizations were rated more helpful for Task~2 than the basic topoplot (from
#nr.items.A302.clear.last().difference to #nr.items.A302.clear.first().difference points on
the 1--5 scale). For Task~1, however, the two bivariate maps and marker size were rated less
helpful (corner #rating("A301", "Bivariate corners"), range
#rating("A301", "Bivariate range"), marker size #rating("A301", "Marker size")).

Participants said they would rather use adjacent plots (#rating("A303", "Adjacent plots"))
and the CI map (#rating("A303", "CI map")) than the basic topoplot in a publication or
presentation; the other designs did not differ from it. This question asked about showing
the voltage and its SE, which the basic topoplot cannot do. Adjacent plots (#rating("A304",
"Adjacent plots")) and HOP
(#rating("A304", "HOP")) were rated more appealing. Marker size
(#rating("A304", "Marker size")) and both bivariate maps (corner
#rating("A304", "Bivariate corners"), range #rating("A304", "Bivariate range")) were rated less appealing. Expected ratings and model checks are given in #sref("sec:ratings-checks") and #sref("fig:rating-estimates").

#figure(
  image("figures/likert_contrast_figure.pdf", width: 100%),
  caption: [Difference in expected rating from the basic topoplot for each item.
    Dunnett-adjusted 95% confidence intervals; filled points: the interval excludes zero.
    Dashed line: no difference. Intervals that cross it are not significant.],
  placement: top,
  scope: "parent",
) <fig:ratings>

== Open-ended Feedback <sec:feedback>

Of the #nf.n_participants_total participants, #nf.n_participants_feedback gave open-ended
feedback, and #nf.n_participants_coded of them commented on a specific design
(@fig:feedback). We counted one
entry per participant, visualization and theme.#footnote[Comments on bivariate maps in
general, made by #nf.n_participants_general participants, count for both bivariate designs.]
The feedback was mostly positive for adjacent plots
(#fdir("Adjacent plots").positive positive and #fdir("Adjacent plots").negative negative
entries), the CI map (#fdir("CI map").positive and #fdir("CI map").negative) and the basic
topoplot
(#fdir("Basic topoplot").positive and #fdir("Basic topoplot").negative). It was mixed for
bivariate range (#fdir("Bivariate range").positive and
#fdir("Bivariate range").negative), marker size
(#fdir("Marker size").positive and #fdir("Marker size").negative) and HOP
(#fdir("HOP").positive and #fdir("HOP").negative), and mostly negative for bivariate corners
(#fdir("Bivariate corners").positive and #fdir("Bivariate corners").negative).

The themes show why participants liked or disliked a design. Adjacent plots were valued
because they are easy to read: all #fcell("Easy to understand | Adjacent plots").n
participants who discussed this were positive. The CI map was liked by all
#fcell("Preference | CI map").n participants who stated a preference about it, but
#nword(fcell("Space on the page | CI map").negative) criticized the small maps or the space
they need. Both bivariate maps were criticized as hard to understand
(#fcell("Easy to understand | Bivariate corners").negative of
#fcell("Easy to understand | Bivariate corners").n participants for corners,
#fcell("Easy to understand | Bivariate range").negative of
#fcell("Easy to understand | Bivariate range").n for range). The reason named most often was the colors, criticized by
#fcell("Colors easy to read | Bivariate corners").negative participants for corners and
#fcell("Colors easy to read | Bivariate range").negative for range: #nword(fdetail("Colors easy to read | hard to match to the legend")) participants found it hard to match the colors to the legend, and #nword(fdetail("Colors easy to read | too many or too bright")) found them too many or too bright. #Nword(nf.bivariate.at("Color blindness accessibility").negative) participants doubted that people with color blindness can read the bivariate maps. Still, #nword(fcell("SNR visibility | Bivariate range").positive) participants said that bivariate range makes the SNR easy to see, #nword(fcell("Voltage and SE both visible | Bivariate range").positive) liked having the voltage and its uncertainty in one map, and #nword(fcell("Aesthetics | Bivariate corners").positive) liked the look of bivariate corners. Learning also mattered: #nword(nf.bivariate.at("Learnability").positive) participants said that bivariate maps became easier with practice or that they could get used to them, while #nword(nf.bivariate.at("Learnability").negative) said that getting used to them takes time or may be hard. Marker
size was mainly criticized for its appearance
(#fcell("Aesthetics | Marker size").negative of
#fcell("Aesthetics | Marker size").n participants). #Nword(fdetail("Visual clutter | crowded or messy")) found the map crowded or messy, and #nword(fdetail("Visual clutter | would be with more electrodes")) more expected this with more electrodes. #Nword(fcell("Confusing scale direction | Marker size").negative) found it confusing or misleading that the largest rings, which attract the most attention, mark the least reliable electrodes. For HOP, #nword(fcell("Mistaken for time course | HOP").negative) participants said that the animation looks like voltage changing over time, and most comments on the
medium were negative, mainly because it cannot be printed.

Changes were suggested by #nf.n_participants_suggestions participants
(#sref("tab:suggestions")), most often to reverse the marker scale, so that large markers
show reliable electrodes (#nword(fsug("Marker size", "Reverse the scale")) participants).

#figure(
  image("figures/a305_intensity_distribution_figure.pdf", width: 100%),
  caption: [Open-ended feedback by theme and visualization. Each bar is one participant, colored by the median intensity of their comments on that theme. Numbers: participants who commented.],
  placement: top,
  scope: "parent",
) <fig:feedback>

= Discussion

== Uncertainty Kept the Pattern Readable but Did Not Help Integration

// Extra seconds per trial, from the basic topoplot's time and the percentage longer.
#let extra-time(task, key) = {
  let t = ntm.at(task)
  calc.round(float(t.basic_time) * float(t.at(key).trim("%")) / 100)
}

Participants could still recognize the pattern when uncertainty was added to the topoplot.
No design was significantly less accurate than the basic topoplot, but our study cannot show
that they are equally accurate. The designs also did not clearly help participants find the
region with the highest SNR. Earlier studies also found no single best design: the winner
changed with the task, even within one study @sanyal2009user @gschwandtner2016visual
@sterzik2025.

_Why did no design improve Task 2?_ The basic topoplot does not show the SE, yet
participants did as well with it as with the uncertainty designs. A likely reason is that
regions with a strong voltage often also have a high SNR, so following the voltage already
gives a good score. Showing the SE did change behavior: with the designs that draw the SE
itself, participants clicked other regions than with the basic topoplot, but these choices
were not better on average. With the CI map and HOP, they mostly clicked the same regions as
with the basic topoplot, so they probably followed the voltage. Participants also had little
time to learn the new designs, whereas they are used to plain topoplots. With practice, the
results may improve, as some participants said about the bivariate maps (@sec:feedback).

_Why was the peak region rarely found with any design?_ Participants avoided the edge of the
head, where #nc.peak_border_stimuli of the #nc.n_stimuli peaks lay (@sec:center-bias). In
#n2.p3_low_modal_n of the #n2.p3_n P3 stimuli, the most chosen region ranked only
#n2.p3_rank_min to #n2.p3_rank_max by SNR.

Uncertainty did cost time: every design was slower than the basic topoplot. A trial took
about #calc.round(float(ntm.task1.basic_time)) seconds with the basic topoplot, and
#extra-time("task1", "longer_min") to #extra-time("task2", "longer_max") seconds longer with
the uncertainty designs. This may be acceptable in a paper, where readers study a figure
closely. For a quick check of many maps, the basic topoplot may be enough.

== Preferences Diverged from Performance

Participants preferred the designs that leave the familiar voltage map intact. Participants
said they would rather use adjacent plots and the CI map in a publication or presentation,
and their feedback on these designs was mostly positive. The bivariate maps and marker size,
which recolor or cover the voltage map, were rated less helpful for comparison and less
appealing.

Opinions about HOP were mixed. It was rated more appealing than the basic topoplot, and
#nword(fdetail("Medium compatibility | suits talks or presentations")) participants said
that it suits talks or presentations. However, it cannot be printed, some participants found
it hard to read, and #nword(fcell("Mistaken for time course | HOP").negative) said that it
looks like voltage changing over time.

The preferred designs are juxtaposed and the less liked ones superimposed. This agrees with
two earlier uncertainty studies, in which all significant rating differences favored
juxtaposed maps (#sref("fig:lit-ratings")). Most existing tools, in contrast, add
uncertainty to the plot itself (@sec:missing), so they do not offer the layout that our
participants preferred. For performance, the evidence is mixed: when a task needed both the
value and its uncertainty, two of three studies with a significant difference favored
superimposed maps (#sref("fig:lit-layout")).

These preferences do not show which design works best, because performance hardly differed.
Other studies also found that people do not always prefer what works best: gradient plots
were best for judging probabilities but liked least @gschwandtner2016visual, and the
forecast display rated highest in a survey performed worst in a farming game
@greis2015investigating. In our study, the open-ended feedback suggests what shaped the
preferences: participants liked designs that are easy to read, and criticized the colors of
bivariate corners and the look of the markers
(@sec:feedback). Familiarity may also play a role, because experts tend to favor familiar
visualizations @sterzik2025.

== Participants Avoided the Edge of the Head

The center bias has two possible explanations, which our study cannot separate. Participants
may have avoided the edge regardless of the data. In one study, people marked cells in an
empty 5 × 5 grid and generally preferred the inner cells to those at the edge, whether or
not they were playing against someone @falk2009subjective. The other explanation is that, as
EEG researchers, they did not trust peaks at the edge of the head. Between electrodes, the
map is interpolated from measurements on all sides, but beyond the outermost electrodes it
is extrapolated, which is less reliable. Designs could show this, for example by marking the
extrapolated area. Future studies of topoplot reading should balance target positions
between the center and the edge.

== Recommendations

@tab:recommendations summarizes when to use each design, its strengths and drawbacks, and
the changes participants suggested. Because performance hardly differed, the recommendations
rest mainly on completion time, ratings and open-ended feedback. Two general rules follow:
keep the familiar voltage map intact, and do not mix uncertainty into the voltage color
scale.

#figure(
  {
  set text(size: 8pt)
  set par(justify: false)
  set list(indent: 0pt, body-indent: 3pt, spacing: 3pt)
  table(
    columns: (auto, 1.1fr, 1.12fr, 1.25fr, 1.2fr),
    align: left,
    stroke: none,
    inset: (x: 3pt, y: 2.2pt),
    table.hline(),
    table.header([*Design*], [*Recommended use*], [*Strengths*], [*Drawbacks*], [*Suggested changes*]),
    table.hline(stroke: 0.5pt),
    [Basic topoplot],
    [Uncertainty shown elsewhere; quick pattern comparison],
    [- Fastest in both tasks

     - Easy to understand],
    [- Shows no uncertainty],
    [–],
    table.hline(stroke: 0.25pt + luma(200)),
    [Adjacent plots],
    [Default for papers and reports],
    [- Easy to understand
     - Voltage and SE both visible],
    [- Two maps to compare
     - Unreliable regions can stand out],
    [- Reverse the SE color scale (#fsug("Adjacent plots", "Reverse"))
     - Add a third map: SNR (#fsug("Adjacent plots", "Add a third"))],
    table.hline(stroke: 0.25pt + luma(200)),
    [Bivariate corners],
    [Not recommended],
    [- Look liked by some],
    [- Slowest in both tasks
     - Hardest to understand

     - Colors hard to match to legend

     - Hard to make colorblind-friendly],
    table.cell(rowspan: 2)[For both bivariate maps:
     - Show next to a voltage map (#fsug("Bivariate maps", "Show them"))
     - Use more distinct colors (#fsug("Bivariate maps", "Use very distinct"))],
    table.hline(stroke: 0.25pt + luma(200), end: 4),
    [Bivariate range],
    [When one map must show where the SNR is high],
    [- High SNR easy to see
     - Voltage and SE in one map],
    [- Hard to understand
     - Changes the voltage colors
     - Hard to make colorblind-friendly],
    table.hline(stroke: 0.25pt + luma(200)),
    [Marker size],
    [When one map must keep the voltage colors],
    [- Keeps the voltage colors
     - Easy to understand],
    [- Least appealing
     - Markers cover and crowd map
     - Largest markers show high SE],
    [- Reverse the marker scale (#fsug("Marker size", "Reverse"))
     - Change marker type or color (#fsug("Marker size", "Change"))
     - Scale markers with the SNR (#fsug("Marker size", "Scale"))],
    table.hline(stroke: 0.25pt + luma(200)),
    [CI map],
    [To show a range of plausible maps; state that it is ±1 SE],
    [- Easy to understand
     - Often preferred],
    [- Three maps need space],
    [- Make the mean map larger (#fsug("CI map", "Make the mean"))
     - Show in one row or animate (#fsug("CI map", "Place"))],
    table.hline(stroke: 0.25pt + luma(200)),
    [HOP],
    [Talks; say that all frames show the same time point],
    [- Appealing
     - Suits talks],
    [- Cannot be printed
     - Can look like a time course

     - Hard to understand for some],
    [- Slow the animation down (#fsug("HOP", "Slow"))],
    table.hline(),
  )
  },
  kind: table,
  caption: [When to use each design, based on completion times, ratings and feedback. All uncertainty designs were slower than the basic topoplot in both tasks. In parentheses: participants suggesting the change.],
  placement: top,
  scope: "parent",
) <tab:recommendations>

= Limitations <sec:limitations>

_Setting._ Participants were a self-selected online sample and used their own screens, so
display size and color rendering varied. The tasks were controlled and do not reproduce full
EEG/ERP analysis workflows, so the study is not a real-world case study @sedlmair2012design.
Participants also saw each design only briefly and without training. Performance after
practice may differ.

_Stimuli._ The stimuli were #nc.n_stimuli ERP topographies, ten per pattern. The conclusions
generalize to new stimuli only as far as these represent the topographies that researchers
encounter. Most peaks lay on the edge of the head (@sec:center-bias), which limits the hit
rates.

_Standard error of the stimuli._ The SE came from ERP CORE's averaged ERPs
@kappenman2021erp. For P3 and MMN, it used a different reference than the voltages, and for
MMN the SEs of the two conditions were subtracted instead of combined. The SE was therefore
about 1.5 times too large for P3, 1.8 times too small for MMN, and correct for N170
(#sref("tab:se-reference")). The comparison of designs is still fair, because all designs showed the same SE and the answers were scored with it. For P3 and MMN, however, participants judged an uncertainty that differed from the real one: with the correct SE, the region with the highest SNR would have been another one in 8 of the 30 stimuli.

_Ratings._ The visualizations were listed in the same order in every rating item, with the
basic topoplot last. Position effects therefore cannot be separated from differences between
designs, and this affects the basic topoplot, the reference for all comparisons.

_Corner palette._ Our colors only approximate the palette that Bernard et al. rated. They
also rated it for black backgrounds, whereas our stimuli used a white one. We expect little
effect of the background, because it touches only the edge of the head, but we cannot rule
it out.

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

_HOP animation._ Our HOP did not show the uncertainty exactly as it should, for two reasons.
First, it faded smoothly from one outcome to the next, and the mixed frames in between vary
less than real outcomes @ehlschlaeger1997visualizing. The animation therefore understated
the uncertainty (0.87 SE on average instead of 1 SE). Second, we drew the outcomes
independently at every electrode, while neighboring electrodes in real EEG are strongly
correlated @luck2014introduction. The maps therefore showed small patches that real data
would not show. Both problems can be fixed: a different weighting of the two outcomes keeps
the full spread in every frame @ehlschlaeger1997visualizing, and averages of resampled
single trials keep the correlation (Figure~1f). #sref("tab:hop-implementations") compares
our animation with earlier HOPs.

_Exploratory analyses._ The center-bias analysis was not planned. It should be confirmed
with stimuli whose peaks are balanced between the center and the edge.

= Conclusion <sec:conclusion>

Uncertainty can be added to EEG/ERP topoplots without measurably impairing pattern
comparison. However, none of the six designs helped participants find the region with the
highest signal-to-noise ratio, and all of them cost time. Participants preferred designs
that leave the familiar voltage map intact, adjacent plots and the CI map, over designs that
recolor or cover it. Because performance hardly differed, we follow these preferences and
recommend showing uncertainty next to the voltage map rather than inside it.

// TODO before submission: add the two bivariate maps to the public UnfoldMakie docs
// (uncertain_topo.jl); on 29 Dec 2026 they showed only four designs. PR #427 alone is not enough.
We implemented all six designs in our open-source Julia package _UnfoldMakie.jl_
@mikheev2025unfoldmakie, so researchers can use them with their own data.

Future studies should test the designs after practice, balance peak positions between the
center and the edge of the head, and evaluate uncertainty displays in real analysis
workflows.

#heading(numbering: none)[Supplementary Material]

The supplement has seven sections:

+ Evidence that uncertainty is often missing from publications, software that can show it,
  and evaluations of 2D uncertainty visualizations
+ Studies of juxtaposed and superimposed maps
+ Interviewed experts, interview guide, and interview codes
+ Data quality checks and sensitivity analyses
+ Survey materials: bivariate color maps, HOP animation, standard errors of the stimuli,
  Task~2 response grid, and rating items
+ Statistical models, Task~2 robustness checks and hit rates, and completion time
+ Detailed ratings, codebook of the open-ended feedback, and suggested design changes

// References are generated automatically from refs.bib by the journal template.
// TODO: Add and cite all manuscript references.

#heading(numbering: none)[Acknowledgments]

Funded by the Deutsche Forschungsgemeinschaft (DFG, German Research Foundation) --
Project-ID 251654672 -- TRR 161, and the Emmy Noether Programme -- Project-ID 538578433.

#heading(numbering: none)[Ethics Statement]

The interviews and the survey were approved by the local ethics committee of the University
of Stuttgart (27 November 2025). The interviewed experts gave informed consent orally, on
the recording. The survey participants gave informed consent online, before the
questionnaire.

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
