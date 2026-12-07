---
id: "srinivasan2018whats"
title: "srinivasan2018whats"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/srinivasan2018whats.pdf"
source_sha256: "9c9bbdfa0c7529bc05551f76b6b247aca28b5ccc6d7bdba6e463f08cbfea0f2d"
extraction_format: 1
---

# srinivasan2018whats — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
What’s the Difference?: Evaluating Variants of Multi-Series
             Bar Charts for Visual Comparison Tasks

<a id="p001-b002"></a>

<!-- p001-b002 -->
Arjun Srinivasan1 Matthew Brehmer2 Bongshin Lee2 Steven M. Drucker2

<a id="p001-b003"></a>

<!-- p001-b003 -->
1Georgia Institute of Technology                                                               2Microsoft Research

<a id="p001-b004"></a>

<!-- p001-b004 -->
Atlanta, GA, USA                                                                               Redmond, WA, USA

<a id="p001-b005"></a>

<!-- p001-b005 -->
arjun010@gatech.edu               {mabrehme, bongshin, sdrucker}@microsoft.com

<a id="p001-b006"></a>

<!-- p001-b006 -->
ABSTRACT                                                                                       (a) Grouped Bar Chart (GB)  (b) Difference Chart (D)

<a id="p001-b007"></a>

<!-- p001-b007 -->
An increasingly common approach to data analysis involves
using information dashboards to visually compare changing
data. However, layout constraints coupled with varying levels
of visualization literacy among dashboard users make facili-
tating visual comparison in dashboards a challenging task. In
this paper, we evaluate variants of bar charts, one of the most
prevalent class of charts used in dashboards. We report an
online experiment (N = 74) conducted to evaluate four alterna-
tive designs: 1) grouped bar chart, 2) grouped bar chart with
difference overlays, 3) bar chart with difference overlays, and
4) difference chart. Results show that charts with difference
overlays facilitate a wider range of comparison tasks while
performing comparably to charts without them on individual
tasks. Finally, we discuss the implications of our ﬁndings,
with a focus on supporting visual comparison in dashboards.

<a id="p001-b008"></a>

<!-- p001-b008 -->
ACM Classiﬁcation Keywords                                                                     (c) Grouped Bar Chart with    (d) Single Bar Chart with
H.5.2. Information Interfaces and Presentation (e.g. HCI):                                     Difference Overlays (GB+D)  Difference Overlays (SB+D)
Graphical user interfaces (GUI).
                                                                                               Figure 1. Four chart designs evaluated as part of our online experiment,
Author Keywords                                                                                showing quarterly sales over two years (2015 and 2016).
Visual comparison; visualization dashboards; task-based
evaluation; online experiment.                                                                 and their viability in the context of information dashboards
                                                                                               intended for non-experts.
INTRODUCTION
Comparison is integral to the analysis of data, in forming hy-                                 In describing their experience of designing dashboards with
potheses as well as conﬁrming or refuting them [4, 28, 33].                                    start-up companies and institutions, Froese and Tory [15]
Accordingly, comparison has long been an active topic of re-                                   quote users of Youneeq [35], one of the many dashboard appli-
search in the visualization community [18]. Researchers and                                    cations on the market today. These stories explicitly highlight
practitioners have developed techniques that allow people to                                   the need to visually compare aspects of the data: one dash-
make comparisons, including serendipitous comparisons that                                     board user said “I want to compare the most important [Key
would have otherwise not been made absent a visual represen-                                   Performance Indicators] for visitors who use the recommen-
tation of the data. Many of these techniques are speciﬁc to                                    dations with those who do not.” while another said “I want
particular application domains and data types, and intended                                    to compare the trafﬁc of the user during summer 2015 versus
for experts. However, there are many other techniques that are                                 summer 2014.” Unfortunately, it is not always possible to com-
domain-agnostic and appropriate for casual or infrequent use,                                  pare these values directly within a single chart; these values
intended for those with varying levels of visualization literacy.                              may be represented in separate charts, pages, and tabs, or they
In this paper, we investigate this latter group of techniques                                  may only be visible following some interactive conﬁguration.

<a id="p001-b009"></a>

<!-- p001-b009 -->
Permission to make digital or hard copies of all or part of this work for personal or         Given the prevalence of bar charts in dashboards, we inves-
 classroom use is granted without fee provided that copies are not made or distributed         tigate the efﬁcacy of variations of multi-series bar charts for
 for proﬁt or commercial advantage and that copies bear this notice and the full citation      comparison tasks, through an online experiment using four
 on the ﬁrst page. Copyrights for components of this work owned by others than the             visualization designs (Figure 1) with 74 participants. One
 author(s) must be honored. Abstracting with credit is permitted. To copy otherwise, or        of these design variants, a grouped bar chart containing two
 republish, to post on servers or to redistribute to lists, requires prior speciﬁc permission  series (Figure 1a), appears often in dashboards and is likely
 and/or a fee. Request permissions from permissions@acm.org.                                   to be familiar to most readers. Meanwhile, our difference
 CHI 2018, April 21–26, 2018, Montréal, QC, Canada                                             chart (Figure 1b) is a variation of the difference bar chart (Fig-
                                                                                               ure 2b), which also appears often in dashboards; our variant
© 2018 Copyright held by the owner/author(s). Publication rights licensed to ACM.
 ISBN 978-1-4503-5620-6/18/04. . . $15.00
DOI: https://doi.org/10.1145/3173574.3173878

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
uses mark lines instead of bars to explicitly encode the differ-   Comparing values can also be facilitated via the interactive ma-
ences between corresponding values in the two series. The          nipulation across juxtaposed views [24], such as via brushing
remaining two variants were hybrid versions of the former          and linking (e.g., [6, 19]), rearrangement and alignment (e.g.,
two: a grouped bar chart and a single bar chart superimposed       [2, 10]), and linked view navigation (e.g., [13, 26]). We do
with difference overlays (Figure 1c, d). Our results suggest       not consider interactive approaches to facilitating comparison,
that charts with difference overlays facilitate a wider range of   as the forms interaction vary considerably across dashboard
comparison tasks than the charts without them, performing          applications, and some usage contexts preclude interaction
comparably to the grouped bar chart and difference chart on        altogether (e.g., a dashboard shown on an ambient display or
the comparison tasks for which those charts are better suited.     during a live presentation).

<a id="p002-b002"></a>

<!-- p002-b002 -->
The primary contribution of this paper is a systematic investi-    In this paper, we constrain our scope to the forms of visual
gation of bar chart design variants according to four different    comparison commonly performed within a single view. Specif-
tasks and two types of multi-series data, with the results of      ically, we compare juxtaposition and explicit encoding, as well
this investigation having actionable implications for the de-      as two hybrid forms that combine each of the two approaches
sign of information dashboards. Based on both participants’        with superposition.
quantitative responses and subjective feedback, we discuss
key observations regarding difference overlays, highlighting       Task-Based Evaluation of Visualization Design Choices
both their pros and cons along with design implications for        Our evaluation draws from and continues a line of research
their use in the context of information dashboards. In addition,   that aims to experimentally identify effective visualization
we discuss potential research directions and how difference        design choices, including laboratory experiments with human
overlays can enhance both the dashboard design process and         subjects [7] and more recent online experiments involving
how an audience consumes a dashboard.                              crowd workers [3, 20].

<a id="p002-b003"></a>

<!-- p002-b003 -->
RELATED WORK                                                       Methodologically, our work bears similarity to previous work
Our evaluation of design variants of multi-series bar charts for   that identiﬁes a set of tasks relevant to a particular datatype,
comparison tasks draws from existing classiﬁcations of visual      and then evaluates visualization design alternatives in terms of
comparison design choices, previous task-based evaluations,        how well people can perform these tasks, typically using the
and previous perceptual studies involving bar charts.              metrics of task completion time and error rate. For instance,
                                                                   Albers et al. [1] evaluated several visualization design alterna-
Visualization Design for Comparison                                tives for the combination of quantitative time-series data and
Gleicher [17] proposes several considerations for visual com-      visual aggregation tasks, such as determining the average value
parison: comparative elements comprised of actions and tar-        within a particular span of time. Similar recent studies include
gets, challenges and strategies pertaining to scalability and      an evaluation of four alternative small multiple glyph designs
data complexity, and designs. In this paper, we focus on com-      for time-series data and three tasks [16], and an evaluation of
parative elements and designs; we do not explicitly address        design variants of scatterplots for high-cardinality quantitative
scalability and varying levels of data complexity in our study.    data and a dozen tasks [27]. Analogously, we evaluate four
Gleicher’s design classiﬁcation for visual comparison consists     design variants of multi-series bar charts for the combination
of three categories: juxtaposition, or placing separate compari-   of categorical or ordinal count data and six comparison tasks.
son targets adjacent to one another (e.g., juxtaposing values
from multiple series in a grouped bar chart); superposition,       Some previous work explicitly includes comparison tasks
or overlaying comparison targets within the same coordinate        within the scope of their evaluation, albeit with datatypes
space (e.g., overlaying data points having different categorical   and design alternatives that differ from the those considered
values within the same scatterplot); and explicit encoding, or     in our current work. For example, Javed et al. [21] evalu-
computing derived values between corresponding compari-            ated four design alternatives for the combination of multiple
son targets (e.g., William Playfair’s classic chart depicting the  time-series data and three tasks – slope identiﬁcation, value
trade balance of England over time, derived from calculating       discrimination, and value comparison tasks.
the difference between imports and exports [9]).
                                                                   Finally, the evaluation of design alternatives for visual compar-
Munzner [24] proposes a similar classiﬁcation for faceting data    ison also arises in the context of visualization design studies,
into separative views and speciﬁes two forms of juxtaposition:     which are often highly speciﬁc to an application domain. One
multiview visualization (same data, different encodings) and       relevant recent example is a design study involving the com-
small multiple visualization (different data, same encoding).      parison of energy consumption values from a portfolio of
                                                                   buildings over time [5], where multi-series bar charts and jux-
Both Gleicher [17] and Munzner [24] remark that it is cer-         taposed bar charts were among the design choices considered.
tainly possible to compare values by animating or navigating       However, evaluation in visualization design studies tends to
between comparison targets, however this places a demand on        differ methodologically from domain-agnostic experimental
working memory; it is typically easier to compare values that      approaches such as our own, with a greater propensity toward
are concurrently visible within the same display [24]. Conse-      qualitative evaluation with target users and project stakehold-
quently we do not consider designs that involve animating or       ers that have substantial domain expertise.
navigating between multiple charts.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Evaluating Alternative Bar Chart Designs                            for each level of an ordinal attribute, a categorical attribute, or
Skau et al. [29] recently evaluated several design alternatives     both, represented as bar charts, which were indeed the most
of a single-series bar chart, in which the alternatives featured    common chart type used.
different illustrative embellishments typically encountered in
infographics. Their evaluation measured performance with            We observed that bar charts were commonly used to show
respect to two tasks: reading the value of a single bar and         values across months or quarters, while sorted bar charts were
comparing values between bars. Though our work does not             typically used to show categories ranked in descending or
consider bar charts’ illustrative embellishments, we do mea-        ascending order (e.g., a bar chart depicting top 10 salesmen
sure how well people can compare values between bars, albeit        based on the number of product units they sold in a given year,
in design variants of the multi-series bar chart.                   sorted in descending order). In the former subset of charts
                                                                    showing values across months or quarters, the same categories
Most closely related to our work is an evaluation of how well       persist across series in the same order. However, in the latter
people can compare the height of bars appearing in single-          case, each year might not contain the same categories (e.g.,
series and stacked bar charts [32], where Talbot et al. varied      employees might leave or new employees might join) nor may
the distance of the comparison targets and the number of            the order persist. This addition, removal, or reordering of
distractor bars (bars not involved in the speciﬁed comparison)      categories between series is a discrepancy that may not be
across four separate experiments. In contrast, we examine           obvious if the data is shown in separate charts or values for
a broader range of comparison tasks for variants of multi-          categories are aggregated as a single chart.
series bar charts; our study conditions have a ﬁxed number of
distractor bars, a choice motivated by the data and constraints     Dashboards typically included interactive toggles for display-
speciﬁed in the next section.                                       ing a series of values. When multiple series were selected, one
                                                                    common approach used by the dashboards was to aggregate
CHARACTERIZATION OF INFORMATION DASHBOARDS                          the values for the selected series. However, this approach
To have a better understanding of the information dashboards        does not promote direct comparisons between the series since
used and needed in the real-world, we conducted informal            users need to repeatedly toggle the ﬁlters and mentally com-
interviews with product managers of Microsoft Power BI [22],        pute the differences. Other less common but perhaps more
who oversee the development of dashboards and dashboard             effective approaches for making comparisons between series
development applications. We also surveyed 68 publicly avail-       involved concatenating the series into a single bar chart or
able information dashboards listed on the Microsoft Power           using a grouped bar chart showing values for multiple years
BI partner showcase [23] and the Tableau public gallery [30].       by a speciﬁc category (both forms of juxtaposition [17]), or
These repositories present curated lists of customer (individual    displaying the net difference between corresponding values in
users and organizations) created dashboards developed using         two series as a difference bar chart (a form of explicit encod-
popular dashboard tools including Microsoft Power BI and            ing [17]); examples of these approaches are shown in Figure 2.
Tableau [31]. As selection criteria, we speciﬁcally looked for      Superposition, Gleicher’s third class of designs to support com-
dashboards that showed data for multiple years (series) and         parison, which in this case would correspond to overlaying
allowed selecting multiple series (for comparison).                 values within the same chart, was not a common approach.

<a id="p003-b002"></a>

<!-- p003-b002 -->
Data and Charts Appearing in Dashboards                             Constraints on Chart Design Imposed by Dashboards
One of the recurring themes that arise from the discussions         From the survey of dashboards and discussions with product
with product managers was a question often posed by many            managers, we identiﬁed the following design constraints for
dashboard users: “What’s changed?" referring primarily to           comparing values across multiple series within the context of
changes in data values, such as in the example described in         information dashboards.
the introduction of this paper. (Note that product managers’
statements were based on both the feedback they gathered                 (a)
during discussions with dashboard users and the recorded
usage patterns of dashboard applications.)                          (b)       (c)

<a id="p003-b003"></a>

<!-- p003-b003 -->
The product managers acknowledged that while dashboards             Figure 2. Examples from our survey: (a) a bar chart with concate-
are useful for displaying summaries of data at a single point       nated series, (b) a difference bar chart explicitly encoding year-over-year
in time, they often lack context, such as whether the values        changes, and (c) a grouped bar chart showing values for two series.
shown are better, worse, or similar relative to a previous state
of the data. They further stated that charts displaying quantita-
tive data across categorical values (e.g., regions, product types)
and ordinal values (e.g., months, quarters) were the most com-
monly visualized form of data across dashboard users, and
that this data was typically represented using bar charts.

<a id="p003-b004"></a>

<!-- p003-b004 -->
The data used in these dashboards spanned the domains of
sales, energy, and healthcare, among others. We encountered
many dashboards (55/68) that featured data similar to what the
product managers had described: quantitative values reported

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Explicit Encoding Approaches Preclude Other Tasks                  and different derived values for explicit encoding, we explored
While comparison tasks are important, it is essential that the     design variations that encompassed alternative difference mark
dashboards still support basic value identiﬁcation tasks. In       types (e.g., tick, bar, text), explicit annotations to highlight
designs that solely represent derived values for the purpose       new or old categories in the varying categories condition (e.g.,
of comparison (e.g., Figure 2b), it can be difﬁcult to identify    stroke, bolded labels), and alternative encoding channels such
original non-derived values from individual series, particularly   as hue and lightness along diverging and continuous scales.
if derived values have been normalized to a percentage scale.      We then decided to constrain our scope in two ways. First,
                                                                   we ﬁxed how the categories were sorted: in the Constant cate-
Juxtaposition Approaches are Limited by Space                      gories condition, the months were displayed in chronological
Information dashboards typically contain multiple charts ar-       order from left to right; in the Varying categories condition,
ranged to ﬁll a display. This ﬁxed layout implies that it may      the categories were ordered by their target series value. This
not always be feasible to dynamically add additional charts or     difference in ordering between the two data conditions reﬂects
increase the size of an existing chart to facilitate comparisons.  two common types of charts encountered in our survey: a bar
Accordingly, juxtaposition-based design choices such as small      chart ordered by categories or one ordered by values from
multiples or concatenated views may not be feasible if they        highest to lowest. Second, we selected only one derived value:
require additional space.                                          the computed difference between corresponding values from
                                                                   the target series to the source series; we had initially also con-
Varying Levels of Visualization Literacy Among Users               sidered percentage change, rank change, and absolute change,
A product manager who leads a team that works exclusively on       among others.
designing dashboards based on customer requests emphasized
that dashboard consumers have varying levels of visualization      Given the design constraints discussed in the previous section
literacy, and both dashboard designers and consumers are ac-       and informed by our review of existing dashboards, we arrived
customed to a small set of familiar chart types. Consequently,     at four chart designs. Altogether, these four chart designs
variants of familiar chart types are preferred to introducing      allowed us to study and quantify the potential beneﬁts and
novel visual encodings. For example, if a single bar chart is      drawbacks of combining juxtaposition, explicit-encoding, and
used to represent values for one series, a variation of a bar      superposition based approaches to comparison.
chart such as a concatenated, grouped bar chart, or derived
difference bar chart would be preferred for comparing values       Grouped Bar Chart (GB): One of the most familiar charts
across multiple series, too.                                       that we encountered in our survey, the grouped bar chart is
                                                                   an instance of a juxtaposition-based design (Figure 2c). As
ONLINE EXPERIMENT                                                  shown in Figure 1a, the blue bars corresponded to values from
With the design constraints mentioned above in mind, we            the target series while the orange bars corresponded to values
explored variants of bar charts by conducting an online experi-    from the source series. We opted to use a grouped bar chart
ment to investigate how alternative bar chart designs support      instead of a concatenated bar chart since comparisons are
comparison tasks with two types of data.                           likely to be more accurate with no distractor bars in between
                                                                   corresponding values [32].
Two Data Conditions
The two data conditions that we considered involved the na-        Difference Chart (D): The chart shown in Figure 2b is an
ture of the categories: Constant categories, in which the 12       example of a difference bar chart, which is an instance of an
categories corresponded to the months of the year; and Vary-       explicit encoding-based design that encodes derived values.
ing categories, in which the 12 categories corresponded to         A notable feature of this design is that the bars diverge from
12 U.S. States, selected at random. In the latter condition,       the x-axis, as the difference between corresponding values
we also randomly selected two or three states and assigned         across the two series can be negative. In our implementation
their target-series values to NA; we then selected two to three    (Figure 1b), we represented the derived values not as bars
other categories at random and assigned their source-series        but as purple horizontal lines, so as to be consistent with the
values to NA. This choice reﬂects the common scenario of           difference overlays shown in the two overlay chart designs
missing data, of instances where cross-series comparisons are      (Figure 1c, d). Though we did encounter difference bar charts
not possible. As an example, consider a sales manager review-      in our survey, recall the design constraint discussed above
ing the year-over-year sales revenue generated by her top-10       in which explicit encoding-based designs such as these are
performing salespersons; some of these salespersons may be         undesirable due to a viewer’s inability to retrieve the original
in the ranking two years in a row, while others may not; others    absolute values from either series. We therefore included this
still might have left or joined the company in the second year,    chart design as a baseline condition that we could evaluate
and thus some data is unavailable in these cases.                  relative to the two overlay conditions.

<a id="p004-b002"></a>

<!-- p004-b002 -->
Four Chart Design Conditions                                       Single Bar Chart with Difference Overlays (SB+D): This
Inspired by the classiﬁcation by Gleicher [17], we considered      chart combines explicit encoding and superposition, in that we
many ways of implementing juxtaposition, explicit encoding,        overlay differences from the source series to the target series
and superposition (overlay) for multi-series bar charts. We ini-   over a single bar chart representing values from the target
tially considered more than 20 alternative designs. In addition    series (Figure 1d). This chart is a novel design that we did
to the design variations with different category sorting choices   not encounter in our survey. Since the bars and difference

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
overlays appear on a common scale, both the target series                                                                      Difference
values and the differences can be observed directly; the source                                                                   overlay
series values require adding or subtracting a difference value
from its corresponding target series value.                          Figure 3. Example of a single bar chart with difference overlays (SB+D)
                                                                     displaying Varying categorical data. Blue bars represent values in the
Grouped Bar Chart with Difference Overlays (GB+D):                   target series (2015), and are sorted in descending order by value from
The ﬁnal chart design used in our study combines explicit            left to right. Difference overlays are shown only for categories that ap-
encoding, juxtaposition, and superposition in that we add            pear in both series. HI, IL, and GA have values only in 2014, and WA,
difference overlays to values from both the target series and        NY, and CA have values only in 2015.
the source series (Figure 1c). This too is a novel design; it
also has the most information encoded of all the chart design        Given this task speciﬁcation, we asked participants to perform
conditions, with values from both series and their derived           multiple trials of four different comparison tasks. However,
differences being directly encoded.                                  some of these tasks were either impossible or trivial with some
                                                                     of these combinations, and thus we did not ask participants
Note that in the Varying categories data condition, the dif-         to perform all four tasks with all (4x2) combinations of chart
ference chart and difference overlay charts (Figures 1b, c, d)       design condition and data condition. In Table 1, we provide a
showed difference values only for the six categories that had        brief deﬁnition of each task, an example of the exact instruc-
values in both series, as shown in Figure 3. To clearly dis-         tion text shown to participants, and an indication of the chart
ambiguate series values from differences shown by the mark           design and data conditions where the task was performed.
lines, we offset the mark lines a little to the left of the bars to
highlight that they are changes compared to source series and        Participant Recruitment and Compensation
not the values of the source series itself.                          We recruited 76 participants via email from across Microsoft’s
                                                                     mailing list containing employees who design, develop, or use
Data Generation                                                      visualization and dashboard applications. Data for two partici-
We used representative yet synthetic two-series data through-        pants were later discarded (discussed in the following section),
out our study. For each trial, we generated 12 pairs of quanti-      resulting in 74 participants between the ages of 25 and 60
tative values selected at random between 0 and 200, one for          (21 female, 51 male, 2 undisclosed). Out of the 36 partici-
each category to be displayed in a bar chart; for each pair, one     pants who self-reported their job description, 22 were software
value corresponded to a target series associated with a single       developers, 9 were managers, and 5 were sales representatives.
year, while the other value corresponded with a source series,
the preceding year.                                                  All participants who completed the study received a $5 gift
                                                                     card for their time. To motivate participants to do their best,
Task Speciﬁcation                                                    we rewarded the participant who achieved the best perfor-
There are many visualization task classiﬁcations that include        mance (considering task accuracy and completion time) for
comparison [4], though they differ with respect to the granu-        each chart design condition, with a $25 gift card. To promote
larity or scope of the comparison, and whether comparison is         study participation, we rewarded two participants, selected at
the means by which some higher-level goal is accomplished,           random regardless of their performance, with a $100 gift card.
or if comparison is an end goal in itself. According to the
task typology of Brehmer and Munzner [4] and its later ex-           Procedure
tension [24], comparison is an action that involves two or           The web-based study followed a within-subjects design in
more targets, and comparison may occur in the context of             which each participant performed all relevant tasks with all
various forms of visual search and higher-level actions, such        four chart design conditions and two data conditions.
as discovery or presentation.
                                                                     The study consisted of seven phases. Phases 2-5 were repeated
Gleicher [17] recently built upon the notion of actions and          four times (one for each chart design condition). For each
targets in an effort to more precisely describe the process of vi-   chart design condition, phases 3-5 were repeated twice (one
sual comparison; he distinguishes between explicit and implicit
comparison targets as well as six abstract comparison actions:
identifying relationships between items, measuring these rela-
tionships, dissecting these relationships to understand their na-
ture, connecting multiple relationships, contextualizing these
relationships, and communicating these relationships. The
tasks in our study focus primarily on identifying and measur-
ing relationships between explicit and implicit targets; with
respect to multi-series bar charts and the data described above,
this translates to comparing the values within and across series:
identifying extreme values, identifying and measuring maxi-
mum changes, and identifying categories that have a value in
only one of the two series.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
GB GB+D SB+D D

<a id="p006-b002"></a>

<!-- p006-b002 -->
Task                                    Example instruction text                                        CVC V CVCV

<a id="p006-b003"></a>

<!-- p006-b003 -->
T1a Identify extremes in target series  Click on the month with the minimum value for 2016              *     *     *

<a id="p006-b004"></a>

<!-- p006-b004 -->
T1b Identify extremes in source series  Click on the month with the maximum value for 2015              *     *     *

<a id="p006-b005"></a>

<!-- p006-b005 -->
T2 Identify maximum absolute change     Click on the state with the largest absolute change in value from 2015 to 2016 * * * * * * * *

<a id="p006-b006"></a>

<!-- p006-b006 -->
T3 Measure difference for a category    Enter the absolute change in value for April from 2014 to 2015  *** * ****

<a id="p006-b007"></a>

<!-- p006-b007 -->
T4a Identify categories only in target series Click on the states that have a value ONLY in 2016           *     *     *

<a id="p006-b008"></a>

<!-- p006-b008 -->
T4b Identify categories only in source series Click on the states that have a value ONLY in 2015           *     *     *

<a id="p006-b009"></a>

<!-- p006-b009 -->
Table 1. Task overview. A * indicates that participants completed one training and two testing trials for the speciﬁc combination of task (T1-T4), chart
(GB, GB+D, SB+D, D), and data condition (Constant or Varying). T1 could not be performed with D since original series values are not directly shown.
T1 was also not performed with V since charts in this condition were already sorted by target series value, where this task would be trivially easy.
Similarly, T4 could not be performed with D since both source and target series speciﬁc categories would lack difference marks, making it impossible
to differentiate the two. T4 was also not performed in C, since categories (months) maintained a ﬁxed presence.

<a id="p006-b010"></a>

<!-- p006-b010 -->
for each data condition). The order of the (4x2) conditions       7. Demographic information submission. Finally, we asked
and the relevant tasks were randomized for each participant.         the participant to provide us with demographic information
Screenshots from an entire study session are included as part        including her age, gender, education level, and job role
of the supplementary material.                                       before exiting the study.

<a id="p006-b011"></a>

<!-- p006-b011 -->
1. Introduction and consent. The participant began by reading     In summary, each participant performed a total of 87 trials (28
   about the study goals and compensation. She then consented     training, 56 testing, 3 guess checking) across 4 chart designs x
   to study procedure, which included a disclaimer indicating     2 data conditions, as indicated in Table 1.
   that responses would be timed and that demographic data
   (e.g., age, gender) would be collected.                        Hypotheses
                                                                  Our overall hypothesis was that charts with difference over-
2. Chart design introduction. We introduced the participant to    lays (GB+D) and (SB+D) facilitate more visual comparison
   one of the four chart designs, using the example of quarterly  tasks than exclusively explicit-encoding based charts (D) or
   sales over two years shown in Figure 1.                        exclusively juxtaposition-based charts (GB). We also hypoth-
                                                                  esized that the design featuring difference overlays without
3. Data introduction. We then introduced the participant to one   juxtaposition (SB+D) is superior to the design with juxtapo-
   of the two data conditions. For the varying data condition,    sition (GB+D), since for all tasks except tasks T1b, which
   we informed the participant that no difference marks for a     requires identifying source series values, SB+D will perform
   category (bar) in the chart indicates that the category did    better than GB+D due to the lower number of distractor bars
   not have a value in one of the two years.                      in SB+D, or bars not involved in the speciﬁed comparison.

<a id="p006-b012"></a>

<!-- p006-b012 -->
4. Training phase. We asked the participant to perform several    We had the following task-speciﬁc hypotheses:
   training trials of each task relevant to the current combi-
   nation of chart design and data. We informed the partici-      • H1. Difference overlays are just as good or better than
   pant that response time for the training trials would not be      juxtaposition alone for extreme value identiﬁcation tasks, at
   recorded, and that she should take as much time as neces-         least for the target series (T1): For T1a, GB+D and SB+D
   sary to ensure that she understands how to respond correctly.     will perform comparably to GB. For T1b, GB+D and GB
   We provided feedback on the participant’s responses each          will outperform SB+D, since source values require adding
   time she submitted a response. For each trial, we gave the        or subtracting the difference overlay value from the target
   participant three attempts to submit a correct answer. After      series value.
   three failed attempts, we showed the participant the correct
   answer and she proceeded to the next trial.                    • H2. Difference overlays are just as good or better than
                                                                     explicit encoding alone for the identiﬁcation of the maxi-
5. Testing phase. We presented the participant with an indica-       mum absolute change (T2): GB+D and SB+D will perform
   tion that the training was concluded, and that performance        comparably to D.
   on subsequent trials would be timed with no feedback pro-
   vided. The testing phase consisted of four to eight trials     • H3a. Difference overlays are just as good or better than
   (two for each task), depending on the combination of chart        explicit encoding alone for difference measurement (T3):
   design and data.                                                  SB+D and GB+D will perform comparably to D.
   To screen out participants that appeared to be blindly guess-
   ing or responding to trials as quickly as possible, we added   • H3b. Difference measurement is difﬁcult without explicit
   three trivial response tasks that appeared at random between      encoding (T3): GB will perform poorly relative to D, SB+D,
   test trials (with a maximum of one per chart design condi-        and GB+D.
   tion). These tasks required that the participant merely click
   on the bar corresponding to a speciﬁc category (e.g., “Click   • H4. Difference overlays are the best way to identify missing
   WA" or “Click Jan"). The two participants whose data we           values in either series (T4): GB+D and SB+D will outper-
   excluded failed to correctly perform these trivial tasks.         form GB. In GB+D and SB+D, a target series bar without a
                                                                     difference overlay indicates a value missing from the source
6. Preference speciﬁcation. We asked the participant to select       series. In GB+D alone, the reverse is true, while in SB+D,
   her most and least preferred chart design and to optionally       this is indicated by the absence of both a bar and an over-
   explain her choice in a text ﬁeld.                                lay. Without difference overlays, a value of ‘NA’ could be
                                                                     misinterpreted as a value of zero.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Completion Time (sec)                          Error Magnitude (%)

<a id="p007-b002"></a>

<!-- p007-b002 -->
Task                    Factor                             Test Statistic                    η p2            p           Test Statistic                p
T1a Identify extremes in target series         Chart Design
T1b Identify extremes in source series         Chart Design                             F2,146 = 2.769 .037                                              χ2 = 6
                                                                                                                                                          2,74

<a id="p007-b003"></a>

<!-- p007-b003 -->
F1.44,105.09 = 85.065 .538 ***                          χ2 = 30.184                  ***
                                                                                                                                              2,74

<a id="p007-b004"></a>

<!-- p007-b004 -->
Chart Design F2.66,194.42 = 109.282 .600 *** F3,511 = 12.171 ***

<a id="p007-b005"></a>

<!-- p007-b005 -->
T2  Identify maximum absolute change           Data                                     F1,73 = 48.197 .398 *** F1,511 = 64.801 ***

<a id="p007-b006"></a>

<!-- p007-b006 -->
Chart * Data                          F2.68,198.31 = 9.6 .122 *** F1,511 = 11.744 ***

<a id="p007-b007"></a>

<!-- p007-b007 -->
Chart Design                          F2.87,209.71 = 77.603 .515 ***                          F3,511 = 1.704
                                                    Data
T3  Measure difference for a category                                                   F1,73 = 18.722 .204 *** F3,511 = 26.069 ***
                                               Chart * Data
                                                                                     F2.84,207.11 = 12.068 .142 ***                          F3,511 = 0.084

<a id="p007-b008"></a>

<!-- p007-b008 -->
T4a Identify categories only in target series  Chart Design                          F1.62,117.99 = 19.857 .214 ***                                χ2 = 2.246
                                                                                                                                                    2,74

<a id="p007-b009"></a>

<!-- p007-b009 -->
T4b Identify categories only in source series Chart Design                                    F2,146 = .729 .010                                   χ2 = 3.350
                                                                                                                                                    2,74

<a id="p007-b010"></a>

<!-- p007-b010 -->
Table 2. Effects of Chart Design and Data conditions on average completion time and error magnitude for each task (*** = p < .001).

<a id="p007-b011"></a>

<!-- p007-b011 -->
Constant                                          Varying

<a id="p007-b012"></a>

<!-- p007-b012 -->
slowest         fastest

<a id="p007-b013"></a>

<!-- p007-b013 -->
SB+D                     SB+D                                        D

<a id="p007-b014"></a>

<!-- p007-b014 -->
D               GB  D                         GB     D  GB+D  SB+D        GB  SB+D          GB

<a id="p007-b015"></a>

<!-- p007-b015 -->
GB+D                     GB+D                                        GB+D

<a id="p007-b016"></a>

<!-- p007-b016 -->
(T2)                     (T3)                        (T2)                   (T3)

<a id="p007-b017"></a>

<!-- p007-b017 -->
GB       GB+D SB+D           GB         SB+D             GB         SB+D              SB+D
                                                                                                                 GB+D                        GB+D                         GB+D
T1a: Identify extremes in target series T1b: Identify extremes in source series
                                                                                                                                                                            GB
                                                                                              (T1a)              (T1b)                       (T4a)
                                                                                                                                                                          (T4b)

<a id="p007-b018"></a>

<!-- p007-b018 -->
Figure 5. Pairwise relations for average completion time of individual
                                                                                     tasks. Arrows indicate that the source is signiﬁcantly faster than the
                                                                                     destination. Designs aligned vertically are ordered top to bottom from
                                                                                     fastest to slowest, but these differences are not signiﬁcant.

<a id="p007-b019"></a>

<!-- p007-b019 -->
T2: Identify maximum absolute change T3: Measure difference for a category

<a id="p007-b020"></a>

<!-- p007-b020 -->
T4a: Identify categories in target series T4b: Identify categories in source series  T4 (identifying categories in only one series), while we per-
                                                                                     formed a two-way repeated measures ANOVA for T2 (identify-
    GB GB+D SB+D                        D                                            ing the maximum change) and T3 (measuring differences); we
                                                                                     performed a log-transformation to the completion time values
Figure 4. Means of task completion times (in seconds) for each task and              in cases where they did not follow a normal distribution.
chart design condition. Error bars represent standard errors.
                                                                                     Table 2 summarizes how the factors of chart design affect
RESULTS                                                                              completion time; for T2 and T3, we also summarize the effect
For each combination of chart design condition, data con-                            of data condition and the interaction between chart design
dition, and relevant task, participants completed two trials.                        and data conditions. In cases where the sphericity assumption
Accordingly, we used the average of the two repetitions in our                       was violated, we report values with a Greenhouse-Geisser
analysis of task completion time and error.                                          correction. We report partial eta-squared (ηp2), a measure of
                                                                                     effect size, where 0.01 is a small effect size, 0.06 is medium,
                                                                                     and 0.14 is large [8]. Figure 5 shows a summary of Bonferroni-
                                                                                     adjusted post-hoc comparisons.

<a id="p007-b021"></a>

<!-- p007-b021 -->
Task Completion Time                                                                 Accuracy
The time to complete a trial was measured from when the chart                        The magnitude of error for a trial was computed based on the
and corresponding task were displayed until the participant                          following calculation:
clicked the “Submit” button. Task completion times as a
function of chart design condition are shown in Figure 4.                                     Error % =  |ParticipantResponse − CorrectResponse|                   × 100

<a id="p007-b022"></a>

<!-- p007-b022 -->
We performed a one-way repeated-measures ANOVA for the                                                                       Correct Res ponse
analysis of completion time for T1 (identifying extremes) and
                                                                                     The range of responses varied across tasks due to their differ-
                                                                                     ent response form: T1 and T2 involved identifying categories
                                                                                     by clicking on a single region in the chart whereas T3 required

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Constant                                 Varying                 (10.8%) selected GB+D. D was deemed to be “good if you are
                                                                                   looking speciﬁcally only for difference, but does not provide
lowest           highest                                                           additional context” (P29) and “doesn’t really tell you much ...
                                                                                   you’d need to have an accompanying chart or table to support
              D              GB+D             D                          GB        the visual” (P62). For SB+D, it was “a little more difﬁcult to
           SB+D                                                            D       imagine the previous year’s value (and to remember them)”
            GBD  GB          D          SB+D  SB+D         GB           SB+D       (P15), as these values had to be calculated from the target
                                                                        GB+D       series and difference overlay. The “missing data points forced
         (T2)                GB               GB+D                                 me to stop and do math (ﬁgure it out). The other charts were
                                                                        (T3)       more ‘honest’ in what they presented. Zeros were hard to in-
                                 (T3)               (T2)                           terpret." (P35). However, some felt that SB+D was better than
                                                                                   GB+D but may require practice before using it competently.
 GB              SB+D  GB+D SB+D        GB           GB             GB  GB+D SB+D
GB+D                                                GB+D                           Interpreting the Results
                                                    SB+D                           To interpret the results as a means to understand the effec-
                                                                                   tiveness or difﬁculty associated with the chart designs used in
(T1a)                            (T1b)              (T4a)               (T4b)      our study, it is important to consider not only the number of
                                                                                   errors (Table 3), but also the magnitude of these errors, task
Figure 6. Pairwise relations for average magnitude of errors for individ-          completion times, and subjective preferences. These metrics
ual tasks. Arrows indicate that the source had signiﬁcantly lower error            altogether provide a holistic view of relative effectiveness and
than the destination.                                                              difﬁculty across tasks and conditions.

<a id="p008-b002"></a>

<!-- p008-b002 -->
Task                   GB GB+D SB+D D                       H1: Finding Extreme Values
                                                                                   For the task of identifying extreme values in the target series
T1a Identify extremes in target series        139 ± 5 146 ± 2 144 ± 3              (T1a), participants were more accurate using GB+D and SB+D
                                              (93.9%) (98.7%) (97.3%)              relative to GB. This implies that difference overlays promote
       Total number of trials: 148                                                 similar or even superior performance relative to an exclusively
                                                                                   juxtaposition-based design (GB) for ﬁnding extreme values.
T1b Identify extremes in source series        145 ± 3 143 ± 4 117 ± 9
                                              (97.9%) (96.6%) (79.1%)              Participants were comparably accurate with GB and GB+D
       Total number of trials: 148                                                 when identifying extreme values in the source series (T1b),
                                                                                   while they had considerable difﬁculty performing this task
T2 Identify maximum absolute change           248 ± 12 281 ± 7 285 ± 6 291 ± 4     with SB+D, where accuracy was almost 18% lower. They also
                                              (83.8%) (94.9%) (96.3%) (98.3%)      took longer to perform the task with SB+D relative to GB and
       Total number of trials: 296                                                 GB+D (Figure 4). Altogether, these ﬁndings conﬁrm H1.

<a id="p008-b003"></a>

<!-- p008-b003 -->
T3 Measure difference for a category          279 ± 7 286 ± 6 279 ± 7 290 ± 4      H2: Identifying the Maximum Change
                                              (94.3%) (96.6%) (94.3%) (97.9%)      Participants were similarly accurate with D, GB+D, and SB+D,
       Total number of trials: 296                                                 thus conﬁrming H2). They were less accurate using the ex-
                                                                                   clusively juxtaposition-based design (GB) (< 10% compared
T4a Identify categories only in target series 142 ± 4 137 ± 6 137 ± 6              to other designs). We attribute the lower accuracy of GB to
Total number of trials: 148                   (95.9%) (92.6%) (92.6%)              the fact that it requires the viewer to mentally compare and
                                                                                   compute values for each category and remember the values
T4b Identify categories only in source series 146 ± 2 143 ± 4 140 ± 5              in order to identify the maximum change. Completion times
Total number of trials: 148                   (98.7%) (96.6%) (94.6%)              followed a similar trend, as participants were slowest with GB.
                                                                                   This ﬁnding highlights an advantage of difference overlays, in
Table 3. The number of correct responses ± 95% conﬁdence intervals                 that they can facilitate rapid comparisons of differences.
for each combination of task and chart design. The percentage of correct
responses is shown in parentheses.                                                 H3: Measuring Differences
                                                                                   Participants were similarly accurate when measuring differ-
measuring values and submitting a response via numeric step-                       ences with D, GB+D, and SB+D, thus conﬁrming H3a and
per, and T4 required clicking on multiple regions in a chart.                      suggesting that difference overlay designs perform comparably
T1 and T2 had binary errors (0 or 1); in T3, the error was con-                    to an exclusively explicit encoding-based design for this task.
tinuous; and in T4, possible errors were [0, 0.5, 1] or [0, 0.33,                  The accuracy and response times were comparable between D,
0.67, 1] depending on the number of correct categories se-                         GB+D, and SB+D, and while participants performed the tasks
lected. Table 2 summarizes the effects of chart design and data                    more slowly with GB, they were comparably accurate using
conditions on the magnitude of error while Table 3 indicates                       all four charts designs, so we were unable to conﬁrm H3b.
the number of correct responses.                                                   In other words, explicit encoding does not guarantee more
                                                                                   accurate difference measurement, but it appears to reduce the
The error results did not ﬁt a normal distribution, so we per-                     time to complete the task.
formed a non-parametric Friedman’s test to examine the effect
of chart design on error rates for T1 and T4. We performed an
aligned rank transform [34] to the results of T2 and T3 so as to
perform the non-parametric equivalent of a two-way ANOVA.

<a id="p008-b004"></a>

<!-- p008-b004 -->
Subjective Preference
When asked to select and justify the chart design that they
most preferred, 63 participants (85.1%) selected the grouped
bar chart with difference overlays GB+D. Six participants
(8.1%) opted for the difference chart (D), three (4.1%) for the
grouped bar chart, and two (2.7%) for bar chart with difference
overlays (SB+D). 56 of the 63 participants who selected GB+D
also provided a justiﬁcation for their choice. GB+D “provided
the most information while being the least confusing" (P55),
and it “decreases the time to think about the amount in the
difference” (P33). P27 stated that “having all the information
as well as the calculated visuals [difference values] allowed
for faster understanding.”

<a id="p008-b005"></a>

<!-- p008-b005 -->
Participants’ choices of their least preferred chart design
were more varied. 30 participants (40.5%) selected D, 26
(35.1%) selected SB+D, 10 (13.5%) selected GB, and 8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
H4: Identifying Missing Values                                      Show Differences Overlays with Both Original Values
When identifying categories that appeared only in the target        Another overall hypotheses we had was that SB+D would
series (T4a), participants were fastest with GB and GB+D, and       perform better than GB+D for all but one T1b (identifying
they were comparably accurate. For the converse task (T4b),         extreme values in the source series), due to the larger number
participants performed the task in about the same amount of         of distractor bars in GB+D. However, people were more ac-
time regardless of whether they were using SB+D, GB+D,              curate with GB+D than SB+D, and thus we were unable to
or GB, though they were most accurate using GB. Thus, we            conﬁrm our hypothesis. By examining the nature of errors and
were unable to conﬁrm H4, in that difference overlays did not       participants’ subjective responses, we found that participants
assist in identifying missing values to the extent that we had      found absence of the source series in SB+D to be confusing.
expected, despite the absence of a difference mark being an         When performing T3 (measuring change in value for a cate-
indication of missing value in one of the two series.               gory) with SB+D, participants incorrectly entered the absolute
                                                                    value from the target series in 6 of the 17 erroneous trials,
We further analyzed the erroneous T4 trials to better under-        while in 6 other erroneous trials, participants responded with
stand the types of errors that participants made. In the case       the target series value ± the value of the difference overlay;
of identifying categories appearing only in the target series       the correct response was simply the value of the difference
(T4a), we found that out of the 22 erroneous trials for designs     overlay. In addition to the frequency and nature of errors,
with difference overlays, 18 of these responses were partially      it is also worth pointing out the larger magnitude of mea-
correct rather than totally incorrect, in that participants missed  surement errors incurred when using SB+D to perform T3 in
at least one category appearing only in the target series. In       the Constant categories condition (Figure 6). With regards
the converse task (T4b), 3 out of the 5 erroneous trials with       to difference overlays, participants said “If you’re going to
GB+D were similarly only partially correct. Surprisingly, all       use this approach, show both actual values" (P18) and “[it’s]
8 erroneous trials with SB+D were cases where participants          confusing to have one year and a difference" (P10). Thus, it
selected categories exclusive to the target series rather than      is preferable to have both target and source reference values
those appearing only in the source series, which suggests a         when displaying difference overlays, even for tasks that do not
misinterpretation of the task in the context of this chart design.  directly involve these reference values.

<a id="p009-b002"></a>

<!-- p009-b002 -->
DISCUSSION                                                          Redundancy of Overlays May Reduce Measurement Error
The results of our study have several implications for the          GB performed considerably worse than other chart designs
design of information dashboards and the multi-series bar           for T2 (identifying the category with maximum change); 48
charts that are prevalent in this application context.              out of 296 trials were erroneous, with 30 out of 48 appearing
                                                                    in the Varying categories data condition. In 25 of these 30
Do Difference Overlays Facilitate More Tasks?                       trials, participants selected categories that were unique to the
Our overall hypothesis was that charts with difference overlays     target series as the category with maximum change, indicating
would facilitate more visual comparison tasks than exclusively      that they misinterpreted categories that were not present in
explicit-encoding based charts or exclusively juxtaposition-        the source series as categories that had zero values. Interest-
based charts. GB+D and SB+D performed comparably well               ingly, most of these errors (20) occurred with charts without
on individual tasks with the exception of T4 (identifying cate-     difference overlays (GB and D). The absence of a difference
gories present in only one series), so this overall hypothesis      overlay for a category is a way to redundantly signify that a
was largely supported. These charts allow viewers to identify       comparison is not possible, since the category may be unique
extreme values, identify large changes, and quickly assess the      to either the target or the source series. Thus, the presence
magnitude of changes; contrary to our expectation, they did         and absence of difference overlays may play a role in reducing
not support the identiﬁcation of missing values.                    errors when it comes to identifying and measuring differences.

<a id="p009-b003"></a>

<!-- p009-b003 -->
People Prefer Charts with Difference Overlays                       Beyond Difference Overlays for Spotting Missing Values
Sixty three (85.1%) participants opted for GB+D as their most       Despite the beneﬁt of difference overlays for reducing the fre-
preferred chart design. Thirty (40.1%) participants selected D      quency of measurement error, it did not appear that difference
as their least preferred design, which was not surprising given     overlays were particularly good for identifying missing values
what we had heard earlier from dashboard product managers.          (T4): the categories appearing only in one series. For example,
Given a participant pool of frequent dashboard users and their      consider a grouped bar chart with two series in which one cat-
presumed familiarity with exclusively juxtaposed (GB) and           egory has only a single bar; does the absent bar signify a value
explicit encoding (D) based designs, we were encouraged to          of zero or a value of ‘NA?’ If a difference overlay is present,
learn that participants preferred designs with difference over-     one can assume the former, while if the difference overlay
lays (GB+D, SB+D); some stated that these designs provided          is absent, one can assume the latter, such as in the cases of
a better context of what the target series values meant.            categories WA, NY, and CA in Figure 3; this distinction may
                                                                    be too subtle. Ultimately, chart designers need to consider
Collectively, these preferences and comments suggest design-        alternative or additional visual channels beyond difference
ers of information dashboards add such charts to the palette of     overlays through which to indicate categories with missing
charting options or include the ability for viewers to interac-     values, such as by automating the annotation or highlighting
tively toggle difference overlays for multi-series bar charts.      of these categories.

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
LIMITATIONS AND FUTURE WORK                                         example, a presenter selects the two categories in a grouped
The scope of our study was constrained to several conditions        bar chart with the largest and smallest change and adds differ-
and tasks. In future work, we intend to expand this scope and       ence overlays to these categories as a means to emphasize the
realize the design implications discussed above.                    extent of changes.

<a id="p010-b002"></a>

<!-- p010-b002 -->
Beyond Bar Charts and Dual-Series Data                              Interactive Difference Overlays
Visual comparison tasks and the associated high-level design        We have yet to consider interactive techniques for facilitating
choices of juxtaposition, superposition, and explicit encod-        visual comparison. An investigation into how interactivity
ing [17, 24] go well beyond multi-series bar charts and the         might complement difference overlays is certainly an impor-
type of data that they can portray. One interesting direction       tant next step. Simple tooltips and annotations could be re-
for future work is to consider the analog of difference over-       vealed when hovering or clicking on difference overlays to
lays for other data types and chart types that are prevalent in     promote more accurate comparisons. Beyond simple inter-
information dashboards (e.g., scatterplots, line charts), as the    action, an investigation into how difference overlays might
horizontal lines that we use in this paper are only appropriate     be involved in more advanced interaction techniques such as
for superposing on bar charts.                                      brushing and linking [6] spanning multiple charts is also cer-
                                                                    tainly worthy of consideration, especially since information
Additionally, we only considered the common use case of com-        dashboards often contain an arrangement of multiple charts
paring two series (e.g., year-over-year or quarter vs. quarter),    where each chart is typically tailored for a speciﬁc set of tasks
and a relatively small but common number of categories (12).        and different subsets of the data. In many cases, the same cat-
For multiple series, a single difference overlay could span from    egories and the same values appear in multiple charts within
the ﬁrst to last series, or multiple difference overlays could be   a dashboard. As examples, manipulating a range slider for
shown between adjacent series; the latter option may result         time could trigger the temporal extent of difference overlays
in overly dense charts that confuse viewers. Thus, follow-up        in charts responding to the slider. Further, brushing over a
studies should examine both the effect of varying the numbers       difference overlay could highlight the category and its value
of series, the number and span of difference overlays across        in both series in every other chart where it appears, whereas
these series, as well as the effect of varying the numbers of       brushing over a single bar would only trigger a highlight of
categories. Altogether, such studies will help to determine the     the single category value where it appears elsewhere.
scalability of difference overlays.
                                                                    CONCLUSION
Combining Difference Overlays with Annotation                       We presented a study that evaluated four variants of multi-
While we considered several chart designs before restricting        series bar charts in terms of their capacity for facilitating
our scope to the four charts, we did not formally compare           comparison tasks. Our choice of chart designs was motivated
difference overlays with forms of annotation or highlighting,       and also constrained by the context of information dashboards,
which is a large design space to consider [25]. Prior work has      where both bar charts and comparison tasks are particularly
shown that annotations can be a valuable tool in dashboards         prevalent. We chose the four chart designs according to recent
and are an effective means to generate context [12]. It could be    classiﬁcations of comparison appearing in the visualization
interesting to compare charts that combine difference overlays      literature [17, 24]. The results of our online experiment with
and forms of annotation in different ways to charts that only       74 participants indicated that charts with difference overlays,
leverage either one to better understand their respective advan-    or hybrid designs that combine aspects of juxtaposition and
tages and disadvantages. As highlighted earlier, participants in    explicit encoding with superposition, are just as good or better
our study struggled to identify missing values with difference      than solely juxtaposition or explicit encoding based charts on
overlay-based designs. Additional highlights (e.g., bolding or      individual tasks. Additionally, these hybrid designs have the
coloring category labels) or annotations (e.g., arrows, asterisks,  advantage that they afford more tasks by combining elements
and text labels) might help to signify these missing values.        of juxtaposition and explicit encoding-based designs. We
                                                                    discussed key observations regarding difference overlays and
Storytelling and Revealing Differences with Overlays                the potential implications of these in the context of information
In their work on annotations in business intelligence (BI) dash-    dashboards. Finally, we highlighted limitations of the current
boards, Elias et al. [12, 11] characterized four types of entities  study and open areas for future research such as how difference
as part of a narrative prototype for BI: information entities,      overlays can be used to enhance the storytelling capabilities
relational entities, organization entities, and emphasis entities.  of information dashboards.
A difference overlay can be considered as an information en-
tity, since it encodes a value directly on a chart, as well as a    ACKNOWLEDGMENTS
relational entity, since it highlights a relationship between two   The ﬁrst author performed this work during an internship
other entities: the values for a category between series. An-       at Microsoft Research. We thank the product managers of
other line of future work involves exploring the potential use      Microsoft Power BI who we interviewed.
of difference overlays in the context of storytelling with dash-
boards. Dashboards are often used to present data, consumed         REFERENCES
by an audience in a live presentation or asynchronously. In          1. Danielle Albers, Michael Correll, and Michael Gleicher.
these contexts, the appearance of difference overlays could be           2014. Task-driven evaluation of aggregation in time series
staged or revealed selectively for maximum impact [14]. For

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
visualization. In Proceedings of the ACM SIGCHI               12. Micheline Elias and Anastasia Bezerianos. 2012.
     Conference on Human Factors in Computing Systems                   Annotating BI visualization dashboards: Needs and
    (CHI). 551–560.                                                     challenges. In Proceedings of the ACM SIGCHI
     https://doi.org/10.1145/2556288.2557200.                           Conference on Human Factors in Computing Systems
                                                                       (CHI). 1641–1650. DOI:
 2. Danielle Albers, Colin Dewey, and Michael Gleicher.
     2011. Sequence surveyor: Leveraging overview for                    http://dx.doi.org/10.1145/2207676.2208288
     scalable genomic alignment visualization. IEEE
    Transactions on Visualization and Computer Graphics            13. Niklas Elmqvist, Pierre Dragicevic, and Jean-Daniel
    (Proceedings of InfoVis) 17, 12 (2011), 2392–2401. DOI:             Fekete. 2008. Rolling the dice: Multidimensional visual
                                                                        exploration using scatterplot matrix navigation. IEEE
      http://dx.doi.org/10.1109/TVCG.2011.232                          Transactions on Visualization and Computer Graphics
                                                                       (Proceedings of InfoVis) 14, 6 (2008), 1539–1148. DOI:
 3. Rita Borgo, Bongshin Lee, Benjamin Bach, Sara
     Fabrikant, Radu Jianu, Andreas Kerren, Stephen                      http://dx.doi.org/10.1109/TVCG.2008.153
     Kobourov, Fintan McGee, Luana Micallef, Tatiana von
     Landesberger, and others. 2017. Crowdsourcing for             14. Hannah Fairﬁeld. 2015. The Power of the Reveal.
     Information Visualization: Promises and Pitfalls. In               OpenVisConf Talk: https://youtu.be/5A0DczzXyk4.
     Evaluation in the Crowd. Crowdsourcing and
     Human-Centered Experiments. Springer, 96–138.                 15. Maria-Elena Froese and Melanie Tory. 2016. Lessons
                                                                        learned from designing visualization dashboards. IEEE
 4. Matthew Brehmer and Tamara Munzner. 2013. A                         Computer Graphics and Applications (CG&A) 36, 2
     multi-level typology of abstract visualization tasks. IEEE         (2016), 83–89. https://doi.org/10.1109/MCG.2016.33.
    Transactions on Visualization and Computer Graphics
    (Proceedings of InfoVis) 19, 12 (2013), 2376–2385.             16. Johannes Fuchs, Fabian Fischer, Florian Mansmann,
     https://doi.org/10.1109/TVCG.2013.124.                             Enrico Bertini, and Petra Isenberg. 2013. Evaluation of
                                                                        alternative glyph designs for time series data in a small
 5. Matthew Brehmer, Jocelyn Ng, Kevin Tate, and Tamara                 multiple setting. In Proceedings of the ACM SIGCHI
     Munzner. 2016. Matches, mismatches, and methods:                   Conference on Human Factors in Computing Systems
     Multiple-view workﬂows for energy portfolio analysis.             (CHI). 3237–3246.
     IEEE Transactions on Visualization and Computer                    https://doi.org/10.1145/2470654.2466443.
     Graphics (Proceedings of InfoVis 2015) 22, 1 (2016),
     449–458. https://doi.org/10.1109/TVCG.2015.2466971.           17. Michael Gleicher. 2018. Considerations for visualizing
                                                                        comparison. IEEE Transactions on Visualization and
 6. Andreas Buja, John Alan McDonald, John Michalak, and                Computer Graphics (Proceedings of InfoVis 2017) 24, 1
     Werner Stuetzle. 1991. Interactive data visualization              (2018), 1–10.
     using focusing and linking. In Proceedings of the IEEE             https://doi.org/10.1109/TVCG.2017.2744199.
     Conference on Visualization. 156–163.
     https://doi.org/10.1109/VISUAL.1991.175794.                   18. Michael Gleicher, Danielle Albers, Rick Walker, Ilir
                                                                        Jusuﬁ, Charles D Hansen, and Jonathan C Roberts. 2011.
 7. William S Cleveland and Robert McGill. 1984. Graphical              Visual comparison for information visualization.
     perception: Theory, experimentation, and application to            Information Visualization 10, 4 (2011), 289–309.
     the development of graphical methods. J. Amer. Statist.            http://doi.org/10.1177/1473871611416549.
    Assoc. 79, 387 (1984), 531–554.
     http://dx.doi.org/10.1080/01621459.1984.10478080.             19. Helwig Hauser, Florian Ledermann, and Helmut
                                                                        Doleisch. 2002. Angular brushing of extended parallel
 8. Jacob Cohen. 1973. Eta-squared and partial eta-squared              coordinates. In Proceedings of the IEEE Symposium o
     in communication science. Human Communication                      Information Visualization (InfoVis). 127–130. DOI:
     Research 28, 473-490 (1973), 56.
                                                                         http://dx.doi.org/10.1109/INFVIS.2002.1173157
 9. Patricia Costigan-Eaves, Michael Macdonald-Ross, and
     others. 1990. William Playfair (1759-1823). Statist. Sci. 5,  20. Jeffrey Heer and Michael Bostock. 2010. Crowdsourcing
     3 (1990), 318–326. DOI:                                            graphical perception: Using Mechanical Turk to assess
                                                                        visualization design. In Proceedings of the ACM SIGCHI
      http://dx.doi.org/10.1214/ss/1177012100                           Conference on Human Factors in Computing Systems
                                                                       (CHI). 203–212.
10. Aaron CE Darling, Bob Mau, Frederick R Blattner, and                https://doi.org/10.1145/1753326.1753357.
     Nicole T Perna. 2004. Mauve: multiple alignment of
     conserved genomic sequence with rearrangements.               21. Waqas Javed, Bryan McDonnel, and Niklas Elmqvist.
     Genome Research 14, 7 (2004), 1394–1403. DOI:                      2010. Graphical perception of multiple time series. IEEE
                                                                       Transactions on Visualization and Computer Graphics
      http://dx.doi.org/10.1101/gr.2289704                             (Proceedings of PaciﬁcVis) 16, 6 (2010), 927–934.
                                                                        https://doi.org/10.1109/TVCG.2010.162.
11. Micheline Elias, Marie-Aude Aufaure, and Anastasia
     Bezerianos. 2013. Storytelling in visual analytics tools      22. Microsoft Power BI.
     for business intelligence. In Proceedings of the IFIP              https://powerbi.microsoft.com/en-us.
     Conference on Human-Computer Interaction. 280–297.
     DOI:http://dx.doi.org/10.1007/978-3-642-40477-1_18

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
23. Microsoft Power BI Partner Showcase.                              charts. Computer Graphics Forum (Proceedings of
     https://powerbi.microsoft.com/en-us/partner-showcase.            EuroVis 34, 3 (2015), 221–230.
                                                                      http://doi.org/10.1111/cgf.12634.
24. Tamara Munzner. 2014. Visualization Analysis and
     Design. A K Peters Visualization Series, CRC press.         30. Tableau Public Gallery.
                                                                      https://public.tableau.com/en-us/s/gallery.
25. Donghao Ren, Matthew Brehmer, Bongshin Lee, Tobias
     Höllerer, and Eun Kyoung Choe. 2017. ChartAccent:           31. Tableau Software. https://www.tableau.com.
     Annotation for data-driven storytelling. In Proceedings of
     IEEE Paciﬁc Visualization Symposium (PaciﬁcVis). 1–10.      32. Justin Talbot, Vidya Setlur, and Anushka Anand. 2014.
     https://doi.org/10.1109/PACIFICVIS.2017.8031599.                 Four experiments on the perception of bar charts. IEEE
                                                                     Transactions on Visualization and Computer Graphics
26. Jonathan C Roberts. 2007. State of the art: Coordinated &        (Proceedings of InfoVis) 20, 12 (2014), 2152–2160.
     multiple views in exploratory visualization. In                  https://doi.org/10.1109/TVCG.2014.2346320.
     Proceedings of the International Conference on
     Coordinated and Multiple Views in Exploratory               33. Stephen Wehrend and Clayton Lewis. 1990. A
    Visualization (CMV). 61–71.                                       problem-oriented classiﬁcation of visualization
     https://doi.org/10.1109/CMV.2007.20.                             techniques. In Proceedings of the IEEE Conference on
                                                                     Visualization. 139–143. DOI:
27. Alper Sarikaya and Michael Gleicher. 2018. Scatterplots:
     Tasks, data, and designs. IEEE Transactions on                    http://dx.doi.org/10.1109/VISUAL.1990.146375
    Visualization and Computer Graphics (Proceedings of
     InfoVis 2017) 24, 1 (2018), 1–10.                           34. Jacob O. Wobbrock, Leah Findlater, Darren Gergle, and
     https://doi.org/10.1109/TVCG.2017.2744199.                       James J. Higgins. 2011. The Aligned Rank Transform for
                                                                      Nonparametric Factorial Analyses Using Only ANOVA
28. Hans-Jörg Schulz, Thomas Nocke, Magnus Heitzler, and              Procedures. In Proceedings of the ACM SIGCHI
     Heidrun Schumann. 2013. A design space of visualization          Conference on Human Factors in Computing Systems
     tasks. IEEE Transactions on Visualization and Computer          (CHI). 143–146. DOI:
     Graphics (Proceedings of InfoVis) 19, 12 (2013),
     2366–2375. https://doi.org/10.1109/TVCG.2013.120.                 http://dx.doi.org/10.1145/1978942.1978963

<a id="p012-b002"></a>

<!-- p012-b002 -->
29. Drew Skau, Lane Harrison, and Robert Kosara. 2015. An        35. Youneeq Inc. http://www.youneeq.ca.
     evaluation of the impact of visual embellishments in bar
