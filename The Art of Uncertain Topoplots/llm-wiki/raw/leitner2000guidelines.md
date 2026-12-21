---
id: "leitner2000guidelines"
title: "Guidelines for the Display of Attribute Certainty"
source_file: "The Art of Uncertain Topoplots/papers/studies/leitner2000guidelines.pdf"
source_sha256: "2b4a4a60c626995117e4365c72049ede0c135491425a1a1574d7f9be0178bc63"
extraction_format: 1
---

# Guidelines for the Display of Attribute Certainty — extracted text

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
Guidelines for the Display of Attribute Certainty

<a id="p001-b004"></a>

<!-- p001-b004 -->
Michael Leitner & Barbara P. Buttenﬁeld

<a id="p001-b005"></a>

<!-- p001-b005 -->
To cite this article: Michael Leitner & Barbara P. Buttenﬁeld (2000) Guidelines for the Display
of Attribute Certainty, Cartography and Geographic Information Science, 27:1, 3-14, DOI:
10.1559/152304000783548037
To link to this article: https://doi.org/10.1559/152304000783548037

<a id="p001-b006"></a>

<!-- p001-b006 -->
Published online: 14 Mar 2013.
           Submit your article to this journal
           Article views: 416
           View related articles
           Citing articles: 6 View citing articles

<a id="p001-b007"></a>

<!-- p001-b007 -->
Full Terms & Conditions of access and use can be found at
                   https://www.tandfonline.com/action/journalInformation?journalCode=tcag20

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Guidelines for the Display of Attribute Certainty

<a id="p002-b002"></a>

<!-- p002-b002 -->
Michael Leitner and Barbara P. Buttenfield

<a id="p002-b003"></a>

<!-- p002-b003 -->
ABSTRACT: This research investigates how the inclusion of attribute certainty in map displays
influences GIS modeling and spatial decision support. The goal is to establish empirical evidence
documenting graphical guidelines that can be incorporated as GIS system defaults for mapping
attribute certainty. Value, texture, and saturation appear as visual variables associated with the
depiction of attribute certainty. These three variables, in addition to the level of map detail, are
explored in this research. A hypermedia document has been developed to simulate decision mak-
ers' use of certainty information for two locational siting tasks: the siting of a park and the siting of
an airport. The experiment has been designed to observe the correctness, time, and confidence of
both siting decisions. The experiment further determines how variations in symbolizing attribute
certainty (by value, saturation, or texture) affect the three variables of correctness, time, and confi-
dence. A third goal focuses on whether the difficulty of the task affects the decision. On a theoreti-
cal level, this research uncovers new information about assimilating data quality information into
spatial decision support. On a practical level, it establishes symbolization schemes for representing
attribute certainty on thematic maps. These should be incorporated as GIS graphical defaults in
anticipation of digital data sets that include data quality information. This research is a continua-
tion of a long-standing tradition of empirical research in map design as a paradigm for eliciting
and formalizing cartographic knowledge.

<a id="p002-b004"></a>

<!-- p002-b004 -->
Introduction                               tical level, it establishes symbolization schemes for
                                                           representing attribute certainty on thematic maps.
The purpose of this research is to establish
         empirical evidence documenting graphical               This research is a continuation of a long-
         guidelines that should be incorporated as         standing tradition of empirical research in map
GIS system defaults for mapping attribute certainty.       design as a paradigm for eliciting and formalizing
It is expected that the inclusion of certainty informa-    cartographic (design) knowledge. The specific map-
tion on thematic maps will improve the confidence          ping context for this research includes two siting
with which decision making occurs and that it will         decisions: the location of a park (conservation area)
help users to make the correct decision more often         and the location of an airport, serving as a gateway
and in a shorter time. These three issues (confidence,     to bring tourists to the park. The experiment is de-
correctness, and timing) underlie many applications        signed to observe how long both decisions take, how
using GIS mapping for spatial decision support.            often they are made correctly, and how confident
                                                           subjects are about their siting choices. A second goal
     This research contributes both theoretical and        of the experiment is to determine how these vari-
practical considerations to the current body of scien-     ables (time, correctness, and confidence) are affected
tific knowledge. On a theoretical level, it establishes    by varying the symbols used to represent attribute
new information about assimilating data quality            certainty (specifically, certainty that wetlands are
information into spatial decision support. On a prac-      correctly mapped). A third goal was to determine
                                                           whether the difficulty of the task affects the decision.
Michael Leitner is Assistant Professor in the Department   This aspect is addressed by varying the wording for
of Geography and Anthropology, E-l08 Howe-Russell          the two siting tasks, resulting in an easier task to
Geoscience Complex, Louisiana State University, Baton      locate the park, and in a more difficult task to locate
Rouge, LA 70803. Tel: (225) 388-6077; Fax: (225)           the airport.
388-4420. E-mail: <mleitne@unix1.sncc.lsu.edu>. Bar-
bara Buttenfield is Associate Professor in the Department              Literature Review
of Geography, Campus Box 260, University of Colorado,
Boulder, CO 80309. Tel: (303) 492-8311; Fax: (303)         Guidelines for the visualization of data quality and of
492-7501. E-mail: <babs@colorado.edu>.                     attribute certainty specifically have been mainly
                                                           discussed on a theoretical level. In many instances,

<a id="p002-b005"></a>

<!-- p002-b005 -->
Cartography and Geographic Information Science, Vol. 27, No.1, 2000, pp. 3-14

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
the starting point in such discussions is how Bertin's     (Hilbert 1987; Travis 1991). Although humans can
six visual variables (Bertin 1983), with possible addi-    distinguish between variations in hue, saturation and
tions or modifications, might be logically matched         value, people do not equate color with "amounts of
with different components of data quality. Color           these three variables. With these findings in mind,
value and texture have been repeatedly suggested           the colors selected for wetland areas in each test map
for the display of data quality information. For ex-       in this research only differ in the amount of either
ample, darker value or finer texture should be ap-         saturation or value, but not both, in order to avoid
plied to display data of higher quality, whereas           the combined and simultaneous effect of value and
lighter value or coarser texture should be used to         saturation on test subjects.
visualize lower data quality (Buttenfield 1991;
MacEachren 1992; van der WeI et al. 1994). The                  The disadvantage of merging data with their
same relationship was found by McGranaghan                 quality into compound symbols (or what McGrana-
(1986) for value-differentiated symbols of a single        ghan (1993) refers to as "implicit symbology") is that
hue. He states that darker symbols should be used to       maps become more complex and more difficult to
represent greater magnitudes both in paper maps            read and interpret. McGranaghan (1993) cautions
and on the cathode-ray tube (CRT). However, one            that a threshold value for the complexity of symbols
result of this research suggests that on a CRT people      can easily be reached (especially when data quality is
seem to associate lighter value, not darker value with     added) beyond which the map reader will not be able
more certain information.                                  to decode the amount of information displayed in
                                                           the map at one time. On the other hand, it can be
      Although color saturation is not applied to data     argued that the addition of data quality into maps is
depiction as often as hue or color value, it does rep-     not necessarily viewed as an increase in map com-
resent an alternative choice for depicting data qual-      plexity (as does the addition of attribute classes that
ity. Saturation can be varied from pure hues for data      are not data quality classes), but that it helps to clar-
of higher quality to unsaturated (i.e., gray) hues for     ify the map content. This research investigates
lower data quality (MacEachren 1992). On the other         whether an increase in map complexity due to the
hand, Robinson (1952) regards saturation as a not          addition of attribute classes (that are not associated
very useful dimension of color, and McGranaghan            with data quality) affects siting decisions in the same
(1986) did not find saturation, by itself, to convey       way as an increase in map complexity that is related
differences in magnitude. The variables selected for       to the implicit symbology of data quality. Alterna-
this research include two of Bertin's six visual vari-     tively, the addition of interactivity, animation, and
ables, namely color value and texture. Color satura-       sound opens up several possibilities for providing
 tion is added as a third variable.                        data quality information without interfering with the
                                                           analyst's ability to see any features that are present in
      The multidimensionality of color together with       the display (MacEachren 1995). Research efforts
 the range of discriminable colors has led to several      discussing the integration of data quality into the
attempts in which color has been applied to the            single-map solution needs to go hand in hand with
 merging of data and the potential truth of those data     the search for integrating data quality into interactive
 (MacEachren 1995). For example, a value-saturation        and animated maps as long as both methods are
combination can depict both data and their reliabil-       important to spatial decision support.
 ity, while a hue-saturation combination can be used
 to represent nominal attributes and reliability of              Cartography offers a well established framework
 categorization (MacEachren 1991; 1992). An empiri-        of how any kind of information should be symbol-
 cal evaluation of color bivariate maps as a represen-     ized in visual displays (McGranaghan 1993).
 tation of quantitative data (using saturation) and        Whether data quality, as an example of metadata,
 reliability of those data (depicted with color value)     falls under the same kind of information and there-
was done by Schweizer and Goodchild (1992). Their          fore can be visualized utilizing the same framework,
 findings suggest that there is not an intuitive associa·   is open to debate. Some cartographers (see, for ex-
 tion between data quality and value when value and         ample, McGranaghan 1993) believe that data quality
 saturation are used in bivariate maps. Rather, sub-        is a particular example of data and should, therefore,
jects were combining saturation and value when              be treated and visualized as data in general; others
 making selections for both variables (i.e., quantitative   (see, for example, Buttenfield and Beard 1991; But-
 data and their reliability), based on the common           tenfield 1993) believe that people do not associate
 cartographic assumption "dark is more" rather than         data quality in the same way they associate data in
 differentiating between saturation and value. These        general and, therefore, data quality needs to be
 findings are supported by research in color vision         visualized differently. One way to answer this ques-
 which determined that the human perception of              tion (is data quality viewed differently than data in
 color is psychological and physiological, not physical     general) is by conducting empirical research,

<a id="p003-b002"></a>

<!-- p003-b002 -->
4                                                          Cartography and Geographic Information Science

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
othenvise this debate remains on a purely theoretical     information is included in any form, map detail
level. None of the visual variables that are discussed    increases and siting decisions require more time, are
in this section have been tested for their usefulness     more often correct, and are made with more confi-
for depicting data quality. The only exception is         dence. Comparing the siting decisions for maps with
value to show attribute certainty in color bivariate      and without attribute certainty information can ad-
choropleth maps (Schweizer and Goodchild 1992).           dress these expectations. Finally, the most appropri-
Any of the above mentioned variables should there-        ate symbolization for attribute certainty information
fore be tested.                                           (value, saturation, or texture) can be identified by
                                                          comparing siting decisions made using maps that
     Attribute certainty can be parameterized in          employ the three symbol schemes. This leads to the
several ways. For remotely sensed data, a measure of      following three research questions:
attribute certainty is the percentage of pixels that      QUESTION 1: What is the influence of adding more
may be misclassified. For enumerated data, one can
measure the deviations of class values from class                           attribute classes that do not include
means or medians to describe what Jenks (1976)                              certainty information?
refers to as a blanket of error. A third example is to    QUESTION 2: What is the influence of adding more
confirm an attribute at a given location by demon-                          attribute classes that only include
strating that the same location is attributed identi-                       certainty information?
cally in a second independent data source (FGDC           QUESTION 3: What differences can be discovered
1992). This definition of attribute certainty will be                       by adding more attribute classes that
applied in this research. It will be referred to as at-                     only include certainty information
tribute certainty. For example, one may be more                             and symbolize this information by
certain of a location whose land cover is assigned to                       value, saturation, or texture?
"wetlands" by two databases, than of a location as-            These three questions may be answered by a
signed to "wetlands" in one database but not in the       three-stage analysis. The first stage compares the
other.                                                    results for the one-class map with the three-class
                                                          map (QUESTION 1); the second stage compares the
           Research Questions                             results between the one-class map and the six
                                                          certainty maps (QUESTION 2). In the third stage,
More map detail can generally be defined as an            the results between the six certainty maps are
increase in attribute classes. In this research, more     compared (QUESTION 3). This structure is outlined
map detail will be accomplished in two different          in Figure 1.
ways: first, by an increase in attribute classes that do        Test 1 in Figure I is designed to address QUES.
not include certainty information; second, by an          TION I, namely, that increasing the amount of attrib-
increase in attribute classes that only include cer-      ute detail (more attribute classes, but no certainty
tainty information.                                       information) in a test map will result in more correct
                                                          answers, will increase the response time, and will be
      It is expected that more detailed maps provide      associated with more confident siting decisions. Test
subjects with additional information that can be used
to make correct siting decisions. It should not matter,   2 is designed to address QUESTION 2, namely, that
if more detail means an increase in attribute classes
that include certainty information or not. It can also    embedding attribute certainty in a test map using
be anticipated that increased map detail (with or         any symbolization scheme will increase the response
without certainty information) means that subjects        time. Correct siting decisions will be made more
need more time to mentally process the additional         often when certainty information is displayed, and
information and thus will prolong the time to make        subjects will report more confidence in their siting
specific siting decisions. It can also be expected that    decisions. Test 3 is designed to address QUESTION 3,
subjects will report more confidence when their           namely, that if certainty information is symbolized
siting decisions are based on maps that provide more      with finer texture, higher saturation, or darker value,
detail. It is not expected that the increase in map        then siting decisions will be more correct, response
detail is so high as to overload subjects with map         times will be shorter, and subjects will report more
information and thus confuse them. Such a scenario        confidence.
could eventually yield less confident answers.
                                                          The Experiment
      These expectations can be tested by comparing
subject responses for one-class and three-class maps      The main experiment was set up as a hypermedia
of wetlands data, in the absence of any information        document utilizing MacroMind Dir~ctor (version
on attribute certainty. When attribute certainty           3.0). All experiments ran on Power Macintoshes

<a id="p004-b002"></a>

<!-- p004-b002 -->
Vol. 27. No.1                                             5

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
7100/80. During the experi-                  One map with             "'T~~t II-                               One map with
ment, the test subjects were           one attribute class and                                          three attribute classes and
asked to make the same two          . no certainty information'                                         no certainty information
siting decisions (a park followed
by an airport) in four trials,              (MaPt)                                                             (Map~
using four different test maps.
These four test maps were drawn         2.T
from a set of eight test maps.
                                               lATest

<a id="p005-b002"></a>

<!-- p005-b002 -->
l,.

<a id="p005-b003"></a>

<!-- p005-b003 -->
The order of presenting the four                                                Two maps with
test maps was randomized.                                                    two attribute classes,
                                                                      displaying certainty information
     Each test map displayed the                                          with differences in value
location of three parks and,
subsequently, the location of                                              (Mapv & MaPyi)

<a id="p005-b004"></a>

<!-- p005-b004 -->
three airports, associated with

<a id="p005-b005"></a>

<!-- p005-b005 -->
the already selected park. Test                Two maps with                                                      Two maps with
subjectswere asked to choose the           two attribute classes,                                              two attribute classes,
                                    displaying certainty information                                    displaying certainty information

<a id="p005-b006"></a>

<!-- p005-b006 -->
best park location that complies    with differences in texlUre                                         with differences in saturation

<a id="p005-b007"></a>

<!-- p005-b007 -->
with a set of predetermined         (MaPr & MaPTi)                    "J.l est 3"'                      (Maps & MaPSi)
planning criteria displayed next

<a id="p005-b008"></a>

<!-- p005-b008 -->
to each test map. Then they were

<a id="p005-b009"></a>

<!-- p005-b009 -->
asked to mentally reverse the Figure 1, Structure ofthe analysis.

<a id="p005-b010"></a>

<!-- p005-b010 -->
planning criteria and find the

<a id="p005-b011"></a>

<!-- p005-b011 -->
worst location for the airport.

<a id="p005-b012"></a>

<!-- p005-b012 -->
The subjects did not need to reverse the criteria for     indicates that three different classes of wetlands are

<a id="p005-b013"></a>

<!-- p005-b013 -->
the park decision, hence the airport task was termed      shown in the map. Compared to the first test map,

<a id="p005-b014"></a>

<!-- p005-b014 -->
"difficult," the park task "easy."                        Map3 possesses a higher attribute detail. In the con-

<a id="p005-b015"></a>

<!-- p005-b015 -->
Of the three park locations, one was correct (i.e., text of this study, higher attribute detail is indicated

<a id="p005-b016"></a>

<!-- p005-b016 -->
fulfilling all planning criteria), one was ambiguous      by more attribute classes.

<a id="p005-b017"></a>

<!-- p005-b017 -->
(i.e., fulfilling all but one planning criterion), and                The remaining six test maps aggregate wet-

<a id="p005-b018"></a>

<!-- p005-b018 -->
one was incorrect (i.e., fulfilling all but two planning  lands attributes as defined by the Digital Chart of

<a id="p005-b019"></a>

<!-- p005-b019 -->
criteria). The same was true for the three airport        the World (DCW) with the WCMC data. As de-

<a id="p005-b020"></a>

<!-- p005-b020 -->
locations associated with each park location. All park    scribed above, "attribute certainty" is defined for

<a id="p005-b021"></a>

<!-- p005-b021 -->
and airport locations in addition to the planning         purposes of experimentation as an attribute class

<a id="p005-b022"></a>

<!-- p005-b022 -->
criteria were determined during a pre-test. The three     shown in a particular location by two independent

<a id="p005-b023"></a>

<!-- p005-b023 -->
park and nine airport locations (three for each park)     data sources. When the DCW and the WCMC

<a id="p005-b024"></a>

<!-- p005-b024 -->
identified in the experiment are shown in Figure 2. versions of wetland areas exist at the same loca-

<a id="p005-b025"></a>

<!-- p005-b025 -->
A detailed discussion of the structure of the pre-test           tion on the map, one can be more certain that

<a id="p005-b026"></a>

<!-- p005-b026 -->
and the experiment can be found in Leitner (1997).        wetland areas exist. Where only one data source

<a id="p005-b027"></a>

<!-- p005-b027 -->
shows wetlands, then the map attribution is less

<a id="p005-b028"></a>

<!-- p005-b028 -->
Test Maps                                                 certain.
                                                               Three pairs of test maps have been prepared,

<a id="p005-b029"></a>

<!-- p005-b029 -->
All test maps show the same study area, base map                 showing certainty by variations in texture (MapT

<a id="p005-b030"></a>

<!-- p005-b030 -->
information, and scale. The common map scale of and MapT;)' value (Mapv and Mapv;)' and satura-

<a id="p005-b031"></a>

<!-- p005-b031 -->
1:575,000 is, of course, only an appropriate scale for tion (Maps and MapsJ In each map pair the DCW

<a id="p005-b032"></a>

<!-- p005-b032 -->
preliminary stages of planning decisions. The differ- wetlands data are overlaid upon Mapl' indicating

<a id="p005-b033"></a>

<!-- p005-b033 -->
ence between the eight test maps lies in the depiction           more certainty by (respectively) darker value, finer

<a id="p005-b034"></a>

<!-- p005-b034 -->
of the wetland areas. The first test map, (hereafter             texture, and more saturated color. The subscript i

<a id="p005-b035"></a>

<!-- p005-b035 -->
Mapl) aggregates three classes of wetland areas de-              indicates reversed symbolization, showing more

<a id="p005-b036"></a>

<!-- p005-b036 -->
fined by the World Conservation Monitoring Center                certainty by (respectively) lighter value, coarser

<a id="p005-b037"></a>

<!-- p005-b037 -->
(WCMC)(fresh water marsh, lake, and lagoon) into a               texture, and more pastel color. The certainty

<a id="p005-b038"></a>

<!-- p005-b038 -->
single attribute class, called "wetlands." The subscript maps were rotated horizontally and/or vertically

<a id="p005-b039"></a>

<!-- p005-b039 -->
I indicates that only one wetland class is displayed in          to eliminate possible bias. Mapv and Mapv; were

<a id="p005-b040"></a>

<!-- p005-b040 -->
the map. Mapi is characterized by low attribute detail           rotated horizontally; MapT and MapTi were ro-

<a id="p005-b041"></a>

<!-- p005-b041 -->
and no information about certainty. The second map               tated vertically; Maps and MapSiwere rotated both

<a id="p005-b042"></a>

<!-- p005-b042 -->
(hereafter Map3) depicts the wetland types in three              horizontally and vertically; Mapi and Map3 re-

<a id="p005-b043"></a>

<!-- p005-b043 -->
classes as defined by the WCMC. The subscript 3 mained unrotated. Despite the rotation(s), test

<a id="p005-b044"></a>

<!-- p005-b044 -->
6                                                                     Cartography and Geographic Information Science

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Ocean                   Wetland

<a id="p006-b002"></a>

<!-- p006-b002 -->
1CORRECT1 PARK AND ASSOCIATED AIRPORT LOCATIONS               •• City
                                                                         Village
                                               Ocean
                                                              = Stream
'AMBIGUOUS' PARK AND ASSOCIATED AIRPORT LOCATIONS
                                                                        River

<a id="p006-b003"></a>

<!-- p006-b003 -->
- Road

<a id="p006-b004"></a>

<!-- p006-b004 -->
oPark Location

<a id="p006-b005"></a>

<!-- p006-b005 -->
'COlTect'
                                                               Airport Location

<a id="p006-b006"></a>

<!-- p006-b006 -->
o2

<a id="p006-b007"></a>

<!-- p006-b007 -->
,Ambiguous'
                                                               Airport Location

<a id="p006-b008"></a>

<!-- p006-b008 -->
03

<a id="p006-b009"></a>

<!-- p006-b009 -->
'Incorrect'
                                                               Airport Location

<a id="p006-b010"></a>

<!-- p006-b010 -->
Ocean

<a id="p006-b011"></a>

<!-- p006-b011 -->
'INCORRECT' PARK AND ASSOCIATED AIRPORT LOCATIONS

<a id="p006-b012"></a>

<!-- p006-b012 -->
Figure 2. Park and airport locations used in the experiment.

<a id="p006-b013"></a>

<!-- p006-b013 -->
Vol. 27, No.1                                                                     7

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
subjects seemed to recognize that the study area         Analysis of the Main Experiment
was the same for all test maps. All eight test maps
used in the experiment can be found in Leitner          The main test addresses whether the increase in
(1997).                                                 attribute detail (with or without the addition of
                                                        certainty information) influences the correctness,
     The color hues displaying wetland areas in         duration, and confidence of siting decisions. Ad-
the test maps were selected in order to comply          ditionally, it tests the possible effects of carto-
with test subjects' (most likely) color association of  graphic symbols displaying attribute certainty
wetlands. It was important that the three wetland       information (value, saturation, or texture) on the
classes in Map3 (brown for fresh water marsh, blue      same siting decision variables. The frequency of
for lake, and green for lagoon) were depicted with      correct responses will be discussed first, followed
colors that were perceptually equivalent, so that       by the response times, and the subjects' reported
one wetland class did not dominate the visual           confidence,
display. Because the wetland categories are nomi-
nal variables, one category is not weighted more        Frequency of Correct Responses
heavily than another, and the colors must be
chosen to reflect this. This was achieved in a color    Figure 3 shows the frequency of correct, ambiguous,
matching pre-test (Leitner 1997).                       and incorrect responses for all park and all airport
                                                        locations. In general, the majority of the test subjects
Test Subjects                                           (84 percent) chose the correct park location. Only 13
                                                        percent chose the ambiguous park location and
Test subjects for the experiment were drawn from        merely 3 percent chose the incorrect park location.
undergraduate and graduate classes at the State         The airport selection differed greatly from that of
University of New York (SUNY) at Buffalo. The           the park selection. First of all, test subjects chose the
majority of the subjects came from the Depart-          correct and the ambiguous airport locations with
ment of Geography. The undergraduate students           almost the same frequency (42 percent and 40 per-
were drawn from two different sections of Physical      cent, respectively). Also, a relatively large number of
Geography, and one from Maps and Mapping.               test subjects decided on the incorrect airport location
Every participant received $5 for completing the        (18 percent).
experiment. As an additional incentive to partici-
pate in the experiment, undergraduate students                When displaying certainty information for the
also received credit towards their final grade. The     six maps, similar response patterns were found. The
participation rate among undergraduate students         highest number of correct park locations were re-
ranged from 14 percent to 54 percent. The dura-         ported when a lighter value (97 percent correct an-
tion of the experimental sessions did not exceed        swers) was used to show higher certainty information.
 10 minutes.                                            followed by finer texture (91 percent correct), and
                                                        more pastel (88 percent correct). The symbolization
Data                                                    schemes with the lowest number of correct answers
                                                        for the easy siting decision were darker value (only
Altogether 68 different test subjects completed         71 percent correct) and coarser texture (79 percent
the experiment, each of whom responded to four          correct). With respect to a difficult siting decision,
of the eight test maps. Thus, each test map was         MapV' Maps, and MapT yielded the highest number
tested 34 times. Among the data collected were          of correct siting decisions. All three certainty, maps
the three response variables for the park and           showed 50 percent correct responses. Mapv; re-
airport locations. The response variables included      corded the lowest number of correct siting choices
 the correctness of the park and airport location,      (38 percent). I
 the response time (in seconds) for selecting the
 park and airport sites, and the confidence level             The Friedman test (calculated with SPSS 6.1) was
 for both siting decisions. The remaining data were     applied to the frequency distributions for Mapi and
experimental controls, such as subject-id and the       Map3 in order to test whether an increase in attribute
 position of the test map in the experiment. A          classes (without including certainty information)
 detailed list of all collected data can be found in    leads to a higher number of correct siting decisions.
 Leitner (1997).                                        The same statistic was also calculated between Mapi
                                                        and all the six certainty maps to test whether adding
                                                        certainty information yields a higher number of

<a id="p007-b002"></a>

<!-- p007-b002 -->
1 It is important to establish that a learni,ng bias did not occur during the experiment (Leitner 1997). A learning bias would
  mean that a higher number of correct responses are given with each of the four successive trails.

<a id="p007-b003"></a>

<!-- p007-b003 -->
8                                                       Cartography and Geographic Information Science

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
PARK

<a id="p008-b002"></a>

<!-- p008-b002 -->
Wetland Displayed without                                        Wetland Displayed with
   Certainty Information                                           Certainty Information

<a id="p008-b003"></a>

<!-- p008-b003 -->
40                                                      40

<a id="p008-b004"></a>

<!-- p008-b004 -->
m 1cl (Mapj)                                                                  Certainty shown by

<a id="p008-b005"></a>

<!-- p008-b005 -->
Ei:J 3 classe (MaPJ)                                                   II darker value (Mapy)

<a id="p008-b006"></a>

<!-- p008-b006 -->
~                   m lighter value (Mapyi)
                                                                  ~
                                                                                      o more saturated (Maps)
                                                                 I~"•f:
                                                                                 ',.  l§1 more pastel (MapSi)
                                                                  ~ ',.
                                                                                 ',.  m finer texture (MaPr)

<a id="p008-b007"></a>

<!-- p008-b007 -->
r?J coarser texture (Mapy-v

<a id="p008-b008"></a>

<!-- p008-b008 -->
~"~I~ ',.

<a id="p008-b009"></a>

<!-- p008-b009 -->
}"~                  .", ~

<a id="p008-b010"></a>

<!-- p008-b010 -->
o           arnbiguou,s                       o  correct ambiguous incorrect
                                          Incorrect
                   correct

<a id="p008-b011"></a>

<!-- p008-b011 -->
Park Location                                        Park Location

<a id="p008-b012"></a>

<!-- p008-b012 -->
AIRPORT

<a id="p008-b013"></a>

<!-- p008-b013 -->
Wetland Displayed without                                        Wetland Displayed with
   Certainty Information                                          Certainty Information

<a id="p008-b014"></a>

<!-- p008-b014 -->
40                                                     40 Certainty shown by
                                                                                              darker value (Mapy)
             B 1 class (MaPl)
              {3J 3 classes (MaP3)                                                        ~ lighter value (MapyV

<a id="p008-b015"></a>

<!-- p008-b015 -->
1ZI more saturated (Maps)
                                                                                       lSI more pastel (MaPSi)

<a id="p008-b016"></a>

<!-- p008-b016 -->
o finer texture (M3por)

<a id="p008-b017"></a>

<!-- p008-b017 -->
~ coarser texture (M3prj)

<a id="p008-b018"></a>

<!-- p008-b018 -->
o anmiguouS,  lIlcorrect                                             ',.
                correct
                                                                    '..
                Airport Location                                    '..

<a id="p008-b019"></a>

<!-- p008-b019 -->
o

<a id="p008-b020"></a>

<!-- p008-b020 -->
correct ambiguous incorrect

<a id="p008-b021"></a>

<!-- p008-b021 -->
Airport Location

<a id="p008-b022"></a>

<!-- p008-b022 -->
Figure 3. Frequency of siting decisions.

<a id="p008-b023"></a>

<!-- p008-b023 -->
correct siting decisions. A third Friedman test com-             approximates a chi-square distribution. In this study,
pared the six certainty maps in pairs in order to test           the samples are the test maps and the values of the
whether finer texture, higher saturation, or darker              response variables are expressed in terms of the
value result in a higher number of correct siting                correctness of the siting decision (i.e., correct, am-
decisions,2 The test statistic of the Friedman test              biguous, incorrect).

<a id="p008-b024"></a>

<!-- p008-b024 -->
Z The Friedman test is non parametric, which can be used to compare two or more related samples (SPSS 1993), The sample
  data have to be collected at an ordinal scale or higher. The null hypothesis tests the assumption that the samples have been
  drawn from the same population, i.e .• whether the values of the data vary as a function of the conditions under which they
  were observed (Siegel and Castellan 1988). Mean ranks are calculated for each sample based on the values of the response
  variable. A comparison of the mean ranks then shows whether the samples are drawn from the same population,

<a id="p008-b025"></a>

<!-- p008-b025 -->
Vol. 27. No, 1                                                                                                        9

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Two different anal-          SITE  TEST MAPS           MEAN RANK em·SQUARE D.F. SIGN.
yses were conducted.

<a id="p009-b002"></a>

<!-- p009-b002 -->
The first analysis in-     N      PARK  Map} I All Certainty Maps 1.54/1.46  5.5862   1 0.0181
cluded all park loca-                                                        5.4444   1 0.0196
tions. The second          Eo-
analysis included only     en
                           f;I;l                            1.6011.40
                           Eo-          Map}/Mapyi

<a id="p009-b003"></a>

<!-- p009-b003 -->
those airport locations                 All Certainty Maps  Mapyi=3.16       12.5893  5 0.0275
that followed a correct                                     Mapy=3.32
park choice. Analyzing     ...,                             MaPSi=3.46        7.3636  I 0.0067
only the airports chosen                                    Maps=3.50         3.5714  I 0.0588
following a correct park   Eo<    PARK                      MlIJlTi=3.60      3.7692  1 0.0522
choice, guaranteed that                                     Mapy=3.96         3.5714  1 0.0588
test subjects' decisions   ~
were based on the same     Eo-                              1.63/1.37
set of three airport                                        1.43/1.57
locations. It also en-                  MaPv/MaPYi          1.60/1.40
sured that differences in               Maps/Mapv           1.43/1.57

<a id="p009-b004"></a>

<!-- p009-b004 -->
MaPv/MaPT
                                        MaPvi I MaPTi

<a id="p009-b005"></a>

<!-- p009-b005 -->
the correctness of the

<a id="p009-b006"></a>

<!-- p009-b006 -->
airport choice can be      Table 1. Statistically significant results of the Friedman test for siting decisions.
attributed exclusively to

<a id="p009-b007"></a>

<!-- p009-b007 -->
the differences in the

<a id="p009-b008"></a>

<!-- p009-b008 -->
wetland displays rather than to test subjects' misun- correct park locations were chosen significantly

<a id="p009-b009"></a>

<!-- p009-b009 -->
derstanding the park siting task (i.e., the correct park  more often when more certainty was visualized

<a id="p009-b010"></a>

<!-- p009-b010 -->
decision was not made). The results of the Friedman       with lighter value (Table 1). In the case of the

<a id="p009-b011"></a>

<!-- p009-b011 -->
test are shown in Table 1 in which a higher fre- difficult airport decision, the addition of attribute

<a id="p009-b012"></a>

<!-- p009-b012 -->
quency of correct siting decisions is indicated by a certainty in the test maps did not significantly

<a id="p009-b013"></a>

<!-- p009-b013 -->
lower "mean rank." Only the statistically significant increase or decrease the number of correct

<a id="p009-b014"></a>

<!-- p009-b014 -->
results are included in Table 1.                          responses.

<a id="p009-b015"></a>

<!-- p009-b015 -->
Attribute Classes that Do Not Include                     Choice of Symbolization Scheme
Certainty Information
Although the Friedman test revealed that an in-           for Attribute Certainty
crease in the number of attribute classes translates      When all six certainty maps were compared at the
into more correct answers for an easy siting deci-        same time, the Friedman test showed a statistically
sion (the mean rank for Map3 is lower than for            significant result for the park selection (Table I).
Mapl)' this increase in the number of correct             This result indicates that the number of correctly
responses was too small to be statistically signifi.      chosen park locations is significantly different for
cant. An increase in attribute detail yielded fewer       at least one of the six certainty maps. Which one
correct answers for the more difficult airport            of the six certainty maps is different, and how
siting decision, but again, this decrease in the          many maps are different from each other is not
number of correct responses was too small to be           shown by this statistic. For that reason, the Fried-
statistically significant. There seems to be no           man statistic was also calculated between all pairs
difference in the number of correctly chosen loca·        of the six certainty maps. Five of the fifteen map
tions, whether the decision was easy or difficult         pairs showed statistically significant differences.
and whether the decision was carried out on a             The most significant difference is between Mapv
one-class or a three-class map.
                                                          and MapVi'
Attribute Classes that Only Include                             This result suggests that if certainty informa-
Certainty Information
The results of the Friedman test showed that the           tion is embedded in maps, and the choice to de-
differences in the frequency of correct responses          pict this information is by differences in value,
are statistically significant between Mapl and             then one should use a lighter value to display
maps including certainty information. This means           more certain information and a darker value for
that significantly more correct park locations were        less certain information. Such a symbolization will
chosen when attribute certainty was embedded in           yield correct responses more often than color
 the test map. The results further showed that             saturation or texture. If color value has already
                                                           been used to symbolize other information on the
                                                           map, then finer texture should be applied instead.
                                                           If both texture and value are not available, then

<a id="p009-b016"></a>

<!-- p009-b016 -->
10                                                          Cartography and Geographic Information Science

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
..,.                                                                     ,         ..,.
                ;...~.t 1to                                                        - E~; - .. . =: _1 II ;;
                                                                                 "e••to ''Ce"
                .c to 6

<a id="p010-b002"></a>

<!-- p010-b002 -->
=~      ~~~ ~~..                                                <'lQ,'"                                Ii ~ ~ .;:                                  <'l'"C.
                                                                                   ; l<l
                il a ~ 6                                                                                  ~ ja.\j
          •••   ~~tl                                                                                                                                               l<l
                                      12                                         ~                 •••         :.~::l lZ                                         ~
                                      to                                                                                                                         j
                ~ tl ~ U                                                                           .=...
      , ~            o.S                                                           Ql
                                  8                                              .s                            Ca
                ••                                                                                             £.2      t:l   .g
                U                 I                                                                                     to
                        tII T                                                                                           0     ...•                               .s
                                                                                 oS                ~                    <>
                                                                        u, <'l ~••
                                                                                   t =c:l"                                 I                               <'l •~•

<a id="p010-b003"></a>

<!-- p010-b003 -->
=••:                        IIT                                                 6
                                                                                                                                                                   =
                                                                                                                                        i-'.
                                                                                                                                        ,                          ="
                                                                                   Ql

<a id="p010-b004"></a>

<!-- p010-b004 -->
t'.l                                                                            C'I":l

<a id="p010-b005"></a>

<!-- p010-b005 -->
.- i ] = ~. ..,.-v..                                                                                                                                 ..,.

<a id="p010-b006"></a>

<!-- p010-b006 -->
~~                                                                                        .....•.

<a id="p010-b007"></a>

<!-- p010-b007 -->
;...6~                                                                                          ~~
                                                                                                               ,S6fJ<
                                  6 -.:.                                                                                                                         .5'" l
                                                                                                                          ~
                     ~.... c.                   •                                                              ~]6 ~ ,                                             ~
        C                                                                                                 • c Cl ~ i
                o $;
        Q       .c to ~                                                                            ..=...:     .5J to ~ 6 I                                <'lCl.
      .... '" '" 'e" '"                                                                                                                                          l<l
                                                                                                          =••• ~i:l e0 ~~ u~ , ~                                 ~
        =•••    i'                ~~                       I                                                                  '" \

<a id="p010-b008"></a>

<!-- p010-b008 -->
1il                                                                                .=... ~ 8 8 ...• I
      .=... t:                                                                                                                                                   .s
      =rI.) ~                                        t /)                                          rI.)=                   I                  \

<a id="p010-b009"></a>

<!-- p010-b009 -->
+        T                                  <'l fl
                                                                                                                                                                   c:l
                                                                                                                                                                   ••
                                                                                                                                                                   6.
                                             /                                                                                                                   tI•.)•
                                                                                           E-4

<a id="p010-b010"></a>

<!-- p010-b010 -->
~
                                                                                           0
~

<a id="p010-b011"></a>

<!-- p010-b011 -->
= ~ >~ \\       ~•... li- li-                        \                                     ~                   t i~~ ~ji >~
                =: 66
                                      fi             \                                     -<                  ~~ft

<a id="p010-b012"></a>

<!-- p010-b012 -->
~    ~"           ~"                                                            ~              .c 66 .....•.
                                                                                                               f u 8 fi
                CI                                                                           "=a
                '5J > > 6                                                                                      j~";
        ~       •... j I o.S.,        ~                                                       >
      = . :=                                                                                                   '" > > 6
                                                                                                                        ]
      ~~
                u•• +                                                                                                               <>
                                                                                                                     •I

<a id="p010-b013"></a>

<!-- p010-b013 -->
.:l!T

<a id="p010-b014"></a>

<!-- p010-b014 -->
,,
                                                                                                                  ,,
                                                                                                                ,,
                                                                                                               ,

<a id="p010-b015"></a>

<!-- p010-b015 -->
- c                                                                                                                                                  ..,.
   - .S
                     '?,                             I                             S ...§..6                            .-..                                             en
      - ....         ~c.
                                                                                                                                                                         c:
                                                                                                                                                                         0
      =e 6 fa        ~~                                                                                                 ~                                        ~
      f •••                                                                      = "to                         i'e                                               'C      'in
                                                                        <'l •C•l.                                                                                        '(3
                                                                                              e                e .'.."                                             ••
                     '" ~                                                                                                                                                CD
                                                                                                                                                           <'lCl.        "0
   ce -5u                                                                          l<         •••                                                                  l<
      t , - .~...                                                             ~                                ~ 'g"j                                            ~       C)
                                                                              ~••                                                                                        '·Vsi
   ~                 ""                         /                                             ~~               13 13                                             o•S•

<a id="p010-b016"></a>

<!-- p010-b016 -->
.s .~..•                                <'l                                        .s      •...

<a id="p010-b017"></a>

<!-- p010-b017 -->
.C;t 1::             T                                                                                               I                                          •• <Il .2

<a id="p010-b018"></a>

<!-- p010-b018 -->
Ql         C
                                                                        <'l ....   5 '..;..
                                                                                                                        T                                  <'l~=: CD
      ~ ....•                         /                                            =c:l:"     •••                                                                •6•. ,§

<a id="p010-b019"></a>

<!-- p010-b019 -->
at u ~                         /                                           t'•.•l                                                                             C•I:•l <IlCD

<a id="p010-b020"></a>

<!-- p010-b020 -->
zQ.s......                                                                                 zo ..s.....                                                                c:

<a id="p010-b021"></a>

<!-- p010-b021 -->
til                                                                                             til                                                            0
                                                                                                                                                                         CL
                                                                                                                                                                         <Il
                               0      .0.,.
                                                0       0     .0..•  0                                                                                                   CD
          !~VI                                  <'l     N                                                                                                                cc
                                                                                                          ~~            ..,.0           0        ~  ::  0                .:r
                                                                                                                                        <'l.

<a id="p010-b022"></a>

<!-- p010-b022 -->
I•I=.).
                                                                                                                                                                         i=I:

<a id="p010-b023"></a>

<!-- p010-b023 -->
Vol. 27, No, 1                                                                                                                                                           11

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
higher saturation can be applied. The reason for       the design was unbalanced. SPSS 6.1 adjusts for
saturation to be only the third choice after value     unbalanced design with the "unique" methodS
and texture might be explained by the fact that        when running the simple factorial ANOVA. This
saturation is not generally regarded as being a        unique method was selected for the analysis of the
readily distinguishable dimension of color (Robin-     response time data.
son 1952). With respect to the airport decision,
the results of the Friedman test reveal no statisti-        The analysis of variance statistic was calcu-
cally significant differences.                         lated for the response time data between Mapi
                                                       and Maps to determine relationships between the
Analysis of Response Time                              amount of attribute detail (not including certainty
                                                       information) and response time. The statistic was
Mean response times for each test map are shown in     also calculated between Mapi and all six certainty
Figure 4. The graphs show the sequence in which the    maps to explore relationships between the addi-
test maps appeared in the experiment on the x-axis.    tion of certainty information and response times.
The y-axis shows the mean response time in seconds.    The ANOVA statistic was also calculated between
                                                       all pairs of the six certainty maps to test if finer
      In general, test subjects needed the longest     texture, higher saturation, or darker value reduce
time for the park selection at the beginning of the    the response time. All park data were included in
experiment. In all cases, the response time de-        the analysis; for airport data only decisions follow-
creased sharply from the first position (first trial)  ing a correct park decision were included.
in the experiment to the second position (second
trial). Test subjects took, on average, 20 seconds     Attribute Classes that Do Not Include
less time to make the second park selection. The       Certainty Information
response time for making the siting decisions on       The results show that response times for the park
the third trial dropped further for all but two of     decision of the one-class map were significantly
the eight test maps (Figure 4). The same trend in      shorter than for the three-class map (Table 2). The
the fourth trial, with two exceptions: the response    learning bias was also significant, as evidenced in the
time increased for Maps; and Mapv' The shortest        table by the variable l~sequence."However, the re-
response times at the end of the experiment            sponse time differences for the more difficultairport
(fourth trial) were recorded for Mapv; and Map"        decision were not statistically significant, even
the longest for Mapv' The decrease in response         though the presence of a significant learning bias
times with each additional test map clearly indi-      was evident.
cates a learning bias. Response times for airports
(Figure 4) were more complex, but a learning bias      Attribute Classes that Only Include
appears to be evident here as well.                    Certainty Information
                                                       The results of the ANOVA test showed that differ-
      A two-way analysis of variance (ANOVA) test      ences in response times (between Mapi and the six
(calculated with SPSS 6.1) was used to find out        certainty maps) for the park decision are not statisti-
whether differences in response times could statis-    cally significant.The results for the difficult airport
tically be attributed to differences between maps,     decision were also not significant. However, the
andJor to the sequence in which maps were ob-          sequence of maps in both decisions was significant,
served. In this application of AN OVA, the null        indicating the presence of a learning bias.
hypothesis was that there is no difference between
the variability of the maps being compared (or the      Choice of Symbolization Scheme for Attribute Certainty
sequence in which the map falls). The F statistic to   The ANOVAresults for the park decision showed
be evaluated was the mean square of the map             that the differences in the response times for all six
(sequence) divided by the residual, or error mean       certainty maps taken together are not significant.
square. The degrees of freedom for each term are        However, in pair-wise comparisons, Maps; recorded
given in Table 2. An F ratio significantly greater      significantly shorter response times than Maps (Ta-
than 1 indicates a rejection of the null hypothesis;    ble 2). If saturation is chosen to depict certainty
i.e., the factor being tested does cause a signifi-     information in the map, then more pastel should be
cant difference in response time (McGrew and            selected to represent certain information. The
Monroe 1993). Only the statistically significant        ANOVA statistic for the airport choice yielded the
results are included in Table 2.                        same result when all test maps were analyzed at the
                                                        same time. However, in pair-wise comparisons, two
      The number of trials in each position of the
main experiment differed for each test map, i.e.,

<a id="p011-b002"></a>

<!-- p011-b002 -->
3 This method assesses all effects simultaneously    for their contribution,  such that each effect is adjusted for all covariates,
  main effects, and interaction terms in the model.

<a id="p011-b003"></a>

<!-- p011-b003 -->
12                                                                            Cartography and Geographic Information Science

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
SITE     SOURCE OF       SUM OF     D.F. MEAN            F       SIGN.           Detailed results of this analysis
                  VARIATION      SQUARES               SQUARES                            can be found in Leitner (1997).

<a id="p012-b002"></a>

<!-- p012-b002 -->
Map\/MaP3       1053.082  1   1053.082          4.638  0.035               Summary and
                   Sequence      11011.205                        16.167  0.000                   Prospects
...                2-Way                     3   3670.402
                   Interactions      24.236                        0.036  0.991           for Future Research
•...     PARK      Residual      13622.141   3             8.079
                   Total         25744.270
fI)
r•...l.

<a id="p012-b003"></a>

<!-- p012-b003 -->
60  227.036

<a id="p012-b004"></a>

<!-- p012-b004 -->
67     384.243

<a id="p012-b005"></a>

<!-- p012-b005 -->
MapS/MapSi     1135.401    1   1135.401         5.012 0.029             This research investigated the

<a id="p012-b006"></a>

<!-- p012-b006 -->
Sequence       7522.604    3   2507.535         11.069 0.000            impact of embedding attribute

<a id="p012-b007"></a>

<!-- p012-b007 -->
PARK     2-Way          351.001     3      117.000       0.516 0.673             certainty information in map
                  Interactions                                                            displays for spatial decision
                                 13592.061   60     226.534                               support systems. In an experi-
                  Residual                                                                ment carried out on a CRT,
                  Total          22432.573   67     334.815

<a id="p012-b008"></a>

<!-- p012-b008 -->
MapSi/Mapy     1351.151    1   1351.151         4.903 0.031             test subjects simulated both an

<a id="p012-b009"></a>

<!-- p012-b009 -->
Sequence       7979.485    3   2659.828         9.652 0.000             easy and a diffirult siting task

<a id="p012-b010"></a>

<!-- p012-b010 -->
..,               2-Way                                                                   on the basis of specific plan-
•...
                  Interactions   526.195     3         175.398    0.637 0.594             ning criteria. The effects of the
fI)

<a id="p012-b011"></a>

<!-- p012-b011 -->
~                 Residual       16533.656   60     275.561                               number of mapped attribute

<a id="p012-b012"></a>

<!-- p012-b012 -->
Total          26782.108   67     399.733                               classes, the inclusiOn/exclusion

<a id="p012-b013"></a>

<!-- p012-b013 -->
AIRPORT                                                                          of attribute certainty, the type

<a id="p012-b014"></a>

<!-- p012-b014 -->
Mlll'T I Mapy  1567.815    1   1567.815         6.414 0.014             of map symbolization for at-
                  Sequence       5722.616                                                 tribute certainty, and the diffi-
                                             3   1907.539         7.804 0.000

<a id="p012-b015"></a>

<!-- p012-b015 -->
2-Way                                                                   rulty of the siting task were

<a id="p012-b016"></a>

<!-- p012-b016 -->
Interactions   991.842     3      330.614       1.353 0.266             measured. Data recorded cor-

<a id="p012-b017"></a>

<!-- p012-b017 -->
Residual       14666.499   60     244.442                               recUless, response time, and
                  Total          23625.239                                                confidence of both siting deci-
                                             67     352.616

<a id="p012-b018"></a>

<!-- p012-b018 -->
sions, using a repeated trials

<a id="p012-b019"></a>

<!-- p012-b019 -->
Table 2. The AN OVA test: Statistically significant response times for siting decisions.  design. Two different statistical
                                                                                          tests were used to analyze the

<a id="p012-b020"></a>

<!-- p012-b020 -->
of the 15 map pairs showed significant differences                                           effects of the number of classes,
(fable 2). When the choice of depicting more certain              inclusion/exclusion of attribute certainty, type of map
information is between saturation or value and short              symbolization for attribute certainty, and the diffi-
-response time is a goal, then more pastel should be              rulty of the siting task on the three response vari-
applied. If the choice is between texture and value,              ables. The Friedman test was applied to analyze the
then finer texture should be used. It is interesting              results of the correctness and the confidence of the
that for both the easy and the difficult siting decision,         siting decisions; the response time 'was analyzed
pastel symbolization appears to be the most appro-                using the analysis of variance (ANOVA)statistic.
priate strategy for depicting more certain informa-
tion, when decisions must be made quickly.                             The addition of attribute certainty information
                                                                  will significantly increase the number of correct re-
                                                                  sponses for an easy siting decision, if either lighter

<a id="p012-b021"></a>

<!-- p012-b021 -->
value or finer texture is chosen to display more cer-

<a id="p012-b022"></a>

<!-- p012-b022 -->
tain information. This result is unexpected as darker

<a id="p012-b023"></a>

<!-- p012-b023 -->
Analysis of Confidence Level                                      value is usually perceived as being more prominent

<a id="p012-b024"></a>

<!-- p012-b024 -->
and, with more certain information, the number of

<a id="p012-b025"></a>

<!-- p012-b025 -->
Frequency analyses (including all park and airport                correct responses should increase. This assumption

<a id="p012-b026"></a>

<!-- p012-b026 -->
choices) and the Friedman test (including all parks,              appears to be true if certainty information is de-

<a id="p012-b027"></a>

<!-- p012-b027 -->
but only airports following a correct park choice) picted on printed paper, where colors are perceived

<a id="p012-b028"></a>

<!-- p012-b028 -->
were applied to find out if statistically significant             by reflected light. On a CRT, however, where colors

<a id="p012-b029"></a>

<!-- p012-b029 -->
differences in self-reported confidence about the                 are perceived with emitted light, the results are re-

<a id="p012-b030"></a>

<!-- p012-b030 -->
siting choices can be established. The results show versed. The results further indicate that if certainty

<a id="p012-b031"></a>

<!-- p012-b031 -->
that confidence levels were unifonnly high, albeit                information is embedded in maps, and the choice to

<a id="p012-b032"></a>

<!-- p012-b032 -->
somewhat higher for the park than for the airport                 depict this information is by value, saturation, or

<a id="p012-b033"></a>

<!-- p012-b033 -->
choice. The Friedman test did not find statistically texture, then lighter value should be used to display

<a id="p012-b034"></a>

<!-- p012-b034 -->
significant differences between any of the test maps.             more certain information. If value had been already

<a id="p012-b035"></a>

<!-- p012-b035 -->
Vol. 27. No.1                                                                             13

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
used to symbolize other map information, finer            of the four positions of the main experiment was not
texture should be applied instead. If both value and      balanced for all the eight test maps. Therefore, a
texture are not available, then higher saturation         longer mean response time and higher variance
should be chosen. The number of correctly chosen          could have resulted because (relatively) more trials
sites seems to be unaffected by the various graphical     (test maps) were included in the first ("slow")posi-
treatments tested in this research.                       tion of the experiment and (relatively) fewer trials
                                                          were included in the fourth ("fast") position of the
      One of the most interesting results of this study   experiment. In future research, the experiments, as
is that the inclusion of certainty information is not     proposed in this study, need to control for map
associated by map viewers as an addition of map           complexityand for learning bias.
detail. In other words, when the number of attribute
classes (not including certainty information) in-         REFERENCES
creases to three (classes), response times increase
significantly when compared to a one-class map, and       Bertin, J. 1983. Semi.olngy of graphir.s. Madison, Wisconsin: University
this difference is consistent, regardless of the posi-
tion of the map in the trial sequence. Subjects seem      of Wisconsin Press.
to need more time to mentally process the two addi-
tional attribute classes. However, when the map           BU[[enfield, B. P., and K. M. Beard. 1991. Visualizing the data quality
detail is increased by including map certainty infor-
mation, response times are either the same as, or         of spatial infonnation. In: Auto-Carlo 10. American Congress on
shorter, than for the one-class map. It would seem
that map certainty is understood as clarification         Surveying and Mapping, Bethesda, Maryland. pp. 423-27.
rather than adding complexity to a map display.
These results were only found for the easy siting         Buttenfield, B. P. 1991. Visualizing canographic metadata. In: K. M.
decision. For the difficult decision, response times
did not change, irrespective of whether map detail        Beard, B. P. Buttenfield, and S. B. Clapham (eds), V1SIUI!izationof
was increased by a higher number of attribute classes
that did not include certainty information (Map3)or       spatial data quality. National Center for Geographic Information and
by the addition of certainty information. The results
further show that a more pastel hue (when used to         Analysis Technical Paper 91-26. Santa Barhara, California.
display certainty information) yielded shortest re-
sponse times for both siting decisions among the          Buttenfield, B. P. 1993. Representing data quality. Carlographim
three symbolization schemes (value, saturation, tex-
ture) analyzed. This is a rather surprising result        30(2): 1-7.
because saturation is not a readily distinguishable
dimension of color (Robinson 1952).                       FGDC (Federal Geographic Data Committee). 1992. Federal informa-

<a id="p013-b002"></a>

<!-- p013-b002 -->
Increasing the amount of map information does       tion proassing staruinrd. Publication 173 (Spatial Data Transfer Stan-
not change the subjects' self-described confidence. A
comparison between the three symbolization                dard). Washington D.C.: U.S. DeparanentofCommerce.
schemes showed that finer texture, if it is used to
depict certainty information for the easy siting deci-    Hilbert, D. R 1987. Color and rolur perception. CSU Lecture Notes no.
 sion, conveys significantly higher confidence, when
compared to either darker or lighter value. With          9. Center for the Study of Lmguage and Information, Menlo Park,
respect to the diffialIt siting decision, no significant
 differences between the three visual variables were      California.
 found. Overall, the confidence level seems to be the
 most stable dependent variable out of the three          Jenks, G. F. 1976. Contemporary statistical maps--evidence of spa-
 variables analyzed in this research.
                                                          rial and graphic ignorance. TM American Carlographer 3( I): 11-9.
      A general decrease in the response time was
 observed with each additional trial carried out by the   Leitner, M. 1997. The impact of attriJJut£ certainty displays on spatial deci-
 test subject. Learning bias could have been avoided if
 some trial runs had been carried out prior to run-       sion suppurt. Ph.D. dissertation. Department of Geography, State
 ning the main experiment in order to train the sub-
jects to attain a certain performance level.              University of New York at Buffalo.
 Additionally, the sum of all trials (test maps) in each
                                                          MacEachren, A M. 1991. Visualization of data uncertainty: Repre-

<a id="p013-b003"></a>

<!-- p013-b003 -->
sentational issues. In: K. M. Beard, B. P. Buttenfield. and S. B.

<a id="p013-b004"></a>

<!-- p013-b004 -->
Clapham (eds), Vtrualization of spatial data quality. National Center

<a id="p013-b005"></a>

<!-- p013-b005 -->
for Geographic Information and Analysis Technical Paper 91-26.

<a id="p013-b006"></a>

<!-- p013-b006 -->
Santa Barbara, California.

<a id="p013-b007"></a>

<!-- p013-b007 -->
MacEachren, A M. 1992. Visualizing uncertain information. Carlo-

<a id="p013-b008"></a>

<!-- p013-b008 -->
graphUPmpecJ:ives 13: 10-19.

<a id="p013-b009"></a>

<!-- p013-b009 -->
MacEachren, A M. 1995. Haul maps wurk: Represento.tion, uisualimtion,

<a id="p013-b010"></a>

<!-- p013-b010 -->
and desTgn. New York, London: The Guilford Press.

<a id="p013-b011"></a>

<!-- p013-b011 -->
McGranaghan, M. 1986. TM creaLion of effictiue churoplelh. maps for color

<a id="p013-b012"></a>

<!-- p013-b012 -->
CRT dirplay. Ph.D. dissertation. Department of Geography, State

<a id="p013-b013"></a>

<!-- p013-b013 -->
University of New York at BuJfulo.

<a id="p013-b014"></a>

<!-- p013-b014 -->
McGranaghan. M. 1993. A canographic view of spatial data quality.

<a id="p013-b015"></a>

<!-- p013-b015 -->
Carlographim 30(2): 8-19.

<a id="p013-b016"></a>

<!-- p013-b016 -->
McGrew, C. j., and C. B. Monroe. 1993. An introduction 10 staJistir.al

<a id="p013-b017"></a>

<!-- p013-b017 -->
problem solving in geography. Dubuque, Melbourne, Oxford: Wm. C.

<a id="p013-b018"></a>

<!-- p013-b018 -->
Brown Publishers.

<a id="p013-b019"></a>

<!-- p013-b019 -->
Robinson, A H. 1952. TM look ofmo,ps. Madison, WISCOnsin: The

<a id="p013-b020"></a>

<!-- p013-b020 -->
University of WISCOnsin Press.

<a id="p013-b021"></a>

<!-- p013-b021 -->
Schweizer, D. M., and M. F. Goodchild. 1992. Data quality and

<a id="p013-b022"></a>

<!-- p013-b022 -->
choropleth maps: An experiment with the use of color. In: GIS/US

<a id="p013-b023"></a>

<!-- p013-b023 -->
Proceedings. American Congress on Surveying and Mapping,

<a id="p013-b024"></a>

<!-- p013-b024 -->
Bethesda, Maryland. pp. 686-99.

<a id="p013-b025"></a>

<!-- p013-b025 -->
Siegel, S., and N. j. Castellan. 1988. Nonpara11ll!trU sloiistir.sfor th£ be-

<a id="p013-b026"></a>

<!-- p013-b026 -->
haviurolscieru.es (2nd ed.). New York: McGraw-Hill Inc.

<a id="p013-b027"></a>

<!-- p013-b027 -->
SPSS 1993. SPSS for windows: Base system users guide, release 6.0. SPSS,

<a id="p013-b028"></a>

<!-- p013-b028 -->
Chicago.

<a id="p013-b029"></a>

<!-- p013-b029 -->
Travis, D. 1991. E./frctiueC()lordisplays. San Diego: Academic Press Inc.

<a id="p013-b030"></a>

<!-- p013-b030 -->
van derWel, F.j. M., R M. Hootsman, and F. Ormeling. 1994. Visu-

<a id="p013-b031"></a>

<!-- p013-b031 -->
alization of data quality. In: A M. MacEachren and D. R F. Taylor

<a id="p013-b032"></a>

<!-- p013-b032 -->
(eds), V1l'Ualiz.ationin modem co:rtography. New York: Elsevier Applied

<a id="p013-b033"></a>

<!-- p013-b033 -->
Science, 313-31.                                                   •

<a id="p013-b034"></a>

<!-- p013-b034 -->
14                                                                     Cartography and Geographic Information Science
