---
id: "schneider2022effective"
title: "schneider2022effective"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/schneider2022effective.pdf"
source_sha256: "c3a7d2405ae12b0936fd1ddddb6fb93cdb5c5ffee850bef365c9a515de95c9da"
extraction_format: 1
---

# schneider2022effective — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022
https://doi.org/10.5194/nhess-22-1499-2022
© Author(s) 2022. This work is distributed under
the Creative Commons Attribution 4.0 License.

<a id="p001-b002"></a>

<!-- p001-b002 -->
Effective uncertainty visualization for aftershock forecast maps

<a id="p001-b003"></a>

<!-- p001-b003 -->
Max Schneider1,2, Michelle McDowell3,4, Peter Guttorp1,5, E. Ashley Steel1, and Nadine Fleischhut6,7
1Department of Statistics, University of Washington, Seattle, Washington, United States of America
2German Research Centre for Geosciences, Potsdam, Germany
3Harding Center for Risk Literacy, Faculty of Health Sciences, University of Potsdam, Germany
4Max Planck Institute for Human Development, Berlin, Germany
5Norwegian Computing Center, Oslo, Norway
6Center for Adaptive Rationality, Max Planck Institute for Human Development, Berlin, Germany
7Hans Ertel Centre for Weather Research, Offenbach, Germany

<a id="p001-b004"></a>

<!-- p001-b004 -->
Correspondence: Max Schneider (maxs15@uw.edu)

<a id="p001-b005"></a>

<!-- p001-b005 -->
Received: 7 August 2021 – Discussion started: 3 September 2021
Revised: 17 February 2022 – Accepted: 9 March 2022 – Published: 27 April 2022

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract. Earthquake models can produce aftershock fore-         tainty is high enough to imply potential risk (surprises). All
casts, which have recently been released to lay audiences.       visualizations performed equally well in the goal of commu-
While visualization literature suggests that displaying fore-    nicating sure bet situations. But the visualization with lower
cast uncertainty can improve how forecast maps are used,         and upper bounds was substantially better than the other de-
research on uncertainty visualization is missing from earth-     signs at communicating surprises. These results have impli-
quake science. We designed a pre-registered online exper-        cations for the visual communication of forecast uncertainty
iment to test the effectiveness of three visualization tech-     both within and beyond earthquake science.
niques for displaying aftershock forecast maps and their un-
certainty. These maps showed the forecasted number of after-     1 Introduction
shocks at each location for a week following a hypothetical
mainshock, along with the uncertainty around each location’s     Clear communication of uncertainty in forecasts of natu-
forecast. Three different uncertainty visualizations were pro-   ral hazards can save lives; likewise, when uncertainty is
duced: (1) forecast and uncertainty maps adjacent to one an-     not communicated, consequences can be disastrous. On
other; (2) the forecast map depicted in a color scheme, with     6 April 2009, a magnitude 6.3 earthquake struck L’Aquila,
the uncertainty shown by the transparency of the color; and      Italy, and killed 309 people. The week prior, a senior of-
(3) two maps that showed the lower and upper bounds of the       ﬁcial from Italy’s Civil Protection Department had urged
forecast distribution at each location. We compared the three    calm, mischaracterizing the potential for damaging after-
uncertainty visualizations using tasks that were speciﬁcally     shocks triggered by recent earthquakes near L’Aquila. He
designed to address broadly applicable and user-generated        was later sentenced to 6 years in prison, along with six lead-
communication goals. We compared task responses between          ing seismologists1, with the court concluding that they pro-
participants using uncertainty visualizations and using the      vided “inexact, incomplete and contradictory information”
forecast map shown without its uncertainty (the current prac-    to the public – in particular, failing to account for the un-
tice). Participants completed two map-reading tasks that tar-    certainty in their seismic forecast (Imperiale and Vanclay,
geted several dimensions of the readability of uncertainty       2019).
visualizations. Participants then performed a Comparative
Judgment task, which demonstrated whether a visualization            1This ruling was later overturned for the seismologists but not
was successful in reaching two key communication goals:          for the civil protection ofﬁcial.
indicating where many aftershocks and no aftershocks are
likely (sure bets) and where the forecast is low but the uncer-

<a id="p001-b007"></a>

<!-- p001-b007 -->
Published by Copernicus Publications on behalf of the European Geosciences Union.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
1500  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p002-b002"></a>

<!-- p002-b002 -->
1.1 Aftershock forecasts and their uncertainty                   L’Aquila earthquake and the magnitude 7.8 earthquake in
                                                                 2016 in Kaiko¯ura, New Zealand. Aftershock forecast mod-
When a large earthquake occurs, more seismic activity is         els will be better calibrated in areas with frequent aftershock
likely. Aftershocks are earthquakes triggered by an earlier      sequences than where aftershock activity is sparse (Harte,
earthquake (the mainshock) that can put people at additional     2018), meaning that forecast uncertainty also varies over
risk of harm, for example, by destroying buildings already       space. But the uncertainty of the forecast distribution is usu-
destabilized by the mainshock (Hough and Jones, 1997). Af-       ally not communicated in aftershock forecast maps. For ex-
tershocks can have a magnitude even larger than their main-      ample, the map in Fig. 1a shows the expected number but
shock and can also trigger their own sequences. The spatial      not its spread; the probability map in Fig. 1b does not make
rate of earthquakes (the number of earthquakes per unit area)    uncertainty explicit. Speciﬁcally, the green zone in the center
during an aftershock sequence thus follows a highly skewed       of the map, representing >30 % probability of a damaging
distribution (Saichev and Sornette, 2007), where many more       aftershock, could be due to either a low forecast with high
earthquakes may occur if aftershocks trigger their own se-       uncertainty or a higher forecast with low uncertainty.
quences of additional aftershocks. The scientiﬁc study of af-
tershock sequences has resulted in sophisticated statistical        As evident in the response to the L’Aquila earthquake,
models (e.g., Ogata, 1998) that can probabilistically describe   omitting uncertainty from forecasts can affect people’s per-
the expected numbers, locations, times and magnitudes of af-     ceptions and responses to the associated risks. When uncer-
tershocks following a mainshock. These models can provide        tainty is not displayed, users tend to form their own under-
a distribution for the number of aftershocks at each location    standing of where uncertainty is higher or lower, which may
in a region.                                                     not coincide with its actual patterns (Ash et al., 2014; Mul-
                                                                 der et al., 2017). Aftershock forecasts that do not communi-
   Forecasts built from these models are highly sought after     cate uncertainty may therefore result in users misunderstand-
by diverse user groups, such as emergency managers and the       ing the forecast (Fleischhut et al., 2020; Spiegelhalter et al.,
media (Gomberg and Jakobitz, 2013), in order to inform de-       2011); for example, in previous studies in the weather do-
cisions about disaster declarations and crisis information de-   main, users incorrectly expected wind and snow to be lower
livery (Becker et al., 2020; McBride et al., 2020). Recently,    than forecasted when these had high forecasts but not when
several national scientiﬁc agencies, including New Zealand’s     the forecast was low (Joslyn and Savelli, 2010). Misinterpret-
GNS Science (Institute of Geological and Nuclear Sciences        ing a forecast could become particularly problematic when,
Limited; Becker et al., 2020) and the United States Geolog-      due to the skewed distributions of aftershock rates, high un-
ical Survey (Michael et al., 2020), also began releasing af-     certainty means there is a greater chance that many more af-
tershock forecasts to the public. In these public communica-     tershocks will occur than forecasted; see Fig. S1 in the Sup-
tions, the forecast distribution has been represented in tables  plement for example distributions that illustrate this point.
of either (1) the expected number of earthquakes above some
magnitude for a ﬁxed time period (e.g., 1 d or 1 week) after        While studies across multiple domains have found that dis-
the mainshock or (2) the probability of an event above some      playing uncertainty when communicating forecasts can im-
magnitude occurring within a time period.                        prove responses related to judgment and decision-making
                                                                 (Kinkeldey et al., 2017; Joslyn and LeClerc, 2012; Nadav-
   While state-of-the-art models can forecast aftershocks        Greenberg and Joslyn, 2009), there is a paucity of literature
with some degree of accuracy (Schorlemmer et al., 2018),         on uncertainty visualization for spatial aftershock forecasts
these forecasts also have substantial uncertainty. Aftershock    or other seismic communications (Pang, 2008). Thus, de-
models are built on datasets of observed earthquakes in a        spite recommendations to incorporate uncertainty into com-
given seismic region; however, aftershock sequences can          munications from earthquake models (Bostrom et al., 2008),
vary substantially even within a region, contributing to a       there are currently no guidelines on how to do so or on
large spread in the forecasted number of aftershocks follow-     what visualization techniques could help users to understand
ing any mainshock. Forecast uncertainty can be communi-          and incorporate uncertainty to inform their judgments (Doyle
cated by directly giving this spread for the forecasted num-     et al., 2019). The purpose of the present study is to develop
ber of aftershocks. It can also be communicated implicitly by    and evaluate different approaches to visualizing uncertainty
giving the probability that an aftershock above some magni-      in the distribution of spatial aftershock forecasts. These ap-
tude may occur, where a very high or low probability can im-     proaches may also be useful for other natural hazards whose
ply lower uncertainty and a middle probability (e.g., 50 %)      forecasts follow a similarly skewed distribution.
can imply higher uncertainty. Uncertainty has already been
communicated for tabular forecasts by providing these prob-      1.2 Visualizing uncertainty for natural hazards
abilities and ranges of the expected number of aftershocks
across the entire forecast region (e.g., Becker et al., 2020).   Aftershock forecasts maps can show how many aftershocks
                                                                 are expected for some time period at different locations
   Aftershock activity varies over space (Zhuang, 2011), and     throughout a region (e.g., Fig. 1a). Uncertainty visualiza-
forecast maps are commonly requested by users (Michael           tions have already been designed for similar maps for
et al., 2020). Figure 1 shows example maps following the

<a id="p002-b003"></a>

<!-- p002-b003 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022               https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1501

<a id="p003-b002"></a>

<!-- p003-b002 -->
Figure 1. Two examples of aftershock forecasts. (a) A map showing the expected daily number of aftershocks above magnitude 2.0 several
weeks after the L’Aquila, Italy, earthquake of 2006 (reprinted from Murru et al., 2015). (b) A map showing the forecasted probability of a
damaging aftershock (deﬁned as having a Modiﬁed Mercalli Intensity – MMI – score above 7) in the month following the Kaiko¯ura, New
Zealand, earthquake of 2016, released to the public by New Zealand’s GNS Science (reprinted from Becker et al., 2020). As damaging earth-
quakes are rare, even probabilities above 10 % may constitute a signiﬁcant risk, though disentangling the uncertainty around this forecasted
probability is not possible from this map.

<a id="p003-b003"></a>

<!-- p003-b003 -->
other geohazards and evaluated using task-based experiments          When forecast uncertainty is represented using the proba-
(Kinkeldey et al., 2014). These previous studies can serve as     bility of exceeding a threshold value (such as Fig. 1b), stud-
a natural starting point for visualizing uncertainty for after-   ies have also found visualizations using transparency to work
shock forecast maps. We review the literature that evaluates      well. For instance, Ash et al. (2014) found that a forecast
uncertainty visualizations in geoscientiﬁc domains.               map using red shades of decreasing lightness to depict the
                                                                  forecasted probabilities of a tornado’s location were associ-
   One approach to representing uncertainty in geospatial         ated with a greater willingness to take protective action than
forecasts is by plotting the center of the forecast distribution  forecast maps using rainbow hues or a deterministic map
(e.g., the median or mean) and uncertainty as the spread of       showing only the boundary of the zone of elevated tornado
the distribution (e.g., the standard deviation or margin of er-   probability (which omitted uncertainty altogether). Similarly,
ror). The uncertainty is typically represented either (1) in ad-  Cheong et al. (2016) found that maps using color hue or light-
jacent maps, where the center and uncertainty are displayed       ness to represent the probability, in this case of a bushﬁre, led
in separate maps, or (2) within the same map, using, for ex-      to better decisions about whether to evacuate from marked
ample, color, patterns, opacity or symbols to visualize the       locations on a map (based on realizations of bushﬁres from a
uncertainty (Pang, 2008). When the forecast and its uncer-        model), compared to a boundary design that omitted uncer-
tainty are represented within the same map, designs using         tainty. A review of dozens of geospatial uncertainty visual-
color lightness or transparency (i.e., fading the color to a      ization evaluations has similarly concluded that color trans-
background color like white or gray) have been found to be        parency or lightness can be effective in communicating un-
effective. For instance, Retchless and Brewer (2016) evalu-       certainty (Kinkeldey et al., 2017).
ated nine designs for forecast maps of long-term tempera-
ture change. They tested an adjacent design against designs          A third approach to communicating the uncertainty in a
that varied color properties (hue, lightness and saturation)      forecast distribution is by visualizing the bounds of an inter-
or used textured patterns to display the uncertainty together     val describing the distribution (e.g., a 95 % conﬁdence inter-
with the forecast in a single map. Participants had to rank sev-  val). Although such interval-based maps have recently been
eral zones on the map(s), ﬁrst by their forecasted temperature    used, for instance, to communicate public snowfall forecasts
change and then by their uncertainty. Visualizations where        by the US National Oceanic and Atmospheric Administra-
the transparency of the color increased with uncertainty led      tion (Waldstreicher and Radell, 2020), there are few stud-
to more accurate uncertainty rankings than other color-based      ies evaluating the effectiveness of this approach. Nadav-
designs, although the adjacent approach was most accurate.        Greenberg et al. (2008) tested uncertainty visualizations that
                                                                  paired a map of median wind speed forecasts with either an

<a id="p003-b004"></a>

<!-- p003-b004 -->
https://doi.org/10.5194/nhess-22-1499-2022                        Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
1502  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p004-b002"></a>

<!-- p004-b002 -->
adjacent map of the forecast’s margin of error, a “worst-case”    als without accounting for the locations’ forecast/uncertainty
map showing the 90th percentile of the forecast distribution      levels (e.g., Cheong et al., 2016).
or boxplots of the forecast distribution at multiple locations.
Participants tended to predict higher wind speeds at a given         Second, evaluation tasks should be designed to link to spe-
location when using the worst-case map, relative to the other     ciﬁc communication goals relevant across user groups, in or-
visualizations. We are not aware of any other studies that        der to inform designs that could serve a wider audience. In
have investigated the effects of interval-based uncertainty vi-   Padilla et al. (2017), participants had to decide whether to
sualizations for forecast maps.                                   move an oil rig in the face of an oncoming hurricane, receiv-
                                                                  ing the hurricane track forecast with either a cone of uncer-
   In the present study, we evaluate three approaches to vi-      tainty or an ensemble of possible hurricane track curves. By
sualizing uncertainty in aftershock forecast maps. We focus       systematically moving the oil rig’s location across trials, the
on representing the distribution’s spread rather than proba-      authors found that decisions were inﬂuenced by whether the
bility of exceedance because there has been less research on      oil rig was inside the cone of uncertainty or directly on top of
this way of communicating forecast uncertainty (Spiegelhal-       an ensemble hurricane track. But the generalizability of these
ter et al., 2011) and it is of general interest to other natural  results outside of this highly speciﬁc decision task is debat-
hazard forecasts as well. Speciﬁcally, we compare a novel         able. Other studies similarly evaluate uncertainty visualiza-
interval-based approach where uncertainty can be inferred         tions with well-designed decision tasks inspired by special-
from the bounds of a 95 % conﬁdence interval, a commonly          ist use cases, but it is unclear what their results indicate for
used approach that uses color transparency to display the un-     designing public forecast maps (Seipel and Lim, 2017; Cor-
certainty within the forecast map and the classic adjacent dis-   rell et al., 2018). In contrast, other experimental literature on
play. These uncertainty visualizations are compared against       uncertainty communication (e.g., Burgeno and Joslyn, 2020;
a forecast depicted without uncertainty, which is most com-       Joslyn and LeClerc, 2012; Van Der Bles et al., 2019) works
mon in practice and thus the natural baseline (see Fig. 1).       with tasks that are relevant across user groups and designed
                                                                  to reveal how the communication was understood. Visual-
1.3 Evaluating the effectiveness of uncertainty                   ization scholars have also urged more generalizable tasks in
      visualizations                                              evaluation experiments for uncertainty visualizations (Crisan
                                                                  and Elliott, 2018; Meyer and Dykes, 2019).
An effective uncertainty visualization should not only fa-
cilitate the reading of the forecast and uncertainty off of a        Building off this literature, we seek to improve how un-
map but also help users to apply this information appropri-       certainty visualizations are evaluated, using an experimental
ately. While designing map-reading tasks is more straight-        task framed around ubiquitous goals that an uncertainty vi-
forward (e.g., asking users to read particular areas off a        sualization should ideally achieve. We frame our task around
map), previous judgment or decision-making tasks have not         targeted needs that users have from aftershock forecast maps.
been designed to systematically evaluate how users interpret
uncertainty given different designs (Hullman et al., 2018;        1.4 Communication needs for aftershock forecasts
Kinkeldey et al., 2017). Further, without deﬁning tasks in line
with speciﬁc communication goals, it is not possible to iden-     To understand the informational needs of a common user
tify what constitutes an effective uncertainty visualization.     group for aftershock forecasts, we interviewed ﬁve emer-
                                                                  gency management ofﬁcials in the United States (see de-
   First, tasks should be designed such that the effect of the    tailed summary in Supplement S1). The interviews focused
uncertainty visualization can be disentangled from other fea-     on decision-making for crisis response during natural disas-
tures of the maps or the task. For instance, Viard et al. (2011)  ters and on how forecasts could help these decisions, even
asked participants to rank the risk of overpressure based on      when this information is uncertain. After synthesizing the
adjacent or pattern-based uncertainty visualizations of the       interviews, we isolated two commonly mentioned questions
estimated pressure of oil reservoirs. Several locations were      that an aftershock forecast should facilitate answering and
compared that varied both in mean pressure and uncertainty.       posited that these communication needs would also be rele-
While a difference in rankings was found between the visual-      vant to a general user audience:
ization conditions, it was impossible to conclude whether ei-
ther visualization led to more reasonable responses, as the se-     1. Where is it likely that aftershocks will or will not take
lected locations did not vary systematically and as no norma-           place (“sure bets”, i.e., areas with high/low forecasted
tive ranking was speciﬁed. Other studies have implemented               aftershock rates and low uncertainty)?
similar ranking tasks using locations that do not uncover how
different designs affect how users understand forecast uncer-       2. Where is a bad surprise possible due to the high uncer-
tainty (e.g., Deitrick and Edsall, 2006; Scholz and Lu, 2014).          tainty of the forecast (“surprises”, i.e., areas with high
Additional issues include tasks that ask for forecast and un-           uncertainty that could yield an aftershock rate higher
certainty information to be used separately (Retchless and              than forecasted)?
Brewer, 2016) or results that are aggregated across many tri-
                                                                     Using these communication needs as a guide, we de-
                                                                  signed a Comparative Judgment task to evaluate how dif-

<a id="p004-b003"></a>

<!-- p004-b003 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1503

<a id="p005-b002"></a>

<!-- p005-b002 -->
ferent visualization approaches can support these commu-             1. How well can people read off the forecasted aftershock
nication needs. Within this task (see Sect. 2.3), participants           rate and its level of uncertainty from the different visu-
judged two locations with systematically varying forecasted              alizations?
aftershock rates and uncertainty levels.
                                                                     2. How do the visualizations affect people’s judgments
   Given locations with equally low uncertainty but different            about where to expect more aftershocks?
forecasted rates, users should be able to correctly identify
that more aftershocks are expected at the location with the               a. How accurate are people’s expectations when com-
higher forecasted rate. We refer to this as a sure bet trial (ad-             paring locations with varying forecasted rates but
dressing communication goal 1). Locations with high fore-                     low uncertainty, and how does accuracy differ by
cast uncertainty can result in both fewer or more aftershocks                 visualization?
than forecasted. However, given locations with equal fore-
casted rates but different uncertainty, it is more likely that            b. Where do people expect more aftershocks when
more aftershocks than forecasted will occur at the location                   comparing locations with the same forecasted rates
with higher uncertainty, compared to the location with lower                  but different uncertainty, and how does this differ
uncertainty. This is due to the skewness of the distribution of               by visualization?
aftershocks (see Fig. S1). As this could lead to a bad surprise,
we refer to this as a surprise trial (addressing communication        We evaluate the aftershock forecast visualizations in an
goal 2).                                                           online experiment using a broad sample of participants from
                                                                   the United States. Our experiment allows for inferring how
   For surprise trials, the forecast level determines whether a    both classical and novel uncertainty visualizations affect po-
response exists that can be considered “correct”. When both        tential lay users’ perceptions of aftershock forecasts. More-
locations have low forecasted rates, users should identify the     over, our work adds to the literature on visualizing uncer-
location with low uncertainty (a sure bet to have few after-       tainty for natural hazards by using a systematic judgment
shocks) as having less potential for aftershocks compared to       task based on user needs which may be applicable across
the location with high uncertainty. This is because high un-       hazards.
certainty means that in the long run, much higher aftershock
rates are possible than what was forecasted. When both loca-       2 Method
tions have higher forecasted aftershock rates, it is not possi-
ble to deﬁne a correct answer for where users should expect        2.1 Participants
fewer or more aftershocks. In this case, comparing locations
with lower uncertainty (where high rates are more certain)         Participants were recruited via Amazon Mechanical Turk
to locations with higher uncertainty (where even higher rates      (MTurk) to complete an online study about map reading and
are possible) may be subjective to each user, for instance,        judgments about future aftershocks using different forecast
based on their risk preferences. It is thus even more important    visualizations. We restricted recruitment to the western US
to understand how different uncertainty visualizations affect      states of California, Oregon and Washington, as these states
user judgments within this situation and which visualizations      are seismically active and participants would likely have
lead users to recognize that forecasts with high uncertainty       some earthquake awareness. While the MTurk population
could result in more aftershocks than forecasts with low un-       we sample does not match these states’ populations, com-
certainty.                                                         parisons between MTurk-based and probability-based sam-
                                                                   ples of the US population often yield similar results (Zack
   Using the Comparative Judgment task, we methodically            et al., 2019), and MTurk has been used to recruit participants
investigate how effectively different uncertainty visualiza-       in previous uncertainty visualization evaluations (Retchless
tions fulﬁll both communication needs. Unlike previous tasks       and Brewer, 2016; Correll et al., 2018). MTurk workers
in the uncertainty visualization literature, our task allows for   were eligible to participate if they had an approval rating of
inferring which uncertainty visualizations produce responses       ≥99 % and were using a computer screen ≥ 13 in. in diag-
about uncertainty that are consistent with the forecast dis-       onal. We also required participants to answer four multiple-
tribution and for communication needs relevant across user         choice control questions about the study, based on initial in-
groups.                                                            structions. Participants were given two attempts to answer
                                                                   the questions.
1.5 Research aims and contributions
                                                                      Of the 1392 participants who consented to participate in
In the present experiment, we test three uncertainty visual-       the experiment, 941 passed the control questions, 908 com-
izations for aftershock forecast maps to evaluate which vi-        pleted one or multiple tasks and 893 completed the full ex-
sualization approach best serves the above communication           periment. Seven participants self-reported to have an age less
goals. Speciﬁcally, we seek to answer the following research       than 18 and were excluded from analysis, and two partici-
questions:                                                         pants were excluded because they took too many attempts

<a id="p005-b003"></a>

<!-- p005-b003 -->
https://doi.org/10.5194/nhess-22-1499-2022                         Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
1504  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p006-b002"></a>

<!-- p006-b002 -->
at control questions, leaving a ﬁnal sample of 884 partici-       trials, due to expected variability in task response within par-
pants (46.7 % female, median age of 32 years (range: 18–          ticipants. As the focus of the study was on how to visualize
77 years)), split evenly across conditions. The sample size       a forecast and its uncertainty, geographical features (e.g., to-
per condition was pre-speciﬁed by a power analysis, using         pography, cities and roads) were omitted in forecast maps to
effect sizes found in a pilot study.                              avoid these potentially confounding task responses (Nadav-
                                                                  Greenberg et al., 2008).
   The experiment was incentivized, and participants were
informed of this before consenting to the experiment. To          2.2.2 Visualization of forecasted rate
calculate incentive bonuses, we randomly drew two map-
reading trials and three Comparative Judgment trials per          To visualize forecasted rates, the spatial rate distribution de-
participant (see Sect. 2.3). We gave a bonus USD 0.10 for         rived from the model was mapped onto a grid of 20×20 cells
each correct map-reading response and for each judgment           (each grid cell thus represented an area of approximately
response that matched the outcome of a hypothetical week          2.8 km×1.8 km). We then binned the numeric rates into cate-
of aftershock activity simulated from the presented forecast      gories, as is commonly done for natural hazard forecasts and
map. Including the baseline payout (USD 1.80), participants       recommended by the visualization literature (Correll et al.,
could earn over US minimum wage for just two correct trials       2018; Thompson et al., 2015). We binned rates into ﬁve cat-
(e.g., the map-reading trials), matching community standards      egories to keep complexity manageable while maintaining
(Paolacci et al., 2010).                                          sufﬁcient information to display realistic trends. A sixth (up-
                                                                  permost) category was subsequently added that was solely
   We pre-registered the experiment and analysis plan in the      used in the Bounds UV (see below). The category cutoffs
Open Science Framework (https://osf.io/2svqk, last access:        came from quantiles of the scaled rate distribution. These
11 April 2022). The study was approved by the Max Planck          cutoff values thus revealed the skewed and concentrated na-
Institute for Human Development ethics committee.                 ture of aftershock rates. We refer to this map as the most
                                                                  likely forecast map and labeled it “forecasted number of af-
2.2 Materials                                                     tershocks”. We interpreted each location’s most likely fore-
                                                                  casted aftershock rate as the center (i.e., the median) of that
2.2.1 Creating forecast maps from earthquake model                location’s forecast distribution of aftershock rates (we here-
         output                                                   after abbreviate “most likely forecast of aftershock rate” sim-
                                                                  ply to “rate”). Rates were visualized using a six-color palette
Each uncertainty visualization (UV) showed a weekly fore-         with colors increasing uniformly from yellow to red and end-
cast for the number of aftershocks following a major earth-       ing with brown (see Supplement S2 for additional detail on
quake, together with its estimated model uncertainty. These       color selection).
hypothetical forecasts were created from the output of a
spatially explicit seismicity model (Schneider and Guttorp,          Figure 2a shows the Rate Only condition, which omits
2018), for a seismic zone in the United States. We cropped        forecast uncertainty. This is the current manner of display-
an area of roughly 2000 km2 from this model output (esti-         ing aftershock forecasts to public audiences, when maps are
mated seismicity rates) to represent a forecast for the num-      used (see Fig. 1).
ber of aftershocks above magnitude 2.5. Though probabilis-
tic aftershock forecasts would typically be computed from         2.2.3 Visualization of forecast uncertainty
many simulations from a forecast model, our model output
was based solely on one run, using the most likely parameter      To visualize forecast uncertainty, we created uncertainty
values; however, it still maintained characteristic spatial fea-  maps that followed realistic patterns and would also have
tures of aftershock forecasts. In particular, it showed a rapid   design features needed for experimental tasks. Uncertainty
and isotropic spatial decay from higher to lower forecasted       maps had the same dimensions as the rate maps. Uncertainty
aftershock rates, fading into a low (but non-zero) background     values were generated for each grid cell (location) using ran-
rate (e.g., Marzocchi et al., 2014; Zhuang, 2011; Fig. 1). We     dom number generators and interpreted as the standard de-
scaled the model output up to achieve aftershock rates simi-      viation of that location’s forecast distribution. These maps
lar to recent major sequences (e.g., 2018 Anchorage, Alaska,      adhered to the smoothly varying patterns expected of fore-
and 2019 Ridgecrest, California, which had 500–1000 after-        cast uncertainty, with higher uncertainties sometimes, but not
shocks above magnitude 2.5 in similarly sized zones around        always, corresponding to areas of a higher rate. These uncer-
the mainshock).                                                   tainty values were then binned into three categories (“low”,
                                                                  “medium” and “high”) to allow for sufﬁcient information to
   We cropped two distinct ∼ 2000 km2 areas of the map            display the above-described patterns. In the present article,
to represent forecasts with different spatial patterns (here-     we present maps and describe experimental materials using
after referred to as “forecast regions”). Maps were labeled       an “uncertainty” framing for consistency with terminology
with “longitude” and “latitude” along the axes, without tick      used in the uncertainty visualization literature. However, in
marks. We randomized experimental trials between these
forecast regions to avoid memory effects and allow for more

<a id="p006-b003"></a>

<!-- p006-b003 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1505

<a id="p007-b002"></a>

<!-- p007-b002 -->
the experiment, the uncertainty information was presented          in areas where both the most likely forecast and uncertainty
under a “certainty” framing (e.g., “the forecast is more cer-      is high (see caption of Fig. 4).
tain for some locations than for others”), based on feedback
from participants during the extensive piloting of study ma-       2.3 Design and procedure
terials.
                                                                   Following consent, participants were randomly assigned
   The following three UVs were constructed using the rate         to one of the four visualization conditions in a between-
and uncertainty maps.                                              participants design (Rate Only: n = 217, Adjacent: n = 221,
                                                                   Transparency: n = 221 and Bounds: n = 225). Participants
2.2.4 Adjacent uncertainty visualization                           were presented with some basic introductory information
                                                                   about aftershocks, how they are forecasted and why forecasts
Uncertainty was presented in a separate map adjacent to the        can be uncertain. In particular, participants were informed
rate map (Fig. 2b). To display uncertainty, we used the hue–       that, in areas where forecast uncertainty is high, many more
saturation–lightness color model to select three perceptually      aftershocks than forecasted could actually occur. This aligns
uniform shades of gray, with constant hue and uniformly in-        with the skewed nature of the distribution of aftershock rates
creasing lightness.                                                for spatial grid cells. To ensure they understood this intro-
                                                                   duction, participants had to correctly answer four multiple-
2.2.5 Transparency uncertainty visualization                       choice questions about the information provided. One of
                                                                   these questions related to this interpretation of high uncer-
The Transparency UV (Fig. 3) was developed from the rate           tainty.
map by changing the alpha levels of grid cells’ rate colors
based on their uncertainty level. Alpha is a graphical param-         Participants then received a visual tutorial explaining how
eter that alters color lightness by fading to white at mini-       to read the visualization that they were randomly assigned to.
mal alpha levels. As described in Sect. 1.3, many previous         We explained the maps as displaying a forecast of how after-
UV evaluations for natural hazards have found this aspect of       shocks will be distributed across a region in the week follow-
color to be an effective visual metaphor for uncertainty. We       ing a major earthquake. We used arrows and highlighting to
chose the three alpha levels visually to maximize discrim-         sequentially introduce the elements of the visualization (rate
inability of the transparency levels across all colors. We in-     levels, uncertainty levels and legend) in a standardized way
cluded these in the legend by adding columns of colors with        across all conditions.
corresponding alpha values for each uncertainty level.
                                                                      Following this introduction, participants completed three
2.2.6 Bounds uncertainty visualization                             tasks (see Table 1). Two map-reading tasks evaluated how
                                                                   well participants could retrieve and integrate the rate and un-
To create the Bounds UV (Fig. 4), we developed two maps:           certainty levels from the map(s). A Comparative Judgment
one for the lower bound (most likely forecast minus 2 stan-        task then tested how participants utilized the depicted fore-
dard deviations) and one for the upper bound (most likely          cast, together with its uncertainty, to make judgments about
forecast plus 2 standard deviations) of an approximately           future aftershock activity.
95 % conﬁdence interval for each location’s forecasted af-
tershock rate. While this assumes the forecast distribution is        Within each participant, we randomized forecast region
symmetric rather than skewed, it was the most reasonable           across the two map-reading tasks to counter-balance any po-
approximation available to us without a complete forecast          tential effects of forecast region on reading the visualizations.
distribution to draw percentiles over. The lower- and upper-       For the Comparative Judgment task, forecast region was ran-
bound maps were labeled “optimistic forecast: lowest num-          domized across trials within participants. To isolate the ef-
ber of aftershocks reasonably likely” and “pessimistic fore-       fect of the rate level on judgment, we repeated trials for low,
cast: highest number of aftershocks reasonably likely”, re-        medium and high rate levels (across both forecast regions),
spectively. In this visualization, uncertainty is not conveyed     which we set at 0.59, 1.11 and 25.59 aftershocks per grid
explicitly but can be inferred from the color differences be-      cell in the most likely forecast map, respectively. To reduce
tween the lower- and upper-bound maps (i.e., a large color         the number of trials, we only focused on low and high uncer-
difference at a given location represents greater uncertainty      tainty levels. The rate and uncertainty levels were also ran-
about its forecast). Participants were informed of this inter-     domized across trials within participants.
pretation of large color differences in a short tutorial preced-
ing the study (see Sect. 2.3). A location with high uncertainty    2.3.1 Read Off task
corresponded to a color difference of at least four to ﬁve col-
ors between the lower- and upper-bound maps, regardless of         The ﬁrst map-reading task required participants to provide
its rate level in the most likely forecast. That is, for areas of  the rate level or uncertainty level of a marked location.
high uncertainty, the pessimistic forecasted rate was much         For the Bounds UV, we asked participants to provide the
higher than the optimistic forecasted rate. The exception was      rate level for the marked location on the upper-bound map.
                                                                   Each participant provided the rate level for three trials (low,

<a id="p007-b003"></a>

<!-- p007-b003 -->
https://doi.org/10.5194/nhess-22-1499-2022                         Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
1506                M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p008-b002"></a>

<!-- p008-b002 -->
Figure 2. Adjacent uncertainty visualization: map of most likely forecasted aftershock rates (a) next to a map of its model uncertainty (b).
Figures 2–4 show UVs for one of the two forecast regions. In the experiment, the color palette for the right map (showing certainty rather than
uncertainty) proceeded from light to dark for areas of lower to higher certainty, matching the color direction of the rate map. (See experiment
screenshots in Figs. S2–S4.)

<a id="p008-b003"></a>

<!-- p008-b003 -->
Table 1. Tasks to evaluate effects of UVs on map reading (tasks 1 and 2 for research question 1) and judgment (task 3 for research question 2)
with aftershock forecast maps.

<a id="p008-b004"></a>

<!-- p008-b004 -->
Task                Instruction                                        Rate/uncertainty levels for trials
1. Read Off         For a marked location on the map, return its rate
(rate/uncertainty)  or uncertainty level.                              Rate: low (0.59 aftershocks per grid cell), medium
                                                                       (1.11) and high (25.59) rates, with low uncertainty only
2. Read Between     Mark a location on the map with a particular       (3 trials)
(rate/uncertainty)  rate and uncertainty level.                        Uncertainty: low, medium and high rates, with low and high
3. Comparative      Given the aftershock rate and uncertainty level,   uncertainty (6 trials)
Judgment            in which marked location will there be more af-
                    tershocks in the next week?                        Low, medium and high rates, with low and high uncertainty
                                                                       (6 trials)

<a id="p008-b005"></a>

<!-- p008-b005 -->
Depending on judgment type (see Table 2), systematically
                                                                       varied forecast or uncertainty levels of the location pairs
                                                                       (22 trials)

<a id="p008-b006"></a>

<!-- p008-b006 -->
medium and high rates for low-uncertainty locations) and un-
                                                                     certainty levels for six trials (full factorial; see Table 1). Par-
                                                                     ticipants in the Rate Only condition were not asked to pro-
                                                                     vide the uncertainty level, as this was not depicted in their
                                                                     map. To increase difﬁculty, we used locations that bordered
                                                                     other rate or uncertainty levels.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Participants answered using multiple-choice response op-
                                                                     tions, and responses were scored against the correct answer.
                                                                     Each participant’s accuracy (calculated separately for the
                                                                     three rate and six uncertainty level responses) was averaged
                                                                     within the visualization condition.

<a id="p008-b008"></a>

<!-- p008-b008 -->
Figure 3. Transparency uncertainty visualization: most likely fore-  2.3.2 Read Between task
casted aftershock rate in color and uncertainty levels shown by
transparency (alpha level) of rate color.                            The second map-reading task required participants to inte-
                                                                     grate over both rate and uncertainty levels. In this task, par-
                                                                     ticipants were asked to click on a location that matched spe-
                                                                     ciﬁc rate and uncertainty combinations. Participants in the

<a id="p008-b009"></a>

<!-- p008-b009 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                     https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1507

<a id="p009-b002"></a>

<!-- p009-b002 -->
Figure 4. Bounds uncertainty visualization: lower- and upper-bound maps of a 95 % conﬁdence interval around the most likely forecasted
aftershock rate. The forecast uncertainty at each location can be inferred through its difference in colors between the maps. Locations with
high uncertainty have a difference of four to ﬁve colors, regardless of their most likely forecasted rate (e.g., lower-left and middle-right
zones). We designed another scenario for when both the most likely forecasted rate and forecast uncertainty are high: the lower and upper
bounds showed red and brown, respectively (e.g., several grid cells in the upper left zone). This scenario represents a case where the forecast’s
lower bound is very high but, due to high uncertainty, the upper bound is extremely high.

<a id="p009-b003"></a>

<!-- p009-b003 -->
Bounds condition were asked for a speciﬁc lower-bound2–               baseline trial). While we do not analyze these to answer our
uncertainty combination, and participants in the Rate Only            research questions, they provide a control against which to
condition were asked only for a speciﬁc rate level. We asked          understand the next trials.
for six locations (full factorial; see Table 1) and switched the
forecast region from the one randomly assigned for the Read              Surprise trials tested how a change in uncertainty led to
Off task.                                                             a change in judgment. For these trials, we moved one of the
                                                                      baseline trial locations from low to high uncertainty but kept
   We scored participants’ responses on whether the clicked           the same rate (Fig. S3). Thus, each baseline trial yielded two
location’s rate and uncertainty levels matched what was re-           distinct repetitions for each surprise trial (see Table 2), where
quested. We again averaged participant accuracy within the            one of the baseline locations remained constant and the other
visualization condition, separately for rate and uncertainty          moved to a high-uncertainty zone. Lastly, sure bet trials were
levels.                                                               used to test how a change in rate level led to a change in
                                                                      judgment. Participants compared two locations with low un-
2.3.3 Comparative Judgment task                                       certainty, where the rate is higher for one and lower for the
                                                                      other (Fig. S4). Thus, sure bet and surprise judgments corre-
In the ﬁnal experimental task, two marked locations were              spond directly to communication needs 1 and 2, respectively
shown, and participants were asked to select in which one             (see Table 2).
they would expect more aftershocks to occur in the following
week. Speciﬁcally, we asked the following question. “Where               Each trial type had multiple trials, where we varied the
will there be more aftershocks next week: Location 1 or Lo-           locations’ rate levels to assess how this affects the percep-
cation 2? Please make a prediction.” We further asked par-            tion of their uncertainty (e.g., surprise trials 2 and 5 in Ta-
ticipants to rate their conﬁdence in each judgment, using a           ble 2). This also allowed for multiple trials within a rate level
six-point scale with the following equidistantly spaced ver-          (e.g., surprise trials 2 and 3 in Table 2, with low rates). We
bal labels: “completely guessing”, “mostly guessing”, “more           also repeated each trial in Table 2 across both forecast re-
guessing than sure”, “more sure than guessing”, “mostly               gions to manage expected within-participant variability in
sure” and “completely sure” (coded as 1–6, respectively).             task response. There were thus (3 × 2) baseline trial repe-
                                                                      titions, (3 × 2 × 2) surprise trial repetitions and (2 × 2) sure
   We varied the rate and uncertainty levels of locations             bet trial repetitions. These 22 total trial repetitions were ran-
across trials to evaluate three distinct types of judgment.           domized within participant, and the location labels (1 and 2)
Baseline trials assessed how map features determined judg-            were also assigned randomly (though recoded in our analysis
ments. In these trials, participants chose between two low-           as described in Table 2).
uncertainty locations with identical rate levels (see Fig. S2 in
the Supplement for an experiment screenshot of an example                For baseline and surprise judgments, we attempted to se-
                                                                      lect location pairs with balanced distances to, as well as sym-
    2Since there were no high and medium lower-bound locations        metry around, the map center and zones of high uncertainty
that also had high uncertainty, we asked for those two trials on the  or high rate. For their trial repetitions, we sought to keep
upper-bound map.                                                      distance between location pairs constant while covering dif-

<a id="p009-b004"></a>

<!-- p009-b004 -->
https://doi.org/10.5194/nhess-22-1499-2022                            Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
1508     M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p010-b002"></a>

<!-- p010-b002 -->
Table 2. Trials in the Comparative Judgment task by type. Two trial types correspond to UV communication goals. Participants had to judge
which of the two locations will have more aftershocks in the next week, given the forecast map(s). For each rate level, locations marked
with an asterisk/plus sign were identical between the baseline and surprise trials, meaning that only the other location was moved to create a
surprise trial.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Location 1          Location 2

<a id="p010-b004"></a>

<!-- p010-b004 -->
Trial Type  Rate                              Uncertainty Rate      Uncertainty

<a id="p010-b005"></a>

<!-- p010-b005 -->
1  Baseline Low∗                              Low∗         Low+     Low+
                                                                 Low+     Low+
      2  Surprise Low                               High
                                                    Low∗         Low      High
      3  Surprise Low∗

<a id="p010-b006"></a>

<!-- p010-b006 -->
4  Baseline Medium∗ Low∗                                   Medium+  Low+
                                                                 Medium+  Low+
      5  Surprise Medium High
                                                                 Medium   High
      6  Surprise Medium∗ Low∗

<a id="p010-b007"></a>

<!-- p010-b007 -->
7  Baseline High∗                             Low∗         High+    Low+
                                                                 High+    Low+
      8  Surprise High                              High
                                                                 High     High
      9  Surprise High∗                             Low∗

<a id="p010-b008"></a>

<!-- p010-b008 -->
10 Sure bet High                              Low          Medium Low

<a id="p010-b009"></a>

<!-- p010-b009 -->
11 Sure bet Medium Low                                     Low      Low

<a id="p010-b010"></a>

<!-- p010-b010 -->
ferent parts of the map. For sure bet judgments, we again        repeated this conﬁrmatory analysis on rate and uncertainty
selected locations bordering other rate/uncertainty levels to    accuracies in the Read Between task. Across all analyses, we
increase difﬁculty.                                              used a 5 % signiﬁcance level to determine statistically signif-
                                                                 icant differences between conditions.
2.3.4 Response time and covariates
                                                                    We evaluated comparative judgments by calculating the
Since it may be faster to read and use forecast and uncer-       percentage of trials where the participant selects the location
tainty information from particular designs, previous UV eval-    with the higher rate or uncertainty (see Table 2), which we
uations have measured participant response times (Kinkeldey      then averaged across participants and conditions. We com-
et al., 2017). To explore UV effects in response time, we        puted differences between these percentages for UV and Rate
recorded response times for each trial across all tasks to com-  Only conditions separately for sure bet and surprise judg-
pare the response times of participants in the UV conditions     ments. We again inferred differences between groups using
relative to those in the Rate Only condition.                    95 % simultaneous conﬁdence intervals. For surprise judg-
                                                                 ments, we computed differences between UVs and Rate Only
   Following the judgment task, participants were asked sev-     speciﬁcally for each rate level. This tests whether UV ef-
eral demographic questions (age, gender, education level and     fects on judgments of high-uncertainty locations are consis-
state of residence). We also asked participants how many         tent when the forecasted rate is low, medium or high.
earthquakes they previously experienced, as past experience
has been shown to affect earthquake forecast perception             As an exploratory analysis, we explored whether indi-
(Becker et al., 2019).                                           vidual differences affected responses to forecast uncertainty.
                                                                 We built multilevel logistic regression models of participant
2.4 Statistical analysis plan                                    judgments at the trial level, with the visualization condition
                                                                 and rate level as ﬁxed effects and a random intercept for the
We performed conﬁrmatory analysis using conﬁdence inter-         participant. Model selection using model performance met-
vals to answer our research questions about how UVs af-          rics determined other needed explanatory variables (see de-
fected map-reading accuracy and comparative judgment. In         tailed explanation in Supplement S5). We speciﬁcally inves-
the Read Off task, we aggregated average participant accu-       tigated how participant covariates and characteristics of the
racy in responses about locations’ rate levels within each       locations used for judgment trials (distance from map center
condition. We calculated the 95 % simultaneous conﬁdence         and from high rate or uncertainty zones; see detailed expla-
interval for the mean difference between each UV condition       nations in Supplement S3) inﬂuenced judgment pattern.
and Rate Only. We used Bonferroni-corrected standard er-
rors and compared conﬁdence intervals to zero to infer dif-         Finally, ordinal conﬁdence ratings were analyzed in ex-
ferences between groups. We conducted the same conﬁdence         ploratory fashion across sure bet and surprise judgments and
interval analysis for responses about locations’ uncertainty     other trial subsets, comparing each UV group to the Rate
levels, comparing across the three UV conditions only. We        Only baseline. We also compared how patterns in response

<a id="p010-b011"></a>

<!-- p010-b011 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                      https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1509

<a id="p011-b002"></a>

<!-- p011-b002 -->
times differ by condition and between judgment and map-           3.2 Comparative Judgment task
reading tasks.
                                                                  In the Comparative Judgment task, participants compared
3 Results                                                         two locations that differed systematically in either rate or un-
                                                                  certainty levels and judged where they would expect more
3.1 Map-reading tasks                                             aftershocks. For locations with different rates but low uncer-
                                                                  tainty (sure bet trials), almost all participants in all conditions
3.1.1 Read Off task                                               correctly selected the higher-rate locations (participants se-
                                                                  lected the higher-rate location in 92.2 %–97.8 % of trials).
Accuracy in reading rate levels was high across all conditions    Yet for locations with differing uncertainty levels but identi-
in both map-reading tasks; however, accuracy differed across      cal rates (surprise trials), participants in the Bounds condi-
conditions in reading the uncertainty level (see Table 3 and      tion were more likely than participants in the other two UV
Fig. 5).                                                          conditions to select the higher-uncertainty location (Table 4
                                                                  and Fig. 6).
   In the Read Off task, participants had a high accuracy in
reading off the rate in all conditions, giving correct responses     In surprise trials, participants compared two locations with
in between 88.8 %–92.8 % of trials. Accuracy for participants     different uncertainty but identical rate levels. In the Rate
in the UV conditions was thus statistically indistinguishable     Only condition, participants selected the location of higher
from Rate Only, with differences of less than 2.0 percentage      uncertainty in 52.0 % of the trials, on average. Note that un-
points, on average (see Table 3).                                 certainty was not visualized in this condition, so participants
                                                                  saw two locations of equal rate level but may nevertheless
   Accuracy in reading off the uncertainty level was lower        infer differences between them based on other information
in the Transparency and Bounds conditions, relative to the        (Morss et al., 2010). Participants in the Bounds condition se-
Adjacent condition. Participants gave correct uncertainty re-     lected the higher-uncertainty location 6.9 percentage points
sponses in 82.7 %–94.9 % of trials, across all conditions.        more often (95 % CI of 3.2–10.5). In contrast, participants in
Compared to the Adjacent condition, which was most accu-          the Adjacent and Transparency condition selected this loca-
rate, participants were on average 6.8 percentage points less     tion 29.3 (95 % CI of 23.8–34.7) and 39.2 (95 % CI of 35.3–
accurate (95 % conﬁdence interval (CI) of 3.4–10.2) in the        43.1) percentage points less than Rate Only, respectively.
Transparency condition and 12.2 percentage points less ac-
curate (95 % CI of 7.5–16.9) in the Bounds condition. Across         Moreover, 68.0 % of the participants in the Adjacent and
all conditions, the majority of inaccurate responses came         75.7 % in the Transparency condition selected the lower-
from misreading the location’s uncertainty level as medium,       uncertainty location in at least 11 of 12 surprise trials. In con-
rather than high or low. This was the case for 57.6 % to          trast, participants’ judgments in the Bounds and Rate Only
80.9 % of inaccurate responses, when averaged separately          conditions were more variable, with at least 89.0 % of these
within the three UV conditions.                                   participants selecting both locations multiple times across the
                                                                  12 trials.
3.1.2 Read Between task
                                                                     Looking at the surprise trials separately for each of the
Results were similar for the Read Between task. Participants      three rate levels (low, medium and high), the difference be-
identiﬁed locations with the correct rate across all conditions.  tween Bounds and the other UV conditions was found for
Participants in the Rate Only condition were most accurate        each rate level but was considerably stronger for trials with
for the rate level, and accuracy in UV conditions was no more     low rates and varying uncertainty (see Fig. 7). Participants in
than 3.9 percentage points lower, on average.                     the Rate Only condition selected the higher-uncertainty loca-
                                                                  tion in 85.9 % of the low-rate trials and those in the Bounds
   Just as in the Read Off task, fewer participants identiﬁed     condition selected it 1.7 percentage points more often, on av-
locations with the correct uncertainty levels in the Trans-       erage (95 % CI of (-3.3)–7.2). In contrast, participants in the
parency and Bounds conditions than in the Adjacent con-           Adjacent and Transparency conditions selected the higher-
dition. There was a wider range in accuracy across condi-         uncertainty location 59.2 percentage points (95 % CI of 52.6-
tions for the Read Between task, with participants giving cor-    65.9) and 72.1 percentage points (95 % CI of 66.7-77.5) less
rect uncertainty responses in 70.0 %–95.7 % of trials. Com-       often, respectively.
pared to the Adjacent condition, participants were 8.3 per-
centage points less accurate (95 % CI of 5.5–11.1) in the            The surprise trials with high rates and varying uncertainty
Transparency condition and 25.7 percentage points less ac-        contained cases where the higher-uncertainty location had a
curate in the Bounds condition (95 % CI of 22.4–29.0). The        possible extreme outcome (high lower bound and extremely
majority of inaccurate responses were again caused by iden-       high upper bound), which was only visible in the Bounds
tifying a location with medium uncertainty, across all condi-     condition (see caption of Fig. 4). Participants using bounds
tions.                                                            tended to select this higher-uncertainty location for extreme
                                                                  cases (at least 79.0 % of participants selected it in these trials)
                                                                  but not for the other high-rate trials (7.0 % or fewer selected

<a id="p011-b003"></a>

<!-- p011-b003 -->
https://doi.org/10.5194/nhess-22-1499-2022                        Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
1510                                M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p012-b002"></a>

<!-- p012-b002 -->
Table 3. Percentage of trials answered correctly by condition for both map-reading tasks, separately for rate and uncertainty levels. Partici-
pants in the Rate Only condition were not asked to read uncertainty in either task.

<a id="p012-b003"></a>

<!-- p012-b003 -->
Read Off                                Read Between

<a id="p012-b004"></a>

<!-- p012-b004 -->
Rate            Uncertainty             Rate            Uncertainty

<a id="p012-b005"></a>

<!-- p012-b005 -->
Mean (SD) Mean (SD)                     Mean (SD) Mean (SD)

<a id="p012-b006"></a>

<!-- p012-b006 -->
Rate Only       90.8 %  (17.8)     –              –     97.7 %  (8.0)      –      –
                    Adjacent        92.6 %  (19.0)  94.9 %          (15.3)  94.7 %  (12.3)  95.7 %  (13.2)
                    Transparency    92.8 %  (17.3)  88.1 %          (17.9)  93.8 %  (13.1)  87.4 %  (14.6)
                    Bounds          88.8 %  (19.7)  82.7 %          (29.1)  94.0 %  (13.0)  70.0 %  (19.0)

<a id="p012-b007"></a>

<!-- p012-b007 -->
Figure 5. Accuracy in the Read Off (a) and Read Between (b) tasks. Boxplots are over the percentage of trials answered correctly by
participants, grouped by condition. Each dot represents the percentage correct of one participant, slightly jittered to increase visibility (as
such, some jittered dots lie above 100 and below 0). We show results for reading rate and uncertainty separately for both tasks. Participants
in the Rate Only condition were not asked to read uncertainty in either task.

<a id="p012-b008"></a>

<!-- p012-b008 -->
Table 4. Comparative Judgment task: percentage of trials where      3.3 Multilevel modeling of judgments
participants judged the higher-rate location (sure bet trials) or
higher-uncertainty location (surprise trials) to have more after-   3.3.1 Accounting for variability within participants
shocks, per condition.
                                                                    The effect of visualization on judgments also held after we
                    Sure bets       Surprises                       accounted for variation in judgments on an individual level.
                                                                    We built a multilevel logistic model for judgments in situ-
                    Mean (SD)       Mean (SD)                       ations with varying uncertainty and identical rates (surprise
                                                                    trials), with ﬁxed effects for the visualization condition, rate
      Rate Only     97.8 %  (10.9)  52.0 %  (11.7)                  level and their interaction and a random intercept per partic-
      Adjacent      92.2 %  (18.1)  22.8 %  (36.3)                  ipant (see Supplement S5 for details on the model). Because
      Transparency  93.4 %  (17.4)  12.8 %  (24.6)                  the conﬁrmatory analysis found no evidence of an effect by
      Bounds        95.0 %  (14.0)  58.9 %  (22.8)                  condition for sure bet trials, we report exploratory analysis
                                                                    on models for judgments in surprise trials only.3
it in these trials), resulting in their average percentage for all
high-rate trials to be near 50 % (Fig. 7, right).                       3We also built corresponding models using both judgment trials
                                                                    with an interaction term for the trial type, and results were qualita-
                                                                    tively similar to those for surprise trials only.

<a id="p012-b009"></a>

<!-- p012-b009 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                                  https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1511

<a id="p013-b002"></a>

<!-- p013-b002 -->
Figure 6. Percentage of trials where the location of a higher rate (sure bet trials, turquoise) or higher uncertainty (surprise trials, orange) was
selected in the Comparative Judgment task. See example screenshots of sure bet and surprise trials in Figs. S4 and S3, respectively. Boxplots
are over mean percentages across participants, by condition. Each dot represents the mean percentage of one participant, slightly jittered to
increase visibility.

<a id="p013-b003"></a>

<!-- p013-b003 -->
Figure 7. Percentage of trials where the higher-uncertainty location was selected between two locations of equal rate level (surprise trials),
grouped by condition and rate level. Boxplots are over mean percentages across participants, by condition. Each dot represents the mean
percentage of one participant, slightly jittered to increase visibility.

<a id="p013-b004"></a>

<!-- p013-b004 -->
While using the Bounds UV slightly raised the probabil-       was more likely to be selected for trials with low rate over
ity of selecting the higher-uncertainty location compared to     medium rate (highly positive estimated coefﬁcient) and high
Rate Only, the opposite was true for Transparency and Ad-        rate, but this effect was dampened by the interaction terms
jacent. These conditions had signiﬁcantly negative estimated     of low rate with Adjacent and Transparency visualizations
coefﬁcients (see Table S2 in the Supplement), suggesting, as     (highly negative estimated coefﬁcients). These results match
in Fig. 6, that participants in these conditions were much less  those from the conﬁrmatory analyses in the previous section.
likely to select the higher-uncertainty location. This location

<a id="p013-b005"></a>

<!-- p013-b005 -->
https://doi.org/10.5194/nhess-22-1499-2022                       Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
1512  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p014-b002"></a>

<!-- p014-b002 -->
3.3.2 Effect of trial characteristics on judgments                 ferences in visualization and rate level explain participants’
                                                                   judgments better than any of these participant-level variables.
Next, we explored whether the spatial patterns of the forecast
region and characteristics of the trial locations, such as their      We also found no systematic differences in these variables
distances to important map features, also inﬂuenced forecast       between participants who consistently selected either loca-
judgment. These trial-level features did have a measurable         tion in 11 out of 12 trials and those with more variation in
effect on participants’ judgments, better explaining the vari-     judgments.
ation in judgments than visualization and rate level alone.
                                                                   3.4 Conﬁdence and response time
   To assess the importance of these variables, we included
the forecast region of each trial, the locations’ rate level, and  3.4.1 Conﬁdence ratings
their distances to the map center and zones of high uncer-
tainty or rate as ﬁxed effects into the model. We performed        We asked participants to rate their conﬁdence after each judg-
a stepwise model comparison between the baseline model             ment, and we investigated these by visualization condition
and models with these additional ﬁxed effects (see Supple-         and between sure bet and surprise judgments.
ment S3 and S5 for details on the distance measures and the
model selection procedure and Table S3 for model selection            We calculated median conﬁdence ratings for each partici-
results). We again report results for surprise trials only, as     pant within each trial type. Conﬁdence did not differ by con-
results for models including both trial types were qualita-        dition for the sure bet judgments, with identical medians and
tively similar. The best-ﬁtting model across all four metrics      equivalent distributions. For the surprise judgments, partic-
included rate level and visualization, as well as having a lo-     ipants in the Rate Only condition (who did not see the dif-
cation which was closer to the map center or to a high-rate        ference in uncertainty between the two locations) were gen-
zone (Table 5).                                                    erally less conﬁdent than participants in the three UV condi-
                                                                   tions. The median conﬁdence rating was two points lower for
   The UV effects on judgment did not change even when             Rate Only compared to all UVs.
considering the other important variables in this optimal
model. The estimated coefﬁcients for visualizations were              We also investigated whether surprise judgments were
similar to the baseline model (compare Table S2 to Table 5).       made more conﬁdently in favor of higher- or lower-
Similarly, the coefﬁcients for rate level and its interaction      uncertainty locations, as suggested in Hullman et al. (2018).
with UV group were equivalent to the baseline model, re-           Again, we calculated median conﬁdence ratings per partici-
ﬂecting the ﬁndings in Fig. 7. The best-ﬁtting model also          pant for those trial subsets. Participants using Rate Only and
found that in trials where the lower-uncertainty location was      Bounds had similar conﬁdence regardless of their judgment;
closer to the center or to a high-rate zone, participants tended   however, conﬁdence appeared to differ by judgment for par-
to select the higher-uncertainty location (highly positive esti-   ticipants using Adjacent and Transparency (see Fig. S7 in the
mated coefﬁcients), though these variables only minorly im-        Supplement). When they selected the higher-uncertainty lo-
proved model performance (see Table S3).                           cation, participants in these two conditions had median con-
                                                                   ﬁdence ratings that were at least one point lower than when
   Participants also seemed to use features of the map to          they selected the lower-uncertainty location. The spread of
make consistent judgments between two locations of the             their conﬁdence ratings was also lower (shorter boxplots) in
same rate and uncertainty levels (baseline trials). Figure S6      the trials where they selected the lower-uncertainty location.
in the Supplement shows that even though these locations
have the same characteristics, participants tended to select       3.4.2 Response times
one or the other for some trials, sometimes differently across
conditions. Judgments in these trials had no consistent pat-       We also investigated trial response times by calculating me-
tern based on forecast region or locations’ distances to map       dians within participants across trials, separately for each of
features.                                                          the three tasks. There was no meaningful difference across
                                                                   the UV conditions in the Comparative Judgment and Read
3.3.3 Individual differences between participants’                 Off tasks, with differences in median response times to Rate
         judgments                                                 Only of less than 1.5 s, across all trial types (ﬁgure omit-
                                                                   ted). In the Read Between task, response times were slightly
To explore whether the participant-level variables we mea-         shorter for participants in the Rate Only condition (who were
sured could account for differences in surprise judgments, we      only asked to identify a particular rate level) than participants
considered additional ﬁxed effects for the number of earth-        in the UV conditions (who were asked to identify a particular
quakes participants previously experienced, education, age,        rate and uncertainty level).
gender and state of residence, performing the same model
comparison as described above. None of these individual dif-
ferences improved the model ﬁt across multiple metrics (see
model comparison in Table S4 in the Supplement). Thus, dif-

<a id="p014-b003"></a>

<!-- p014-b003 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                 https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps            1513

<a id="p015-b002"></a>

<!-- p015-b002 -->
Table 5. Most likely estimates and 95 % conﬁdence intervals using Wald standard errors for ﬁxed effects in the best-ﬁtting multilevel model.
The intercept is the logistic of the probability of selecting the higher-uncertainty location for the Rate Only condition and medium-rate trials,
with both locations being equidistant from map features (reference level for visualization, rate level and the map feature variables). Each
ﬁxed effect gives the change in probability of selecting this location from Rate Only to UV conditions, from medium rate to other rate levels
or from equidistant locations to one location being closer to the map feature (all else being held equal).

<a id="p015-b003"></a>

<!-- p015-b003 -->
Fixed effect                                                     Estimated          95 % CI
                                                                 coefﬁcient   [−2.95, −2.16]
Intercept
                                                                      −2.56   [−2.18,   −1.11]
Visualization                                                                 [−2.54,   −1.48]
                                                                      −1.65
Adjacent                                                              −2.01     [0.22,    1.13]
Transparency
Bounds                                                                  0.68  [4.39,    5.15]
                                                                              [0.87,    1.38]
Rate level                                                              4.77
                                                                        1.12  [−2.95,   −2.06]
Low                                                                           [−1.36,   −0.49]
High                                                                  −2.51   [−3.82,   −2.91]
                                                                      −0.92   [−2.07,   −1.16]
Visualization*rate level                                              −3.37   [−0.39,
Adjacent∗low                                                          −1.61   [−0.94,     0.45]
Adjacent∗high                                                                           −0.29]
Transparency∗low                                                        0.03
Transparency∗high                                                     −0.61   [−0.26,   0.17]
Bounds∗low                                                                      [1.68,  2.10]
Bounds∗high                                                           −0.05
                                                                        1.89  [−0.43,   0.09]
Location closer to center                                                       [0.71,  1.31]
                                                                      −0.17
Higher-uncertainty location closer                                      1.01
Lower-uncertainty location closer
                                                                        4.37
Location closer to high-rate zone

<a id="p015-b004"></a>

<!-- p015-b004 -->
Higher-uncertainty location closer
Lower-uncertainty location closer

<a id="p015-b005"></a>

<!-- p015-b005 -->
Random effects
Intercept σ 2

<a id="p015-b006"></a>

<!-- p015-b006 -->
4 Discussion                                                        The results show that all three uncertainty visualizations
                                                                 led to correct judgments about where to expect more after-
Uncertainty visualization is critical for forecast communi-      shocks when both locations had low uncertainty and a differ-
cation, as studies have shown that communicating uncer-          ence in forecasted aftershock rate. However, the uncertainty
tainty improves user decision-making and prevents users          visualizations resulted in signiﬁcantly different judgments
from building their own representation of where uncertainty      when the locations had forecasts where the uncertainty var-
is high or low (Joslyn and LeClerc, 2012; Ash et al., 2014).     ied. Although users of the visualization showing the bounds
We compared three visualizations of uncertainty for after-       of a forecast interval (Bounds UV) could read off the un-
shock forecast maps against a visualization of the forecast      certainty less accurately than the other visualizations, it was
without uncertainty. The experimental tasks were designed        the only one where users demonstrated an understanding that
to systematically evaluate how well users could read off         forecasts with high uncertainty could have outcomes worse
the forecasts and how effectively the visualizations served      than forecasted.
two user-generated communication needs. In particular, af-
tershock forecast maps should communicate where the cer-         4.1 Effects of visualization
tainty is high that aftershocks will or will not occur, as well
as where outcomes worse than forecasted are possible, due        While there was no difference in how well participants could
to high uncertainty.                                             read the rate information from the different visualizations,

<a id="p015-b007"></a>

<!-- p015-b007 -->
https://doi.org/10.5194/nhess-22-1499-2022                       Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
1514  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p016-b002"></a>

<!-- p016-b002 -->
accuracy in reading the uncertainty information differed de-        Second, the explicit depiction of uncertainty in the adja-
pending on the visualization participants saw. Consistent        cent and transparency designs may have led users to associate
with previous research, the adjacent design was associated       high uncertainty with low forecast quality. That is, despite the
with greater accuracy compared to the transparency-based         study instructions explaining that locations with high uncer-
design (Retchless and Brewer, 2016) and the interval-based       tainty could have worse outcomes due to the skewed distri-
design (Nadav-Greenberg et al., 2008). These differences         bution of aftershock rates (which participants had to answer
held across both map-reading tasks. The majority of in-          correctly before continuing to the study), participants may
accurate responses in these tasks, across all visualizations,    have nevertheless interpreted lower-uncertainty locations as
were in misreading the uncertainty level as being medium         being more reliable. Furthermore, uncertainty may have been
rather than high or low. For the Transparency UV, partic-        interpreted differently based on whether the visualization
ipants may have had difﬁculty distinguishing between the         presented it with words or numbers. Consistent with previous
non-transparent version of one color (low uncertainty) and       research (e.g., Retchless and Brewer, 2016), we used an or-
the more transparent version of the next darker color (one       dinal uncertainty scale with verbal labels (low, medium and
transparency level lighter, i.e., medium uncertainty). For the   high) in the adjacent and transparency designs. In contrast,
Bounds UV, since uncertainty was not depicted explicitly in      the interval-based Bounds design used numeric legends in
the legend, participants may have had trouble classifying a      both lower- and upper-bound maps. Previous experiments in
location into the correct uncertainty category. As shown in      non-spatial uncertainty communication have found that ver-
past research, aftershock forecast users were most accurate      bal labels can lower perceptions of forecast reliability com-
reading uncertainty information off adjacent displays com-       pared to numeric ranges (Van Der Bles et al., 2019), which
pared to those that used transparency or represented uncer-      might explain the difference in judgments between the un-
tainty implicitly through a forecast interval.                   certainty visualizations.

<a id="p016-b003"></a>

<!-- p016-b003 -->
In the judgment task, there were differences by visual-          Third, differences in judgment patterns between the vi-
ization in how participants judged higher-uncertainty loca-      sualizations may have resulted from differences in how the
tions compared to lower-uncertainty locations. Most users        uncertainty visualizations used color to signify uncertainty.
of the adjacent and transparency visualizations expected the     Higher-uncertainty areas are always marked by darker col-
lower-uncertainty location to have more aftershocks than the     ors in the upper-bound map than lower-uncertainty areas of
higher-uncertainty location. This judgment pattern was so        the same rate level. In contrast, higher uncertainty is marked
consistent that the majority of these participants selected the  by lighter colors in both the adjacent and transparency visu-
lower-uncertainty location in at least 11 of the 12 trials. In   alizations. These differences in color lightness may have af-
contrast, users of the Bounds UV were more likely to expect      fected how participants interpreted higher uncertainty in the
that the higher-uncertainty location would have more after-      visualizations. Previous studies have reported a dark-is-more
shocks, relative to the Adjacent and Transparency UVs.           bias in how people interpret color scales (Silverman et al.,
                                                                 2016; Schloss et al., 2018). Users of the adjacent and trans-
   Users of the Bounds visualization may have had judgment       parency visualizations may have thus perceived the lighter-
patterns that differed from users of the other visualizations    colored zones of high uncertainty as having a lower potential
because Bounds explicitly displays the extremes of the fore-     of aftershocks.
cast distribution rather than its spread; the spread must be
inferred by comparing the lower- and upper-bound maps.           4.2 Effects of rate level
The word uncertainty was also not used in the legend in the
Bounds visualization, and we instructed participants that lo-    While users of the adjacent and transparency visualizations
cations with higher uncertainty can only be identiﬁed by their   had the same patterns of selecting the higher-uncertainty
large color differences between the two maps. In contrast, the   location regardless of its most likely aftershock rate (rate
other uncertainty visualizations explicitly depicted the un-     level), judgment differed by rate level for the Bounds visu-
certainty and required users to infer where high uncertainty     alization. When the compared locations had low rate lev-
could yield extreme outcomes.                                    els (most likely aftershock rate of 0.59 aftershocks per grid
                                                                 cell; yellow color), the majority of participants using the
   There are three potential explanations for why explicitly     Bounds visualization correctly expected more aftershocks at
depicting the extremes rather than the uncertainty could ac-     the higher-uncertainty location, which had the much higher
count for our results. First, consistent with the ﬁndings of     upper bound. That is, in these comparisons, the lower bounds
Nadav-Greenberg et al. (2008), the upper-bound map may           of both locations were of equal color (both yellow), but their
have served as an anchor point that biased users’ perceptions    upper bounds showed a near-maximal color difference (from
towards higher values. Users of the Bounds visualization         yellow to red), indicating the higher-uncertainty location’s
may have expected more aftershocks in higher-uncertainty         potential for much higher rates.
locations because they focused on the worst-case scenario
map (the upper bound) and did not even pay attention to dif-        When the compared locations had medium rate levels
ferences in color to infer the spread.                           (most likely aftershock rate of 1.11 aftershocks per grid

<a id="p016-b004"></a>

<!-- p016-b004 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022               https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1515

<a id="p017-b002"></a>

<!-- p017-b002 -->
cell; middle-orange color), participants’ judgments varied        uncertainty location was slightly more likely to be selected,
between the lower-uncertainty (showing a medium rate in           regardless of visualization (see Table 5). Furthermore, par-
both lower- and upper-bound maps) and higher-uncertainty          ticipant selections were not evenly split when comparing lo-
(showing a low rate in the lower-bound map and a high rate        cations of equal rate and uncertainty, with clear differences
in the upper-bound map) locations. When the compared lo-          by visualization in some trials (see Fig. S6). It is possible
cations had high rate levels (most likely aftershock rate of      that other map-related features that we did not measure could
25.59 aftershocks per grid cell; dark-red color), participants    account for these differences in judgments. Future research
only selected the higher-uncertainty location when the up-        could explore systematically how judgments are affected by
per bound had an extremely high rate (38.51 aftershocks per       map features or location characteristics.
grid cell; brown color; see Fig. 4). In these situations, the
lower-uncertainty location always showed a high rate (dark-       4.4 Judgment conﬁdence and response time
red color) across both lower- and upper-bound maps, indi-
cating that a high number of aftershocks is very likely to oc-    We found only minor differences between visualizations in
cur there. When the upper bound for the higher-uncertainty        user conﬁdence in judgments. Not surprisingly, conﬁdence
location showed an extremely high rate (brown color), par-        ratings were higher when comparing low-uncertainty loca-
ticipants were likely to select it. However, when the upper       tions with different rates than when comparing locations with
bound of the higher-uncertainty location only showed a high       different uncertainties. In general, participants using the fore-
rate (red color) and the lower bound showed a low rate (yel-      cast depicted without uncertainty made judgments between
low color), they almost never selected the higher-uncertainty     locations with different uncertainties with lower conﬁdence
location.                                                         than those using UVs. This suggests that omitting uncer-
                                                                  tainty lowers conﬁdence for judgments between two loca-
   These results indicate that the Bounds visualization led to    tions when uncertainty differs but rate does not. We observed
judgments that recognized the relationship between high un-       higher and less variable conﬁdence ratings for judgments in
certainty and the potential for outcomes that could be worse      favor of the lower-uncertainty location, compared to those
than forecasted. For judgments where the higher-uncertainty       for the higher-uncertainty location, but only for users of the
location was much higher in the upper bound than the lower-       adjacent and transparency visualizations. These designs ap-
uncertainty location, the majority of users of the Bounds         pear to encourage a consistent interpretation of uncertainty,
UV selected the higher-uncertainty location. Users of the         leading lower-uncertainty locations to be conﬁdently associ-
other uncertainty visualizations, who did not see the ex-         ated with more aftershocks. Response time distributions were
tremes explicitly, made the opposite judgment. This differ-       equivalent between visualizations, meaning that no evidence
ence between uncertainty visualizations held even when ac-        was found to suggest visualizing uncertainty increases the
counting for within-participant variability and other potential   time needed for map reading or making comparative judg-
participant-level determinants of judgments. Thus, the esti-      ments. This result mirrors ﬁndings summarized in a review
mated visualization effects held across the sampled popula-       of previous UV evaluations (Kinkeldey et al., 2017).
tion, with respect to the studied covariates.
                                                                  4.5 Limitations and future research
   If highlighting the potential for (even) higher aftershock
rates in cases of high forecast uncertainty is critical for a     Our study sought to examine the effects of UV designs on
decision at hand (for example, in the emergency response          speciﬁc communication needs for aftershock forecast maps.
context), then our results support displaying forecast uncer-     To do so systematically, we had to ﬁx one variable, either the
tainty with maps showing forecast intervals. Where locations      forecasted aftershock rate or its uncertainty, in the Compar-
have the same low uncertainty, the higher-rate location may       ative Judgment task. In real-world decisions, locations must
be interpreted to have more aftershock potential, and where       often be compared where both the rate and uncertainty vary,
locations have the same rate level, the higher-uncertainty lo-    for example, comparing a location of medium rate and low
cation may be interpreted to have more aftershock potential.      uncertainty against one of low rate and high uncertainty. Fu-
In contrast, adjacent and transparency-based displays appear      ture studies should explore these comparisons by system-
to lead to an opposite response to high uncertainty.              atically testing location pairs with meaningful differences,
                                                                  as recommended in prior reviews (Hullman et al., 2018;
4.3 Effects of map features                                       Kinkeldey et al., 2017).

<a id="p017-b003"></a>

<!-- p017-b003 -->
Previous studies have found that risk perception about a loca-       Geographical features, such as roads and landmarks, were
tion can be impacted by its distance to risky areas (Ash et al.,  omitted from our maps in order to avoid potential con-
2014; Mulder et al., 2017). We also found some evidence           founding effects on judgments, as in Nadav-Greenberg et al.
indicating that map features of the trial locations inﬂuenced     (2008). However, omitting these features lowers the similar-
judgments using aftershock forecasts. The model selection         ity between our study and real public forecast communica-
analysis found that when a lower-uncertainty location was         tions, which generally include geographical features. Future
closer to the map’s center or to a high-rate zone, the higher-

<a id="p017-b004"></a>

<!-- p017-b004 -->
https://doi.org/10.5194/nhess-22-1499-2022                        Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
1516  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p018-b002"></a>

<!-- p018-b002 -->
experiments could add standard map layers to visualizations      cation of uncertainty is acceptable, then our results support
and evaluate their effects on interpretations of the forecast    representing uncertainty using forecast intervals. While all
made using an uncertainty visualization. We found some ev-       visualizations were able to convey that higher-rate locations
idence that map features inﬂuenced forecast perception, es-      are sure bets to have more aftershocks when uncertainty is
pecially when locations were compared with the same fore-        low, only the intervals-based design communicated that high-
casted rate and uncertainty. Controlled experiments should       uncertainty locations were potential surprises to have more
target the effects of map features on task response, both with   aftershocks than were forecasted. As this interpretation of
and without additional map layers.                               high uncertainty is consistent with the skewed distribution
                                                                 of aftershock rates, the intervals-based visualization may im-
   Finally, our evaluation experiment combined map-reading       prove judgments or decisions by non-technical users. For ex-
tasks with a single judgment task. As we did not separately      ample, emergency managers rely on aftershock forecasts to
test how accurately visualizations could be read before test-    decide whether to issue a disaster declaration during an af-
ing their effects on judgment, we could not address issues       tershock sequence or not, as in the case of L’Aquila, Italy.
in map reading in the visualizations’ design. This could be      The intervals-based design may help these decisions to be
done in future studies in separate experiments that elucidate    more consistent with the skewed distributions of these fore-
other effects of candidate uncertainty visualizations, espe-     casts. Thus, in a crisis management situation, providing a
cially using tasks that move beyond judgment and towards         pessimistic map may be useful for rapid risk assessment, a
decision-making. For example, if aiding resource allocation      hypothesis which should be tested in future research. Further-
is a communication goal, participants could be asked to al-      more, our results can inform visualizations for other natural
locate search and rescue teams across the map, based on          hazard forecasts that also follow such skewed distributions,
the forecasted rate and its uncertainty. As aftershock and       though this also merits further study.
other natural hazard forecasts are increasingly released via
public portals with interactive capabilities (Marzocchi et al.,  Code and data availability. All code and experimental data
2014), tasks with interactivity can assess how this moder-       needed to produce the experimental results are available at https:
ates an uncertainty visualization design’s effects. A greater    //osf.io/y47sg/?view_only=5436764742984f48b164c89143915f8f
variety of uncertainty visualizations can also be evaluated,     (Schneider et al., 2022).
particularly designs that represent uncertainty using patterns
or other overlays easier to separate from the forecast’s color   Supplement. The supplement related to this article is available on-
than color transparency. Expressing uncertainty in a way that    line at: https://doi.org/10.5194/nhess-22-1499-2022-supplement.
does not use color lightness could investigate whether the
dark-is-more bias or something else affects the interpretation
of high uncertainty.

<a id="p018-b003"></a>

<!-- p018-b003 -->
5 Conclusions and practical implications                         Author contributions. In the following, we use the CASRAI (Con-
                                                                 sortia Advancing Standards in Research Administration) Contribu-
Our experiment found that the three approaches for visual-       tor Roles Taxonomy to categorize author contributions.
izing uncertainty in an aftershock forecast map differed sub-
stantially in their effects on map reading and judgment re-         MS, MM, PG, EAS and NF conceptualized the project. MS,
sponses. These visualizations included one of the most ef-       MM, PG, EAS and NF developed uncertainty visualizations. MS,
fective designs from the visualization literature (the Trans-    NF, MM, PG and EAS conceived the methodology for the experi-
parency visualization) and a newer approach with recent op-      ment and statistical analysis. NF, MS and MM performed the inves-
erational use (the Bounds visualization showing forecast in-     tigation via experimental data collection. MS performed the formal
tervals). Our work suggests several practical implications for   analysis of experimental data. MS wrote the original draft of this
the design of aftershock forecast maps for broad audiences.      paper. MM, NF, PG and EAS reviewed and edited the paper. MM,
If the accurate reading of uncertainty is the most important     PG, EAS and NF supervised the project.
aim (e.g., for technical users who may need the aftershock
forecast distribution as a direct input into their own models),  Competing interests. The contact author has declared that neither
our results support communicating this explicitly and with a     they nor their co-authors have any competing interests.
separate and adjacent map. Map-reading accuracy was high
across all visualizations, but uncertainty was read most ac-     Disclaimer. The views and conclusions contained in this document
curately for adjacent designs, compared to transparency- and     are those of the authors and should not be interpreted as represent-
interval-based designs.                                          ing the opinions or policies of the U.S. Geological Survey. Mention
                                                                 of trade names or commercial products does not constitute their
   If instead the aim is to communicate that higher-             endorsement by the U.S. Geological Survey.
uncertainty locations could lead to more rather than fewer
aftershocks and some inaccuracy in the (implicit) communi-       Publisher’s note: Copernicus Publications remains neutral with

<a id="p018-b004"></a>

<!-- p018-b004 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022               https://doi.org/10.5194/nhess-22-1499-2022

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps  1517

<a id="p019-b002"></a>

<!-- p019-b002 -->
regard to jurisdictional claims in published maps and institutional         hazard upon decision-making under uncertainty, Int. J. Geogr.
afﬁliations.                                                                Inf. Sci., 30, 1377–1404, 2016.
                                                                         Correll, M., Moritz, D., and Heer, J.: Value-Suppressing Uncer-
Acknowledgements. This material is based upon work supported by             tainty Palettes, in: Proceedings of the 2018 CHI Conference on
the United States Geological Survey (grant no. G20AP00061). This            Human Factors in Computing Systems, Montreal, Canada, 21–26
research was also supported by the Hans Ertel Centre for Weather            April 2018, 642 pp., https://doi.org/10.1145/3173574.3174216,
Research, a research network of universities, research institutes and       2018.
the German Weather Service funded by the Federal Ministry of             Crisan, A. and Elliott, M.: How to evaluate an evaluation study?
Transport and Digital Infrastructure, and within the program “Open-         Comparing and contrasting practices in vis with those of other
Access-Publikationskosten”, funded by the German Research Foun-             disciplines: Position paper, in: IEEE Evaluation and Beyond-
dation (project no. 491075472). We gratefully acknowledge the ﬁve           Methodological Approaches for Visualization (BELIV), IEEE,
emergency management ofﬁcials in Washington State, USA, for in-             28–36, 2018.
forming our study; Andrew Michael, Joan Gomberg and Elenka               Deitrick, S. and Edsall, R.: The inﬂuence of uncertainty visualiza-
Jarolimek for checks on visualizations and study design; Maik               tion on decision making: An empirical evaluation, in: Progress in
Messerschmidt and Antonio Amaddio, who custom-built our ex-                 Spatial Data Handling, Springer, 719–738, 2006.
perimental platform; Alexandra Horsley and Jann Wäscher for as-          Doyle, E. E., Johnston, D. M., Smith, R., and Paton, D.: Commu-
sistance with piloting; and numerous colleagues at the Max Planck           nicating model uncertainty for natural hazards: a qualitative sys-
Institute for Human Development, Harding Center for Risk Literacy           tematic thematic review, Int. J. Disast. Risk Re., 33, 449–476,
and University of Washington for fruitful discussions that developed        2019.
this work. We also thank the two reviewers for their thoughtful com-     Fleischhut, N., Herzog, S. M., and Hertwig, R.: Weather literacy in
ments that improved our manuscript.                                         times of climate change, Weather Clim. Soc., 12, 435–452, 2020.
                                                                         Gomberg, J. and Jakobitz, A.: A collaborative user-producer as-
Financial support. The article processing charges for this open-            sessment of earthquake-response products, Tech. rep., US Geo-
access publication were covered by the Helmholtz Centre Potsdam             logical Survey, https://pubs.usgs.gov/of/2013/1103/ (last access:
– GFZ German Research Centre for Geosciences.                               11 April 2022) 2013.
                                                                         Harte, D.: Effect of sample size on parameter estimates and earth-
Review statement. This paper was edited by Maria Ana Baptista               quake forecasts, Geophys. J. Int., 214, 759–772, 2018.
and reviewed by Mary Anne Clive and one anonymous referee.               Hough, S. and Jones, L.: Aftershocks: Are they earthquakes or af-
                                                                            terthoughts?, Eos, 78, 505–508, 1997.
References                                                               Hullman, J., Qiao, X., Correll, M., Kale, A., and Kay, M.: In pursuit
                                                                            of error: A survey of uncertainty visualization evaluation, IEEE
Ash, K. D., Schumann III, R. L., and Bowser, G. C.: Tornado warn-           T. Vis. Comput. Gr., 25, 903–913, 2018.
   ing trade-offs: Evaluating choices for visually communicating         Imperiale, A. J. and Vanclay, F.: Reﬂections on the L’Aquila
   risk, Weather Clim. Soc., 6, 104–118, 2014.                              trial and the social dimensions of disaster risk, Disas-
                                                                            ter Prevention and Management: An International Journal,
Becker, J. S., Potter, S., McBride, S., Wein, A., Doyle, E., and Paton,     https://doi.org/10.1108/DPM-01-2018-0030, 2019.
   D.: When the earth doesn’t stop shaking: How experiences over         Joslyn, S. and Savelli, S.: Communicating forecast uncertainty:
   time inﬂuenced information needs, communication, and inter-              Public perception of weather forecast uncertainty, Meteorol.
   pretation of aftershock information during the Canterbury Earth-         Appl., 17, 180–195, 2010.
   quake Sequence, New Zealand, Int. J. Disast. Risk Re., 34, 397–       Joslyn, S. L. and LeClerc, J. E.: Uncertainty forecasts improve
   411, 2019.                                                               weather-related decisions and attenuate the effects of forecast er-
                                                                            ror, J. Exp. Psychol.-Appl., 18, 126–140, 2012.
Becker, J. S., Potter, S. H., McBride, S. K., H. Doyle, E. E., Gersten-  Kinkeldey, C., MacEachren, A. M., and Schiewe, J.: How to as-
   berger, M. C., and Christophersen, A.: Forecasting for a Frac-           sess visual communication of uncertainty? A systematic review
   tured Land: A Case Study of the Communication and Use of Af-             of geospatial uncertainty visualisation user studies, Cartogr. J.,
   tershock Forecasts from the 2016 M w 7.8 Kaiko¯ura Earthquake            51, 372–386, 2014.
   in Aotearoa New Zealand, Seismol. Res. Lett., 91, 3343–3357,          Kinkeldey, C., MacEachren, A. M., Riveiro, M., and Schiewe, J.:
   2020.                                                                    Evaluating the effect of visually represented geodata uncertainty
                                                                            on decision-making: systematic review, lessons learned, and rec-
Bostrom, A., Anselin, L., and Farris, J.: Visualizing seismic risk and      ommendations, Cartogr. Geogr. Inf. Sc., 44, 1–21, 2017.
   uncertainty: A review of related research, Ann. NY. Acad. Sci.,       Marzocchi, W., Lombardi, A. M., and Casarotti, E.: The establish-
   1128, 29–40, 2008.                                                       ment of an operational earthquake forecasting system in Italy,
                                                                            Seismol. Res. Lett., 85, 961–969, 2014.
Burgeno, J. N. and Joslyn, S. L.: The impact of weather forecast         McBride, S. K., Llenos, A. L., Page, M. T., and Van Der Elst, N.:
   inconsistency on user trust, Weather Clim. Soc., 12, 679–694,            #EarthquakeAdvisory: Exploring discourse between government
   2020.                                                                    ofﬁcials, news media, and social media during the 2016 Bombay
                                                                            Beach Swarm, Seismol. Res. Lett., 91, 438–451, 2020.
Cheong, L., Bleisch, S., Kealy, A., Tolhurst, K., Wilkening, T., and     Meyer, M. and Dykes, J.: Criteria for rigor in visualization design
   Duckham, M.: Evaluating the impact of visualization of wildﬁre           study, IEEE T. Vis. Comput. Gr., 26, 87–97, 2019.

<a id="p019-b003"></a>

<!-- p019-b003 -->
https://doi.org/10.5194/nhess-22-1499-2022                               Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
1518  M. Schneider et al.: Effective uncertainty visualization for aftershock forecast maps

<a id="p020-b002"></a>

<!-- p020-b002 -->
Michael, A. J., McBride, S. K., Hardebeck, J. L., Barall, M., Mar-         Schneider, M., McDowell, M., Guttorp, P., Steel, E. A.,
   tinez, E., Page, M. T., van der Elst, N., Field, E. H., Milner, K. R.,     and Fleischhut, N.: Communicating earthquake risk,
   and Wein, A. M.: Statistical seismology and communication of               OSF Repository [data set], https://osf.io/y47sg/?view_
   the USGS operational aftershock forecasts for the 30 Novem-                only=5436764742984f48b164c89143915f8f, last access:
   ber 2018 M w 7.1 Anchorage, Alaska, Earthquake, Seismol. Res.              11 April 2022.
   Lett., 91, 153–173, 2020.
                                                                           Scholz, R. W. and Lu, Y.: Uncertainty in geographic data on bivari-
Morss, R. E., Lazo, J. K., and Demuth, J. L.: Examining the use of            ate maps: An examination of visualization preference and deci-
   weather forecasts in decision scenarios: Results from a US sur-            sion making, ISPRS Int. J. Geo-Inf., 3, 1180–1197, 2014.
   vey with implications for uncertainty communication, Meteorol.
   Appl., 17, 149–162, 2010.                                               Schorlemmer, D., Werner, M. J., Marzocchi, W., Jordan, T. H.,
                                                                              Ogata, Y., Jackson, D. D., Mak, S., Rhoades, D. A., Gersten-
Mulder, K. J., Lickiss, M., Harvey, N., Black, A., Charlton-Perez,            berger, M. C., Hirata, N., Liukis, M., Maechling, P. J., Strader, A.,
   A., Dacre, H., and McCloy, R.: Visualizing volcanic ash fore-              Taroni, M., Wiemer, S., Zechar, J. D., and Zhuang, J.: The Col-
   casts: Scientist and stakeholder decisions using different graphi-         laboratory for the Study of Earthquake Predictability: Achieve-
   cal representations and conﬂicting forecasts, Weather Clim. Soc.,          ments and priorities, Seismol. Res. Lett., 89, 1305–1313, 2018.
   9, 333–348, 2017.
                                                                           Seipel, S. and Lim, N. J.: Color map design for visualization in ﬂood
Murru, M., Zhuang, J., Console, R., and Falcone, G.: Short-                   risk assessment, Int. J. Geogr. Inf. Sci., 31, 2286–2309, 2017.
   term earthquake forecasting experiment before and during the
   L’Aquila (central Italy) seismic sequence of April 2009, Ann.           Silverman, A., Gramazio, C., and Schloss, K.: The dark is more
   Geophys.-Italy, 57, https://doi.org/10.4401/ag-6583, 2015.                 (dark+) bias in colormap data visualizations with legends, J. Vi-
                                                                              sion, 16, 628–628, 2016.
Nadav-Greenberg, L. and Joslyn, S. L.: Uncertainty forecasts im-
   prove decision making among nonexperts, Journal of Cognitive            Spiegelhalter, D., Pearson, M., and Short, I.: Visualizing uncertainty
   Engineering and Decision Making, 3, 209–227, 2009.                         about the future, Science, 333, 1393–1400, 2011.

<a id="p020-b003"></a>

<!-- p020-b003 -->
Nadav-Greenberg, L., Joslyn, S. L., and Taing, M. U.: The effect of        Thompson, M. A., Lindsay, J. M., and Gaillard, J.-C.: The inﬂu-
   uncertainty visualizations on decision making in weather fore-             ence of probabilistic volcanic hazard map properties on hazard
   casting, Journal of Cognitive Engineering and Decision Making,             communication, Journal of Applied Volcanology, 4, 1–24, 2015.
   2, 24–47, 2008.
                                                                           Van Der Bles, A. M., Van Der Linden, S., Freeman, A. L., Mitchell,
Ogata, Y.: Space-time point-process models for earthquake occur-              J., Galvao, A. B., Zaval, L., and Spiegelhalter, D. J.: Commu-
   rences, Ann. I. Stat. Math., 50, 379–402, 1998.                            nicating uncertainty about facts, numbers and science, Roy. Soc.
                                                                              Open Sci., 6, 181870, https://doi.org/10.1098/rsos.181870, 2019.
Padilla, L. M., Ruginski, I. T., and Creem-Regehr, S. H.: Effects
   of ensemble and summary displays on interpretations of geospa-          Viard, T., Caumon, G., and Levy, B.: Adjacent versus coincident
   tial uncertainty data, Cognitive Research: Principles and Impli-           representations of geospatial uncertainty: Which promote better
   cations, 2, 1–16, 2017.                                                    decisions?, Comput. Geosci., 37, 511–520, 2011.

<a id="p020-b004"></a>

<!-- p020-b004 -->
Pang, A.: Visualizing uncertainty in natural hazards, in: Risk As-         Waldstreicher, J. S. and Radell, D. B.: New Visualization Tech-
   sessment, Modeling and Decision Support, Springer, 261–294,                niques, Veriﬁcation Tools and Results from the NWS Probabilis-
   2008.                                                                      tic Snowfall Experiment, in: 100th American Meteorological So-
                                                                              ciety Annual Meeting, AMS, Boston, MA, USA from 12–16 Jan-
Paolacci, G., Chandler, J., and Ipeirotis, P. G.: Running experiments         uary 2020, 2020.
   on Amazon Mechanical Turk, Judgm. Decis. Mak., 5, 411–419,
   2010.                                                                   Zack, E. S., Kennedy, J., and Long, J. S.: Can nonprobability sam-
                                                                              ples be used for social science research? A cautionary tale, in:
Retchless, D. P. and Brewer, C. A.: Guidance for representing un-             Survey Research Methods, 215–227, 2019.
   certainty on global temperature change maps, Int. J. Climatol.,
   36, 1143–1159, 2016.                                                    Zhuang, J.: Next-day earthquake forecasts for the Japan region gen-
                                                                              erated by the ETAS model, Earth Planets Space, 63, 207–216,
Saichev, A. and Sornette, D.: Power law distributions of seismic              https://doi.org/10.5047/eps.2010.12.010, 2011.
   rates, Tectonophysics, 431, 7–13, 2007.

<a id="p020-b005"></a>

<!-- p020-b005 -->
Schloss, K. B., Gramazio, C. C., Silverman, A. T., Parker, M. L.,
   and Wang, A. S.: Mapping color to meaning in colormap data
   visualizations, IEEE T. Vis. Comput. Gr., 25, 810–819, 2018.

<a id="p020-b006"></a>

<!-- p020-b006 -->
Schneider, M. and Guttorp, P.: Modelling PNW seismicity with
   HIST-ETAS: Towards improved aftershock forecasting, in:
   Workshop on Probability and Statistical Modeling, and Appli-
   cations (Smoegen, Sweden), 2018.

<a id="p020-b007"></a>

<!-- p020-b007 -->
Nat. Hazards Earth Syst. Sci., 22, 1499–1518, 2022                         https://doi.org/10.5194/nhess-22-1499-2022
