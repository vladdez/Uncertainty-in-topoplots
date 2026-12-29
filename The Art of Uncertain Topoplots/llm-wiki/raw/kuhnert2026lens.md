---
id: "kuhnert2026lens"
title: "No Single Lens on Uncertainty: How Decision-Makers Vary in Their Use of Uncertainty in Environmental Maps"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/kuhnert2026lens.pdf"
source_sha256: "80b86447b2115cb90fefe7d87b7ae4ba472adc95ce335b688f2a31846d5699a2"
extraction_format: 1
---

# No Single Lens on Uncertainty: How Decision-Makers Vary in Their Use of Uncertainty in Environmental Maps — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
NO SINGLE LENS ON UNCERTAINTY:
                                        HOW DECISION-MAKERS VARY IN THEIR USE OF UNCERTAINTY

<a id="p001-b002"></a>

<!-- p001-b002 -->
IN ENVIRONMENTAL MAPS

<a id="p001-b003"></a>

<!-- p001-b003 -->
A PREPRINT

<a id="p001-b004"></a>

<!-- p001-b004 -->
arXiv:2612.23475v1 [cs.HC] 15 Dec 2026                 Petra Kuhnert∗                        Sarah Hartman
                                                           CSIRO                                  CSIRO

<a id="p001-b005"></a>

<!-- p001-b005 -->
41 Boggo Road,                         41 Boggo Road,
                                          Dutton Park, QLD 4102 Australia         Dutton Park, QLD 4102 Australia

<a id="p001-b006"></a>

<!-- p001-b006 -->
petra.kuhnert@csiro.au                  sarah.hartman@csiro.au

<a id="p001-b007"></a>

<!-- p001-b007 -->
Sevvandi Kandanaarachchi                         Brodie Oldfield
                                                             CSIRO                                    CSIRO

<a id="p001-b008"></a>

<!-- p001-b008 -->
Research Way,                        26 Pembroke Road,
                                                Clayton, VIC 3168 Australia            Marsfield, NSW 2122 Australia
                                        sevvandi.kandanaarachchi@csiro.au              brodie.oldfield@csiro.au

<a id="p001-b009"></a>

<!-- p001-b009 -->
Lane Harrison                          Carolyn Huston
                                              Department of Computer Science                          CSIRO
                                               Worcester Polytechnic Institute,
                                         100 Institute Road, Worcester 01609 USA                 Research Way,
                                                                                         Clayton, VIC 3168 Australia
                                                    ltharrison@wpi.edu                  carolyn.huston@csiro.au

<a id="p001-b010"></a>

<!-- p001-b010 -->
December 16, 2026

<a id="p001-b011"></a>

<!-- p001-b011 -->
ABSTRACT

<a id="p001-b012"></a>

<!-- p001-b012 -->
Despite growing emphasis on uncertainty quantification for risk-based decision-making, the practical
                                                  value of communicating uncertainty through visualisation in spatial applications remains under-
                                                   explored. While many uncertainty visualisation methods have been proposed, it is unclear how
                                                   effective these visualisations are in professional practice and sense-making, where material must be
                                                   interpreted, judged and acted upon. Using an environmental case study of sediment pollutants in the
                                                   Great Barrier Reef (GBR), we examined expert decision-making using conventional (univariate) and
                                                   uncertainty-aware (bivariate) maps generated with the R package Vizumap. Thirty-nine participants
                                                   from diverse professional roles provided perspectives on how uncertainty information is incorporated
                                                   into decision-making. Quantitative and qualitative responses were analysed using statistical and
                                                   content analysis methods, respectively. Results revealed that visualisation preferences varied among
                                                   respondents, with just over half (54%) reporting that uncertainty information was useful for decision-
                                                   making. Qualitative responses highlighted that cognitive load, decision context, and familiarity with
                                                   statistical concepts impacted decision-making. Preferences also shifted in some instances where
                                                   map patterns were more variable, suggesting that both the characteristics of the visualisation and
                                                   domain knowledge can influence decision-making. Overall, the findings indicate that uncertainty
                                                  visualisations are not interpreted uniformly and that accounting for multiple user perspectives during
                                                  visualisation design may support more informed decision-making.

<a id="p001-b013"></a>

<!-- p001-b013 -->
Keywords bivariate maps · Great Barrier Reef (GBR) · environmental decision-making · pollutants · spatial uncertainty ·
                                        uncertainty visualisation · Vizumap

<a id="p001-b014"></a>

<!-- p001-b014 -->
∗Corresponding author. petra.kuhnert@csiro.au

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p002-b002"></a>

<!-- p002-b002 -->
1 Introduction

<a id="p002-b003"></a>

<!-- p002-b003 -->
Measures of uncertainty are a fundamental component of a statistical analysis and, given the statistical foundations
underlying many Artificial Intelligence (AI) methods [Royal Statistical Society, 2026], uncertainty should be considered
an integral component of AI models. Irrespective of the modelling framework used, uncertainty helps characterise the
accuracy of estimates and identify where data, knowledge, or understanding are limited. Beyond providing insight
into predictive capability, uncertainty is interpreted and negotiated by users, creating an “opportunity for learning and
change" [Spiegelhalter, 2024]. Consequently, the challenge extends beyond quantifying uncertainty to communicating
it effectively. This is particularly important in situations of deep uncertainty, where visualisation approaches can play a
critical role in supporting understanding and decision-making[Hadjimichael et al., 2024].

<a id="p002-b004"></a>

<!-- p002-b004 -->
Uncertainty quantification has been well researched, with many resources providing approaches to uncertainty quantifi-
cation with a focus on decision-making [Sain and Kleiber, 2025, Spiegelhalter, 2024, Lele, 2020]. Bayesian statistical
methods, in particular, are well suited to accommodate uncertainty due to their hierarchical nature and probabilistic
treatment of unknown quantities. As a result, they have been used to solve a wide range of problems across domains
[Gladish et al., 2016]. For example, the Bayesian Hierarchical Model (BHM) provides an effective framework for
integrating process-based models, observational data, prior information, and their associated uncertainties into a unified
predictive probability distribution (posterior distribution) that explicitly accounts for uncertainty at each level of the
hierarchy [Kuhnert, 2017, Gelman et al., 2013]. These features make Bayesian methods particularly valuable in
environmental applications, where observational data may be spatially or temporally incomplete, decision contexts can
be misaligned with available data, and complex interactions result in multiple sources of uncertainty.

<a id="p002-b005"></a>

<!-- p002-b005 -->
Beyond quantifying uncertainty, a key challenge is communicating it in ways that support interpretation and decision-
making by end users. Reviews of uncertainty visualisation have been outlined in Mason et al. [2024] and Kamal et al.
[2021]. While Kamal et al. [2021] discusses the concept of uncertainty and its definitions throughout the literature,
and examines different types of approaches for visually communicating uncertainty, Mason et al. [2024] explores how
a good visualisation can explicitly connect model outcomes to decision-making tasks that are not obscured by the
uncertainty itself. Mason et al. [2024] in particular suggest that uncertainty visualisations should focus on suppressing
uncertainty rather than highlighting it, as most visualisations either treat uncertainty as a variable or statistic, making its
interpretation alongside an estimate difficult to interpret.

<a id="p002-b006"></a>

<!-- p002-b006 -->
In the context of spatial modelling, uncertainty visualisation on maps has been explored as a means of communicating
complex spatial estimates and their associated uncertainty to diverse decision-makers [Lucchesi and Wikle, 2017]. To
support these efforts, a selection of tools has been developed for uncertainty visualisation [Ma and Tanaka, 2026, Mason
et al., 2026, Lucchesi et al., 2021], including Vizumap [Lucchesi et al., 2021]. This R package offers four methods for
visualising uncertainty in spatial data. Among these, the bivariate map visualises predictions and uncertainties together
on a map using a user-selected two-dimensional colour scheme. This approach allows uncertainty to be visualised
alongside the prediction, helping decision-makers interpret both pieces of information simultaneously. The use of this
approach and its influence on the development of subsequent methods suggest that it is gaining traction as a method for
communicating spatial uncertainty on maps [Cameron et al., 2026, Wellington et al., 2023, Das et al., 2022]. This is
an important area of uncertainty communication because while decisions are often made with uncertain information,
how uncertainty is visualised or otherwise communicated can have an impact on decision making [Matzen et al., 2024].
Even in domains where geospatial uncertainty is commonly represented, non-experts can misinterpret the underlying
distributional meaning of the uncertainty [Ruginski et al., 2016].

<a id="p002-b007"></a>

<!-- p002-b007 -->
Despite advances in uncertainty quantification and its visualisation, however, limited attention has been paid to how
uncertainty-aware visualisations like the bivariate map influence expert decision-making. In fact, a recent perspective
has highlighted the challenges associated with decision-making under deep uncertainty [Hadjimichael et al., 2024].
Environmental decision-making often requires choices to be made using incomplete information, imperfect observations
and models with embedded assumptions [Refsgaard et al., 2007]. Risk-based environmental decision-making therefore
requires experts to exercise judgement, critically evaluate evidence and interpret model outputs (including uncertainty)
alongside domain knowledge. Given the central role of expert interpretation in this process, it is important to understand
how uncertainty and its visual representation are incorporated into decision-making. This shift in thinking reframes
communication as sociotechnical in nature [Delacroix et al., 2025], considering statistical representation alongside
professional judgement.

<a id="p002-b008"></a>

<!-- p002-b008 -->
Against this backdrop, this study examines how visual representations of uncertainty influence expert sense-making
in risk-based environmental decision-making. Building on the concepts and development of the Vizumap package
[Lucchesi and Wikle, 2017, Kuhnert et al., 2018, Lucchesi et al., 2021], we conduct an expert user study using a
sediment load prediction case study from a subcatchment of the Great Barrier Reef (GBR) [Gladish et al., 2016]. We

<a id="p002-b009"></a>

<!-- p002-b009 -->
2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p003-b002"></a>

<!-- p003-b002 -->
evaluate how visualising uncertainty on a map alongside predictions using the bivariate mapping approach influences the
decision-making of end users and which features of the visualisation facilitate or hinder their ability to make decisions.

<a id="p003-b003"></a>

<!-- p003-b003 -->
The paper is organised as follows: we begin by outlining the case study in Section 2. Then, in Section 3, we introduce
the design of the user study to elicit both quantitative and qualitative information about how each user made decisions
with and without uncertainty. Section 4 performs an exploratory data analysis of the qualitative responses coupled with
a log-linear model to explore how the bivariate map shapes participants’ decision-making choices. Finally, in Section 5,
we end with a discussion on the implications of our findings more broadly, and consider in Section 6 the sociotechnical
considerations of a decision-maker and how uncertainty communication and sense-making in this context can be used
to inform decisions moving forward.

<a id="p003-b004"></a>

<!-- p003-b004 -->
2 Case Study

<a id="p003-b005"></a>

<!-- p003-b005 -->
2.1 Spatial Distribution of Sediment Runoff from the Upper Burdekin Catchment

<a id="p003-b006"></a>

<!-- p003-b006 -->
The Great Barrier Reef (GBR) is the world’s largest coral reef ecosystem, extending approximately 2,300 kilometres
along Australia’s eastern coast and covering approximately 344,400 square kilometres [UNESCO World Heritage
Centre, n.d.]. Sediment runoff from GBR catchments, particularly during the wet season, can detrimentally impact
marine communities. These impacts can be exacerbated by a range of factors, including natural and anthropogenic
drivers such as weather events (i.e., droughts, floods, cyclones) and land management changes, respectively [Fabricius
et al., 2025, Lewis et al., 2021]. A recent long-term investigation of sediment and nutrient concentration trends revealed
significant non-linear relationships between the two [James et al., 2026]. These trends are likely to reflect the combined
influence of multiple factors over time, including management interventions, climate variability, river flow dynamics
and catchment land-use change. For suspended sediment, concentrations in the Burdekin catchment were estimated to
have declined by an average of 4.5% per year over the 28.5-year study period, indicating a positive response that, if
sustained, should lead to further reductions in sediment concentrations.

<a id="p003-b007"></a>

<!-- p003-b007 -->
Detecting trends in highly variable and dynamic river systems is challenging and requires carefully designed monitoring
programs to ensure sufficient data are collected for robust trend estimation. As Darnell et al. [2012] note, at least 20
years of monitoring data are required to confidently estimate trends in highly variable catchments such as the Burdekin.
Uncertainty is central to this process and, in a spatial context, can complicate assessments of monitoring adequacy
and sampling effectiveness. When communicated visually, uncertainty can provide decision-makers with valuable
additional context, but its interpretation may also be influenced by how the information is presented and perceived
[Kuhnert et al., 2018].

<a id="p003-b008"></a>

<!-- p003-b008 -->
This study focuses on the Upper Burdekin catchment, a subcatchment of the Burdekin catchment in the GBR, where
total suspended sediments (TSS) have been monitored over time to assess potential impacts on the marine environment
[Bainbridge et al., 2014]. We used outputs from a spatio-temporal BHM [Gladish et al., 2016], developed from 20
years of sediment and flow monitoring data and coupled with Source Catchments model outputs [Carr and Podger,
2012] across 411 locations. Using catchment estimates from selected years, we examined how uncertainty can inform
decision-making, particularly when visualised alongside model estimates to guide the prioritisation and placement of
future sampling effort.

<a id="p003-b009"></a>

<!-- p003-b009 -->
2.2 Bivariate Visualisation using Vizumap

<a id="p003-b010"></a>

<!-- p003-b010 -->
Bivariate maps were first proposed in 1975 as a way to jointly communicate information from two explanatory variables
[Meyer et al., 1975]. Their use was limited, with concerns that colour schemes for these bivariate representations
appeared arbitrary, and logical ordering of colours on a map would be difficult to convey uncertainty [Lucchesi and
Wikle, 2017]. Bivariate colour schemes that spanned four or more bins in each direction were not uncommon. Vizumap
[Lucchesi et al., 2021] was developed to alleviate these issues. In the Vizumap bivariate map, only nine colours are
displayed on a 3x3 grid. One axis represents the estimated values, while the other represents the uncertainty. Each cell
on the grid represents a combination of the estimate with the uncertainty. Grid colours are generated by blending two
colours using either additive or subtractive colour mixing, where subtractive mixing produces the results expected from
physical pigments (e.g., blue and yellow produce green). The resulting colours are then assigned to selected bins for
each variable and displayed on a spatial map. Blends of low estimates and low errors appear pale or white in colour,
while high estimates and high errors appear darker in colour. The figure’s legend is then rotated so the lighter colours
appear at the bottom, while darker colours are located at the top, although this could be reversed. Since its publication,
variations of this type of visualisation have been explored [Ma and Tanaka, 2026, Mason et al., 2026].

<a id="p003-b011"></a>

<!-- p003-b011 -->
3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p004-b002"></a>

<!-- p004-b002 -->
3 Methods

<a id="p004-b003"></a>

<!-- p004-b003 -->
We investigated how experts interpret and respond to uncertainty when making risk-based environmental decisions,
using sediment concentrations in the GBR as a motivating case study. Participants completed a decision-making exercise
based on conventional (univariate) and uncertainty-aware (bivariate) representations (Section 3.1). Using statistical
(Section 3.2) and content analysis (Section 3.3) methods, we examined how participants interpreted uncertainty and
incorporated it into decisions.

<a id="p004-b004"></a>

<!-- p004-b004 -->
3.1 Survey for User Study

<a id="p004-b005"></a>

<!-- p004-b005 -->
A survey instrument was designed and implemented using Microsoft Forms, with secure information storage in
accordance with an approved Ethics and Privacy Review (see Section 11), to ensure sensitive and personal information
was handled appropriately. Survey questions targeted both quantitative and qualitative information from participants,
including demographic information, pre-existing familiarity with the GBR, and how visualisations of catchments were
used in decision-making.

<a id="p004-b006"></a>

<!-- p004-b006 -->
A pilot study was conducted with seven colleagues to test the survey and ensure it met the study aims. From the
pilot, we received feedback indicating the need to better clarify the catchment regions being considered, given the
overall visual complexity of the information, regions, and sub-regions. This led to the inclusion of a grey-scale
labelled map of the regions. We also received suggestions around the use of the Coblis colour blindness simulator
(https://www.color-blindness.com/coblis-color-blindness-simulator/) to test different perceptions of colour. The authors
incorporated feedback into a final version of the survey (see Supplementary Information A).

<a id="p004-b007"></a>

<!-- p004-b007 -->
Before commencing the survey, participants undertook three short tutorials designed to familiarise themselves with the
prioritisation task. Tutorials A and B introduced the bivariate colour scheme using a fictitious ice-cream sales dataset,
while Tutorial C required participants to rank sales locations on a map spatially. Participants were then introduced to
the GBR case study, including the role of TSS in reef health and the importance of sampling to monitor changes in TSS
across catchments and through time.

<a id="p004-b008"></a>

<!-- p004-b008 -->
Following this introduction, participants viewed ten stimulus maps of the Upper Burdekin subcatchment (Figures 1
and 2). The visualisations used predictions of TSS and their associated uncertainty estimates that were estimated in
Gladish et al. [2016] for the years 1992/1993, 1999/2000, 2001/2002, 2002/2003 and 2005/2006. Each reporting year
spanned the start of July to the end of June of the following year and represented an Australian financial year. For each
stimulus, participants were asked to rank five predefined regions (A-E) according to where future funding for water
quality sampling should be prioritised. The stimulus set included one univariate and one bivariate map for each of the
five years.

<a id="p004-b009"></a>

<!-- p004-b009 -->
To examine the role of contextual factors such as domain expertise and familiarity with statistical methods, the task
intentionally did not define an objectively correct ranking for each year. Participant ranking priorities could therefore
depend on their interpretation of predicted TSS, uncertainty, and domain knowledge. Thus, the study examines how
rankings differed between representations rather than ranking against a “correct" answer.

<a id="p004-b010"></a>

<!-- p004-b010 -->
TSS estimates were presented to respondents in two formats (Figures 1 and 2): a univariate, single graduated colour
representing the TSS estimates only (left panel), and a bivariate colour scheme representing TSS estimates and
uncertainty (right panel). The univariate map used a graduated scale of white (low TSS) to red (high TSS), while
the bivariate map blended colours representing the TSS estimate (white to blue) and associated uncertainty (white
to orange) as depicted by the 3×3 rotated legend. These colours were chosen using a popular colour blindness tool
(https://www.color-blindness.com/coblis-color-blindness-simulator/). Numerous bivariate colour combinations and
maps were generated using Vizumap, and each of these was assessed using the colour blindness simulator, assessing
the ability to differentiate at least some visual information for a number of different forms of colour blindness. The
blue-yellow to green colour scheme was selected as it offered at least some ability to discriminate between all referenced
types of colour blindness according to the tool.

<a id="p004-b011"></a>

<!-- p004-b011 -->
After ranking the stimulus maps, participants provided free text feedback on the usefulness of uncertainty information
in their decision-making, the logic they used to determine sampling priorities, and whether this logic changed over the
course of the study. Lastly, respondents were asked for any further comments.

<a id="p004-b012"></a>

<!-- p004-b012 -->
Participants were recruited using snowball sampling, starting with the authors’ network and extending to public
advertisements placed on LinkedIn, where interested participants could contact the lead author to participate in the study.
Surveys were sent out in two streams over the course of approximately three months to ensure participants had ample
time to respond. Follow-up emails were also sent to ensure engagement with as many participants as possible. In total,
39 participants were recruited. All participants completed ten within-subject trials comprising five years crossed with

<a id="p004-b013"></a>

<!-- p004-b013 -->
4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
No Single Lens on Uncertainty                             A PREPRINT

<a id="p005-b002"></a>

<!-- p005-b002 -->
(a) 1992/1993 - Univariate     (b) 1992/1993 - Bivariate

<a id="p005-b003"></a>

<!-- p005-b003 -->
(c) 1999/2000 - Univariate     (d) 1999/2000 - Bivariate

<a id="p005-b004"></a>

<!-- p005-b004 -->
(e) 2001/2002 - Univariate     (f) 2001/2002 - Bivariate

<a id="p005-b005"></a>

<!-- p005-b005 -->
Figure 1: The map stimulus included in the survey showing TSS estimates (left) and estimates with uncertainty (right),
1992 to 2001.

<a id="p005-b006"></a>

<!-- p005-b006 -->
5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
No Single Lens on Uncertainty                          A PREPRINT

<a id="p006-b002"></a>

<!-- p006-b002 -->
(a) 2002/2003 - Univariate  (b) 2002/2003 - Bivariate

<a id="p006-b003"></a>

<!-- p006-b003 -->
(c) 2005/2006 - Univariate  (d) 2005/2006 - Bivariate

<a id="p006-b004"></a>

<!-- p006-b004 -->
Figure 2: The map stimulus included in the survey showing TSS estimates (left) and estimates with uncertainty (right),
2002 to 2005.

<a id="p006-b005"></a>

<!-- p006-b005 -->
two map types. Participants were randomly assigned to begin with either a bivariate (Experiment A, 22 participants) or
univariate (Experiment B, 17 participants) map. Random assignment helped minimise potential bias arising from initial
map presentation. Microsoft Forms does not allow for randomisation of question order for a subset of the survey, so
participants in each experiment responded to the ten stimuli in the same order.

<a id="p006-b006"></a>

<!-- p006-b006 -->
3.2 Statistical Analysis

<a id="p006-b007"></a>

<!-- p006-b007 -->
The statistical analysis consisted of an initial exploratory data analysis to examine the range of respondents surveyed
and visual representations of their region preferences, followed by a formal investigation of map preferences using a
log-linear regression model accompanied by formal testing to explore differences in preference rankings.
An exploratory data analysis compared participant preferences across map years to determine whether maps showing
uncertainty were preferred over univariate map representations when making decisions. Heatmaps were created to
visually compare participant preferences of regions between the bivariate and univariate maps. The average changes in
participants’ rankings between the bivariate maps and univariate maps across the five study years were obtained by
calculating preference change matrices for each participant and averaging them across all participants.
Then, a paired comparison method to analyse participant preferences for each of the five maps in the survey was
investigated. We used the Bradley-Terry model [Bradley and Terry, 1952] to fit a basic comparison model for each map,

<a id="p006-b008"></a>

<!-- p006-b008 -->
6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
No Single Lens on Uncertainty                        A PREPRINT

<a id="p007-b002"></a>

<!-- p007-b002 -->
explore differences (if any) in mapping preferences, and, in particular, determine whether the bivariate mapping scheme
that conveyed uncertainty led to a different ordering or spacing between the estimated worth rankings.

<a id="p007-b003"></a>

<!-- p007-b003 -->
In this paired-comparison approach, we used a preference method detailed in Hatzinger and Dittrich [2012] to evaluate
the ranked responses, where they use a pattern approach from Francis et al. [2010] for ranking. This approach occurs
in a log-linear modelling framework to compare participant preferences and estimate an overall ‘worth’ ranking for
each choice. Each rank response is converted to a pattern y = (y12, y13, . . . , yJ−1,J ) where yij denotes 1 if object i is
preferred to object j and −1 otherwise [Francis et al., 2010]. The probability

<a id="p007-b004"></a>

<!-- p007-b004 -->
∏︂
                                           P (y) = P (y12, y13, . . . , yJ−1J ) = P (yij)

<a id="p007-b005"></a>

<!-- p007-b005 -->
i<j

<a id="p007-b006"></a>

<!-- p007-b006 -->
where

<a id="p007-b007"></a>

<!-- p007-b007 -->
(︃ πi )︃(1+yij )/2 (︃ πj )︃(1−yij )/2  (︃ √πi )︃yij
       P (Yij = yij |πi, πj ) = πi + πj     πi + πj = cij √πj , (1)

<a id="p007-b008"></a>

<!-- p007-b008 -->
is modelled using maximum likelihood estimation techniques inside the prefmod R package [Hatzinger and Maier,
2025]. The quantity cij in equation (1) does not depend on yij. The latent parameters πi and πj are called the worth
parameters, denoting the intrinsic worth of options i and j. A higher worth parameter is associated with a stronger
preference or ranking for the associated choice, and the space between rankings can be (loosely) interpreted to convey
the relative distance between preferences. The sum of the worth rankings is constrained to sum to 1, so that an increase
in one worth parameter induces a reduction in the other parameters in order to meet the constraint. Despite this, the
spread between worth estimates for each region indicates a clearer consensus for the ranking order. For example,
relatively clustered worth rankings of similar value indicate a smaller difference between preference choices than those
with a larger spacing.

<a id="p007-b009"></a>

<!-- p007-b009 -->
The R prefmod package [Hatzinger and Maier, 2025] was used to perform the analysis and compute the worth estimates
resulting from each participant’s relative preference, which can be visualised to identify preference changes between
the univariate and bivariate mapping schemes. In addition, we explored whether having familiarity with the GBR led
to changes in region ordering for the different maps. For preferences reported for each map year, we conducted a
likelihood ratio test to compare whether a single common worth vector describes the preference pattern equally well
across univariate and bivariate maps (the null hypothesis, H0), against the alternative, H1, where at least one region’s
estimated worth differs across the two map types. The missing data strategy was to use only complete responses,
excluding responses with any missing values. This resulted in 38 preferences that were analysed for this study.

<a id="p007-b010"></a>

<!-- p007-b010 -->
3.3 Content Analysis

<a id="p007-b011"></a>

<!-- p007-b011 -->
A content analysis [Hsieh and Shannon, 2005] was performed on the four free text survey questions to identify patterns
in the decisions participants made when prioritising regions for funding in the GBR. This analysis involved creating
a codebook of parent themes that related to how participants selected regions within maps and navigated between
having uncertainty explicitly visualised or not to assist with their choices. Parent themes and their sub-themes are
shown in Appendix B and covered topics such as concept and usability, catchment and statistical concepts, and visuals,
comprising in total 36 sub-themes that text could be coded into. We opted for a manual process in identifying text that
aligned with each theme and sub-theme, where two assessors independently rated the text for each of the questions. On
completion of each independent assessment, assessors came together to discuss and adjust codes and definitions for
consistency. Exploratory analyses were then conducted to uncover any strong relationships in the types of responses
received. These analyses included simple tabulations of sub-themes and themes to look for strong alignment.

<a id="p007-b012"></a>

<!-- p007-b012 -->
4 Results

<a id="p007-b013"></a>

<!-- p007-b013 -->
A statistical analysis (Section 4.1) and content analysis (Section 4.2) were conducted on responses from 38 participants
who ranked regions (A-E) across ten maps. Of these participants, 15 reported familiarity with the GBR, 34 held a
university degree, and 24 possessed a graduate qualification or higher. Respondents were drawn from a range of sectors,
including Academia/Research and Government Research (29), Government Non-research (5), Consulting (2), and
other industries (2). Reported roles included research scientist, climate scientist, statistician, and managerial positions.
Survey completion time averaged approximately 28 minutes. Participant comprehension of the tutorial material was
high, with 36 out of 38 (94.7%) participants correctly answering Tutorial C (Supplementary A).

<a id="p007-b014"></a>

<!-- p007-b014 -->
7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p008-b002"></a>

<!-- p008-b002 -->
4.1 Statistical Analysis

<a id="p008-b003"></a>

<!-- p008-b003 -->
4.1.1 Exploratory Data Analysis

<a id="p008-b004"></a>

<!-- p008-b004 -->
Heatmaps (Figure 3) summarise changes in participants’ rankings between the bivariate and corresponding univariate
maps across the five study years. For each heatmap, the x-axis shows rankings assigned using the bivariate map, while
the y-axis shows rankings assigned using the univariate map. Rankings range from 1 to 5, where 1 represents the highest
priority region and 5 the lowest priority for further water quality sampling. Cells on the diagonal indicate that a region
received the same ranking under both map types, while off-diagonal cells indicate a change in ranking following the
inclusion of uncertainty information. Darker colours represent a higher proportion of participants assigning a particular
combination of rankings. For example, if a participant’s first-ranked preference in the bivariate map became their
third-ranked preference in the univariate map, then the (1, 3) cell would take the value 1, while all other cells in that row
would be 0. If rankings were identical across map types for all participants, all observations would lie on the diagonal,
indicating complete agreement between the univariate and bivariate rankings.

<a id="p008-b005"></a>

<!-- p008-b005 -->
In Figure 3, the degree of agreement between bivariate and univariate preferences varies across survey years. In
the 2001/2002 financial year (Figure 3 (2001/2002)), there is strong agreement between the two sets of rankings, as
indicated by the concentration of colour along the diagonal. In contrast, the 1992/1993 results (Figure 3 (1992/1993))
exhibit agreement primarily for the first-ranked preference, with substantial shifts among the remaining rankings. The
1999/2000 financial year results (Figure 3 (1999/2000)) show that the highest and lowest ranked preferences remain
largely unchanged, whereas the intermediate rankings display greater movement between the bivariate and univariate
responses. These maps indicate differences among participants across the years and map types.

<a id="p008-b006"></a>

<!-- p008-b006 -->
Figure 3: Heatmaps illustrating the average participant association between rankings assigned to regions using bivariate
(x-axis) and univariate (y-axis) maps in each financial year (1992/1993, 1999/2000, 2001/2002, 2002/2003, and
2005/2006). Diagonal cells indicate agreement in rank between the map types, while off-diagonal cells indicate
changes in ranking with/without inclusion of uncertainty information. Darker colours represent a higher proportion of
participants assigning a given pair of rankings. Rankings increase from 1 to 5, where 1 represents the most preferred
region and 5 the least preferred for prioritisation for further water quality sampling.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Given the GBR focus of the case study, we were interested in whether domain context influenced participants’ ranking
behaviour. Specifically, we explored whether familiarity with the GBR and sediment transport processes affected
how participants interpreted and ranked the maps. Figure 4 presents heatmaps of ranking preferences across years,
grouped according to participants’ self-reported familiarity with the GBR. The top row represents participants who
reported familiarity with GBR-related concepts (16/39), whereas the bottom row represents participants who reported
no familiarity with these topics.

<a id="p008-b008"></a>

<!-- p008-b008 -->
Clear differences emerge between these two groups. Participants familiar with the GBR produced ranking patterns that
closely resemble those observed in Figure 3, but with a more pronounced diagonal, indicating stronger agreement in
ranking preferences. In contrast, participants with limited GBR familiarity exhibited less distinct diagonal patterns,
with greater colour intensity in off-diagonal cells, reflecting increased variability in rankings. While the highest ranked
preference in each year remained relatively consistent across both groups, there was notably less agreement in the
ordering of the intermediate preferences among less familiar participants. This is especially evident in 2002/2003
(Figure 4 (2002/2003)), where the diagonal is lighter, and rankings are more dispersed across alternative positions.
These findings suggest that familiarity with the GBR may influence participants’ ability to interpret and infer patterns
from the map stimuli, leading to greater consistency in rankings among those with relevant domain knowledge.

<a id="p008-b009"></a>

<!-- p008-b009 -->
8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p009-b002"></a>

<!-- p009-b002 -->
Figure 4: Heatmaps illustrating the average participant association between rankings assigned to regions using bivariate
(x-axis) and univariate (y-axis) maps for each study year (1992/1993, 1999/2000, 2001/2002, 2002/2003, and 2005/2006)
based on GBR familiarity.

<a id="p009-b003"></a>

<!-- p009-b003 -->
4.1.2 Log-linear Analysis

<a id="p009-b004"></a>

<!-- p009-b004 -->
Building on the exploratory data analysis, we formally evaluated whether the inclusion of uncertainty information
and participants’ GBR familiarity influenced regional ranking preferences. Using the log-linear model described in
Section 3 and implemented through the prefmod R package, five nested models were fit to the survey data for each
map: (i) a model with no covariate effects, (ii) a model including map type only, (iii) a model including GBR familiarity
only, (iv) an additive model containing both covariates, and (v) a model including both covariates and their interaction.
Likelihood ratio tests were used to compare nested models. The interaction between map type and GBR familiarity
was first assessed by comparing the additive and interaction models. Where the interaction was not significant, the
significance of each main effect was evaluated by comparing the additive model with the corresponding single-covariate
model.

<a id="p009-b005"></a>

<!-- p009-b005 -->
Table 1 presents the likelihood ratio tests examining the effects of map type and GBR familiarity on regional preferences
for each financial year. No significant interaction between map type and GBR familiarity was detected for any year,
suggesting that the influence of map type on regional preferences did not differ according to participants’ familiarity
with the GBR. However, significant main effects were observed for some years, indicating that both the inclusion of
uncertainty information and participants’ self-reported GBR familiarity were associated separately with changes in
ranking preferences.

<a id="p009-b006"></a>

<!-- p009-b006 -->
Figure 5 presents worth estimates from models examining the effect of map type (univariate or bivariate) on regional
preferences for each study year. The worth estimates indicate changes in preferences between map types for the
1992/1993 and 2005/2006 maps. For 1992/1993, the separation between worth estimates was greater for the highest-
ranked region under the bivariate map than under the univariate map, suggesting stronger discrimination among
preferences when uncertainty information was included. For 2005/2006, larger differences in worth estimates were
evident among regions B, C, and E. Across all years, the highest-ranked region remained relatively stable, while
differences between map types were more apparent in the ordering and relative separation of worth estimates for the
remaining regions.

<a id="p009-b007"></a>

<!-- p009-b007 -->
Figure 6 presents worth estimates from the log-linear analysis stratified by participants’ self-reported familiarity with
the GBR. Across all years, the spread of worth estimates among the five regions was generally larger for participants
familiar with the GBR (0.04-0.59) than for those without GBR familiarity (0.09-0.39), indicating stronger differentiation
between regions for those who were familiar. Instances of explicit switching of region ordering preference were visible
in 1992/1993 and 2005/2006. A notable difference occurred in 2005/2006, where participants familiar with the GBR

<a id="p009-b008"></a>

<!-- p009-b008 -->
9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
No Single Lens on Uncertainty                                       A PREPRINT

<a id="p010-b002"></a>

<!-- p010-b002 -->
Table 1: Likelihood ratio tests for (1) the effects of map type, and (2) the effects of map type and GBR familiarity on
regional preferences for each year.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Year  Effect                            χ2   p

<a id="p010-b004"></a>

<!-- p010-b004 -->
Map type × Familiarity 3.89 0.421

<a id="p010-b005"></a>

<!-- p010-b005 -->
1992/1993 Map type (additive)           16.0 <0.001 ***
                Familiarity (additive)  19.2 <0.001 ***

<a id="p010-b006"></a>

<!-- p010-b006 -->
Map type × Familiarity 2.21 0.697

<a id="p010-b007"></a>

<!-- p010-b007 -->
1999/2000 Map type (additive)           2.02 0.733
                Familiarity (additive)  13.0 0.011 *

<a id="p010-b008"></a>

<!-- p010-b008 -->
Map type × Familiarity 4.55  0.337
2001/2002 Map type (additive) 6.25           0.181
                                             0.269
                Familiarity (additive) 5.18

<a id="p010-b009"></a>

<!-- p010-b009 -->
Map type × Familiarity 1.59 0.811

<a id="p010-b010"></a>

<!-- p010-b010 -->
2002/2003 Map type (additive)           4.46 0.347
                Familiarity (additive)  20.4 <0.001 ***

<a id="p010-b011"></a>

<!-- p010-b011 -->
Map type × Familiarity 1.25 0.869

<a id="p010-b012"></a>

<!-- p010-b012 -->
2005/2006 Map type (additive)           16.5 <0.001 ***
                Familiarity (additive)  16.5 <0.001 ***

<a id="p010-b013"></a>

<!-- p010-b013 -->
Note. Map type × familiarity tests the full interaction model against

<a id="p010-b014"></a>

<!-- p010-b014 -->
the additive model (map type + familiarity); a significant interaction

<a id="p010-b015"></a>

<!-- p010-b015 -->
indicates the effect of map type differs by GBR familiarity, and the

<a id="p010-b016"></a>

<!-- p010-b016 -->
additive-model Map type and Familiarity rows below it should not be

<a id="p010-b017"></a>

<!-- p010-b017 -->
interpreted as independent effects in that case (marked ‘—’). Map

<a id="p010-b018"></a>

<!-- p010-b018 -->
type (additive) and Familiarity (additive) test each term’s contribution

<a id="p010-b019"></a>

<!-- p010-b019 -->
within the additive model, holding the other covariate’s effect in the
model. All tests have 4 degrees of freedom. ∗p < .05, ∗∗p < .01,
∗∗∗p < .001.

<a id="p010-b020"></a>

<!-- p010-b020 -->
assigned the highest worth to region A, whereas those without GBR familiarity showed little distinction between regions
A and D.

<a id="p010-b021"></a>

<!-- p010-b021 -->
4.2 Content Analysis

<a id="p010-b022"></a>

<!-- p010-b022 -->
We conducted a content analysis, as described in Section 3.3, of the free-text survey data to explore synergies among
respondents in terms of their appetite for including uncertainty in decision-making, as well as their receptiveness to
having uncertainty visualised on a map to aid decision-making activities. The text fields from four questions focused
on the usefulness of the uncertainty information being visually displayed on maps (Question 1), the logic used for
ordering maps with and without uncertainty (Question 2), if and how the logic of ordering changed throughout the
survey (Question 3), and any comments relating to the mapping exercise and study (Question 4). Using the codebook
shown in Appendix B, we systematically analysed the free text fields and summarised the results in Table 2. For each
question, this table highlights the leading parent codes related to the content shared and the percentage of responses for
each code used to help identify common themes and synergies. Figure 7 shows the parent code associations for each
question, which were computed using Kendall’s rank correlation coefficient to determine the association between codes
within parent themes. Cells in each image are coloured according to a graduated colour scheme (red to blue), where red
represents a correlation of -1 and blue represents a correlation of 1. Blank regions in the heatmap indicate where no
instances of the parent code were identified in the text-based response to the question.

<a id="p010-b023"></a>

<!-- p010-b023 -->
The top themes elicited by the first question – the usefulness of uncertainty information when making decisions
– concentrated on statistical concepts (S: S2), usability and cognitive capability when presented with a bivariate
map incorporating uncertainty (C: C1), and decision focus when presented with these maps (D: D1). Sentiments
around uncertainty, decision relevance, and where to place more effort dominated conversations, with comments like
“Uncertainty values are integral to good decision making" and “One needs to sample in regions of high uncertainty
to reduce the uncertainty", indicating that having uncertainty information provides a useful perspective. This was
echoed in quantitative responses around the usefulness of uncertainty, where 21 participants (54%) said uncertainty was
extremely useful for decision-making, with 7 (18%) indicating it was moderately useful. The remainder of participants
indicated that uncertainty was either somewhat useful or not useful at all, with response rates of 9 (23%) and 2 (5%),

<a id="p010-b024"></a>

<!-- p010-b024 -->
10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p011-b002"></a>

<!-- p011-b002 -->
(a)      (b)                        (c)

<a id="p011-b003"></a>

<!-- p011-b003 -->
(d)      (e)                        (f)

<a id="p011-b004"></a>

<!-- p011-b004 -->
Figure 5: Results from the Bradley-Terry log-linear analysis showing worth estimates ((b)-(f)) for rankings of regions
shown in (a) relating to each map type only. Regions with higher worth estimates suggest stronger choices, while
smaller estimates suggest that region choices were lower in priority. Regions that appear close together suggest that
participants ranked regions similarly.

<a id="p011-b005"></a>

<!-- p011-b005 -->
(a)      (b)                        (c)

<a id="p011-b006"></a>

<!-- p011-b006 -->
(d)      (e)                        (f)

<a id="p011-b007"></a>

<!-- p011-b007 -->
Figure 6: Results from the Bradley-Terry log-linear analysis showing worth estimates ((b)-(f)) for rankings of regions
shown in (a) relating to GBR familiarity only. Regions with higher worth estimates suggest stronger choices, while
smaller estimates suggest that region choices were lower in priority. Regions that appear close together suggest that
participants ranked regions similarly.

<a id="p011-b008"></a>

<!-- p011-b008 -->
11

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
No Single Lens on Uncertainty                       A PREPRINT

<a id="p012-b002"></a>

<!-- p012-b002 -->
Table 2: Summary of content captured for each of the four questions using the codebook parent codes set out in

<a id="p012-b003"></a>

<!-- p012-b003 -->
Appendix B. For each question, the table reports the number of mentions for each parent code and the percentage of all

<a id="p012-b004"></a>

<!-- p012-b004 -->
codes assigned to that question that were attributed to that parent code.

<a id="p012-b005"></a>

<!-- p012-b005 -->
Parent Codes                    Q1: Usefulness Q2: Logic Q3: Change Q4: Comments

<a id="p012-b006"></a>

<!-- p012-b006 -->
Cognitive Load & Usability (C)  55 (22%) 16 (7%) 21 (33%)                           40 (30%)

<a id="p012-b007"></a>

<!-- p012-b007 -->
Location (L)                    18 (7%) 27 (12%)                           3 (3%)   7 (5%)

<a id="p012-b008"></a>

<!-- p012-b008 -->
Other Factors (F)               4 (2%)   5 (2%)                            2 (3%)   0 (0%)

<a id="p012-b009"></a>

<!-- p012-b009 -->
Catchment Concepts (K)          16 (6%) 24 (11%)                           3 (5%)   8 (6%)

<a id="p012-b010"></a>

<!-- p012-b010 -->
Statistical Concepts (S)        76 (30%) 81 (37%) 15 (23%)                          27 (20%)

<a id="p012-b011"></a>

<!-- p012-b011 -->
Visuals (V)                     24 (9%) 28 (13%) 13 (20%)                           36 (27%)

<a id="p012-b012"></a>

<!-- p012-b012 -->
Decision (D)                    35 (14%) 30 (14%)                          7 (11%)  6 (5%)

<a id="p012-b013"></a>

<!-- p012-b013 -->
Why or Purpose (W)              21 (8%)  6 (3%)                            0 (0%)   4 (3%)

<a id="p012-b014"></a>

<!-- p012-b014 -->
Optimisation (O)                4 (2%)   3 (1%)                            0 (0%)   4 (3%)

<a id="p012-b015"></a>

<!-- p012-b015 -->
respectively. Comments that aligned with these responses tended to ask for more information, claiming that it would be
“better to make more informed choices about funding", or felt confused as they “could not figure out how to best use
the uncertainty information ...", while others commented on the need to address colours as “the colour blending [was]
not very intuitive". Figure 7(a) visualises the associations between parent codes for this question and highlights some
degree of positive association between codes reflecting decisions (D), optimisation (O), and the why or purpose (W)
surrounding decisions (τ ∼ 0.3). Statistical concepts were also often noted with the why/purpose (τ ∼ 0.3), while
location (L) was often associated positively with catchment knowledge (K) or decision-making concepts (D) (τ ∼ 0.3).
Cognition and usability (C) was slightly negatively associated with decision-making (D) (τ ∼ −0.2), along with map
visuals (V) and the purpose of the decision-making (W) (τ ∼ −0.3), possibly reflecting some confusion in how to make
decisions.

<a id="p012-b016"></a>

<!-- p012-b016 -->
Themes captured by the second question – the logic used in ranking regions of the Upper Burdekin – largely centred
around statistical concepts (S: S1,S2) including uncertainty and associated summary statistics to characterise it, with
some mentions around visuals (V: V1), particularly around colour, decision making (D: D1), catchment concepts (K:
K3) and location (L) (Table 2). These associations (τ ranged between 0.2 and 0.4) were also noted in Figure 7(b),
reflecting comments from participants that went into specific details about their logic e.g. “High uncertainty first, ...
higher volumes (less white) presuming that smaller values are easier to measure ... and need less monitoring", or they
“assumed increased variability around higher TSS" required “higher sampling effort ... to reduce uncertainty".

<a id="p012-b017"></a>

<!-- p012-b017 -->
Only seven parent codes were mentioned in responses to the third question – whether the logic of ordering changed
from the first assessment to the last (Table 2). Across all responses, 23 participants (59%) indicated that their logic did
not change or did not think it changed. Of the codes represented, three dominated the conversations: cognitive load and
clarity (C: C2,C3), statistical concepts (S:S1,S2), and visuals (V: V1,V7), with some reference to decision-making (D:
D1). Figure 7(c), amplifies these themes, showing strong positive associations (τ ranged between 0.38 and 0.45). Those
who provided information“questioned whether [they] applied a consistent approach across each graph", indicated that
the activity was a “guessing game", or that while the“2 colours made the assessment easier", the “multicolours provided
nuance so [it] took longer to decide", therefore hinting at considerable cognitive load related to interpreting colours
for decision-making and therefore potentially leading to a change in logic. Others were quite clear in their response,
indicating that “without the uncertainty rating, [they] just chose areas which had the highest TSS measured ... However,
the uncertainty rating made it clear where the data was unreliable and more sampling would be needed".

<a id="p012-b018"></a>

<!-- p012-b018 -->
The final question – whether participants had any further comments or thoughts – elicited responses of improvement
and recommendations relating to colour schemes, needing feedback, suggestions of other measures of uncertainty
that could be considered, in addition to suggestions for improvements relating to the survey itself. Themes that were
captured as a result were naturally around a participant’s cognitive load and usability (C: C2,C6), statistical concepts
(S: S1-S3) and visuals (V: V1,V8) (Table 2), leading to very high associations shown in Figure 7(d), which ranged
between 0.2 to 0.73. Notably, one comment voiced concerns about visual impairments relating to the colour scheme
used, suggesting alternative colour schemes and representations that could be offered.

<a id="p012-b019"></a>

<!-- p012-b019 -->
5 Discussion

<a id="p012-b020"></a>

<!-- p012-b020 -->
This study presents a unique vantage point into the efficacy of uncertainty visualisations in the decision-making process
of environmental experts.

<a id="p012-b021"></a>

<!-- p012-b021 -->
12

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
No Single Lens on Uncertainty                      A PREPRINT

<a id="p013-b002"></a>

<!-- p013-b002 -->
Was it useful to have uncertainty information      What logic did you use for each type of graph
when making decisions? (9 codes)                   to determine the ordering? (9 codes)

<a id="p013-b003"></a>

<!-- p013-b003 -->
(a)                                                (b)
                                                   Any further comments or thoughts? (8 codes)
Did the logic of your ordering change from
your first assessment to your last? (7 codes)

<a id="p013-b004"></a>

<!-- p013-b004 -->
(c)                                                (d)

<a id="p013-b005"></a>

<!-- p013-b005 -->
Figure 7: Association heatmaps showing the relationships between parent codes for each question where a text-based
response was captured. The associations are visualised as a heatmap using a graduated colour scheme from red (negative
associations) to blue (positive associations), where darker shades of blue and red indicate associated parent codes in
either a positive or negative direction, respectively. Blank regions of figures indicate where no instances of the parent
code were identified in the text-based response to the question.

<a id="p013-b006"></a>

<!-- p013-b006 -->
13

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p014-b002"></a>

<!-- p014-b002 -->
The results point to the nuanced reality of real-world decision-making; there is no single lens on uncertainty. Decision-
makers in real-world settings must operate in the grey, and they do not engage with uncertainty in a homogeneous
way, even within industries or roles. The results of this study reinforce the conclusion that uncertainty visualisations
do not have a uniform effect on decision-making, and provide insight into how to support decision-makers faced
with nuanced decisions. The Bradley-Terry log-linear models showed that including uncertainty in the visualisation
influenced participants’ decisions, although the effect was not uniform. These models also indicated that perceived
domain expertise was associated with differences in regional preferences. However, the interaction between these two
factors was not significant, suggesting that the effect of uncertainty on prioritisation was broadly consistent across
participants, regardless of their level of GBR knowledge. Changed decisions occurred most often for those selections
after the first ranked; participants seemed to have clarity about the highest priority region, but once it came to making
subsequent prioritisation, decision-making was less clear, particularly if uncertainty was included on a map.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Using the log-linear analysis results, the years with the most significant preferential differences relating to map type
were 1992/1993 and 2005/2006. When GBR familiarity was considered, additional differences emerged for 1999/2000
and 2002/2003. For many of the maps, the differences noted were in terms of the size of the worth estimates, with
GBR familiarity showing larger differences between worth estimates, indicating quite clear separation between ranking
preferences. In the case of 2005/2006, those participants who were familiar with the GBR prioritised region A for
further sampling, followed by region D, while those not familiar showed some doubt in whether it was A or D. As
highlighted in Kuhnert et al. 2018, sediment generation across the Upper Burdekin sub-catchment exhibits substantial
spatial and temporal variability, with erosion patterns influenced by event timing, duration, and magnitude. Bainbridge
et al. 2014 identified tributary hot spots in the northern part of the catchment (region A), as well as erosion hot spots
associated with the Clarke River (region C) and Basalt River (region D), noting that the Clarke River is the largest
tributary draining into the Upper Burdekin River before it reaches the end-of-catchment site at Sellheim (region D).
Given these complex catchment dynamics, it is plausible that participants familiar with the GBR drew on contextual
knowledge when interpreting and prioritising regions for further sampling. However, the observed preferences should
be interpreted cautiously, as participants were selecting from a limited set of map alternatives rather than making
decisions in an operational management setting.

<a id="p014-b004"></a>

<!-- p014-b004 -->
The content analysis results further support the argument that decision-making in the presence of uncertainty is
inherently sociotechnical. In instances where the decision was not clear, respondents’ self-reported decision-logic
prioritised based on areas of expertise (e.g. statistical, visual) alongside social drivers including value judgements about
high TSS being worse than low TSS. Similarly high uncertainty in TSS, especially relative to estimated TSS, was often
identified as bad, with multiple individuals taking different approaches to incorporating this information into decisions.
This supports Delacroix et al. [2025]’s call for sociotechnical approaches to defining and communicating uncertainty in
ways that maintain human agency in decision-making. The lens through which different actors interpret, use, and make
decisions around spatio-temporal visualisations with uncertainty is shaped by the interplay of technical information,
prior knowledge, and social context.

<a id="p014-b005"></a>

<!-- p014-b005 -->
Further, the content analysis highlights the diverse ways in which decision-makers engage with and respond to
uncertainty. For a subset of participants, explicit statements or implicit suggestions indicate that using the bivariate
maps containing uncertainty increased the cognitive demand of the decision-making process. This could indicate
uneven, deeper engagement with the ranking task by some; equally, it may also suggest that the inclusion of additional
information into the expert decision-making workflow must be justified and demonstrably valuable to users. Another
subset of participants (which did not exclude those commenting on cognitive load) wanted even further information, on
top of the provided uncertainty. This included those who requested additional hydrologic information, such as overall
flows, as well as those who wanted more analytics-focused information, such as tables for the numbers that were driving
the map visualisations. This finding shows that experts’ engagement with uncertainty information is neither uniform
nor prescriptive, being shaped by differing preferences and decision-making approaches.

<a id="p014-b006"></a>

<!-- p014-b006 -->
For both of the above subsets, it is important to note that there is no inherently ’right’ way to engage with the additional
uncertainty information as presented. Rather, there is value to the heterogeneous perspectives and comments. Given the
expert nature of the participant cohort, these unique perspectives and experiences offer insight into decision-making
processes. In practice, visualisations that include uncertainty may facilitate the surfacing and discussion of these
heterogeneous perspectives, thereby contributing to more thoughtful decision-making processes.

<a id="p014-b007"></a>

<!-- p014-b007 -->
Practical implications arising from this study are foremost that uncertainty information induces different cognitive
processes and engagement with the modelled estimates relative to predictions alone. How decision-makers engage with
uncertainty information is varied and expressed in a multitude of ways; while uncertainty may add complexity and
cognitive load, its inclusion also triggered deeper engagement with concepts such as underlying data assumptions and
visual creation processes. This strongly suggests that there is value in uncertainty being expressed alongside predictions,

<a id="p014-b008"></a>

<!-- p014-b008 -->
14

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p015-b002"></a>

<!-- p015-b002 -->
and expanding our understanding and inclusion of the different ways in which people engage with this information in
making decisions, particularly amongst expert audiences.

<a id="p015-b003"></a>

<!-- p015-b003 -->
Lastly, the pilot and main study collectively underscore the importance of visual design choices, particularly colour,
in supporting decision-making with uncertainty information. The pilot allowed us to solicit and incorporate feedback
to improve the final study. Interestingly, although the colour scheme was reviewed using the Coblis tool and updated
in response to the pilot feedback, it was also mentioned by participants in the main study. The main study feedback
about the colour schemes indicates the ongoing importance of thoughtful selection of colours in future studies. Where
uncertainty is conveyed in a complex (geospatial) context, simplifying colours and reinforcing and repeating key
information (eg. regions considered) as much as possible improves ability of users to engage with material more quickly.

<a id="p015-b004"></a>

<!-- p015-b004 -->
This study has a few limitations of note. First, this study has been conducted on a relatively small sample size on a
specific environmental case study (sediments in the GBR) and does not reflect the opinions of the entire environmental
decision-making community, nor all environmental contexts. It also relied on snowball recruitment, a method that while
effective for reaching a dispersed professional population, is known to produce samples of limited diversity since seeds
are drawn from the research team’s prior contacts and subsequent referrals [Kirchherr and Charles, 2018]. We sought to
mitigate this by sharing the link with the public on LinkedIn and by recruiting a broad cross-section of technical and
GBR experts across the co-author team. Further, while simulating a realistic scenario, the decisions made in this study
are hypothetical and do not have real-world impact. They instead have highlighted the cognitive process people go
through when navigating such complexity. This study was also limited by the form in which surveys were allowed
to be distributed through our ethics and privacy process. Considering more flexible survey instruments like reVISit
Cutler et al. [2026] could facilitate a more comprehensive randomised sampling design that allows participants to
be assigned to different map orderings. Despite these limitations, this study provides a unique perspective on expert
decision-making using uncertainty. Future work should build on this by exploring additional uncertainty representations
using tools like reVISit Cutler et al. [2026] and assessing expert judgement mediated by uncertainty representations
across larger and more diverse groups and in varied domains.

<a id="p015-b005"></a>

<!-- p015-b005 -->
6 Conclusion

<a id="p015-b006"></a>

<!-- p015-b006 -->
In an era where foundation models and generative AI are increasingly being incorporated into research and end-user
interfaces, this study’s findings highlight the importance of carefully visualising and communicating uncertainty and
understanding how it influences expert decision-making. Uncertainty is not merely a technical characteristic of a model
output. It is interpreted and acted upon by decision-makers whose judgements are shaped by their expertise, context,
values, and objectives. As such, uncertainty communication should not be treated as an afterthought, but considered a
core component of the modelling activity. Effective decision support requires the integration of statistical rigour with
domain expertise, recognising that uncertainty is fundamentally a sociotechnical construct that emerges through the
interaction between model outputs, visual representations and human interpretation.

<a id="p015-b007"></a>

<!-- p015-b007 -->
7 Conflicts of interest

<a id="p015-b008"></a>

<!-- p015-b008 -->
The authors declare that they have no competing interests.

<a id="p015-b009"></a>

<!-- p015-b009 -->
8 Funding

<a id="p015-b010"></a>

<!-- p015-b010 -->
This work is supported and funded by CSIRO.

<a id="p015-b011"></a>

<!-- p015-b011 -->
9 Data availability

<a id="p015-b012"></a>

<!-- p015-b012 -->
The data underlying this study consist of human participant survey responses collected under ethics approval from
CSIRO’s Social Science Human Research Ethics Committee. The dataset includes both quantitative ranking responses
and qualitative free-text responses. To protect participant privacy and minimise the risk of re-identification, qualitative
responses are not publicly available. De-identified quantitative data and analysis code may be made available by the
corresponding author upon reasonable request, subject to applicable ethics, privacy, and institutional requirements.

<a id="p015-b013"></a>

<!-- p015-b013 -->
10 Code availability

<a id="p015-b014"></a>

<!-- p015-b014 -->
Code is available from the following GitHub repository: https://github.com/broldfield/user-study.

<a id="p015-b015"></a>

<!-- p015-b015 -->
15

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p016-b002"></a>

<!-- p016-b002 -->
11 Ethics

<a id="p016-b003"></a>

<!-- p016-b003 -->
This research received ethics approval from the CSIRO Social Science Human Research Ethics Committee (CSSHREC
Approval No. H-214/24). The study was conducted in accordance with the National Statement on Ethical Conduct
in Human Research (2023). All participants provided informed consent before commencing the survey and received
a participant information sheet outlining the purpose of the study, the expected time commitment, data handling
procedures, potential risks and benefits, and their rights as participants. Participation was voluntary, and participants
could withdraw from the study at any time prior to submission of their responses. Participants were not compensated
for their participation.

<a id="p016-b004"></a>

<!-- p016-b004 -->
12 Author contributions statement

<a id="p016-b005"></a>

<!-- p016-b005 -->
The Contributor Role Taxonomy (CRediT) was used to establish authorship as follows: C.H., L.H. S.K., and B.O.
conceived the experiment; P.K., C.H, S.K., B.O and S.H. designed the study; P.K., C.H., S.K. analysed the results; P.K.,
and S.H. wrote the original draft and reviewed the manuscript; S.H, , C.H., and L.H. reviewed and edited; P.K., B.O.
and S.K. prepared visualisations.

<a id="p016-b006"></a>

<!-- p016-b006 -->
13 Acknowledgments

<a id="p016-b007"></a>

<!-- p016-b007 -->
The authors thank the colleagues and friends who reviewed the pilot study and provided feedback on how to improve
the clarity of the images included and the overall study goals.

<a id="p016-b008"></a>

<!-- p016-b008 -->
References

<a id="p016-b009"></a>

<!-- p016-b009 -->
Royal Statistical Society. AI is Statistics: Why Statistical Thinking is Vital for the Effective, Ethical and Safe Use
   of AI. https://rss.org.uk/RSS/media/File-library/Policy/2026/AI-is-Statistics-FINAL.pdf,
   March 2026. Accessed: 2026-08-31.

<a id="p016-b010"></a>

<!-- p016-b010 -->
David Spiegelhalter. The Art of Uncertainty: How to Navigate Chance, Ignorance, Risk and Luck. Penguin Press, 2024.
   URL https://www.amazon.com.au/Art-Uncertainty-Navigate-Chance-Ignorance/dp/0241658624.

<a id="p016-b011"></a>

<!-- p016-b011 -->
Antonia Hadjimichael, Julius Schlumberger, and Marjolijn Haasnoot. Data visualisation for decision making un-
   der deep uncertainty: Current challenges and opportunities. Environmental Research Letters, 19:111011, 2024.
   doi:https://doi.org/10.1088/1748-9326/ad858b.

<a id="p016-b012"></a>

<!-- p016-b012 -->
Stephan R. Sain and William Kleiber. Uncertainty quantification: A statistical perspective. In Linda O. Mearns, Chris E.
   Forest, Hayley J. Fowler, Robert Lempert, and Robert L. Wilby, editors, Uncertainty in Climate Change Research:
  An Integrated Approach, pages 207–215. Springer Nature Switzerland, 2025. doi:https://doi.org/10.1007/978-3-031-
   85542-9_20.

<a id="p016-b013"></a>

<!-- p016-b013 -->
Subhash R. Lele. How should we quantify uncertainty in statistical inference? Frontiers in Ecology and Evolution, 8:
   35, 2020. doi:https://doi.org/10.3389/fevo.2020.00035.

<a id="p016-b014"></a>

<!-- p016-b014 -->
Daniel W. Gladish, Stephen E. Lewis, Zoë T. Bainbridge, Jon E. Brodie, Petra M. Kuhnert, Daniel E. Pagendam,
   Christopher K. Wikle, Rebecca Bartley, Ross D. Searle, Robin J. Ellis, Cameron Dougall, and Ryan D. R. Turner.
   Spatio-temporal assimilation of modelled catchment loads with monitoring data in the Great Barrier Reef. The
  Annals of Applied Statistics, 10(3):1590 – 1618, 2016. doi:https://10.1214/16-AOAS950.

<a id="p016-b015"></a>

<!-- p016-b015 -->
Petra M. Kuhnert. Physical-Statistical Modeling, pages 1–5. John Wiley & Sons, Ltd, 2017. ISBN 9781118445112.
   doi:https://doi.org/10.1002/9781118445112.stat07863.

<a id="p016-b016"></a>

<!-- p016-b016 -->
Andrew Gelman, John B. Carlin, Hal S. Stern, David B. Dunson, Aki Vehtari, and Donald B. Rubin. Bayesian Data
  Analysis. Chapman & Hall/CRC Texts in Statistical Science. CRC Press, Boca Raton, FL, 3rd edition, 2013.

<a id="p016-b017"></a>

<!-- p016-b017 -->
Harriet Mason, Dianne Cook, Sarah Goodwin, Emi Tanaka, and Susan VanderPlas. The noisy work of uncertainty
   visualisation research: A review, 2024. URL https://arxiv.org/abs/2411.10482.

<a id="p016-b018"></a>

<!-- p016-b018 -->
Aasim Kamal, Parashar Dhakal, Ahmad Y. Javaid, Vijay K. Devabhaktuni, Devinder Kaur, Jack Zaientz, and Robert
   Marinier. Recent advances and challenges in uncertainty visualization: A survey. Journal of Visualization, 24:
   861–890, 2021. doi:https://doi.org/10.1007/s12650-021-00755-1.

<a id="p016-b019"></a>

<!-- p016-b019 -->
Lydia R. Lucchesi and Christopher K. Wikle. Visualizing uncertainty in areal data with bivariate choropleth maps, map
   pixelation and glyph rotation. Stat, 6(1):292–302, 2017. doi:https://doi.org/10.1002/sta4.150.

<a id="p016-b020"></a>

<!-- p016-b020 -->
16

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p017-b002"></a>

<!-- p017-b002 -->
Xueqi Ma and Emi Tanaka. ggincerta: Extend ’ggplot2’ with layers and scales for spatial uncertainty visualization (r
   package), 2026. R package version 0.2.0.

<a id="p017-b003"></a>

<!-- p017-b003 -->
Harriet Mason, Dianne Cook, Sarah Goodwin, and Susan VanderPlas. A mathematical framework and software
   implementation for uncertainty visualisation, 2026. URL https://arxiv.org/abs/2606.24217.

<a id="p017-b004"></a>

<!-- p017-b004 -->
Lydia Lucchesi, Petra Kuhnert, and Christopher Wikle. Vizumap: an r package for visualising uncertainty in spatial
   data. Journal of Open Source Software, 6:2409, 2021. doi:https://doi.org/10.21105/joss.02409.

<a id="p017-b005"></a>

<!-- p017-b005 -->
J. Cameron, D. Wraith, S. Cramb, C. Hassan, K. Mengersen, and P. Baade. Extracting and communicating insights about
   geographical patterns from spatiotemporal disease models. Health & Place, 101:103715, 2026. ISSN 1353-8292.
   doi:https://doi.org/10.1016/j.healthplace.2026.103715.

<a id="p017-b006"></a>

<!-- p017-b006 -->
Michael Wellington, Petra Kuhnert, and Roger Lawes. Rapid monitoring of cropland primary productivity and shipping
   activity in Ukraine. PLOS ONE, 18(6), 2023. doi:https://doi.org/10.1371/journal.pone.0286637.

<a id="p017-b007"></a>

<!-- p017-b007 -->
Sumonkanti Das, Bernard Baffour, and Alice Richardson. Prevalence of child undernutrition measures and their
   spatio-demographic inequalities in Bangladesh: An application of multilevel Bayesian modelling. BMC Public
  Health, 22:1008, 2022. doi:https://doi.org/10.1186/s12889-022-13170-4.

<a id="p017-b008"></a>

<!-- p017-b008 -->
Laura E Matzen, Breannan C Howell, Marie Tuft, and Kristin M Divis. Transparent risks: The impact of the specificity
   and visual encoding of uncertainty on decision making. Computer Graphics Forum, 43(3):e15094, 2024.

<a id="p017-b009"></a>

<!-- p017-b009 -->
Ian T Ruginski, Alexander P Boone, Lace M Padilla, Le Liu, Nahal Heydari, Heidi S Kramer, Mary Hegarty, William B
  Thompson, Donald H House, and Sarah H Creem-Regehr. Non-expert interpretations of hurricane forecast uncertainty
  visualizations. Spatial Cognition & Computation, 16(2):154–172, 2016.

<a id="p017-b010"></a>

<!-- p017-b010 -->
Jens Christian Refsgaard, Jeroen P. van der Sluijs, Anker Lajer Højberg, and Peter A. Vanrolleghem. Uncertainty in
   the environmental modelling process – a framework and guidance. Environmental Modelling & Software, 22(11):
  1543–1556, 2007. doi:https://doi.org/10.1016/j.envsoft.2007.02.004.

<a id="p017-b011"></a>

<!-- p017-b011 -->
Sylvie Delacroix, Diana Robinson, Umang Bhatt, Jacopo Domenicucci, Jessica Montgomery, Gaël Varoquaux, Carl Hen-
   rik Ek, Vincent Fortuin, Yulan He, Tom Diethe, Neill Campbell, Mennatallah El-Assady, Søren Hauberg, Ivana
   Dusparic, and Neil D Lawrence. Beyond quantification: Navigating uncertainty in professional ai systems. RSS:
  Data Science and Artificial Intelligence, 1(1):udaf002, 01 2025. ISSN 3049-5148. doi:10.1093/rssdat/udaf002. URL
   https://doi.org/10.1093/rssdat/udaf002.

<a id="p017-b012"></a>

<!-- p017-b012 -->
P. M. Kuhnert, D. E. Pagendam, R. Bartley, D. W. Gladish, S. E. Lewis, and Z. T. Bainbridge. Making management
   decisions in the face of uncertainty: a case study using the burdekin catchment in the great barrier reef. Marine &
  Freshwater Research, 69(8):1187–1200, 2018. doi:https://doi.org/10.1071/MF17237.

<a id="p017-b013"></a>

<!-- p017-b013 -->
UNESCO World Heritage Centre. Great barrier reef. https://whc.unesco.org/en/list/154, n.d. Accessed 24
  August 2026.

<a id="p017-b014"></a>

<!-- p017-b014 -->
Katharina E. Fabricius, Aimee Brown, Catherine Collier, Mari-Carmen Pineda, Barbara Robson, Sven Uthicke,
   and Jane Waterhouse. The seven sins of climate change: A review of rates of change, and quantitative im-
   pacts on ecosystems and water quality in the great barrier reef. Marine Pollution Bulletin, 219:118267, 2025.
   doi:https://doi.org/10.1016/j.marpolbul.2025.118267.

<a id="p017-b015"></a>

<!-- p017-b015 -->
Stephen E. Lewis, Rebecca Bartley, Scott N. Wilkinson, Zoe T. Bainbridge, Anne E. Henderson, Cassandra S. James,
   Scott A. Irvine, and Jon E. Brodie. Land use change in the river basins of the great barrier reef, 1860 to 2019:
  A foundation for understanding environmental history across the catchment to reef continuum. Marine Pollution
  Bulletin, 166:112193, 2021. doi:https://doi.org/10.1016/j.marpolbul.2021.112193.

<a id="p017-b016"></a>

<!-- p017-b016 -->
C. James, P. Kuhnert, S. Lewis, R. Bartley, E. Lawrence, J. Strauss, R. Mann, R. Turner, and Z. Bainbridge. Water
   quality trends in river catchments draining to the great barrier reef: an analysis of 40 years of data. Journal of
  Environmental Management, In Press, 2026.

<a id="p017-b017"></a>

<!-- p017-b017 -->
R. Darnell, B. Henderson, F. J. Kroon, and P. Kuhnert. Statistical power of detecting trends in to-
   tal suspended sediment loads to the great barrier reef. Marine Pollution Bulletin, 65:203–209, 2012.
   doi:https://doi.org/10.1016/j.marpolbul.2012.04.002.

<a id="p017-b018"></a>

<!-- p017-b018 -->
Zoë T. Bainbridge, Stephen E. Lewis, Scott G. Smithers, Petra M. Kuhnert, Brent L. Henderson, and
  Jon E. Brodie. Fine-suspended sediment and water budgets for a large, seasonally dry tropical catch-
   ment: Burdekin river catchment, queensland, australia. Water Resources Research, 50(11):9067–9087, 2014.
   doi:https://doi.org/10.1002/2013WR014386.

<a id="p017-b019"></a>

<!-- p017-b019 -->
R. Carr and G. Podger. eWater source: Australia’s next generation IWRM modelling platform. In Hydrology and Water
  Resources Symposium 2012, page 742, Sydney, NSW, Australia, 2012. Engineers Australia.

<a id="p017-b020"></a>

<!-- p017-b020 -->
17

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p018-b002"></a>

<!-- p018-b002 -->
Morton A. Meyer, Frederick R. Broome, and Richard H. Schweitzer. Color statistical mapping by the U.S. bureau of
   the census. The American Cartographer, 2(2):100–117, 1975.

<a id="p018-b003"></a>

<!-- p018-b003 -->
Ralph Allan Bradley and Milton E. Terry. Rank analysis of incomplete block designs: I. the method of paired
   comparisons. Biometrika, 39(3/4):324–345, 1952. doi:10.2307/2334029.

<a id="p018-b004"></a>

<!-- p018-b004 -->
Reinhold Hatzinger and Regina Dittrich. Prefmod: An R package for modeling preferences based on paired comparisons,
   rankings, or ratings. Journal of Statistical Software, 48, 2012. doi:https://doi.org/10.18637/jss.v048.i10.

<a id="p018-b005"></a>

<!-- p018-b005 -->
Brian Francis, Regina Dittrich, and Reinhold Hatzinger. Modeling heterogeneity in ranked responses by nonparametric
   maximum likelihood: How do Europeans get their scientific knowledge? The Annals of Applied Statistics, pages
   2181–2202, 2010.

<a id="p018-b006"></a>

<!-- p018-b006 -->
Reinhold Hatzinger and Marco Johannes Maier. prefmod: Utilities to Fit Paired Comparison Models for Preferences,
   2025. URL https://CRAN.R-project.org/package=prefmod. R package version 0.8-37.

<a id="p018-b007"></a>

<!-- p018-b007 -->
Hsiu-Fang Hsieh and Sarah E. Shannon. Three approaches to qualitative content analysis. Qualitative Health Research,
  15(9):1277–1288, 2005. doi:https://doi.org/10.1177/1049732305276687.

<a id="p018-b008"></a>

<!-- p018-b008 -->
Julian Kirchherr and Katrina Charles. Enhancing the sample diversity of snowball samples: Recommenda-
   tions from a research project on anti-dam movements in southeast asia. PloS one, 13(8):e0201710, 2018.
   doi:https://doi.org/10.1371/journal.pone.0201710.

<a id="p018-b009"></a>

<!-- p018-b009 -->
Zach Cutler, Jack Wilburn, Hilson Shrestha, Yiren Ding, Brian Bollen, Khandaker Abrar Nadib, Tingying He, Andrew
   McNutt, Lane Harrison, and Alexander Lex. Revisit 2: A full experiment life cycle user study framework. IEEE
  Transactions on Visualization and Computer Graphics, 2026. To appear.

<a id="p018-b010"></a>

<!-- p018-b010 -->
18

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p019-b002"></a>

<!-- p019-b002 -->
Appendices

<a id="p019-b003"></a>

<!-- p019-b003 -->
Appendix A Survey Instrument

<a id="p019-b004"></a>

<!-- p019-b004 -->
The survey was administered using Microsoft Forms and consisted of: participant consent, demographic information,
tutorial exercises and map-ranking tasks, and text-based reflective questions.

<a id="p019-b005"></a>

<!-- p019-b005 -->
A.1 Consent

<a id="p019-b006"></a>

<!-- p019-b006 -->
Participants were presented with a privacy statement and asked to indicate whether they consented to participate in the
study. Participants who did not consent were instructed to discontinue the survey.

<a id="p019-b007"></a>

<!-- p019-b007 -->
A.2 Demographic Questions
       1. Age group
              • 18–24
              • 25–34
              • 35–44
              • 45–54
              • 55–64
              • 65+
       2. Gender identity
              • Man
              • Woman
              • Non-binary
              • Prefer not to say
              • Other (free text)
       3. Highest level of education completed
              • High School
              • TAFE Degree
              • Bachelor Degree
              • Graduate Degree
              • Other (free text)
       4. What is your primary occupation?
           Free text response.
       5. What is the primary industry you work in?
              • Consulting / Industry
              • Academia / Research
              • Government (Non-Research)
              • Government (Research)
              • Non-profit
              • None of the above
              • Other (free text)
       6. Are you familiar with the Great Barrier Reef catchments?
              • Yes
              • No

<a id="p019-b008"></a>

<!-- p019-b008 -->
A.3 Tutorial Exercises

<a id="p019-b009"></a>

<!-- p019-b009 -->
Prior to the decision-making task, participants completed three tutorials designed to familiarise them with the visualisa-
tions used throughout the study.

<a id="p019-b010"></a>

<!-- p019-b010 -->
A.3.1 Tutorial A: Understanding the Bivariate Legend

<a id="p019-b011"></a>

<!-- p019-b011 -->
19

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p020-b002"></a>

<!-- p020-b002 -->
Participants were introduced to the colour scheme used in the study as follows:

<a id="p020-b003"></a>

<!-- p020-b003 -->
In this study you will be presented several maps that use colour to convey infor-
mation.

<a id="p020-b004"></a>

<!-- p020-b004 -->
Firstly, square and rectangle shaped legends are used to show what each colour
means. Rectangle legends are used when there is only one value, and square
legends are used when there are two values.

<a id="p020-b005"></a>

<!-- p020-b005 -->
The attached image shows a Square Legend. On the left, the colour goes from
White to Blue as Value 1 increases. On the right, the colour goes from White to
Yellow as Value 2 increases. When both Value 1 and Value 2 increase, a mix of
Blue and Yellow is used therefore the colour becomes greener.

<a id="p020-b006"></a>

<!-- p020-b006 -->
A.3.2 Tutorial B: Ice Cream Example

<a id="p020-b007"></a>

<!-- p020-b007 -->
Participants were presented with an illustrative example:

<a id="p020-b008"></a>

<!-- p020-b008 -->
In this short tutorial, we have a Legend with values applied to it. This
legend will be used in the next tutorial section. For this example,
Value 1 is icecream purchases, how many people buy icecream when
doing their groceries. Value 2 is untracked sales, which is an indicator
of variability in our confidence in these figures, where error could be
introduced due to factors like lack of sales tracking; lack of calibration
or other errors in their tracking systems so sales aren’t correctly
counted.

<a id="p020-b009"></a>

<!-- p020-b009 -->
In the next tutorial, a sample map will be shown with regions that are
coloured in using this legend.

<a id="p020-b010"></a>

<!-- p020-b010 -->
A.3.3 Tutorial C: Practice Map

<a id="p020-b011"></a>

<!-- p020-b011 -->
Participants viewed a sample map and corresponding legend and
answered the following question:

<a id="p020-b012"></a>

<!-- p020-b012 -->
Here we have a sample map, with the legend from the previous tutorial
on the right. The map contains regions that correspond to the legend.
Answer the question below to complete the tutorial and continue to
the study.

<a id="p020-b013"></a>

<!-- p020-b013 -->
Which side of the map roughly has more untracked
           sales?

<a id="p020-b014"></a>

<!-- p020-b014 -->
• Left side of map
              • Right side of map

<a id="p020-b015"></a>

<!-- p020-b015 -->
A.4 Upper Burdekin Decision-Making Task

<a id="p020-b016"></a>

<!-- p020-b016 -->
Participants were introduced to the Upper Burdekin catchment case study and
provided background information regarding:

<a id="p020-b017"></a>

<!-- p020-b017 -->
The case study we are exploring for this user study is Total Suspended Sediments
(TSS) in the Upper Burdekin Catchment, a sub-catchment of the Burdekin basin
( 36,000 km2), located within the Great Barrier Reef (GBR) catchment area,
in Queensland, Australia. This area is known to be contributing higher TSS
than any other catchment area in the GBR. High TSS is associated with reduced
photosynthesis and reduced growth of corals and seagrasses, as well as higher
macroalgae. So a primary focus is the management of TSS upstream within the
catchments.

<a id="p020-b018"></a>

<!-- p020-b018 -->
The map of the Upper Burdekin shown above, highlights rivers and streams feeding into the downward Sellheim site,
with water flowing from north to south. The main river within this catchment is the Burdekin River, with smaller rivers
feeding off it. The grey circles on this map indicate sites where TSS has been measured, while the blue circles indicate
sites where flow gauges exist. Over the years, extreme flooding has occurred, which can alter the flow rate within

<a id="p020-b019"></a>

<!-- p020-b019 -->
20

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
No Single Lens on Uncertainty  A PREPRINT

<a id="p021-b002"></a>

<!-- p021-b002 -->
the catchment. When the flow rate increases, it often leads to higher levels of TSS because faster-moving water can
carry more particles, particularly in areas of erosion. Conversely, a lower flow rate typically results in reduced TSS as
the water’s capacity to transport particles diminishes. The TSS concentration naturally varies throughout a catchment
based on factors such as varying flow rates in different rivers and streams and the mixing of upstream sources that have
varying TSS concentrations.
Your Task:
In the following sections, you will be shown a compilation of 10 maps of the Upper Burdekin Catchment that correspond
to a particular year where TSS has been estimated. Each map will represent a different year and will appear in no
particular order. Maps will either:

<a id="p021-b003"></a>

<!-- p021-b003 -->
1. show TSS (mg/L) only, as a graduated colour based on a 3x1 rectangular legend (white indicates low TSS,
           pink indicates high TSS) for each spatial subregion within the Upper Burdekin; or

<a id="p021-b004"></a>

<!-- p021-b004 -->
2. show TSS and its associated uncertainty as a 3x3 square legend (similar to Tutorial 3) that allows you to
           visualise the TSS estimate with its uncertainty for each spatial subregion.

<a id="p021-b005"></a>

<!-- p021-b005 -->
You will be asked to make funding decisions for five regions (A-E) highlighted with thick black borders on each map.
Use the interactive cards to rank the regions from highest to lowest priority for funding by dragging the cards. There are
no right or wrong answers.

<a id="p021-b006"></a>

<!-- p021-b006 -->
A.5 Maps

<a id="p021-b007"></a>

<!-- p021-b007 -->
Participants were shown ten maps displaying modelled TSS information for different years, as provided in Figures 1
and 2. For each map, participants answered the following question:

<a id="p021-b008"></a>

<!-- p021-b008 -->
Which region in the Upper Burdekin catchment would you place more sampling effort?

<a id="p021-b009"></a>

<!-- p021-b009 -->
Participants ranked the regions A-E from highest to lowest priority for future sampling investment.

<a id="p021-b010"></a>

<!-- p021-b010 -->
A.6 Open-ended Questions
       1. Was it useful to have uncertainty information when making decisions about where to sample?
           Response options: Not at all useful, Slightly useful, Somewhat useful, Moderately useful, Extremely useful
       2. Why or why not? Please explain your answer.
           Free text response.
       3. What logic did you use for each type of graph to determine the ordering?
           Free text response.
       4. Did the logic of your ordering change from your first assessment to your last? If so, how?
           Free text response.
       5. Any further comments or thoughts about this survey experience?
           Free text response.

<a id="p021-b011"></a>

<!-- p021-b011 -->
A.7 End of Study

<a id="p021-b012"></a>

<!-- p021-b012 -->
Participants were thanked for their participation and informed that responses would be analysed anonymously and used
to inform future research.

<a id="p021-b013"></a>

<!-- p021-b013 -->
Appendix B Content Analysis Codebook

<a id="p021-b014"></a>

<!-- p021-b014 -->
21

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
No Single Lens on Uncertainty     A PREPRINT

<a id="p022-b002"></a>

<!-- p022-b002 -->
Table 3: Coding scheme outlining the code ID, parent theme, code and definition used in the content analysis

<a id="p022-b003"></a>

<!-- p022-b003 -->
CodeID Parent     Code                                        Definition
                                                              Uncertainty helps with
C1 Concept & Usability Decision Relevance                     decision-making.
                                                              Complexity of information.
C2 Concept & Usability Complexity & Cognitive Load
C3 Concept & Usability Change in logic, influenced,           Did you change your logic as
                                                              you moved through questions?
                                       or learned behaviour.  Not understanding uncertainty
                                                              e.g. "white colour" as NA.
C4 Concept & Usability Misinterpretation                      Users wanting feedback about
                                                              correctness of usage.
C5 Concept & Usability Feedback                               Suggestions of how to improve
                                                              Examples: low, upper, north,
C6 Concept & Usability Layout style and colour schemes        area, regions etc.
                                                              Users used other factors
L1 Location       Spatial representation where                to explain usefulness.
                                                              Understood GBR issues.
                  uncertainty could be interpreted            Discussed flow.
                                                              Discussed TSS
F1 Other Factors  Factors or variables that                   Evidence of catchment terminology
                                                              Examples: counts, range, density,
                  varied due to uncertainty                   predictions, percentage, proportion
                                                              Mention of uncertainty, error,
K1 Catchment Concepts Knowledge of the GBR                    precision
                                                              Mention of sampling and/or
K2 Catchment Concepts Flow                                    measuring
                                                              Examples: Bayesian, AI,
K3 Catchment Concepts TSS/concentration                       autocorrelation
                                                              Information gain or utility
K4 Catchment Concepts Catchment terminology                   Comparing/hypothesis testing
                                                              Specific colour, or range.
S1 Statistical Concepts Summary statistics                    Examples: polygon, square.
                                                              map, graph
S2 Statistical Concepts Uncertainty                           legend
                                                              Examples: scale
S3 Statistical Concepts Sampling/measuring                    Examples: blending, mixing
                                                              Visuals (generally)
S4 Statistical Concepts Complex Statistical Concepts          Colour blindness, lack of visual
                                                              affinity
S5 Statistical Concepts Expected Information                  text
                                                              Examples: resizing graphs, dynamic
S6 Statistical Concepts Hypothesis testing                    Where to sample or prioritise effort
                                                              fine-grained or actual numerics needed
V1 Visuals/Map    Colour
                                                              Choice of region
V2 Visuals/Map    Shape                                       Identify risk
                                                              Funding
V3 Visuals/Map    Map                                         General Optimisation
                                                              Optimise through experimental design
V4 Visuals/Map    Legend                                      Optimise for a threshold

<a id="p022-b004"></a>

<!-- p022-b004 -->
V5 Visuals/Map    Scale

<a id="p022-b005"></a>

<!-- p022-b005 -->
V6 Visuals/Map    Blending

<a id="p022-b006"></a>

<!-- p022-b006 -->
V7 Visuals/Map    Visual

<a id="p022-b007"></a>

<!-- p022-b007 -->
V8 Visuals/Map    Impairments

<a id="p022-b008"></a>

<!-- p022-b008 -->
V9 Visuals/Map    Text
V10 Visuals/Map   Resizing/dynamic
D1 Decision       Where to place more effort
D2 Decision       More information needed for a
                  decision
W1 Why/Purpose    Decision/choice of region
W2 Why/Purpose    Risk
W3 Why/Purpose    Funding
O1 Optimisation   Optimisation
O2 Optimisation   Experimental design
O3 Optimisation   Threshold

<a id="p022-b009"></a>

<!-- p022-b009 -->
22
