---
id: "evans1997dynamic"
title: "evans1997dynamic"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/evans1997dynamic.pdf"
source_sha256: "194c887771f20f8d02c3a03768bbd0f71a0d5181ef01e8f1fc75aacc0b2e60e6"
extraction_format: 1
---

# evans1997dynamic — extracted text

> Text of 10 of 14 pages from the proofread transcript `transcripts/evans1997dynamic.md`, because the PDF has no usable text layer. Quotation marks are straight and line-end hyphens are resolved; text in square brackets describes images. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Computers& GeosciencesVol. 23, No. 4, pp. 409-422, 1997

<a id="p001-b002"></a>

<!-- p001-b002 -->
Pergamon                                                0 1997ElsevierScienceLtd. All rights reserved

<a id="p001-b003"></a>

<!-- p001-b003 -->
Printed in Great Britain

<a id="p001-b004"></a>

<!-- p001-b004 -->
PII: s0098-3004(~11-3                         0098-3004/97$17.00+ 0.00

<a id="p001-b005"></a>

<!-- p001-b005 -->
DYNAMIC DISPLAY OF SPATIAL DATA-RELIABILITY:
                  DOES IT BENEFIT THE MAP USER?

<a id="p001-b006"></a>

<!-- p001-b006 -->
BEVERLEY J. EVANS*
                                          RD#l, Box 339, New Castle, PA 16101

<a id="p001-b007"></a>

<!-- p001-b007 -->
(Received 2 October 1996; accepted 15 December 1996)

<a id="p001-b008"></a>

<!-- p001-b008 -->
Abstract-As users of maps we are dependent upon their veracity, and by extension the reliability of
the data they contain. Several research projects have explored possible methods of visually representing
data certainty, a kind of metadata; methods considered include depicting the metadata as a map that is
separate from the data map, imbedding the metadata into the data map, and creating an interactive en-
vironment allowing simultaneous viewing of both data and metadata. A practical consideration, as we
develop methods for graphic depiction of data reliability, is the reaction to and acceptance of proposed
methods by the map user. This research studied how maps containing graphically depicted reliability in-
formation are used. Potential “usability” of the cartographic display of data reliability is explored by
the type of map user (novices versus experts, and males versus females) and the type of map use
(assessment of map reliability, confidence in data reliability assessments, and ability to judge the pro-
portion of the areas within the map containing highly reliable data). This study addressed these issues
by exploring and analyzing subject responses to an interactive cartographic display of data and its level
of reliability. The graphic depiction of reliability information was found to be accessible and compre-
hensible by all subjects; novice or expert, and male or female. Two methods of combining data and re-
liability information, as a composite static display and as an animation, were both found to be helpful
by the subjects tested. Two other methods of obtaining reliability information, a map displaying only
reliability information and an interactive “toggling” between the data and reliability information were
not found to be as efficient or effective as the combination methods. cl 1997 Elsevier Science Ltd

<a id="p001-b009"></a>

<!-- p001-b009 -->
Key Words: Cartography, Dynamic cartography, GIS, Reliability, Visualization.

<a id="p001-b010"></a>

<!-- p001-b010 -->
INTRODUCIION                    reliability in maps begin to multiply when we
                                                        transform maps from their traditional paper form
Most people consider maps to literally be the           to computer images, where there is often little or
“truth”. The “truth”, however, is that issues of re-    no room for marginal information about the
liability infiltrate map making from all angles.        maps. The loss of qualifying information pertain-
Reliability of mapped data is affected by positional    ing to cartographically depicted data can be ex-
or attribute accuracy, logical consistency, lineage,    acerbated as these maps are shared electronically
or completeness (NIST, 1992; Buttenfield, 1993),        between people other than the map producers
temporal accuracy (MacEachren, 1992), and cur-          themselves.
rency (Beard and Mackaness, 1993; Beard,
Buttenfield, and Clapham, 1991). Data aggregation,         Computer-generated maps are often produced
categorization, and standardization (MacEachren,        with a finesse that implies greater accuracy than can
1992) have also been discussed as factors related to    be attributed to the original data. Combining infor-
map reliability. As cartographers, we have a respon-    mation from several sources (as in GIS), each hav-
sibility to map-consumers to provide information        ing different reliability characteristics, results in a
about the reliability of mapped data and its rep-       database that does not have a set standard for qual-
resentation, so that decisions based on maps are        ity of information. Determining the quality of maps
made with knowledge of the map’s limitations.           produced from such a database becomes proble-
                                                        matic, and the difficulties and consequences are
   Goodchild, Chih-Chang, and Leung (1994b)             increased when map creators are unfamiliar with
argue that, within a GIS, information about the re-     the limitations of the source database (Buttenfield
liability of mapped data is critical for objective      and Beard, 1994).
analysis. The problems created by less than perfect
                                                           Data reliability is not a new issue for cartography
*This paper is based on Ms. Evans’ Masters thesis from  (see Wright, 1942), however, the provision of re-
    the Pennsylvania State University.                  liability information with cartographic products
                                                        became critical with the advent of digital methods

<a id="p001-b011"></a>

<!-- p001-b011 -->
409

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
410 B. J. Evans

<a id="p002-b002"></a>

<!-- p002-b002 -->
in cartography. When a GIS incorporates information from numerous maps, it also incorporates the hidden uncertainty within those maps. The uncertainty is compounded within the subsequent GIS product, as data layers are merged.

<a id="p002-b003"></a>

<!-- p002-b003 -->
To highlight potentially hidden reliability problems in GIS, the U.S. Spatial Data Transfer Standard (SDTS) (NIST, 1992), calls for the inclusion of data quality reports within digital geographic databases (Moellering, 1988) when these databases are transferred between persons other than the map producer. Whereas quality assessments may be contained with the actual data, the most that is required to be transferred with the data is a reference to the quality reports, and how to obtain them. Yet in daily use, electronic maps are soon separated from the accompanying verbal or statistical quality information (van der Wel, Hootsman, and Ormeling, 1994).

<a id="p002-b004"></a>

<!-- p002-b004 -->
In an attempt to prevent the separation of mapped data and reliability information (and to make that reliability information more useful) the National Center for Geographic Information and Analysis (NCGIA) issued an initiative, in 1991, on the "Visualization of Data Quality" (Beard, Buttenfield, and Clapham, 1991). This initiative was an appeal to develop methods for graphically incorporating reliability information directly into cartographic materials used in GIS-facilitated decision-making, as well as to create linkages between spatial data quality components and visualization methods (Goodchild, Buttenfield, and Wood, 1994a). Numerous cartographers and others responded to the NCGIA concern by suggesting methods for depicting the reliability of point, line, and area data (MacEachren, 1992; MacEachren and others, 1993; Beard and Mackaness, 1993; McGranahan, 1993; Goodchild, Chih-Chang, and Leung, 1994b).

<a id="p002-b005"></a>

<!-- p002-b005 -->
A practical issue, however, had yet to be dealt with substantively: would the map user be able, and/or willing, to apply the graphically depicted reliability information provided? The goal of my research was to answer this question, as well as several specific sub-questions:

<a id="p002-b006"></a>

<!-- p002-b006 -->
• Will map users access and comprehend reliability information in graphic form when it is provided?

<a id="p002-b007"></a>

<!-- p002-b007 -->
• Which of four versions of graphically depicted reliability information will the map user prefer?: "flickering" of the mapped data and a subset of highly reliable information, a "static" composite of the mapped data and the high reliability information, a map depicting only "95% reliable" information, or an interactive toggling between the mapped data and highly reliable information.

<a id="p002-b008"></a>

<!-- p002-b008 -->
• Is graphically depicted reliability information equally useful (in map reading and decision making) for novices and experts?

<a id="p002-b009"></a>

<!-- p002-b009 -->
Defining reliability

<a id="p002-b010"></a>

<!-- p002-b010 -->
Data reliability can be defined as the level of confidence one has that the data are correct. Numerous characteristics of the data together affect the reliability of the data. The cartographic literature is replete with discussions about data "error"—the difference between the observed or determined value and the "true" value—(see Buttenfield, 1993; Buttenfield and Beard, 1994), "quality"—"An essential or distinguishing characteristic necessary for cartographic data to be fit for use" (NIST, 1992)—(see NIST, 1992; Buttenfield, 1993), "accuracy"—the freedom from error, or deviation from a model within acceptable limits including positional accuracy, attribute accuracy, and temporal accuracy (also referred to as "currency")—(see Buttenfield, 1993; Moellering, 1988; NIST, 1992; Beard and Mackaness, 1993; MacEachren and others, 1993), "precision"—the exactness with which a measurement or classification is made—(see MacEachren, 1992), "lineage"—the level of history of the data or metadata—(see NIST, 1992; Buttenfield, 1993; Beard and Mackaness, 1993), "logical consistency"—the fidelity of relationships between points, lines, and areas—(see NIST, 1992; Beard and Mackaness, 1993; Buttenfield, 1993), "completeness" (see Beard and Mackaness, 1993; MacEachren, 1992; Buttenfield, 1993), "resolution"—the fineness of detail that can be distinguished—(see NIST, 1992; Buttenfield, 1993), and "uncertainty"—the potential variance from the "truth" or the condition of being variable or questionable—(see MacEachren, 1992). Each of the aforementioned aspects of data: method of collection, resolution of collection points, classification, etc., affect the confidence we have in mapped data.

<a id="p002-b011"></a>

<!-- p002-b011 -->
METHODOLOGY

<a id="p002-b012"></a>

<!-- p002-b012 -->
Reliability of cartographic products is particularly important in disciplines such as resource management and environmental planning. The potentially long-lasting and financially devastating effects of decisions based on land use/land cover data, combined with the restrictions on aspects of reliability that can change with raster based satellite imagery, make land use/land cover maps derived from satellite imagery suitable for a study of map-user access and use of graphically depicted reliability information. A land use/land cover based study is made feasible and timely when we consider two additional factors. First, reliability estimates can be statistically calculated for raster format data derived from satellite imagery (a common source of

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
land use/land cover information). Second, several         these maps, level of reliability, measured on an
methods of depicting raster format data reliability       ordered binary scale, is represented using color
for cartographic and GIS applications have already        saturation. Pixels classified with 95% or greater re-
been proposed in the literature, but none have been       liability are depicted with colors having 100% satu-
empirically evaluated.                                    ration, while pixels of unknown or less than 95%
                                                          reliability are represented with colors having less
   This study was directed specifically to assessment     than 100% saturation (this produced a bivariate
of reliability representation methods designed for        map that would be categorized as qualitative-binary
application to satellite derived (raster format) land     according to Brewer’s (Brewer, 1994b) system (also
use/land cover maps, and for use by novices, as           see Brewer, 1994a). The “static” map, is a compo-
well as by experts. Two primary methods of depict-        site of the “95% reliable” map (excepting those
ing reliability for raster data are assessed in this      cells which remained unclassed, thus having a value
study. A color bivariate map (subsequently referred       of zero) superimposed over the “land use” map.
to as “static”) showing both the mapped data along        The fourth map, “flickering”, an animation of alter-
with the reliability information was derived from         nating frames of the “land use” map and the
the ideas presented by MacEachren (1992) and              “static” map, was produced using the hypermedia
MacEachren and others (1993). An animation of             software Director. The resulting two-frame loop.
data with reliability information (subsequently           repeated at a speed of four frames per second,
referred to as “flickering”) was based on discus-         appears to be the more highly saturated and darker
sions by MacEachren (1992, 1994), Monmonier               reliability information flickering over the less satu-
(1992), Fisher (1993), McGranahan (1993), and van         rated and lighter land use/land cover data.
der Wel, Hootsman, and Ormeling, 1994. Fisher’s
use of “blinking” pixels to show uncertainty in soil      Programming the animation
mapping used the temporal duration of the blink to
indicate the probability of class inclusion, the result-  The study environment was created using
ing display gives a soft twinkling appearance. My
“flickering” pixels produce a more striking pattern       MacroMedia’s      hypermedia  software Director.
of synchronized flashing information, the resulting
effect is more like Monmonier’s use of “blinking”.        Programming an animation or movie using Director

<a id="p003-b002"></a>

<!-- p003-b002 -->
The maps                                                  involves writing “scripts” using a language vocabu-

<a id="p003-b003"></a>

<!-- p003-b003 -->
The maps used in this study were derived from          lary called “Lingo”. Scripts are subroutines within
Landsat TM data of central Pennsylvania. Five sep-
arate datasets, containing a variety of land use/land     the main program which can be attached to graphic
cover patterns, were “cookie cut” from selected
portions of the original dataset. The data were           components within frames (cast members), non-
imported into Zdrisi where they were classified into
the five most prominent land use/land cover types         graphic entities or “images” of the cast members
for that area. Four maps were produced from each
of four datasets (“land use”, “95% reliable”, and         (sprites), an entire frame, or the entire movie. For
two types of “combination maps”), whereas only a
“landuse” map was produced from the fifth dataset,        this production, scripts were used to organize the
resulting in thirteen maps produced (see Fig. 1).
                                                          sequence of frames to be viewed, to create the ani-
   The “land use” maps were produced using a
minimum distance procedure in which all cells were        mation referred to as “flickering”. to allow interac-
classified. Each class was displayed as a different
hue; with class/hue associations remaining constant       tivity by the viewer with the test environment via
for all maps and datasets (Potash, 1977).
                                                          buttons, and to produce the viewing record or user
   The “95% reliable” maps were also produced
using a minimum distance procedure by classifying         log. (The electronic version of this paper includes
only those cells which could be allocated with 95%
or better reliability. Classes on this map are signi-     sample scripts.)
fied by the same hue as on the land use map, but
the colors are more saturated and darker (a more          Experimental design
certain color is matched to the more certain classi-
fication). Those cells which could not be classified         Specifically, the objective was to learn whether
with at least 95% reliability were given a value of       and how someone would make use of interactively
zero and filled with 50% gray.                            accessible reliability estimates when using maps as
                                                          decision-making aids, which methods of depicting
   The third and fourth maps produced, “static”           reliability were most effective and which were
and “flickering”, depicted the merger of land use/        preferred, and whether use and preference were
land cover data with the reliability information. For     different for different subgroups of map users.

<a id="p003-b004"></a>

<!-- p003-b004 -->
Subjects were chosen who fulfilled the dichoto-
                                                          mous attributes of novice/expert and male/female
                                                          with equal proportions of each of these subgroups
                                                          included in two test groups. Novices and experts
                                                          were needed to determine whether knowledge and/
                                                          or level of experience influenced the way subjects
                                                          interact with graphically depicted reliability infor-
                                                          mation (McGuinness, van Wersch, and Stringer,
                                                          1993). Novices are defined as individuals whose
                                                          knowledge of maps and their use in decision mak-
                                                          ing is at a beginner map-reading level. Novices were
                                                          solicited from introductory-level geography courses.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
412 B. J. Evans

<a id="p004-b002"></a>

<!-- p004-b002 -->
[Figure 1: a matrix of 13 square maps. The maps are printed almost black in this scan, so their content cannot be seen. Labels:]

<a id="p004-b003"></a>

<!-- p004-b003 -->
Map Type: Landuse; 95% Reliable; "Static" Combination

<a id="p004-b004"></a>

<!-- p004-b004 -->
Segments: 5; 4; 3; 2; 1 & 6

<a id="p004-b005"></a>

<!-- p004-b005 -->
[Segments 5, 4, 3 and 2 each have three maps, one per map type. The row for segments 1 & 6 has only the Landuse map; next to it is this note:]

<a id="p004-b006"></a>

<!-- p004-b006 -->
For segments 2 - 5, half the subjects were provided with "Static," while the other half were provided with a "Flickering" of "Landuse" and "Static."

<a id="p004-b007"></a>

<!-- p004-b007 -->
Figure 1. Matrix shows all maps produced for this study by type and by test segments in which map was used. Segments are described below.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Dynamic display of spatial data-reliability 413

<a id="p005-b002"></a>

<!-- p005-b002 -->
they had not taken cartography or map related courses, and were computer literate. Experts are defined as professionals and students experienced in basing decisions on mapped data. Of the experts, all were trained in map interpretation, all but two of the experts chosen had taken or taught remote sensing and/or GIS, and all but one, a landscape architect, had been trained in cartography. In total, results from 66 subjects were analyzed (see Fig. 2).

<a id="p005-b003"></a>

<!-- p005-b003 -->
The study was divided into six modules, or segments. Two of the segments provided the subject with a single "land use" map. For the remaining four segments the subjects were provided with the "land use" map, a "95% reliable" map, and one of two methods of combining data and reliability information: "flickering" or "static". During these four segments, the subject could interactively access any of the maps for any amount of time and in any order.

<a id="p005-b004"></a>

<!-- p005-b004 -->
Subjects were asked to perform decision tasks that tested for both confidence in land use information and ability to judge proportions of the land use data that were reliable. Meanwhile, subjects tested both of the methods of combining data and reliability information, "flickering" and "static". As only one method of combined data and reliability information could be presented at any one time, each group was provided with "flickering" for one confidence question and one proportion question, and used the "static" version for the alternative of each (see Fig. 3).

<a id="p005-b005"></a>

<!-- p005-b005 -->
The study procedure

<a id="p005-b006"></a>

<!-- p005-b006 -->
The evaluation of reliability representation methods was undertaken in the context of a simulated map use environment. Of the six test segments, segments one and six were concerned with the map user's definition of map reliability, segments two and three tested the subjects' ability to determine confidence levels for mapped data, and segments four and five tested the subjects' ability to determine proportions of mapped areas which had highly reliable data. Each segment provided the subject with the necessary map(s), legend(s), and interactive "button(s)" to answer a question related to the mapped data and reliability information.

<a id="p005-b007"></a>

<!-- p005-b007 -->
| | | GROUP A | GROUP B |
| --- | --- | --- | --- |
| EXPERT | MALE | 17 | 17 |
| EXPERT | FEMALE | 5 | 5 |
| NOVICE | MALE | 5 | 6 |
| NOVICE | FEMALE | 6 | 5 |

<a id="p005-b008"></a>

<!-- p005-b008 -->
Figure 2. Subject/subgroup breakdown: numbers signify number of subjects in each subgroup.

<a id="p005-b009"></a>

<!-- p005-b009 -->
| Group | Combination Type: "Flickering" | Combination Type: "Static" | Type of Question |
| --- | --- | --- | --- |
| A | Question 2 | Question 3 | Confidence |
| A | Question 4 | Question 5 | Proportion |
| B | Question 3 | Question 2 | Confidence |
| B | Question 5 | Question 4 | Proportion |

<a id="p005-b010"></a>

<!-- p005-b010 -->
Figure 3. Group/combination type matrix. Subjects in groups A and B each view segments two through five. However, each group sees alternate combination type for each segment.

<a id="p005-b011"></a>

<!-- p005-b011 -->
During a tutorial the subject, seated at a computer terminal, was initially given an explanation of what could be expected, and how to access the maps by clicking on interactive "buttons". The tutorial also defined and gave examples of the different kinds of maps used in the study. A sample test module gave the subject the opportunity to acclimatize to the test environment.

<a id="p005-b012"></a>

<!-- p005-b012 -->
The study

<a id="p005-b013"></a>

<!-- p005-b013 -->
In the first and sixth study segments, the subjects were asked to rate the reliability of a land use map (see Fig. 4). To simulate the current situation in most electronic mapping, no direct depiction of reliability was provided for these questions. The goal of the first question was to obtain the subject's baseline rating of electronically derived, raster format land use/land cover maps. To determine if the subjects had changed their personal definitions of reliability for computer-generated maps (after having worked with the reliability depictions provided in segments two through five), segment six asked the same question using the same map.

<a id="p005-b014"></a>

<!-- p005-b014 -->
For segments two through five, the goal was not solely to determine if subjects could obtain the "correct" answer, but equally important to ascertain whether the subjects would take the opportunity to view the alternative maps, which maps were viewed and for how long (via a hypermedia viewing record), and whether there is a correspondence between the viewing times and patterns, and the answers recorded on the subject's response forms.

<a id="p005-b015"></a>

<!-- p005-b015 -->
ANALYSIS AND RESULTS

<a id="p005-b016"></a>

<!-- p005-b016 -->
Answers for each of the original study questions were sought through graphical and statistical analysis of the data collected during this study. Data collected included the following: responses to twelve test questions (six analytical, six opinion) along with the record of map access and viewing times recorded in the subject viewing records. Figure 5 gives a brief summary of the initial results to the test questions. (Fig. 4 displays the question asked

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
414 B. J. Evans

<a id="p006-b002"></a>

<!-- p006-b002 -->
[Figure 4: screen with a land use map (scale bar 0, 1, 2 miles), a legend, the question and a button "Done". Text on the screen:]

<a id="p006-b003"></a>

<!-- p006-b003 -->
Landuse Classes: Deciduous; Agriculture; Built-up Areas; Water; Disturbed Areas

<a id="p006-b004"></a>

<!-- p006-b004 -->
1 - How reliable is this map?

<a id="p006-b005"></a>

<!-- p006-b005 -->
(Circle the number which corresponds best with your answer, on a continuum between one and seven.)

<a id="p006-b006"></a>

<!-- p006-b006 -->
very reliable 1 2 3 4 5 6 7 very unreliable

<a id="p006-b007"></a>

<!-- p006-b007 -->
Figure 4. Screen seen for questions one and six.

<a id="p006-b008"></a>

<!-- p006-b008 -->
for segments one and six and the environment in which it was asked, whereas Figs 6, 7, 8 and 9 display questions two–five.) Responses by subgroup were compared to learn if a pattern of variation could be found between responses of novices and experts or users of "flickering" and "static". Prior to answering the original study questions, it was statistically determined that subgroups "A" and "B" are from the same population.

<a id="p006-b009"></a>

<!-- p006-b009 -->
This study was not designed initially to test gender variation in map use, however, the opportunity to collect data by gender was presented and steps were taken to include subjects of both genders having similar ranges of expertise. Based on this study, there is no significant variation in responses between male map users and female map users. The lack of significant variation between male and female subjects concurs with results from studies by Gilmartin (1986) and Gilmartin and Patton (1984). Although there may be gender variation in spatial abilities, in practice this variation does not carry over to how maps are used or the results of decisions based on maps.

<a id="p006-b010"></a>

<!-- p006-b010 -->
The study questions

<a id="p006-b011"></a>

<!-- p006-b011 -->
Study 1. Will map users access and comprehend reliability information in graphic form when it is provided?

<a id="p006-b012"></a>

<!-- p006-b012 -->
Three types of information accrued during the study were examined to answer this question. The viewing time for maps containing reliability information was compared to time spent viewing the data map. Responses to test questions two, three, four, and five, from the analytical portion of the study, were examined for indications of comprehen-

<a id="p006-b013"></a>

<!-- p006-b013 -->
[Figure 5: three tables, one under the other. First table, labeled "Reliability Ratings":]

<a id="p006-b014"></a>

<!-- p006-b014 -->
| Question | Mean Response | Significant Difference: Novice vs Expert | Significant Difference: Between responses for 1 & 6 |
| --- | --- | --- | --- |
| 1 | 4.121 | NO | Yes (p=0.03, Fratio=5.26) |
| 6 | 4.470 | NO | [one cell for both questions] |

<a id="p006-b015"></a>

<!-- p006-b015 -->
[Second table; questions 2 and 3 are labeled "Confidence", questions 4 and 5 "Proportion":]

<a id="p006-b016"></a>

<!-- p006-b016 -->
| Question | Correct Responses: Percent Correct | Correct Responses: Significant Difference, Flicker vs Static | Correct Responses: Significant Difference, Novice vs Expert | Viewing Time: Significant Difference, Flicker vs Static | Viewing Time: Significant Difference, Novice vs Expert |
| --- | --- | --- | --- | --- | --- |
| 2 | No correct response determined | N/A | N/A | N/A | N/A |
| 3 | 86 | NO | NO | NO | YES total viewing time & Combination map |
| 4 | 100 | NO | NO | NO | YES Combination map |
| 5 | 18 | NO | NO | NO | NO |

<a id="p006-b017"></a>

<!-- p006-b017 -->
[Third table, labeled "Opinions"; for questions 11 and 12 one note stands in place of the last two columns:]

<a id="p006-b018"></a>

<!-- p006-b018 -->
| Question | All responses within range of 1 to 7 | Mean Response | Significant Difference: Novice vs Expert |
| --- | --- | --- | --- |
| 7 | Did you find that having the reliability information was: very helpful / not helpful at all | 1.5 | NO |
| 8 | If you had the option to access a graphic representation of the reliability of any mapped data you were working with, would you access it: always / never | 1.4 | NO |
| 9 | Rate the helpfulness of "Flickering": very helpful / not helpful at all | 2.4 | NO |
| 10 | Rate the helpfulness of "Static": very helpful / not helpful at all | 2.3 | NO |
| 11 | Did you feel that "flickering" would work better for some types of questions and "static" would work better for others? yes / no | Question ambiguous No analysis made | |
| 12 | When working with maps of this type, would you prefer to have the reliability information presented in a different form, such as verbal? yes / no | Question ambiguous No analysis made | |

<a id="p006-b019"></a>

<!-- p006-b019 -->
Figure 5. Initial results of analysis of test questions.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Dynamic display of spatial data-reliability                                          415

<a id="p007-b002"></a>

<!-- p007-b002 -->
1

<a id="p007-b003"></a>

<!-- p007-b003 -->
Landuse Classes

<a id="p007-b004"></a>

<!-- p007-b004 -->
Unknown Reliability 95% Reliable

<a id="p007-b005"></a>

<!-- p007-b005 -->
Coniferous m           m

<a id="p007-b006"></a>

<!-- p007-b006 -->
Deciduous    B         B

<a id="p007-b007"></a>

<!-- p007-b007 -->
Agriculture

<a id="p007-b008"></a>

<!-- p007-b008 -->
Disturbed

<a id="p007-b009"></a>

<!-- p007-b009 -->
Built-upAreas -        m

<a id="p007-b010"></a>

<!-- p007-b010 -->
How confident are you that the area classed as “built-up” is actually built-up?
(Built-up is defined as having man-made structures such as towns or houses.)

<a id="p007-b011"></a>

<!-- p007-b011 -->
(Circle the number which corresponds best with your answer, on a continuum between one and seven.)

<a id="p007-b012"></a>

<!-- p007-b012 -->
very confident                                                            not very confident

<a id="p007-b013"></a>

<!-- p007-b013 -->
1               2  3                                  4 --  5          6     7

<a id="p007-b014"></a>

<!-- p007-b014 -->
Figure 6. Screen seen for question two with “static” map displayed.

<a id="p007-b015"></a>

<!-- p007-b015 -->
sion and ability to use the reliability information   Comprehension
as it was provided. Responses to the “opinion
questions”, seven and eight, were evaluated for          Question three deals with map user confidence in
differences in subjective reaction to the different   classification. Eighty-six percent of the subjects gave
representation methods.                               correct responses; indicating that a majority did
                                                      access and understand the reliability information
Viewing tiinr                                         presented.

<a id="p007-b016"></a>

<!-- p007-b016 -->
A viewing record, which recorded each viewing         All subjects responded correctly to question four,
of a map, and the length of time it was viewed, was   indicating a high level of comprehension of the re-
kept for each subject as they worked through seg-     liability information as presented (regardless of the
ments two through five of the study. The pro-         method of depicting reliability information pro-
portion of time each map was used for each            vided or the subject’s level of expertise).
question was calculated and graphed from these
data (see Fig. 10).                                      Eighteen percent of the subjects responded cor-
                                                      rectly to question five, with the majority over-esti-
   The large proportion of time subjects spent view-  mating the area. Question five was the only
ing the “land use” map is not surprising because it   question requiring subjects to make a ratio-level
was on display initially, during the familiarization  judgement and proved to be distinctly more difficult
period. What is of interest is the large proportion   than the three previous questions. Because the inter-
of time that the two maps displaying reliability in-  active environment in which these subjects were
formation were viewed. The proportion of time         tested was not a GIS, it did not include tools for
both reliability maps were viewed in a segment is a   calculating area as would be incorporated within a
substantial 43% to 56%; with the “combination”        standard GIS. Therefore, a higher number of cor-
maps being employed for a greater proportion of       rect responses would be expected for this type of
time than “95% reliable”. Also, the combination       question in a “real” GIS environment, that would
maps are viewed for a significantly greater pro-      not rely solely on visual interpretation.
portion of the time for segments four and five, the
two tasks that involve estimation of area1 pro-          Question two was determined to be ambiguous.
portion (p = 0.01, F ratio = 8.284), whereas the      therefore results are excluded from the comprehen-
“95% reliable” maps were viewed for a significantly   sion portion of the analysis.
longer proportion of time for questions two and
three, the questions dealing with user confidence     Opinion
(p = 0.00, F ratio = 23.213).
                                                         Questions seven and eight asked the subjects to
                                                      give their opinions about the graphic depiction of
                                                      reliability information for mapped data. On a scale
                                                      from one to seven, with one representing “very

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
416  B. J. Evans

<a id="p008-b002"></a>

<!-- p008-b002 -->
Landuse Classes

<a id="p008-b003"></a>

<!-- p008-b003 -->
Unknown      95% Reliable
                                                                              Reliability

<a id="p008-b004"></a>

<!-- p008-b004 -->
Coniferous      --

<a id="p008-b005"></a>

<!-- p008-b005 -->
Deciduous

<a id="p008-b006"></a>

<!-- p008-b006 -->
Agriculture     czzzzzl

<a id="p008-b007"></a>

<!-- p008-b007 -->
W ater

<a id="p008-b008"></a>

<!-- p008-b008 -->
Built-up Areas

<a id="p008-b009"></a>

<!-- p008-b009 -->
Question Three:
        A client has asked you to locate a sit e with plenty of hardwood
        (deciduous) trees. Which site would Yrou suggest she buy?

<a id="p008-b010"></a>

<!-- p008-b010 -->
Figure 7. Screen seen for question three with “static” map displayed

<a id="p008-b011"></a>

<!-- p008-b011 -->
helpful” and seven representing “not at all helpful”,            This study was designed to emphasize variation
the subjects, as a whole, found the reliability infor-        in map use between the two methods for combining
mation to be quite helpful. The mean response for             data and reliability information: “flickering” and
all subjects was 1.5, with a range of 2, and a var-           “static”. Subject use of “95% reliable”, the map
iance of 0.53.                                                displaying only those pixels classified with 95% re-
                                                              liability was analyzed separately. Although the tools
   Question eight reads: “If you had the option to            for interactive toggling between reliability infor-
access a graphic representation of the reliability of         mation and data were made available, the hyperme-
any mapped data you were working with would                   dia environment had not been designed to capture
you access it:...” Subjects were, again, asked to             patterns of subject “toggling”. Analysis of
respond on a scale of one to seven, with one repre-           “toggling”, therefore, cannot be compared on an
senting “always” and seven representing “never”.              equal basis with “flickering” and “static” and was
The mean response for all subjects was 1.4, with a            also assessed separately.
range of 2, and a variance of 0.34, indicating that
when provided, the subjects would be very likely to           “Flickering” versus “stutic”
access graphically depicted reliability information.
                                                                 Three comparisons of “flickering” and “static”, as
Results                                                       a tool for analysis of mapped data, were made. First,
                                                              variation in viewing times for “flickering” and
   Results of subject viewing time and responses to           “static”, obtained from the subject viewing record,
questions three and four indicate that the subjects           were compared (see Fig. 11). Second, the proportions
did access and comprehend the reliability infor-              of correct answers obtained by users of “flickering”
mation as it was graphically provided. Subject                and “static” were compared (see Fig. 12). Third, the
opinion confirms the statistical results. The subjects        subjects’ preference ratings for “flickering” and
found graphically depicted data reliability infor-            “static”, from questions nine and ten, were exam-
mation to be helpful and claim to be willing to               ined.
access it in a similar situations in the future.
                                                                 Statistically there was no significant variation in
   Study 2. Which of four versions of graphically depicted    the viewing times or the proportion of correct
   reliability information will the map user prefer?:         answers recorded by users of “flickering” versus
   “flickering” of the mapped data and highly reliable        “static”. However, users of static produced a few
   information, a “static” cdmposite of the mapped data and   more correct answers. Subjects’ ratings of the help-
   the high reliability information, the “95% reliable” map,  fulness of “flickering” and “static” were nearly
    or an interactive toggling between the mapped data and    equal (2.3 and 2.4 respectively on a continuum of
   highly reliable information.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Dynamic display of spatial data-reliability 417

<a id="p009-b002"></a>

<!-- p009-b002 -->
[Figure 8: screen with the "static" map (scale bar 0, 1, 2 miles), a legend with two color columns, the question and four buttons. Text on the screen:]

<a id="p009-b003"></a>

<!-- p009-b003 -->
Landuse Classes: Coniferous; Deciduous; Agriculture; Water; Built-up Areas. Columns: Unknown Reliability; 95% Reliable

<a id="p009-b004"></a>

<!-- p009-b004 -->
[Buttons:] Landuse Map; 95% Reliable; Combination Map; Done

<a id="p009-b005"></a>

<!-- p009-b005 -->
Question Four: Which of the labeled plots of land contains the greatest proportion of reliably classed coniferous forest, compared to the total amount of coniferous forest within that plot? A B C

<a id="p009-b006"></a>

<!-- p009-b006 -->
Figure 8. Screen seen for question four with "static" map displayed.

<a id="p009-b007"></a>

<!-- p009-b007 -->
one to seven), indicating that these methods were more than a little helpful, but not "very" helpful.

<a id="p009-b008"></a>

<!-- p009-b008 -->
"95% reliable"

<a id="p009-b009"></a>

<!-- p009-b009 -->
The "95% reliable" map depicts only those pixels classified with 95% reliability. This map appears to be disconnected bits of color on a gray background. The lack of continuity between classed pixels potentially decreases the map user's ability to geographically reference a given point on the map. Thus it would be difficult to answer most geographically related questions using only this map.

<a id="p009-b010"></a>

<!-- p009-b010 -->
Subjects seemed to recognize the limited usefulness of the "95% reliable" map, viewing it for less time than either "flickering" or "static". Although there was no significant difference in viewing time of "95% reliable" between experts and novices, graphing the variation in viewing times for users of "flickering" and "static" produced an interesting picture (see Fig. 13). There was no difference in viewing time of "95% reliable" between users of "flickering" and "static" for segments two and four, but there was a significant difference for segments three and five (p = 0.02, F ratio = 5.922 and p = 0.05, F ratio = 3.845 respectively). Remembering that the groups using "flickering" and "static" alternate from "A" to "B", it appears that members of group "B", who were provided with "static" prior to using "flickering", spent considerably more time using "95% reliable" when they were not provided with "static" (segments three and five). Possibly, they found "static" to be a useful tool, and felt that "95% reliable" was a better substitute for "static" than was "flickering".

<a id="p009-b011"></a>

<!-- p009-b011 -->
Interactive toggling of data and reliability information

<a id="p009-b012"></a>

<!-- p009-b012 -->
As stated earlier, this study was not designed to collect data about all possible methods of interacting with the data and reliability information. The first clue that subjects were exploring the information provided in ways that had not been anticipated was a comment by one of the subjects, after his session. He said that he liked "flickering". But when he was provided with "static" instead, he produced flickering by repeated "toggling" between the "land use" map and the reliability information. A significant number of the subjects in this study did employ "toggling" between maps in their attempts to discover the answers to questions posed. Temporally, "toggling" is a relatively "quick" alternation of two maps, each map appearing several times within a sequence. Viewing time for individual maps in the succession was approximately 3 sec. At the extreme, views lasting as long as 7 or 8 sec were included as an instance of toggling if a well defined alternating pattern occurred.

<a id="p009-b013"></a>

<!-- p009-b013 -->
A total of 51 instances of "toggling" appeared in the subject viewing records (see Fig. 14). The most frequent map pair that subjects toggled between was the "land use" map and the "95% reliable" map, 41 (80%) of the 51 episodes (29 of the 33 subjects who attempted "toggling"). Six episodes (each episode performed by a different subject) consisted of the "land use" map and "static", the com-

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
418 B. J. Evans

<a id="p010-b002"></a>

<!-- p010-b002 -->
[Figure 9: screen with the "static" map (scale bar 0, 1, 2 miles), a legend with two color columns, the question and four buttons. Text on the screen:]

<a id="p010-b003"></a>

<!-- p010-b003 -->
Landuse Classes: Coniferous; Deciduous; Agriculture; Water; Built-up Areas. Columns: Unknown Reliability; 95% Reliable

<a id="p010-b004"></a>

<!-- p010-b004 -->
[Buttons:] Landuse Map; 95% Reliable; [unreadable, printed too dark]; Done

<a id="p010-b005"></a>

<!-- p010-b005 -->
Question Five: What percentage of the property labeled "B" that is classed as agriculture is classed with high reliability? Less than 20%; 20 to 40%; 41 to 60%; 61 to 80%; greater than 80%

<a id="p010-b006"></a>

<!-- p010-b006 -->
Figure 9. Screen seen for question five with "static" map displayed.

<a id="p010-b007"></a>

<!-- p010-b007 -->
ponents of "flickering". And four of the episodes of "toggling" were viewings of "95% reliable" and "static" (again, each of these episodes was performed by a different subject). Interestingly, both maps in the last version of "toggling" contained reliability information.

<a id="p010-b008"></a>

<!-- p010-b008 -->
Toggling, although not attempted by all subjects was attempted by half of them and at least one subject from every subgroup. It is not clear if "toggling" is helpful, but an absence of repeated uses of "toggling" by individual subjects suggests that they did not determine it to be an extremely useful tool, or that it did not occur to them to try "toggling" more often. The higher accuracy rate, for "togglers" versus "non togglers", could result if "toggling" reflects greater inquisitiveness which, in turn, reflects greater intelligence, a hypothesis which I am not prepared to test. Or, subjects who had developed greater "eye/mouse" coordination could possibly obtain higher accuracy rates via "toggling".

<a id="p010-b009"></a>

<!-- p010-b009 -->
Study 3. Is graphically depicted reliability information equally useful (in map reading and decision making) for novices as well as experts?

<a id="p010-b010"></a>

<!-- p010-b010 -->
Novice and expert subjects were acquired for this study to determine whether knowledge level and/or experience influenced the way subjects interact with graphically depicted data reliability. Equal numbers of novices and experts were not included. Analysis of the following factors were used to determine if there is variation between the two levels of expertise: viewing times of the different maps for segments two through five; accuracy of subject responses; comparison of before and after reliability ratings from questions one and six; and subject opinions about the graphic depiction of reliability information.

<a id="p010-b011"></a>

<!-- p010-b011 -->
Viewing times for novices versus experts

<a id="p010-b012"></a>

<!-- p010-b012 -->
The viewing record was analyzed for temporal variation in map use by novices and experts. The general temporal pattern of map use can be seen in Figure 15. Experts tended to spend more time looking at the maps than novices, except for the "95% reliable" map in segments four and five.

<a id="p010-b013"></a>

<!-- p010-b013 -->
ANOVAs indicate significant variation in the amount of time experts and novices spent viewing the combination maps for segments three and four (p = 0.05, F ratio = 4.020 and p = 0.01, F ratio = 6.412 respectively) and for the total time spent viewing maps for segment three (p = 0.02, F ratio = 5.989); (expert mean = 74.89 sec; novice mean = 53.73 sec). A significant difference (p = 0.04, Fratio = 4.288) between experts and novices was also found in the total amount of time spent viewing all maps).

<a id="p010-b014"></a>

<!-- p010-b014 -->
In general, novices and experts seem to use the three map forms for the same proportions of time, but experts tended to spend more time viewing the maps before making a decision.

<a id="p010-b015"></a>

<!-- p010-b015 -->
Accuracy

<a id="p010-b016"></a>

<!-- p010-b016 -->
Both novices and experts performed well on questions three and four. Although it may seem surpris-

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Dynamic display of spatial data-reliability 419

<a id="p011-b002"></a>

<!-- p011-b002 -->
[Figure 10: horizontal bar chart. Horizontal axis "Percent of total map viewing time", 0 to 60. Three bars for each segment: Landuse Map, 95% Reliable Map, Combination Map; the bars carry no numbers. Printed in the legend:]

<a id="p011-b003"></a>

<!-- p011-b003 -->
Landuse Map p=0.00; 95% Reliable Map p=0.00; Combination Map p=0.00

<a id="p011-b004"></a>

<!-- p011-b004 -->
| Segment | p | Average Total time in seconds |
| --- | --- | --- |
| Segment 2 | p = 0.00 | 76.21 |
| Segment 3 | p = 0.00 | 67.83 |
| Segment 4 | p = 0.00 | 54.44 |
| Segment 5 | p = 0.00 | 59.94 |

<a id="p011-b005"></a>

<!-- p011-b005 -->
Figure 10. Proportion of time each map was viewed.

<a id="p011-b006"></a>

<!-- p011-b006 -->
ing that novices performed better on question three, the difference was not significant. One expert, and potentially others, wanted more information (e.g. proximity of roads). Apparently knowledge of real-world complexity made the question more difficult than it was intended to be. Results of ANOVAs performed on the data show no significant variation in responses, by novices and experts, for questions three (p = 0.13, F ratio = 2.327) and five (p = 0.83, F ratio = 0.046), and question four had no variation to measure (see Fig. 16).

<a id="p011-b007"></a>

<!-- p011-b007 -->
Reliability rating

<a id="p011-b008"></a>

<!-- p011-b008 -->
Questions one and six ask the subject to rate the reliability of a computer-generated raster-format land use/land cover map, similar to those used throughout the study. Variation in ratings between novices and experts for questions one and six were not significant (p = 0.69, F ratio = 0.165). Within-subjects variation was similarly insignificant (p = 0.58, F ratio = 0.315) (see Fig. 17).

<a id="p011-b009"></a>

<!-- p011-b009 -->
The lack of significant variation between subject groups having considerably different levels of expertise and experience is surprising, as many of the novices had never encountered maps of this type before. Possibly the "high tech" experiences, of the generation from which the majority of this group are derived, cause them to judge computer-generated maps and animations as less reliable than expected. It is also possible that these results were biased by information about the concept of reliability, that subjects received during the tutorial presented at the start of the test session. If this experiment were to be repeated, question one would be asked prior to any discussion of reliability.

<a id="p011-b010"></a>

<!-- p011-b010 -->
Opinions

<a id="p011-b011"></a>

<!-- p011-b011 -->
The remaining six questions on the subject response form concern the subjects' opinions about

<a id="p011-b012"></a>

<!-- p011-b012 -->
[Figure 11: horizontal bar chart. Horizontal axis "Seconds", 0 to 30. Two bars for each segment, a light one labeled "Flickering" and a dark one; the label of the dark one is printed too dark to read. The bars carry no numbers. Printed p values:]

<a id="p011-b013"></a>

<!-- p011-b013 -->
| Segment | p |
| --- | --- |
| Seg 2 | p = 0.23 |
| Seg 3 | p = 0.49 |
| Seg 4 | p = 0.80 |
| Seg 5 | p = 0.65 |

<a id="p011-b014"></a>

<!-- p011-b014 -->
Figure 11. Average time subjects viewed "combination" maps using "flickering" and "static".

<a id="p011-b015"></a>

<!-- p011-b015 -->
[Figure 12: horizontal bar chart, axis 0 to 100. Two bars for each segment, a light one labeled "Flickering" and a dark one; the label of the dark one is printed too dark to read. The bars carry no numbers. Printed p values:]

<a id="p011-b016"></a>

<!-- p011-b016 -->
| Segment | p |
| --- | --- |
| Segment 3 | p = 0.36 |
| Segment 4 | no variation |
| Segment 5 | p = 0.81 |

<a id="p011-b017"></a>

<!-- p011-b017 -->
Figure 12. Proportion of subjects obtaining correct answers using "flickering" or "static.".

<a id="p011-b018"></a>

<!-- p011-b018 -->
[Figure 13: horizontal bar chart. Horizontal axis "Seconds", marks at 0, 4, 8, 12 and 16. Two bars for each segment, a light one labeled 'Subjects using "Flickering"' and a black one; the label of the black one is printed too dark to read. The bars carry no numbers. Printed p values:]

<a id="p011-b019"></a>

<!-- p011-b019 -->
| Segments | p |
| --- | --- |
| [next to the word "Segments"] | p = 0.00 |
| 2 | p = 0.97 |
| 3 | p = 0.02 |
| 4 | p = 0.99 |
| 5 | p = 0.05 |
| Overall | p = 0.09 |

<a id="p011-b020"></a>

<!-- p011-b020 -->
Figure 13. Viewing times for "95% reliable" for users of "flickering" and "static".

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
420 B. J. Evans

<a id="p012-b002"></a>

<!-- p012-b002 -->
[Figure 14: table. The letters N, E, F and M are printed without explanation.]

<a id="p012-b003"></a>

<!-- p012-b003 -->
| | Group B, N, F | Group B, N, M | Group B, E, F | Group B, E, M | Group A, N, F | Group A, N, M | Group A, E, F | Group A, E, M |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Segment 2 | 40 | 17 | 20 | 24 | 17 | 0 | 40 | 53 |
| Segment 3 | 20 | 0 | 0 | 18 | 17 | 0 | 20 | 18 |
| Segment 4 | 0 | 0 | 0 | 24 | 17 | 20 | 20 | 6 |
| Segment 5 | 40 | 17 | 0 | 12 | 33 | 20 | 20 | 35 |
| Entire Study | 40 | 33 | 20 | 47 | 50 | 17 | 60 | 76 |

<a id="p012-b004"></a>

<!-- p012-b004 -->
Figure 14. Proportion of subjects who employed "toggling".

<a id="p012-b005"></a>

<!-- p012-b005 -->
the benefits of graphically depicted reliability information. Both subgroups changed their opinion about the definition of reliability from segment one to segment six, becoming a bit more conservative in their judgement. And, both subgroups rated both "flickering" and "static" as being helpful. No significant differences in responses was determined between novices and experts for any of the opinion questions.

<a id="p012-b006"></a>

<!-- p012-b006 -->
Summary

<a id="p012-b007"></a>

<!-- p012-b007 -->
Differences in responses between the novices and experts tested were not significant, except for the variation in amount of time spent looking at the maps. If the increased time that experts spent looking at the maps did not increase the accuracy of their response, then just what were they doing? A comment by one of the experts may hold the answer. This subject, who has been working with GIS and related software for a number of years found the experiment "so interesting" that she spent some extra time "just looking around".

<a id="p012-b008"></a>

<!-- p012-b008 -->
BROADER IMPLICATIONS

<a id="p012-b009"></a>

<!-- p012-b009 -->
Was "flickering" really offensive?

<a id="p012-b010"></a>

<!-- p012-b010 -->
Monmonier and Gluck (1994) reported that members of a focus group found the flashing objects in one of their animations (a technique they used to highlight subsets of states on a U.S. map) to be "really offensive". I too had a few subjects comment that they found "flickering" to be annoying. However, the aggregate "helpfulness" rating seems to indicate that the majority of subjects did not share this opinion. Another possibility is that subjects found "flickering" to be helpful yet, at the same time, annoying.

<a id="p012-b011"></a>

<!-- p012-b011 -->
There may be some critical differences between Monmonier and Gluck's "flashing objects" (using a technique that they labeled "blinking") and my "flickering" that lead subjects to react much less negatively to "flickering". Their use of high color hue contrast may be more objectionable than keeping the hue constant while changing saturation and, to a small degree, value, the method used here to

<a id="p012-b012"></a>

<!-- p012-b012 -->
[Figure 15: four bar charts, one for each segment. Vertical axis "Seconds", 0 to 40. For each map type a light bar "Novice" and a dark or patterned bar "Expert". The numbers at the bars are printed with a percent sign, but they match the height of the bars in seconds.]

<a id="p012-b013"></a>

<!-- p012-b013 -->
| Segment | Map | Novice | Expert | p |
| --- | --- | --- | --- | --- |
| Segment 2 | Landuse Map | 35% | [no number visible on the black bar] | p = 0.12 |
| Segment 2 | 95% Reliable Map | 13% | 15% | p = 0.43 |
| Segment 2 | Combination Map | 20% | 24% | p = 0.46 |
| Segment 3 | Landuse Map | 28% | [no number visible on the black bar] | p = 0.07 |
| Segment 3 | 95% Reliable Map | 12% | 16% | p = 0.33 |
| Segment 3 | Combination Map | 13% | 22% | p = 0.05 |
| Segment 4 | Landuse Map | 30% | [no number visible on the black bar] | p = 0.57 |
| Segment 4 | 95% Reliable Map | 10% | 8% | p = 0.23 |
| Segment 4 | Combination Map | 10% | 17% | p = 0.01 |
| Segment 5 | Landuse Map | 24% | 27% | p = 0.23 |
| Segment 5 | 95% Reliable Map | 12% | 8% | p = 0.19 |
| Segment 5 | Combination Map | 20% | 25% | p = 0.34 |

<a id="p012-b014"></a>

<!-- p012-b014 -->
Figure 15. Average time subjects viewed each map by level of expertise and map type.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Dynamic display of spatial data-reliability 421

<a id="p013-b002"></a>

<!-- p013-b002 -->
[Figure 16: horizontal bar chart, axis 0 to 100. Two bars for each segment, a light one labeled "Novice" and a dark one; the label of the dark one is printed too dark to read. The bars carry no numbers. Printed p values:]

<a id="p013-b003"></a>

<!-- p013-b003 -->
| Segment | p |
| --- | --- |
| Segment 3 | p = 0.13 |
| Segment 4 | no variation |
| Segment 5 | p = 0.83 |

<a id="p013-b004"></a>

<!-- p013-b004 -->
Figure 16. Proportions of novice and expert subjects obtaining correct answers.

<a id="p013-b005"></a>

<!-- p013-b005 -->
produce "flickering". Rate of flashing, the number, size and distribution of flashing objects, and the number and types of information being flashed may all affect user opinion on the helpfulness/offensiveness of flashing objects. The number and size of flashing objects in Monmonier and Gluck's animations tend to use a combination of large objects; the flashing pixels, though greater in number, were relatively small and of one size.

<a id="p013-b006"></a>

<!-- p013-b006 -->
The number and type of information flashed may be the most important difference between Monmonier and Gluck's animations and the dynamic representations used in this study. The "flickering" pixels used here were depicting only one type of information, reliability, which can virtually be translated into good or bad data. By comparison, in Monmonier and Gluck's "voters versus elected officials" movie two types of objects/information were flashing simultaneously, which may have required a more difficult mental correlation of the pieces of information.

<a id="p013-b007"></a>

<!-- p013-b007 -->
Another variation between Monmonier and Gluck's animations and this study which might explain the higher user rating of "flickering" than Monmonier and Gluck's "blinking" is interactivity. In Monmonier and Gluck's initial animations, users have no opportunity to control the rate of speed at which the script operates. By giving the subject the control to turn off or on the flashing information, subjects can adjust how much or little of the flashing they must see. It is possible that being "out-of-control" was the "really offensive" part of Monmonier's animations. Some of their strongest negative reactions were, in fact, to the lack of interaction.

<a id="p013-b008"></a>

<!-- p013-b008 -->
| | Q 1 | Q 6 |
| --- | --- | --- |
| Experts | 4.14 | 4.55 |
| Novices | 4.09 | 4.32 |

<a id="p013-b009"></a>

<!-- p013-b009 -->
[Printed to the right of the column heads: p = 0.69. Printed below the row names: p = 0.58.]

<a id="p013-b010"></a>

<!-- p013-b010 -->
Figure 17. Between and within subject probabilities for responses by novices and experts for questions one and six.

<a id="p013-b011"></a>

<!-- p013-b011 -->
DISCUSSION

<a id="p013-b012"></a>

<!-- p013-b012 -->
It is hoped that the results from this research will be beneficial to future studies involving hypermedia tools for geographic information analysis and decision making, or those directed to interactive cartography more generally. There are a number of factors about the study that could be modified if it were to be repeated. The addition of several more test segments would allow: more opportunity for potential changes in the pattern of map use, testing of more types of decisions (e.g., logic and application of reliability estimates), and realistic scenarios in which more true-to-life decisions could be made. An "exit" interview should be administered, to take advantage of the knowledge and perceptions of subjects from various backgrounds. And the hypermedia document should be programmed to record subject responses directly. The addition of a slider bar, allowing the subject to adjust the rate at which the reliability information flickered would allow them to select a rate of alternation that was comfortable (i.e. "flickering"), stop the flickering completely (i.e. "land use"), or have the reliability information on constantly (i.e., "static"). More precise controls could allow the subject to choose the level of reliability to be displayed, or variation in levels of color saturation to compensate for visual acuity (see Rheingans and Tebbs, 1990).

<a id="p013-b013"></a>

<!-- p013-b013 -->
Extensions of this study should include the depiction of reliability information for other map symbolization types and means of depicting greater specificity of reliability levels. After experiencing accessible reliability information via this study, several experts commented that more detailed information would be useful, suggesting a range of saturation/value levels to represent a range in reliability levels. Future studies of this type should incorporate additional lineage data and provide geographic referencing data (e.g. stream and road networks would provide information on access to a given area) to allow for more informed decisions.

<a id="p013-b014"></a>

<!-- p013-b014 -->
The incorporation of the graphic display of reliability information within GIS applications, should be feasible at this time. Technologically there is no reason why the option to view reliability information for raster format data, as an interactive continuum of display from "no reliability information" through "flickering" to the continuous "static" display, cannot be incorporated into GIS systems. With the implementation of graphically depicted data reliability estimates, accuracy of data

<a id="p013-b015"></a>

<!-- p013-b015 -->
CAGEO 23/4—D

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
422 B. J. Evans

<a id="p014-b002"></a>

<!-- p014-b002 -->
interpretations should increase and better decisions should result.

<a id="p014-b003"></a>

<!-- p014-b003 -->
REFERENCES

<a id="p014-b004"></a>

<!-- p014-b004 -->
Beard, M. K., Buttenfield, B. P., and Clapham, S. B., 1991, Visualization of spatial data quality: Scientific Report for the Specialist Meeting, Santa Barbara, California, NCGIA Technical Paper, 91-26, ACSM-ASPRS Annual Convention, v.6, Auto-Carto, v. 10, p. 423–427.

<a id="p014-b005"></a>

<!-- p014-b005 -->
Beard, K., and Mackaness, W., 1993, Visual access to data quality in geographic information systems: Cartographica, v. 30, no. 2-3, p. 37–44.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Brewer, C., 1994a, Color use guidelines for mapping and visualization, in MacEachren, A. M. and Taylor, D. R. F., eds., Visualization in Modern Cartography: Elsevier, New York, p. 123–147.

<a id="p014-b007"></a>

<!-- p014-b007 -->
Brewer, C., 1994b, Guidelines for use of the perceptual dimensions of color for mapping and visualization: Proc. Intern. Soc. Optical Engineering (SPIE), v. 2171, p. 54–63.

<a id="p014-b008"></a>

<!-- p014-b008 -->
Buttenfield, B., 1993, Representing data quality: Cartographica, v. 30, no. 2-3, p. 1–6.

<a id="p014-b009"></a>

<!-- p014-b009 -->
Buttenfield, B., and Beard, M. K., 1994, Graphical and geographical components of data quality, in Hearnshaw, H. M., and Unwin, D. J., eds., Visualization in Geographical Information Systems: John Wiley & Sons, New York, p. 150–157.

<a id="p014-b010"></a>

<!-- p014-b010 -->
Fisher, P. F., 1993, Visualizing uncertainty in soil maps by animation: Cartographica, v. 30, no. 2-3, p. 20–27.

<a id="p014-b011"></a>

<!-- p014-b011 -->
Gilmartin, P. P., 1986, Maps, mental imagery, and gender in the recall of geographical information: American Cartographer, v. 13, no. 4, p. 335–344.

<a id="p014-b012"></a>

<!-- p014-b012 -->
Gilmartin, P. P., and Patton, J. C., 1984, Comparing the sexes on spatial abilities: map-use skills: Ann. Association of American Geographers, v. 74, no. 4, p. 605–619.

<a id="p014-b013"></a>

<!-- p014-b013 -->
Goodchild, M., Buttenfield, B., and Wood, J., 1994a, Introduction to visualizing data validity, in Hearnshaw, H. M. and Unwin, D. J., eds., Visualization in Geographical Information Systems: John Wiley & Sons, New York, p. 141–149.

<a id="p014-b014"></a>

<!-- p014-b014 -->
Goodchild, M., Chih-Chang, L., and Leung, Y., 1994b, Visualizing fuzzy maps, in Hearnshaw, H. M. and Unwin, D. J., eds., Visualization in Geographical Information Systems: John Wiley & Sons, New York, p. 158–167.

<a id="p014-b015"></a>

<!-- p014-b015 -->
MacEachren, A. M., 1992, Visualizing uncertain information: Cartographic Perspectives, v. 13, p. 10–19.

<a id="p014-b016"></a>

<!-- p014-b016 -->
MacEachren, A. M., 1994, Time as a cartographic variable, in Hearnshaw, H. M. and Unwin, D. J., eds., Visualization in Geographical Information Systems: John Wiley & Sons, New York, p. 115–130.

<a id="p014-b017"></a>

<!-- p014-b017 -->
MacEachren, A. M., Howard, D., Von Wyss, M., Askov, D., and Taormino, T., 1993, Visualizing the health of Chesapeake Bay: an uncertain endeavor: GIS-LIS Proc. v. 1, American Society for Photogrammetry and Remote Sensing/American Congress on Surveying and Mapping, Bethesda, Maryland, p. 449–458.

<a id="p014-b018"></a>

<!-- p014-b018 -->
McGranahan, M., 1993, A cartographic view of spatial data quality: Cartographica, v. 30, no. 2-3, p. 8–19.

<a id="p014-b019"></a>

<!-- p014-b019 -->
McGuinness, C., van Wersch, A., and Stringer, P., 1993, User differences in a GIS environment: a protocol study: Proc. Intern. Cartographic Conference, Cologne, Germany, p. 478–485.

<a id="p014-b020"></a>

<!-- p014-b020 -->
Moellering, H., 1988, The proposed standard for digital cartographic data: American Cartographer, v. 15, no. 1, p. 9–142ed.

<a id="p014-b021"></a>

<!-- p014-b021 -->
Monmonier, M., 1992, Authoring graphic scripts: experiences and principles: Cartography and GIS, v. 19, no. 4, p. 247–260.

<a id="p014-b022"></a>

<!-- p014-b022 -->
Monmonier, M., and Gluck, M., 1994, Focus groups for design improvement in dynamic cartography: Cartography and Geographic Information Systems, v. 21, no. 1, p. 37–47.

<a id="p014-b023"></a>

<!-- p014-b023 -->
NIST (National Institute of Standards and Technology), 1992, Federal Information Processing Standard, Publication 173 (Spatial Data Transfer Standard): U.S. Department of Commerce, Washington, D.C., variously paged.

<a id="p014-b024"></a>

<!-- p014-b024 -->
Potash, L. M., 1977, Design of maps and map-related research: Human Factors, v. 19, no. 2, p. 139–150.

<a id="p014-b025"></a>

<!-- p014-b025 -->
Rheingans, P., and Tebbs, B., 1990, A tool for dynamic explorations of color mappings: Computer Graphics, v. 24, no. 2, p. 145–146.

<a id="p014-b026"></a>

<!-- p014-b026 -->
van der Wel, F. J. M., Hootsman, R. M., and Ormeling, F. J., 1994, Visualization of data quality, in MacEachren, A. M. and Taylor, D. R. F., eds., Visualization in Modern Cartography: Elsevier, New York, p. 313–331.

<a id="p014-b027"></a>

<!-- p014-b027 -->
Wright, J. K., 1942, Map makers are human: American Cartographic Society of New York, reprinted in Cartographica, Monograph 19, 1977, p. 8–25.
