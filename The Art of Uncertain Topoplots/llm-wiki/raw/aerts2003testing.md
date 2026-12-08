---
id: "aerts2003testing"
title: "aerts2003testing"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/aerts2003testing.pdf"
source_sha256: "915f8e8f6ebb9b8126c50e870ec5e4a151602921ef9a2f83cda9c7d39698f73d"
extraction_format: 1
---

# aerts2003testing — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Cartography and Geographic Information Science

<a id="p001-b002"></a>

<!-- p001-b002 -->
ISSN: 1523-0406 (Print) 1545-0465 (Online) Journal homepage: www.tandfonline.com/journals/tcag20

<a id="p001-b003"></a>

<!-- p001-b003 -->
Testing Popular Visualization Techniques for
Representing Model Uncertainty

<a id="p001-b004"></a>

<!-- p001-b004 -->
Jeroen C. J. H. Aerts, Keith C. Clarke & Alex D. Keuper

<a id="p001-b005"></a>

<!-- p001-b005 -->
To cite this article: Jeroen C. J. H. Aerts, Keith C. Clarke & Alex D. Keuper (2003) Testing Popular
Visualization Techniques for Representing Model Uncertainty, Cartography and Geographic
Information Science, 30:3, 249-261, DOI: 10.1559/152304003100011180
To link to this article: https://doi.org/10.1559/152304003100011180

<a id="p001-b006"></a>

<!-- p001-b006 -->
Published online: 14 Mar 2013.
           Submit your article to this journal
           Article views: 714
           View related articles
           Citing articles: 7 View citing articles

<a id="p001-b007"></a>

<!-- p001-b007 -->
Full Terms & Conditions of access and use can be found at
                   https://www.tandfonline.com/action/journalInformation?journalCode=tcag20

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Testing Popular Visualization Techniques for
       Representing Model Uncertainty

<a id="p002-b002"></a>

<!-- p002-b002 -->
Jeroen C.J.H. Aerts, Keith C. Clarke,
                        and Alex D. Keuper

<a id="p002-b003"></a>

<!-- p002-b003 -->
ABSTRACT: Many land allocation issues, such as land-use planning, require input from extensive
spatial databases and involve complex decision-making. Spatial decision support systems (SDSS)
are designed to make these issues more transparent and to support the design and evaluation of
land allocation alternatives. In this paper we analyze techniques for visualizing uncertainty of an
urban growth model called SLEUTH, which is designed to aid decision-makers in the field of
urban planning and fits into the computational framework of an SDSS. Two simple visualization
techniques for portraying uncertainty—static comparison and toggling—are applied to SLEUTH
results and rendered with different background information and color schemes. In order to evaluate
the effectiveness of the two visualization techniques, a web-based survey was developed showing
the visualizations along with questions about the usefulness of the two techniques. The web survey
proved to be quickly accessible and easy to understand by the participants. Participants in the survey
were mainly recruited among planners and decision-makers. They acknowledged the usefulness of
portraying uncertainty for decision-making purposes. They slightly favored the static comparison
technique over toggling. Both visualization techniques were applied to an urban growth case study
for the greater Santa Barbara area in California, USA.

<a id="p002-b004"></a>

<!-- p002-b004 -->
I Introduction                                                         (e.g., Cleaves 1995; Heuvelink 1998; Ehlschlaeger
       t has been demonstrated that simple and                         2002). Managing uncertainty for decision-making
       straightforward simulation models within a                      issues involves quantifying uncertainty, and having a
       Spatial Decision Support System (SDSS) can                      thorough understanding of how uncertainty propa-
 be used to design land-use allocation alternatives                    gates through different operations in the model.
(e.g., Grabaum and Meyer 1998). These models                           Moreover, it involves learning how to make a deci-
 are usually implemented in the so-called “com-                        sion when uncertainty is present and communicating
 putational framework” of the SDSS (Aerts and                          uncertainty to decision-makers. Researchers have
 Heuvelink 2002). Although model results do not                        responded to these issues by developing numer-
 always represent a complete overview of all pos-                      ous concepts and techniques that can be used to
 sible allocation alternatives, they do supply a deci-                 quantify uncertainty and its propagation for deci-
 sion-maker with a quick, and to a certain extent,                     sion-making problems (e.g., Hunter and Goodchild
 reliable overview of feasible solutions.                              1995; Heuvelink 1998).

<a id="p002-b005"></a>

<!-- p002-b005 -->
“Certain extent” refers to the uncertainty of the                       It is commonly agreed that visualizing uncer-
 SDSS and, in this paper, to the uncertainty of an                     tainty is a critical aspect of using spatial data and
 urban growth model called SLEUTH (slope, land                         models within decision-making problems, such as
 use, exclusion, urban extent, transportation, and hill                land allocation problems (Armstrong et al. 1992;
 shade) developed for use within an SDSS environ-                      Goodchild et al. 1994; Hunter 1999). In addition
 ment (Figure 1; Aerts 2002; Clarke and Gaydos 1998).                  there are a considerable number of visualization
Uncertainty in this context may be referred to as                      techniques available to communicate uncertainty
 uncertainty in the input data and model formulations                  of GIS (geographic information system) data and
                                                                       models to users (MacEachren 1994; MacEachren and
 Jeroen Aerts is senior researcher in the Institute for Environmental  Kraak 1997; Pang et al. 1997; Beard and Buttenfield
 Studies (IVM), Vrije Universiteit, Amsterdam, De Boelelaan 1087,      1991; 1999). There is, however, little literature on the
1081 HV Amsterdam, The Netherlands. Tel: +31-20-4449 555,              effectiveness of visualizing uncertainty in this context
 Fax: +31-20-4449 553. E-mail: <Jeroen.Aerts@ivm.falw.vu.              (Nedovic-Budic 1999; Drecki 2000). Research reports
 nl>. Keith Clarke is professor and Alex Keuper is researcher          the importance of understanding user requirements
 in the Department of Geography, Ellison Hall 3611, University of      for visualizing uncertainty, but notes the exclusion
 California, Santa Barbara (UCSB), CA 93106-4060, Santa Barbara,       of human factors in most exploratory visualization
 USA. Tel. +1 805 893 3663, Fax: +1 805 893 3146. E-mail:              research. Relevant and comprehensive studies
<kclarke@geog.ucsb.edu>; <keuper@geog.ucsb.edu>.                       have been conducted by Evans (1997), Leitner and

<a id="p002-b006"></a>

<!-- p002-b006 -->
Cartography and Geographic Information Science, Vol. 30, No. 3, 2003, pp. 249-261

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Buttenfeld (1997; 2000) and Watkins (2000). They             Figure 1. SDSS structure with a decision framework and
describe experiments for evaluating visualization            supporting techniques.
techniques for portraying uncertainty and empha-
size the need for further empirical research to test         employed exclusion measure is the implementation
visual variables and their usefulness for depicting          of an urban growth boundary, beyond which urban
data quality.                                               growth is prohibited. This can be combined with the
                                                             exclusion of urban growth from all preserved areas,
  Although we acknowledge all forms of uncertainty           agricultural lands, and parks.
as important, we will focus in this paper on the visu-
alization of model uncertainty—more specifically               In this paper, we use the model results for a case
the visualization of spatial (GIS) results produced by       study area in Santa Barbara, California (Figure
the urban growth model SLEUTH. This model has               2). The main reason for choosing this area is that
been designed to aid decision-makers in the field            the model has been intensively calibrated on the
of urban planning and fits into the computational            basis of historical data, and that these results are
framework of an SDSS (Figure 1). Our main goal               provided with uncertainty information. We use the
was to derive evidence that uncertainty represen-           “Agricultural” scenario where only land transition from
tations can be considered valuable information in            agricultural land to urban land may occur. Other
decision-making issues. An innovative aspect of              non-urban areas are excluded from urbanization.
this research was to use a web-based approach to            Although planners in the Santa Barbara region
convey the survey and to involve real planners and           have implemented an urban growth boundary, we
decision-makers in the evaluation.                           ran the model without any specific boundary line,
                                                             and urban growth exclusions only referred to water
  The main objectives of this paper are to:                  bodies and parks.
· Apply two popular visualization techniques to
                                                               An example of a model result for the Santa Barbara
     SLEUTH results—static comparison and tog-               area is depicted in Figure 3. The results are repre-
     gling;                                                  sented in maps depicting urban versus non-urban,
· Develop a web-based survey for conveying and               ocean, and not-classified (mask) cells. Cells depicting
     evaluating the visualization techniques; and            urban growth are provided with a certain probability
· Analyze the results with respect to the effec-            (read: uncertainty), since the urban growth map is
     tiveness of the visualization techniques for
     decision-making issues.

<a id="p003-b002"></a>

<!-- p003-b002 -->
Urban Growth Modeling

<a id="p003-b003"></a>

<!-- p003-b003 -->
The SLEUTH model, formerly the Clarke Cellular
Automaton Urban Growth Model, is capable of
predicting the dynamics of urban growth (e.g.,
Clarke and Gaydos 1998; Silva and Clarke 2001).
The basic urban growth procedure in SLEUTH is
a cellular automaton, in which urban expansion is
modeled in a GIS environment. Cellular Automata
(CA) are dynamic mathematical systems based on
discrete time and space and are particularly well
suited to model dynamical systems (for more CA
details, see, e.g., Schatten 1999).

<a id="p003-b004"></a>

<!-- p003-b004 -->
At each time step, a series of urban growth rules
is applied to all cells, and each cell’s land use is
updated (Candau et al. 2000). Urban growth rules
in the model are bounded by two aspects of suit-
ability. The first is defined by an exclusion layer, which
defines areas where urban growth may not occur.
This layer excludes, for example, water bodies and
nature reserves. The second aspect refers to slope as
steeper slopes above 21 percent are less likely to be
urbanized. Different combinations of land suitability
are compiled in scenarios, which reflect different
measures planners may take. For instance, a commonly

<a id="p003-b005"></a>

<!-- p003-b005 -->
250                                                         Cartography and Geographic Information Science

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Figure 2. The Santa Barbara case study area.              position, size, value, texture, color, orientation, and
                                                          shape. Among these variables, “the strongest acuity
the cumulative result of 100 equally probable Monte       in human visual discriminatory power relates to vary-
Carlo runs. Hence, a single urban growth cell with a      ing size, value and color” (Buttenfield and Beard
value of “1” implies that the model simulates urban      1994). Simple approaches for visualizing uncer-
growth for that cell only once across a total of 100      tainty are described by MacEachren (1992; 1994).
simulations. The urban growth cells in Figure 3 are      MacEachren (1994) suggests, for example, a “side by
cells with values between 1 and 100.                      side” technique, also known as “static comparison”
                                                         (see also Van der Wel et al. 1994; Drecki 2000). Other
       Visualizing Uncertainty                            straightforward techniques are “differencing” and
                                                         “toggling” (MacEachren 1994; Pang et al. 1997). In
During the last 10 to 15 years there has been an          a static comparison, data are presented in the left
increasing demand for appropriate uncertainty             portion of the display and data uncertainty in the
information for geographic data and models                right portion. Toggling is a technique to manually
(Beard and Buttenfield 1991; Davis and Keller             or automatically swap between data and data uncer-
1997; MacEachren and Kraak 1997; Drecki 2000).            tainty. The way to present uncertainty depends on
The need to understand uncertainty is of particu-         the visual variables used. For instance, MacEachren
lar importance when data and models are used             (1994) used color lightness and color saturation for
in the decision-making process, where variation           visualizing uncertainty, for both static comparison
in results may have profound implications. In             and toggling techniques. Other variables used in
this context, Hunter (1999) writes that “decision-        static representations include blending, focus and
makers using GIS information are often unaware            color transformation (Drecki 2000).
of the potential traps that can lie in the misuse of
their data.” And, “the lack of uncertainty informa-         Using a bivariate or multivariate map is a com-
tion has the potential to harm the reputations of         bined technique. The technique requires overlay
both individuals and agencies, and public’s con-          of contrasting visual variables in one visualization
fidence in them.” Other authors point out that           (Beard and Buttenfield 1999). The disadvantage of
visualization research has ignored uncertainty            this method is the possible “overload” of information
visualization, which is partly due to problems with       within the representation and, therefore, the decreased
defining uncertainty itself as well as the lack of a      ability of the user to understand the display and to
general visualization standard (Pang et al. 1997;         discriminate uncertainty from other data (Van der
Paoli and Bass 1997; Bastin et al. 2000).                Wel et al. 1994; Van der Wel and Van der Gaag 1998;
                                                         Buttenfield and Beard 1994). Animation techniques
   Despite possible ignorance of uncertainty visualiza-   involve the use of time as a variable for sequencing
tion in research there is a considerable number of        of multiple realizations of data reliability. GIS-based
visualization techniques available to communicate         animation methods for visualizing uncertainty were
the uncertainty of GIS data to users (MacEachren          described by Ehlschlaeger and Goodchild (1994)
1994; MacEachren and Kraak 1997; Kraak 1999).             and Ehlschlaeger et al. (1997). Other methods find
Most of these techniques use Bertin’s (1983) graphi-      their origin within remote sensing analysis and clas-
cal framework as a basis and explore new visual           sification (Fisher 1994; Bastin et al. 2000). Finally,
variables. Bertin (1983) describes an extended set        recent developments in the portrayal of uncertainty
of visual variables to portray information, such as       refer to 3D visualization techniques and the use of
                                                         “glyphs.” Examples of such applications can be found
                                                          in Pang et al. (1997), MacEachren et al. (1999), and
                                                         Clarke et al. (2000).

<a id="p004-b002"></a>

<!-- p004-b002 -->
User requirements, human perception, and user
                                                          experience are all examples of human factors that
                                                          largely determine whether visualization of uncer-
                                                          tainty can be considered as effective (MacEachren
                                                         1992; 1994). For instance, a decision maker work-
                                                          ing in a planning department probably requires
                                                          different visualizations of map uncertainty for his
                                                          work compared to a GIS professional in the same
                                                          department. While this reveals a need for a survey
                                                          that evaluates visualization techniques for repre-
                                                          senting uncertainty, quantitative determination of

<a id="p004-b003"></a>

<!-- p004-b003 -->
Vol. 30, No. 3                                           251

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Figure 3. Urban growth for the year 2050 simulated by SLEUTH for the Santa Barbara, California, area.

<a id="p005-b002"></a>

<!-- p005-b002 -->
Figure 4. Static comparison technique with a model result (A) and its uncertainty (B). The black rectangle was used as a
reference area during the survey to ask the participants whether they could recognize uncertainty in urban growth within the
black rectangle.

<a id="p005-b003"></a>

<!-- p005-b003 -->
what methods are appropriate for a specific user       Examples of visualization surveys can be found in
and use is not an easy task: it can only be derived  Brewer (1999a; 1999b) who presented empirical tests
by conducting a survey (Armstrong et al. 1992;       for the use of different color schemes representing
Drecki 2000).                                        different geographical phenomena. MacEachren

<a id="p005-b004"></a>

<!-- p005-b004 -->
252                                                  Cartography and Geographic Information Science

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Figure 5. Urban growth simulation presented with different background information layers: Elevation (left), slopes (middle),
and roads (right).

<a id="p006-b002"></a>

<!-- p006-b002 -->
“real” decision-makers. Important contributions were
                                                           made by Leitner and Buttenfield (1997; 2000) who
                                                           describe experiments that investigated the impact of
                                                           data quality on site decisions. Various cartographic
                                                           variables were used, such as color value, saturation,
                                                           and texture to create multiple versions of site maps.
                                                          Evans (1997) conducted a survey on visualizing
                                                           uncertainty in remote sensing imagery, and Watkins
                                                          (2000) discussed a comprehensive experiment for
                                                           evaluating uncertainty within an SDSS for combat
                                                           simulations used by the military services.

<a id="p006-b003"></a>

<!-- p006-b003 -->
Figure 6. Presenting uncertainty using a bicolor scheme.       Web-based Survey Design
The black rectangle points to a case study area used in
question 6.                                               Based on basic graphical techniques described by
                                                          MacEachren (1994) and the experience gained
(1994) developed the reliability visualization system     from surveys conducted by Evans (1997), Watkins
(RVIS), which supports viewing the reliability of data    (2000), and Leitner and Buttenfield (1997; 2000),
using a set of visualization techniques, such as static   we applied two relatively popular methods for
comparison and combined displays. Crossland et            visualizing uncertainty, using color lightness as the
al. (1995) tested the effectiveness of visualization      only graphical variable. Color lightness has been
techniques within an SDSS, but without involving          identified as one of the most obvious variables
                                                          to portray uncertainty (MacEachren 1994). The
                                                          first method applied was the “static comparison”
                                                          technique where a model of the result and its
                                                          uncertainty are presented in side-by-side images.

<a id="p006-b004"></a>

<!-- p006-b004 -->
Vol. 30, No. 3                                            253

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
The second was “toggling” where the model result         site carried brief statements of the goal and the
and its uncertainty are sequenced in an animated         structure of the research. Next the case study was
loop at a very slow time interval of four frames         described, followed by a questionnaire where the
per second (Evans 1997). Both techniques were            visualization techniques were tested.
applied to the results of the SLEUTH model.
                                                         The Santa Barbara Case Study
  In addition to the approach described by Evans
(1997), who mainly used geography students as sub-       The case study focused on urban growth predic-
jects, this survey aimed at involving planners and       tions, simulated with SLEUTH, to the year 2050
decision-makers. A web site was developed in order       for the greater Santa Barbara area, California,
to quickly access a large group of participants for the  USA. Figure 2 shows the study area depicted
survey. The web site contained a series of informa-      within a black rectangle. To the north of Santa
tion sheets explaining the goal of the research, a       Barbara city is the Los Padres National Forest,
description of the case study area, an explanation       which is mainly a steep mountainous terrain
of spatial uncertainty, and background information       covered with mixed vegetation of chaparral, grass-
on visualization of uncertainty. Each participant was    land, and minimal agriculture. Mountains rise to
personally invited to participate. The total group       about 1300m (4000 ft) barely 8 km from the coast.
of subjects consisted of more or less equal numbers      To the south of Santa Barbara is the Pacific Ocean.
of persons with visualization experience (“experts”)     Near the ocean and the mountains, geographic
and without such experience (“novices”). A series of     circumstances are largely unfavorable for signifi-
questions and statements was formulated to derive a      cant urban growth in the area. Most of the urban
quantitative response from the participants as to the    growth is thus expected in the western and eastern
effectiveness of the two visualization techniques.       parts of the current urban area.

<a id="p007-b002"></a>

<!-- p007-b002 -->
In order to derive independent answers with              Urban growth projections by the California State
respect to each of the two visualization methods,        Department of Finance (DOF) estimate a statewide
the survey was split into two separate websites, each    increase in population from 35 million to 50 million
containing questions about only one of the two visu-     for the year 2030. Despite geographical limitations,
alization methods. Accordingly, the participants were    it is expected that the population of Santa Barbara
divided into two groups. Only in the last question       County will increase by almost 60 percent (from
were participants notified of the other technique, and   414,000 to 658,000 people by 2030) at an average
asked to directly compare the two methods. Much          rate of about 1 to 2 percent a year (SBC 2000).
time was invested in designing the survey to avoid
leading questions and anticipating the fact that the       The strict geographic boundaries on one side
participants learn during the survey (Rosenthal and      and the growth projections on the other side fuel
Rosnow 1991; Fowler 1993).                               a controversy among stakeholders in the region.
                                                         The discussion centers about where to develop new
  Due to the nature of this research, we applied the     urban areas without threatening the environment,
following measures to maintain user comprehension        and how to maintain a level of affordable housing
and objectivity throughout the survey:                   under conditions of rapidly increasing property
· Variations in color ramps and background               prices. The basic idea is to develop SLEUTH into
                                                         a full-capacity SDSS to facilitate discussion on urban
     information were kept constant across both          growth by presenting stakeholders with urban growth
     techniques;                                         alternatives under different scenarios. A prototype of
· Questions were posed in the form of state-             this system is on-line at http://zenith.geog.ucsb.edu/
     ments to which participants could respond by        scenario.
     indicating how much they agreed or disagreed
     with each statement (Appendix 1); and               Questions and Statements
· Participants were asked to imagine that they
     were making a decision and formulate their          Questions 1a, 1b, and 1c were asked to obtain
     answers accordingly.                                information about the participants and their
   The complete survey took approximately ten minutes.   professional experience. Each participant was
Given the international composition of our team, many    asked to give their “age,” “sex,” and “experience.”
of the subjects came from outside the U.S.               Under “experience” participants could choose
                                                         between “planning,” “decision support,” “visual-
            Survey Overview                              ization,” “GIS” and “other experience.” Only one
                                                         field could be selected (Appendix 1). A subject was
This section describes the survey as it was ren-
dered on the internet. The first page of the survey

<a id="p007-b003"></a>

<!-- p007-b003 -->
254                                                      Cartography and Geographic Information Science

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
labeled as a novice when he or she checked “other       and compare the single-color and bi-color visual-
experience” in question 1c.                             izations.

<a id="p008-b002"></a>

<!-- p008-b002 -->
Questions 2 and 3 helped evaluate the participants’     In question 7, the two visualization techniques
ability to recognize spatial features on a map and     (static comparison and toggling) were evaluated
aerial photographs. Question 2 shows a result from     “head to head.” This was the only part where the
the SLEUTH model where urban growth is depicted.        participants were notified of the existence of another
Survey participants were asked to what degree urban     visualization technique, and the question explicitly
growth is discernable. In question 3 participants       required a preference for only one of the visualiza-
were presented with an aerial photograph of Bishop      tion methods used in the survey.
Ranch, an area in the western part of Santa Barbara
that might be developed into an urban area, and           The last question, question 8, comprised a series
asked whether they could estimate, from the aerial      of exit questions aimed at determining whether
photograph, the degree of urbanization forecast         the survey was easy to comprehend and whether
around Bishop Ranch.                                    visualization of uncertainty is a valuable technique
                                                        for decision-makers dealing with planning issues.
  In questions 4a and 4b, the uncertainty of the       The complete set of questions and statements is
SLEUTH model was visualized using either “static        presented in Appendix 1.
comparison” or “toggling.” Urban growth was
depicted in red, while current urban areas were                           Results
depicted in gray (Figure 4). Different shades of red
depicted different levels of uncertainty in the model  Of the 93 invited participants, 66 returned a
simulation. Light red depicted areas of uncertain       complete form via the internet, bringing the total
urban growth, while the darker reds indicated areas     response rate to 71 percent. The general reactions
of certain urban growth. No further background          to the survey were positive, and almost all par-
information was given except for legends explain-       ticipants understood the goal and (possible) role
ing the colors in the visualizations.                   of uncertainty visualization within the context of
                                                        spatial decision-making. This is illustrated by the
  Similar to experiments by Evans (1997) and            answers to the exit questions 8a, b, and c (Figure
Leitner and Buttenfield (1997; 2000), participants     7). Slightly over 80 percent of all participants con-
were asked to respond to statements 4a and 4b,          sidered the survey “almost completely” or “com-
while actually making a decision. They were asked       pletely” understandable. Novices had somewhat
to imagine being responsible for writing a report       more difficulty understanding the survey than did
on future urban growth for the area in the black        experts. Note that the designation of an “expert”
rectangle Figure 4), and whether they could make        is subjective, and that we defined a novice as a
simple approximations (50 percent, 75 percent, etc.)    participant who selected the “other expertise” cat-
about the amount of uncertainty associated with         egory in question 1c (Appendix 1). About 56 per-
simulated urban growth in the black rectangle.          cent of the participants were classified as expert. A
                                                       Chi-square test was used to analyze responses for
  In question 5, the visualization used in question 4   the two visualization methods used and between
was combined with three types of background infor-      experts and novices. Table 1 shows all test results
mation layers: road elements, elevation, and slope.     with their associated p values. Figure 7 illustrates
The participants were asked to imagine discussing       a comparison of the two visualization methods,
with other people where future urban growth is          while Figure 8 compares the results across novices
likely to occur, while describing the environment       and experts.
surrounding the urban growth areas. The question
focused on which of the three “background maps”           Most participants recognized urban growth as
provided the user with the most valuable informa-       simulated by the SLEUTH model in question 2.
tion for describing urban growth and its surrounding   More than 33 percent of the experts responded
landscape to others (Figure 5).                         they could recognize urban growth “completely”
                                                        compared to 22 percent of similar observations
  In question 6 two figures with similar uncertainty    made by novices (Figure 8). Hence, experts inter-
in urban growth were shown, but using different         preted the spatial results somewhat more easily
color schemes. One image used shades of a single        than novices did, although this was not statistically
hue—red—to depict uncertainty. The other image          significant (p=0.30). The responses to question 3
used a bi-color scheme to depict different levels of    indicate that most participants were able to identify
uncertainty: red for certain urban growth and blue      urban areas around Bishop Ranch. More than 60
for uncertain urban growth. Participants were asked     percent categorized the area around Bishop Ranch
to imagine writing a report on future urban growth
for the area within the black rectangle (Figure 6)

<a id="p008-b003"></a>

<!-- p008-b003 -->
Vol. 30, No. 3                                         255

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Figure 7. Experiment results per group, evaluating static comparison (method 1) and toggling (method 2). Categories 1 to 5
refer to the level of agreement with a statement (see also Appendix 1).

<a id="p009-b002"></a>

<!-- p009-b002 -->
as “somewhat” urbanized, which was expected. It         Question  Expert vs. Novice  Static vs. Togling
 was thus concluded that all participants were able
 to recognize relevant spatial patterns necessary for              CH2   (p)          CH2   (p)
 interpreting visualizations of uncertainty.
                                                         2         2.57  0.30         0.45  0.88
   All participants recognized uncertainty in projected
 urban growth, irrespective of the visualization method  3         3.45  0.18         5.38  0.05
 used (questions 4a,b; Figure 7). Their responses
 indicated that the marked area was “slightly” to        4a        3.16  0.18         3.19  0.06
“somewhat” likely to become urban in the future.
Chi-square test results indicated that the response      4b        8.24  0.00         3.48  0.00
 patterns for the two methods were significantly dif-
 ferent in question 4b (p=0.001), suggesting that        5         2.96  0.11         9.53  0.00
 the two groups did not interpret the displays in
 the same manner. Participants evaluating the static     6a        0.15  0.88         2.14  0.34
 comparison method estimated the uncertainty more
 accurately (38 percent responded “slightly”) than       6b        5.94  0.02         7.07  0.00
 did those evaluating the toggling method (25 per-
 cent responded “slightly” in question 4a; Figure 7).    7a        4.53  0.03         0.50  0.89

<a id="p009-b003"></a>

<!-- p009-b003 -->
7b        0.64  0.74         0.93  0.74

<a id="p009-b004"></a>

<!-- p009-b004 -->
8a        3.77  0.17         4.64  0.00

<a id="p009-b005"></a>

<!-- p009-b005 -->
8b        1.26  0.50         1.86  0.23

<a id="p009-b006"></a>

<!-- p009-b006 -->
8c        5.37  0.01         0.95  0.70

<a id="p009-b007"></a>

<!-- p009-b007 -->
Table 1. CHI Square test results and p values by question.

<a id="p009-b008"></a>

<!-- p009-b008 -->
256                                                                Cartography and Geographic Information Science

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Figure 8. Evaluation results by level of experience—Experts versus novices. Categories 1 to 5 refer to the level of agreement with a
statement (see also Appendix 1).

<a id="p010-b002"></a>

<!-- p010-b002 -->
Some participants noted that elevation and slope        preferred the single-color scheme to the bi-color
 information increased the complexity of the display,    scheme. Participants evaluating only the toggling
 while vector-based road information did not.            method almost equally preferred the single and bi
                                                         color scheme. Significant differences in responses also
   In question 5, most participants were for including   occurred between experts and novices (p=0.023); 43
 roads (50 percent) or slopes (31percent) as background  percent of all experts in both groups indicated that
 information. Apparently, those evaluating the tog-      they saw a potential for bi-color schemes for portray-
gling method (Figure 7) were more likely to prefer       ing uncertainty, despite preferring the single color
 road and slope information rather than elevations.      scheme. Only 22 percent of the novices responded
Participants evaluating the static comparison, had less  similarly (Figure 8). Conceptual differences may exist
 pronounced preference for roads and slopes, choosing    that preclude the comparison between single- and
“no background” and “elevation” in 18 percent and        multiple-color cartographic methods. We argue that
15 percent of the cases, respectively (Figure 7). The    in both cases, only one color carried the uncertainty
 urban growth procedures in the SLEUTH model             information, so comparison was indeed possible.
 are driven by slope, with higher slopes decreasing
 the chance of urbanization. This information was          Seventy-two percent of all participants preferred
 not conveyed to the participants.                       the static comparison technique over the toggling
                                                         technique, and some noted that they were annoyed
   Concerning the single color versus bi-color scheme,   by the toggling technique (questions 7a, b). The
 the static and toggling groups produced significantly   preference for the static comparison was, however,
 different responses in question 6b (p=0.002). Slightly  less pronounced for those who only evaluated the
 more than 60 percent of the static comparison group

<a id="p010-b003"></a>

<!-- p010-b003 -->
Vol. 30, No. 3                                           257

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
toggling technique. This group seems to have been           Similarly to Leitner and Buttenfield (1997; 2000),
 more accustomed with the toggling technique, and,        we found that the majority of participants indicated
 consequently, valued the technique more highly than      that embedding uncertainty information (depending
 static comparison. Sixty percent of the experts pre-     on the visualization methods used) tends to clarify
 ferred static comparison compared with 40 percent        rather than render a graphical display more complex.
 for toggling, while as many as 83 percent of novices     Experts, as well as novices, responded positively to
 preferred static comparison versus 17 percent for        both techniques and considered the survey to be
 toggling (p=0.028).                                      comprehensible. We concluded, as did Evans (1997),
                                                          that static comparison and toggling (although the
   The majority of respondents (64 percent of the         latter was somewhat less preferred by the partici-
 static comparison group and 75 percent of the tog-       pants) can improve the efficiency of spatial deci-
gling group) responded that the representations           sion-making for land allocation issues. Toggling is
 increased the complexity of the display “not at          helpful, yet sometimes annoying. Color lightness
 all” or “slightly” (question 8b). The responses to       as a graphical variable was found to be a powerful
 question 8c indicated that more than 70 percent          variable for representing uncertainty, which is in
 of all participants agreed “almost completely” or        line with findings in other research (Buttenfield
“completely” with the statement that uncertainty          and Beard 1994; MacEachren 1994; Leitner and
 visualization improves the decision-makers’ view,        Buttenfield 1997; 2000).
 analyses, and model simulations.
                                                            While stated preference for uncertainty displays is
    Discussion and Conclusions                            important—since much of cartography is aesthetic
                                                          as well as informative—future research must further
In this paper, we focused on the visualization of         determine whether displaying uncertainty informa-
 uncertainty in spatial model results produced by the     tion leads to users arriving at different conclusions
 urban growth model SLEUTH (Clarke and Gaydos             about the data. Do different visual depictions of
1998). The model was applied in a case study simu-        uncertainty result in different interpretations of the
 lating urban growth in Santa Barbara, California, in     data in question? In order to answer this, future
 order to aid decision-makers in urban planning. A        research must compare other and new display types
 survey on the internet was developed to evaluate the     measuring responses to similarly structured tasks or
 effectiveness of two popular techniques for visualizing  problems. An experimental design that varies data
 uncertainty of SLEUTH results—static comparison          user experience and display type but holds the task
 and toggling. The web-based approach was selected        as a constant should demonstrate whether measur-
 because it offers quick access to subjects all around    able differences exist between the two variables.
 the world.
                                                          ACKNOWLEDGMENTS
    Given the number of responses it can be concluded     This survey was implemented with the support
 that a web-based approach lowers the threshold for       from Ryan Aubry, Mellisa Kelly (GIS information)
 subjects to participate. Many potential users are con-   Jeannette Candau, Noah Goldstein (SLEUTH)
 nected to the internet and probably fill out various     and a very valuable contribution by Dan Montello
 questionnaires while surfing the internet during their   (survey techniques), all from the University of
 regular work time. It was remarkable how quickly         California at Santa Barbara (UCSB). The authors
 our participants filled out the questionnaire and        also thank Sara Fabrikant (UCSB) and Jan Vermaat
 sent back their answers. We attempted to avoid a         (Free University Amsterdam) for some valuable
 biased result by carefully selecting the participants    suggestions. Partial support for the work was pro-
 and questions. This research involved more plan-         vided by the National Science Foundation (NSF)
 ners and decision-makers than did other studies          Project CMS-9817761 and Resource Analysis Ltd,
(e.g., Evans 1997). We also spent considerable time       The Netherlands. The authors gratefully acknowl-
 formulating the questionnaire, so as to avoid “lead-     edge the valuable suggestions of the anonymous
 ing” questions while recognizing that participants       reviewers.
 will learn during the survey. Our experience is that
 a web-based survey is a convenient and fast medium       REFERENCES
 to conduct visualization experiments and seems to        Aerts, J.C.J.H., and G.B.M. Heuvelink. 2002. Using
 be a promising environment for additional research
 in this area. This study has shown that some differ-        simulated annealing for resource allocation.
 ences exist between novices and experts in terms            International Journal of GIS 16(6): 571-87.
 of their preferences for uncertainty visualization,      Aerts, J.C.J.H. 2002. Spatial decision support for resource
 although these are not always significant.                  allocation. Integration of optimization, uncertainty analysis

<a id="p011-b002"></a>

<!-- p011-b002 -->
258                                                       Cartography and Geographic Information Science

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
and visualization techniques. Dissertation, University           International Symposium on Spatial Data Quality, Hong
   of Amsterdam. Amsterdam, The Netherlands: Thela                  Kong. pp. 260-71.
   Thesis publishers.                                            Ehlschlaeger, Ch.R. 2002. Representing multiple spatial
Armstrong, M.P., P.J. Densham, P. Lolonis, and G.                   statistics in generalized elevation uncertainty models:
   Rushton. 1992. Cartographic displays to support                  Moving beyond the variogram. International Journal of
   locational decision making. Cartography and Geographic           Geographic Information Science 16(3): 259-85.
   Information Systems 19(3): 154-64.                            Ehlschlaeger, Ch.R., A.M. Shortridge, and M.F. Goodchild.
Bastin, L., J. Wood, and P.F. Fischer. 2000. Visualising           1997. Visualizing spatial data uncertainty using
   uncertainty in fuzzy thematic classifications of                 animation. Computers and Geosciences 23(4): 387-395.
   multispectral satellite imagery. In: W. Shi, M.F. Goodchild,  Ehlschlaeger, Ch.R., and M.F. Goodchild. 1994.
   and P.F. Fisher (eds), International Symposium on Spatial        Uncertainty in spatial data: Defining, visualizing and
   Data Quality, Hong Kong. pp. 243-52.                             managing data errors. Proceedings of GIS/LIS, Phoenix,
Beard, M.K., and B.P. Buttenfield. 1991. Visualization of          Arizona. pp. 246-53.
   spatial data quality. Scientific Report for the Specialist    Evans, B.J. 1997. Dynamic display of spatial data
   Meeting June 1991. NCGIA Technical Paper 91-26,                  reliability: Does it benefit the map user? Computers &
   Santa Barbara, California.                                       Geosciences 23(4): 409-22.
Beard, M.K., and B.P. Buttenfield. 1999. Detecting and           Fisher, P.F. 1994. Visualization of the reliability in
   evaluating errors by graphical methods. In: P.A.Longley,         classified remotely sensed images. Photogrammetric
   M.F. Goodchild, D.J. Maguire, and D.W. Rhind (eds),              Engineering and Remote Sensing 60: 905-10.
   Geographic information systems. pp. 219-33.                   Fowler, F. 1993. Survey research methods, 2nd ed. Newbury
Bertin, J. 1983. Semiology of graphics. Madison, Wisconsin:         Park, California: Sage.
   The University of Wisconsin Press.                            Goodchild, M.F., B. Buttenfield, and J. Wood. 1994.
Brewer, C.A. 1999a. Color use guidelines for mapping and            Introduction to visualizing data validity. In: H. M.
   visualization. [http://www.personal.psu.edu/faculty/c/a/         Hernshaw, , and D. J. Unwin (eds), Visualization in
   cab38/ColorSchHome.html. Last visited June 2003)].               geographical information systems. New York, New
Brewer, C. A. 1999b. Color use guidelines for data                 York: J. Wiley. pp.141-9.
   representation. Proceedings of the Section on Statistical     Grabaum, R., and B.C. Meyer. 1998. Multi criteria
   Graphics. American Statistical Association, Alexandria,          optimization of landscapes using GIS-based functional
   Virginia. pp. 55-60.                                             assessments. Landscape and Urban Planning 43: 21-34.
Buttenfield, B., and M.K. Beard. 1994. Graphical and             Heuvelink, G.B.M. 1998. Error propagation in
   geographical components of data quality. In: H.                  environmental modeling with GIS. London, U.K.: Taylor
   M.Hernshaw and D. J. Unwin (eds), Visualization in               & Francis.
   geographical information systems. New York, New York:         Hunter, G.J., and M.F. Goodchild. 1995. Dealing with error
   J. Wiley. pp. 150-7.                                             in spatial databases: A simple case study. Photogrammetric
Candau, J., S. Rasmussen, and K.C. Clarke. 2000. A                  Engineering & Remote Sensing 61(5): 529-37.
   coupled cellular automaton model for land use/land            Hunter, G.J. 1999. Managing uncertainty in GIS. In:
   cover dynamics. GIS/EM4 Conference, Banff Alberta                P.A. Longley, M.F. Goodchild, D.J. Maguire, and D.W.
   2000. [http://www.Colorado.EDU/research/cires/banff/             Rhind (eds), Geographic information systems. New York,
   pubpapers/94/. Last visited June 2003)].                         New York: J. Wiley. pp. 633-41.
Clarke, K.C., and L.J. Gaydos. 1998. Loose-coupling a            Kraak, M.J. 1999. Visualising spatial distributions. In:
   cellular automaton model and GIS: Long-term urban                P.A. Longley, M.F. Goodchild, D.J. Maguire, and D.W.
   growth prediction for San Francisco and Washington/              Rhind (eds), Geographic information systems. New York,
   Baltimore. International Journal of Geographical                 New York: J. Wiley. pp. 157-73.
   Information Science 12(7): 699-714.                           Leitner, M., and B.P. Buttenfield 1997. Cartographic
Clarke, K.C., P.D. Teague, and H.G. Smith. 2000.                    guidelines for visualizing attribute accuracy. Proceedings,
   Virtual depth-based representation of cartographic              AUTO-CARTO 13, Seattle, Washington. Pp. 184-94.
   uncertainty. In: W. Shi, M.F. Goodchild, and P.F.             Leitner M., and B.P Buttenfield. 2000. Guidelines for
   Fisher (eds), International Symposium on Spatial Data            the display of attribute certainty. Cartography and
   Quality, Hong Kong. pp. 253-9.                                   Geographic Information Science 27(1): 3-14.
Cleaves, D.A. 1995. Assessing and communicating                  MacEachren, A.M. 1992. Visualizing uncertain
   uncertainty in decision support systems: Lessons from            information. Cartographic Perspective 13: 10-19.
   an ecosystem policy analysis. AI Applications 9(3): 87-       MacEachren, A.M. 1994. Some truth with maps: A primer
  102.                                                              on symbolization & design. Association of American
Crossland, M.D., B.E. Wynne, and W.C. Perkins. 1995.                Geographers, Washington, D.C.
   Spatial decision support systems: An overview of              MacEachren, A.M., and M.J. Kraak. 1997. Exploratory
   technology and a test of efficacy. Decision Support              cartographic visualization: Advancing the agenda.
   Systems 14: 219-35.                                              Computers & Geosciences 23(4): 335-43.
Davis, T.J., and C.P. Keller. 1997. Modelling and                MacEachren, A.M., M. Wachowicz, R. Edsall, and
   visualizing multiple spatial uncertainties. Computers            R. Masters. 1999. Constructing knowledge from
   and Geosciences 23(4): 397-408.                                  multivariate spatiotemporal data: Integrating
Drecki, I. 2000. Visualizing of uncertainty in geographic           geographical visualization with knowledge discovery
   data. In: W. Shi, M.F. Goodchild, and P.F. Fisher (eds),         in database methods. International Journal of

<a id="p012-b002"></a>

<!-- p012-b002 -->
Vol. 30, No. 3                                                   259

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Geographical Information Science 13(4): 311-34.            Silva, E.A., and K.C. Clarke. 2001. Calibration of the
Nedovic-Budic,Z. 1999. Geographic information science            SLEUTH urban growth model for Lisbon and Porto,
                                                                 Portugal. Computers, Environment and Urban Systems
   implications for urban and regional planning. URISA           26(6): 525-52.
   Journal 12(2): 81-93.
                                                              Van der Wel, F.J.M., R.M. Hootsmans, and F. Ormeling.
Pang, A.T., C.M. Wittenbrink, and S. Lodha. 1997.               1994. Visualization of data quality. In: A.M.
                                                                 MacEachren and D.R. Fraser Taylor (eds), Visualization
   Approaches to uncertainty visualization. The Visual           in modern cartography. New York, New York: Elsevier
                                                                 Scientific.
   Computer 13: 370-90.
Paoli, G., and B. Bass. 1997. Editorial: Climate change       Van der Wel, F.J.M, and L.C. Van der Gaag. 1998.
                                                                 Visual exploration of uncertainty in remote sensing
   and variability, uncertainty and decision making.             classification. Computers & Geosciences 24(4): 335-43.
   Journal of Environmental Management 49(1): 1-6.
Rosenthal, R., and R. Rosnow. 1991. Essentials of             Watkins, E.T. 2000. Improving the analyst and decision-
   behavioral research: Methods and data analysis. New York,     makers perspective through uncertainty visualization.
   New York: McGraw-Hill.                                        Thesis AFIT/GCS/ENG/00M-24. Department of
SBC (Santa Barbara County). 2000. Santa Barbara                  the Air Force Air University. Air force Institute of
   County 2030 land and population. Planning                     Technology, Wright Patterson Air Force Base, Ohio.
   and Development Division. [http://www.co.santa-               [http://www.au.af.mil/au/database/research/ay2000/
   barbara.ca.us/plandev/. (Last visited June 2003)].            afit-gcs-eng-00m-24.htm. (Last visited June 2003)].
Schatten, A. 1999. Cellular automata, digital worlds.
   [http://www.ifs.tuwien.ac.at/~aschatt/info/ca/ca.html.
   Last visited June 2003)].

<a id="p013-b002"></a>

<!-- p013-b002 -->
Appendix 1

<a id="p013-b003"></a>

<!-- p013-b003 -->
Static Method Evaluation Questionnaire

<a id="p013-b004"></a>

<!-- p013-b004 -->
Please answer the following questions before proceeding.      areas—1. Not at all; 2. Slightly; 3. Somewhat; 4.
Please complete all STEPS in sequence, and respond to         Almost completely; 5. Completely.
each statement or question. You may add additional com-
ments at the end of the questionnaire. Submit your com-       Question 4
pleted survey form using the “Submit Survey” button.          The image on the LEFT depicts the simulated
                                                              urban growth areas in red (Figure 4). These areas
Question 1                                                    were calculated by the SLEUTH model. The
1a. Your age?                                                 image on the RIGHT depicts the uncertainty of
1b. Male or Female?                                           this simulation. The different shades of red depict
1c. Your primary work experience is in (check only            different levels of uncertainty in the prediction.
one box): Urban planning (), Map visualization ( ),           Light red depicts areas of uncertain urban growth,
Decision support ( ), GIS ( ), None of the above ( ).         while the darker reds depict areas of certain urban
                                                              growth. Imagining you are responsible for writ-
Question 2                                                    ing a report on future urban growth for the area
This image (Figure 3) shows a result of the                   within the black rectangle, please answer the fol-
SLEUTH model. It depicts the simulated new                    lowing questions:
urban areas for the year 2050. Answer: I can
identify the areas of urban growth—1. Not at all;             4a: The area within the black rectangle is likely
2. Slightly; 3. Somewhat; 4. Almost completely; 5.            to become urban in the future—1. Not at all; 2.
Completely.                                                   Slightly; 3. Somewhat; 4. Almost completely; 5.
                                                              Completely.
Question 3
This aerial photograph shows the Bishop Ranch                 4b: I can make simple approximations (50%, 75%,
(white rectangle) and the UCSB coastal area (white            etc) about the amount of UNCERTAINTY asso-
circle). Answer: Bishop ranch is bordered by urban            ciated with simulated urban growth in the black

<a id="p013-b005"></a>

<!-- p013-b005 -->
260                                                           Cartography and Geographic Information Science

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
rectangle—1. Not at all; 2. Slightly; 3. Somewhat;    6b: Using different colors to represent uncertainty
4. Almost completely; 5. Completely.                  (such as in the right figure) improves the visibility
                                                      of the uncertainty—1. Not at all; 2. Not really; 3.
Question 5                                            Somewhat; 4. Almost completely; 5. Completely.
These three images depict the same uncertainty
as in Step 4 (Figure 5). However, each uncertainty    Question 7
map is combined with different background infor-      Consider these two different visualization meth-
mation. The image on the left includes elevation      ods for representing uncertainty in urban growth.
information. The center image includes slope          The left method is a STATIC visualization method
angles. The image on the right depicts road ele-      as already shown in the previous steps. The right
ments. Imagine you are discussing with other          method uses TOGGLING techniques to depict
people where future urban growth is likely to         uncertainty. Please answer the following state-
occur and you wish to describe the environment        ments by comparing the different visualization
surrounding the urban growth areas. Which of the      techniques:
three ‘background maps’ provides you with the
most valuable information for describing where        7a: Uncertainty is best presented in—1. Method 1,
growth will occur?                                    left; 2. Method 2, right.
                                                      7b: If I had to explain uncertainty in urban growth
Answer: In order to discuss urban growth and its      to members of a planning board and the general
surrounding landscape, I would add—1. None of         public, I would choose—1. Method 1, left; 2.
these maps would help; 2. Roads; 3. Elevation; 4.     Method 2, right.
Slopes.
                                                      Question 8
Question 6                                            8a: The idea of visualizing uncertainty as pre-
The two figures show similar uncertainty in urban     sented in the questionnaire was easy to compre-
growth but use different color schemes. The image     hend—1. Not at all; 2. Slightly; 3. Somewhat; 4.
on the LEFT uses shades of a single color—red to      Almost completely; 5. Completely.
depict uncertainty. The image on the RIGHT uses
different colors—red and blue—to depict differ-       8b: Uncertainty visualization makes the display of
ent levels of uncertainty (Figure 7). Imagine your    planning information too difficult and complex
task is to write a report on future urban growth for  to use—1. Not at all; 2. Slightly; 3. Somewhat; 4.
the area within the black rectangle.                  Almost completely; 5. Completely.

<a id="p014-b002"></a>

<!-- p014-b002 -->
6a: The image that uses different colors to depict    8c: Uncertainty visualization would improve the
variations in uncertainty is better at helping me     accuracy of decision-makers’ views, analyses and
describe the area of future urban growth—1. Yes;      predictions—1. Not at all; 2. Slightly; 3. Somewhat;
2. No.                                                4. Almost completely; 5. Completely.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Vol. 30, No. 3                                        261
