---
id: "courteille2025best"
title: "What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey"
source_file: "The Art of Uncertain Topoplots/papers/studies/courteille2025best.pdf"
source_sha256: "c4128695eb3b19550ff27c5ac15e7ea9ecc11293fe7320caa41b9bfc7e7fb19a"
extraction_format: 1
---

# What Is the Best Way to Communicate the Uncertainty of a Digital Soil Mapping Product? Some Lessons from an End-Users Survey — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Geoderma 459 (2025) 117302
                                              Contents lists available at ScienceDirect

<a id="p001-b002"></a>

<!-- p001-b002 -->
Geoderma

<a id="p001-b003"></a>

<!-- p001-b003 -->
journal homepage: www.elsevier.com/locate/geoderma

<a id="p001-b004"></a>

<!-- p001-b004 -->
What is the best way to communicate the uncertainty of a digital soil

<a id="p001-b005"></a>

<!-- p001-b005 -->
mapping product? Some lessons from an end-users survey

<a id="p001-b006"></a>

<!-- p001-b006 -->
Léa Courteille a , Léa Tardieu b,c , Nadia Boukhelifa d,e, Evelyne Lutton d, Philippe Lagacherie a,∗

<a id="p001-b007"></a>

<!-- p001-b007 -->
a LISAH, INRAE, Institut Agro Montpellier, IRD, Univ Montpellier, Montpellier, France
b TETIS, INRAE, AgroParisTech, CIRAD, CNRS, Univ Montpellier, Montpellier, France
c CIRED, École des Ponts ParisTech, AgroParisTech, université Paris-Saclay, Cirad, CNRS, EHESS, Nogent-sur-Marne, France
d MIA-PS, INRAE, AgroParisTech, Université Paris-Saclay, 22 place de l’Agronomie, Palaiseau, France
e UAR 3611 Institut des Systèmes Complexes Paris Île de France, CNRS, Paris, France

<a id="p001-b008"></a>

<!-- p001-b008 -->
ARTICLE INFO                      A B S T R A C T

<a id="p001-b009"></a>

<!-- p001-b009 -->
Handling Editor: Budiman Minasny  Uncertainty in digital soil mapping products is generally quantified and presented alongside the predictions
                                  in the form of a second raster map. However, it remains a challenge for end-users to integrate this
Keywords:                         additional information into their decision-making, and as a result, they tend to ignore uncertainty. The Digital
Uncertainty visualization         Soil Mapping (DSM) literature has identified two levers for better communicating uncertainty: uncertainty
Spatial aggregation               representations that allow users to integrate uncertainty better than with a separate raster map, and spatial
End-users                         aggregation, which consists of representing the spatial information at a coarser resolution to reduce its
Web-based survey                  uncertainty. For the first time in DSM, we involved a large number of end-users (263 people) via a web-
Digital soil mapping              based survey to evaluate alternative cartographic representations of soil map uncertainty. Respondents were
Soil quality                      assigned a decision-making task and asked to select the map that offered the best support, choosing between
                                  two maps that displayed the same soil information but differed in how uncertainty was represented and/or
                                  in the level of spatial aggregation. The choices made by the respondents as well as the comments they left at
                                  the end of the study provided a large dataset from which we could identify factors driving their preferences.
                                  We demonstrate that end-users strongly prefer uncertainty to be shown on a separate map, and also favor
                                  moderately aggregated maps. Our results question the conventional representation of soil data using high-
                                  resolution and high-uncertainty maps. We hope that this work will be valuable to scientists in soil science, as
                                  well as in other environmental mapping communities, such as ecosystem services and biodiversity, and help
                                  them more effectively communicate uncertainty to their end-users.

<a id="p001-b010"></a>

<!-- p001-b010 -->
1. Introduction                                                           2017). It is therefore necessary to develop methodologies for enhancing
                                                                          the conceptual and visual clarity of uncertainty. Of all other environ-
    Soil maps, just like most environmental maps (Jansen et al., 2022;    mental mapping communities, the Digital Soil Mapping community has
Grêt-Regamey et al., 2013), are subject to a number of sources of         been at the forefront of uncertainty representation (Heuvelink, 2014),
error (Wadoux and Heuvelink, 2023) that introduce uncertainty into all    notably since the GlobalSoilMap project (Arrouays et al., 2014) and
displayed values. As argued by Jansen et al. (2022), presenting uncer-    its ambition to quantify and communicate the uncertainty of all maps
tainty maps alongside the mapped predictions is important, since it can   produced.
help highlight where data deficiencies exist and where decision makers
need to be cautious when using these maps for decision-making. On the         In the DSM literature, two levers have been identified for better
other hand, ignoring uncertainty can lead to misuse and harmful deci-     representing uncertainty. The first one is uncertainty visualization. In
sions (Heuvelink, 2014; Grêt-Regamey et al., 2013; Richer-de Forges       DSM, this information is typically presented as a separate map, showing
et al., 2019). However, it remains a challenge for end-users to un-       uncertainty values at the pixel support, for example as a width of
derstand and integrate this additional information into their decision-   some confidence interval. Most studies that question this approach
making (Wadoux et al., 2021; Lark et al., 2022; Chagumaira et al.,        of representing uncertainty on a separate map have focused on com-
2020), and as a result, it tends to be disregarded by end-users (Richer-  bining predictions and uncertainty values in a visually inseparable
de Forges et al., 2019; Boukhelifa and Duke, 2009; Boukhelifa et al.,

<a id="p001-b011"></a>

<!-- p001-b011 -->
∗ Corresponding author.
      E-mail addresses: lea.courteille@inrae.fr (L. Courteille), philippe.lagacherie@inrae.fr (P. Lagacherie).

<a id="p001-b012"></a>

<!-- p001-b012 -->
https://doi.org/10.1016/j.geoderma.2025.117302
Received 18 October 2024; Received in revised form 25 March 2025; Accepted 13 April 2025
Available online 30 May 2025
0016-7061/© 2025 The Authors. Published by Elsevier B.V. This is an open access article under the CC BY license (http://creativecommons.org/licenses/by/4.0/).

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
L. Courteille et al.                                                                                     Geoderma 459 (2025) 117302

<a id="p002-b002"></a>

<!-- p002-b002 -->
manner using bivariate maps (Loiseau et al., 2020; Hengl et al., 2004),        2. Materials and methods
to prevent users from considering only the predicted values. The sec-
ond lever is spatial aggregation, which consists in representing the           2.1. Survey design
spatial information at a coarser resolution to decrease prediction un-
certainty (Vaysse et al., 2017; Wadoux and Heuvelink, 2023; Padarian           2.1.1. Overall survey structure
and McBratney, 2023; Courteille et al., 2024). While this loss of spatial          We designed an online survey using the LimeSurvey GmBH (2024)
detail was found to be useful to communicate uncertainty to users who
tend to associate low spatial resolution with high uncertainty (Padarian       software that consisted in four main parts. The first part collected
and McBratney, 2023), it might be detrimental for decision-making if           information on the respondents in relation to their socio-demographic
too much spatial detail is lost. This can be partly mitigated by using a       characteristics and their experience of using or creating soil maps.
spatial aggregation algorithm designed for reducing this loss as far as        These questions notably enabled us to obtain descriptive statistics of the
possible (Courteille et al., 2024). However, spatial aggregation always        sampled population in view of evaluating its representativeness with
introduces a trade-off between the amount of uncertainty and the level         regard to known populations of users.
of spatial detail (Courteille et al., 2024), and it is still unknown where
users’ preferences lie along this compromise.                                      The second part of the survey comprised a tutorial designed to fa-
                                                                               miliarize the respondents with the reading of the maps and to ascertain
    A few contributions questioned whether the conventional ‘‘high-            their ability to retrieve the values they had read in the presented maps.
resolution, high-uncertainty’’ representation of soil information is the       We presented four different maps with varying characteristics in terms
most appropriate for decision-making (Arrouays et al., 2020; Vaysse            of soil quality, aggregation level and uncertainty. We then asked them
et al., 2017). This issue was also studied in other environmental map-         to indicate the uncertainty visualization (in the first two questions) or
ping communities. Notably, Arponen et al. (2012) investigated the              aggregation level (in the two last questions) of the map, and to read
impact of spatial resolution on decision-making. Their findings suggest        a soil quality value and an uncertainty value using the color/grayscale
that it is best to use high-resolution data, but they did not take into        palettes. The tutorial ends with two examples where the user is asked
account the high prediction uncertainties associated with it. They             to make a decision for the outlined plot with instructions specifying a
however pointed out that the benefits of using fine-resolution data            decision rule: either to convert plots with a soil quality below a given
decrease when management units are much larger than the cell size.             threshold to artificial land, or to preserve plots with a soil quality above
Other studies investigated how to present environmental information            a given threshold (in both cases, the decision options are Yes/No/I am
to support decision-making (Willemen et al., 2015; Klein et al., 2015),        unable to decide). All questions were followed by corrections to clarify
but these studies only quickly evoke uncertainty.                              any ambiguities the respondents might have had regarding the visual
                                                                               encodings of maps or the task’s decision rule. The reading exercise
    Similarly, the usefulness of the ‘‘separate map’’ uncertainty visu-        enabled us to detect a posteriori users who had trouble understanding
alization for decision-making has been widely questioned in environ-           the exercise.
mental mapping. Numerous studies have aimed to empirically compare
visualization methods and identify user preferences, but they usually              In the third part, respondents were asked to make a decision re-
involve college students instead of professional end-users (Scholz and         garding a particular plot, using different map representations of soil
Lu, 2014; Kubíček and Šašinka, 2011). In the DSM literature, some              quality data. We designed two survey variants. In the first one, re-
innovative representations of uncertainty information have been in-            spondents were asked to select whether the delineated plots should
troduced (Loiseau et al., 2020; Bonfatti et al., 2016; Hengl et al.,           be converted into an artificial area (‘‘convert’’ scenario). In the other
2004). Loiseau et al. (2020) encourage the soil mapping community              survey variant, the remaining respondents were asked to select whether
to evaluate uncertainty representations in consultation with end-users,        to designate the outlined plots as protected areas (‘‘conserve’’ scenario).
to ensure that maps are better used and accepted. Assessing users’             Participants were assigned randomly to one of these two variants and
preferences in the context of a domain-specific task (here, land plan-         made ten land-planning decisions. In the context of the present study,
ning) enables the identification of user needs and expectations, as well       this part of the survey allowed respondents to get some experience of
as the assessment of the usefulness of alternative representations of          decision-making under uncertainty before eliciting their preferences.
uncertainty for decision-making (Carpendale and S, 2008; Chagumaira
et al., 2020). Notably, Chagumaira et al. (2020, 2022) engaged end-                The fourth section of the survey consisted of a series of ten choices
users to analyze their perception and preferences for different methods        between two different cartographic representations of the same spatial
of communicating uncertainty, such as prediction intervals versus krig-        context (see Fig. 1). Choices of representation and spatial contexts are
ing variances or probabilities, but these levers to better represent           explained in the following subsection.
uncertainty are beyond the scope of our study. To our knowledge, no
study has involved users of soil maps (and even environmental maps) to         2.1.2. Maps production and selection over the maps’ varying attributes
identify their preferences regarding spatial resolution and uncertainty            The evaluation of end-users’ preferences aims at assessing the po-
visualization.
                                                                               tential of two levers that, according to the literature, may help to
    This study is an attempt to identify (1) users’ preferences regarding      better communicate uncertainty: uncertainty visualization and spatial
uncertainty visualization and (2) where these preferences lie along the        aggregation. We designed a series of maps with different modalities of
trade-off between uncertainty and spatial resolution. We conducted             these two variables to cover the range of possible representations.
a web-based survey, in which respondents were assigned a decision-
making scenario and shown two alternate representations having vary-               We relied on a map of a soil quality index called the soil potential
ing uncertainty representations and/or aggregation level of the same           multifunctionality index (Agri-SPMI) developed for the coastal plain of
soil quality spatial information. The respondents were then asked which        the Occitanie region, located in Southern France (Rabot et al., 2022;
option they deemed more adapted for making a specified land-planning           Angelini et al., 2023). This soil quality index evaluates whether a soil
decision. The choices made by the 263 respondents provided a large             fulfills the four following functions on five alternative natural/semi
dataset from which users’ preferences and factors influencing them             natural and agricultural land-uses1: (i) provision of a physical habitat
were analyzed.                                                                 for plant growth, (ii) provision of chemical habitat for plant growth,
                                                                               (iii) retention and transfer of water and pollutants, and (iv) carbon

<a id="p002-b003"></a>

<!-- p002-b003 -->
1 This approach ensures that only perennial soil functions are investigated.
                                                                               The five land-uses are arable lands (winter crops and summer crops), pas-
                                                                               tures (meadows and lawns), perennial crops (orchards, vineyards), forests
                                                                               (deciduous or coniferous forests) and scrublands (woody heaths).

<a id="p002-b004"></a>

<!-- p002-b004 -->
2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
L. Courteille et al.                                                           Geoderma 459 (2025) 117302

<a id="p003-b002"></a>

<!-- p003-b002 -->
Fig. 1. Example of choice submitted to respondents via our Limesurvey questionnaire. Note that in the actual survey, to optimize readability, ‘‘separate maps’’ took up the entire
screen width, while ‘‘dot pattern’’ maps took up half of it.

<a id="p003-b003"></a>

<!-- p003-b003 -->
storage. By summing the number of functions fulfilled for the five land        Fig. 2. Evolution of total prediction uncertainty during spatial aggregation, starting
uses, we obtain a soil quality score ranging from 0 to 20 (and in practice     from a raster map. Points corresponding to the 4 selected maps are highlighted with
ranging from 15 to 20 in our study area).                                      square symbols — circles correspond to the 10 other aggregated maps.

<a id="p003-b004"></a>

<!-- p003-b004 -->
A section of this map, spanning an area approximately 2500 km2             to use the same visual variable – color value – as in the adjacent
around the city of Nîmes, selected for its diversity in terms of Agri-         representation to ensure that uncertainty was equally easy to interpret
SPMI and associated uncertainty, was derived into a series of 14 maps          in both visualizations. We decided to use glyphs, which are graphical
with different levels of aggregation using a simple spatially constrained      objects typically superimposed on a map, useful for representing uncer-
algorithm (called ‘‘Agglomerative clustering’’ Ward, 1963). Following          tainty (MacEachren et al., 2005). We used glyphs in their most simple
the procedure described in Courteille et al. (2024), these maps were           form, namely dot symbols that depict uncertainty through their color
compared with respect to their uncertainty levels and information con-         value: their gray level changes depending on the uncertainty value
tents. We selected four contrasting levels of aggregation corresponding        they indicate. We will from now refer to these two visualizations as
to different positions along the uncertainty/spatial resolution compro-        S (separate map) and D (dot pattern) uncertainty visualizations.
mise (see Fig. 2) in order to capture, in as few representation options
as possible, the variability of uncertainty and information content.               To evaluate preferences, we presented users with sections of the
Depending on their aggregation level, we will refer to maps using              four selected maps, at a scale of 1:12 000 and covering an area of
different names: raster maps for aggregation level 0, and slightly/mod-        approximately 1400 × 1800 m (see Figs. 3 and 4). These map sections
erately/heavily aggregated maps for levels 1, 2, and 3 respectively.           are designed to reflect the types of visualizations commonly used by
Note that for aggregated maps, the soil quality levels at zonal support
were represented as the areal proportion of high-quality soils (i.e. with
Agri-SPMI ≥ 18) within the zone (like in Courteille et al. (2024)). Soil
quality values are therefore communicated either as a soil quality index
ranging from 15 to 20 (in raster maps) or as a proportion of high-quality
soils ranging from 0 to 100% (in aggregated maps), using a color
palette divided into 11 intervals. The color palette encoding soil quality
values was selected from (Harrower and Brewer, 2003): we chose the
‘‘BrBG’’ diverging color scheme for its accessibility to colorblind indi-
viduals.

<a id="p003-b005"></a>

<!-- p003-b005 -->
The prediction errors, or uncertainty values, associated with ev-
ery displayed value were quantified (following the method described
in Courteille et al. (2024)), and represented via a 4-levels grayscale
palette. The uncertainty information was displayed using two dif-
ferent static visualizations to test whether end-users prefer an ad-
jacent view (separate map) or a coincident view referring to maps
where uncertainty is integrated in the same display as the soil qual-
ity data (MacEachren et al., 1998). The adjacent view is a simple
and commonly used visualization in digital soil mapping, featuring
a separate uncertainty map shown alongside the soil quality map.
When choosing a coincident representation of uncertainty, we needed

<a id="p003-b006"></a>

<!-- p003-b006 -->
3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
L. Courteille et al.                                                           Geoderma 459 (2025) 117302

<a id="p004-b002"></a>

<!-- p004-b002 -->
Fig. 3. Four map sections with the S uncertainty visualization, representing the same spatial context at four different spatial resolutions. In the web-based survey, maps were
displayed at the maximum possible size, filling the entire width of the screen.

<a id="p004-b003"></a>

<!-- p004-b003 -->
stakeholders – who frequently make decisions at the administrative             National Federation of Territorial Coherence Schemes. This dissemina-
level (Arrouays et al., 2020) – while maintaining clarity and readabil-        tion strategy has been designed in order to cover the range of potential
ity. It should be noted that these map sections did not include any            study participants working in areas relevant to our research questions,
indication of their real location in order to avoid biasing respondent’s       namely geomaticians, urban planners, consultants and researchers.
decision. We added small sets of randomly selected outlined plots on
the maps, in order to help participants remember the scale at which            2.1.4. Thematic analysis
land-planning decisions are expected.                                              At the very end of the questionnaire, respondents were allowed to

<a id="p004-b004"></a>

<!-- p004-b004 -->
Our initial intuition was that the preferences of users regarding both     leave comments in response to the following question: ‘‘Do you have any
aggregation level and uncertainty visualization might vary depending           remarks about this survey?’’. These responses were then coded following
on the spatial context. We therefore sampled 15 spatial extents across         a thematic analysis approach (Clarke and Braun, 2017). This method
the study area using Latin Hypercube Sampling based on 4 parameters            allowed us to identify key themes and capture main views shared
describing the spatial context of these extents:                               by many respondents. The themes that emerged were pooled and
                                                                               discussed among three authors. Participants’ quotes, when necessary,
      - mean soil quality over the section area,                               were translated from French into English.
      - heterogeneity of soil quality values over the section area,
      - mean uncertainty over the section area,                                2.2. Data cleaning and statistical analysis
      - heterogeneity of uncertainty values over the section area
                                                                               2.2.1. Identification of outliers
    For each of these 15 spatial contexts, 8 alternative representations           The aim of this step was to remove entries from respondents who
(4 aggregation levels × 2 visualizations) of the soil quality information
were submitted to respondents. 120 map sections, generated from the            had too much difficulty reading the maps presented, who did not under-
4 selected maps covering the study area, were therefore evaluated. For         stand the exercise correctly, or who answered without paying attention
simplicity, and since the 4 initial maps will not be evoked anymore, we        to the task. Four criteria were used to identify these respondents:
will refer to these 120 map sections as ‘‘maps’’.
                                                                                    1. Reading errors: We excluded the 5% of respondents who made
2.1.3. Survey dissemination                                                             the most errors in the tutorial phase using the Isolation Forest
    The survey was distributed between March and July 2024. Several                     algorithm (Liu et al., 2008). Using the answers to the 12 tutorial
                                                                                        questions, this algorithm detects the anomalous responses thanks
strategies were used to disseminate the survey to all relevant stake-                   to an anomaly score derived from tree-based random partitions.
holders. We disseminated the survey to many professional networks                       In the case of the color-reading questions, we considered the
through mailing lists, by posting messages on relevant forums, and                      answer to be correct if the respondent indicated the correct
by introducing our survey at relevant workshops and conferences. A                      shade or one level away from it (As such, 16.5 and 17.5 are both
list of all the networks and organizations contacted can be found in                    acceptable answers for map value of 17, as are 35% and 45% for
the Table A.1 in the appendix. In order to reach more professional                      a value of 40%).
networks, we used the snowball strategy where we reached out to three
network coordinators and administrators for further dissemination:                  2. Time answering the survey: We discarded respondents who took
French national network ‘‘Zero Net Land Take’’ and environmental au-                    less than 15 min to complete the survey, as pilot surveys showed
thorities, the National Federation of Urban Planning Agencies, and the                  that this was the minimal time to provide meaningful answers.

<a id="p004-b005"></a>

<!-- p004-b005 -->
4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
L. Courteille et al.                                                                               Geoderma 459 (2025) 117302

<a id="p005-b002"></a>

<!-- p005-b002 -->
Fig. 4. Four map sections with the D uncertainty visualization, representing the same spatial context at four different spatial resolutions. In the web-based survey, maps were
displayed at the maximum possible size, filling half of the screen width.

<a id="p005-b003"></a>

<!-- p005-b003 -->
3. The same systematic response to all questions: we considered             land according to the directive applied up to now’’. or ‘‘I have no preference.
         respondents who systematically selected the same land-planning          Neither maps are suitable to use to classify parcels of land according to the
         decision (e.g. decided to convert all plots that were submitted to      directive applied up to now’’.
         them to artificial area) as ‘‘protest answers’’.
                                                                                     Out of the several methods available for ranking objects from
     4. Poor understanding: we discarded respondents who, when asked             a series of pairwise comparisons, we followed the recommendation
         to what extent they had understood the exercise, selected ‘‘not         of Goodspeed (2017) and chose the Elo rating system to rank the
         at all’’.                                                               evaluated maps.

<a id="p005-b004"></a>

<!-- p005-b004 -->
2.2.2. Ranking maps from users’ choices                                              The Elo rating is a rating system based on pairwise comparison and
    A ranking procedure was designed to assess respondents’ pref-                relying on the Elo algorithm, which was originally invented by physicist
                                                                                 and chess player Arpad Elo to rank chess players (Elo and Sloan,
erences regarding the representation of soil quality information for             1978/2008). The Elo algorithm determines a unique rating for each
decision-making purposes. Map options were presented in pairs. The               image by iteratively considering the result of each pairwise comparison
respondents were asked to select the option they saw as ‘‘more adapted           — here regarded as a match between two players, where the map that
for making land planning decisions in the frame of the directive [they]          was chosen wins.
had previously applied’’. Such pairwise comparison schemes have been
successfully applied in the literature to identify preferences for choos-            According to the Elo algorithm, after a match between two play-
ing bicycling locations (Evans-Cowley and Akar, 2014) or to assess the           ers, points are exchanged based on both players’ prior probability of
aesthetic value of fishes (Langlois et al., 2022). Ranking might however         winning the match. Each player starts with a score based on their
encourage respondents who do not have a real preference order to                 previous wins and losses, and the difference between the scores is
answer in a superficial manner (Klein et al., 2004) and give rank                used to predict the probability of outcomes according to the following
differences which do not reflect differences in preference (Russell and          formulas, extracted from Clark et al. (2018):
Gray, 1994), therefore adding noise to the data. We tried to limit this
effect by allowing respondents to select one of the following answers:           𝐸1 =  1
‘‘I have no preference. Both maps are suitable to use to classify parcels of
                                                                                          𝑆2 −𝑆1
                                                                                       1 + 10 400

<a id="p005-b005"></a>

<!-- p005-b005 -->
𝐸2 =  1

<a id="p005-b006"></a>

<!-- p005-b006 -->
𝑆1 −𝑆2
                                                                                       1 + 10 400

<a id="p005-b007"></a>

<!-- p005-b007 -->
5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
L. Courteille et al.                                                                              Geoderma 459 (2025) 117302

<a id="p006-b002"></a>

<!-- p006-b002 -->
‘‘where 𝐸1 and 𝐸2 are the estimated probabilities of a win for players 1 and                           • the area-weighted sum of prediction uncertainties:
2 respectively, and 𝑆1 and 𝑆2 their current Elo scores. Players with equal                               𝑈 = 1 ∑ 𝑧𝑉 𝑎𝑟(𝜇𝑧) (3)
scores are expected to be equally likely to win. After each match, Elo scores                                    𝑧∈
                                                                                                         where 𝑉 𝑎𝑟(𝜇𝑧) is the prediction uncertainty of 𝜇𝑧 (see Courteille
are updated according to the outcome of the duel, according to the following                             et al. (2024) for more details).

<a id="p006-b003"></a>

<!-- p006-b003 -->
formulas:’’                                                                                           These two metrics were computed for each map and standardized
                                                                                                  within each spatial context by using the mean and standard deviation
𝑆′1 = 𝑆1 + 𝑘(𝑂1 − 𝐸1)                                                                             of 𝐼 and 𝑈 for the given spatial context. The compromise between total
                                                                                                  uncertainty and total information content was unveiled by subtracting
𝑆′2 = 𝑆2 + 𝑘(𝑂2 − 𝐸2)                                                                             𝑈 from 𝐼.

<a id="p006-b004"></a>

<!-- p006-b004 -->
‘‘where 𝑂1 and 𝑂2 are the actual outcomes of the game for players 1 and                               To visualize how respondents’ preferences align along the trade-
                                                                                                  off between information content and uncertainty, we calculated the
2  respectively ’’    (win  =  1,  loss  =  0,  tie  =  0.5),  𝑆′   and  𝑆′   are  their  new     relative ranking of each aggregation level across the 15 spatial contexts.
                                                                                                  To isolate preferences related solely to aggregation level – excluding
                                                                 1         2                      the influence of uncertainty visualization – we excluded D-maps from
                                                                                                  the analysis and computed Elo scores based only on choices between S-
scores, and k is a constant setting how quickly scores change but, given                          maps. Aggregation levels were then ranked accordingly for each spatial
                                                                                                  context.
a sufficient number of matches, it will have a limited effect on player
                                                                                                  3. Results
rankings. We set the k-factor to 32 since it is the most commonly used
                                                                                                  3.1. Outliers’ identification
value in chess (Goodspeed, 2017).
                                                                                                      We excluded invalid answers based on the four criteria presented
   It is important to note that the same contest outcomes will produce                            earlier: (1) reading errors, (2) time answering the survey (less than
                                                                                                  15 min when the median response time was 31 min and 4 s), (3)
different values of Elo scores depending on the order in which they are                           protest answers and (4) self-reported failure to understand the exercise.
                                                                                                  The first and second criteria resulted in discarding 14 and 3 responses
observed. This is relevant when the targets being scored are entities                             respectively while the last two criteria were not met.

<a id="p006-b005"></a>

<!-- p006-b005 -->
that may become weaker or stronger with time (such as players gaining                                 The time taken by respondents to make a choice between two maps
                                                                                                  varied between around 1 s and 3 h 20 (in cases where the survey
or losing skills), but we consider that maps are static in this regard                            browser tab was left open). Out of the 2630 collected choices, 240 were
                                                                                                  made in less than a second: we considered that they could be random
and hence the order of events is not capturing any useful information.                            answers as well as answers revealing strong preferences (e.g. S-maps
                                                                                                  versus D-maps), and therefore decided to keep them. We however made
As a result, any variation in final scores introduced by sequence vari-                           sure that our results did not change with these choices removed.

<a id="p006-b006"></a>

<!-- p006-b006 -->
ation is undesirable noise. To counter this problem, we followed the                              3.2. Sample characteristics

<a id="p006-b007"></a>

<!-- p006-b007 -->
recommendation from Clark et al. (2018): we shuffled randomly the                                     Out of the 1738 persons who clicked on the link to our online sur-
                                                                                                  vey, 280 people completed the decision-making stage. After removing
original sequence of matches multiple times (we did so 100 times) and                             the 17 outlier respondents as identified by the procedure described in
                                                                                                  Section 2.2.1, the final sample included 263 survey participants.
computed the resulting Elo scores. We then averaged the 100 resulting
                                                                                                      The sample slightly over-represents male and highly educated re-
Elo scores for each map, which gives us a robust Elo score that we                                spondents. Nonetheless, it may still reflect the targeted population
                                                                                                  of environmental geodata users and producers involved in planning
consider free from sequence noise.                                                                decisions. To assess sample representativeness, we reached out to the
                                                                                                  administrators of two major professional networks within this field,
   Elo scores are most of the time computed from a single round-robin                             namely AFES (French Association for the Study of Soils) and GeoRezo
                                                                                                  (network for all French-speaking geomaticians) to obtain data describ-
tournament, where each contestant meets every other participant. In                               ing the characteristics of their members. We observe the same gender
                                                                                                  and education bias (Fig. 5).
this study, the 120 evaluated maps are split into 15 groups according
                                                                                                      The 263 respondents work in a wide diversity of organizations
to the spatial extent they cover, each group containing 8 alternative                             (see Fig. 6). Researchers are overrepresented (25%). Among the 57
                                                                                                  respondents who did not indicate where they work, we notice a high
representations of the same spatial information. Only maps from the                               share of students (19, or 33%).

<a id="p006-b008"></a>

<!-- p006-b008 -->
same group can meet each other: Elo scores are therefore computed                                     The vast majority of our respondents come from France (237), but
                                                                                                  we gathered 25 responses from other countries: Algeria (2), Australia
from 15 round-robin tournaments.                                                                  (1), Brazil (8), Czech Republic (1), Germany (1), Hungary (1), Italy (1),
                                                                                                  Morocco (1), the Netherlands (7), Tunisia (1) and the United States (1).
2.3. Linking elo scores to map characteristics                                                    60% of the non-French respondents work in a research institute or a
                                                                                                  university.
    From there, we tried to identify trends and relationships between
user preferences and map characteristics. We computed descriptors                                 3.3. Global preferences
for all of the 120 maps, such as their mean spatial resolution, mean
and variance of uncertainty values, mean and variance of soil quality                                 Elo scores for all maps were computed from the 263 × 10 choices
values, and performed a basic descriptive data analysis (scatter plots,                           made by respondents and were related to their uncertainty visual-
boxplots...) to identify factors which might be related to Elo scores of
the maps.

<a id="p006-b009"></a>

<!-- p006-b009 -->
2.4. Positioning maps along the uncertainty/spatial resolution trade-off

<a id="p006-b010"></a>

<!-- p006-b010 -->
According to Whelan and McBratney (1999), the value of a map for
decision-making depends on two factors: the displayed attribute values
and the displayed uncertainty values. In Courteille et al. (2024), we
introduced metrics to quantify these two factors from a map whose set
of zones or pixels is noted , and which allow to position each map
along the uncertainty/spatial resolution trade-off we highlighted. These
are:

<a id="p006-b011"></a>

<!-- p006-b011 -->
• the variance of predicted attribute values:
       𝐼 = 1 ∑ 𝑧(𝜇𝑧 − 𝜇̄)2 (1)
              𝑧∈

<a id="p006-b012"></a>

<!-- p006-b012 -->
where 𝑧 is the area of zone 𝑧 ∈ ,  the total area of the map,
       𝜇𝑧 the attribute value of zone 𝑧, and 𝜇̄ the mean attribute value
       over the whole map, computed as follows:
       𝜇̄ = 1 ∑ 𝑧𝜇𝑧 (2)

<a id="p006-b013"></a>

<!-- p006-b013 -->
 𝑧∈

<a id="p006-b014"></a>

<!-- p006-b014 -->
6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
L. Courteille et al.                                                         Geoderma 459 (2025) 117302

<a id="p007-b002"></a>

<!-- p007-b002 -->
Fig. 5. To assess the representativeness of our sample compared to the target population, we compared its characteristics with those of larger groups that bring together potential
end-users.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Fig. 6. Respondents’ workplaces.

<a id="p007-b004"></a>

<!-- p007-b004 -->
ization and aggregation level. One-way ANOVAs were conducted to              aggregated maps (level 1) do not have significantly higher or lower
determine whether the observed differences between the average Elo           Elo scores than maps with different aggregation levels.
score of maps for each aggregation level were statistically significant.
Tukey’s post-hoc tests were used to perform pairwise comparisons             3.4. Factors influencing preferences
between groups. Fig. 7 shows that end-users significantly preferred
S-maps over D-maps, and prefer moderately aggregated maps (level                 We noted no difference in the preferences across the different end-
2) over raster and heavily aggregated ones (levels 0 and 3). Slightly        user groups, and notably researchers versus practitioners. Moreover, we

<a id="p007-b005"></a>

<!-- p007-b005 -->
7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
L. Courteille et al.                                                                                                                 Geoderma 459 (2025) 117302

<a id="p008-b002"></a>

<!-- p008-b002 -->
3.5. Preferences across spatial contexts

<a id="p008-b003"></a>

<!-- p008-b003 -->
The expected trade-off between uncertainty and information con-
                                                                                           tent, as introduced by Courteille et al. (2024), was observed in all
                                                                                           but one of the 15 spatial contexts. Both uncertainty and information
                                                                                           content monotonously decreased with spatial aggregation (see Figs. 8
                                                                                           and 9). However, for spatial context E, the quantity of information
                                                                                           seemed to dramatically increase for the highest aggregation level. This
                                                                                           was due to the presence of a large zone with an extreme soil quality
                                                                                           value which maximized the variance of the predicted values (see Fig.
                                                                                           11).

<a id="p008-b004"></a>

<!-- p008-b004 -->
Consequently, as Fig. 10 shows, the 𝐼 −𝑈 quantity, highlighting how
                                                                                           optimal the representation is with respect to the uncertainty/spatial
                                                                                           resolution trade-off, is always maximized at intermediate aggregation
                                                                                           levels with the noticeable exception of spatial extent E that was evoked
                                                                                           above. Moreover, in 10 out of the 15 spatial contexts, the preferred
                                                                                           representation is among the two optimal representations along the
                                                                                           highlighted compromise (A, C, F, G, H, I, J, K, M, N). In three spatial
                                                                                           contexts (B, L and O) the respondents significantly preferred a map with
                                                                                           a larger level of aggregation than the one matching the best compro-
                                                                                           mise. Among the three, it is worth noting that O exhibited an extremely
                                                                                           high level of information content which may explain this preference.
                                                                                           Besides, in two spatial contexts (D and E), respondents significantly
                                                                                           preferred a higher spatial resolution map than the one matching the
                                                                                           compromise. Interestingly, spatial context D was the only one for
                                                                                           which respondents preferred the usual raster representation. This can
                                                                                           be explained by the extremely low level of uncertainty observed for this
                                                                                           spatial context. Preferences therefore remain unexplained in only 3 out
                                                                                           of the 15 studied spatial contexts.

<a id="p008-b005"></a>

<!-- p008-b005 -->
3.6. Results of the thematic analysis

<a id="p008-b006"></a>

<!-- p008-b006 -->
Fig. 7. Boxplots of Elo scores according to the modalities of the two variables tested         98 comments were left by respondents, whose length ranged from
in the frame of our study: uncertainty visualization and aggregation level.                1 to 356 words. They were broken down into 178 pieces of text
                                                                                           (snipets), each of them expressing a single idea, and were assigned
also controlled for many other parameters such as expertise in produc-                     descriptive labels. The 9 labels were grouped into 3 main themes:
tion of soil maps and soil uncertainty or on use of soil maps and soil                     General comments, Comments on the D uncertainty visualization, Comments
uncertainty, confidence, global easiness, which also have no significant                   on aggregated maps. The main expressed ideas are listed in Table 1.
impact in explaining any heterogeneity of preferences. Moreover, we
observed that preference patterns remained consistent whatever the                             Opinions about the survey were overall positive. A high number of
decision respondents were asked to make in the survey (convert or                          respondents expressed their interest in the approach, and enjoyed being
conserve land).                                                                            confronted to the complexity of deciding from uncertain data. Some
                                                                                           respondents emphasized that the presented maps would be very useful
    Our descriptive analysis also showed that none of computed map                         from an operational point of view. Finally, many comments indicated
descriptors (mean spatial resolution, mean and variance of uncertainty                     that the survey was well constructed, often mentioning the benefits of
values, mean and variance of soil quality values) had a clear link with                    the tutorial stage.
the Elo scores of the maps. Clear patterns could not be identified even
when focusing on some groups of respondents: researchers, practition-                          The comments on the D uncertainty visualization are coherent with
ers, experts in soil data, or by splitting the dataset according to the                    what the global analysis clearly demonstrated, and indicate that S-maps
decision-making scenario, gender, or education level.                                      are preferred over D-maps due to readability issues.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Negative comments on aggregated maps focus for the most part on
                                                                                           their insufficient spatial resolution. Surprisingly, the positive comments
                                                                                           about aggregated maps only evoke their improved readability, but none
                                                                                           mention their reduced uncertainty.

<a id="p008-b008"></a>

<!-- p008-b008 -->
4. Discussion

<a id="p008-b009"></a>

<!-- p008-b009 -->
4.1. Survey methodology

<a id="p008-b010"></a>

<!-- p008-b010 -->
As advocated by many authors in the Digital Soil Mapping com-
                                                                                           munity (Wadoux et al., 2021) and beyond (Neuendorf et al., 2018;
                                                                                           Grêt-Regamey et al., 2013), we engaged with users of environmental
                                                                                           data to identify meaningful representations of spatial uncertainty that
                                                                                           help them make decisions. To the best of our knowledge, our study
                                                                                           was the first to do so: Loiseau et al. (2020) and Kunz et al. (2011)
                                                                                           had already applied alternative uncertainty visualizations respectively
                                                                                           to soil maps and natural hazard maps, with the aim of better conveying

<a id="p008-b011"></a>

<!-- p008-b011 -->
8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
L. Courteille et al.  Geoderma 459 (2025) 117302

<a id="p009-b002"></a>

<!-- p009-b002 -->
Fig. 8. Evolution of the total uncertainty 𝑈 of the submitted maps with spatial aggregation, for each of the 15 selected spatial contexts. Each point represents a map, with a
given aggregation level: 0, 1, 2 or 3.

<a id="p009-b003"></a>

<!-- p009-b003 -->
Fig. 9. Evolution of the total information content 𝐼 of the submitted maps with spatial aggregation, for each of the 15 selected spatial contexts.
                                                                                                    9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
L. Courteille et al.                                                          Geoderma 459 (2025) 117302

<a id="p010-b002"></a>

<!-- p010-b002 -->
Fig. 10. Evolution of the 𝐼 − 𝑈 of the submitted maps with spatial aggregation, for each of the 15 selected spatial contexts. The color of each dot indicates if it was judged to
be the first, second, third or fourth most preferable representation of the spatial context by end-users.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Fig. 11. Examples of maps that were preferred by respondents despite their suboptimal position along the uncertainty/spatial resolution trade-off.

<a id="p010-b004"></a>

<!-- p010-b004 -->
the notion of uncertainty to users, but these studies did not involve         that their preferences reflect the ability of maps to support decision-
end-users to verify whether this objective was met.                           making, and not other irrelevant criteria such as the aesthetic aspect of
                                                                              maps.
    We designed a survey structured in four stages. The second stage
is a tutorial which includes a map-reading exercise and two practice              We collected a representative sample of 263 responses. Most of the
questions to prepare for the third stage. This tutorial allowed us to         general feedback we received was positive, and confirmed decision
make sure they were able to interpret and use the visualized uncertainty      makers’ current needs for new ways to create maps that are both
information. The third stage is a decision-making exercise. We claim          user-friendly (easy to read) and informative, in order to better assist
that this stage made the respondents aware of the complexity of mak-          decision-making. Thanks to the tutorial stage, the respondents’ self-
ing land-planning decisions from uncertain data before eliciting their        reported levels of understanding are high, and we did not spot any
preferences in the fourth and last stage. As a consequence, we assume         protest answers that might have indicated their disengagement.

<a id="p010-b005"></a>

<!-- p010-b005 -->
10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
L. Courteille et al.                                                                              Geoderma 459 (2025) 117302

<a id="p011-b002"></a>

<!-- p011-b002 -->
Table 1
Results of the thematic analysis showing the main ideas expressed through respondents’ comments.

<a id="p011-b003"></a>

<!-- p011-b003 -->
Theme                      Code                       n of respondents                            Sample quotes
                                                      contributing
                                                                                                  ‘‘It was very interesting to put yourself in the shoes of an elected official who is
Relevance of the study Positive (insightful) 32                                                   faced with tools that can sometimes be complex’’ ; ‘‘Very interesting study on
                                                                                                  the representation of data and the perception we can have of it ’’; ‘‘This is a
                           Positive (relevant for     7                                           very interesting study that addresses a weak point in digital soil maps: their
                                                                                                  poor usability for non-specialist users’’.
                           decision makers)                                                       ‘‘In my opinion, this type of representation would be a great help in
                                                                                                  understanding/deciding whether or not a plot of land should be artificialised,
                           Positive (well designed)   12                                          particularly in the ‘Zero net land take’ context ’’.; ‘‘A project that will be
                                                                                                  extremely useful for local councils!’’
                           Negative (too tedious for  16                                          ‘‘Well designed (tutorial and choice of examples to analyse)’’ ; ‘‘The tutorial
                                                                                                  helped a lot to make the survey easy to understand’’.
                           decision makers)                                                       ‘‘Operationally speaking, I can’t see elected representatives working with such
                                                                                                  maps. Too complicated, not intuitive enough, with margins of error that are
Comments on the D          Positive                   4                                           sometimes unmanageable, and therefore devoid of operational meaning ’’.; ‘‘I
                                                                                                  doubt that uninformed and unaccompanied decision makers will be able to
uncertainty visualization                                                                         make decisions with this type of map’’.; ‘‘It’s a difficult exercise, which took me
                                                                                                  over 30 min. It is not suitable for decision makers’’.
                           Negative                   18
                                                                                                  ‘‘I realised that separate maps were my preference at first. But later, as I began
Comments on aggregated     Positive                   6                                           to see maps with superimposed dots, I found them more satisfactory’’. ;
                                                                                                  ‘‘Switching from one card to another can be complicated, so points are
maps                                                                                              preferable’’.
                                                                                                  ‘‘Dot pattern maps are the most practical, but they give you a headache. I
                           Negative                   6                                           couldn’t see myself using them on a daily basis in the medium to long term’’.;
                                                                                                  ‘‘The association of the two maps without being able to dissociate them was
                                                                                                  destabilising ’’.

<a id="p011-b004"></a>

<!-- p011-b004 -->
‘‘I have a clear preference for a high level of aggregation (level 2). It makes
                                                                                                  the map easier to read, especially if the exercise is aimed at a non-specialist
                                                                                                  decision maker (colours are easier to read, and the generalisation of polygons
                                                                                                  simplifies reading and decision-making)’’.
                                                                                                  ‘‘With heavily aggregated maps, it seems to me that there may be a temptation
                                                                                                  to rush to a decision, because it is simpler to make, when you overlook the
                                                                                                  diversity of situations within a plot ’’.; ‘‘The non-aggregated map gives me the
                                                                                                  feeling that I’m deciding on a more detailed basis’’

<a id="p011-b005"></a>

<!-- p011-b005 -->
Reaching the intended map audience was a challenge, since their             interactions between the background and foreground colors of the
workloads do not leave them much time to delve into a long and                  map. Such a representation is also unfamiliar for end-users who are
complex survey. We believe that the participation success of this survey        used to dissociating soil quality and uncertainty information (Loiseau
is due to the care with which we designed it. The survey took over a            et al., 2020). However, three respondents found this representation
year to complete, and went through several pilot phases with a smaller          convenient to see soil quality and uncertainty on the same map, as
number of test participants. This process led to substantial improve-           it saved them having to move their eyes back and forth between two
ments of the survey, such as the addition of the tutorial. There were           separate maps (like in Viard et al. (2011), where adjacent maps were
also other modifications that decreased the mental strain of the task, in-      shown to induce a perceptual and cognitive overload).
cluding: changes in the color palettes and spatial scales to improve map
readability; the addition of explicit thumbnails above the map legend,              In light of these results, it would be relevant to evaluate end-users’
to clearly indicate to the user the uncertainty visualization/aggregation       preferences regarding other coincident and adjacent uncertainty repre-
level of the presented maps; and the addition of outlined plots to the          sentations: uncertainty information could be encoded using other visual
displayed maps in the last stage, to help participants choose the most          variables like color saturation, fuzziness, transparency (MacEachren
suitable map for decision-making.                                               et al., 2012; Scholz and Lu, 2014) instead of a color hue (the 7-color
                                                                                palette for soil quality values) and luminance (grayscale palette for un-
    Finally, it is worth noticing that the tutorial takes a substantial         certainty). Integral visualization approaches, which make uncertainty
amount of time in the survey: respondents took a median time of 16 min          and soil information difficult to separate perceptually (Kinkeldey et al.,
to complete it, split into on average 8 min and 40 s for the map-reading        2014) could also be tested, like value-suppressing palettes (Correll
exercise and 7 min and 20 s for the decision-making exercise. This              et al., 2018, and applied to soil maps in Loiseau et al. (2020)).
duration accounts for more than half of the time required to complete
the full survey, but for all the reasons stated above, it was an essential          A notable limitation of our study is that only one alternative un-
part of this user study. We advise readers planning to conduct similar          certainty visualization (‘‘dot pattern’’) was evaluated. Assessing more
studies to design a tutorial stage to train respondents and ensure the          representation options requires more comparisons and more partici-
quality of responses.                                                           pants, resulting in a even longer survey duration (MacKenzie, 2024). It
                                                                                also means having a longer tutorial stage, since making the respondents
4.2. Exploration of user preferences regarding uncertainty visualization        familiar with each representation takes time. In our questionnaire, this
                                                                                time was limited due to the similarity between the D and default S
    Our analysis demonstrated that end-users clearly prefer the ‘‘sep-          visualizations: in both, uncertainty is depicted via the same gray scale
arate maps’’ adjacent uncertainty visualization to the ‘‘dot pattern’’          palette.
coincident one. This preference can be attributed to the difficulties
participants encountered in reading the ‘‘dot pattern’’, mainly due             4.3. Exploration of users’ perception of the trade-off between uncertainty
to two factors: (a) the size of the displayed maps, which was too               and spatial resolution
small to comfortably read the point values (note that the map size
was constrained by the LimeSurvey software); and (b) the chromatic                  In Courteille et al. (2024), we presented spatial aggregation as a
                                                                                way to decrease the – usually intractable – prediction uncertainty of

<a id="p011-b006"></a>

<!-- p011-b006 -->
11

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
L. Courteille et al.                                                                                                                                             Geoderma 459 (2025) 117302

<a id="p012-b002"></a>

<!-- p012-b002 -->
the spatial information displayed via raster maps. On the other hand,             to read and their uncertainties considerably lower. This prompts us to
aggregating map products leads to a loss of spatial details which might           caution against the misuse of spatial aggregation as a means to reduce
be needed for decision-making. This study was carried out to assess               cartographic uncertainty. When end-users cannot make a decision from
where users’ preferences lie along this compromise.                               the map whose resolution matches the decision scale, such as due to
                                                                                  excessive uncertainty, they should face uncertainty instead of turning
    Our results show that end-users usually prefer moderately aggre-              to more aggregated maps which would only make decision-making
gated maps to both raster and heavily aggregated ones. It is the first            artificially easier. Options they may consider to face this uncertainty
time that user preferences regarding the level of spatial aggregation of          include visiting the soil location in real in practice/real life before
a map product have been assessed. Some studies compared maps with                 deciding, applying the precautionary principle, or deciding to postpone
different spatial resolutions and tried to identify the best one in terms of      making a decision. More generally, in order to appropriately cope with
information content (Whelan and McBratney, 1999) and suitability for              inherent uncertainties, a dialogue between soil scientists, planners and
making a spatial conservation prioritization decision (Arponen et al.,            decision makers is needed (Lark et al., 2022). This collaboration is
2012), but did so without involving end-users. These global results are           important, for example, for deriving criteria to judge which levels of
in line with the hypothesis we presented in Courteille et al. (2024),             uncertainty are acceptable with respect to the potential consequences
stating that end-users may prefer intermediate aggregated map prod-               of the land planning decisions (Neuendorf et al., 2018).
ucts that have a much lower overall uncertainty, but whose spatial
information is sufficiently detailed.                                             4.4. The potential of interactivity for visualizing uncertain spatial informa-
                                                                                  tion
    The analysis of user preferences by spatial context (Fig. 10) supports
this view: in ten out the fifteen contexts, the preferred representation              Despite a large number of respondents, we could not pinpoint the
is among the two optimal representations along the presented com-                 exact factors influencing user preferences for spatial resolution and map
promise. In two of the five contexts where user preferences do not                uncertainty. We however found that these preferences were consistent
follow the compromise, preferences can be explained by unusually                  across different end-user groups. However, we could only compare pref-
low uncertainty, or high information content. Preferences could not be            erences between broad groups (e.g., researchers vs. decision makers,
understood in light of the uncertainty/spatial resolution compromise in           soil data experts vs. novices) since computing Elo scores require a
only three contexts. Overall, the alignment observed in most contexts             large number of choices. Gathering more responses could reveal finer
between the theoretical compromise and user preferences suggests                  details, such as differences in preferences between people working in
that the 𝐼-𝑈 metric – which locates each map along the compromise                 regional vs. communal councils. However, we believe that end-user
spectrum (see Fig. 10) – could serve as a valuable foundation for                 preferences are also shaped by personal factors that are not related to
developing guidelines to design maps that better meet end-user needs.             end-users’ jobs or workplaces, such as perception of spatial resolution,
                                                                                  background, where they sit in respect of any conflict over land use,
    The comments of respondents provided some valuable insight into               visual acuity, fatigue, and mood. This leads us to doubt whether we
users’ perception of spatial aggregation. Many comments on aggregated             could identify homogeneous preference patterns, even when focusing
maps notably show that end-users tend to be suspicious of aggregated              on very specific end-user groups.
maps, and their distrust grows as the aggregation level increases.
Admittedly, aggregated maps may mask the locations of small land-                     Identifying the factors driving preferences could have helped us
scape elements such as areas of high conservation priority (Lombard               create more precise map production guidelines and tailor them to
et al., 1999) or isolated ecosystem services (Grêt-Regamey et al., 2014),         specific end-user groups. However, our study suggests that there is
resulting in a loss of valuable information which can then lead to                no single map representation that works for everyone, even within a
different planning decisions (Neuendorf et al., 2021). This echoes the            given end-user group. This is in line with many other studies involving
remark made in Arrouays et al. (2020) about the tendency of end-users             respondents which concluded that no spatial representation type can
to interpret spatial information as more accurate when presented at a             be used as a panacea (Klein et al., 2015): according to the context
fine resolution compared to the same information delivered at a coarser           and individual characteristics, user expectations and preferences vary
resolution. We believe that this bias persists because end-users are not          regarding spatial resolution (Hauck et al., 2013) and uncertainty visu-
sufficiently aware of the high uncertainty that usually comes with high-          alization (Evans, 1997). These preferences might also vary depending
resolution data. The fact that respondents completed a decision-making            on the type of environmental data that is represented: maps of species
exercise in which they were explicitly asked to consider uncertainty,             distributions, of ecosystem services provision...
seems to have prevented this bias to drive user preferences: the raster
representation was the preferred choice in only one spatial context,                  It is therefore worth exploring the many possibilities offered by
where it happens to have an unusually low uncertainty. High resolution            interactive visualizations of environmental data in the future. Inter-
data is not the most preferable option for end-users, when it involves            active map visualization refers to the visualization of a map through
dealing with high uncertainties — instead, participants are willing to            a computerized system, which extends users’ exploratory capabilities
let go some spatial detail to facilitate their decision-making.                   far beyond what is possible with static maps (Rist and Masoodian,
                                                                                  2021): it allows the user to change the display parameters, to formulate
    Respondents’ comments also point out that making decisions from               requests to retrieve information, or to modify the map itself through
heavily aggregated maps is easier, because the uncertainty is generally           more complex intervention. Interactive maps have been developed and
very low, and there are only one or two soil quality values to read               tested for decades (Pebesma et al., 2007; Kunz et al., 2011), but are
when making a decision at the plot level. Moreover, many comments                 far from being the norm. Most maps are now produced in digital raster
emphasized that aggregated maps are much more ergonomical, since                  and vector formats, and are usually explored by end-users using the
their colors are easier to read as opposed to raster maps whose pixella-          most basic functions of GIS software: zooming, clicking to retrieve the
tion makes it harder to retrieve information. In many ways, aggregated            exact values from the displayed pixels or areas... In the case of the
maps seem to fulfill the need of decision makers for information                  presented digital soil maps, an interactive cartographic information
that is easily understood (Neuendorf et al., 2018), and for reduced               system would open up many more possibilities: additional information
uncertainty – (Borowski and Hare, 2007), a study involving water                  windows or widgets could offer important details about soil quality as-
managers, showed that they consider conducting and communicating                  sessment methods and uncertainty calculations, different customizable
uncertainty analysis to be less important than improving models to                data visualization methods could be offered (Kunz et al., 2011), the user
reduce uncertainty.                                                               could visualize the map at different aggregation levels before selecting
                                                                                  the most suitable one... Our study can be seen as an attempt to identify
    On the whole, aggregated maps raised suspicion, but were some-
times chosen even though their resolutions were objectively too coarse
to support decisions at plot-level, probably because they were easier

<a id="p012-b003"></a>

<!-- p012-b003 -->
12

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
L. Courteille et al.                                                                                                                                            Geoderma 459 (2025) 117302

<a id="p013-b002"></a>

<!-- p013-b002 -->
reference levels of aggregation and uncertainty visualizations that suit         CRediT authorship contribution statement
a majority of users and can be used as default settings, especially for
novices who may not know what parameters to select.                                  Léa Courteille: Writing – original draft, Visualization, Validation,
                                                                                 Methodology, Investigation, Formal analysis, Conceptualization. Léa
    But it is still questionable whether the user should be given the            Tardieu: Writing – review & editing, Supervision, Methodology, In-
option to select a display mode according to their preferences. A limi-          vestigation, Conceptualization. Nadia Boukhelifa: Writing – review
tation of the results presented here is that they rely on end-users’ stated      & editing, Visualization, Supervision, Methodology, Investigation. Eve-
preferences. However, it has been shown that user preferences are not            lyne Lutton: Writing – review & editing, Supervision, Methodology, In-
a good indicator of user performance in a given task (Pappenberger               vestigation, Conceptualization. Philippe Lagacherie: Writing – review
et al., 2013; MacEachren et al., 2005), generally evaluated through              & editing, Supervision, Project administration, Methodology, Investiga-
metrics such as accuracy and speed (Kinkeldey et al., 2014). In the              tion, Conceptualization.
case of decisions based on environmental maps, there is rarely a right
answer and therefore evaluating accuracy on a decision-making task               Ethics
is highly error-prone (Hullman, 2016). Future research in this field
should therefore determine whether displaying soil information with                  Our survey was approved by the Research Ethics Committee (CER)
different aggregation levels or uncertainty visualizations (Aerts et al.,        of the Paris-Saclay University (reference CER-Paris-Saclay-2023-081B).
2003) leads to users arriving at different conclusions about the data
when performing real-world decision tasks, using revealed preferences            Declaration of competing interest
methods.
                                                                                     The authors declare that they have no known competing finan-
5. Conclusion                                                                    cial interests or personal relationships that could have appeared to
                                                                                 influence the work reported in this paper.
    Spatial aggregation and uncertainty visualization have been identi-
fied by the DSM community as the two main levers for better commu-               Acknowledgments
nicating uncertainty to end-users. For the first time, users were asked
for their opinions on the best way to represent uncertainty on maps                  The authors gratefully acknowledge INRAE for funding Léa Courteille’s
used for decision support. The survey was judged favorably by the                PhD-project.
respondents despite its length and complexity. The study identified
overall trends (preference for visualizing uncertainty on a separate                 The authors would like to warmly thank all the respondents for their
map, and preference for intermediate aggregation levels) but a large             time and effort, and for leaving insightful comments. Most importantly,
share of preference patterns remains unexplained. Even if the majority           we could not have gathered so many responses without the support
of user choices are close to the optimal representation with respect to          of the people who helped disseminate the survey through their profes-
the uncertainty-spatial resolution trade-off that we highlighted, other          sional, virtual and sometimes personal networks. We particularly wish
objective and subjective factors come into play. Given this result, it           to thank Laurent Alborino, Maud Bessaguet, Jean-Pierre Chéry, Céline
is not possible to give precise indications as to how a soil map suited          Collin-Bellier, Bruno Depresle, Patrick Duchez, Anne Fromage-Mariette,
for decision-making should be designed. An interactive representation            Stella Gass, Frédéric Portet, Nicolas Py, Davide Rizzo, Anouk Robillard
would allow each user to choose their preferred representation, ac-              and Joëlle Sauter.
cording to the level of spatial detail they need and their tolerance to
uncertainty. But this needs to be accompanied by more education and              Appendix
training in cartographic uncertainty to avoid misuse of such interfaces.
On a final note, we hope that this work and its results will help                    See Table A.1.
scientists in soil science, but also in other environmental mapping
communities (e.g. biodiversity, ecosystem services) to design maps that
better meet the needs of their end-users.

<a id="p013-b003"></a>

<!-- p013-b003 -->
Table A.1
Networks in which the survey has been distributed.

<a id="p013-b004"></a>

<!-- p013-b004 -->
Category of stakeholders  Network/institution                                              Medium for dissemination

<a id="p013-b005"></a>

<!-- p013-b005 -->
Urban planners            National Federation of urban planning agencies                   Interview (4 interviewees)
Geomaticians              National Federation of territorial coherence schemes             Interview (1 interviewee)
                          ‘‘Zero net land take’’ network                                   Interview (1 interviewee)
                          ADEME network                                                    Mailing list
                          French Biodiversity Office (OFB)                                 Mailing list
                          National Federation for Territorial Coherence programs           Mailing list
                          Idealco Platform (collaborative platform for the public sector)  Post
                          National direction for Planning, Housing and Nature              Personal contacts
                          Institut Paris Région                                            Personal contacts
                          Montpellier Métropole                                            Personal contacts
                          SAFER Occitanie                                                  Personal contacts
                          DRAAF Occitanie                                                  Personal contacts
                          DRAAF Normandie                                                  Personal contacts
                          Île-de-France Region                                             Personal contacts
                          Communes forestières                                             Personal contacts
                          ADEME ‘‘Soil quality evaluation’’ network                        Mailing list
                          ‘‘Soil and territory’’ network                                   Mailing list
                          General Commission for Sustainable Development                   Mailing list
                          GeoRezo                                                          Internet forum
                          French National Forest Office (ONF)                              Personal contacts
                          National Institute of Geographic and Forest Information          Mailing list
                          OpenIG (Geodata resource center in Occitanie)                    Newsletter
                          KaruGéo (Geodata resource center in Guadeloupe) via newsletter   Newsletter
                          IDéO (Geodata resource center in Bourgogne-Franche-Comté)        Website

<a id="p013-b006"></a>

<!-- p013-b006 -->
(continued on next page)

<a id="p013-b007"></a>

<!-- p013-b007 -->
13

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
L. Courteille et al.                                Network/institution                                                                            Geoderma 459 (2025) 117302
                        Table A.1 (continued).
                          Category of stakeholders  RGD Savoie-Mont-Blanc (Geodata resource center in Savoie)               Medium for dissemination
                                                    Theia (national geodata resource center)
                          Soil experts              Sol’En Vie                                                              Newsletter and LinkedIn
                          Researchers               AFES (French Association for the study of soils)                        Personal contacts
                                                    LISAH Research Unit                                                     Blog post
                                                    TETIS Research Unit                                            (CIRED)  Mailing list
                                                    Espace-Dev Research Unit                                                Mailing list
                                                    LSE Research Unit                                                       Mailing list
                                                    PSAE Research Unit                                                      Mailing list
                                                    LESSEM Research Unit                                                    Mailing list
                                                    International research center for Development and Environment           Mailing list
                                                    MUSE Project participants                                               Mailing list
                                                    Idefese project partners                                                Mailing list
                                                    French National Ecosystem Assessment (Efese)                            Mailing list
                                                    Observatory of the nocturnal environment                                Personal contacts
                                                    Géotamtam                                                               Platform post
                                                    Pedometron                                                              Personal contacts
                                                    French Foundation for Biodiversity Research (FRB)                       Mailing list
                                                                                                                            Newsletter
                                                                                                                            Twitter

<a id="p014-b002"></a>

<!-- p014-b002 -->
Data availability                                                                              Courteille, L., Lagacherie, P., Boukhelifa, N., Lutton, E., Tardieu, L., 2024. Using spatial
                                                                                                    aggregation of soil multifunctionality maps to support uncertainty-aware planning
    Data will be made available on request.                                                         decisions. Eur. J. Soil Sci. http://dx.doi.org/10.1111/ejss.13523.

<a id="p014-b003"></a>

<!-- p014-b003 -->
References                                                                                     Elo, A., Sloan, S., 1978/2008. The Rating of Chessplayers: Past and Present. Ishi Press
                                                                                                    International.
Aerts, J., Clarke, K., Keuper, A., 2003. Testing popular visualization techniques for
     representing model uncertainty cartography and geographic information. Sci. 30,           Evans, B., 1997. Dynamic display of spatial data-reliability: Does it benefit the map
     249–261. http://dx.doi.org/10.1559/152304003100011180.                                         user. Comput. Geosci. 23, 409–422.

<a id="p014-b004"></a>

<!-- p014-b004 -->
Angelini, M., Heuvelink, G., Lagacherie, P., 2023. A multivariate approach for mapping         Evans-Cowley, J., Akar, G., 2014. Streetseen visual survey tool for determining factors
     a soil quality index and its uncertainty in southern france, European. J. Soil Sci.            that make a street attractive for bicycling. Transp. Res. Rec. 2468, 19–27. http:
     74, e13345. http://dx.doi.org/10.1111/ejss.13345.                                              //dx.doi.org/10.3141/2468-03.

<a id="p014-b005"></a>

<!-- p014-b005 -->
Arponen, A., Lehtomäki, J., Leppänen, J., Tomppo, E., Moilanen, A., 2012. Effects              Richer-de Forges, A., Arrouays, D., Bardy, M., Bispo, A., Lagacherie, P., Laroche, B.,
     of connectivity and spatial resolution of analyses on conservation prioritization              Lemercier, B., Sauter, J., Voltz, M., 2019. Mapping of soils and land-related
     across large extents. Conserv. Biol. 26, 294–304. http://dx.doi.org/10.1111/j.1523-            environmental attributes in france: analysis of end-users’ needs. Sustain. 11, 2940.
     1739.2011.01814.x.                                                                             http://dx.doi.org/10.3390/su11102940.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Arrouays, D., Grundy, M., Hartemink, A., Hempel, J., Heuvelink, G., Hong, S.,                  Goodspeed, R., 2017. Research note: An evaluation of the elo algorithm for pairwise
     Lagacherie, P., Lelyk, G., McBratney, A., McKenzie, N., et al., 2014. Globalsoilmap:           visual assessment surveys. Landsc. Urban Plan. 157, 131–137. http://dx.doi.org/
     Toward a fine-resolution global grid of soil properties. Adv. Agron. 125, 93–134.              10.1016/j.landurbplan.2016.06.009.
     http://dx.doi.org/10.1016/B978-0-12-800137-0.00003-0.
                                                                                               Grêt-Regamey, A., Brunner, S., Altwegg, J., Bebi, P., 2013. Facing uncertainty in ecosys-
Arrouays, D., McBratney, A., Bouma, J., Libohova, Z., Forges, A.Richer-de., Mor-                    tem services-based resource management. J. Environ. Manag. 127, S145–S154.
     gan, C.L., Roudier, P., Poggio, L., Mulder, V., 2020. Impressions of digital soil              http://dx.doi.org/10.1016/j.jenvman.2012.07.028.
     maps: The good, the not so good, and making them ever better. Geoderma Reg.
     20, e00255. http://dx.doi.org/10.1016/j.geodrs.2020.e00255.                               Grêt-Regamey, A., Weibel, B., Bagstad, K., Ferrari, M., Geneletti, D., Klug, H.,
                                                                                                    Schirpke, U., Tappeiner, U., 2014. On the effects of scale for ecosystem services
Bonfatti, B., Hartemink, A., Giasson, E., Tornquist, C., Adhikari, K., 2016. Digital                mapping. PloS One 9, e112601. http://dx.doi.org/10.1371/journal.pone.0112601.
     mapping of soil carbon in a viticultural region of southern brazil. Geoderma 261,
     204–221. http://dx.doi.org/10.1016/j.geoderma.2015.07.016.                                Harrower, M., Brewer, C.A., 2003. Colorbrewer. org: an online tool for selecting colour
                                                                                                    schemes for maps. Cartogr. J. 40, 27–37.
Borowski, I., Hare, M., 2007. Exploring the gap between water managers and re-
     searchers: difficulties of model-based tools to support practical water management.       Hauck, J., Görg, C., Varjopuro, R., Ratamäki, O., Maes, J., Wittmer, H., Jax, K., 2013.
     Water Resour. Manag. 21, 1049–1074.                                                            Maps have an air of authority: potential benefits and challenges of ecosystem
                                                                                                    service maps at different levels of decision making. Ecosyst. Serv. 4, 25–32.
Boukhelifa, N., Duke, D., 2009. Uncertainty visualization: why might it fail? In: CHI’09            http://dx.doi.org/10.1016/j.ecoser.2012.11.003.
     Extended Abstracts on Human Factors in Computing Systems. pp. 4051–4056.
     http://dx.doi.org/10.1145/1520340.1520616.                                                Hengl, T., Walvoort, D., Brown, A., Rossiter, D., 2004. A double continuous approach
                                                                                                    to visualization and analysis of categorical maps international. J. Geogr. Inf. Sci.
Boukhelifa, N., Perrin, M.-E., Huron, S., Eagan, J., 2017. How data workers cope                    18, 183–202.
     with uncertainty: A task characterisation study. In: Proceedings of the 2017 CHI
     Conference on Human Factors in Computing Systems. pp. 3645–3656. http://dx.               Heuvelink, G., 2014. Uncertainty Quantification of Globalsoilmap Products Global-
     doi.org/10.1145/3025453.3025738.                                                               SoilMap. CRC Press, Boca Raton, FL, USA, pp. 335–340.

<a id="p014-b007"></a>

<!-- p014-b007 -->
Carpendale, S, 2008. Evaluating information visualizations. In: Information Visualiza-         Hullman, J., 2016. Why evaluating uncertainty visualization is error prone. In:
     tion: Human-Centered Issues and Perspectives. Springer, pp. 19–45. http://dx.doi.              Proceedings of the Sixth Workshop on beyond Time and Errors on Novel Evalua-
     org/10.1007/978-3-540-70956-5_2.                                                               tion Methods for Visualization. pp. 143–151. http://dx.doi.org/10.1145/2993901.
                                                                                                    2993919.
Chagumaira, C., Chimungu, J.G., Gashu, D., Nalivata, P.C., Broadley, M.R., Milne, A.E.,
     Lark, R.M., 2020. Communicating uncertainties in spatial predictions of grain             Jansen, J., Woolley, S., Dunstan, P., Foster, S., Hill, N., Haward, M., Johnson, C., 2022.
     micronutrient concentration. Geosci. Commun. Discuss. 2020, 1–28.                              Stop ignoring map uncertainty in biodiversity science and conservation policy. Nat.
                                                                                                    Ecol. Evol. 6, 828–829. http://dx.doi.org/10.1038/s41559-022-01778-z.
Chagumaira, C., Nalivata, P.C., Chimungu, J.G., Gashu, D., Broadley, M.R., Milne, A.E.,
     Lark, R.M., 2022. Stakeholder interpretation of probabilistic representations of          Kinkeldey, C., MacEachren, A., Schiewe, J., 2014. How to assess visual communica-
     uncertainty in spatial information: an example on the nutritional quality of staple            tion of uncertainty? a systematic review of geospatial uncertainty visualisation
     crops. Int. J. Geogr. Inf. Sci. 36, 2446–2472.                                                 user studies. Cartogr. J. 51, 372–386. http://dx.doi.org/10.1179/1743277414Y.
                                                                                                    0000000099.
Clark, A., Howard, K., Woods, A., Penton-Voak, I., Neumann, C., 2018. Why
     rate when you could compare? using the elochoice package to assess pair-                  Klein, T., Celio, E., Grêt-Regamey, A., 2015. Ecosystem services visualization and
     wise comparisons of perceived physical strength. PloS One 13, e0190393,                        communication: A demand analysis approach for designing information and con-
     doi:doi.org/10.1371/journal.pone.0190393.                                                      ceptualizing decision support systems. Ecosyst. Serv. 13, 173–183. http://dx.doi.
                                                                                                    org/10.1016/j.ecoser.2015.02.006.
Clarke, V., Braun, V., 2017. Thematic analysis. J. Posit. Psychol. 12, 297–298. http:
     //dx.doi.org/10.1080/17439760.2016.1262613.                                               Klein, M., Dülmer, H., Ohr, D., Quandt, M., Rosar, U., 2004. Response sets in the
                                                                                                    measurement of values: a comparison of rating and ranking procedures. Int. J.
Correll, M., Moritz, D., Heer, J., 2018. Value-suppressing uncertainty palettes. In:                Public Opin. Res. 16, http://dx.doi.org/10.1093/ijpor/edh041.
     Proceedings of the 2018 CHI Conference on Human Factors in Computing Systems.
     pp. 1–11. http://dx.doi.org/10.1145/3173574.3174216.                                      Kubíček, P., Šašinka, Č., 2011. Thematic uncertainty visualization usability–comparison
                                                                                                    of basic methods. Ann. GIS 17, 253–263. http://dx.doi.org/10.1080/19475683.
                                                                                                    2011.625978.

<a id="p014-b008"></a>

<!-- p014-b008 -->
Kunz, M., Grêt-Regamey, A., Hurni, L., 2011. Visualization of uncertainty in natural
                                                                                                    hazards assessments using an interactive cartographic information system. Nat.
                                                                                                    Hazards 59, 1735–1751. http://dx.doi.org/10.1007/s11069-011-9864-y.

<a id="p014-b009"></a>

<!-- p014-b009 -->
14

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
L. Courteille et al.                                                                                                                                                             Geoderma 459 (2025) 117302

<a id="p015-b002"></a>

<!-- p015-b002 -->
Langlois, J., Guilhaumon, F., Baletaud, F., Casajus, N., Braga, C., Fleuré, V., Kul-              Pappenberger, F., Stephens, E., Thielen, J., Salamon, P., Demeritt, D., Van Andel, S.,
     bicki, M., Loiseau, N., Mouillot, D., Renoult, J., et al., 2022. The aesthetic value of           Wetterhall, F., Alfieri, L., 2013. Visualizing probabilistic flood forecast information:
     reef fishes is globally mismatched to their conservation priorities. PLoS Biol. 20,               expert preferences and perceptions of best practice in uncertainty communication.
     e3001640. http://dx.doi.org/10.1371/journal.pbio.3001640.                                         Hydrol. Process. 27, 132–146. http://dx.doi.org/10.1002/hyp.9253.

<a id="p015-b003"></a>

<!-- p015-b003 -->
Lark, R., Chagumaira, C., Milne, A., 2022. Decisions, uncertainty and spatial                     Pebesma, E., Jong, K.de., Briggs, D., 2007. Interactive visualization of uncertain spatial
     information. Spat. Stat. 50, 100619. http://dx.doi.org/10.1016/j.spasta.2022.                     and spatio-temporal data under different scenarios: an air quality example. Int. J.
     100619.                                                                                           Geogr. Inf. Sci. 21, 515–527. http://dx.doi.org/10.1080/13658810601064009.

<a id="p015-b004"></a>

<!-- p015-b004 -->
LimeSurvey GmBH, 2024. Limesurvey. URL https://www.limesurvey.org/.                               Rabot, E., Guiresse, M., Pittatore, Y., Angelini, M., Keller, C., Lagacherie, P., 2022.
Liu, F., Ting, K., Zhou, Z.-H., 2008. Isolation forest. In: 2008 Eighth Ieee International             Development and spatialization of a soil potential multifunctionality index for
                                                                                                       agriculture (agri-spmi) at the regional scale. case study in the occitanie region
     Conference on Data Mining. IEEE, pp. 413–422. http://dx.doi.org/10.1109/ICDM.                     (france). Soil Secur. 6, 100034. http://dx.doi.org/10.1016/j.soisec.2022.100034.
     2008.17.
Loiseau, Richer-De-Forges, A., Roudier, P., Ducommun, C., Chen, S., Lagacherie, P.,               Rist, T., Masoodian, M., 2021. Interactive map visualizations for supporting environ-
     Arrouays, D., 2020. Essais de représentation cartographique de l’incertitude pour les             mental sustainable development goals. In: IFIP Conference on Human-Computer
     utilisateurs de cartographies des sols par modélisation statistique. Etude et Gestion             Interaction. Springer, pp. 36–46.
     Des Sols 27, 257–275.
Lombard, A., Hilton-Taylor, C., Rebelo, A., Pressey, R., Cowling, R., 1999. Reserve               Russell, P., Gray, C., 1994. Ranking or rating? some data and their implications
     selection in the succulent karoo, south africa: coping with high compositional                    for the measurement of evaluative response. Br. J. Psychol. 85, 79–92. http:
     turnover. Plant Ecol. 142, 35–55. http://dx.doi.org/10.1023/A:1009866126729.                      //dx.doi.org/10.1111/j.2044-8295.1994.tb02509.x.
MacEachren, A., Brewer, C., Pickle, L., 1998. Visualizing georeferenced data: rep-
     resenting reliability of health statistics. Environ. Plan. A 30, 1547–1561. http:            Scholz, R., Lu, Y., 2014. Uncertainty in geographic data on bivariate maps: an
     //dx.doi.org/10.1068/a301547.                                                                     examination of visualization preference and decision making ISPRS. Int. J. Geo-
MacEachren, A., Robinson, A., Hopper, S., Gardner, S., Murray, R., Gahegan, M.,                        Inf. 3, 1180–1197. http://dx.doi.org/10.3390/ijgi3041180.
     Hetzler, E., 2005. Visualizing geospatial information uncertainty: What we know
     and what we need to know. Cartogr. Geogr. Inf. Sci. 32, 139–160. http://dx.doi.              Vaysse, K., Heuvelink, G., Lagacherie, P., 2017. Spatial aggregation of soil property
     org/10.1559/1523040054738936.                                                                     predictions in support of local land management. Soil Use Manag. 33, 299–310.
MacEachren, A., Roth, R., O’Brien, J., Li, B., Swingley, D., Gahegan, M., 2012. Visual                 http://dx.doi.org/10.1111/sum.12350.
     semiotics & uncertainty visualization: An empirical study. IEEE Trans. Vis. Comput.
     Graphics 18, 2496–2505. http://dx.doi.org/10.1109/TVCG.2012.279.                             Viard, T., Caumon, G., Lévy, B., 2011. Adjacent versus coincident representations
MacKenzie, I., 2024. Human–computer interaction: An empirical research perspective.                    of geospatial uncertainty: Which promote better decisions. Comput. Geosci. 37,
Neuendorf, F., Haaren, C.von., Albert, C., 2018. Assessing and coping with uncertainties               511–520. http://dx.doi.org/10.1016/j.cageo.2010.08.004.
     in landscape planning: an overview landscape. Ecology 33, 861–878. http://dx.doi.
     org/10.1007/s10980-018-0643-y.                                                               Wadoux, A.-C., Heuvelink, G., 2023. Uncertainty of spatial averages and totals of
Neuendorf, F., Thiele, J., Albert, C., Haaren, C.von., 2021. Uncertainties in land use                 natural resource maps. Methods Ecol. Evol. 14, 1320–1332. http://dx.doi.org/10.
     data may have substantial effects on environmental planning recommendations: A                    1111/2041-210X.14106.
     plea for careful consideration. Plos One 16, e0260302. http://dx.doi.org/10.1371/
     journal.pone.0260302.                                                                        Wadoux, A.-C., Heuvelink, G., Lark, R., Lagacherie, P., Bouma, J., Mulder, V.,
Padarian, J., McBratney, A., 2023. Quadmap: Variable resolution maps to better                         Libohova, Z., Yang, L., McBratney, A., 2021. Ten challenges for the future of
     represent spatial uncertainty. Comput. Geosci. 181, 105480. http://dx.doi.org/10.                 pedometrics. Geoderma 401, 115155. http://dx.doi.org/10.1016/j.geoderma.2021.
     1016/j.cageo.2023.105480.                                                                         115155.

<a id="p015-b005"></a>

<!-- p015-b005 -->
Ward, J.J., 1963. Hierarchical grouping to optimize an objective function. J. Amer.
                                                                                                       Statist. Assoc. 58, 236–244. http://dx.doi.org/10.1080/01621459.1963.10500845.

<a id="p015-b006"></a>

<!-- p015-b006 -->
Whelan, B., McBratney, A., 1999. Prediction uncertainty and implications for digital
                                                                                                       map resolution. In: Proceedings of the Fourth International Conference on Precision
                                                                                                       Agriculture. John Wiley & Sons, Ltd, pp. 1185–1196. http://dx.doi.org/10.2134/
                                                                                                       1999.precisionagproc4.c21b.

<a id="p015-b007"></a>

<!-- p015-b007 -->
Willemen, L., Burkhard, B., Crossman, N., Drakou, E., Palomo, I., 2015. Est practices
                                                                                                       for mapping ecosystem services. Ecosyst. Serv. 13, 1–5. http://dx.doi.org/10.1016/
                                                                                                       j.ecoser.2015.05.008.

<a id="p015-b008"></a>

<!-- p015-b008 -->
15
