---
id: "javed2010graphical"
title: "javed2010graphical"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/javed2010graphical.pdf"
source_sha256: "238dab4434bc67944fdbf70ff865d39d468a5e6597e02e0022b2caec6a8799b7"
extraction_format: 1
---

# javed2010graphical — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Graphical Perception of Multiple Time Series

<a id="p001-b002"></a>

<!-- p001-b002 -->
Waqas Javed, Student Member, IEEE, Bryan McDonnel, Student Member, IEEE, and Niklas Elmqvist, Member, IEEE

<a id="p001-b003"></a>

<!-- p001-b003 -->
(a) Simple line graph.                                                      (b) Braided graph.

<a id="p001-b004"></a>

<!-- p001-b004 -->
(c) Small multiples                                                         (d) Horizon graphs.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Fig. 1. Four visualization techniques for multiple time series. This example shows the same four time series (200 data points).

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract—Line graphs have been the visualization of choice for temporal data ever since the days of William Playfair (1759–1823),
but realistic temporal analysis tasks often include multiple simultaneous time series. In this work, we explore user performance
for comparison, slope, and discrimination tasks for different line graph techniques involving multiple time series. Our results show
that techniques that create separate charts for each time series—such as small multiples and horizon graphs—are generally more
efﬁcient for comparisons across time series with a large visual span. On the other hand, shared-space techniques—like standard line
graphs—are typically more efﬁcient for comparisons over smaller visual spans where the impact of overlap and clutter is reduced.

<a id="p001-b007"></a>

<!-- p001-b007 -->
Index Terms—Line graphs, braided graphs, horizon graphs, small multiples, stacked graphs, evaluation, design guidelines.

<a id="p001-b008"></a>

<!-- p001-b008 -->
1 INTRODUCTION                                                              series through controlled laboratory experiments. The main motiva-
                                                                            tion for this work is to provide guidelines for designers who need to
When William Playfair (1759–1823) invented the line graph in                ﬁnd a suitable method when building a temporal visualization applica-
1786 [24] to help people understand time series data, he can hardly         tion. Beyond studying simple line graphs [24], we also include small
have imagined the repercussions his work would have on posterity.           multiples [28] and horizon graphs [26] in our experiment. In addition,
Now hailed as the father of statistical graphics [11], Playfair—a Scot-     to aid perception of multiple color-coded time series, we include a
tish engineer—used his line, bar, pie, and circle graphs to communi-        novel visualization technique that we call a braided graph where ﬁlled
cate political and economical data [12]. Line graphs are today one of       areas are sorted in depth order for each position along the time axis.
the most common types of statistical data graphics [3], and are used
to visualize temporal data in a wide array of domains such as ﬁnance,          Our results could inﬂuence a wide range of disciplines where tem-
politics, science, engineering, and medicine.                               poral data are viewed and analyzed. However, there is a limit to the
                                                                            perceptual abilities of the human analyst, and thus there comes a point
   However, while standard line graphs can easily deal with a few           when the graphical perception task becomes impossible due to too
time series simultaneously, common tasks involving time series data         many concurrent time series and to the correspondingly high visual
often involve many concurrent series [17]. Consider a stock analyst         clutter [8]. For these situations, we need alternative methods such as
surveying the history of a set of stocks in an effort to ﬁnd the next       temporal queries [17], hierarchical aggregation [9], or temporal clus-
investment. This comparison will have to be conducted across each           tering [19]. While these methods are outside the scope of this paper,
of the time series representing each individual stock. While recent         we are also interested in ﬁnding the point where the graphical percep-
work [16] investigated the performance of a novel time series visual-       tion of a typical user breaks down for the above techniques.
ization technique—horizon graphs [26]—for different chart sizes, this
study only involved two time series at all times. Other similar graph-      2 RELATED WORK
ical perception work tend to only involve discrimination and estima-
tion between two charts as well [27]. Lam et al. [20] studied multiple      Evaluation of graphical perception for statistical data graphics has a
(more than two) time series, but focused on multi-resolution visualiza-     long history, originating from even before there were computers and
tion techniques. Thus, there exists little data on graphical perception     graphics to turn charts into interactive visualizations. The pioneering
for multiple time series as a function of different line graph techniques.  work by Eells [7] set the stage for comparing different types of graph-
                                                                            ical representations. Croxton et al. compared bar charts with circle
   In this paper, we address this lack of knowledge by rigorously eval-     diagrams and pie charts [6], and also discussed the relative merits of
uating graphical perception for different tasks involving multiple time     bars, squares, circles and cubes to perform the comparison tasks [5].
                                                                            Peterson et al. [23] measured the accuracy of reading values from eight
 • Waqas Javed is with Purdue University in West Lafayette, IN, USA,        different graphical representations of statistical data.
    E-mail: wjaved@purdue.edu.
                                                                               Early work to ﬁnd the effectiveness and merits of different graph
 • Bryan McDonnel is with Purdue University in West Lafayette, IN, USA,     types later came under the umbrella of graphical perception of sta-
    E-mail: bmcdonne@purdue.edu.                                            tistical graphics [4]. Graphical perception is deﬁned as the ability of
                                                                            users to comprehend the visual encoding and thereby decode the infor-
 • Niklas Elmqvist is with Purdue University in West Lafayette, IN, USA,    mation presented in the graph [22]. Simkin and Hastie [27] compared
    E-mail: elm@purdue.edu.                                                 the accuracy of judgment while using simple bar charts, divided bar
                                                                            charts, and pie charts based on the comparison and estimation tasks,
Manuscript received 31 March 2010; accepted 1 August 2010; posted online    but they only involved two charts at a time.
24 October 2010; mailed on 16 October 2010.
For information on obtaining reprints of this article, please send
email to: tvcg@computer.org.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
In the human-computer interaction ﬁeld, Lohse [22] worked on de-         the points with lines. Adding multiple time series is easy—just assign
veloping a cognitive model to understand graphical perception. He           each series a unique graphical property, such as a color or a line style,
also performed an empirical study to compare computer-simulated             and then add them to the shared space (normalizing axes as needed).
graphical perception based on his model with the actual performance
of the user [21]. Meanwhile, Gillan [13] developed a perceptual model          Figure 2 shows an example with four time series, each assigned a
that explains human interaction with graphs. In later work [14], he         unique color for identity. As seen in Table 1, simple line graphs use
studied this model for various representations like line graphs, scatter-   a common baseline in shared space, making comparisons across se-
plots, stacked bars, and pie charts.                                        ries simple. However, because each series is represented by a line,
                                                                            distinguishing identity without labels or interactive drill-down is chal-
   Huang et al. [18] conducted three user studies to determine the use-     lenging. Also, the graph may become cluttered at high values of N.
fulness of a cognitive approach for measuring graphical perception.
They argued that the cognitive behavior of the user can be useful be-       Fig. 2. Simple line graph visualization for 4 time series.
yond merely measuring time and error. Most recently, Heer et al. [16]
performed two controlled experiments to measure the effect of chart         3.3 Small Multiples
size and layering on user performance while performing discrimina-          Small multiples applied to line graph visualization means that instead
tion and estimation tasks on data.                                          of adding all time series to the same graph space, we split the space
                                                                            into individual graphs, one for each time series [28]. Because we no
   Finally, Lam et al. [20] did investigate graphical perception of mul-    longer have to support several time series on the same graph space, we
tiple line series, but their study focuses more on differences between      can turn the line into a ﬁlled area to ease identiﬁcation. It is clearly
low-resolution and high-resolution visual representations than on com-      important that all charts use the same axis scaling to allow for compar-
paring the performance of line graph techniques. While their motiva-        ison across the charts.
tion is different, parts of their study are very relevant to ours.
                                                                               Figure 3 shows an example scenario. Again, we assign unique col-
3 VISUALIZATION OF MULTIPLE TIME SERIES                                     ors for each of the time series, but distinguishing identity is now trivial
                                                                            because the graphs are separate. This also results in less visual clutter.
It is not clear that the existing results on graphical perception of two    On the other hand, this allocates less vertical resolution to each indi-
data series, discussed above, generalize to the case where we have          vidual time series, and also makes comparison across series difﬁcult,
more than two time series. In this section, we will derive suitable         especially if the respective graphs are spaced far apart.
evaluation criteria and then discuss different line graph visualization
techniques individually. In the following sections, we will test them
empirically using controlled experiments.

<a id="p002-b002"></a>

<!-- p002-b002 -->
In the below discussion, let N annotate the number of time series to
visualize simultaneously and let S be the total vertical space (in pixels)
available for visualizing the data.

<a id="p002-b003"></a>

<!-- p002-b003 -->
3.1 Evaluation Criteria

<a id="p002-b004"></a>

<!-- p002-b004 -->
Graphical perception of multiple time series depend on a large number
of factors. Below we list the most important of these factors and dis-
cuss how they can be used to classify actual visualization techniques:

<a id="p002-b005"></a>

<!-- p002-b005 -->
• Space management: This factor describes whether space is                  Fig. 3. Small multiples visualization for 4 time series.
   “shared” or “split” between time series. Shared space is typi-
   cally more amenable to comparison between series (because they           3.4 Stacked Graphs
   are overlaid in the same space), while data in split space may be
   easier to perceive (less clutter).                                       Stacked graphs have been known and used for some time, but were
                                                                            recently discussed and evaluated for time-series visualization by By-
• Space per series: The amount of vertical display space allocated          ron and Wattenberg [2]. A stacked graph is a shared space technique
   to each individual time series. Some techniques allocate space           where each time series in the graph is drawn sequentially, and one time
   proportional to the time series value.                                   series uses the value of the previous series as a baseline (the ﬁrst series
                                                                            will use the origin of the graph as a baseline). In other words, the time
• Identity: Distinguishing between time series can be difﬁcult for          series are stacked on top of each other, one at a time.
   shared space visualizations, where we often have to use graph-
   ical attributes such as color, ﬁll pattern, or line style to convey         Figure 4 shows an example stacked graph for four time series. Be-
   identity. This is often more difﬁcult for “line” techniques than         cause of this curious use of variable baselines, stacked graphs can use
   for “area” techniques, where more of the color or style can be           ﬁlled areas instead of lines to ease identiﬁcation, but this comes at the
   shown than for a thin line.                                              cost of more complex comparison across time series [2]. It also means
                                                                            that the space allocation for each graph is proportional to the sum of
• Baseline: Comparison between time series is made easier with              values of all time series, so individual time series cannot use the whole
   a “common” baseline than for an “individual” baseline, or one            vertical space despite using shared space. However, by separating the
   based on the “previous” time series displayed.                           ﬁlled areas, the visual clutter can be kept reasonably low.

<a id="p002-b006"></a>

<!-- p002-b006 -->
• Visual clutter: The clutter [8] associated with the visualization
   technique, especially for large values of N.

<a id="p002-b007"></a>

<!-- p002-b007 -->
Table 1 summarizes our classiﬁcation for the ﬁve line graph tech-        Fig. 4. Stacked graph visualization for 4 time series.
niques surveyed in this paper. We discuss these techniques below.
                                                                            3.5 Horizon Graphs
3.2 Simple Line Graphs                                                      The horizon graph time series visualization technique was originally
                                                                            presented by Saito et al. [26] under the name “two-tone pseudo color-
The simple line graph technique we study in this paper is basically         ing”. The construction of a horizon graph is summarized in Figure 5.
the original graph invented by William Playfair in 1786 [24]. Time is
mapped to the horizontal (X) axis, and the value is mapped to the ver-
tical (Y) axis. Displaying a time series on the graph simply consists of
placing the points using the time and value mappings and connecting

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Table 1. Classiﬁcation of visualization techniques for multiple time series. S is the total vertical space available for each chart, N is the number of

<a id="p003-b002"></a>

<!-- p003-b002 -->
time series to visualize, and B is the number of bands used in the horizon graph [26].

<a id="p003-b003"></a>

<!-- p003-b003 -->
Visualization       Space management Space per series Identity Baseline                           Visual clutter

<a id="p003-b004"></a>

<!-- p003-b004 -->
simple line graph [24] shared            S                                  line        common    medium

<a id="p003-b005"></a>

<!-- p003-b005 -->
small multiples [28] split               S/N                                –           common    low

<a id="p003-b006"></a>

<!-- p003-b006 -->
stacked graph [2]   shared               proportional area                              previous  medium

<a id="p003-b007"></a>

<!-- p003-b007 -->
horizon graph [26]  split                S/N ∗ 2 · B                        –           common/individual low

<a id="p003-b008"></a>

<!-- p003-b008 -->
braided graph       shared               S                                  area        common    high

<a id="p003-b009"></a>

<!-- p003-b009 -->
Basically, starting with a simple line graph (Figure 5(a)), we ﬁll the      Fig. 6. Horizon graph visualization for 4 time series (2 bands).
area beneath the curve with a blue color for positive values, and a red
color for negative (Figure 5(b)). We then split the value range into        3.6 Braided Graphs
B discrete ranges, or bands, and mirror the negative values above the
baseline (Figure 5(c)). In the ﬁnal step, we introduce the notion of        Having come this far in our survey of static time series visualization
virtual resolution [16] by wrapping the graph space using the bands         techniques, we can note two facts: that (i) shared space layout beneﬁts
(Figure 5(d)). For multiple time series, we create one horizon graph        comparison across time series over split space, but that (ii) split space
per series; Figure 6 shows our implementation for N = 4 and B = 2.          layout makes identiﬁcation easier. The stacked graph technique tries
                                                                            to combine these two beneﬁts, but the stacked baselines means that
                (a) Standard line graph centered around a baseline.         interpretation and comparison can be difﬁcult.

<a id="p003-b010"></a>

<!-- p003-b010 -->
(b) Color (blue is positive, red is negative) and layering.       The main reason why time series in simple line graphs can be difﬁ-
                                                                            cult to identify is that the identifying graphical properties are restricted
                           (c) Mirroring around the baseline.               to a single (often thin) line representing the time series. This is par-
                                                                            ticularly difﬁcult if the color coding uses similar colors. If we could
                                                                            somehow ﬁll the whole area beneath the line, there would be more
                                                                            space (i.e., more pixels) to help the viewer distinguish between dif-
                                                                            ferent time series. However, turning the lines into ﬁlled areas means
                                                                            that one curve might hide the other. Even sorting the curves so that
                                                                            the highest-value curve is behind the lowest-value curve will not work
                                                                            if the two series ever change value ordering because then there ex-
                                                                            ists no single depth order that avoids overlap at some point along the
                                                                            time axis. For example, given two series A and B, ﬁlling the area be-
                                                                            neath the curves for these series will not work unless A(ti) > B(ti) or
                                                                            A(ti) < B(ti) for all time positions ti in the series.

<a id="p003-b011"></a>

<!-- p003-b011 -->
(d) Wrapping bands into a single space.

<a id="p003-b012"></a>

<!-- p003-b012 -->
Fig. 5. Step-by-step construction of a horizon graph (adapted from [10]).   Fig. 7. Braided graph visualization for 4 time series.

<a id="p003-b013"></a>

<!-- p003-b013 -->
This virtual resolution and wrapping of negative values means that          Braided graphs solve the problem by identifying the intersection
more space can be allocated for each individual time series despite         points in time where two series change value ordering, i.e., all points
the fact that horizon graphs use split space—instead of S/N, the space      ti that fulﬁll the condition A(ti−1) > B(ti−1) and A(ti) < B(ti) (or vice
allocation for small multiples (the other split space technique), hori-     versa). Each ﬁlled area representing a series is cut into two different
zon graphs allocate S/N ∗ 2 · B pixels per each graph, where B is the       segments at these intersection points, and the individual segments are
number of bands used (according to Heer et al. [16], B = 2 yields op-       then depth-sorted and drawn with the highest value segment ﬁrst. This
timal performance for small vertical space allocations). Like for small     guarantees that all series segments will always be visible. Figure 8
multiples, the split space layout means that the visual clutter is low.     gives a graphical view of this process.

<a id="p003-b014"></a>

<!-- p003-b014 -->
The baseline value for a horizon graph may be any value, not nec-           Figure 7 shows our braided graph implementation with four con-
essarily zero. However, one caveat with horizon graphs is that they         current time series. The technique maintains common baseline while
perform best with baselines that are individual to each time series so      using area curves to aid identitiﬁcation. However, the resulting graph
that the ranges for the bands are utilized optimally (for example, the      has a potentially high visual clutter for large numbers of N.
baseline could be the average of the vertical extents of the data, or the
initial data value). On the other hand, if the baselines are not identical  4 USER STUDY
across all time series, it is difﬁcult to compare them in a meaningful
way. This is similar to how the value axes for other line graph tech-       Our intention with this work is to study user performance for different
niques must be normalized for all time series being visualized.             line graph visualization techniques in the presence of multiple time
                                                                            series. More speciﬁcally, we are interested to see how different tech-
   It is also worth noting that Heer et al. [16] proposed a variant of      niques perform under different space and cardinality constraints. In
horizon graphs where negative values were offset instead of mirrored        other words, is there a beneﬁt to introducing more complex representa-
around the baseline. This helps users perceive that negative values are,    tions than simple line graphs for situations with limited vertical screen
in fact, dipping and not peaking. However, Heer found no signiﬁcantly       space available, or when visualizing a large number of time series?
better performance for these offset graphs, so we disregard them here.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Fig. 8. Braided graphs use a common baseline but still ﬁll the area beneath each curve. Areas are cut at points where the curves change value
ordering and are depth-sorted with the highest value drawn ﬁrst (in the back).

<a id="p004-b002"></a>

<!-- p004-b002 -->
To investigate these issues, we designed a quantitative user study to   4.4 Scenario
measure time and correctness performance for different combinations
of visualization technique, screen space, and number of time series.       A single trial in our study consisted of displaying a controlled number
                                                                           of time series on the screen using a particular visualization type and
4.1 Hypotheses                                                             given a particular amount of vertical screen space. Time series were
                                                                           labeled with letters as ’A’, ’B’, ’C’, etc, and were deterministically
Our intuition is that split-space and shared-space line graph techniques   assigned colors using the “Dark2” list of 8 isoluminant colors derived
have different strengths and weaknesses for tasks with different visual    from [15] (so that series A was always green, B was always orange,
span [20]: local, when targets span a limited horizontal display width,    etc). All trials used the full width of the visualization window, 900
and dispersed, when targets span the entire display width.                 pixels, for the time series visualization.

<a id="p004-b003"></a>

<!-- p004-b003 -->
H1 Shared-space techniques will perform better for tasks with local          There was no interactive control available for any of the experi-
      visual span. The strength of shared space techniques is that they    mental conditions beyond inputting the answer for each trial using a
      permit easier direct comparison across series than split-space       dialog box showing radio buttons, one for each time series (’A’, ’B’,
      techniques for a small visual span. Therefore, we predict that       ’C’, etc); the visualizations were static (i.e., no drill-down or details-
      shared-space techniques (braided and simple graphs) will have        on-demand). Each visualization type used a different strategy for uti-
      better completion time for this kind of tasks.                       lizing the available vertical space as well as laying out the individual
                                                                           time series. These details are discussed below.
 H2 Split-scape techniques will perform better for tasks with dis-
      persed visual span. Our pilot study indicated that for larger vi-       Time series data (constrained to positive values) were created for
      sual spans, overlap and visual clutter will become a major fac-      each trial using the chart generation algorithm used by Heer et al. [16].
      tor for shared-space techniques. Split-space techniques (horizon     The time series were randomized for each new trial. This was done to
      graphs and small multiples), on the other hand, avoid occlusion,     avoid learning effects during each experimental session, as well as to
      and we thus predict that they will have better time performance.     minimize the effect of any particular dataset on the ﬁnal results.

<a id="p004-b004"></a>

<!-- p004-b004 -->
H3 Many concurrent time series will cause decreased performance.          4.5 Tasks
      This is the basic premise of our research: that the number of
      visible time series has a strong impact on the user performance      Our hypotheses are based on the premise that split-space and shared-
      of tasks that involve all series.                                    space time series visualization techniques have different strengths and
                                                                           weaknesses for different tasks. Therefore, we want to include tasks
 H4 Small display space will cause decreased performance. We also          that are representative for common uses of temporal visualization:
      predict that the amount of vertical display allocated to each visu-
      alization will have a direct effect on user performance.                • Maximum: local comparison across all time series [20]);
                                                                              • Slope: dispersed rate estimation across all time series [1]; and
4.2 Participants                                                              • Discrimination: dispersed comparison of time series [27].

<a id="p004-b005"></a>

<!-- p004-b005 -->
We recruited 16 participants (11 male, 5 female) from the student pool     4.5.1 Maximum (local task)
at our university (average age 23, median age 23). Participants were
all volunteers, were paid $10 upon completing a full experimental ses-     This task required the participants to ﬁnd the time series with the high-
sion, had normal or corrected-to-normal vision, and not color blind        est value at a speciﬁc point in time. This is a slight change from Lam
(self-reporting). We also screened participants to have reasonable         et al. [20], where users were given a limited time period and not a spe-
computer experience (which we deﬁne as using a computer more than          ciﬁc point. Our pilot testing showed that this change gave the most
20 hours per week). To ensure graph reading experience, all partici-       differentiation between visual representations.
pants were second-year or higher engineering students (average graph
reading skill was self-rated as 4.5 out of 5).                             4.5.2 Slope (global task)

<a id="p004-b006"></a>

<!-- p004-b006 -->
4.3 Apparatus                                                              Assessing the global slope required users to ﬁnd the time series with
                                                                           the highest increase during the whole displayed time period. Adapted
Both experiments were conducted on a standard Dell desktop com-            from Beattie and Jones [1], this task can often be solved by estimating
puter equipped with a mouse, a keyboard, and a 19” monitor set to          the slope of the lines in a simple line graph, but we were interested in
1280×1024 resolution. The experimental application was maximized           knowing how this strategy would translate to other graph techniques.
on the screen. Participants only used the mouse during the actual trials.
                                                                           4.5.3 Discrimination (global task)

<a id="p004-b007"></a>

<!-- p004-b007 -->
The discrimination task, adapted from Simkin and Hastie [27], con-
                                                                           sisted of having the user determine which time series had the highest
                                                                           value at a point speciﬁc to each series. For example, for a trial with two
                                                                           time series, the user would be asked to determine whether the value of

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
series A at point pA was greater than series B at point pB. In other       4.7.2 Number of Time Series
words, the primary task here was to ﬁnd the individual values of each
time series and then ﬁgure out which one was the largest one.              Previous studies have mostly restricted themselves to only comparing
                                                                           two data series [16, 27], but we are interested in how this number
   Discrimination points were created by evenly splitting the time di-     would impact performance. Therefore, we included the number of
mension, adding one point per time series. Each point was indicated        time series to concurrently display as a factor. Pilot testing yielded
with a tick mark on the horizontal axis as well as a label showing the     three different levels: 2, 4, and 8 simultaneous time series.
series name. The label was drawn using the corresponding color of
each series. The order of discrimination points along the horizontal       4.7.3 Total Chart Size
axis was randomly generated (but the actual positions were ﬁxed).
                                                                           In this work, we are mainly targeting the comparison and comprehen-
4.6 Procedure                                                              sion of multiple time series, such as studying trends over time for mul-
                                                                           tiple stocks, disease outbreaks in different parts of a state, or visitors
Participants were asked to ﬁll out a demographic questionnaire prior       to various museums in a city. In these situations, the amount of screen
to starting a session. They were then placed in front of the study com-    space that the visualization consumes is an important measure, so we
puter and given an introduction to the goals and purpose of the exper-     include this as a factor. Furthermore, because of the potential for sum-
iment by the test administrator.                                           marization, aggregation, or windowing on the horizontal (time) axis,
                                                                           it is primarily vertical screen space that is important. Our pilot studies
   Trials were blocked by task type, then line graph visualization type:   indicated three suitable levels for the chart size: 48, 96, and 192 pixels.
trials would all be of the same task, and a participant would ﬁnish all
trials for a particular visualization type before moving on to another.       Note in the above description that different visualizations use dif-
This was an intentional design to enable participants to only deal with    ferent space management schemes; simple and braided graphs use a
a single task and visualization style at a time. In addition, partici-     single graph area, whereas small multiples and horizon graphs split the
pants would undergo a training phase for each visualization type prior     available space into equal-sized subgraphs, one per each time series.
to undertaking the trials for that block. The training would consist       In other words, given 8 time series to visualize, and 48 pixels to do it
of the administrator describing the technique (using a script) and then    in, a simple line graph could use the full 48 pixels for all series (but
showing how to solve the different task for a single training trial. Par-  force users to cope with occlusion for overlapping lines). A horizon
ticipants were then asked to repeatedly solve trials on their own until    graph, on the other hand, would only allocate 48/6 = 6 pixels to each
they were able to correctly solve three consecutive training trials.       individual graph, but instead support a virtual resolution [16] (which
                                                                           for a 2-band horizon graph consequently is twice the space allocation
   During the training session, the participants were given feedback       per graph). These are all intrinsic properties of each visualization type,
as to whether their answer was correct and could choose to repeat a        and we therefore incorporate this into the experimental design.
training trial (with new data), regardless of being correct or not. No
such feedback or choice was given during the actual trials.                4.8 Study Design

<a id="p005-b002"></a>

<!-- p005-b002 -->
Participants were instructed to perform each trial as quickly as pos-   We included the following factors in our study (all within-subjects):
sible (mirroring a realistic overview task). They were allowed (and
encouraged) to ask questions about trials and techniques during the           • Visualization type (V): Simple (SG), SmallMultiples (SM),
training phase, but not during the actual trial phase. An average ex-            Horizon (HG), Braided (BG)
perimental session lasted up to two hours. To enable time for rest and
general questions, each individual trial was interleaved with an inter-       • Number of time series (N): 2, 4, 8
mission screen. While on this screen, there was no timer running.             • Total chart size (S): 48 px (small), 96 px (medium), 192 px

<a id="p005-b003"></a>

<!-- p005-b003 -->
4.7 Experimental Conditions                                                      (large) (spacing not included for split space graphs)
                                                                              • Task (T): Maximum, Slope, Discrimination
4.7.1 Visualization Type
                                                                              We designed the study as a within-subjects factorial analysis on the
This factor controlled the line graph visualization type used to display   above factors, yielding a V ×N ×S ×T design with 4×3×3×3 = 108
the time series data on the screen:                                        different conditions. In addition, each condition was repeated 2 times
                                                                           to increase robustness, yielding a total of 216 trials per participant.
   • Simple graph (SG): A basic line graph visualization where the
      whole vertical space was used for a single graph containing all         The order of tasks was not counterbalanced, but rather given in the
      time series, each drawn with colored lines.                          order of simple to complex to better prepare participants for the more
                                                                           difﬁcult task (Discrimination) at the end. The order of visualization
   • Small multiples (SM): A set of simple line graphs, one per time       types was counterbalanced between subjects using a Latin square to
      series, where each graph was given an equal amount of vertical       avoid systematic effects of practice; the order of size and number of
      screen space. Lines were drawn using their corresponding col-        time series was randomized within each visualization block.
      ors. Value (Y) axes used the same scale across all charts.
                                                                              With 16 participants and 216 trials per participant, the study sys-
   • Horizon graph (HG): A set of 2-band1 horizon graphs, one              tem collected time and correctness measurements for a total of 3,456
      per time series, where each graph was given an equal amount          individual trials for the whole experiment.
      of vertical screen space. Graphs were drawn using the standard
      red/blue horizon color scheme. Value (Y) axes used the same          4.9 Study Design Choices
      scale across all charts, and the baseline reference for the graph
      was set to the average of the extents to fully utilize the graph’s   Prior to conducting the actual experiment, we performed an extensive
      virtual resolution (equal ranges on each side of the baseline).      pilot study involving 10 students from our university and including
                                                                           several candidate tasks and visualizations. We used the results from
   • Braided graph (BG): A single braided line graph using the             this pilot to inform the ﬁnal design decisions for the study. In the spirit
      whole vertical space where each time series was drawn as a ﬁlled     of Lam et al. [20], we here discuss these design decisions:
      line graph using its corresponding color.
                                                                              • Synthetic data. We follow the conventions of Heer et al. [16] and
    1Two bands is the optimal number for small graph sizes [16].                 Lam et al. [20] in using synthetic data to allow control over the
                                                                                 characteristics of each time series.

<a id="p005-b004"></a>

<!-- p005-b004 -->
• Tasks. We limit our study to only three tasks—maximum, slope,
                                                                                 and discrimination—to keep the experiment manageable in time
                                                                                 and effort for the participants. Our choice of tasks was informed
                                                                                 by the pilot study to be representative of general tasks for time
                                                                                 series data, and also by similar studies.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
• Static representations. Our evaluation only involves static visual          Table 3. Effects of factors on time (ANOVA).
      representations and avoids animation. We base this on ﬁndings
      that suggest that animation gives signiﬁcantly lower accuracy for    Task  Factors                 df, den               Fp
      trend visualization compared to static charts [25].
                                                                           All   Visualization type (V)  3, 45 20.49 **
   • No interaction. In the spirit of classic graphic perception exper-
      iments, we evaluated the different techniques based on their vi-           Number of time series (N) 2, 30 858.92 **
      sual representation alone, disabling brushing, drill-down, zoom-
      ing, and other interactive operations.                                     Total chart size (S)    2, 30 1.37

<a id="p006-b002"></a>

<!-- p006-b002 -->
• No stacked graphs. We opted not to include stacked graphs after             Task (T)                2, 30 24.42 **
      our pilot study showed—both from the performance results and
      from comments given by participants—that stacked graphs were               V*N                     6, 90 5.40 **
      mostly unsuitable for the tasks studied in this experiment. This
      decision is supported by the legibility issues of stacked graphs           V*T                     6, 90 96.70 **
      discussed by Byron and Wattenberg [2], and previous results on
      graphical perception by Cleveland and McGill [4].                          N*T                     4, 60 25.47 **

<a id="p006-b003"></a>

<!-- p006-b003 -->
• Color choice. We used the standard “Dark2” isoluminant color                V*N*T                   12, 180 5.63 **
      scale for categorical data proposed by Brewer [15] to ensure con-
      sistent graphical perception of each time series. However, hori-     Max Visualization type (V)    3, 45 72.95 **
      zon graphs by design use a speciﬁc color scheme as an intrinsic
      part of their mapping [10]: blue for positive values (i.e., above          Number of time series (N) 2, 30 152.69 **
      the baseline), and red for negative values (below the baseline).
      We do not see this as a confounding factor; each series is indi-           Total chart size (S)    2, 30 0.78
      vidually labeled, and a color legend is integrated with the display
      (below all graphs) to ease color identiﬁcation.                            V*N                     6, 90 5.40 **

<a id="p006-b004"></a>

<!-- p006-b004 -->
• Number of series. We limited our study to include only up to          Disc Visualization type (V)   4, 56 167.46 **
      eight concurrent time series to make trials tractable for shared-
      space line graph techniques. Realistic tasks often involve many            Number of time series (N) 2, 30 611.23 **
      more than eight time series, but this typically requires creating
      small multiples for the series, and so we regard this as being out-        Total chart size (S)    2, 30 4.55 *
      side the scope of this experiment. For example, Lam et al. [20]
      study low data resolution techniques for these situations.                 V*N                     6, 90 17.29 **

<a id="p006-b005"></a>

<!-- p006-b005 -->
5 RESULTS                                                                  Slope Visualization type (V)  4, 56 12.77 **

<a id="p006-b006"></a>

<!-- p006-b006 -->
Our experiment used two repetitions for each experimental condition.             Number of time series (N) 2, 30 227.65 **
We used the average of the two repetitions for the following analysis.
In the following treatment, we ﬁrst discuss correctness and completion           Total chart size (S)    2, 30 0.16
time for all tasks. We then present results for each task individually.
                                                                                 V*N                     6, 90 0.63
   Correctness Table 2 summarizes the main effects on correctness
for all tasks, analyzed using logistic regression. Figure 9(a) shows the         * = p ≤ 0.05, ** = p ≤ 0.001.
correctness as a function of the visualization type and the task. Each
individual task yielded the same signiﬁcant effects, so we choose not      shows time as a function of S and T . As can be seen from the table, the
to present these results in full detail.                                   number of time series N has a signiﬁcant main effect on completion
                                                                           time, but total chart size S has no signiﬁcant effect.
   From the table we can see that visualization type is not signiﬁcant
for correctness. This is as we expected—there should be no accuracy           Completion times for each task as a function of the visualization
difference for the overview tasks included here—and it indicates that      type are shown in Figure 10. We analyzed this effect using a Tukey
the participants were equally careful, regardless of line graph type.      HSD test; Figure 11 shows pairwise relations for all tasks (p < .05).

<a id="p006-b007"></a>

<!-- p006-b007 -->
Table 2. Effects of factors on correctness (logistic regression).          6 INFORMAL FOLLOW-UP USER STUDY

<a id="p006-b008"></a>

<!-- p006-b008 -->
Task  Factors                 df, den  Fp                                  Our results are limited to up to eight concurrent time series, but
                                                                           many realistic tasks involve substantially higher numbers of series. To
All   Visualization type (V)  3, 45 1.40                                   study this effect closer, we designed an informal follow-up experiment
                                                                           where we investigated performance for higher numbers of time series.
      Number of time series (N) 2, 30 32.95 **
                                                                              We wanted experienced visualization users because of the high
      Total chart size (S)    2, 30 5.05 *                                 numbers of time series we were investigating. For this reason, we re-
                                                                           cruited four unpaid participants (all male) from another visualization
      Task (T)                2, 30 6.81 *                                 laboratory at our university. As opposed to attempting to get statisti-
                                                                           cally signiﬁcant results with such a small participant pool, we set out
      * = p ≤ 0.05, ** = p ≤ 0.001.                                        only to capture completion time data for comparison in graphical form.
                                                                           We chose the discrimination task because it was the most taxing task
   Completion Time The time to complete a trial was measured               (by virtue of having the highest average completion time).
from when the charts were ﬁrst displayed to when the user clicked
the Okay button on the answer dialog. We found that the time samples          Because our main study did not show a signiﬁcant effect for total
violated the normality assumptions of the analysis of variance, so we      chart size S given our parameters (down to 6 pixels per chart for split
analyzed the logarithm of the times (other assumptions were met).          space graphs), we opted to ﬁx the chart size to 6 pixels per time series,
                                                                           and instead allocated total chart size to be proportional to the number
   Table 3 summarizes the main effects on completion time using a          of time series (i.e., S = N × 6 pixels). However, as for the number of
repeated-measures analysis of variance (RM-ANOVA). We analyze              time series N, we included 2, 4, 8, 10, 12, 14, and 16 concurrent series.
both all tasks combined, as well as each task individually. Figure 9(b)    Color choice is a problem for this many series—we based our colors
shows completion time as a function of both N and T , and Figure 9(c)      on the 12-color qualitative color scheme proposed by Brewer [15].

<a id="p006-b009"></a>

<!-- p006-b009 -->
With 4 participants and 28 trials for each, we collected data for 112
                                                                           individual trials. Figure 12 plots time for V and N, where we can note
                                                                           that split-space techniques seem to scale better for higher values of N.

<a id="p006-b010"></a>

<!-- p006-b010 -->
7 DISCUSSION

<a id="p006-b011"></a>

<!-- p006-b011 -->
We can summarize our ﬁndings as follows:

<a id="p006-b012"></a>

<!-- p006-b012 -->
• Shared-space techniques (SG and BG) were faster than split-
                                                                                 space techniques for the local Maximum task (conﬁrming H1);

<a id="p006-b013"></a>

<!-- p006-b013 -->
• Split-space techniques (SM and HG) were faster than shared-
                                                                                 space techniques for the dispersed Discrimination task (H2);

<a id="p006-b014"></a>

<!-- p006-b014 -->
• The Slope task, with dispersed visual span, was special—SM and
                                                                                 SG were fastest here;

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
(a) Correctness (V × T ).  (b) Completion time (N × T ).                                   (c) Completion time (S × T ).

<a id="p007-b002"></a>

<!-- p007-b002 -->
Fig. 9. Correctness and completion time plots for the overall study (all tasks combined).

<a id="p007-b003"></a>

<!-- p007-b003 -->
(a) Discrimination task.   (b) Maximum task.                                               (c) Slope task.

<a id="p007-b004"></a>

<!-- p007-b004 -->
Fig. 10. Completion time as function of visualization type V for each task.

<a id="p007-b005"></a>

<!-- p007-b005 -->
• Higher numbers of concurrent time series caused decreased cor-          Fig. 11. Pairwise relations for completion time for all three tasks. Arrows
      rectness and increased completion time (conﬁrming H3); and             indicate that the source is signiﬁcantly faster than the destination. Tech-
                                                                             niques on the same level have no signiﬁcant completion time difference.
   • Decreased display space allocation had a negative impact on cor-
      rectness, but had little effect on time (partially conﬁrming H4).      graphs (BG). This indicates that these former two representations are
                                                                             more robust towards different task types than the latter two.
7.1 Explaining the Results
                                                                                For shared-space techniques, the clutter problem is compounded by
The results from this study conﬁrm our intuition that different visual       the limited color acuity of the human visual system—it is plain difﬁ-
representations have different strengths and weaknesses—a perhaps            cult to differentiate between eight (or sixteen, for the follow-up study)
not surprising result. However, these ﬁndings can be useful as guide-        unique colors, particularly when each color is represented by a thin
lines for designers looking to build visualization systems based on line     line. Our braided graph was designed to improve color perception by
graph representations. We believe that superimposed (shared-space)           ﬁlling the area under each curve. However, while braided graphs were
techniques excel at comparisons with a local visual span because these       better than both small multiples and horizon graphs for the Maximum
techniques have the beneﬁt that the comparison is done in the same           task, it was only equivalent and never better than the simple graph.
space. Juxtaposed (split-space) techniques require the user’s gaze to        Therefore, it is not clear this technique fully reached its design goals.
travel vertically between different screen regions for comparison.
                                                                                One surprising outcome of our study is that the total display chart
   However, for dispersed visual span tasks, we introduce an addi-           size had no signiﬁcant effect on completion time. In other words, it ap-
tional horizontal travel distance necessary for the comparison. In a         pears that participants did not become slower when the chart size de-
shared-space representation, clutter and overlap between time series         creased. We explain this by that participants were asked to solve each
is inevitable and increases as the number of series increases, and this      trial as quickly as possible and thus tended to use the same amount of
makes following individual lines over a distance difﬁcult. Split-space
techniques, on the other hand, do not have this problem because they
disambiguate each series using vertical distance, and managing large
visual spans becomes easier. For this reason, split-space techniques are
more robust against high numbers of concurrent series for dispersed
tasks. This is particularly clear from the results from the follow-up
study, where the overlap and clutter is signiﬁcant at high values of N.

<a id="p007-b006"></a>

<!-- p007-b006 -->
Having said that, the pairwise comparisons in Figure 11 do show
that for these three tasks at least, simple graphs (SG) and small multi-
ples (SM) end up at the top more often than horizon (HG) and braided

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Fig. 12. Interaction of V × N for completion time for the follow-up study.        [5] F. E. Croxton and H. Stein. Graphic comparisons by bars, squares, circles,
                                                                                       and cubes. Journal of the American Statistical Association, 27(177):54–
time regardless of chart size. This was manifested in decreased cor-                   60, 1932.
rectness instead, on which chart size did have a signiﬁcant effect; in
other words, a classic time/accuracy trade-off.                                   [6] F. E. Croxton and R. E. Stryker. Bar charts versus circle diagrams. Jour-
                                                                                       nal of the American Statistical Association, 22(160):473–482, 1927.
   Finally, horizon graphs were signiﬁcantly slower than all other tech-
niques for the maximum task, the quickest (and presumably easiest)                [7] W. C. Eells. The relative merits of circles and bars for represent-
task. We speculate that this is because horizon graphs are not really                  ing component parts. Journal of the American Statistical Association,
preattentively perceivable, but require some cognitive effort to decode.               21(154):119–132, 1926.

<a id="p008-b002"></a>

<!-- p008-b002 -->
7.2 Generalizing the Results                                                      [8] G. Ellis and A. J. Dix. A taxonomy of clutter reduction for information
                                                                                       visualisation. IEEE Transactions on Visualization and Computer Graph-
The design of this experiment is broad enough that our results should                  ics, 13(6):1216–1223, 2007.
be generalizable to other settings and tasks. The results are also con-
sistent with previous work on graphical perception for statistical data           [9] N. Elmqvist and J.-D. Fekete. Hierarchical aggregation for information
graphics [1, 16, 27]. In particular, according to the reasoning above,                 visualization: Overview, techniques and design guidelines. IEEE Trans-
simple graphs and small multiples in general appear to be most versa-                  actions on Visualization and Computer Graphics, 2010. to appear.
tile of the visual representations tested in this work.
                                                                                 [10] S. Few. Time on the horizon. Visual Business Intelligence Newslet-
   On the other hand, our study, while fairly comprehensive, only in-                  ter, June/July 2008. http://www.perceptualedge.com/
cludes three of the many potential tasks users may want to perform on
a time series visualization. In particular, our chosen tasks are designed              articles/visual_business_intelligence/time_on_
for quick overview and not detailed drill-down, whereas the virtual                    the_horizon.pdf.
resolutions of horizon graphs and the shared space of superimposed               [11] P. J. FitzPatrick. Leading British statisticians of the Nineteenth Cen-
techniques may lend themselves to this kind of detail task. Conduct-                   tury. Journal of the American Statistical Association, 55(289):38–70,
ing an accuracy-based evaluation is left for future studies on this topic.             Mar. 1960.
                                                                                 [12] M. Friendly. A brief history of data visualization. Handbook of Compu-
   Finally, as our results show, there clearly is a limit to how many                  tational Statistics: Data Visualization, III, 2007.
time series are practical to display simultaneously before the visual            [13] D. J. Gillan. A componential model of human interaction with graphical
clutter becomes too high for effectively perceiving individual series.                 displays. ACM SIGCHI Bulletin, 25(3):64–66, 1993.
For higher values of N, we must instead turn to methods involving                [14] D. J. Gillan and A. B. Callahan. Componential model of human interac-
compact visual representations [20], temporal queries [17], or aggre-                  tion with graphs: VI. cognitive engineering of pie graphs. Human Fac-
gation [9]. In other words, it is clear that visualizing individual tempo-             tors, 42(4):556–591, 2000.
ral data series is not generalizable to any number of concurrent series.         [15] M. A. Harrower and C. A. Brewer. ColorBrewer.org: An online tool for
                                                                                       selecting color schemes for maps. The Cartographic Journal, 40(1):27–
8 CONCLUSION AND FUTURE WORK                                                           37, 2003.
                                                                                 [16] J. Heer, N. Kong, and M. Agrawala. Sizing the horizon: the effects of
We have presented results from a user study on the graphical percep-                   chart size and layering on the graphical perception of time series visu-
tion of multiple simultaneous time series. Our results show that su-                   alization. In Proceedings of the ACM CHI 2009 Conference on Human
perimposed line graph techniques work best for local tasks, whereas                    Factors in Computing Systems, pages 1303–1312, 2009.
juxtaposed techniques work best for dispersed ones.                              [17] H. Hochheiser and B. Shneiderman. Dynamic query tools for time se-
                                                                                       ries data sets: timebox widgets for interactive exploration. Information
   In our future endeavors, we would like to study graphical perception                Visualization, 3(1):1–18, 2004.
for massive numbers of time series. Virtually all data can be analyzed           [18] W. Huang, P. Eades, and S.-H. Hong. Beyond time and error: a cognitive
with respect to time, and it is not unusual to have datasets consisting                approach to the evaluation of graph drawings. In Proceedings of BELIV,
of hundreds, if not thousands, of time series. One promising approach                  pages 1–8, 2008.
is to aggregate time series (e.g., [29]) and visualize the aggregates.           [19] L. Kaufman and P. J. Rousseeuw. Finding Groups in Data: An Introduc-
                                                                                       tion to Cluster Analysis. John Wiley & Sons, 1990.
ACKNOWLEDGMENTS                                                                  [20] H. Lam, T. Munzner, and R. Kincaid. Overview use in multiple visual
                                                                                       information resolution interfaces. IEEE Transactions on Visualization
This research was partly funded by Google, Inc. under the project                      and Computer Graphics, 13(6):1278–1285, 2007.
“Multi-Focus Interaction for Time-Series Visualization.”                         [21] G. L. Lohse. A cognitive model for understanding graphical perception.
                                                                                       Human-Computer Interaction, 8(4):353–388, 1993.
REFERENCES                                                                       [22] J. Lohse. A cognitive model for the perception and understanding of
                                                                                       graphs. In Proceedings of the ACM CHI’91 Conference on Human Fac-
 [1] V. Beattie and M. J. Jones. The impact of graph slope on rate of change           tors in Computing Systems, pages 137–144, 1991.
      judgments in corporate reports. ABACUS, 38(2):177–199, 2002.               [23] L. V. Peterson and W. Schramm. How accurately are different kinds
                                                                                       of graphs read? Educational Technology Research and Development,
 [2] L. Byron and M. Wattenberg. Stacked graphs — geometry & aes-                      2(3):178–189, June 1954.
      thetics. IEEE Transactions on Visualization and Computer Graphics,         [24] W. Playfair. The commercial and political atlas: Representing, by means
      14(6):1245–1252, Nov./Dec. 2008.                                                 of stained copper-plate charts, the progress of the commerce, revenues,
                                                                                       expenditure and debts of England during the whole of the Eighteenth
 [3] W. S. Cleveland. Visualizing Data. Hobart Press, Summit, NJ, 1994.                Century, 1786.
 [4] W. S. Cleveland and R. McGill. Graphical perception: Theory, experi-        [25] G. Robertson, R. Fernandez, D. Fisher, B. Lee, and J. Stasko. Effective-
                                                                                       ness of animation in trend visualization. IEEE Transactions on Visualiza-
      mentation and application to the development of graphical methods. Jour-         tion and Computer Graphics, 14(6):1325–1332, 2008.
      nal of the American Statistical Association, 79(387):531–554, Sept. 1984.  [26] T. Saito, H. N. Miyamura, M. Yamamoto, H. Saito, Y. Hoshiya, and
                                                                                       T. Kaseda. Two-tone pseudo coloring: Compact visualization for one-
                                                                                       dimensional data. In Proceedings of the IEEE Symposium on Information
                                                                                       Visualization, pages 173–180, 2005.
                                                                                 [27] D. Simkin and R. Hastie. An information-processing analysis of
                                                                                       graph perception. Journal of the American Statistical Association,
                                                                                       82(398):454–465, June 1987.
                                                                                 [28] E. R. Tufte. The Visual Display of Quantitative Information. Graphics
                                                                                       Press, Cheshire, Connecticut, 1983.
                                                                                 [29] J. J. van Wijk and E. R. van Selow. Cluster and calendar based visual-
                                                                                       ization of time series data. In Proceedings of the IEEE Symposium on
                                                                                       Information Visualization, pages 4–9, 1999.
