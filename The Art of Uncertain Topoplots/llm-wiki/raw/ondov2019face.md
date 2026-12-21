---
id: "ondov2019face"
title: "ondov2019face"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/ondov2019face.pdf"
source_sha256: "7d62cb9dbc98cf08610dc0377e8705012a404c52b8b98f7067425ff421428fde"
extraction_format: 1
---

# ondov2019face — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Accepted to IEEE InfoVis 2018.

<a id="p001-b002"></a>

<!-- p001-b002 -->
Face to Face: Evaluating Visual Comparison

<a id="p001-b003"></a>

<!-- p001-b003 -->
Brian Ondov, Nicole Jardine, Niklas Elmqvist, Senior Member, IEEE, Steven Franconeri

<a id="p001-b004"></a>

<!-- p001-b004 -->
Fig. 1. Evaluation methods for visual comparison. Left: Participants were asked to pick the most similar pair of bar charts for a variety
of arrangements and degrees of correlation. Center: Participants were asked to ﬁnd the maximum delta, or “biggest mover,” between
pairs of datasets. Additional arrangements not shown are vertical small multiples and animated transitions. Right: Domain experts
were interviewed after trying various comparative arrangements in Krona, an interactive sunburst display for biological data.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract—Data are often viewed as a single set of values, but those values frequently must be compared with another set. The
existing evaluations of designs that facilitate these comparisons tend to be based on intuitive reasoning, rather than quantiﬁable
measures. We build on this work with a series of crowdsourced experiments that use low-level perceptual comparison tasks that arise
frequently in comparisons within data visualizations (e.g., which value changes the most between the two sets of data?). Participants
completed these tasks across a variety of layouts: overlaid, two arrangements of juxtaposed small multiples, mirror-symmetric small
multiples, and animated transitions. A staircase procedure sought the difﬁculty level (e.g., value change delta) that led to equivalent
accuracy for each layout. Conﬁrming prior intuition, we observe high levels of performance for overlaid versus standard small multiples.
However, we also ﬁnd performance improvements for both mirror symmetric small multiples and animated transitions. While some
results are incongruent with common wisdom in data visualization, they align with previous work in perceptual psychology, and thus
have potentially strong implications for visual comparison designs.

<a id="p001-b006"></a>

<!-- p001-b006 -->
Index Terms—Graphical perception, visual perception, visual comparison, crowdsourced evaluation.

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 INTRODUCTION                                                                  1 in various stimuli (Figure 1, center): (a) length, represented as bar
                                                                                charts, (b) slope, represented as simple line graphs, and (c) angle, rep-
While the visualization designer has myriad ways to represent infor-            resented as donut charts. We embed Task 2 in a forced-choice between
mation graphically, experimental evaluation has shown us that not all           two pairs of bar charts (Figure 1, left). For each embedding, we ex-
representations are equal [9, 19, 33]. These perceptual studies are of-         plore performance of 5 layouts: (i) ‘stacked’ small multiples with a
ten motivated by tasks that are typical for analyzing a single data se-         common baseline, (ii) ‘adjacent’ small multiples with a non-common
ries, e.g. averages, trends, extreme values, and outliers [13]. When            baseline [62],1 (iii) superposition, or ‘overlaid’ charts, (iv) adjacent
comparing more than one dataset, however, the goals of the visualiza-           small multiples that are mirror symmetric, and (v) animated transi-
tion can be fundamentally different [26]. For example, instead of look-         tions. The ﬁrst three of these are commonly used and are associated
ing for the largest or smallest data point, we may look for the largest         with intuitive—but rarely measured—differences in efﬁcacy [37]. The
delta from one set to another [52], or for an overall level of correla-         last two are less common but may leverage the visual system’s sen-
tion [4]. While many of the perceptual lessons learned from single              sitivity to motion [47], and in particular common motion [41], in ad-
series no doubt extend to these tasks, introducing comparison can tax           dition to the sensitivity of the visual system to mirror symmetry of
a substantially capacity-limited aspect of our visual system [25].              objects [65], making them valuable to evaluate.

<a id="p001-b008"></a>

<!-- p001-b008 -->
We present a series of graphical perception experiments designed                Many of our results conﬁrm prior expectations for common lay-
to evaluate designs for visual comparison tasks. We choose two prim-            outs (overlaid > horizontal multiples > vertical multiples). Surpris-
itive tasks speciﬁc to the goals of comparison: (1) identiﬁcation of a          ingly, however, in some cases we also ﬁnd signiﬁcant performance
maximum delta (or “biggest mover”) between data series, and (2) es-             improvements when arranging small multiples in a mirror-symmetric
timation of overall correlation between two series. We embed Task               fashion. Furthermore, counter to many prior studies, we observe ani-
                                                                                mation having high performance for the biggest mover task. To vali-
 • Brian Ondov is with the National Institutes of Health in Bethesda, MD,       date our results in a more realistic setting, we also present a practical
    USA and University of Maryland in College Park, MD, USA. E-mail:            application of both animation as well as symmetry via mirroring in
    ondovb@umd.edu.                                                             a visual comparison task for a taxonomic hierarchy browser, called

<a id="p001-b009"></a>

<!-- p001-b009 -->
• Nicole Jardine and Steven Franconeri are with Northwestern University in         1We only examine a subset of (i) and (ii) for donut charts, as they have
    Evanston, IL, USA. E-mail: {nicole.jardine,                                 no inherent orientation. However, recent work on performance assymetries
    franconeri}@northwestern.edu.                                               between vertical vs. horizontal display layouts [7, 44] suggests that this case
                                                                                merits future study.
 • Niklas Elmqvist is with University of Maryland in College Park, MD, USA.
    E-mail: elm@umd.edu.

<a id="p001-b010"></a>

<!-- p001-b010 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Krona [48], based on sunburst displays [58] (Figure 1 right).                 located at the focal point [39, 65]. Speciﬁcally, the system’s ability to
   Our contributions are the following: (i) results from two graphi-          detect visual differences is more efﬁcient between two regions that are
                                                                              otherwise mirror images of each other, compared to repeated trans-
cal perception experiments measuring participant performance for (a)          lations of each other [6, 60] and when the symmetric information is
a maximum delta task in bar, slope, and donut charts, and (b) a cor-          spatially close rather than far [20]. Juxtaposed datasets (e.g. small
relation task for bar charts; (ii) data generation procedures designed        multiples) are typically translated horizontally, and with common ax-
speciﬁcally for graphical perception studies on visual comparison; and        ial directions in order to reduce the cognitive burden of understanding
(iii) a practical application of animation and mirroring to Krona.            the different polarities of each side of the horizontal axes [26]. But
                                                                              mirror symmetry is occasionally used when comparing two data series
   These results serve both to bolster existing guidelines with empiri-       that are similar, for example in population pyramids [40], suggesting
cal evidence and to suggest reexamination of seldom used layouts.             that designers have an implicit awareness that this arrangement may
                                                                              hold beneﬁts. We hypothesize that advantages for human symmetry
2 BACKGROUND AND RELATED WORK                                                 detection could convey beneﬁts for comparisons of data in mirrored
                                                                              arrangements.
It is not enough to make visualizations that are pleasing or engaging—
empirical evaluation is a crucial part of the analytical process [63].        3.3 Movement
Cleveland & McGill informed decades of design by ranking basic vi-
sual channels by their quantitative accuracy [19]. Speciﬁc visual facul-      Motion is a primitive and fundamental element of vision [47]. Esti-
ties, like the detection of outliers and salient elements, have been also     mates of velocity can originate in the retina itself [28], and at higher
been well studied [23, 36, 61, 66], and the widespread application of         levels of visual processing motion can be used to extract statistics and
color theory to visualization has helped designers avoid skewed inter-        structure from scenes [30, 41], and may be a useful cue for statistical
pretations [10, 55, 70]. These types of studies typically involve rela-       extraction of patterns in data visualizations [59].
tionships within a single data series, with tasks such as estimating size
differences [68] or determining if points in the series are equal [2].           But motion processing is not all-powerful. In particular, when a
Often, however, real data are not so simple, requiring more complex           viewer is asked to process multiple moving objects simultaneously,
comparisons across multiple series [27].                                      performance can fall drastically for more than 2-4 objects [53, 67].
                                                                              When used to demonstrate processes in diagrams in teaching, its use
   Expanding from a single data series to multiple constitutes a mul-         can confuse students [64],
tivariate analysis, i.e. adding rows to a table in Bertin’s synoptic [8].
Comparative visualization can be thought of as multivariate analysis             Evidence for the usefulness of motion in visualization is early and
in which a categorical variable is used to slice the data. For example,       mixed. Animation can ﬁll a wide variety of roles and may have simi-
we may want to compare time series of the popularity of various baby          larly varied utility [18], and has shown promise in the role of maintain-
names or the prices of a variety of goods in different countries. The         ing context during conﬁgurational changes [5, 22, 29, 35]. Because
goals of comparison are often different than those of single-series anal-     the visual system encodes motion speed and direction as a primitive
ysis and can be described as compounds of more primitive tasks [3].           and direct feature [47] similar to orientation or length, it may be espe-
Gleicher et al. provide taxonomies of tasks, as well as comprehensive         cially useful for detecting changes to values, because larger changes
reviews of techniques and best-practice guidance [26, 27]. While these        should co-vary with motion speed, and change direction with motion
reviews provide valuable intuition about the efﬁcacy of various com-          direction. Prior studies have assigned animation questionable value
parative strategies, quantitative user studies are less common in this        in similar tasks, for example when conveying correlation via oscilla-
area. Qu et al. explore the importance of consistent scale and coloring       tion [42], conveying trends in time series [52], or linking two views in
across small multiple displays, but not the efﬁcacy of the arrangements       a scatterplot [17]. However, these are speciﬁc instances among a wide
themselves [49, 50]. Roberston et al. compare animation to a rela-            variety of possible tasks, graphical representations, and layouts.
tively high number of small multiples (8 to 80) for conveying trends
in GapMinder data [1, 52]. Heer et al. compare variants of time-series        4 METHODS
representations within the context of vertical juxtaposition [34]. Javed
et al. also evaluate various methods of displaying multiple time series       To investigate our hypotheses, we evaluated performance on two tasks
and include both juxtaposition and superposition, but with tasks simi-        (maximum delta and correlation) across multiple visualization types
lar to those of single-view evaluations [38]. We build on these studies,      (bars charts, slope charts, and donut charts; see Figure 4), and ar-
taking inspiration from perceptual psychology research that is relevant       rangements (stacked, adjacent, mirrored, overlaid, and animated; see
to visual comparison.                                                         Figure 2), using a series of crowdsourced experiments. Our goal is
                                                                              to measure the degree of precision with which human observers can
3 PERCEPTUAL FACTORS IN COMPARISON                                            make judgments about visualized data. Because response time mea-
                                                                              sures can be contaminated, or at least made noisier, by variance in a
We weighted three themes from the perceptual psychology literature            participant’s level of conservatism for how certain to be before making
in considering which comparison arrangements to evaluate.                     a response, we instead relied on an accuracy-based method.

<a id="p002-b002"></a>

<!-- p002-b002 -->
3.1 Co-location                                                               4.1 Tasks

<a id="p002-b003"></a>

<!-- p002-b003 -->
Within a single region of space, visual features such as length, ori-         We choose two main tasks as case studies for visual comparison: one
entation, and motion can rapidly convey information about stimulus            that simulates the goal of ﬁnding single values that have changed, and
deltas. Comparison between two regions is a more difﬁcult task for            another that simulates the goal of noting more global similarities be-
the observer, because it may require an active process of storage of          tween two sets of series data. They are otherwise not intended to be
one region before being able to compare it with another region. “Spot         representative of the real-world suite of visual comparison tasks.
the difference” games, in which observers try to detect small changes
between two otherwise identical images, illustrate the difﬁculty of this         • MAXDELTA: From one series to the next, which data point
task. Mental storage capacity, even for basic visual features like shapes           changed the most? This could be an increase or decrease, de-
and colors, is around four at maximum [12], and observer comparisons                ﬁned by absolute change, as opposed to percent change. Difﬁ-
between mentally stored features and currently visible features may be              culty is increased by reducing the largest delta while increasing
subject to multiple bottlenecks [56]. Detecting a difference between                distractor deltas, so the maximum is less distinguishable. A bi-
two sets of data may only be possible for large change sizes, even for              modal distribution of absolute values decouples the largest delta
small datasets (e.g., 5-10 values).                                                 from the largest or smallest absolute value in any single set (Ap-
                                                                                    pendix A.1).
3.2 Symmetry
                                                                                 • CORRELATION: Out of two pairs of charts, which pair exhibits
An additional consideration for multiple displays is that the human vi-             the most correlation between its two series? Difﬁculty is adjusted
sual system is sensitive to symmetry, and especially mirror symmetry

<a id="p002-b004"></a>

<!-- p002-b004 -->
2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Accepted to IEEE InfoVis 2018.

<a id="p003-b002"></a>

<!-- p003-b002 -->
Stacked  Adjacent  Mirrored                                                             Overlaid     Animated

<a id="p003-b003"></a>

<!-- p003-b003 -->
Fig. 2. Comparative arrangement methods examined. The direction of the arrows represents the orientation of the x-axis (or, in the case of donut
charts, clockwise versus counterclockwise).

<a id="p003-b004"></a>

<!-- p003-b004 -->
by varying the correlation of the target series pair, while leaving        perform within-subjects comparisons of the means of the titer values
      the control pair at a low, ﬁxed correlation (Appendix A.2). Since          of the ﬁnal 5 trials per arrangement.
      correlation may be too esoteric of a concept for crowdsourcing,
      we instructed participants to choose the “most similar pair” and             TrialCbyCtrial)titer)staircase)method
      ensured that each chart in a pair had comparable means and stan-
      dard deviations. See past studies [31, 51] for similar tasks.              trial

<a id="p003-b005"></a>

<!-- p003-b005 -->
4.2 Titer Staircase Method                                                       1                                                 correct

<a id="p003-b006"></a>

<!-- p003-b006 -->
Our goal was to quantify the magnitude of the stimulus difference re-            2
quired to perform the MAXDELTA task, and the magnitude of the cor-
relation difference for the CORRELATION task, for each arrangement.              3                   correct
To do this, instead of pre-selecting and factorially manipulating stim-
ulus magnitudes, stimulus difﬁculty was titrated dynamically, using a            .                   incorrect
staircase method. This method is commonly used in perceptual psy-
chology because it provides a more precise measure of performance:               .                   correct
it quantiﬁes a titer, a value between 0 and 1 that scales the magnitude
of the difference between stimuli to determine the stimulus threshold            .
at which a participant can barely perform a discrimination task. This
method is also practical because, by the nature of our tasks and charts,         .                   A)correct)trial)changes)
we had no a-priori hypotheses about the stimulus properties that would
sufﬁciently span from lower to higher accuracy across arrangements.              .                   the)titer)for)the)next)

<a id="p003-b007"></a>

<!-- p003-b007 -->
In the MAXDELTA task, the correct answer (true biggest mover)                 .                   trial)by)C0.1.)An)
by deﬁnition changed more than the distractors (non-biggest movers).
How much more, however, makes a big difference for task difﬁculty.               .                   incorrect)trial)changes)
The titer controlled how much the correct answer stood out from the
distractors in two ways: with a larger titer (easier), the biggest mover         .                   the)next)titer)by)+0.3.)
moved more, while the distractors moved less; with a lower titer
(harder), the biggest mover moved less, while the distractors moved              .
more. At top difﬁculty, the biggest mover barely moved more than the
distractors. In the CORRELATION task, the titer controlled the differ-           .
ence in correlation between the baseline data (0.2) and the test data:
larger titers indicate higher correlations of the test pair, and thus larger     .
differences between baseline and test pairs. At the highest titer (eas-
iest) the two series in the test pair were almost identical (Fig. 1, left;       16
orange), making this pair stand out more from the baseline pair.
                                                                                 17                  Analysis:)mean%titer%
   Titers and stimulus datasets changed trial-by-trial depending on par-
ticipant performance for the previous trial (Appendix A). For each ar-           18                  over)the)final)5)trials,)
rangement, the ﬁrst trial had a titer of 0.5. Over the remainder of trials,
the titer adapted to participant accuracy. An erroneous response made            19                  per)arrangement.
the next trial easier (larger titer), and a correct response made the next
trial harder (smaller titer). The titer was increased three times as much        20
following an incorrect answer as it was decreased for a correct answer.
This 3:1 modulation of the signal should affect performance accord-                  0  0.5          1
ingly. By the end of the experimental trials, the titer reﬂects a stable
magnitude of signal that allows the participant to perform with 75%                     Titer%value
accuracy for that layout. See Figure 3 for an example that shows how
this method titrates the stimulus based on participant performance.                  ! smaller)difference))|))larger)difference)"

<a id="p003-b008"></a>

<!-- p003-b008 -->
At the end of the staircase procedure, a larger titer indicates that the      Fig. 3. During titration, the titer value (stimulus signal) increases if an
conditions of the given experiment made the task more difﬁcult, re-              erroneous response is made, and decreases if a correct response is
quiring larger signals (and thus easier trials) to maintain accuracy. We         made. Titers are calculated independently for each arrangement, and
                                                                                 are analyzed to determine how chart arrangement affected the ﬁnal
                                                                                 staircased titer values.

<a id="p003-b009"></a>

<!-- p003-b009 -->
4.3 Chart Types

<a id="p003-b010"></a>

<!-- p003-b010 -->
Bar charts are versatile and intuitive, making them a natural choice for
                                                                                 evaluating both tasks. However, since the choice of visual encoding
                                                                                 channel could interact with the choice of arrangement, we also evalu-
                                                                                 ated slope charts and donut charts for the MAXDELTA task, for a total
                                                                                 of three chart types. To ensure each chart type provided an appropri-
                                                                                 ate range of difﬁculty, parameters such as the number of data points
                                                                                 had to be adjusted. These parameters were determined during internal
                                                                                 piloting, resulting in the following conﬁgurations:

<a id="p003-b011"></a>

<!-- p003-b011 -->
• Bar charts: (both tasks) Standard charts in which the length cor-
                                                                                       responds to the datum. Each series contains 7 data points.

<a id="p003-b012"></a>

<!-- p003-b012 -->
• Slope charts: (MAXDELTA only) Simpliﬁed line charts with just
                                                                                       two points in each line, (0 and a generated datum), reducing them
                                                                                       to slopes. Each series contains 3 data points.

<a id="p003-b013"></a>

<!-- p003-b013 -->
3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
• Donut charts: (MAXDELTA only) Rings in which the data are                       proven effective in a design study setting [45], but, to our knowl-
   represented by angular sector. For the purposes of experimental                edge, not directly conﬁrmed empirically. We expect this condi-
   control, they differ form standard donut charts in several ways:               tion to serve as a ceiling for performance in the context of the
   (i) gray distractors are used as buffers to allow adjacent data                MAXDELTA task (Figure 4).
   to change size while remaining in the same position, (ii) over-
   laid arrangements, which are non-standard for donut charts were             • Animated: In this “arrangement,” a single chart is transitioned,
   implemented with concentric rings, aligning the centers of cor-                or morphed, from one data series to another over time. As all
   responding colors, and (iii) mirrored arrangements were imple-                 marks transition for the same amount of time, the maximum ve-
   mented by limiting each chart to 180 degrees, allowing the two                 locity of a given mark becomes an emergent signal that directly
   series to form a complete circle. Each series had 4 data points.               encodes its delta. Movement is broadly processed as a primi-
                                                                                  tive feature in the vision system, suggesting that this signal is
                                                                                  potentially beneﬁcial for MAXDELTA task. We used cubic in-
                                                                                  terpolation to ease the transitions [21], so the maximum velocity
                                                                                  was reached at the midpoint of the impression time.

<a id="p004-b002"></a>

<!-- p004-b002 -->
(a)                              4.5 Task and Procedure

<a id="p004-b003"></a>

<!-- p004-b003 -->
(b)                               Before each trial began, the screen contained a centrally placed ﬁxa-
Fig. 4. Overlaid layout for (a) the MAXDELTA task for bar (Exp. 1A), slope     tion dot and outlines of where the charts would appear. Participants
(1B), and donut (1C) charts, and (b) CORRELATION task for Exp. 2.              clicked a button to start the trial. After a countdown, the visualization
4.4 Arrangements                                                               appeared for a short, ﬁxed time. For the MAXDELTA task, the time for
Each chart type was presented in 5 different layouts (Fig. 2):                 both static charts and animation was 1.5 seconds. For the CORRELA-
                                                                               TION task, static charts were shown for 3 seconds, to account for the
   • Stacked: Vertically arranged small multiples (i.e. one chart is           doubled number of charts, while animation remained at 1.5 seconds to
      placed above the other). Cleveland & McGill posit the aligned            preserve velocity. At the end of the impression, one of the data sets of
      baselines helps judgment [19]; but this design also makes it             the comparison was removed, while the other remained.2
      tougher to ﬁnd correspondance between paired values from each
      series [7, 44]. We thus include it as an expected ﬂoor to which             Participants then clicked on the appropriate portion of the remaining
      performance of other arrangements can be compared.                       chart or charts to provide a response. For the MAXDELTA task they
                                                                               were instructed to “Click on the bar that had the biggest difference in
                                                                               the two charts”; for CORRELATION to “Click on the color that had
                                                                               the most from similarity before to after.” Participants were informed
                                                                               if they were correct and, if incorrect, what the correct answer was.
                                                                               This feedback was provided to make the task more engaging and to
                                                                               reinforce the goal. Between trials, the titer was adjusted based on the
                                                                               response (if incorrect, the titer was made larger for the next trial; if
                                                                               correct, the titer was made smaller). Each participant completed one
                                                                               experiment, each with ﬁve arrangements. There were twenty trials
                                                                               for each arrangement (thirty for donut charts), and arrangements were
                                                                               blocked. The order of the arrangement blocks was changed between
                                                                               participants.

<a id="p004-b004"></a>

<!-- p004-b004 -->
4.6 Training

<a id="p004-b005"></a>

<!-- p004-b005 -->
Before training, participants were shown examples of stimuli and the
                                                                               task. Before each arrangement block of trials, participants were given
                                                                               a time-unconstrained version of the task, which they were required to
                                                                               answer correctly before proceeding (once for the MAXDELTA task,
                                                                               3 times for the CORRELATION task). Additionally, the ﬁrst non-
                                                                               animated arrangement given to a participant followed untimed training
                                                                               with 3 timed training trials, which were identical to the real trials ex-
                                                                               cept that they always had the easiest (largest) titer. Data were regener-
                                                                               ated on incorrectly answered training answers to minimize answering
                                                                               by elimination.

<a id="p004-b006"></a>

<!-- p004-b006 -->
• Adjacent: A more commonly used instance of small multiples,                  4.7 Participant Recruitment
   in which data series are placed side-by-side, allowing each pair
   of items to align vertically. This arrangement serves as a more             We recruited participants through the Amazon Mechanical Turk Plat-
   realistic baseline than stacked.                                            form. Based on power analyses from initial pilots, we recruited 50 new
                                                                               participants for each experiment. Participants were asked to self-select
• Mirrored: This “mirrored” variation of adjacent opposes the di-              out of the study if they had color vision deﬁciencies. Each participant
   rection of the x-axis in each chart. For bar charts, this simply            completed all arrangements (4 for donut, 5 for others) for a single com-
   amounts to right-aligning the left chart and vice versa. For slope          bination of stimulus type (bar, slope, donut) and task (MAXDELTA,
   charts, the x-axis is reversed in the left chart, essentially negating      CORRELATION). Worker IDs were used to ensure uniqueness of par-
   the slope. For donut charts, we restrict each series to a semicir-          ticipants across all such combinations. All 200 workers recruited for
   cle. The Gestalt nature of bilateral symmetry suggests this layout          participation in these 4 experiments were adults in the United States.
   could improve performance versus standard small multiples.                  61.3% were male, 36.4% female, 1.10% other, 0.6% no response.
                                                                               Ages varied from 18-25 (7.7%), 26-40 (60.8%), 41-60 (28.7%), and
• Overlaid: A combined chart depicting both data series within                 61-80 (2.2%).
   the same space. Past work has claimed that overlaying values,
   or superposition, minimizes eye movements and memory load,                      2For slope charts, since the mirror metaphor is more important for inter-
   and may lead to efﬁcient comparison [27]. This technique has                pretation, the x-axis included arrows conveying axial direction during training
                                                                               trials, both timed and static.

<a id="p004-b007"></a>

<!-- p004-b007 -->
4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Accepted to IEEE InfoVis 2018.

<a id="p005-b002"></a>

<!-- p005-b002 -->
5 RESULTS

<a id="p005-b003"></a>

<!-- p005-b003 -->
We evaluated the magnitude of differences required in the data (i.e.,
titers) for 200 non-expert participants to reliably identify the individ-
ual data item with the largest magnitude change (Experiments 1A-C:
bar, slope, and donut charts) or identify the overall data series that
was more correlated (Experiment 2, bar charts). To preview the ﬁnd-
ings, these perceptual data largely dovetail with prior recommenda-
tions arrangements (overlaid > adjacent > stacked) [27, 7, 44]. But
some ﬁndings are surprising. First, animation conferred signiﬁcantly
improved detection of the most different data point in bar and donut
charts, though not for slope charts. Second, task mattered: anima-
tion did not accrue performance beneﬁts for participants detecting the
most correlated data set. Finally, for bar charts, horizontally mirrored
bar charts afforded better performance in both MAXDELTA and COR-
RELATION tasks.

<a id="p005-b004"></a>

<!-- p005-b004 -->
5.1 Accuracy-based Outlier Exclusion

<a id="p005-b005"></a>

<!-- p005-b005 -->
After data collection was completed, we assessed each participant’s
overall proportion of correct trials (in which the biggest-mover data
point or most-correlated data series was correctly identiﬁed). A par-
ticipant was excluded if their overall proportion correct was lower
than two standard deviations from the mean of other workers, because
this indicates that the staircase method failed to allow accurate per-
formance. For Experiments 1A-C and 2, this procedure resulted in
exclusion of 3, 4, 2, and 2 participants.

<a id="p005-b006"></a>

<!-- p005-b006 -->
5.2 Titer Analysis

<a id="p005-b007"></a>

<!-- p005-b007 -->
To evaluate whether arrangement affected the precision with which
participants could identify the maximum delta, we computed each ob-
server’s mean titer values from the ﬁnal 5 trials for each arrangement.
Titers are inversely related to difﬁculty: smaller titers for a chart ar-
rangement indicate that subtler, rather than larger, differences were
required to elicit a mixture of correct and incorrect responses.

<a id="p005-b008"></a>

<!-- p005-b008 -->
5.3 Exp. 1A: Bar charts (MAXDELTA task)

<a id="p005-b009"></a>

<!-- p005-b009 -->
Figure 5 (upper) displays the mean ﬁnal 5 titer values for Experiment

<a id="p005-b010"></a>

<!-- p005-b010 -->
1A. In bar charts, two patterns in participant titer values were striking.

<a id="p005-b011"></a>

<!-- p005-b011 -->
First, the Animated bars outperformed bars that were Overlaid and               Fig. 5. Mean of ﬁnal 5 titer values across participants performing the
                                                                                MAXDELTA task. Gray bars represent 95% conﬁdence intervals.
all other arrangements. Second, within Small Multiples, a Mirrored

<a id="p005-b012"></a>

<!-- p005-b012 -->
arrangement is better than a Horizontal or Vertical one.

<a id="p005-b013"></a>

<!-- p005-b013 -->
These observations were validated in a within-subjects ANOVA.

<a id="p005-b014"></a>

<!-- p005-b014 -->
Final titer values for bar charts were affected by arrangement,                 more effective arrangements (e.g. overlaid) too easy, resulting in a
                                                                                ceiling effect and preventing comparison. Another solution is to con-
F(2.98, 137.23)  =  103.23,  p  <  .001,  η2   =  0.69,  Greenhouse-Geisser     duct secondary tests of arrangements that are close in performance,
                                                                                using combinations of titer ranges and timings that best drive apart
                                            p                                   performance.

<a id="p005-b015"></a>

<!-- p005-b015 -->
corrected for violations of sphericity. Planned comparisons assessed               In summary, although this data set cannot be appropriately used
                                                                                to directly compare the mean titers between stacked and adjacent ar-
pairwise differences between arrangement types. Titers for animated             rangements, it is clear that the MAXDELTA task was highly difﬁcult in
                                                                                stacked and adjacent bar charts.
bars were signiﬁcantly more precise than those that were overlaid,
                                                                                   There was no evidence for ﬂoor effects in subsequent experiments.
t(46) = 3.42, p = .001. Participants also achieved more precise titer

<a id="p005-b016"></a>

<!-- p005-b016 -->
values with horizontally mirrored small multiples compared to non-

<a id="p005-b017"></a>

<!-- p005-b017 -->
mirrored small multiples that were horizontally arranged, t(46) =

<a id="p005-b018"></a>

<!-- p005-b018 -->
2.73, p = .009, and vertically arranged, t(46) = 4.82, p < .001.

<a id="p005-b019"></a>

<!-- p005-b019 -->
5.4 Exp. 1A Floor Effect                                                        5.5 Exp. 1B: Slope charts (MAXDELTA task)

<a id="p005-b020"></a>

<!-- p005-b020 -->
For the ﬁnal ﬁve trials, accuracy was low for stacked (57%), adja-              In slope charts, titer values were generally more precise and there were
cent (61%), and mirrored (64%) arrangements, with large titers near
the maximum titer of 0.75 (0.68, 0.64, and 0.59, respectively). By              slightly different observations as a function of arrangement. First,
comparison, for animated arrangements, accuracy was 74.6% and the
mean titer was 0.35. Participants reached the maximum titer on 28%              Overlaid slopes outperformed all other arrangements (including An-
of stacked trials and 15% of adjacent trials. By comparison, the maxi-
mum titer was reached on 6% of mirrored trials, 5% of overlaid trials,          imated). Second, different types of Small Multiple arrangements did
and 0% of animated trials. The histograms in Appendix C illustrate
titer distributions for all trials for each arrangement. These ﬂoor ef-         not yield differing titer values (Fig. 5, center).
fects suggest that for stacked and adjacent charts, subjects reached the
artiﬁcial ﬂoor (max titer) and continued making errors without sub-             These observations were validated in a within-subjects ANOVA.
sequent adjustments to the titer value, such that their ﬁnal titer value
reﬂects not their ability to do the task but the capped titer value. As         Final titer values for slope charts were affected by arrangement,
such, Experiment 1A is not able to quantify the true ﬂoor of perfor-
mance for these arrangements.                                                   F(4, 180) = 101.87,  p  <  .001,  η2   =  0.69.  Titer histograms did not

<a id="p005-b021"></a>

<!-- p005-b021 -->
Note that this ﬂoor issue is unavoidable for many tasks. One solu-                                               p
tion for future research is a longer display time, but that could make
                                                                                indicate ﬂoor effects. Planned comparisons assessed pairwise differ-

<a id="p005-b022"></a>

<!-- p005-b022 -->
ences between arrangement types. Titers for overlaid slopes were sig-

<a id="p005-b023"></a>

<!-- p005-b023 -->
niﬁcantly more precise than those that were animated, t(45) = 10.13,

<a id="p005-b024"></a>

<!-- p005-b024 -->
p < .001. There was no evidence that participants achieved more

<a id="p005-b025"></a>

<!-- p005-b025 -->
precise titer values with horizontally mirrored small multiples com-

<a id="p005-b026"></a>

<!-- p005-b026 -->
pared to non-mirrored small multiples that were horizontally arranged,

<a id="p005-b027"></a>

<!-- p005-b027 -->
t(45) = .25, p = .8, or vertically arranged, t(45) = .77, p = .45. Ac-

<a id="p005-b028"></a>

<!-- p005-b028 -->
5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Fig. 6. Mean of ﬁnal 5 titer values across participants performing the                marginally allowed participants to better identify the max-delta se-
CORRELATION task with bar charts (Experiment 2). Gray bars represent                  ries (compared to other horizontal arrangements) only in bar charts.
95% conﬁdence intervals.                                                              Although animated charts outperformed others for the goal of the
                                                                                      MAXDELTA task, and as such is useful if an analyst’s goal is to rapidly
curacy exhibited similar patterns as titer values.                                    identify individual data points with the largest improvement or im-
                                                                                      pairment, it might not be an optimal encoding for other goals of the
5.6 Exp. 1C: Donut charts (MAXDELTA task)                                             observer or designer. Speciﬁcally, a maximum delta task may be a
                                                                                      special case in which velocity information directly encodes individual
The mean ﬁnal 5 titer values for donut charts were affected by ar-                    data deltas but does not directly encode the visual information that ob-
                                                                                      servers use to inform other judgments, such as the overall correlation
rangement,  F(3, 141)  =  22.96,  p   <  .001,  η2   =  0.33  (Fig.  5,  lower).      or mean. In Experiment 2, participants judged which of two pairs of
                                                                                      charts had the most correlated data set. Here, animation did not lend
                                                  p                                   itself to detection of correlation. Instead, mirrored bar charts outper-
                                                                                      formed all other arrangements for detection of correlated data.
Titer histograms did not indicate ﬂoor effects. Animated donuts out-
                                                                                      6.1 Limitations
performed all other arrangements for the max-delta task. There was no
                                                                                      There are several limitations that should be taken into account when
evidence that the split mirrored hemiﬁelds arrangement outperformed                   assessing our results. First of all, we limited our study to two data
                                                                                      series at a time, which provided consistency across arrangements and
the horizontal small-multiple donuts, t(47) = 1.26, p = .21. Accuracy                 allowed for a tractable number of combinations. In reality, however,
                                                                                      comparative techniques often must be applied to three or more sets,
exhibited similar patterns of titer values.                                           adding another potential factor to the equation. This has additional
                                                                                      repercussions for a few of the visualizations in particular: For ani-
5.7 Exp. 2: Bar charts (CORRELATION task)                                             mated charts, there is clearly an upper bound on the number of anima-
                                                                                      tions that a person can meaningfully perceive at the same time [53, 67].
For this task, participants saw two pairs of bar charts (Fig. 1, left,                In other words, the high performance exhibited by the animated chart
                                                                                      may not generalize past a few charts. It is possible that animated charts
Fig. 4(b)) and selected which pair had the highest correlation between                did less well for the correlation task in Experiment 2, which involved
                                                                                      two simultaneous animations, because of this limitation.
its two series of values. One pair was ﬁxed at a Pearson’s R correlation
                                                                                         Mirroring implies only two datasets at a time, which means that this
of 0.2, and the other pair was titrated such that its correlation became              arrangement is unlikely to scale. One can imagine four data sets that
                                                                                      are horizontal and vertical mirrors of each other. One way to scale
closer to 1.0 (higher titer) or closer to 0.2 (lower titer; see Methods).             up this method would be to test different arrangements of quadrants
                                                                                      of data sets in biggest mover, correlation, and other tasks. Juxtaposed
The mean ﬁnal 5 titer values for Experiment 2 were affected by                        (adjacent/stacked) as well as overlaid arrangements could probably in-
                                                                                      volve a higher number of datasets. However, as the number of simul-
arrangement,  F(3.22, 144.95)  =  6.50,  p   <  .001,   η2   =  0.13,    with  no     taneous datasets increases, increasing screen distances between com-
                                                                                      pared values will likely start to have an impact. Our study did not test
                                                          p                           any of these factors.

<a id="p006-b002"></a>

<!-- p006-b002 -->
indication of ﬂoor effects (Fig. 6).                                                     As with any graphical perception study, there are limitations how
                                                                                      these results generalize to actual visualization tasks. First of all, the
In contrast to Experiment 1, it is apparent there was no beneﬁt of                    biggest mover and correlation tasks we studied here may not be rep-
                                                                                      resentative of high-level visual comparison tasks that users of data vi-
animation over other arrangements: participants struggled to use mo-                  sualization actually perform in practice. While we believe that our
                                                                                      low-level tasks are building blocks for such higher-level tasks, we can
tion to extract and compare correlations between data sets. Observer                  only motivate this with intuition. Second, even if our tasks do gener-
                                                                                      alize in this manner, it is not clear that measuring low-level difﬁculty
performance had resulted in staircasing of the mean correlation (Pear-                translates to better sensemaking performance. Sometimes, spending
                                                                                      more time to get a more accurate answer may be necessary for a spe-
son’s R) to 0.74 for observers to reliably choose it over the base pair               ciﬁc task; sometimes it may be the inverse. Third, our study only in-
                                                                                      volved three representations: bar charts, slope charts, and donut charts.
correlation of 0.20.                                                                  While we think these are reasonably representative of many visualiza-
                                                                                      tions used in practice, we again do not claim to be exhaustive. Finally,
We conducted planned comparisons to assess whether mirrored                           our data generation process is highly controlled and may not gener-
                                                                                      alize to real data. This is especially true of the MAXDELTA task, in
small multiples yielded more precise titers than the other small multi-               which animated performance clearly beneﬁts from a lack of distrac-
                                                                                      tions. Though CORRELATION data are more randomly distributed, we
ple arrangements. Participants achieved more precise titer values with                still constrain means and standard deviations to isolate similarity. In
                                                                                      reality, a variety of statistics of interest may vary across data series.
mirrored compared to adjacent arrangements, t(45) = 2.13, p = .04.

<a id="p006-b003"></a>

<!-- p006-b003 -->
They were able to perform correlation comparison when the target

<a id="p006-b004"></a>

<!-- p006-b004 -->
correlation was 0.70 in mirrored charts, but needed a correlation of

<a id="p006-b005"></a>

<!-- p006-b005 -->
0.75 for the same performance in adjacent chart arrangements. Ad-

<a id="p006-b006"></a>

<!-- p006-b006 -->
jacent bar charts outperformed stacked ones, t(45) = 3.31, p = .002,

<a id="p006-b007"></a>

<!-- p006-b007 -->
such that for these trials the correlation of the correct pair was 0.82 for

<a id="p006-b008"></a>

<!-- p006-b008 -->
stacked charts.

<a id="p006-b009"></a>

<!-- p006-b009 -->
Accuracy exhibited largely similar patterns as titer values, with the

<a id="p006-b010"></a>

<!-- p006-b010 -->
exception that there was only marginally signiﬁcantly higher accuracy

<a id="p006-b011"></a>

<!-- p006-b011 -->
for mirrored compared to adjacent charts, t(45) = 1.95, p = .057.

<a id="p006-b012"></a>

<!-- p006-b012 -->
6 DISCUSSION                                                                          6.2 Implications for Visualization

<a id="p006-b013"></a>

<!-- p006-b013 -->
In the MAXDELTA task of Experiments 1A-C, in which participants                       The present results do not suggest an easy set of guidelines that spec-
identiﬁed the data series that had the most substantial change rela-                  ify a best arrangement or encoding for a given task. Instead, they
tive to other data series, animated charts consistently outperformed                  suggest that we are unlikely to discover such simple rules. This is not
all small multiple arrangements. Findings were mixed for overlaid                     surprising if one considers that the mapping from raw data to visual
visualizations: they outperformed all other arrangements (including                   comparison is mediated by a suite of visual features that the eye hap-
motion) for slope charts, were better than any arrangement of multi-                  pens to extract and compare, and that set is determined by how the
ple bar charts, and did not seem to confer strong beneﬁts over small                  visual system evolved and develops to perceive the natural world. To
multiple arrangements. Finally, mirrored small multiple arrangements                  produce guidelines, it will likely be necessary to empirically evaluate

<a id="p006-b014"></a>

<!-- p006-b014 -->
6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Accepted to IEEE InfoVis 2018.

<a id="p007-b002"></a>

<!-- p007-b002 -->
multiple tasks, across several types of visualizations, and several types

<a id="p007-b003"></a>

<!-- p007-b003 -->
of arrangement designs. We suspect that some general guidelines will

<a id="p007-b004"></a>

<!-- p007-b004 -->
arise, but each will have exceptions. But if this effort is combined

<a id="p007-b005"></a>

<!-- p007-b005 -->
with attention to the visual features that could mediate [69] compari-

<a id="p007-b006"></a>

<!-- p007-b006 -->
son judgments in each case (e.g., motion signals for animation; serial

<a id="p007-b007"></a>

<!-- p007-b007 -->
inspection for stacked arrangements), the inclusion of those features

<a id="p007-b008"></a>

<!-- p007-b008 -->
in a model may facilitate the generation of concrete guidelines.

<a id="p007-b009"></a>

<!-- p007-b009 -->
We therefore consider a primary contribution of this paper to be a

<a id="p007-b010"></a>

<!-- p007-b010 -->
demonstration of a method for empirically evaluating a given arrange-

<a id="p007-b011"></a>

<!-- p007-b011 -->
ment design, for a given task, in a given visualization. Contrary to

<a id="p007-b012"></a>

<!-- p007-b012 -->
widely held belief, we found animation to be extremely effective for

<a id="p007-b013"></a>

<!-- p007-b013 -->
conveying salient differences between two datasets. While this is a

<a id="p007-b014"></a>

<!-- p007-b014 -->
highly controlled instance, and thus may not extend to more complex

<a id="p007-b015"></a>

<!-- p007-b015 -->
or dynamic data, our experiments at least show that animation can be a

<a id="p007-b016"></a>

<!-- p007-b016 -->
valuable addition to the designer toolbox when the emphasis of differ-

<a id="p007-b017"></a>

<!-- p007-b017 -->
ences is a priority. However, animation is not always a feasible method

<a id="p007-b018"></a>

<!-- p007-b018 -->
of comparison, because its ephemeral nature requires constant interac-

<a id="p007-b019"></a>

<!-- p007-b019 -->
tion and attention. If, instead, a small multiple display is desirable,

<a id="p007-b020"></a>

<!-- p007-b020 -->
and it is only necessary to compare two datasets, our results support

<a id="p007-b021"></a>

<!-- p007-b021 -->
the intuition that center-aligning horizontal, space-ﬁlling comparisons

<a id="p007-b022"></a>

<!-- p007-b022 -->
inform the selection of axial directions to maximize preattentive detec-

<a id="p007-b023"></a>

<!-- p007-b023 -->
tion of salient differences. Perhaps the most basic case of mirroring,

<a id="p007-b024"></a>

<!-- p007-b024 -->
in which bar charts are simply center-aligned, is already in use and

<a id="p007-b025"></a>

<!-- p007-b025 -->
has intuitive advantages. However, we provide here, for the ﬁrst time,

<a id="p007-b026"></a>

<!-- p007-b026 -->
an experimental validation of the utility of this practice. Further, our           (a)

<a id="p007-b027"></a>

<!-- p007-b027 -->
results align with a hypothesized mechanism based on current under-

<a id="p007-b028"></a>

<!-- p007-b028 -->
standing of the perception of symmetry.

<a id="p007-b029"></a>

<!-- p007-b029 -->
7 CASE STUDY: MICROBIOME COMPARISON IN KRONA

<a id="p007-b030"></a>

<!-- p007-b030 -->
While highly controlled experimental conditions are crucial to empir-
ical evaluation, they can often be at odds with the ecological validity
of the results [24]. In this case, for example, our studies show that
both mirror symmetry and animation can be beneﬁcial in certain, spe-
ciﬁc contexts, but do those beneﬁts extend to applications in the real
world? While it is nearly impossible to capture both aspects in the
same study, we sought to answer this question by complementing our
controlled study with a more ad hoc review by expert users.

<a id="p007-b031"></a>

<!-- p007-b031 -->
7.1 Background                                                                                                                   (b)

<a id="p007-b032"></a>

<!-- p007-b032 -->
For an application, we chose exploration of the human microbiome, or               Fig. 7. Comparative modes implemented in Krona, an interactive sun-
the communities of microorganisms that live in and on us. This do-                 burst display commonly used for biological data. Here, the skin micro-
main is an extremely challenging one for visualization and an area                 biome of an individual is represented across two time points. Higher lev-
of active development and interest. Since a community of organ-                    els (i.e. innermost rings) represent more general taxonomic categories,
isms can be described at various levels of taxonomic granularity (i.e.             allowing differences to be observed across various levels of granularity.
genus, species, etc.), even single datasets are complex and challeng-              In (a), a single circle is split to provide mirror symmetry, corresponding
ing to represent. Various hierarchical techniques have been employed               to the mirrored arrangement in the above experiments. In (b), the stan-
for the task, including Sunburst charts (as in Krona), Treemaps [54]               dard small multiple view of the same data is shown, corresponding to
(as in MetaTreeMap [32]), and Sankey/ﬂow diagrams [15] (as in Pa-                  the adjacent arrangement.
vian [14]). However, in each case, additional variables, such as change
between datasets, are difﬁcult to introduce. For scientiﬁc data, which
often have control groups, the comparison of multiple data series is
nonetheless critical to making sense of the underlying information.

<a id="p007-b033"></a>

<!-- p007-b033 -->
7.2 Method                                                                         searching for the largest delta or deltas in any given view, making it an
                                                                                   appropriate setting for the MAXDELTA task in our earlier experiments.
Echoing our empirical studies, we adapted Krona, which already sup-                The participants were presented with real data comparing human skin
ported transitions similar to the animated arrangement, to implement               microbiomes from two time points (“M3 skin” days 0 and 1) [16]. The
two additional comparative strategies reviewed above:3 adjacent and                charts show the relative proportion of various species within each time
mirrored (Fig. 7). We introduced the three techniques to two scientists            point as well as the aggregated proportions of more general taxa. We
studying the microbiome at the National Human Genome Research In-                  asked the microbiologists to ﬁnd signiﬁcant differences between the
stitute in Bethesda, MD, USA. Both had prior experience with the tool              same two time points using all three arrangements (animated, adja-
for exploration of single datasets.                                                cent, and mirrored). For example, in Figure 7(a), Gammaproteobacte-
                                                                                   ria (red wedges) decreases a large amount from day 0 to day 1 (left to
7.3 Task                                                                           right), but looking more speciﬁcally within this group, Pseudomonas
                                                                                   actually increases. Rather than seeking a speciﬁc set of correct an-
The main goal in exploring this type of data, as stated by the experts,            swers, however, we instead gathered more qualitative feedback about
is to ﬁnd signiﬁcant differences in the fractions of particular organ-             performing the task under the various conditions.
isms, especially if they are pathogenic ones. Inherent in this task is

<a id="p007-b034"></a>

<!-- p007-b034 -->
3Note that we did not include overlaid as it is not clear how to implement
this type of arrangement for sunburst charts, which are already nested hierar-
chically.

<a id="p007-b035"></a>

<!-- p007-b035 -->
7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
7.4 Results                                                                    A DATA GENERATION

<a id="p008-b002"></a>

<!-- p008-b002 -->
Consistent with the results of our perceptual studies, both participants       Data were generated dynamically to allow real-time difﬁculty adjust-
found that animation made differences particularly salient. However,           ments. Each task required its own strategy for randomization, but both
they also noted that, if the change was large, it shifted the other wedges     were parameterized by a titer value, which represented a relative dif-
in a disorienting way. This is because, unlike in those studies, the po-       ﬁculty level, with higher values being easier. The STAIRCASE proce-
sitioning of the wedges could not be controlled using distractors. This        dure takes a number of trials until performance stabilizes around a titer
is an example of a caveat of extending the lessons of the perceptual           value. To determine how many trials would be sufﬁce for titer stabil-
studies to a more ecological valid environment. However, it also could         ity across arrangements for most participants, we conducted pilot tests
suggest work to be done to take advantage of the beneﬁts of animation          and analyzed the standard deviations of titer values, per arrangement,
seen in those studies—for example, perhaps wedge ordering could be             in bins of every 5 trials. Standard deviations will be highest while
optimized to minimize offsetting during a transition, as has been done         the titer is unstable, and decrease until reaching a stable plateau. This
for stability in Treemaps [57].                                                method suggested that 20 trials for the MAXDELTA task and 30 for
                                                                               CORRELATION would sufﬁce so that the ﬁnal 5 trials of reﬂect stable
   It was also noted by the experts that animation could be engaging           titers.
for an audience when highlighting a speciﬁc difference, reiterating the
ﬁndings of Robertson et al. [52]. However, both participants preferred         A.1 MAXDELTA Task
static views when performing their own exploration or investigation.
One participant preferred small multiples due to its consistency with          A pair of datasets with controlled deltas was generated by varying
standard sunburst charts and the ability to represent more than two            points of one dataset to create another. However, simply increasing
samples. The other, however, preferred the mirrored split view due to          or decreasing one data point more than others—out of, say, of a nor-
the better use of space and smaller eye travel distance when making            mal distribution—would make it much more likely to be the largest
direct comparisons between constituent taxa. Additionally, the case            or smallest, circumventing the task. It was thus necessary for proper
study illuminated practical considerations of implementing these ar-           evaluation of the task to devise a novel data generation algorithm. Our
rangements. For example, the experts pointed out that small multiples          method creates a bimodal distribution corresponding to the two ex-
may be ideal for dissemination, which is often static and must reach a         tremes of a chosen maximum delta, ensuring that these points are well
wide audience that may not be familiar with the split mirrored view.           masked by other data. The magnitude of this delta, and thus the dif-
                                                                               ﬁculty of the task, is controlled parametrically by the titer value pro-
   While this case study did not necessarily suggest an ideal arrange-         vided to the generation algorithm. In addition to changing the maxi-
ment, it did help to bridge our empirical results to a more realistic          mum, changing the titer also changes deltas of distractors. At the min-
setting. Unsurprisingly, there was a consensus that each method had            imum (smallest difference) titer, every data point is changed a small,
strengths and weaknesses, and would be more appropriate for speciﬁc            equal amount (note that it is, by design, impossible to do better than
contexts. If any conclusion can be made, it is perhaps that this plat-         chance at this level, and in practice it is never reached). At the max-
form, and others, should have the ﬂexibility to support many layouts,          imum (largest difference) titer, there are only two possible values for
allowing the user to switch between them to aid the task at hand.              the data points—the maximum uses both, while the others stay at one
                                                                               and do not change at all. The data generation routine is depicted at a
8 CONCLUSION AND FUTURE WORK                                                   high level in Algorithm 1. In summary, for a given titer value t, the
                                                                               biggest mover will change by t times the chart’s range (from minimum
The present results merely scratch the surface of potential insights           value to maximum value). The biggest moving distractor will change
to be gained through empirical evaluation of combinations of visual            by 1 − t of that, the next biggest moving distractor 1 − t of the ﬁrst
tasks, visualization types, and comparison arrangement designs. Even           distractor, and so on. For example, at a titer of 0.75, the delta of the
that large testing space does not capture all of the important poten-          biggest mover will cover 3/4 the full range of the chart, the delta of
tial questions. For example, the advantages of mirror symmetry could           the ﬁrst (randomly placed) distractor will cover 0.75 × 0.25 = 3/16,
depend on other factors, such as displacement of the values being com-         and that of the next will cover 0.75 × 0.25 × 0.25 = 3/64. The outputs
pared, mark shape, axial distance, and the viewer’s comprehension of           of this algorithm were linearly transformed as appropriate for the stim-
the mirror metaphor. Further, while it was crucial for us to choose op-        uli, e.g. to add minimum width to bars. Though higher titers should
erationalized tasks to perform quantitative analyses, real users of com-       always be easier, in practice, we found that difﬁculty increased above
parative visualizations can have multiple and nuanced goals, making            0.75 due to alignment of bars. We thus capped the titer at 0.75 to
it important to explore more varied assays of visual efﬁcacy.                  prevent participants from getting stuck in a valley of (ostensibly) low
                                                                               difﬁculty. We conﬁrmed the regularity of the data before the experi-
   Using very similar methods, reasonable next steps might include             ment by running multiple iterations of the data generation routine and
asking participants to perform tasks more akin to what analysts do with        observing the ordinal ranking of the answers among the distractors.
real data sets, such as selecting the chart with the highest overall mean      While there do appear to be areas of bias, we deem it highly unlikely
value (similar to the MAXDELTA task) or the most consistent change             that detection of these patterns would be easier for a participant than
between pairs (similar to CORRELATION). These methods could be                 performing the task as intended.
used to match efﬁcacies of arrangements. For example, the results
of Experiment 1A suggest that in cases when animated charts are not            A.2 CORRELATION Task
possible (such as for handouts), the best static alternative is one that
is overlaid—at least for the purposes of a max delta task. The fac-            Randomized pairs of series with given correlations were created using
tors we consider are also by no means the only, or even necessarily            simulated annealing in an algorithm inspired by Matejka and Fitzmau-
the most important, elements of vision that could impact comparative           rice [43]. Means and standard deviations were ﬁxed within 10 per-
tasks. One could even test how multiple factors combine in a single ar-        cent of the range to ensure correlation was analogous to “similarity”,
rangement, for example animation in the context of mirrored displays.          as described in the instructions. Correlation between the series was
                                                                               calculated using Pearson’s correlation coefﬁcient and transformed ac-
   While the possibilities for additional study are so myriad as to be         cording to the optimal formula for perceptual estimation according to
somewhat daunting, we hope that the initial excursion presented here           Rensink & Baldridge [51]. Titers we report for this experiment thus
can serve both as a template and motivation for discoveries to come.           correspond to g(r) in Equation 7 of the latter study.

<a id="p008-b003"></a>

<!-- p008-b003 -->
ACKNOWLEDGMENTS                                                                B RENDERING

<a id="p008-b004"></a>

<!-- p008-b004 -->
We thank Adil Yalcin of Keshif, LLC for advice and assistance with             Charts were rendered in the participant’s web browser in real time
the use of the Amazon Mechanical Turk platform. This work was                  using the D3 [11] JavaScript library. Each individual chart (that is,
partially supported by a research grant awarded by the U.S. National           for a single data series), had a square dimension of 256 pixels for
Institutes of Health. Any opinions, ﬁndings, and conclusions or rec-
ommendations expressed in this material are those of the authors and
do not necessarily reﬂect the views of the respective funding agencies.

<a id="p008-b005"></a>

<!-- p008-b005 -->
8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Algorithm 1 Max-delta data generation         Accepted to IEEE InfoVis 2018.
                                        c:=cardinality, t:=titer
1: procedure MAXDELTA(c,t)             r ∼ U, r ∈ R, 0 ≤ r ≤ 1

<a id="p009-b002"></a>

<!-- p009-b002 -->
2: a ← [], b ← []

<a id="p009-b003"></a>

<!-- p009-b003 -->
3: for i = 0 to c − 1 do

<a id="p009-b004"></a>

<!-- p009-b004 -->
4:   r ← rand()

<a id="p009-b005"></a>

<!-- p009-b005 -->
5:   x←t·         r
                 c−i

<a id="p009-b006"></a>

<!-- p009-b006 -->
6:   y ← x + t(1 − t)i

<a id="p009-b007"></a>

<!-- p009-b007 -->
7:   if i%2 == 1 then

<a id="p009-b008"></a>

<!-- p009-b008 -->
8:   x ← 1−x

<a id="p009-b009"></a>

<!-- p009-b009 -->
9:   y ← 1−y

<a id="p009-b010"></a>

<!-- p009-b010 -->
10:  if rand() < 0.5 then

<a id="p009-b011"></a>

<!-- p009-b011 -->
11:  push a, x

<a id="p009-b012"></a>

<!-- p009-b012 -->
12:  push b, y

<a id="p009-b013"></a>

<!-- p009-b013 -->
13:  else

<a id="p009-b014"></a>

<!-- p009-b014 -->
14:  push a, y

<a id="p009-b015"></a>

<!-- p009-b015 -->
15:  push b, x

<a id="p009-b016"></a>

<!-- p009-b016 -->
16: return a, b

<a id="p009-b017"></a>

<!-- p009-b017 -->
all MAXDELTA experiments. For CORRELATION experiments, ren-                         Fig. 8. Titer histograms for Experiment 1A.
derings with four charts used a square dimension of 200 pixels, while
renderings with two charts used a square dimension of 141 pixels (pro-               [8] J. Bertin. Graphics and Graphic Information Processing. Walter de
ducing equivalent total chart area). Note that the actual number of                       Gruyter, Berlin, 1981.
screen elements corresponding to a “pixel” can vary with hardware
conﬁguration, due to the advent of HDPI (high dot-per-inch) displays.                [9] J. Bertin. Semiology of Graphics. University of Wisconsin Press, Madi-
Bar charts would not be affected by this variable because of their or-                    son, Wisconsin, 1983.
thogonal nature, and we chose sufﬁcient line thickness to mitigate the
effect for slope charts. Subsets of the Tableau 10 [46] were chosen to              [10] D. Borland and R. M. Taylor II. Rainbow color map (still) considered
maximize (qualitatively) perceived uniqueness; 7 for bars, 3 for slopes,                  harmful. IEEE Computer Graphics & Applications, 27(2):14–17, Mar.
and 4 for donuts. For the overlay arrangement, the saturation and lumi-                   2007. doi: 10.1109/MCG.2007.323435
nance of each color were slightly reduced in one dataset to distinguish
adjacent elements. Other arrangements kept the original colors consis-              [11] M. Bostock, V. Ogievetsky, and J. Heer. D3: Data-driven docu-
tently across pairs of data sets. All charts were drawn on white back-                    ments. IEEE Transactions on Visualization and Computer Graphics,
grounds, with faint gray boundaries delimiting the chart areas. The                       17(12):2301–2309, Dec. 2011. doi: 10.1109/TVCG.2011.185
web page automatically initiated full-screen browsing mode to avoid
distraction during the study, though the persistence of this state was              [12] T. F. Brady, T. Konkle, and G. A. Alvarez. A review of visual memory
not enforced programmatically.                                                            capacity: Beyond individual items and toward structured representations.
                                                                                          Journal of vision, 11(5):4–4, 2011.
C TITER FREQUENCIES FOR EXPERIMENT 1A
                                                                                    [13] M. Brehmer, J. Ng, K. Tate, and T. Munzner. Matches, mismatches, and
Frequency counts of titers (across all trials) by arrangements from                       methods: Multiple-view workﬂows for energy portfolio analysis. IEEE
Experiment 1A are shown in Figure 8, for all non-excluded partic-                         Transactions on Visualization and Computer Graphics, 22(1):449–458,
ipants. Participants disproportionately reached the maximum titer                         2016. doi: 10.1109/TVCG.2015.2466971
value (0.75) for stacked (vertical small multiple) and adjacent (hori-
zontal small multiple) arrangements.                                                [14] F. P. Breitwieser and S. L. Salzberg. Pavian: Interactive analysis
                                                                                          of metagenomics data for microbiomics and pathogen identiﬁcation.
REFERENCES                                                                                bioRxiv, 2016. doi: 10.1101/084715

<a id="p009-b018"></a>

<!-- p009-b018 -->
[1] Gapminder. http://www.gapminder.org.                                           [15] W. C. Brinton. Graphic Presentation. Brinton Associates, New York,
 [2] D. Albers Szaﬁr. Modeling color difference for visualization design.                 New York, 1939.

<a id="p009-b019"></a>

<!-- p009-b019 -->
IEEE Transactions on Visualization and Computer Graphics, 24:392–             [16] J. G. Caporaso, C. L. Lauber, E. K. Costello, D. Berg-Lyons, A. Gonza-
      401, 2017. doi: 10.1109/TVCG.2017.2744359                                           lez, J. Stombaugh, D. Knights, P. Gajer, J. Ravel, N. Fierer, J. I. Gordon,
 [3] R. Amar, J. Eagan, and J. Stasko. Low-level components of analytic                   and R. Knight. Moving pictures of the human microbiome. Genome
      activity in information visualization. In Proceedings of the IEEE Sympo-            Biology, 12(5):R50, May 2011. doi: 10.1186/gb-2011-12-5-r50
      sium on Information Visualization, pp. 111–117. IEEE Computer Society,
      Washington, DC, USA, 2005. doi: 10.1109/INFOVIS.2005.24                       [17] F. Chevalier, P. Dragicevic, and S. Franconeri. The not-so-staggering ef-
 [4] R. A. Amar and J. T. Stasko. Knowledge precepts for design and evalu-                fect of staggered animated transitions on visual tracking. IEEE transac-
      ation of information visualizations. IEEE Transactions on Visualization             tions on visualization and computer graphics, 20(12):2241–2250, 2014.
      and Computer Graphics, 11(4):432–442, July 2005. doi: 10.1109/TVCG
      .2005.63                                                                      [18] F. Chevalier, N. H. Riche, C. Plaisant, A. Chalbi, and C. Hurter. Ani-
 [5] D. Archambault, H. Purchase, and B. Pinaud. Animation, small multi-                  mations 25 years later: New roles and opportunities. In Proceedings of
      ples, and the effect of mental map preservation in dynamic graphs. IEEE             the ACM Conference on Advanced Visual Interfaces, pp. 280–287. ACM,
      Transactions on Visualization and Computer Graphics, 17(4):539–552.                 2016.
      doi: 10.1109/TVCG.2010.78
 [6] H. B. Barlow and B. C. Reeves. The versatility and absolute efﬁciency          [19] W. S. Cleveland and R. McGill. Graphical perception: Theory, experi-
      of detecting mirror symmetry in random dot displays. Vision Research,               mentation and application to the development of graphical methods. Jour-
      19(7):783–793, 1979. doi: 10.1016/0042-6989(79)90154-8                              nal of the American Statistical Association, 79(387):531–554, Sept. 1984.
 [7] A. Barnas and A. Greenberg. Visual ﬁeld meridians modulate the reallo-
      cation of object-based attention. Attention, Perception, & Psychophysics,     [20] M. C. Corballis and C. E. Roldan. On the perception of symmetrical
      78(7):1985–1997, 05 2016.                                                           and repeated patterns. Perception & Psychophysics, 16(1):136–142, Jan
                                                                                          1974. doi: 10.3758/BF03203266

<a id="p009-b020"></a>

<!-- p009-b020 -->
[21] P. Dragicevic, A. Bezerianos, W. Javed, N. Elmqvist, and J.-D. Fekete.
                                                                                          Temporal distortion for animated transitions. In Proceedings of the ACM

<a id="p009-b021"></a>

<!-- p009-b021 -->
9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Conference on Human Factors in Computing Systems, pp. 2009–2018.                      Annual Meeting of the Cognitive Science Society, 2014.
      ACM, 2011. doi: 10.1145/1978942.1979233                                         [45] M. Meyer, B. Wong, M. Styczynski, T. Munzner, and H. Pﬁster. Path-
[22] F. Du, N. Cao, J. Zhao, and Y.-R. Lin. Trajectory bundling for animated
      transitions. In Proceedings of the ACM Conference on Human Factors                    line: A tool for comparative functional genomics. In Computer Graphics
      in Computing Systems, pp. 289–298. ACM, New York, NY, USA, 2015.                      Forum, vol. 29, pp. 1043–1052. Wiley Online Library, 2010.
      doi: 10.1145/2702123.2702476                                                    [46] D. Murray. Tableau Your Data!: Fast and Easy Visual Analysis with
[23] J. Duncan and G. W. Humphreys. Visual search and stimulus similarity.                  Tableau Software. Wiley Publishing, 1st ed., 2013.
      Psychological Review, 96(3):433–458, 08 1989.                                   [47] K. Nakayama. Biological image motion processing: a review. Vision
[24] N. Elmqvist and J. S. Yi. Patterns for visualization evaluation. Informa-              research, 25(5):625–660, 1985.
      tion Visualization, 14(3):250–269, 2015.                                        [48] B. D. Ondov, N. H. Bergman, and A. M. Phillippy. Interactive metage-
[25] S. L. Franconeri. The nature and status of visual resources. Oxford Hand-              nomic visualization in a web browser. BMC Bioinformatics, 12(385), Sep
      book of Cognitive Psychology, 8481:147–162, 2013.                                     2011. doi: 10.1186/1471-2105-12-385
[26] M. Gleicher. Considerations for visualizing comparison. IEEE Trans-              [49] Z. Qu and J. Hullman. Keeping multiple views consistent: Constraints,
      actions on Visualization and Computer Graphics, 24(1):413–423, 2017.                  validations, and exceptions in visualization authoring. IEEE Transac-
      doi: 10.1109/TVCG.2017.2744199                                                        tions on Visualization and Computer Graphics, 24:468–477. doi: 10.
[27] M. Gleicher, D. Albers, R. Walker, I. Jusuﬁ, C. D. Hansen, and                         1109/TVCG.2017.2744198
      J. C. Roberts. Visual comparison for information visualization. In-             [50] Z. Qu and J. Hullman. Evaluating visualization sets: Trade-offs between
      formation Visualization, 10(4):289–309, Oct. 2011. doi: 10.1177/                      local effectiveness and global consistency. In Proceedings of the Sixth
      1473871611416549                                                                      Workshop on Beyond Time and Errors on Novel Evaluation Methods for
[28] R. L. Gregory. Eye and Brain. McGraw-Hill, New York, New York,                         Visualization, BELIV ’16, pp. 44–52. ACM, New York, NY, USA, 2016.
      1973.                                                                                 doi: 10.1145/2993901.2993910
[29] A. L. Grifﬁn, A. M. MacEachren, F. Hardisty, E. Steiner, and B. Li. A            [51] R. A. Rensink and G. Baldridge. The perception of correlation in scat-
      comparison of animated maps with static small-multiple maps for visu-                 terplots. Computer Graphics Forum, 29(3):1203–1210, 2010. doi: 10.
      ally identifying space-time clusters. Annals of the Association of Ameri-             1111/j.1467-8659.2009.01694.x
      can Geographers, 96(4):740–753, 2006. doi: 10.1111/j.1467-8306.2006             [52] G. Robertson, R. Fernandez, D. Fisher, B. Lee, and J. Stasko. Effective-
      .00514.x                                                                              ness of animation in trend visualization. IEEE Transactions on Visual-
[30] J. Haberman and D. Whitney. Ensemble perception: Summarizing the                       ization and Computer Graphics, 14(6):1325–1332, Nov. 2008. doi: 10.
      scene and broadening the limits of visual processing. From perception to              1109/TVCG.2008.125
      consciousness: Searching with Anne Treisman, pp. 339–349, 2012.                 [53] J. M. Scimeca and S. L. Franconeri. Selecting and tracking multiple ob-
[31] L. Harrison, F. Yang, S. Franconeri, and R. Chang. Ranking visualiza-                  jects. Wiley Interdisciplinary Reviews: Cognitive Science, 6(2):109–118,
      tions of correlation using Weber’s law. IEEE Transactions on Visualiza-               2015.
      tion and Computer Graphics, 20(12):1943–1952, 2014.                             [54] B. Shneiderman. Tree visualization with tree-maps: 2-D space-ﬁlling
[32] M. Hebrard and T. D. Taylor. Metatreemap: An alternative visualiza-                    approach. ACM Transactions on Graphics, 11(1):92–99, Jan. 1992. doi:
      tion method for displaying metagenomic phylogenic trees. PLOS ONE,                    10.1145/102377.115768
      11(6):1–6, 06 2016. doi: 10.1371/journal.pone.0158261                           [55] S. Silva, B. S. Santos, and J. Madeira. Using color in visualization: A
[33] J. Heer and M. Bostock. Crowdsourcing graphical perception: Using                      survey. Computers & Graphics, 35(2):320–333, 2011. doi: 10.1016/j.
      mechanical turk to assess visualization design. In Proceedings of the                 cag.2010.11.015
      ACM Conference on Human Factors in Computing Systems, pp. 203–212.              [56] D. Simons. Current approaches to change blindness. Visual Cognition,
      ACM, New York, NY, USA, 2010. doi: 10.1145/1753326.1753357                            7(1–3):1–15, 01 2000.
[34] J. Heer, N. Kong, and M. Agrawala. Sizing the horizon: The effects of            [57] M. Sondag, B. Speckmann, and K. Verbeek. Stable treemaps via local
      chart size and layering on the graphical perception of time series visual-            moves. IEEE Trans. Vis. Comput. Graph, 24(1):729–738, 2018.
      izations. In Proceedings of the SIGCHI Conference on Human Factors              [58] J. Stasko and E. Zhang. Focus+context display and navigation techniques
      in Computing Systems, CHI ’09, pp. 1303–1312. ACM, New York, NY,                      for enhancing radial, space-ﬁlling hierarchy visualizations. Proceedings
      USA, 2009. doi: 10.1145/1518701.1518897                                               of the IEEE Symposium on Information Visualization, pp. 57–65, 2000.
[35] J. Heer and G. Robertson. Animated transitions in statistical data                     doi: 10.1109/INFVIS.2000.885091
      graphics. IEEE Transactions on Visualization and Computer Graphics,             [59] D. A. Szaﬁr, S. Haroz, M. Gleicher, and S. Franconeri. Four types of
      13(6):1240–1247, Nov. 2007. doi: 10.1109/TVCG.2007.70539                              ensemble coding in data visualizations. Journal of Vision, 16(5):11–11,
[36] L. Itti and C. Koch. A saliency-based search mechanism for overt and                   2016.
      covert shifts of visual attention. Vision Research, 40(10):1489–1506,           [60] M. Treder. Behind the looking-glass: A review on human symmetry per-
      2000. doi: 10.1016/S0042-6989(99)00163-7                                              ception. Symmetry, 2(3):1510–1543, 09 2010.
[37] W. Javed and N. Elmqvist. Exploring the design space of composite visu-          [61] A. M. Treisman and G. Gelade. A feature-integration theory of attention.
      alization. Proceedings of the IEEE Paciﬁc Visualization Symposium, pp.                Cognitive Psychology, 12(1):97–136, 1980. doi: 10.1016/0010-0285(80)
      1–8, 2012. doi: 10.1109/PaciﬁcVis.2012.6183556                                        90005-5
[38] W. Javed, B. McDonnel, and N. Elmqvist. Graphical perception of mul-             [62] E. Tufte. Envisioning Information. Graphics Press, Cheshire, CT, USA,
      tiple time series. IEEE Transactions on Visualization and Computer                    1990.
      Graphics, 16(6):927–934, 2010. doi: 10.1109/TVCG.2010.162                       [63] E. R. Tufte. The Visual Display of Quantitative Information. Graphics
[39] B. Julesz. Foundations of Cyclopean Perception. Chicago University                     Press, Cheshire, CT, USA, 1986.
      Press, Chicago, Illinois, 1971.                                                 [64] B. Tversky, J. B. Morrison, and M. Betrancourt. Animation: can it facili-
[40] S. Korenjak-Cerne, N. Kejzˇar, and V. Batagelj. Clustering of population               tate? International Journal of Human-Computer Studies, 57(4):247–262,
      pyramids. Informatica, 32(2), 2008.                                                   2002. doi: 10.1006/ijhc.2002.1017
[41] B. R. Levinthal and S. L. Franconeri. Common-fate grouping as feature            [65] J. Wagemans. Characteristics and models of human symmetry detection.
      selection. Psychological science, 22(9):1132–1137, 2011.                              Trends in Cognitive Sciences, 1(9):346–352, 1997. doi: 10.1016/S1364
[42] S. Limoges, C. Ware, and W. Knight. Displaying correlations using po-                  -6613(97)01105-4
      sition, motion, point size or point colour. In Proceedings of Graphics          [66] J. Wolfe and T. Horowitz. Five factors that guide attention in visual
      Interface, pp. 262–265. Canadian Man-Computer Communications Soci-                    search. Nature Human Behaviour, 1:0058, 03 2017. doi: 10.1038/s41562
      ety, Toronto, Ontario, Canada, 1989.                                                  -017-0058
[43] J. Matejka and G. Fitzmaurice. Same stats, different graphs: Generating          [67] Y. Xu and S. L. Franconeri. Capacity for visual features in mental rota-
      datasets with varied appearance and identical statistics through simulated            tion. Psychological science, 26(8):1241–1251, 2015.
      annealing. In Proceedings of the ACM Conference on Human Factors in             [68] M. A. Yalc¸in, N. Elmqvist, and B. B. Bederson. Raising the bars: Evaluat-
      Computing Systems, pp. 1290–1294. ACM, New York, NY, USA, 2017.                       ing treemaps vs. wrapped bars for dense visualization of sorted numeric
      doi: 10.1145/3025453.3025912                                                          data. In Proceedings of the Graphics Interface Conference, pp. 41–49.
[44] B. Matlen, D. Gentner, and S. Franconeri. Structure mapping in visual                  Canadian Human-Computer Communications Society / ACM, 2017.
      comparison: Embodied correspondence lines? In Proceedings of the                [69] F. Yang, L. Harrison, R. A. Rensink, S. Franconeri, and R. Chang.
                                                                                            Correlation judgment and visualization features: A comparative study.

<a id="p010-b002"></a>

<!-- p010-b002 -->
10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Accepted to IEEE InfoVis 2018.

<a id="p011-b002"></a>

<!-- p011-b002 -->
IEEE Transactions on Visualization and Computer Graphics, PP(99):1–
      1, 2018. doi: 10.1109/TVCG.2018.2810918
[70] L. Zhou and C. D. Hansen. A survey of colormaps in visualization. IEEE
      Transactions on Visualization and Computer Graphics, 22(8):2051–
      2069, 08 2016. doi: 10.1109/TVCG.2015.2489649

<a id="p011-b003"></a>

<!-- p011-b003 -->
11
