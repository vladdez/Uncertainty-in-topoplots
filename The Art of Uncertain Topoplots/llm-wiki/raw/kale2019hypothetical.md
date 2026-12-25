---
id: "kale2019hypothetical"
title: "Hypothetical Outcome Plots Help Untrained Observers Judge Trends in Ambiguous Data"
source_file: "The Art of Uncertain Topoplots/papers/studies/kale2019hypothetical.pdf"
source_sha256: "0523a410730f576c9410a5926957c6ef51e85fbdda62efac332b66fbc59cdcf1"
extraction_format: 1
---

# Hypothetical Outcome Plots Help Untrained Observers Judge Trends in Ambiguous Data — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
892   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p001-b002"></a>

<!-- p001-b002 -->
Hypothetical Outcome Plots Help Untrained Observers Judge
                             Trends in Ambiguous Data

<a id="p001-b003"></a>

<!-- p001-b003 -->
Alex Kale, Francis Nguyen, Matthew Kay, and Jessica Hullman

<a id="p001-b004"></a>

<!-- p001-b004 -->
Fig. 1. We present two experiments (E1 and E2) evaluating four different uncertainty visualizations (from left to right): bar graphs with
      error bars, bar hypothetical outcome plots (HOPs), static line ensembles, and line HOPs.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract—Animated representations of outcomes drawn from distributions (hypothetical outcome plots, or HOPs) are used in the
      media and other public venues to communicate uncertainty. HOPs greatly improve multivariate probability estimation over conven-
      tional static uncertainty visualizations and leverage the ability of the visual system to quickly, accurately, and automatically process
      the summary statistical properties of ensembles. However, it is unclear how well HOPs support applied tasks resembling real world
      judgments posed in uncertainty communication. We identify and motivate an appropriate task to investigate realistic judgments of un-
      certainty in the public domain through a qualitative analysis of uncertainty visualizations in the news. We contribute two crowdsourced
      experiments comparing the effectiveness of HOPs, error bars, and line ensembles for supporting perceptual decision-making from
      visualized uncertainty. Participants infer which of two possible underlying trends is more likely to have produced a sample of time
      series data by referencing uncertainty visualizations which depict the two trends with variability due to sampling error. By modeling
      each participant’s accuracy as a function of the level of evidence presented over many repeated judgments, we ﬁnd that observers
      are able to correctly infer the underlying trend in samples conveying a lower level of evidence when using HOPs rather than static
      aggregate uncertainty visualizations as a decision aid. Modeling approaches like ours contribute theoretically grounded and richly
      descriptive accounts of user perceptions to visualization evaluation.

<a id="p001-b006"></a>

<!-- p001-b006 -->
Index Terms—uncertainty visualization, hypothetical outcome plots, psychometric functions

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 INTRODUCTION                                                                    Data visualizations communicate complex information by ofﬂoad-
                                                                               ing cognitive work as to automatic perceptual processing [43]. Visual
Effective communication of uncertainty, probability, and random sam-           metaphors could help audiences make sense of otherwise inaccessible
pling is necessary for scientiﬁc literacy among the public and for the         uncertainty information. However, commonly used uncertainty visu-
practice of reproducible science. For example, confusing presenta-             alizations often lead to misinterpretations. For example, error bars
tions of uncertainty in weather forecasts may lead people to discount          encoding conﬁdence intervals or standard errors are easily misunder-
uncertainty in the forecast, inducing a false sense of security about          stood [6, 31] perhaps because such frequentist statistics are misinter-
predicted outcomes. This kind of misunderstanding erodes public                preted as indicating the probability of an estimate rather than the vari-
trust in science [7, 39]. Among scientists, misunderstandings of sam-          ability in the process which produced that estimate. Similarly, the
pling error and the likelihood of replicating experimental results con-        nuances of statistical abstractions make it hard for many people to in-
tribute to rampant use of underpowered studies and the “replication            terpret probability density plots like gradient plots and violin plots.
crisis” [37, 62]. A core challenge in communicating uncertainty infor-
mation is how to help audiences recognize that estimates are subject              Recently, Hullman et al. [36] deﬁned a form of animated uncer-
to variability in the process which produces them [21, 54, 60]. This is        tainty visualization called Hypothetical Outcome Plots (HOPs). HOPs
especially difﬁcult when audiences are unfamiliar with the statistical         present uncertainty as a set of animated frames, each depicting a sam-
abstractions commonly used to express these concepts.                          ple from a distribution of possible outcomes. Hullman et al. [36] found
                                                                               that HOPs facilitate comparable and much better estimation of uni-
 • Alex Kale is with the University of Washington. E-mail: kalea@uw.edu.       variate and multivariate distributional information, respectively, than
 • Francis Nguyen is with the University of Washington. E-mail:                error bars and violin plots. Importantly, HOPs express shared vari-
                                                                               ation among multiple variables via the correlation of samples across
    fmnguyen@uw.edu.                                                           animated frames, whereas static visualizations are not generally ex-
 • Matthew Kay is with the University of Michigan. E-mail:                     pressive of this shared variability. HOPs are especially ﬂexible across
                                                                               applications since they do not introduce additional graphical marks
    mjskay@umich.edu.                                                          (e.g., error bars) or encodings (e.g., color, transparency) to encode the
 • Jessica Hullman is with Northwestern University. E-mail:                    variability of a distribution.

<a id="p001-b008"></a>

<!-- p001-b008 -->
jhullman@northwestern.edu.                                                    However, it remains unknown whether HOPs also have advantages
                                                                               for more applied tasks resembling real world judgments about data.
Manuscript received 31 Mar. 2018; accepted 1 Aug. 2018.                        For a realistic investigation of comprehension, we must go beyond the
Date of publication 16 Aug. 2018; date of current version 21 Oct. 2018.        ability to read probabilities from a visualization and look at judgment
For information on obtaining reprints of this article, please send e-mail to:  tasks where people must choose between alternative interpretations of
reprints@ieee.org, and reference the Digital Object Identifier below.          uncertain data (i.e., models that generated the data) in order to act. We
Digital Object Identifier no. 10.1109/TVCG.2018.2864909

<a id="p001-b009"></a>

<!-- p001-b009 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="p001-b010"></a>

<!-- p001-b010 -->
1077-2626 2018 IEEE. Personal use is permitted, but republication/redistribution requires IEEE permission.
                                                           See http://www.ieee.org/publications_standards/publications/rights/index.html for more information.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
KALE ET AL.: HYPOTHETICAL OUTCOME PLOTS HELP UNTRAINED OBSERVERS JUDGE TRENDS IN AMBIGUOUS DATA893

<a id="p002-b002"></a>

<!-- p002-b002 -->
present two experiments that address gaps in knowledge about the im-          they are not aware of doing so [29]. Research on statistical rea-
pacts of HOPs by modelling perceptual decision-making in a realistic          soning suggests that frequency-oriented framing of probability can
uncertainty communication task.                                               lead to more accurate statistical reasoning in many judgment con-
                                                                              texts [18, 24, 32, 35, 40] and to more accurate elicitation of subjective
   We ﬁrst motivate our selection of an experimental task through a           probability distributions among lay observers [25]. Prior work estab-
qualitative analysis of how visualizations are used to communicate un-        lishes that HOPs enable more accurate inferences about joint probabil-
certainty in 22 examples of uncertainty visualization in the news. Our        ities than static uncertainty visualizations and that HOPs are compara-
results provide an overview of the visual and cognitive demands as-           ble to static representations for estimating distributional properties of
sociated with judgments of uncertainty visualizations that the public         univariate distributions [36]. Users of error bars and violin plots only
encounter in news contexts.                                                   outperformed users of HOPs when estimating the central tendency of
                                                                              distributions with high variance.
   Our primary contributions are two controlled experiments on the
impact of HOPS versus static alternatives on user performance in an              Researchers and practitioners have applied animated and static
uncertainty communication task. Based on our qualitative analysis,            sampling-oriented approaches to uncertainty visualization. Re-
we adapt an example of HOPs from the New York Times (NYT) [38]                searchers have used animated sampling-oriented visualizations in
to examine the impact of different uncertainty encodings on the per-          medical volume rendering [48] and estimates of geospatial sur-
ceptual decision-making of Amazon Mechanical Turk (MTurk) work-               faces [16, 17, 26]. Static sampling-oriented quantile dotplots have
ers. Participants infer which of two possible underlying trends is more       been used to aid decision-making about bus arrival times [18, 41] and
likely to have produced a sample of time series data by referencing           to help users to make graphically elicited predictions about experi-
uncertainty visualizations which depict the two trends with variability       mental data [35]. A recent study investigated HOPs of hurricane lo-
due to sampling error (Fig. 3). Each participant makes many judg-             cations [47], suggesting a role for sampling-oriented presentations of
ments about the more likely trend despite noise due to sampling error,        uncertainty in weather forecasts. In recent years, there have been im-
using one of multiple uncertainty visualizations (Fig. 1) to aid in the       plementations of HOPs, interactive simulations, and static sampling-
task. For each participant’s responses, we ﬁt behavioral models called        oriented ensembles in the media which aim to communicate uncer-
psychometric functions (PFs) [27, 42] which estimate accuracy on the          tainty in the job market [38] and in political elections [1, 9, 55], sug-
task as a function of the strength of evidence in the samples judged.         gesting there is potential for HOPs to be used to communicate uncer-
PFs enable us to measure the sensitivity of each observer to evidence         tainty information to the public in informal contexts.
in the task under different visualization conditions. Our results suggest
that users of HOPs make correct judgments at lower levels of evidence         2.2 Vision Science in Information Visualization
than users of error bars and line ensembles.
                                                                              Vision science research on perception of ensembles, groups of visual
2 RELATED WORK                                                                objects spread over space and time, is directly applicable to data visu-
                                                                              alizations. Accumulating evidence suggests that the visual system is
2.1 Uncertainty Visualization                                                 capable of quickly, automatically, and accurately extracting rich men-
                                                                              tal representations of ensembles from visual scenes [3, 4, 33, 44] even
Static visualizations, such as error bars, ensembles, and probability         when the observer has no explicit memory of some ensemble mem-
density functions (PDFs), are currently the predominant visual encod-         bers. The precise limitations of this mode of perception are a topic
ing for communicating uncertainty. These visualizations express dis-          of ongoing inquiry. Observers are similarly accurate in perceptual av-
tributions in a single view by encoding summary statistics or showing         eraging tasks whether stimuli are dynamically changing or arranged
the whole distribution. Static visualizations align with a design goal        on a static spatial plane [4, 44]. However, in the case of dynamically
of cognitive efﬁciency [11, 34, 43, 61]. In contrast, animations are          changing stimuli, limitations on the duration and temporal frequencies
thought to be less efﬁcient because they require the integration of in-       for which this perceptual averaging is effective are not yet known. Ob-
formation across frames and pose challenges related to memory and             servers can accurately report the average size of dynamic stimuli [2],
attention [64]. However, outside of a few early studies of animated           the average expression of a dynamically changing face stimulus [28],
uncertainty visualizations in cartography [16, 17, 26], little empirical      and even more abstract features such as the average lifelikeness of a
work has attempted to evaluate the potential for animation to provide         set of objects [44]. Sampling-oriented visualizations of uncertainty
an effective visual metaphor for probabilistic information.                   like HOPs seem particularly well matched to the visual system’s abil-
                                                                              ity to form gist representations from experience.
   Static uncertainty visualizations often assume that the audience has
some baseline of statistical knowledge [6] and a propensity to connect           Psychophysics, a methodology in vision science, enables re-
such abstract concepts to graphical representations [15]. Error bars in       searchers to model the relationship between the presentation format
particular can be difﬁcult to interpret due to inconsistency of conven-       of information and the perceptual decision-making of observers. In
tions governing what constructs (i.e., conﬁdence intervals, standard          visualization research, psychophysics is most often used to estimate
errors, etc.) they represent [14, 31]. For graphs with enclosed shapes,       just-noticeable differences (JNDs) for a visual encoding, the change in
within-the-bar bias can impact estimates of likelihood such that values       some quantiﬁed property of that encoding which would be discernible
within the shape tend to be judged as more likely than values out-            to a subject 75% of the time. JNDs have been applied in the cre-
side [14, 50]. Uncertainty visualizations which use separate marks to         ation of perceptually-uniform color palettes (i.e., CIELAB [20]) and
encode expected value and uncertainty can elicit a heuristic bias of          perceptually-driven color palette selection tools [45, 59]. The inferen-
attention toward expected value and away from uncertainty [36], in            tial models which researchers use to estimate JNDs are called psycho-
keeping with a well-documented tendency for people to underweight             metric functions (PFs). PFs estimate an observer’s accuracy in judging
or ignore uncertainty in decision-making [63]. In general, static visu-       a stimulus as function of the strength of evidence presented. PFs are
alizations which only express summary statistics fail to fully convey         based on signal detection theory (SDT) [27] (Fig. 2), a model of how
the underlying distribution since dissimilar datasets can have similar        we make decisions by weighing evidence in favor of two alternative
summary statistics [12]. Although variants of PDFs (i.e, violin plots,        interpretations. SDT posits that for any judgment between two alter-
gradient plots) are, in theory, fully expressive of the underlying distri-    natives internal receivers in the brain register the evidence for each
bution, they still rely heavily on the statistical literacy of the observer.  possible alternative. Since the response of these receivers to a pre-
                                                                              sented stimulus is subject to noise, and observers are inconsistent in
   In contrast, HOPs are designed to promote the integration of uncer-        the criteria they use to decide between alternatives, judgments of a
tainty information through experience rather than description. While          stimulus err systematically. PFs model this systematic error by esti-
viewers of static visualizations must exert cognitive effort to map           mating both the amount of bias and random noise introduced in the
graphical encodings to statistical concepts which may be unfamil-             process of perceiving the strength of evidence about the decision.
iar [15, 66], viewers of HOPs can directly extract frequency infor-
mation [30]. Observers who are allocating attention to a frequency               Our experiments incorporate PF analysis and SDT into the context
encoding extract frequency information automatically, even when

<a id="p002-b003"></a>

<!-- p002-b003 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
894   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p003-b002"></a>

<!-- p003-b002 -->
Google News searches containing terms like ‘uncertainty’ or ‘proba-
                                                                              bility’ and ‘visualization’ or ‘chart’ (see Supplemental Materials). Ar-
                                                                              ticles were included in our analysis (1) if they are primarily concerned
                                                                              with communicating uncertainty information and (2) if they contain at
                                                                              least one visualization which conveys that there are a distribution of
                                                                              possible values which an observation or prediction might take.

<a id="p003-b003"></a>

<!-- p003-b003 -->
While we started with 32 articles which met our ﬁrst inclusion cri-
                                                                              terion, we had to exclude ten of these articles because they failed to
                                                                              meet our second criterion. In these cases, the visualizations only en-
                                                                              coded single values of each estimate (e.g., a central tendency), and
                                                                              visualized distributions were contextualized as separate events plot-
                                                                              ted together by geographic location or time (e.g., an estimate for each
                                                                              of multiple countries). That the media use distributions of outcomes
                                                                              for separate events to illustrate uncertainty speaks to a disconnect be-
                                                                              tween public concerns about uncertainty and the notion of uncertainty
                                                                              employed in information visualization research, in which uncertainty
                                                                              is most often deﬁned as an expression of error in an estimate [54, 60].
                                                                              The sample of articles considered reﬂects the time frame of the study
                                                                              and should be considered representative of uncertainty visualizations
                                                                              published in the popular press from 2014 to early 2018.

<a id="p003-b004"></a>

<!-- p003-b004 -->
Fig. 2. We illustrate how to use signal detection theory to estimate          3.2 Qualitative Coding
the accuracy of an observer on a two-alternative forced choice task for
two different stimuli (left and right columns). Signal detection theory       Our goal was to identify a set of distinctions that could help visualiza-
posits internal receivers for two alternative interpretations of a stimulus,  tion researchers understand the types of tasks implied by uncertainty
choices A and B. The response of these receivers to a stimulus is prob-       visualizations in the news. We used a bottom-up iterative coding pro-
abilistic and represents the perceived strength of evidence in favor of       cess in order to see what distinctions emerged from close analysis of
each choice. The two stimuli shown in the left and right column each          the examples in our corpus. Two authors separately coded each article
convey levels of evidence equal to the difference between the black and       initially, listing for each a set of concrete questions about the visual-
gray vertical lines on the x-axes. The middle row depicts the difference      ized data that the article poses to the audience. We identiﬁed these
between the responses of the receivers for choices A and B, shown in          questions by considering how the uncertainty visualizations support
the top row. The estimated accuracy of the observer for each stimulus         the narrative in the text of each article. Through several additional
is equal to the integral of the difference distributions in the middle row.   passes on the corpus, the two authors iteratively reviewed and reﬁned
Estimated accuracy of stimulus interpretation for each level of evidence      the codes. We arrived at a set of yes-or-no distinctions used to label
is equal to the height of the psychometric function.                          and characterize each question posed by the articles.

<a id="p003-b005"></a>

<!-- p003-b005 -->
of a realistic data interpretation task. Although other studies in the in-    3.3 Results and Discussion
formation visualization literature use PFs to investigate JNDs in low-
level visual encodings such as color (i.e., [59]), the application of psy-    3.3.1 Conceptual Distinctions
chophysics in abstract conceptual domains, such as the interpretation
of visualized uncertainty, is uncommon in information visualization           The ﬁrst three labels we coded characterize the low-level visual tasks
research. PFs are an ideal way to measure the effectiveness of uncer-         implied by the text and the visual encodings. These codes answer the
tainty visualizations for supporting alternative interpretations of data      question: Is the relevant information from the uncertainty visualization
because they enable nuanced comparisons of user sensitivity to evi-           obtainable through (1) direct reading of encoded values, (2) automatic
dence under different display conditions.                                     visual ensemble processing, or (3) shape perception [19]? While di-
                                                                              rect reading is highly deliberate, ensemble processing is an automatic
3 IDENTIFYING UNCERTAINTY JUDGMENTS IN THE NEWS                               visual computation about sets of graphical encodings. Shape percep-
                                                                              tion occurs when the contours of graphical elements (e.g., tops of bars,
Readers of the news often encounter uncertainty information which             trend lines) are recognized as patterns which have a speciﬁc meaning
they interpret in order to make decisions. For example, a person might        to the observer. Visualizations can often be read in more than one way.
read a piece of data journalism from the New York Times (NYT) about
expected changes under the 2017 GOP tax plan [10]1 and decide to                 The second set of labels describe what information is needed to an-
take the standard deduction instead of itemizing their taxes. Since the       swer each question. Does the task primarily require the audience to
news is perhaps the most common venue in which people encounter               consider (1) central tendency or (2) variance of a distribution of val-
uncertain data in everyday life, we conducted a formative content anal-       ues? These labels are not mutually exclusive. However, to differenti-
ysis investigating the use of uncertainty visualizations in the news and      ate tasks that emphasize uncertainty from those that emphasize central
how people might interpret visualized uncertainty in this context. We         tendency, we only assign a question with both codes if it is not possible
use this analysis to inform our experimental task.                            to identify which aspect of the data dominates the task.

<a id="p003-b006"></a>

<!-- p003-b006 -->
3.1 Selection of Articles                                                        The ﬁnal pair of labels concern the high-level cognitive operations
                                                                              which the observer performs with visually extracted information in
We gathered a convenience sample of 22 articles from mainstream               order to address each question posed by the article. Do the concrete
news in the US and UK. We started with recent visualizations from             task and visual encoding require observers to make (1) comparisons or
publishers like the NYT, and supplemented this set by conducting              (2) inferences? The reader must compare values or distributions when
                                                                              the question posed by the article requires a relative judgment (e.g.,
    1https://www.nytimes.com/interactive/2017/11/28/upshot/what-the-tax-      differences of value or conditional likelihood). Inference occurs when
bill-would-look-like-for-25000-middle-class-families.html                     an observer is asked to reason about an aspect of the data that is not
                                                                              directly encoded (e.g., the central tendency of a set of points).

<a id="p003-b007"></a>

<!-- p003-b007 -->
3.3.2 Frequency of Codes

<a id="p003-b008"></a>

<!-- p003-b008 -->
We identiﬁed a total of 87 questions that were implied in the 22 ar-
                                                                              ticles we analyzed. The information the reader needed to glean from
                                                                              the visualizations in order to answer these 87 questions could be read
                                                                              directly from the visualization in 60 (69.0%) cases, could be acquired

<a id="p003-b009"></a>

<!-- p003-b009 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
KALE ET AL.: HYPOTHETICAL OUTCOME PLOTS HELP UNTRAINED OBSERVERS JUDGE TRENDS IN AMBIGUOUS DATA895

<a id="p004-b002"></a>

<!-- p004-b002 -->
through ensemble processing in 56 (64.4%) cases, and could be read          Fig. 3. A depiction of the task interface used in our studies (stimuli for
through shape perception in 60 (69.0%) cases. This shows that design-       Experiment 1 are shown). The chart that participants judge on the cur-
ers often encode relevant information in multiple different ways (e.g.,     rent trial is on the left side of the display. The reference uncertainty
providing a trend line as well as individual data points).                  visualizations for the “no growth” and “growth” trends are on the right
                                                                            side of the display. Underneath the uncertainty visualizations, the par-
   We observed 19 (21.8%) questions that were primarily about cen-          ticipant uses radio buttons to indicate which trend is more likely and the
tral tendency and 34 (39.1%) questions that were primarily about un-        slider to rate their conﬁdence.
certainty. Only 33 of the questions (37.9%) were concerned with both
central tendency and uncertainty without one clearly dominating the         the bar encoding used in the NYT, enabling a controlled comparison
task. This suggests that judgments about uncertainty in news contexts       that remains faithful to the original presentation.
are often framed as separate tasks from judgments of central tendency.
Empirical evidence in uncertainty visualization [36, 47, 52, 53] and           In a crowdsourced experiment on MTurk, we ask participants to
cognitive science [39, 63] suggests that effective uncertainty visual-      discriminate which of two possible underlying trends is more likely
ization should promote the integration of both central tendency and         to have produced hypothetical samples of jobs added to the economy
uncertainty information because otherwise people tend to substitute         each month of a simulated year (Fig. 3). Thus, we embed the visu-
biased heuristics for more nuanced judgments of uncertainty.                alizations from the NYT [38] into a traditional two-alternative forced
                                                                            choice (2AFC) psychophysics experiment.
   Of the 87 questions examined, 64 (73.6%) involved comparisons
between individual data points and/or distributions, and 72 (82.8%)         4.1 Methods
involved inferences about information not directly encoded in the vi-
sualizations. Both comparison and inference seem to be common cog-          4.1.1 Procedure
nitive operations required to interpret uncertainty visualizations in the
news. This suggests that when designing and evaluating uncertainty          Upon accepting the Human Intelligence Task (HIT), participants were
visualizations for a broad audience, it is not sufﬁcient to simply mea-     redirected to a web page containing instructions on the task. Partici-
sure ability of observers to extract directly encoded individual values.    pants were told they would play the role of a newspaper editor who is
                                                                            presented with a bar chart of jobs added to the economy each month
3.3.3 Selecting a Representative Uncertainty Judgment Task                  of a simulated year and asked decide on a headline about the growth
                                                                            trend in the job market for that year (Fig. 3). On each trial, the par-
We wanted a task for our experiments that required more sophisticated       ticipant made a 2AFC judgment (“growth” or “no growth”) about one
forms of judgment than simply reading directly encoded values. We           bar chart and provided a rating of their conﬁdence in this judgment on
also wanted to choose a task that required considering both uncertainty     a scale of 50 (random guess) to 100 (absolutely certain). Each par-
and central tendency. We used the results of our coding to identify a       ticipant completed a block of 60 trials using error bars as a decision
concrete question from a visualization and article originally presented     aid and another block of 60 trials with HOPs as a decision aid, where
by the NYT: “How not to be Misled by the Jobs Report” [55]2. In our         the order of the visualization conditions was counterbalanced across
adaptation of this task (Fig. 3), participants decide which of two under-   observers. At the end of 120 trials, each participant completed a brief
lying trends, growth or no growth in the job market, is more likely to      demographic survey, including questions about familiarity with statis-
have produced an observed sample of job growth numbers. The choice          tics and with the speciﬁc visualizations shown in the task. The HIT
between trends requires the participant to consider how variance due        carried a reward of $8 ($29.32 per hour on average).
to sampling error impacts samples of hypothetical jobs numbers. The
participant must visually extract the trend in a hypothetical sample        4.1.2 Measures and Hypotheses
of jobs numbers through either ensemble processing or shape percep-
tion. Then, considering the central tendency and variance of the two        Our dependent measures are parameter estimates derived from psy-
possible trends based on uncertainty visualizations, participants make      chometric functions (PFs, Fig. 5) and a related approach to modeling
inferences about the likelihood of a given sample under each trend.         conﬁdence data. These are inferential models of perceptual decision-
Thus, our task entails reasoning spanning all of our distinctions except    making based on signal detection theory (SDT, Fig. 2).
for the direct reading of individually encoded values.
                                                                               Psychometric Functions (PFs): For each participant’s 2AFC re-
   The task we selected is representative not only of how uncertainty       sponses under each visualization condition, we ﬁt a PF [42] estimating
visualization is used in the news but of tasks that are implicated in sta-  two parameters: (1) the JND, which is the level of evidence at which
tistical literacy. By asking participants to make inferences from sam-      the participant is expected to perform with mean accuracy on the task;
ples of noisy data, our task engages core statistical competencies. In      and (2) the spread of the PF, which describes the noise in the partic-
order to understand applications of statistics in science, people must      ipant’s perception of evidence in the task (Fig. 5). We predicted that
recognize that samples may not always resemble the model or pop-            when uncertainty due to sampling error was visualized using HOPs, as
ulation from which they are produced [21, 23]. In our task and in           compared to error bars, subjects would have smaller estimated JNDs
public-facing presentations of statistics (e.g., election models), there    on average, indicating that observers require less evidence to distin-
are components of variance in sampling which are accounted for by           guish the trend underlying a sample from noisy data. We also pre-
underlying trends (signal) and components of variance which are due         dicted that users would have smaller estimated PF spreads, indicating
to sampling error and other random processes (noise). The ability to        that they ﬁnd stimuli ambiguous across a narrower range of evidence.
recognize and parse these sources of variance is implicated in our task
and is important to the comprehension of statistics [21, 23].                  Conﬁdence Fitness: Existing approaches to conﬁdence analysis in
                                                                            uncertainty visualization evaluation tend to either assume that more
4 EXPERIMENT 1                                                              conﬁdence is better (e.g., [8]) or analyze the correlation between con-
                                                                            ﬁdence and accuracy over a set of judgments (e.g., [14]). However,
Experiment 1 mirrors the visualization design and data-interpretation
context of the NYT article “How not to be Misled by the Jobs Re-
port” [38]. We evaluate how well HOPs facilitate accurate percep-
tual decision-making compared to a more conventional encoding of
uncertainty— error bars. We choose error bars as the control visual-
ization for this task because (1) they are a common static encoding of
uncertainty and (2) they can be used to add uncertainty information to

<a id="p004-b003"></a>

<!-- p004-b003 -->
2https://www.nytimes.com/2014/05/02/upshot/how-not-to-be-misled-by-
the-jobs-report.html

<a id="p004-b004"></a>

<!-- p004-b004 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
896   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p005-b002"></a>

<!-- p005-b002 -->
Fig. 4. Example stimuli judged by participants in our task. Scan across    the participant can judge correctly, but which are not easy, reduces the
the ﬁgure to get a concrete sense of how our units of evidence translate   uncertainty in the ﬁtting process [57]. However, the researcher must
into the appearance of a stimulus. Units of evidence are the log ratio     not present too many trials, otherwise issues of participant attrition
of the probability that each stimulus was produced by the growth vs no     and fatigue arise. Adaptive sampling procedures are the best solution
growth trends, given shared variability due to sampling error. We take     to this problem. These algorithms sample stimuli at levels of evidence
the absolute value of the log likelihood ratio so that units of evidence   which are ambiguous but not uninformative based on the participant’s
have the same sign regardless of which trend produced the stimulus.        past performance. We used a three-down, one-up staircase (suggested
                                                                           in [22]) in which the level of evidence was incremented (i.e., made
both approaches may be inadequate to deal with the complexity of con-      easier) by 3 absolute log likelihood ratio units each time the partici-
ﬁdence as a construct; for example, research in judgment and decision-     pant guessed wrong, and the level of evidence was decremented (i.e.,
making describes how conﬁdence reporting is often noisy and may not        made harder) every third time the participant was correct. In order to
adhere to the laws of probability (i.e., [51]). To overcome these limita-  avoid autocorrelation in performance resulting from participants notic-
tions, we adapt an approach from psychophysics [56] which explicitly       ing the sampling procedure, we randomly interleaved 25 trials each
models the noise in an observer’s conﬁdence reporting process.             from two different staircases (suggested in [13]) as well as 10 gold
                                                                           standard trials at an absolute log likelihood ratio of 9 (very easy). The
   Conﬁdence ﬁtness can be interpreted as an estimate of the degree to     two staircases differed only in their decrementing step sizes of 2.22
which conﬁdence ratings are coherent with a probabilistic interpreta-      and 1.65 absolute log likelihood ratio units, respectively. Step sizes
tion. The model is based on SDT and assumes that conﬁdence ratings         were chosen based on pilot data and recommendations from simula-
from the ideal observer should reﬂect the accuracy of their judgments      tion studies on how to create staircases with stable convergence [22]
at the given level of evidence [56]. To estimate a ground truth for        and how to sample in order to minimize uncertainty in the parameter
conﬁdence, we simulated many trials for each observer based on their       estimates from PFs [57]. These staircases promoted meaningful PF
PF. We estimate the ideal conﬁdence of an observer as the accuracy of      ﬁts in a minimal number of trials.
these simulated noisy judgments at each level of evidence. Conﬁdence
ﬁtness is a latent parameter of the model ranging from 0 to 1 which es-       Uncertainty Visualizations: In our task, participants use different
timates the degree to which actual conﬁdence reporting is random or        uncertainty visualizations as a decision aid showing the no growth and
ideal. We had no strong a priori predictions about conﬁdence ﬁtness.       growth trends (Fig. 3, right side). HOPs were generated by repeat-
                                                                           edly sampling 12-month sets of jobs added to the economy from each
                                                                           underlying trend, plotting these numbers in bar charts, and animating
                                                                           transitions between frames. Animated transitions between bar values
                                                                           were 500 ms in duration with a 10 ms delay between each bar and a
                                                                           frame rate of 45 hz. Each sample was displayed for 1500 ms in be-
                                                                           tween the animated transitions. Animation parameters followed those
                                                                           used by the NYT. We used a cubic easing function for animated tran-
                                                                           sitions, which was consistent with the NYT visualization.

<a id="p005-b003"></a>

<!-- p005-b003 -->
4.1.3 Stimuli and Trial Generation                                         4.1.4 Participants

<a id="p005-b004"></a>

<!-- p005-b004 -->
Stimuli, Units of Evidence, and Task Difﬁculty: The PF ﬁtting process      We recruited 62 MTurk Masters workers, each located in the United
requires a single measure of stimulus intensity which approximates the     States and with a HIT approval greater than 95%, to participate in
difﬁculty of the judgment task for each stimulus. Stimulus intensity       the study. A power analysis on pilot data suggested our target sample
is used as a ground truth to determine whether or not judgments are        size should be 50 within-subjects comparisons of HOPs and error bars,
correct. In our task, the intensity measure should quantify the strength   where each participant completes a block of 60 trials for each visual-
of the evidence in favor of a growth or no growth interpretation of a      ization condition and the condition order is counterbalanced across
given sample of jobs numbers. We calculate the intensity based the         participants. To achieve this, we iteratively sampled small batches
probability of each possible trend having produced the sample of jobs      of participants (n < 10), alternating the starting visualization condi-
numbers. For any given stimulus (set of hypothetical job numbers),         tion, and applying a set of a priori exclusion criteria to the data col-
strength of evidence is the log likelihood ratio describing the relative   lected. This was procedure was repeated until we had 50 participants
likelihood that the stimulus was produced by the no growth or growth       in our sample after exclusions, and condition order was counterbal-
trend in the job market (Fig. 4). This produces a log-linear intensity     anced across participants. During the iterative sampling procedure
scale where positive values represent evidence in favor of no growth       (see Preregistration3), one participant was excluded due to exception-
(e.g., bottom row of Fig. 4), negative values represent evidence in favor  ally poor performance, and ﬁve participants were excluded from anal-
of growth (e.g., top row of Fig. 4), and zero is the point of maximum      ysis due to poorly converging psychometric function ﬁts. We acciden-
uncertainty. Because our measure of intensity should be consistent         tally collected six participants more than intended, so six participants
whether the evidence more strongly favors the growth or the no-growth      were chosen at random and excluded from analysis thereafter.
trend, we take the absolute value of this log likelihood ratio.
                                                                           4.1.5 Analysis Approach
   evidence =| log10(Pr(sample|noGrowth)/Pr(sample|growth)) |
                                                                           Psychometric Function Estimation: We used a maximum likelihood
Here, sample is a given set of job growth numbers, noGrowth is a trend     optimization algorithm to ﬁt a cumulative Gaussian distribution to
in which the jobs added each month are normally distributed about          model accuracy as a function of the level of evidence presented in
150k with a standard deviation (SD) of 95k, and growth is a trend          each stimulus (Fig. 5). Recall that evidence is the degree to which the
in which there is a linear increase of 15k jobs per month from 150k        data in a stimulus informs the forced choice between the two possible
in January to 350k in December, with a SD of 95k jobs each month           underlying trends of growth and no growth. The lower asymptote of
(Fig. 3, right side). For both trends, we matched the mean job growth      this cumulative Gaussian was set to a guess rate of 0.5 (Fig. 5, lower
for each month to the NYT article [38]. However, we differed from          left), which would be achieved in theory if the participant guessed on
the NYT article by using a SD of 95k jobs instead of 55k. We chose         each trial. The upper asymptote of the cumulative Gaussian was set
this SD to guarantee that there were many visually distinct stimuli to     to one minus some lapse rate (Fig. 5, upper right), the base rate of
sample for which the underlying trend was ambiguous.                       stimulus-independent errors due to lapses of attention. Following rec-
                                                                           ommendations from a simulation study on PF ﬁtting [65], we estimate
   Staircase Sampling Procedure: A major challenge in obtaining
valid PF ﬁts is making sure that the observer completes enough trials          3https://osf.io/975us/register/5771ca429ad5a1020de2872e
at stimulus intensities which are ambiguous. Choosing stimuli which

<a id="p005-b005"></a>

<!-- p005-b005 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
KALE ET AL.: HYPOTHETICAL OUTCOME PLOTS HELP UNTRAINED OBSERVERS JUDGE TRENDS IN AMBIGUOUS DATA897

<a id="p006-b002"></a>

<!-- p006-b002 -->
Fig. 5. An illustration of the psychometric function with relevant param-  We found no reliable differences in PF spread estimates between vi-
eters.                                                                     sualization conditions (Fig. 6, middle). However, PF spread estimates
                                                                           were lower among participants who started in the HOPs condition (Est
lapse rate as a constrained free parameter between 0 and 0.06 in or-       = -1.00; 95% CI: -1.91 to -0.09; t = -2.12; p = 0.04) compared to par-
der to reduce bias in other parameter estimates. The level of evidence     ticipants who started with error bars. Recall that narrower PF spreads
corresponding to the mean of the ﬁtted cumulative Gaussian is the          indicate less noise in the perception of evidence. We speculate that
JND (Fig. 5, lower right). The standard deviation of the cumulative        participants may have developed mental representations for the the two
Gaussian is the spread parameter of the PF (Fig. 5, middle right). Per     possible growth trends during the ﬁrst block of trials and relied on the
SDT (Fig. 2), the spread parameter represents noise in perception of       uncertainty visualizations less in later trials. There was also an inter-
the level of evidence, where PFs with greater spreads indicate that the    action between visualization condition and starting condition (Est =
trend in the jobs report is ambiguous across a larger range of evidence.   1.46; 95% CI: 0.34 to 2.58; t = 2.54; p = 0.01), indicating a learning or
                                                                           practice effect. Regardless of the visualization condition under which
   Conﬁdence Fitness Estimation: We used maximum likelihood es-            data was collected, PF spread estimates tended to be larger in the ﬁrst
timation to ﬁnd an optimal value of conﬁdence ﬁtness for each PF.          block of trials than in the second block. We speculate that participants
This algorithm was transcribed from Sanders et al. [56]. We provide a      became more sensitive to evidence in the task with practice.
detailed description of the conﬁdence ﬁtness algorithm and our imple-
mentation in Supplemental Materials.                                          Although we intentionally avoided the use of practice trials or feed-
                                                                           back in order to test the behavior of untrained observers, it seems
   Statistical Inference: We used mixed-effects linear models in lme4      that practice or learning introduced differences across blocks which
for R to estimate each response variable (i.e., JND, PF spread, and        were not necessarily related to visualization condition. While the ef-
conﬁdence ﬁtness) as a function of ﬁxed effects of visualization con-      fect of starting condition on users’ sensitivity to evidence could mean
dition and condition order and a random intercept effect of participant.   that HOPs facilitate superior learning about sampling error, this effect
Further, we believed that an interaction between visualization condi-      could also be explained as an artifact of testing visualizations within-
tion and condition order would explain variance in parameter estimates     subjects and keeping the task consistent across blocks. The ambigu-
due to practice or learning. Following the procedure in our preregis-      ity of this result points to considerations about experimental design
tered analysis plan4, for each measure we used ANOVA to compare            in visualization evaluation. If the goal of the experiment is to mea-
model residuals with and without the interaction between visualization     sure learning, a longitudinal experiment which employs practice trials
condition and condition order, and we chose the most parsimonious          to control for practice effects is ideal. In studies like ours where the
mixed-effects model which still minimized the variance of residuals.       goal is to measure visualization effectiveness, future experiments in
We provide analysis scripts and data in a project repository5.             this paradigm should employ a between-subjects design, as we do in
                                                                           experiment 2, in order to mitigate ambiguity about which visualization
4.2 Results and Discussion                                                 condition is informing a user’s mental representation of the task.

<a id="p006-b003"></a>

<!-- p006-b003 -->
4.2.1 Just-Noticeable Differences (JNDs)                                   4.2.3 Conﬁdence Fitness

<a id="p006-b004"></a>

<!-- p006-b004 -->
We modeled ﬁxed effects for visualization condition and condition or-      We modeled ﬁxed effects of visualization and condition order and a
der and a random intercept term to account for individual differences,     random intercept for individual differences. We did not model the
as described above. We did not include the interaction between visual-     interaction of visualization and starting condition. Although conﬁ-
ization and starting condition in our model of JNDs because including      dence ﬁtness within individuals was seldom consistent across blocks
the interaction did not reduce residual variance.                          (see Supplemental Materials), we found no reliable effect of visualiza-
                                                                           tion or condition order on conﬁdence ﬁtness (Fig. 6, right).
   We found that JNDs were lower in the HOPs condition (Fig. 6, left)
than in the error bars condition (Est = -0.68; 95% CI: -1.19 to -0.14; t      Since the results of the conﬁdence ﬁtness analysis were inconclu-
= -2.49; p = 0.02). The second column of Figure 4 illustrates an effect    sive and difﬁcult to interpret, we conducted a more conventional ex-
of roughly this size. This effect suggested that on average when par-      ploratory analysis on conﬁdence reporting. We used a mixed-effects
ticipants used HOPs rather than error bars they required less evidence     linear model on trial-level data to estimate reported conﬁdence based
about the underlying trend in a noisy time series to achieve mean ac-      on ﬁxed effects of visualization, starting condition, and their interac-
curacy (around 75%). Put differently, participants could successfully      tion as well as ﬁxed effects of the level of evidence conveyed in each
discriminate the underlying trend in the job market for more ambigu-       stimulus, whether or not a participant’s answer was correct, and their
ous stimuli when using HOPs as a decision aid.                             interaction. We also included a random intercept effect of participant.

<a id="p006-b005"></a>

<!-- p006-b005 -->
4.2.2 Psychometric Function Spreads                                           This model (Fig. 7) showed a small effect of visualization condi-
                                                                           tion (Est = 1.62; 95% CI: 0.80 to 2.43; t = 3.90; p < 0.001) such that
We modeled visualization condition, condition order, and their interac-    users report slightly higher conﬁdence on average when using HOPs.
tion as ﬁxed effects and a random intercept for individual differences.    There was also an interaction between visualization and condition or-
                                                                           der (Est = -1.33; 95% CI: -2.48 to -0.18; t = -2.28; p = 0.02). Simple
    4https://osf.io/975us/register/5771ca429ad5a1020de2872e                effects showed that users were more conﬁdent on average when they
    5https://github.com/kalealex/jobs-report-hops                          used HOPs in the second block than in any other combination of visu-
                                                                           alization or block order. More than practice or learning, visualization
                                                                           condition seemed to play a role in conﬁdence reporting, although these
                                                                           effects are of doubtful practical signiﬁcance. Looking at trial-level
                                                                           predictors, we found that users were slightly more conﬁdent on aver-
                                                                           age when they answered correctly (Est = 1.93; 95% CI: 0.33 to 3.52;
                                                                           t = 2.37; p = 0.02). We also found an interaction between correctness
                                                                           and the level of evidence presented in a stimulus (Est = 1.73; 95%
                                                                           CI: 1.36 to 2.09; t = 9.25; p < 0.001). Conﬁdence increased with in-
                                                                           creasing evidence for trials where the user was correct, but conﬁdence
                                                                           decreased with increasing evidence for trials where the user was in-
                                                                           correct. Sanders et al. [56] found that this interaction was predicted
                                                                           by the estimates of expected conﬁdence produced by their conﬁdence
                                                                           modeling. However, we failed to replicate this ﬁnding. The expected
                                                                           conﬁdence ratings produced by our model of conﬁdence ﬁtness failed
                                                                           to predict reported conﬁdence very well (see Supplemental Materials).

<a id="p006-b006"></a>

<!-- p006-b006 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
898   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p007-b002"></a>

<!-- p007-b002 -->
Fig. 6. Estimated regression coefﬁcients for mixed-effects linear models of each psychophysical response variable in Experiment 1 (intercept
coefﬁcient omitted for space). Dots represent estimated effects, and lines represent 95% CIs.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Fig. 7. Estimated regression coefﬁcients for our exploratory mixed-        processing. The regular HOPs condition displayed each sample for
effects linear model of conﬁdence reports in Experiment 1 (intercept       400 ms, matching the presentation rate chosen by Hullman et al. [36].
coefﬁcient omitted for space). Dots represent estimated effects, and       Recall that HOPs in experiment 1 displayed each frame for 1500 ms,
lines represent 95% CIs.                                                   following the visualization design of the NYT. In contrast, the faster
                                                                           frame rate of the regular HOPs condition in experiment 2 reﬂects our
5 EXPERIMENT 2                                                             a priori estimate of optimal animation parameters.

<a id="p007-b004"></a>

<!-- p007-b004 -->
In experiment 1 we ﬁnd that participants are more sensitive to the trend      The static visualization condition in our second experiment was a
underlying samples from a noisy time series when using HOPs rather         line ensemble (Fig. 1, middle right). The line ensemble visualizations
than error bars for a decision aid. However, in light of prior work        displayed the same samples as HOPs using the same line encoding,
demonstrating that people struggle to interpret error bars [6, 14, 31]     but lines were aggregated into one static view. We chose to use 50
and that bar encodings induce biased judgments of probability [50],        lines per ensemble with representative sampling from each month in
this result is not entirely surprising. How might these results differ if  order to maintain the perception of a discrete representation of uncer-
we compare HOPs to a more effective static visualization than error        tainty. We did not match the lines per ensemble to the lines shown
bars and remove the inﬂuence of the within-the-bar bias from our vi-       across all frames of the HOPs because we cannot know which lines
sual encodings? Also, the differences between HOPs and error bars in-      users attended to in the HOPs condition. By comparing HOPs to line
ferred from the results of experiment 1 conﬂate the effect of animated     ensembles we investigate the impact of animating vs aggregating dis-
vs static encodings with the effect of discrete sampling vs summary        crete sampling-oriented representations of uncertainty.
statistical representations of probability. In experiment 2, our primary
aim is to use the evaluation framework we developed to isolate the         5.1.2 Experimental Design
effect of animated vs static encodings of uncertainty. Thus, we use
a similar study design to compare HOPs composed of lines (instead          We tested visualization conditions between-subjects, whereas visual-
of bars) to static line ensembles (Fig. 1, middle right). We choose        ization condition was a within-subjects comparison in Experiment 1.
line ensembles as our control condition because they use a frequency       We changed to a between-subjects comparison in order to avoid ambi-
representation of uncertainty which is superior to error bars, and they    guity about which visualization condition was informing participants’
aggregate the discrete samples shown in HOPs into one static view.         mental representation of the two possible underlying trends. Just like
                                                                           the ﬁrst experiment, each participant completed two blocks of 60 trials
5.1 Methods                                                                under the same sampling procedure as before. However, in Experi-
                                                                           ment 2 both blocks of trials were completed under one visualization
With the exception of the following changes, the methods used in our       condition. Thus, we sampled twice the number of trials per PF ﬁt in
second experiment were identical to the methods used in the ﬁrst.          the second experiment as we did in the ﬁrst. We chose to sample 120
                                                                           trials per PF in order to improve the quality of our JND and PF spread
5.1.1 Uncertainty Visualizations                                           estimates and reduce the role of sampling error in our results.

<a id="p007-b005"></a>

<!-- p007-b005 -->
We tested three uncertainty visualization conditions in our second ex-     5.1.3 Analysis Approach
periment. Two of these were HOPs with lines instead of bars (Fig. 1,
right). We test two HOPs conditions to examine whether the beneﬁts         We used the same maximum likelihood estimation procedures as in
of HOPs persist at very high frame rates where the participant cannot      Experiment 1. For statistical inferences on JNDs, PF spreads, and con-
cognize individual samples. The fast HOPs condition displayed each         ﬁdence ﬁtness, we used a linear model with visualization condition as
sample for only 100 ms in order to test the limits of visual ensemble      a predictor. For Experiment 2, we preregistered6 a secondary analysis
                                                                           of conﬁdence reporting on each trial, similar to the exploratory anal-
                                                                           ysis in our ﬁrst experiment. We used a mixed-effects linear model of
                                                                           reported conﬁdence with ﬁxed effects of visualization condition, level
                                                                           of evidence in the stimulus, whether or not the participant answered
                                                                           correctly, and the interaction between evidence and correctness. We
                                                                           also included a random effect for individual differences.

<a id="p007-b006"></a>

<!-- p007-b006 -->
5.2 Results and Discussion

<a id="p007-b007"></a>

<!-- p007-b007 -->
5.2.1 Just-Noticeable Differences (JNDs)

<a id="p007-b008"></a>

<!-- p007-b008 -->
We found that JNDs were lower in the regular HOPs condition (Fig. 8,
                                                                           left) than in the line ensembles condition (Est = -1.22; 95% CI: -2.18
                                                                           to -0.26; t = -2.52; p = 0.01). This suggested that animating hypotheti-
                                                                           cal outcomes across frames instead of aggregating them into one static
                                                                           view facilitated correct judgments of the underlying trend in samples

<a id="p007-b009"></a>

<!-- p007-b009 -->
6https://osf.io/gw4cj/register/5771ca429ad5a1020de2872e

<a id="p007-b010"></a>

<!-- p007-b010 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
KALE ET AL.: HYPOTHETICAL OUTCOME PLOTS HELP UNTRAINED OBSERVERS JUDGE TRENDS IN AMBIGUOUS DATA899

<a id="p008-b002"></a>

<!-- p008-b002 -->
Fig. 8. Estimated regression coefﬁcients for mixed-effects linear models of each psychophysical response variable in Experiment 2 (intercept
coefﬁcient omitted for space). Dots represent estimated effects, and lines represent 95% CIs.

<a id="p008-b003"></a>

<!-- p008-b003 -->
Fig. 9. Estimated regression coefﬁcients for our mixed-effects linear        may have occurred because line ensembles establish a higher baseline
model of conﬁdence reports in Experiment 2 (intercept coefﬁcient omit-       for conﬁdence than error bars, but it could also be noise.
ted for space). Dots represent estimated effects, and lines represent
95% CIs.                                                                        Our ﬁndings regarding trial-level predictors were consistent with
                                                                             those of the ﬁrst experiment. We found that participants were more
conveying a lower level of evidence. JNDs were also lower for partici-       conﬁdent on trials where they were correct (Est = 1.96; 95% CI: 1.04
pants who used fast HOPs rather than line ensembles as a decision aid        to 2.88; t = 4.18; p < 0.001) and that there was an interaction between
(Est = -0.74; 95% CI: -1.69 to 0.22; t = -1.52; p = 0.13). However, this     correctness and the level of evidence presented (Est = 1.34; 95% CI:
effect was small and unreliable. When the frame rate of HOPs was             1.15 to 1.53; t = 13.77; p < 0.001). We also found a minuscule ef-
faster, gains in performance were attenuated. Most individual JND es-        fect of the level of evidence in a stimulus on conﬁdence (Est = 0.19;
timates were in approximately the same range regardless of visualiza-        95% CI: 0.01 to 0.37; t = 2.04; p = 0.04). Similar to our ﬁrst experi-
tion condition. The effects we found were largely driven by a subset         ment, our raw conﬁdence data followed the predictions of Sanders et
of individuals, mostly in the line ensembles condition, who showed           al. [56], who created the conﬁdence ﬁtness algorithm. Their model
little sensitivity on the task (JNDs > 9 absolute log likelihood units).     predicted that the relationship between conﬁdence reporting and the
It seems that animating hypothetical outcomes at a particular frame          level of evidence presented in a stimulus is modulated by correctness
rate leads to more consistent levels of sensitivity across observers in      of participant responses. However, our implementation did not pro-
judging samples from a noisy time series.                                    duce this predictive behavior (see Supplemental Materials).

<a id="p008-b004"></a>

<!-- p008-b004 -->
5.2.2 Psychometric Function Spreads                                          6 DISCUSSION AND FUTURE WORK

<a id="p008-b005"></a>

<!-- p008-b005 -->
In line with the results from our ﬁrst experiment, we found that visu-       6.1 Findings and Interpretation
alization condition did not seem to impact PF spreads. On average,
spread estimates were not reliably different for participants in the reg-    In experiment 1, we ﬁnd that users are more sensitive to the underlying
ular HOPs, fast HOPs, and line ensemble conditions (Fig. 8, middle).         trend in samples from a noisy time series when using HOPs rather than
                                                                             error bars as a decision aid. This suggests that sampling-oriented pre-
5.2.3 Conﬁdence Fitness                                                      sentations of uncertainty lead to better comprehension of uncertainty
                                                                             for the purpose of perceptual decision-making than summary statisti-
Conﬁdence ﬁtness was not reliably different across visualization con-        cal representations of uncertainty. This ﬁnding is consistent with the
ditions (Fig. 9, right). We speculate that animation of hypothetical         literature on frequency presentations of probability [30, 24, 25, 32],
outcomes, compared to a static depiction of the same outcomes, may           sampling-oriented uncertainty visualizations [18, 36, 35, 40, 47], and
have little distorting effect on the efﬁcacy of conﬁdence monitoring.        the ensemble processing abilities of the human visual system [3, 4, 29,
                                                                             33, 44]. Our ﬁrst experiment extends this line of inquiry by (1) apply-
   We ran a mixed-effects linear model on conﬁdence reporting data           ing vision science methodology to uncertainty visualization evaluation
(Fig. 9) similar to the exploratory analysis in Experiment 1. On aver-       and (2) addressing the question of whether HOPs can improve sensi-
age participants reported lower conﬁdence in the fast HOPs condition         tivity to uncertainty information in the public domain.
than in the line ensembles condition (Est = -2.94; 95% CI: -5.70 to
-0.17; t = -2.07; p = 0.04). Participants in the regular HOPs condition         In our second experiment, we isolate the effect of animation on user
also reported lower conﬁdence on average (Est = -2.34; 95% CI: -5.09         perceptions of probability. We compare HOPs, at two different frame
to 0.44; t = -1.64; p = 0.10), although this effect was not reliable. These  rates, showing hypothetical sets of 12 outcomes as lines to static line
results were in contrast with those of Experiment 1, in which partici-       ensembles, which show the same samples using the same line encod-
pants reported slightly higher conﬁdence on average when using HOPs          ing but aggregated into one static display. We ﬁnd that participants in
rather than error bars as a decision aid. This apparent reversal of effect   the regular HOPs condition (400 ms per sample) are more consistently
                                                                             sensitive to the underlying trend in samples from a noisy time series
                                                                             than participants in the line ensembles condition. However, this effect
                                                                             is attenuated for fast HOPs (100 ms per sample). Perhaps, the ability of
                                                                             the visual system to automatically process ensembles breaks down be-
                                                                             yond a certain frequency. Future work in information visualization and
                                                                             vision science should systematically test ensemble processing abilities
                                                                             across a more granular set of frame rates to try to pinpoint the limita-
                                                                             tions of the visual system in processing this kind of display.

<a id="p008-b006"></a>

<!-- p008-b006 -->
Our analyses of conﬁdence ﬁtness in both experiments suggest that
                                                                             the efﬁcacy of participants’ conﬁdence monitoring was not systemat-
                                                                             ically impacted by visualization conditions. Conﬁdence ﬁtness is a
                                                                             unitless latent parameter of a model describing the degree to which re-
                                                                             ported conﬁdence matches predictions from a Monte Carlo simulation
                                                                             based on signal detection theory. As such, it is difﬁcult to interpret the
                                                                             practical signiﬁcance of these null results.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
900   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p009-b002"></a>

<!-- p009-b002 -->
6.2 Limitations                                                               allocate the necessary attention to integrate outcomes over time. Ad-
                                                                              ditionally, the designer should choose a frame rate for HOPs which is
6.2.1 Conﬁdence Fitness                                                       not so fast that the viewer cannot cognize individual observations and
                                                                              not so slow that the viewer becomes impatient. Interestingly, we and
Conﬁdence as a construct is difﬁcult to interpret. Conﬁdence ﬁtness           colleagues in our lab independently chose a similar frame rate to the
contextualizes conﬁdence reporting data in comparison to a theoreti-          one tested in prior work on HOPs [36], 400 ms per sample. Future
cal ground truth, quantifying the degree to which conﬁdence reporting         work should examine a range of possible parameters and empirically
ﬁts a particular statistical deﬁnition. In principle, this tells us whether   establish the optimal design for HOPs.
reported levels of conﬁdence are warranted based on the presented ev-
idence and the perceptual sensitivity of the user. However, we ﬁnd               Although communicating uncertainty is recommended in order to
that the algorithm does not consistently predict reported conﬁdence,          emphasize that outcomes may not always resemble their expected
and this suggests that there may be wrong assumptions in the model            value [21, 23], in some cases uncertainty visualizations may not be
(see Supplemental Materials). Future work should search for better-           well-matched to the intended task. If uncertainty is unlikely to aid in-
ﬁtting models to establish a ground truth for conﬁdence. Alternatively,       terpretation (e.g., when reading a point estimate), a direct encoding of
perhaps a normative account of conﬁdence, which assumes that con-             central tendency might be preferred. Prior work shows that HOPs are
ﬁdence means the same thing to participants and researchers, is not           inferior to point estimates with error bars or violin plots if the task is
appropriate considering the intersubjectivity of conﬁdence reporting.         to estimate central tendency of highly variable outcomes [36]. In some
                                                                              scenarios involving decision-making, communicating the uncertainty
6.2.2 Psychometric Functions                                                  in the process which produced the data might introduce confusion,
                                                                              anxiety, or indecision [46]. However, failing to show uncertainty may
A typical approach when using psychometric functions (PFs, Fig. 5) to         lead to a false sense of security in visualized outcomes [5, 58]. De-
model perceptual decision-making is to estimate JNDs and use statis-          signers should consider the needs and background of their audience in
tical inference to detect shifts in the sensitivity of participants’ percep-  order to determine how and whether or not to visualize uncertainty.
tions under different conditions, quantiﬁed as differences in JNDs. In
doing this, we ﬁt a richly descriptive model but throw out all informa-       7 CONCLUSION
tion other than a point estimate in the process of statistical inference.
                                                                              In our study, we demonstrate that animated sampling-oriented uncer-
   However, we can leverage other aspects of the PF for inference. We         tainty visualizations can support perceptual decision-making in a re-
did this by examining often ignored PF spreads, which represent noise         alistic context. Since our task requires users to integrate information
in the perception of evidence. Judging by the null effects of visual-         about the central tendency and variance of distributions and leverage
ization on PF spreads in this study, one might think they are an insen-       this information to make inferences about the likelihood of samples,
sitive measure of visualization effectiveness. However, the change in         performance on this task is a proxy for the kind of reasoning which
PF spreads over time within an individual measures of how quickly             is necessary to understand the use of statistics in science [21, 23].
people learn a task on a given interface. Since our experiments were          The degree to which different uncertainty visualizations support per-
not designed to measure such a learning effect, this remains a promis-        formance on this task should be considered an indication of their efﬁ-
ing direction for future work. We also demonstrated how estimates             cacy for facilitating nuanced statistical reasoning. Whether or not the
of the PF spread can be leveraged, along with signal detection theory         gains in performance associated with HOPs on this task can translate
(Fig. 2), to bootstrap estimates of expected conﬁdence reporting [56].        into long-term improvements in statistical literacy is an open question.
                                                                              Future research should examine, in a longitudinal study, whether inci-
   The core problem with the traditional use of JNDs is that PF ﬁtting        dental exposure to various visual representations of uncertainty can fa-
and statistical inference are relegated to separate computational mod-        cilitate learning of statistical reasoning. If it turns out that the beneﬁts
els. In future work, we intend to rethink perceptual modeling using           of HOPs for complex tasks like ours extend to lasting improvements
PFs and incorporate the entire procedure into a hierarchical Bayesian         in statistical reasoning, this would suggest that the incorporation of
modeling approach [49].                                                       certain uncertainty visualizations into informal contexts like the news
                                                                              promotes a more statistically literate society.
6.3 Design Guidelines
                                                                              8 ACKNOWLEDGEMENTS
Our ﬁndings imply that uncertainty visualizations in public-facing
venues such as the news have a measurable impact on perceptions of            The roles of the ﬁrst and second authors were approximately equal.
uncertainty. Designers of uncertainty visualizations for public audi-         Alex Kale contributed domain knowledge about psychophysics and
ences have a responsibility to use uncertainty representations which          experimental design and was responsible for implementing the data
promote accurate perceptions of probability.                                  analyses. Francis Nguyen contributed domain knowledge about sys-
                                                                              tem development and graphical design and was responsible for im-
   HOPs and other sampling-oriented displays like line ensembles are          plementing the experimental interface. Jessica Hullman and Matthew
particularly helpful when understanding the process that produced data        Kay advised the project, contributing expertise in statistical inference
is critical. In such cases, summary statistical encodings like error bars     and uncertainty visualization. Alex wrote the paper with iterative feed-
conceal important information about variability behind opaque statis-         back from Jessica and editing help from other authors. Francis created
tical constructs like standard error [6, 14, 15, 31]. In contrast, showing    the ﬁgures for the paper with guidance from other authors. Alex and
discrete outcomes from the process which produced the data offers a           Jessica conducted the qualitative analysis of visualizations in the news.
more interpretable rendering of uncertainty [18, 24, 25, 32, 36, 35, 40],     Alex, Jessica, and Francis designed the experimental procedure. All
especially when viewers are unlikely to have statistical training.            authors selected visualization conditions to evaluate.

<a id="p009-b003"></a>

<!-- p009-b003 -->
The trade-off between static sampling-oriented visualizations and             We would like to thank Geoffrey Boynton, Steve Franconeri,
HOPs is mostly a question of how these techniques interact with the af-       Michael-Paul Schallmo, and the members of the Interactive Data Lab
fordances of the visual system. In the case of static sampling-oriented       for their feedback throughout the study.
visualizations, designers should consider whether displaying too many
outcomes in one view will disrupt the perception of discrete outcomes,        REFERENCES
resulting in a density encoding rather than the intended frequency en-
coding. Density encodings for uncertainty are interpreted less consis-         [1] G. Aisch, N. Cohn, A. Cox, J. Katz, A. Pearce, and K. Quealy. Live
tently than frequency encodings because they describe probability in                Presidential Forecast, 2016.
the abstract rather than showing users an experiential representation of
uncertainty [36, 35, 40]. Displaying too many outcomes in one view             [2] A. R. Albrecht and B. J. Scholl. Perceptually averaging in a continu-
also might lead to the problem of crowding, the inability of the visual             ous visual world extracting statistical summary representations over time.
system to generate accurate percepts of cluttered scenes [4]. In the                Psychological Science, 21(4):560–567, 2010.
case of HOPs, designers should consider whether the audience will

<a id="p009-b004"></a>

<!-- p009-b004 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
KALE ET AL.: HYPOTHETICAL OUTCOME PLOTS HELP UNTRAINED OBSERVERS JUDGE TRENDS IN AMBIGUOUS DATA901

<a id="p010-b002"></a>

<!-- p010-b002 -->
[3] G. Alvarez and A. Oliva. The representation of ensemble visual features             21(5):1157–1164, 2014.
      outside the focus of attention. Psychological Science, 19(4):392–398,        [32] U. Hoffrage and G. Gigerenzer. Using natural frequencies to improve
      2008.
                                                                                         diagnostic inferences. Academic medicine, 73(5):538–40, 1998.
 [4] G. A. Alvarez. Representing multiple objects as an ensemble enhances          [33] B. Hubert-Wallander and G. M. Boynton. Not all summary statistics are
      visual cognition. Trends in cognitive sciences, 15(3):122–131, 2011.
                                                                                         made equal: Evidence from extracting summaries across time. Journal
 [5] E. B. Andrade. Excessive conﬁdence in visually-based estimates. Or-                 of Vision, 15(2015):1–12, 2015.
      ganizational Behavior and Human Decision Processes, 116(2):252–261,          [34] J. Hullman, E. Adar, and P. Shah. Beneﬁtting infovis with visual dif-
      2011.                                                                              ﬁculties. Visualization and Computer Graphics, IEEE Transactions on,
                                                                                         17(12):2213–2222, 2011.
 [6] S. Belia, F. Fidler, J. Williams, and G. Cumming. Researchers misunder-       [35] J. Hullman, M. Kay, Y.-S. Kim, and S. Shrestha. Imagining replications:
      stand conﬁdence intervals and standard error bars. Psychological meth-             Graphical prediction & discrete visualizations improve recall estimation
      ods, 10(4):389, 2005.                                                              of effect uncertainty. IEEE Trans. Visualization & Comp. Graphics (Proc.
                                                                                         InfoVis), 2018.
 [7] A. R. Binder, E. D. Hillback, and D. Brossard. Conﬂict or caveats? effects    [36] J. Hullman, P. Resnick, and E. Adar. Hypothetical outcome plots outper-
      of media portrayals of scientiﬁc uncertainty on audience perceptions of            form error bars and violin plots for inferences about reliability of variable
      new technologies. Risk Analysis, 36(4):831–846, 2016.                              ordering. PloS one, 10(11), 2015.
                                                                                   [37] J. P. Ioannidis. Why most published research ﬁndings are false. PLoS
 [8] S. Blenkinsop, P. Fisher, L. Bastin, and J. Wood. Evaluating the percep-            Med, 2(8):e124, 2005.
      tion of uncertainty in alternative visualization strategies. Cartographica:  [38] N. Irwin and K. Quealy. How Not to Be Misled by the Jobs Report. The
      The International Journal for Geographic Information and Geovisualiza-             New York Times, May 2014.
      tion, 37(1):1–14, 2000.                                                      [39] S. L. Joslyn and J. E. LeClerc. Uncertainty forecasts improve weather-
                                                                                         related decisions and attenuate the effects of forecast error. Journal of
 [9] M. Bostock, S. Carter, A. Cox, J. Daniel, J. Katz, and K. Quealy. Who               Experimental Psychology: Applied, 18(1):126–140, 2012.
      Will Win The Senate? The New York Times, Apr. 2014.                          [40] M. Kay, T. Kola, J. Hullman, and S. Munson. When (ish) is my bus?
                                                                                         user-centered visualizations of uncertainty in everyday, mobile predictive
[10] Q. Bui and B. Casselman. What the tax bill would look like for 25,000               systems. In Proceedings of the 34th Annual ACM Conference on Human
      middle-class families. The New York Times, Nov. 2017.                              Factors in Computing Systems, CHI ’16, 2016.
                                                                                   [41] M. Kay, T. Kola, J. Hullman, and S. A. Munson. When (ish) is my bus?
[11] S. M. Casner and J. H. Larkin. Cognitive efﬁciency considerations for               user-centered visualizations of uncertainty in everyday, mobile predictive
      good graphic design. The Cognitive Science Society, (June):275–282,                systems. Proc. CHI 2016, 2016.
      1989.                                                                        [42] F. A. Kingdom and N. Prins. Psychophysics: A Practical Introduction.
                                                                                         Elsevier Ltd., ﬁrst edition edition, 2010.
[12] W. S. Cleveland, P. Diaconis, and R. McGill. Variables on Scatterplots        [43] J. H. Larkin and H. A. Simon. Why a diagram is (sometimes) worth ten
      Look More Highly Correlated When the Scales are Increased. Science,                thousand words. Cognitive science, 11(1):65–100, 1987.
      216(4550):1138–1141, 1982.                                                   [44] A. Y. Leib, A. Kosovicheva, and D. Whitney. Fast ensemble represen-
                                                                                         tations for abstract visual impressions. Nature Communications, 7:1–10,
[13] T. N. Cornsweet. The Staircase-Method in Psychophysics. The American                2016.
      Journal of Psychology, 75(3):485–491, 1962.                                  [45] S. Lin, J. Fortuna, C. Kulkarni, M. Stone, and J. Heer. Selecting
                                                                                         semantically-resonant colors for data visualization. Computer Graphics
[14] M. Correll and M. Gleicher. Error bars considered harmful: Exploring al-            Forum (Proc. EuroVis), 2013.
      ternate encodings for mean and error. Visualization and Computer Graph-      [46] R. Lipshitz and O. Strauss. Coping with Uncertainty: A Naturalistic
      ics, IEEE Transactions on, 20(12):2142–2151, Dec 2014.                             Decision-Making Analysis. Organizational Behavior and Human De-
                                                                                         cision Processes, 69(2):149–163, 1997.
[15] R. Cox. Representation construction, externalised cognition and individ-      [47] L. Liu, A. Boone, I. Ruginski, L. Padilla, M. Hegarty, S. H. Creem-
      ual differences. Learning and instruction, 9(4):343–363, 1999.                     Regehr, W. B. Thompson, C. Yuksel, and D. H. House. Uncertainty
                                                                                         Visualization by Representative Sampling from Prediction Ensembles.
[16] C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild. Visualiz-                IEEE Transactions on Visualization and Computer Graphics, 23(9):2165
      ing spatial data uncertainty using animation. Computers & Geosciences,             – 2178, 2016.
      23(4):387–395, 1997.                                                         [48] C. Lundström, P. Ljung, A. Persson, and A. Ynnerman. Uncertainty
                                                                                         visualization in medical volume rendering using probabilistic anima-
[17] B. J. Evans. Dynamic display of spatial data-reliability: Does it beneﬁt            tion. IEEE Transactions on Visualization and Computer Graphics,
      the map user? Computers & Geosciences, 23(4):409–422, 1997.                        13(6):1648–1655, 2007.
                                                                                   [49] R. McElreath. Statistical Rethinking: A Bayesian Course with Examples
[18] M. Fernandes, L. Walls, S. Munson, J. Hullman, and M. Kay. Uncertainty              in R and Stan. CRC Press, 2016.
      Displays Using Quantile Dotplots or CDFs Improve Transit Decision-           [50] G. E. Newman and B. J. Scholl. Bar graphs depicting averages are per-
      Making. In Conference on Human Factors in Computing Systems - CHI                  ceptually misinterpreted: The within-the-bar bias. Psychonomic bulletin
      ’18, 2018.                                                                         & review, 19(4):601–607, 2012.
                                                                                   [51] A. O’Hagan, C. E. Buck, A. Daneshkhah, J. R. Eiser, P. H. Garthwaite,
[19] S. Franconeri. personal communication.                                              D. J. Jenkinson, J. E. Oakley, and T. Rakow. Uncertain judgements: elic-
[20] S. G. Digital Color Imaging Handbook. CRC Press, 2002.                              iting experts’ probabilities. John Wiley & Sons, 2006.
[21] I. Gal. Adults’ Statistical Literacy: Meanings, Components, Responsibil-      [52] L. M. Padilla, G. Hansen, I. T. Ruginski, H. S. Kramer, W. B. Thompson,
                                                                                         and S. H. Creem-Regehr. The inﬂuence of different graphical displays on
      ities. International Statistical Review, 70(1):1–25, 2002.                         nonexpert decision making under uncertainty. Journal of Experimental
[22] M. A. García-Pérez. Forced-choice staircases with ﬁxed step sizes:                  Psychology: Applied, 21(1):37–46, 2015.
                                                                                   [53] L. M. Padilla, I. T. Ruginski, and S. H. Creem-Regehr. Effects of en-
      Asymptotic and small-sample properties. Vision Research, 38(12):1861–              semble and summary displays on interpretations of geospatial uncertainty
      1881, 1998.                                                                        data. Cognitive Research: Principles and Implications, 2(1):40, 2017.
[23] J. Garﬁeld. The challenge of developing statistical reasoning. Journal of     [54] K. Potter, P. Rosen, and C. R. Johnson. From quantiﬁcation to visual-
      Statistics Education, 10(3):58–69, 2002.                                           ization: A taxonomy of uncertainty visualization approaches. In A. M.
[24] G. Gigerenzer and U. Hoffrage. How to improve bayesian reasoning with-              Dienstfrey and R. F. Boisvert, editors, Uncertainty Quantiﬁcation in Sci-
      out instruction: frequency formats. Psychological review, 102(4):684,              entiﬁc Computing, pages 226–249. Springer Berlin Heidelberg, Berlin,
      1995.                                                                              Heidelberg, 2012.
[25] D. G. Goldstein and D. Rothschild. Lay understanding of probability           [55] K. Quealy and A. Cox. The ﬁrst g.o.p. debate: Who’s in, who’s out and
      distributions. Judgment and Decision Making, 9(1):1, 2014.
[26] M. F. Goodchild. Geographic information systems and science: today
      and tomorrow. Procedia Earth and Planetary Science, 1(1):1037–1043,
      2009.
[27] D. Green and J. Swets. Signal Detection Theory and Psychophysics. John
      Wiley and Sons, 1966.
[28] J. Haberman and D. Whitney. Seeing the mean: ensemble coding for sets
      of faces. Hum. Percept. Perform., 2009.
[29] L. Hasher and R. T. Zacks. Automatic processing of fundamental infor-
      mation: the case of frequency of occurrence. The American psychologist,
      39(12):1372–1388, 1984.
[30] R. Hertwig, G. Barron, E. U. Weber, and I. Erev. Decisions from experi-
      ence and the effect of rare events in risky choice. Psychological science,
      15(8):534–539, 2004.
[31] R. Hoekstra, R. D. Morey, J. N. Rouder, and E.-J. Wagenmakers. Robust
      misinterpretation of conﬁdence intervals. Psychonomic bulletin & review,

<a id="p010-b003"></a>

<!-- p010-b003 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
902   IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS,  VOL. 25,  NO. 1,  JANUARY 2019

<a id="p011-b002"></a>

<!-- p011-b002 -->
the role of chance. The New York Times, July 2015.
[56] J. I. Sanders, B. Hangya, and A. Kepecs. Signatures of a Statistical Com-

<a id="p011-b003"></a>

<!-- p011-b003 -->
putation in the Human Sense of Conﬁdence. Neuron, 90:499–506, 2016.
[57] Y. Shen and V. M. Richards. A maximum-likelihood procedure for esti-

<a id="p011-b004"></a>

<!-- p011-b004 -->
mating psychometric functions: Thresholds, slopes, and lapses of atten-
      tion. The Journal of the Acoustical Society of America, 132(2):957–967,
      2012.
[58] E. Soyer and R. M. Hogarth. The illusion of predictability: How re-
      gression statistics mislead experts. International Journal of Forecasting,
      28(3):712–714, 2012.
[59] D. A. Szaﬁr. Modeling Color Difference for Visualization Design. IEEE
      Transactions on Visualization and Computer Graphics, 24(1):392–401,
      2017.
[60] B. N. Taylor and C. E. Kuyatt. Guidelines for evaluating and expressing
      the uncertainty of NIST measurement results. Technical report, 1994.
[61] E. Tufte. The Visual Display of Quantitative Information. Graphics Press,
      Cheshire, Conn., 1983.
[62] A. Tversky and D. Kahneman. Belief in the law of small numbers. Psy-
      chological bulletin, 76(2):105, 1971.
[63] A. Tversky and D. Kahneman. Judgment under uncertainty: Heuristics
      and biases. In Utility, probability, and human decision making, pages
      141–162. Springer, 1975.
[64] B. Tversky, J. B. Morrison, and M. Betrancourt. Animation: can it facili-
      tate? Int. J. Human-Computer Studies, 57:247–262, 2002.
[65] F. A. Wichmann and N. J. Hill. The psychometric function : I . Fitting ,
      sampling , and goodness of ﬁt. 63(8):1293–1313, 2001.
[66] J. Zhang and D. A. Norman. Representations in distributed cognitive
      tasks. Cognitive Science, 18(1):87–122.

<a id="p011-b005"></a>

<!-- p011-b005 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on October 26,2026 at 13:40:08 UTC from IEEE Xplore. Restrictions apply.
