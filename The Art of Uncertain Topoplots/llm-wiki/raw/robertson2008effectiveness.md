---
id: "robertson2008effectiveness"
title: "robertson2008effectiveness"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/robertson2008effectiveness.pdf"
source_sha256: "5777b71c9581e5f9b4b28691f80a52feea1b9c0611315c8f1f97eb925303fe31"
extraction_format: 1
---

# robertson2008effectiveness — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Effectiveness of Animation in Trend Visualization

<a id="p001-b002"></a>

<!-- p001-b002 -->
George Robertson, Roland Fernandez, Danyel Fisher, Bongshin Lee, and John Stasko

<a id="p001-b003"></a>

<!-- p001-b003 -->
Abstract— Animation has been used to show trends in multi-dimensional data. This technique has recently gained new
prominence for presentations, most notably with Gapminder Trendalyzer. In Trendalyzer, animation together with interesting data
and an engaging presenter helps the audience understand the results of an analysis of the data. It is less clear whether trend
animation is effective for analysis. This paper proposes two alternative trend visualizations that use static depictions of trends:
one which shows traces of all trends overlaid simultaneously in one display and a second that uses a small multiples display to
show the trend traces side-by-side. The paper evaluates the three visualizations for both analysis and presentation. Results
indicate that trend animation can be challenging to use even for presentations; while it is the fastest technique for presentation
and participants find it enjoyable and exciting, it does lead to many participant errors. Animation is the least effective form for
analysis; both static depictions of trends are significantly faster than animation, and the small multiples display is more accurate.
Index Terms—Information visualization, animation, trends, design, experiment.

<a id="p001-b004"></a>

<!-- p001-b004 -->
1 INTRODUCTION: TREND VISUALIZATION                                             for visualizing trends in multiple dimensions, and describes a user
                                                                                study that evaluates the three approaches for both presentation and
Informally, the term trend means to have a general tendency                     analysis. We are interested in understanding how effective these
(Webster’s Dictionary). A trend in data is an observed general                  visualizations are for users, both as observers of a presentation and
tendency. The most common way to see a trend in data is to plot a               as analysts.
variable’s change over time on a line chart or bar chart. If there is a
general increase or decrease over time, this is perceived as a trend up         2 MULTI-DIMENSIONAL TRENDS: GAPMINDER TRENDALYZER
or down. If there is a general increase/decrease that reverses
direction, it is perceived as a reversing trend (for up to a few                Gapminder Trendalyzer was created by Hans, Ola, and Anna Rosling
reversals). If there are more than a few reversals, it appears to be            in 2003 as a technique for using animation to illustrate trends in
cyclic or noisy data, and no trend is perceived.                                multi-dimensional data. Trendalyzer uses a bubble chart to show
                                                                                three dimensions of data, one for the X-axis, one for the Y-axis, and
    Plotting multiple variables on a timeline (as in a multiple line            one for the bubble size, animated over changes in a fourth dimension
chart) sometimes allows the user to see counter-trends. For example,            (time). For example, when looking at UN statistics for various
if most of the variables are generally increasing and a few are                 countries, the X-axis might show life expectancy, the Y-axis might
decreasing, the decreasing variables can pop out and be perceived as            show infant mortality rate, and the bubble size might show
counter-trends. If there is not much variation for any variable, it is          population size, with each bubble representing a country. Figure 1
possible to fit a regression line or curve and plot it as a trend line or       shows three sample frames from an animated bubble chart similar to
trend curve. More formally, trend estimation is a statistical technique         Gapminder Trendalyzer. The trend over time is shown as an
for identifying these trend lines or trend curves [5]. For purposes of          animation over time, with the bubbles changing position and size to
discussion in this paper, we will focus only on informal trends that            indicate the current data values for each country at a particular time.
can be perceived visually without statistical trend estimation.                 In the case illustrated in Figure 1 and Video Figure 1, the animation
                                                                                shows a general trend for most countries to increase life expectancy
    The simple approach described above only works for a number of              while decreasing infant mortality rate. However, several anomalies
variables along one dimension plotted against another dimension                 pop out during the animation. For example, Rwanda’s life
(usually time). What is the best way to see trends in two or three              expectancy starts decreasing rapidly in 1990; this is shown in the
dimensions simultaneously?                                                      fourth frame of Figure 1 with Rwanda highlighted.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Gapminder Trendalyzer [8] is an animated bubble chart designed                  Hans Rosling used this technology to make presentations at TED
to show trends over time in three dimensions. Both the size and                 (Technology, Entertainment, Design) 2006 [16] and TED 2007 [17],
locations of bubbles smoothly animate as time passes. This technique            evoking a strong favourable response from the audiences. This
appears to be very effective in presentations, where a presenter tells          technique allows the observer to see trends in the informal sense:
the observer where to focus attention. It makes the data come to life,          they can observe the general direction of movement of data over
and emphasizes the critical results of an analysis. This has been done          time. That is, there is no formal trend estimation. This is a very
with large screens and audiences, but is probably true even for an              dramatic way to show trends, especially in a presentation. When
individual presenting results to another individual; the point is that          Hans Rosling uses it, he is telling a story about the data and at key
the presenter knows what is about to happen and directs the                     points in the presentation primes the observer to look at a particular
observers’ attention to an area of interest. However, during analysis           part of the bubble chart before some significant event occurs. The
or data exploration, there is no presenter telling the analyst where to         effect adds a sense of excitement to the data: the movement of the
look. In practice, this means the analyst must replay the animation             bubbles becomes a critical part of the story.
several times to identify anomalies in the trends. So, this approach
may be less effective for analysis and data exploration.                            Others have copied this approach. MicroStrategy has an
                                                                                Animated Bubble Chart [12] that adds the ability to collapse related
    This paper proposes two alternatives to animated bubble charts              bubbles into an aggregate bubble (e.g., show one bubble for a
                                                                                continent). This aggregation technique reduces clutter and occlusion,
• George Robertson, Roland Fernandez, Danyel Fisher, Bongshin Lee are           but anomalies of interest are potentially hidden from view. Report
   with Microsoft Research, E-Mail: {ggr, rfernand, danyelf,                    Portal has a Moving Bubble Chart [13] which adds the ability to
   bongshin}@microsoft.com.                                                     identify which dimensions of a data cube to map to which axes.

<a id="p001-b006"></a>

<!-- p001-b006 -->
• John Stasko is with Georgia Institute of Technology, E-Mail:                      These techniques appear to work well for presentation of a
   stasko@cc.gatech.edu.                                                        modest number of data points (perhaps up to about 200), but several

<a id="p001-b007"></a>

<!-- p001-b007 -->
Manuscript received 31 March 2008; accepted 1 August 2008; posted online
27 October 2008. For information on obtaining reprints of this article, please
send e-mail to: tvcg@computer.org.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Fig. 1. Three frames of animation from the Trendalyzer-like animation tool used for the study. In the tool, the image smoothly animates
between images at one year intervals. All images share the same axes. Note the convergence of most countries moving toward the bottom-
right corner: high life-expectancy, low infant mortality. The fourth frame highlights one country (Rwanda) which has a counter-trend.

<a id="p002-b002"></a>

<!-- p002-b002 -->
questions remain, which we explore in the remainder of this paper.    error prone for analysis. If there is a lot of variability in the data,
What effect does the dataset size have? Does this technique work for  there will be a lot of random motion, making it hard to perceive
analysis, where the user does not know where to look initially? Are   trends. If there are too many data points, there will tend to be a lot of
there alternative trend visualizations that are more effective under  clutter and counter-trends will be harder to observe. In this section,
some conditions, and what are those conditions?                       we describe two alternative trend visualizations that may solve some
                                                                      of these potential problems.
3 ALTERNATIVE MULTI-DIMENSIONAL TREND VISUALIZATIONS
                                                                      3.1 Traces Visualization
In preliminary experiments, we found that one key aspect of
presentations featuring animation was having a narrator explaining    Trendalyzer provides the user with the ability to select particular
what the data was doing, and highlighting important features. By      bubbles and have the animation show a trace line for each of the
directing the audience’s attention, the presenter can encourage them  selected bubbles as it progresses (as shown in the fourth frame of
to follow the data points of most interest. In contrast, when         Figure 1). This is very helpful in verifying apparent anomalies (e.g.,
animation is used for analysis on unfamiliar data, the analyst does   counter-trends) seen during an animation. Imagine turning all of the
not know what points will be salient, and so will play the animation  trace lines on at the end of the time sequence. You would see all of
hoping that something pops out. The analyst may see several areas     the trace lines simultaneously, with most anomalies popping out in
that look interesting, and will replay the animation several times    that single view. This is the basis for the Traces Visualization shown
focusing on each of the potentially interesting areas. This is a      in Figure 2. The Traces visualization shows bubbles at every one of
potential problem, perhaps making trend animation slower and more     their x, y locations and sizes over all time. They are then connected
                                                                      with edges to help clarify their sequence.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Fig. 2. Traces Visualization shows all trace lines simultaneously.

<a id="p003-b002"></a>

<!-- p003-b002 -->
Anomalies pop-out and can be examined without animation, so           trace line for each item (see Figure 3). Each of the small multiple
analysis may perhaps be faster and less error prone. Points that move     frames shares x, y, and size axes; they are further grouped by
continuously through a range of values appear as clear trend lines.       continent and ordered alphabetically within each group.

<a id="p003-b003"></a>

<!-- p003-b003 -->
One key challenge must be addressed in the design of this view.           In the design of the small multiples, we also need to find a way to
The direction of flow of the trend must be made visually apparent,        allow users to know which direction the line is moving. The
since there is no animation to indicate direction. We solved this         direction of flow is no longer discernable because each trace line is
problem by using transparency of bubbles, fading from mostly              now much smaller. In addition, the original encoding of bubble size
transparent in the earliest to mostly opaque in the latest bubbles of     is not as meaningful because the bubbles are so small. We solved this
the sequence. We did the same thing with the lines connecting             problem by changing the encoding of bubble size to encode direction
bubbles, so that it is possible to perceive direction of flow even for    of trace flow, from smallest to largest bubble, with the largest being
smaller bubbles further apart. This can be seen in Figure 2 with          the original bubble size encoding at the end of the sequence.
Rwanda, the country on the far left, which has rapidly decreasing life
expectancy. In addition, it was necessary to render larger bubbles            Anomalies now pop out without any clutter, so we would expect
first, to avoid occluding smaller bubbles.                                an analyst using this method to experience comparatively few errors.
                                                                          However, the user has to scan the entire array of small multiples to
    One potential problem with Traces is that counter-trends that         answer certain types of questions. That serial process potentially
occur in the midst of many other trends may be lost in the clutter and    could take longer. But compared with animation, the additional time
be hard to discern. Indeed, all lines that have the same, or similar,     may be offset because there is no need to replay the animation to
data (even if offset in time) will be drawn over each other, as many      spot anomalies.
of the countries in the middle of Figure 2 are. In addition, in a static
view, reversals may be occluded: it can be hard to tell if a point is         Another issue is that the total number of data points is probably
retracing its steps. This problem also occurs in animation of the same    limited to around 200 before some kind of aggregation is required.
cases, but to a lesser degree.                                            However, this limit is also true of animation and traces. This limit is
                                                                          based on informal observation of 200 data points using all three
3.2 Small Multiples Visualization                                         techniques. In the case of small multiples, the size of each individual
                                                                          display is nearly too small to effectively see the trace line. In the case
One way to deal with clutter that occurs for both animation and           of animation and traces, the clutter becomes so extreme that it
traces is to use a small multiples display [18], showing a separate       becomes hard to find the anomalies.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Fig. 3. Small Multiples Visualization shows trace lines for each country separately.

<a id="p004-b002"></a>

<!-- p004-b002 -->
4 ANIMATION                                                            also supports this hypothesis. Ware also points out similar issues in
                                                                       flow visualization [20].
Before describing the study of these three trend visualizations, we
will describe some issues with animation, based on prior work.             Unlike transition animations, which primarily help the user stay
Animation is a sequence of images used to convey the illusion of       in context, trend animation conveys meaning. Timing is probably
movement [6]. Animation is inherently a change of some visual          much longer because of the complexity of what is moving, and
representation over time, hence is naturally used to facilitate        because the anomalies being sought are only seen in the movement.
perception of changes in some model over time. Animation has been      While a transition animation moves from a still view to a new still
used in user interfaces for a variety of purposes [1]. Animation in    view, a trend animation must move continuously between states. In
visualization has been used to show changes of several kinds: 1)       the studies report in this paper, we use 10 seconds for an animation
transitions of data from one state to another [15][14][10], 2)         depicting 25 years of data; as such, we animate at 2.5 years per
transitions between one view and another [4], 3) illustration of how   second. This choice appears to be reasonable, since most participants
something works [21], and 4) trends [8][12][13].                       in the study thought it was neither too fast nor too slow. A similar
                                                                       choice is made in Rosling’s demonstrations. But, we do not know the
    One early use of animation in visualization was for algorithm      optimal time for a trend animation. In our study, this is partially
animation. Kehoe et al. [11] describe a study that demonstrated that   solved by interaction. That is, users are provided a control that
animation did help and noted that it improved motivation, making a     allows them to pause and advance the animation as they wish.
difficult topic more approachable. This study suggests that using
animation for trend understanding could be valuable.                       Cleveland & McGill [7] describe how easily different graphical
                                                                       features are perceived and judged. Their results suggest that position
    Bartram [2] argues that animation evokes an emergent property      is judged far more accurately than area. In animated bubble charts,
of grouping when multiple, similar motions occur across a dense data   this implies that changes of position of bubbles will be much more
display. Thus, animation allows a user to immediately recognize        accurately judged that changes of bubble size. The implication is that
associated elements which may be widely dispersed, and this            it will not be easy to accurately observe trends or anomalies in
suggests that trends can be effectively portrayed with animation – if  bubble sizes during animation. Because of this, we did not rely on or
a group of data elements are all moving in generally the same          test bubble size animation in the study reported here.
direction, then a general trend will be perceived, and counter-trends
can become apparent. Ware’s [20] observation that the brain has a          Tversky et al. [19] are skeptical of many published animation
strong tendency to group moving objects in a hierarchical fashion      studies, citing problems with study methodology. In their own
                                                                       studies of use of animation to illustrate or communicate the workings

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
of complex systems, they found no benefit to animation. However,          5.3 Datasets
they acknowledge that the use of animation for transitions may well
lead to a benefit. Their studies do cast some doubt on the                All data came from the United Nations Common Database
effectiveness of animation for trends.                                    (http://unstats.un.org/unsd/cdb/) which provides historical data by
                                                                          country. We downloaded various tables for approximately 270
    Zongker and Salesin [21] counter Tversky’s argument by                countries for data from 1975 through 2000. The tasks, which will be
describing a number of design principles that make animation              described in the next section, were inspired by questions addressed
presentations effective.                                                  by Hans Rosling in his TED conference presentations [16][17]. In
                                                                          order to control the time for each task, we pared down the data to
    Baudisch et al. [3] describe a static alternative to animated         two study datasets, one with 80 countries and one with 18. These
transitions with their “Phosphor” system. In one of their studies, they   were chosen so that overall trends in the smaller datasets matched
demonstrated a case where use of a static depiction of motion was         overall trends in the full dataset.
faster than use of an animated alternative. Their strobe approach is
similar to what we propose in our Traces trend visualization.                 The datasets had missing data (i.e., some year’s values were
                                                                          missing from the UN data). In cases where the missing data was at
    Griffin et al. [9] compare animated maps to static small multiples    the beginning or end, data was extrapolated from nearby data. In
displays, finding significant advantages in both speed and accuracy       other cases, data was filled in with interpolated data. For the
for animated maps. Their small multiples display shows temporal           purposes of the study, it was not important that the data be entirely
slices, essentially showing stages of the animation as in Figure 1. In    accurate. Participants were told to answer questions based on what
contrast, our small multiples solution is showing slices through the      they saw, not on any preconceived notions or beliefs about countries.
data, showing only one trend line in each small multiples frame.
                                                                          5.4 Tasks
5 EXPERIMENTATION
                                                                          The experiment included 24 tasks (see Table 1), each with one to
We performed a study to test the effectiveness of the three trend         three required answers. In some cases, there were more than three
visualizations. We used a 3 (Visualization: Animation vs. Traces vs.      correct answers possible. Nine tasks had continents for answers and
Small Multiples) x 2 (Dataset size: Small vs. Large) x 2 (Use:            15 had countries for answers. There were 8 continents, so continent
Presentation vs. Analysis) mixed study design. The Presentation vs.       questions required choosing 1-3 out of 8. Country questions required
Analysis variable was between subjects, while each of the other           choosing 1-3 out of either 18 or 80. In either case, random guessing
variables was a 3 (Visualization) x 2 (Dataset size) within-subjects      was unlikely to provide a correct answer. Participants were asked to
design. The same datasets and tasks were used for both Presentation       work as quickly and accurately as possible.
and Analysis studies. As will be described below, the interaction
techniques were limited in the Presentation study.                                            Table 1. Sample of tasks used in study.

<a id="p005-b002"></a>

<!-- p005-b002 -->
5.1 Hypotheses                                                                  Select 3 countries whose rate of energy consumption was
                                                                            faster than their rate of GDP per capita growth.
We postulated four main hypotheses for the experiment.
    H1. Animation will be more effective than other techniques when             Select 2 countries with significant decreases in energy
                                                                            consumption.
used for Presentation and less effective than other techniques when
used for Analysis. That is, participants will be (a) faster and (b) make        Which country had the most significant decrease in GDP per
fewer errors in the Presentation condition.                                 capita?

<a id="p005-b003"></a>

<!-- p005-b003 -->
H2. Traces will be more effective than Animation when used for              Which continent had the most significant increase in GDP per
Analysis. That is, participants will be (a) faster and (b) make fewer       capita (i.e., the continent with largest percentage of countries with
errors in the Traces condition.                                             significant increases in GDP)?

<a id="p005-b004"></a>

<!-- p005-b004 -->
H3. Small Multiples will be more effective than Animation when              Select 2 countries whose GDP per capita increased first, then
used for Analysis. That is, participants will be (a) faster and (b) make    decreased later.
fewer errors in the Small Multiples condition.
                                                                                Which continent had the least changes in GDP per capita?
    H4. Participants will be more effective with small datasets than
with large datasets. That is, participants will be (a) faster and (b)         Bubbles were color-coded by continent, and a color legend
make fewer errors when working with Small datasets.                       appeared in the upper right (see Figures 2 and 3). If bubbles were
                                                                          selected, their colors remained and all other bubbles changed to grey.
5.2 Interaction Techniques
                                                                              Participants selected an answer by control-clicking on either a
To compare the performance of our three alternatives for trend            country bubble or a continent (in the color legend). There was a
visualization, it is important to describe the interaction techniques     yellow highlight around the area where the answer was expected
supported for each, and to ensure that differences in interaction         (i.e., either around the bubble chart or around the color legend).
techniques are understood with regards to the outcome of the study.       There was a “Give Up” option, but it was only used 2 times out of
                                                                          864 (24 x 2 x 18) trials. There was no time limit.
    For Animation, there is a Play button in the lower left corner
below the bubble chart (see Video Figure 1). When that button is              Task and visualization order were both counterbalanced. The
pressed, a 10 second animation of the changes over time is played.        order of dataset sizes in each study was fixed, with the smaller
During play, the button changes to a Pause button. To the right of the    dataset used first for each visualization. This allowed participants to
button is a time slider. The user can grab the time slider control and    build their skills as they proceeded with the tasks over time.
move to any point in time, moving the slider at any speed to control
playback speed (instead of the default 10 second playback). One or        5.5 Study Method
more bubbles may be selected by clicking on them, and deselected
by clicking a second time. When one or more bubbles are selected,         Both Analysis and Presentation conditions used a 3 (Visualization) x
selected bubbles show a trace, while unselected bubbles are greyed        2 (Dataset size) within-subjects design. Tutorials and tasks were the
out and show no trace. This makes the selected bubbles more salient,      same for both studies, and were presented automatically. Time and
and deals with clutter issues.                                            error measurements were captured automatically. For each
                                                                          visualization, tutorial tasks were provided (three for the first and two
    For Traces, there is no Play button or time slider. Selection works   for the second and third), followed by eight tasks (four small dataset
as in Animation, but unselected traces are greyed and made more           tasks followed by four large dataset tasks), followed by survey
transparent. This allows the selected traces to be rendered more          questions specific to that visualization. A set of general survey
salient, and help deal with clutter issues.                               questions was provided at the end of the session. Each session lasted

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
about 1.5 hours. A software gratuity was provided for participation.      countries; they could not control animation playback. The
Participants were screened to ensure that they were not color-blind,      participants did not interact with each other or the presenter. After
had general computer experience, understood scatter plots, and were       the final survey, an informal group discussion focussed on what
balanced for age and gender.                                              worked well and what did not.

<a id="p006-b002"></a>

<!-- p006-b002 -->
5.5.1 Analysis Condition                                                      There were 18 subjects (10 male, 8 female) with an average age
                                                                          of 40 (minimum 23, maximum 53).
The intent of the Analysis condition was to examine how people
interacted actively with the visualization, simulating what an analyst    5.6 Study Results
does to discover insights in trends. Each participant used a 2.4 GHz      We present results from the study in three parts; accuracy,
Dual Core Pentium PC with 3.5 Gb of RAM running Windows                   completion time, and subjective preferences. A 3 (Visualization:
Vista. Each PC had a 21” monitor running at a resolution of 1280 x        Animation vs. Traces vs. Small Multiples) x 2 (Dataset size: Small
1024. Two participants were run at a time, although they did not          vs. Large) x 2 (Use: Presentation vs. Analysis) Repeated Measure
interact with each other.                                                 Analysis of ANOVA (RM-ANOVA) was performed for each metric.
                                                                          Only significant results are reported. We corrected for multiple tests
    For each visualization, users practiced with a set of simple          in posthoc analyses using the Bonferroni technique.
tutorial tasks intended to help them understand the visualization and     5.6.1 Accuracy
the interaction methods. The participants had full use of the             Since some of the tasks required multiple answers, accuracy was
interaction techniques described earlier; in particular, in Animations    computed as a percentage. For example, if the participant provided
they were able to play the animation as often as they wished. Users       only one right out of two correct answers, we counted it as 50%
also had the ability to select traces in order to highlight them.         accurate rather than a wrong answer. Overall, accuracy was quite
                                                                          low in this study, averaging 65%, indicating that the tasks were more
    There were 18 subjects (8 male, 10 female) with an average age        difficult than we anticipated.
of 38 (minimum 18, maximum 52).
                                                                              There were two significant accuracy results. First, we observed a
5.5.2 Presentation Condition                                              significant main effect of Visualization (F2,68=4.18, p=.029), with
                                                                          posthoc tests showing that Small Multiples was significantly more
The intent of the Presentation condition was to examine how people        accurate than Animation (p<.001) The Traces condition was not
react when passively exposed to the visualization, simulating a           distinguishable from Animation or Small Multiples conditions
conference or presentation. We could not fully simulate the               (Figure 4).
experience of hearing a talk of course; as a real speaker would
actually describe the fact they wanted users to note. Our                   Fig. 4. Small Multiples was more accurate than Animation, p<.001.
approximation was to have the speaker highlight a relevant fact that          Second, participants were more accurate with the Small dataset
was meant to guide the listener toward the right answers. The
listeners would then answer the actual task without guidance.             (F1,34=21.40, p<.001, see Figure 5). This supports hypothesis H4.b.

<a id="p006-b003"></a>

<!-- p006-b003 -->
Six participants at a time viewed a scripted presentation of tasks
on a projected display (approximately six feet diagonally). For non-
animation tasks, the presentation was a recording made with
Camtasia on a 2.4 GHz Dual Core Pentium PC with 3.5 Gb of RAM
running Windows Vista. The animation tasks were not pre-recorded,
but were presented on a similar computer by a presenter following a
script. In all three cases, all (three groups of six) participants heard
the same script and saw the same things on the display.

<a id="p006-b004"></a>

<!-- p006-b004 -->
For all tasks and views, the presenter described a trend that was
relevant to the task, but different. Table 2 has an example of this
relevant trend description for Task 15, “Which continent had the
least changes in Infant Mortality?” In each view, the presenter would
point to the countries or trends being described. For the animation
tasks in particular, the animation was shown once during the
presenter’s narration, with those countries selected. The relevant
countries were highlighted during the animation. The selected
countries were then deselected and the animation was reset to the
first date in the sequence. The task was then described and the
animation was played a second time with nothing selected.

<a id="p006-b005"></a>

<!-- p006-b005 -->
Table 2. The narration for task 15 in the presentation condition.

<a id="p006-b006"></a>

<!-- p006-b006 -->
Task 15: “On the X axis, Life Expectancy--a higher number means
that people can expect to live longer. On the Y axis, Infant mortality-
-which means lower down is better. As you can see, most countries
seem to move from the top-left (high infant mortality, low life
expectance) toward the bottom right (low infant mortality, and living
longer)--but at different speeds. In 2000, India's life expectancy and
infant mortality have caught up to where China was in 1975.”

<a id="p006-b007"></a>

<!-- p006-b007 -->
Each participant in the Presentation condition had a Pentium                 Fig. 5. Small was more accurate than Large,
laptop running the same software as in the Analysis condition.                   F1,34=21.40, p<.001.
However, in Presentation condition, interaction techniques were
disabled. For the Animation view, the participants only saw the           5.6.2 Task Completion Time
closing state of the animation, exactly as it appeared on the             An answer was deemed incorrect if the participant provided none of
presentation screen at the end of the presentation. Participants were     the correct answers (i.e., 0% accuracy). We analyzed the data both
only able to enter answers to the questions by control-clicking on
either a country bubble or continent in the continent list (which
would highlight the selected answer). They were not able to select

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
with and without errors, and the pattern of significant results the         Low average ratings for G7 and G8 indicate that participants
same. We will show the results excluding the errors. These results      found the animation speeds neither too fast nor too slow.
were analyzed in log time to control for the skewness in reaction
time data, but are reported in seconds for clarity.                         The high rating on G9 indicates that users tended to lose track of
                                                                        data points as they moved.
    In terms of time to task completion, we observed a significant
interaction effect between Visualization and Use (F2,64=42.82,          Table 4. Average ratings for a few general questions.
p<.001), with posthoc tests showing that Animation was fastest in
Presentation and slowest in Analysis. First, in Presentation mode,                                     Presentation Analysis Overall
Animation was faster than Small Multiples (p<.001) and Traces
(p<.001). The mean time for Animation was 15.80 seconds                 G1. I found the Traces view    3.8  2.9                3.4
compared to 25.30 seconds for Small Multiples (about 60% faster),       enjoyable.
and 27.80 seconds for Traces (about 76% faster). Traces and Small
Multiples were not statistically distinguishable.                       G3. I found the Small          4.1  3.4                3.7
                                                                        Multiples view enjoyable.
    Second, in Analysis, Animation was slower than Small Multiples
(p<.001) and Traces (p<.001) The mean time for Animation was            G5. I found the Animation      4.6  5.0                4.8
83.10 seconds compared to 45.69 seconds for Small Multiples (about      view enjoyable.
82% slower) and 55.01 seconds for Traces (about 51% slower). This
supports hypothesis H2.a and H3.a, Traces and Small Multiples are       G7. The animation went too     3.2  2.8                3.0
both faster than Animation when used for Analysis.                      fast for me.

<a id="p007-b002"></a>

<!-- p007-b002 -->
These two observations support hypothesis H1.a, Animation is        G8. The animation went too     1.6  1.3                1.4
faster when used for Presentation and slower for Analysis.              slow for me.

<a id="p007-b003"></a>

<!-- p007-b003 -->
5.6.3 Subjective Preferences                                            G9. I lost track of some data  4.9  4.6                4.8
                                                                        points as they moved.
At the end of each set of trials for a particular visualization, there
was a survey with the following seven questions. Each were                  Finally, general survey questions G13 to G23 are subjective
answered with a 7-point Likert scale (0 = strongly disagree, 6 =        preference questions. The most interesting result is from G13 and
strongly agree). We ran a 3 (Visualization) x 2 (Use) Multivariate      G14; general preferences are shown here with their raw counts.
ANOVA and found a significant effect of Visualization. See Table 3
for pair-wise comparisons.                                                  G13: Which visualization did you PREFER for the small dataset?
                                                                            G14: For the large?

<a id="p007-b004"></a>

<!-- p007-b004 -->
Table 3. Average ratings for seven questions for each visualization.        Presentation, small: Animation (9) > SM (6) > Traces (3)
               * indicates significant differences (p<.05).                 Presentation, large: Traces (8) > SM (6) > Animation (4)
                                                                            Analysis, small: Animation (7) > SM (6) > Traces (5)
Q1. The visualization was       Animation     SM          Traces            Analysis, large: Animation (8) > SM (6) > Traces (4)
helpful to me in answering               4.6      4.2          4.1
the questions.                                                 4.5          Animation received slightly more votes, except for presentation
Q2. For the smaller dataset, I       *Traces      4.2          2.3      with Large datasets, where Traces received slightly more votes. This
found the tasks easy using                                     3.5      is particularly interesting, because this is where Gapminder appeared
this visualization.                      4.6      3.4          3.0      to excel.
Q3. For the larger dataset, I           *SM   *Traces          2.0
found the tasks easy using                                     4.7          After the presentation, the groups of users were invited to discuss
this visualization.                      2.6      3.7                   their impressions of the visualizations. Interestingly, while each
                                                                        group came to consensus, they disagreed on which was the best
Q4. I enjoyed using this                 4.3      3.1                   choice: one group preferred Animation, one preferred Traces, and
visualization.                          *SM                             one preferred Small Multiples.
                                     *Traces      1.5
Q5. I found this visualization           4.3                                In these final discussions, participants often commented on the
exciting.                               *SM                             difficulty of tracking objects in animation, particularly for large
                                     *Traces                            datasets. With no control over the animation, they had to find their
Q6. For the smaller dataset, I           1.8                            target very rapidly: “It’s hard to check all the flying balls!” However,
found the screen too                                                    participants in all groups did find flying balls to be exciting.
cluttered.                      4.4           2.8
Q7. For the larger dataset, I                                               One user complained about reversals: “Sometimes, a country is
found the screen too                          *Animation                going up, and then it goes down, and I realize I’ve been looking at
cluttered.                                                              the wrong thing.”
                                              *Traces
                                                                            On the use of Traces on large datasets, one user reported: “That’s
    The significant differences indicate that Animation was judged to   confusing—and blurry. After staring at it for a few minutes, I can
be more helpful than Traces. Animation was judged to be easier than     now see some trends that I couldn’t before.”
Small Multiples for small datasets. Small Multiples was judged to
be easier than Traces for large datasets.                                   Even for static displays, participants preferred to look for data on
                                                                        the large shared screen rather than the small screen on their laptops.
    Animation was judged to be more enjoyable and more exciting         This reassures us that users were, in fact, thinking about the problem
than both Traces and Small Multiples.                                   in terms of a presentation, rather than studying their own display.

<a id="p007-b005"></a>

<!-- p007-b005 -->
Small Multiples was judged to be less cluttered for large datasets  5.7 Discussion
than both Animation and Traces.
                                                                        In trying to understand the results, there are a number of issues that
    At the end of all trials, there was a general survey with 23        must be discussed. In the Presentation condition, Animation was fast
questions. Again, each was answered with a 7-point Likert scale (0 =    because the users could not replay the animation; as a result, they
strongly disagree, 6= strongly agree). Table 4 shows a few of the       were forced to already have made a decision (or to guess) during the
general questions, along with their average ratings.                    first run. The only data on the screen was the final year, and so they
                                                                        either had a correct solution or gave up. For the other views, by
                                                                        design more information was available on the screen. In contrast,
                                                                        Animation in Analysis mode gave users extensive interactive tools,

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
and many users spent a long time exploring this data, replaying the        must ensure that observers do not feel overwhelmed by the data. In
animation. Despite this extra time, the accuracy rate for analysis of      part, this depends on the behaviour of the data: points that follow
animation was not significantly higher than presentation of                trends smoothly will be easier to follow then those that reverse
animation. Thus, hypothesis H1.a was supported, but H.1.b was not.         themselves or jump around. To the extent that the data fits the
                                                                           presenter’s story well, the visualization will be easier to understand.
    For both Presentation and Analysis, users rated the animation as
fun, but small multiples appeared to be more effective.                    ACKNOWLEDGEMENTS

<a id="p008-b002"></a>

<!-- p008-b002 -->
Hypothesis H2.a was supported; Traces is faster than Animation         The authors wish to thank Jason Weber for his work on the trend
in Analysis. However H2.b was not supported; there was no                  animation framework. We wish to thank Xiaoyu Wang for his
significant difference in error rates.                                     assistance with analysis of study tasks, and Mary Czerwinski and
                                                                           Desney Tan for assistance with the analysis of the study results.
    Hypothesis H3.a and H3.b were supported; Small Multiples is
faster and leads to fewer errors than Animation in Analysis.               REFERENCES

<a id="p008-b003"></a>

<!-- p008-b003 -->
One completion time result was significant only when                   [1] R. Baecker and I. Small, Animation at the Interface, The Art of Human-
considering all data, including errors. Participants were faster with
the Small dataset (F1,34=5.49, p=.025). The mean time for Large was        Computer Interface Design, B. Laurel, editor, Addison-Wesley, 1990,
45.96 seconds and for Small was 43.20 seconds, or about 6% faster.
Post-hoc analyses using Bonferroni corrections showed that Small           pp. 251-267.
Multiples accounted for the result (t(35)=-6.58, p<.001). This weakly
supports hypothesis H4.a.                                                  [2] L. Bartram. Enhancing Visualizations with Motion. In Hot Topics:

<a id="p008-b004"></a>

<!-- p008-b004 -->
Hypothesis H4.b was supported; participants had fewer errors           Information Visualization 1998, May 1998.
with the small dataset than with the large dataset.
                                                                           [3] P. Baudisch, D. Tan, M. Collomb, D. Robbins, K. Hinckley, M.
    All three techniques fail to scale beyond about 200 data points.
One way to handle larger scale is to introduce abstraction, as             Agrawala, S. Zhao, and G. Ramos. Phosphor: Explaining Transitions in
MicroStrategy’s Animated Bubble Chart [12] does. However, this is
likely to hide anomalies and make analysis potentially harder.             the User Interface Using Afterglow Effects. In Proc. ACM UIST 2006,

<a id="p008-b005"></a>

<!-- p008-b005 -->
Accuracy is an issue for trend visualization, especially for Large     Montreux, Switzerland, Oct 2006.
datasets. Animation and Traces tend to become cluttered as the size
of the dataset increases. Small Multiples removes clutter, but each        [4] B. Bederson and A. Boltman. Does Animation Help Users Build Mental
small multiple frame becomes smaller as dataset size increases.
                                                                           Maps of Spatial Information? In Proc. IEEE InfoVis 1999, San
    During our after-study discussions, users repeatedly reported that
the animation condition was “fun” or “exciting” or, in one case,           Francisco, CA, Oct 1999.
“emotionally touching.” Yet they also found it confusing: one user
complained that “the dots flew everywhere,” and shook her head in          [5] M. Bianchi, M. Boyle, and D. Hollingsworth, "A comparison of
frustration. One user pointed out a case when a country’s trend
reversed itself partway through, and complained: “I was following it       methods for trend estimation", Applied Economics Letters, 6(2): 103-
until then, but then I lost it.”
                                                                           109, 1999.
6 CONCLUSION
                                                                           [6] Computer                                                   Animation,
Gapminder Trendalyzer [8] introduced an exciting way to use
animation in presentations to show trends in data in multiple              http://en.wikipedia.org/wiki/Computer_animation.
dimensions. This paper has compared trend animation with two
alternative trend visualizations, both using static depictions of trends.  [7] W. Cleveland and R. McGill. Graphical Perception and Graphical

<a id="p008-b006"></a>

<!-- p008-b006 -->
Earlier work by Tversky et al. [19] and Baudisch et al. [3] hinted     Methods for Analyzing Scientific Data. Science, 229:828-833. 1985.
that static depictions of motion can be as effective as or more
effective than animation in some cases. The study reported in this         [8] Gapminder. http://www.gapminder.org
paper partially supports that.
                                                                           [9] A. Griffin, A. MacEachren, F. Hardisty, E. Steiner, and B. Li, A
    Trend animation may be successful in presentations in practice.
However, in our studies, users appeared to find the movement               Comparison of Animated Maps with Static Small-Multiple Maps for
confusing, even when guided. Presenters showing animated data
should strongly consider ensuring that their data tells a clean story:     Visually Identifying Space-Time Clusters, Annals of the Association of
this can be confused by having too many data points, by data points
that reverse their tracks over time, or by having points that do not       American Geographers, 96(4), 2006, pp. 740-753.
move in synchrony.
                                                                           [10] J. Heer and G. Robertson. Animated Transitions in Statistical Data
    Traces and Small Multiples worked best for analysis. The study
supports the intuition that using animation in analysis requires           Graphics. IEEE Transactions on Visualization and Computer Graphics,
replaying the animation multiple times to discover where to focus.
The study also suggests that Small Multiples leads to fewer errors.        vol. 13, no. 6, pp. 1240-1247, Nov/Dec, 2007.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Despite the subjects finding trend animation to be more fun and        [11] C. Kehoe, J. Stasko, and A. Taylor, Rethinking the Evaluation of
exciting, they only slightly preferred it to the static depictions. Using
animation to show trends in data clearly has value, especially for         Algorithm Animations as Learning Aids: An Observational Study,
presentation. However, for analysis, static depictions of trends
appear to be more effective.                                               International Journal of Human-Computer Studies, 54, 2, 2001, pp.

<a id="p008-b008"></a>

<!-- p008-b008 -->
What does this study imply for an analyst or a presenter? As we        265-284.
begin to look at time-varying, high-dimensional data, we need to
rethink the relationship between analysis and presentation.                [12] MicroStrategy          Animated           Bubble          Chart,
Historically, a scatter plot is as valuable for analysis as for
presentation afterward. This study suggests that this may no longer        http://www.microstrategy8.com/DashboardGallery/Dashboards/Animat
be true. An analyst should consider examining their data with a small
multiples view, but then presenting it with animation. A presenter         edBubble.html.

<a id="p008-b009"></a>

<!-- p008-b009 -->
[13] Report         Portal  Moving             Bubble          Chart,

<a id="p008-b010"></a>

<!-- p008-b010 -->
http://www.reportportal.com/Flash/Bubble/Bubble.html.

<a id="p008-b011"></a>

<!-- p008-b011 -->
[14] G. Robertson, K. Cameron, M. Czerwinski, and D. Robbins. Animated

<a id="p008-b012"></a>

<!-- p008-b012 -->
Visualization of Multiple Intersecting Hierarchies. Journal of
                                                                           Information Visualization, 1(1):50-65. Palgrave, 2002.

<a id="p008-b013"></a>

<!-- p008-b013 -->
[15] G. Robertson, S.K. Card, and J.D. Mackinlay. Cone Trees: Animated

<a id="p008-b014"></a>

<!-- p008-b014 -->
3D Visualizations of Hierarchical Information. In Proc. ACM CHI

<a id="p008-b015"></a>

<!-- p008-b015 -->
1991, New Orleans, LA, Apr 1991.

<a id="p008-b016"></a>

<!-- p008-b016 -->
[16] H. Rosling, TED 2006, http://www.gapminder.org/video/talks/ted-2006-

<a id="p008-b017"></a>

<!-- p008-b017 -->
--debunking-myth-about-the-third-world.html.

<a id="p008-b018"></a>

<!-- p008-b018 -->
[17] H. Rosling, TED 2007, http://www.gapminder.org/video/talks/ted-2007-

<a id="p008-b019"></a>

<!-- p008-b019 -->
--the-seemingly-impossible-is-possible.html.

<a id="p008-b020"></a>

<!-- p008-b020 -->
[18] E. Tufte. Envisioning Information. Graphics Press, 1990.

<a id="p008-b021"></a>

<!-- p008-b021 -->
[19] B. Tversky, J. Morrison, and M. Betrancourt. Animation: Can It

<a id="p008-b022"></a>

<!-- p008-b022 -->
Facilitate? Int. J. Human-Computer Studies, 57:247-262, 2002.

<a id="p008-b023"></a>

<!-- p008-b023 -->
[20] C. Ware, Information Visualization, Perception for Design, Morgan

<a id="p008-b024"></a>

<!-- p008-b024 -->
Kaufmann, 2004.

<a id="p008-b025"></a>

<!-- p008-b025 -->
[21] D. Zongker and D. Salesin. On Creating Animated Presentations. In

<a id="p008-b026"></a>

<!-- p008-b026 -->
Proc. Eurographics/SIGGRAPH Symposium on Computer Animation.

<a id="p008-b027"></a>

<!-- p008-b027 -->
2003.
