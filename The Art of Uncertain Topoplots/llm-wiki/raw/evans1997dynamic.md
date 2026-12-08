---
id: "evans1997dynamic"
title: "evans1997dynamic"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/evans1997dynamic.pdf"
source_sha256: "194c887771f20f8d02c3a03768bbd0f71a0d5181ef01e8f1fc75aacc0b2e60e6"
extraction_format: 1
---

# evans1997dynamic — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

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
410                                      B. J. Evans

<a id="p002-b002"></a>

<!-- p002-b002 -->
in cartography. When a GIS incorporates infor-         l Is graphically depicted reliability information
                                                          equally useful (in map reading and decision
mation from numerous maps, it also incorporates           making) for novices and experts?

<a id="p002-b003"></a>

<!-- p002-b003 -->
the hidden uncertainty within those maps. The

<a id="p002-b004"></a>

<!-- p002-b004 -->
uncertainty is compounded within the subsequent

<a id="p002-b005"></a>

<!-- p002-b005 -->
GIS product, as data layers are merged.                Defining reliability

<a id="p002-b006"></a>

<!-- p002-b006 -->
To highlight potentially hidden reliability pro-       Data reliability can be defined as the level of con-

<a id="p002-b007"></a>

<!-- p002-b007 -->
blems in GIS, the U.S. Spatial Data Transfer           fidence one has that the data are correct. Numerous

<a id="p002-b008"></a>

<!-- p002-b008 -->
Standard (SDTS) (NIST, 1992), calls for the in-        characteristics of the data together affect the re-
clusion of data quality reports within digital geo-
                                                       liability of the data. The cartographic literature is

<a id="p002-b009"></a>

<!-- p002-b009 -->
graphic databases (Moellering, 1988) when these        replete with discussions about data “error’‘-the

<a id="p002-b010"></a>

<!-- p002-b010 -->
databases are transferred between persons other        difference between the observed or determined value

<a id="p002-b011"></a>

<!-- p002-b011 -->
than the map producer. Whereas quality assess-         and the “true” value-(see Buttenfield, 1993;

<a id="p002-b012"></a>

<!-- p002-b012 -->
ments may be contained with the actual data, the       Buttenfield and Beard, 1994), “quality”-“An

<a id="p002-b013"></a>

<!-- p002-b013 -->
most that is required to be transferred with the data  essential or distinguishing characteristic necessary

<a id="p002-b014"></a>

<!-- p002-b014 -->
is a reference to the quality reports, and how to      for cartographic data to be fit for use” (NIST,

<a id="p002-b015"></a>

<!-- p002-b015 -->
obtain them. Yet in daily use, electronic maps are     1992)-(see NIST, 1992; Buttenfield, 1993),

<a id="p002-b016"></a>

<!-- p002-b016 -->
soon separated from the accompanying verbal or         “accuracy’‘-the       freedom from error, or

<a id="p002-b017"></a>

<!-- p002-b017 -->
statistical quality information (van der Wel,          deviation from a model within acceptable limits

<a id="p002-b018"></a>

<!-- p002-b018 -->
Hootsman, and Ormeling, 1994).                         including positional accuracy, attribute accuracy,

<a id="p002-b019"></a>

<!-- p002-b019 -->
In an attempt to prevent the separation of             and temporal accuracy (also referred to as

<a id="p002-b020"></a>

<!-- p002-b020 -->
mapped data and reliability information (and to        “currency”)-(see Buttenfield, 1993; Moellering,

<a id="p002-b021"></a>

<!-- p002-b021 -->
make that reliability information more useful) the     1988; NIST, 1992; Beard and Mackaness, 1993;

<a id="p002-b022"></a>

<!-- p002-b022 -->
National Center for Geographic Information and         MacEachren and others, 1993), “precision’‘-the

<a id="p002-b023"></a>

<!-- p002-b023 -->
Analysis (NCGIA) issued an initiative, in 1991, on     exactness with which a measurement or classification

<a id="p002-b024"></a>

<!-- p002-b024 -->
is made-(see MacEachren, 1992), “lineage’‘-the

<a id="p002-b025"></a>

<!-- p002-b025 -->
the “Visualization of Data Quality” (Beard,            level of history of the data or metadata-(see

<a id="p002-b026"></a>

<!-- p002-b026 -->
Buttenfield, and Clapham, 1991). This initiative was   NIST, 1992; Buttenfield, 1993; Beard and

<a id="p002-b027"></a>

<!-- p002-b027 -->
an appeal to develop methods for graphically incor-    Mackaness, 1993), “logical consistency”-the

<a id="p002-b028"></a>

<!-- p002-b028 -->
porating reliability information directly into carto-  fidelity of relationships between points, lines, and

<a id="p002-b029"></a>

<!-- p002-b029 -->
graphic materials used in GIS-facilitated decision-    areas-(see NIST, 1992; Beard and Mackaness,

<a id="p002-b030"></a>

<!-- p002-b030 -->
making, as well as to create linkages between          1993; Buttenfield, 1993) “completeness” (see Beard

<a id="p002-b031"></a>

<!-- p002-b031 -->
spatial data quality components and visualization      and Mackaness, 1993; MacEachren, 1992;

<a id="p002-b032"></a>

<!-- p002-b032 -->
methods (Goodchild, Buttenfield, and Wood,             Buttenfield, 1993), “resolution’‘-the fineness of

<a id="p002-b033"></a>

<!-- p002-b033 -->
1994a). Numerous cartographers           and others    detail that can be distinguished-(see NIST, 1992;

<a id="p002-b034"></a>

<!-- p002-b034 -->
responded to the NCGIA concern by suggesting           Buttenfield, 1993), and “uncertainty”-the potential

<a id="p002-b035"></a>

<!-- p002-b035 -->
methods for depicting the reliability of point, line,  variance from the “truth” or the condition of being

<a id="p002-b036"></a>

<!-- p002-b036 -->
and area data (MacEachren, 1992; MacEachren            variable or questionable-(see MacEachren, 1992).

<a id="p002-b037"></a>

<!-- p002-b037 -->
and others, 1993; Beard and Mackaness, 1993;           Each of the aforementioned aspects of data:

<a id="p002-b038"></a>

<!-- p002-b038 -->
McGranahan, 1993; Goodchild, Chih-Chang, and           method of collection, resolution of collection

<a id="p002-b039"></a>

<!-- p002-b039 -->
Leung, 1994b).                                         points, classification, etc., affect the confidence we

<a id="p002-b040"></a>

<!-- p002-b040 -->
A practical issue, however, had yet to be dealt        have in mapped data.

<a id="p002-b041"></a>

<!-- p002-b041 -->
with substantively: would the map user be able,

<a id="p002-b042"></a>

<!-- p002-b042 -->
and/or willing, to apply the graphically depicted re-                         METHODOLOGY

<a id="p002-b043"></a>

<!-- p002-b043 -->
liability information provided? The goal of my            Reliability of cartographic products is particu-
                                                       larly important in disciplines such as resource man-
research was to answer this question, as well as       agement and environmental planning. The
                                                       potentially long-lasting and financially devastating
several specific sub-questions:                        effects of decisions based on land use/land cover
                                                       data, combined with the restrictions on aspects of
Will map users access and comprehend reliability       reliability that can change with raster based satellite
information in graphic form when it is provided?       imagery, make land use/land cover maps derived
Which of four versions of graphically depicted re-     from satellite imagery suitable for a study of map-
liability information will the map user prefer?:       user access and use of graphically depicted re-
“flickering” of the mapped data and a subset of        liability information. A land use/land cover based
highly reliable information, a “static” composite      study is made feasible and timely when we consider
of the mapped data and the high reliability infor-     two additional factors. First, reliability estimates
mation, a map depicting only “95% reliable” in-        can be statistically calculated for raster format data
formation, or an interactive toggling between the      derived from satellite imagery (a common source of
mapped data and highly reliable information.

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
9. J.      “Static” Combination

<a id="p004-b002"></a>

<!-- p004-b002 -->
Map Type

<a id="p004-b003"></a>

<!-- p004-b003 -->
95% Reliable

<a id="p004-b004"></a>

<!-- p004-b004 -->
For segments 2 - 5, half the subjects were provided
                                     with “Static,” while the other half were provided
                                     with a “Flickering” of “Landuse” and “Static.”

<a id="p004-b005"></a>

<!-- p004-b005 -->
Figure I. Matrix shows all maps produced for this study by type and by test segments in which map
                                               was used. Segments are described below.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Dynamic display of spatial data-reliability                                      413

<a id="p005-b002"></a>

<!-- p005-b002 -->
they had not taken cartography or map related                  Combination ‘Qpe               Type of
courses, and were computer literate. Experts are                                             Question
defined as professionals and students experienced in            ‘Flickering” Static”
basing decisions on mapped data. Of the experts,                             I               Gmfidence
all were trained in map interpretation, all but two
of the experts chosen had taken or taught remote               AQuestjon2:    QWstion3
sensing and/or GIS, and all but one, a landscape
architect, had been trained in cartography. In total,           e QueBtion4;      Qumticns   Pqortion
results from 66 subjects were analyzed (see Fig. 2).                          I
                                                               :              I
   The study was divided into six modules, or seg-                 B _~;_;_
ments. Two of the segments provided the subject                               _!T%           1_ -9_**_Ce_
with a single “land use” map. For the remaining
four segments the subjects were provided with the                             , Question4    Pqortion
“land use” map, a “95% reliable” map, and one of
two methods of combining data and reliability in-              Figure 3. Group/combination  type matrix. Subjects m
formation: “flickering” or “static”. During these
four segments, the subject could interactively access          groups A and B each view segments two through five.
any of the maps for any amount of time and in any
order.                                                         However, each group sees alternate combination type for

<a id="p005-b003"></a>

<!-- p005-b003 -->
Subjects were asked to perform decision tasks                              each segment.
that tested for both confidence in land use infor-
mation and ability to judge proportions of the land               During a tutorial the subject, seated at a compu-
use data that were reliable. Meanwhile, subjects               ter terminal, was initially given an explanation of
tested both of the methods of combining data and               what could be expected, and how to access the
reliability information, “flickering” and “static”. As         maps by clicking on interactive “buttons”. The
only one method of combined data and reliability               tutorial also defined and gave examples of the
information could be presented at any one time,                different kinds of maps used in the study. A sample
each group was provided with “flickering” for one              test module gave the subject the opportunity to ac-
confidence question and one proportion question,               climatize to the test environment.
and used the “static” version for the alternative of
each (see Fig. 3).                                             The study

<a id="p005-b004"></a>

<!-- p005-b004 -->
The study procedure                                               In the first and sixth study segments, the subjects
                                                               were asked to rate the reliability of a land use map
   The evaluation of reliability representation                (see Fig. 4). To simulate the current situation in
methods was undertaken in the context of a simu-               most electronic mapping, no direct depiction of re-
lated map use environment. Of the six test seg-                liability was provided for these questions. The goal
ments, segments one and six were concerned with                of the first question was to obtain the subject’s
the map user’s definition of map reliability, seg-             baseline rating of elect.ronically derived, raster for-
ments two and three tested the subjects’ ability to            mat land use/land cover maps. To determine if the
determine confidence levels for mapped data, and               subjects had changed their personal definitions of
segments four and five tested the subjects’ ability to         reliability for computer-generated maps (after hav-
determine proportions of mapped areas which had                ing worked with the reliability depictions provided
highly reliable data. Each segment provided the                in segments two through five), segment six asked
subject with the necessary map(s), legend(s), and              the same question using the same map.
interactive “button(s)” to answer a question related
to the mapped data and reliability information.                   For segments two through five, the goal was not
                                                               solely to determine if subjects could obtain the
                                                               “correct” answer, but equally important to ascer-
                                                               tain whether the subjects would take the opportu-
                                                               nity to view the alternative maps, which maps were
                                                               viewed and for how long (via a hypermedia viewing
                                                               record), and whether there is a correspondence
                                                               between the viewing times and patterns. and the
                                                               answers recorded on the subject’s response forms.

<a id="p005-b005"></a>

<!-- p005-b005 -->
GROUP                                                    ANALYSIS AND RESULTS

<a id="p005-b006"></a>

<!-- p005-b006 -->
A  B                                       Answers for each of the original study questions
                                                               were sought through graphical and statistical analy-
                MALE   17 17                                   sis of the data collected during this study. Data col-
BxF@lXT                                                        lected included the following: responses to twelve
                       5  5                                    test questions (six analytical, six opinion) along
               EEMALE                                          with the record of map access and viewing times
                                                               recorded in the subject viewing records. Figure 5
         MALE          5  6                                    gives a brief summary of the initial results to the
        EEMALE                                                 test questions. (Fig. 4 displays the question asked
NOVICE

<a id="p005-b007"></a>

<!-- p005-b007 -->
6  5

<a id="p005-b008"></a>

<!-- p005-b008 -->
Figure 2. Subject/subgroup breakdown: numbers         signify
                number of subjects in each subgroup.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
414                    B. J. Evans

<a id="p006-b002"></a>

<!-- p006-b002 -->
Landuse Classes

<a id="p006-b003"></a>

<!-- p006-b003 -->
Deciduous
                                                                     Agriculture
                                                                     Built-up Areas
                                                                     Water
                                                                     Disturbed Areas

<a id="p006-b004"></a>

<!-- p006-b004 -->
1 - How reliable is this map?

<a id="p006-b005"></a>

<!-- p006-b005 -->
(Circle the number which corresponds best with your answer, on a continuum between one and seven.)

<a id="p006-b006"></a>

<!-- p006-b006 -->
very reliable                                                                      very unreliable

<a id="p006-b007"></a>

<!-- p006-b007 -->
1              2  4                                                         6      7

<a id="p006-b008"></a>

<!-- p006-b008 -->
Figure 4. Screen seen for questions one and six

<a id="p006-b009"></a>

<!-- p006-b009 -->
for segments one and six and the environment in               mation was compared to time spent viewing the
which it was asked, whereas Figs 6, 7, 8 and 9 dis-           data map. Responses to test questions two, three,
play questions two-five.) Responses by subgroup               four, and five, from the analytical portion of the
were compared to learn if a pattern of variation              study, were examined for indications of comprehen-
could be found between responses of novices and
experts or users of “flickering” and “static”. Prior          Question:, ,,$ts          Significant Difference
to answering the original study questions, it was
statistically determined that subgroups “A” and                                     Nowe vs Expert         Retween;eszrps for
“B” are from the same population.
                                                              e          loo        NO  NO                                    YES
   This study was not designed initially to test gen-                                                      NO Combinamnmap
der variation in map use, however, the opportunity
to collect data by gender was presented and steps             a 18 NO NO                                   NO   NO
were taken to include subjects of both genders hav-
ing similar ranges of expertise. Based on this study,         Question:  All responses within range of
there is no significant variation in responses                    7
between male map users and female map users. The                         l--to-                         7       Once vs Expert
lack of significant variation between male and
female subjects concurs with results from studies by             8
Gilmartin (1986) and Gilmartin and Patton (1984).
Although there may be gender variation in spatial             ii
abilities, in practice this variation does not carry          .p’ 9
over to how maps are used or the results of                   .g
decisions based on maps.                                      O 10

<a id="p006-b010"></a>

<!-- p006-b010 -->
The study questions                                              11

<a id="p006-b011"></a>

<!-- p006-b011 -->
Study 1. Will map users access and comprehend reliability  12
   information in graphic form when it is provided?
                                                              Figure 5. Initial results of analysis of test questions
   Three types of information accrued during the
study were examined to answer this question. The
viewing time for maps containing reliability infor-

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
Dynamic display of spatial data-reliabilit>

<a id="p009-b002"></a>

<!-- p009-b002 -->
Landuse Classes

<a id="p009-b003"></a>

<!-- p009-b003 -->
Unknown         95% Reliable
                                                                       Reliability

<a id="p009-b004"></a>

<!-- p009-b004 -->
Coniferous

<a id="p009-b005"></a>

<!-- p009-b005 -->
Deciduous

<a id="p009-b006"></a>

<!-- p009-b006 -->
Agriculture     I-              L-$ ):“.i

<a id="p009-b007"></a>

<!-- p009-b007 -->
W ater

<a id="p009-b008"></a>

<!-- p009-b008 -->
Built-up Areas

<a id="p009-b009"></a>

<!-- p009-b009 -->
Landuse Map          ; [--Gq
                                                               95% R&k&2

<a id="p009-b010"></a>

<!-- p009-b010 -->
Question Four:

<a id="p009-b011"></a>

<!-- p009-b011 -->
Which of the labeled plots of land contains the greatest proportion of reliably
classed coniferous forest, compared to the tcItal amount of coniferous forest wIthIn

<a id="p009-b012"></a>

<!-- p009-b012 -->
that plot?      A                                      R                            c

<a id="p009-b013"></a>

<!-- p009-b013 -->
Figure 8. Screen seen for question four with “static” map displayed

<a id="p009-b014"></a>

<!-- p009-b014 -->
one to seven). indicating that these methods were      a useful tool, and felt that “95”L1 reliable” was a
more than a little helpful, but not “very” helpful.    better substitute for “static” than was “flickering”.

<a id="p009-b015"></a>

<!-- p009-b015 -->
“95% reliable”                                            As stated earlier. this study was not designed to
                                                       collect data about a// possible methods of interact-
   The “95% reliable” map depicts only those pixels    ing with the data and reliability information. The
classified with 95% reliability. This map appears to   first clue that subjects were exploring the infor-
be disconnected bits of color on a gray background.    mation provided in ways that had not been antici-
The lack of continuity between classed pixels poten-   pated was a comment by one of the subjects, after
tially decreases the map user’s ability to geographi-  his session. He said that he liked “flickering”. But
cally reference a given point on the map. Thus it      when he was provided with “static” instead. he pro-
would be difficult to answer most geographically re-   duced flickering by repeated “toggling” between the
lated questions using only this map.                   “land use” map and the reliability information. A
                                                       significant number of the subjects in this stud!, did
   Subjects seemed to recognize the limited useful-    employ “toggling” between maps in their attcmpta
ness of the “95% reliable” map, viewing it for less    to discover the answers to questions posed.
time than either “flickering” or “static”. Although    Temporally. “toggling” is a relatively “quick” alter-
there was no significant difference in viewing time    nation of two tnaps, each map appearing several
of “95% reliable” between experts and novices,         times within a sequence. Viewing time for indikid-
graphing the variation in viewing times for users of   ual maps in the succession was approximately 3 SW.
“flickering” and “static” produced an interesting      At the extreme, views lasting as long as 7 or X SW
picture (see Fig. 13). There was no difference in      were included as an instance of toggling if a well
viewing time of “95% reliable” between users of        defined alternating pattern occurred.
“flickering” and “static” for segments two and
four, but there was a significant difference for          A total of 51 instances of “toggling” appeared in
segments three and five (p = 0.02, F ratio = 5.922     the subject viewing records (see Fig. 14). The mt)st
and p = 0.05, F ratio = 3.845 respectively).           frequent map pair that subjects toggled between
Remembering that the groups using “flickering”         was the “land use” map and the “95”/;, reliable”
and “static” alternate from “A” to “B”, it appears     map, 41 (80%) of the 51 episodes (29 of the 33 sub-
that members of group “B”, who were provided           jects who attempted “toggling”). Six episodes (each
with “static” prior to using “flickering”, spent con-  episode performed by a different subject) consisted
siderably more time using “95% reliable” when          of the “land use” map and “static”. the CW-
they were not provided with “static” (segments
three and five). Possibly, they found “static” to be

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
418                          9. J. Evans

<a id="p010-b002"></a>

<!-- p010-b002 -->
Landuse Classes

<a id="p010-b003"></a>

<!-- p010-b003 -->
Unknown Reliability 9 5% Reliable
                                                             Coniferous

<a id="p010-b004"></a>

<!-- p010-b004 -->
Deciduous

<a id="p010-b005"></a>

<!-- p010-b005 -->
Agriculture    I          I

<a id="p010-b006"></a>

<!-- p010-b006 -->
Water

<a id="p010-b007"></a>

<!-- p010-b007 -->
Built-upAreas

<a id="p010-b008"></a>

<!-- p010-b008 -->
Question Five:

<a id="p010-b009"></a>

<!-- p010-b009 -->
What ercenta e of the property labeled ‘3” that is classed as
     agricu Yture I3S c assed wtth high reliability?

<a id="p010-b010"></a>

<!-- p010-b010 -->
Lessthan 20% 20 to 40%  41 to 6Oyh 61 to #OyJ, greater than 80%

<a id="p010-b011"></a>

<!-- p010-b011 -->
Figure 9. Screen seen for question five with “static” map displayed

<a id="p010-b012"></a>

<!-- p010-b012 -->
ponents of “flickering”. And four of the episodes of         tise: viewing times of the different maps for seg-
“toggling” were viewings of “95% reliable” and               ments two through five; accuracy of subject
“static” (again, each of these episodes was per-             responses; comparison of before and after reliability
formed by a different subject). Interestingly, both          ratings from questions one and six; and subject
maps in the last version of “toggling” contained re-         opinions about the graphic depiction of reliability
liability information.                                       information.

<a id="p010-b013"></a>

<!-- p010-b013 -->
Toggling, although not attempted by all subjects          Viewing times ,for novices versus eqerts
was attempted by half of them and at least one sub-
ject from every subgroup. It is not clear if                 The viewing record was analyzed for temporal
“toggling” is helpful, but an absence OC repeated
uses of “toggling” by individual subjects suggests           variation in map use by novices and experts. The
that they did not determine it to be an extremely
useful tool, or that it did not occur to them to try         general temporal pattern of map use can be seen
“toggling” more often. The higher accuracy rate.
for “togglers” versus “non togglers”, could result if        in Figure 15. Experts tended to spend more time
“toggling” reflects greater inquisitiveness which, in
turn, reflects greater intelligence, a hypothesis which      looking at the maps than novices, except for the
I am not prepared to test. Or, subjects who had
developed greater “eye/mouse” coordination could             “95% reliable” map in segments four and five.
possibly obtain higher accuracy rates via
“toggling”.                                                  ANOVAs indicate significant variation in the

<a id="p010-b014"></a>

<!-- p010-b014 -->
Study 3. Is graphically depicted reliability information  amount of time experts and novices spent viewing
   equally useful (in map reading and decision making) for
   novices as well as experts?                               the combination maps for segments three and four

<a id="p010-b015"></a>

<!-- p010-b015 -->
Novice and expert subjects were acquired for this         (p = 0.05, F ratio = 4.020 and p = 0.01. F
study to determine whether knowledge level and/or
experience influenced the way subjects interact with         ratio = 6.412 respectively) and for the total time
graphically depicted data reliability. Equal numbers
of novices and experts were not included. Analysis           spent viewing maps for segment three (p = 0.02, F
of the following factors were used to determine if
there is variation between the two levels of exper-          ratio = 5.989); (expert mean = 74.89 set; novice

<a id="p010-b016"></a>

<!-- p010-b016 -->
mean = 53.73 set). A significant          difference

<a id="p010-b017"></a>

<!-- p010-b017 -->
(p = 0.04, Fratio = 4.288) between experts and

<a id="p010-b018"></a>

<!-- p010-b018 -->
novices was also found in the total amount of time

<a id="p010-b019"></a>

<!-- p010-b019 -->
spent viewing all maps).

<a id="p010-b020"></a>

<!-- p010-b020 -->
In general, novices and experts seem to use the

<a id="p010-b021"></a>

<!-- p010-b021 -->
three map forms for the same proportions of time.

<a id="p010-b022"></a>

<!-- p010-b022 -->
but experts tended to spend more time viewing the

<a id="p010-b023"></a>

<!-- p010-b023 -->
maps before making a decision.

<a id="p010-b024"></a>

<!-- p010-b024 -->
Accuracy

<a id="p010-b025"></a>

<!-- p010-b025 -->
Both novices and experts performed well on ques-
                                                             tions three and four. Although it may seem surpris-

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Dynamic display of spatial data-reliability                               419

<a id="p011-b002"></a>

<!-- p011-b002 -->
Landuse Map 95%Reliable Map Combination Map              Segment 3
        p-o.00                                             p=o.36
                            p=O.OO      p=o.oo
                                                         Segment 4
                      N                 TZZe
                                        in seconds       no variation
p=o.cO 1
                                             76.21       Segment 5
      CJ?                                                  p = 0.81

<a id="p011-b003"></a>

<!-- p011-b003 -->
p=o.oo                                                                       0   20 40 60 80                  loo
p=o.oo                                                                                                         correct
                                                         Figure  12. Proportion of subjects obtaining
                                                                  answers using “dickering” or “static.“.

<a id="p011-b004"></a>

<!-- p011-b004 -->
p=o.oo                                               land use/land cover map, similar to those used
                                                         throughout the study. Variation in ratings between
           1I I I I I 1                                  novices and experts for questions one and six were
                                                         not significant (p = 0.69, F ratio = 0.165). Within-
                  0 10 20 30 40 50 60                    subjects variation was similarly insignificant
               Percent of total map viewing time         (p = 0.58, F ratio = 0.315) (see Fig. 17).

<a id="p011-b005"></a>

<!-- p011-b005 -->
Figure 10. Proportion of time each map was viewed.       The lack of significant variation between subject
                                                         groups having considerably different levels of exper-
ing that novices performed better on question three,     tise and experience is surprising, as many of the
the difference was not significant. One expert, and      novices had never encountered maps of this type
potentially others, wanted more information (e.g.        before. Possibly the “high tech” experiences, of the
proximity of roads). Apparently knowledge of real-       generation from which the majority of this group
world complexity made the question more difficult        are derived, cause them to judge computer-gener-
than it was intended to be. Results of ANOVAs            ated maps and animations as less reliable than
performed on the data show no significant variation      expected. It is also possible that these results were
in responses, by novices and experts, for questions      biased by information about the concept of re-
three (p = 0.13, F ratio = 2.327) and five               liability, that subjects received during the tutorial
(p = 0.83, F ratio = 0.046). and question four had       presented at the start of the test session. If this ex-
no variation to measure (see Fig. 16).                   periment were to be repeated, question one would
                                                         be asked prior to any discussion of reliability.

<a id="p011-b006"></a>

<!-- p011-b006 -->
Reliability rating                                       Opinions

<a id="p011-b007"></a>

<!-- p011-b007 -->
Questions one and six ask the subject to rate the        The remaining six questions on the subject re-
reliability of a computer-generated raster-format        sponse form concern the subjects’ opinions about

<a id="p011-b008"></a>

<!-- p011-b008 -->
p = 0.00 Segments

<a id="p011-b009"></a>

<!-- p011-b009 -->
p=o.m 2

<a id="p011-b010"></a>

<!-- p011-b010 -->
p = 0.02 3

<a id="p011-b011"></a>

<!-- p011-b011 -->
p = 0.99 4

<a id="p011-b012"></a>

<!-- p011-b012 -->
p=o.os 5

<a id="p011-b013"></a>

<!-- p011-b013 -->
0          20          30               Overall 0       4         12                 16
                                                                  p = 0.09                                    for users of
                                                                                    SeLds

<a id="p011-b014"></a>

<!-- p011-b014 -->
Figure  1 I. Average time subjects viewed “combination”  Figure 13. Viewing times for “95% reliable”
                                                                                  “flickering” and “static”.
            maps using “flickering” and “static”.

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
420                                                     B. J. Evans

<a id="p012-b002"></a>

<!-- p012-b002 -->
40 17 20 24 17 0 1 40 53 Scbm-t                        maps. If the increased time that experts spent look-
                                                               ing at the maps did not increase the accuracy of
        20 0 0 18 17 0 20 18 Segment                           their response, then just what were they doing? A
                                                               comment by one of the experts may hold the
        0 0 0 24 17 20 20 6 Sqv-t                              answer. This subject, who has been working with
                                                               GIS and related software for a number of years
        40 17 0 12 331 20 20 35 seg=*t                         found the experiment “so interesting” that she
        I  I  I           t  I         I  I  I                 spent some extra time “just looking around”.

<a id="p012-b003"></a>

<!-- p012-b003 -->
40 33 20 47 50 17 60 76 &z                                                  BROADER IMPLICATIONS

<a id="p012-b004"></a>

<!-- p012-b004 -->
Figure  14. Proportion       of subjects     who employed      Was ‘fflickering” really o~ensive?

<a id="p012-b005"></a>

<!-- p012-b005 -->
“toggling”.                             Monmonier and Gluck (1994) reported that
                                                               members of a focus group found the flashing
the benefits of graphically depicted reliability infor-        objects in one of their animations (a technique they
mation. Both subgroups changed their opinion                   used to highlight subsets of states on a U.S. map)
about the definition of reliability from segment one           to be “really offensive”. I too had a few subjects
to segment six, becoming a bit more conservative in            comment that they found “flickering” to be annoy-
their judgement. And, both subgroups rated both                ing. However, the aggregate “helpfulness” rating
“flickering” and “static” as being helpful. No                 seems to indicate that the majority of subjects did
significant differences in responses was determined            not share this opinion. Another possibility is that
between novices and experts for any of the opinion             subjects found “flickering” to be helpful yet, at the
questions.                                                     same time, annoying.

<a id="p012-b006"></a>

<!-- p012-b006 -->
Summary                                                           There may be some critical differences between
                                                               Monmonier and Gluck’s “flashing objects” (using a
   Differences in responses between the novices and            technique that they labeled “blinking”) and my
experts tested were not significant, except for the            “flickering” that lead subjects to react much less
variation in amount of time spent looking at the               negatively to “flickering”. Their use of high color
                                                               hue contrast may be more objectionable than keep-
                                                               ing the hue constant while changing saturation and,
                                                               to a small degree. value, the method used here to

<a id="p012-b007"></a>

<!-- p012-b007 -->
Segment 2:                                                         Segment 3: Novice    Expert
                                                                     LO_

<a id="p012-b008"></a>

<!-- p012-b008 -->
13% 15%            20% 24%

<a id="p012-b009"></a>

<!-- p012-b009 -->
4

<a id="p012-b010"></a>

<!-- p012-b010 -->
Landuse Map       95% Reliable Map Combination Map        L.an~~~$ap                           _______~~
                p = 0.12                        p10.46                           95% I$$abF Map Coml$~$n Map

<a id="p012-b011"></a>

<!-- p012-b011 -->
p = 0.43

<a id="p012-b012"></a>

<!-- p012-b012 -->
a - Segment 4:                                               Segment 5:

<a id="p012-b013"></a>

<!-- p012-b013 -->
Figure 15. Average time subjects viewed each map by level of expertise and map type

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Dynamic display of spatial data-reliability                                      421

<a id="p013-b002"></a>

<!-- p013-b002 -->
ing they must see. It is          that being

<a id="p013-b003"></a>

<!-- p013-b003 -->
was the “really offensive” part of

<a id="p013-b004"></a>

<!-- p013-b004 -->
Segment 3 F-------?                                       Monmonier’s animations. Some of their strongest

<a id="p013-b005"></a>

<!-- p013-b005 -->
p = 0.13                                               negative           were, in fact, to the lack of inter-

<a id="p013-b006"></a>

<!-- p013-b006 -->
Segment 4 i                                               action.

<a id="p013-b007"></a>

<!-- p013-b007 -->
no variation

<a id="p013-b008"></a>

<!-- p013-b008 -->
DISCUSSION

<a id="p013-b009"></a>

<!-- p013-b009 -->
It is hoped that the results from this            will

<a id="p013-b010"></a>

<!-- p013-b010 -->
be beneficial to future studies involving

<a id="p013-b011"></a>

<!-- p013-b011 -->
0  20 40 60          80 loo                                                      analysis and
                                                 expert subjects
Figure  16. Proportions        of novice and                                 making. or those                to interactive
                    obtaining  correct answers.
                                                                  cartography more generally. There are a number of

<a id="p013-b012"></a>

<!-- p013-b012 -->
factors about the study that could be             if it

<a id="p013-b013"></a>

<!-- p013-b013 -->
were to be repeated.         addition of several more

<a id="p013-b014"></a>

<!-- p013-b014 -->
test              would allow: more opportunity

<a id="p013-b015"></a>

<!-- p013-b015 -->
produce “flickering”. Rate of flashing, the number,               potential changes in the pattern of map use, testing

<a id="p013-b016"></a>

<!-- p013-b016 -->
size and distribution of flashing objects, and the                of more types of decisions

<a id="p013-b017"></a>

<!-- p013-b017 -->
number and types of information being flashed may                                                            realistic scen-

<a id="p013-b018"></a>

<!-- p013-b018 -->
all affect user opinion on the helpfulness/offensive-             arios in which more true-to-life decisions could be

<a id="p013-b019"></a>

<!-- p013-b019 -->
ness of flashing objects. The number and size of                  made. An “exit” interview

<a id="p013-b020"></a>

<!-- p013-b020 -->
flashing objects in Monmonier and Cluck’s anima-                             advantage of the knowledge

<a id="p013-b021"></a>

<!-- p013-b021 -->
tions tend to use a combination of large objects; the                        subjects from various backgrounds.

<a id="p013-b022"></a>

<!-- p013-b022 -->
flashing pixels, though greater in number, were rela-                               document should be programmed

<a id="p013-b023"></a>

<!-- p013-b023 -->
tively small and of one size.                                     to record subject responses directly. The              of

<a id="p013-b024"></a>

<!-- p013-b024 -->
The number and type of information flashed may                    a slider bar,                the subject to adjust the rate

<a id="p013-b025"></a>

<!-- p013-b025 -->
be the most important              difference between             at which the reliability information flickered would

<a id="p013-b026"></a>

<!-- p013-b026 -->
Monmonier and Gluck’s animations and the                          allow them to select a rate of alternation

<a id="p013-b027"></a>

<!-- p013-b027 -->
dynamic representations used in this study. The

<a id="p013-b028"></a>

<!-- p013-b028 -->
“flickering” pixels used here were depicting only

<a id="p013-b029"></a>

<!-- p013-b029 -->
one type of information, reliability, which can vir-

<a id="p013-b030"></a>

<!-- p013-b030 -->
tually be translated into good or had data. By com-                     controls could allow   the subject to choose the
                                                                  level of reliability                             variation in
parison, in Monmonier and Gluck’s “voters versus                  levels of color saturation
                                                                  acuity (see Rheingans        to compensate for visual
elected officials” movie two types of objects/infor-

<a id="p013-b031"></a>

<!-- p013-b031 -->
mation were flashing simultaneously, which may

<a id="p013-b032"></a>

<!-- p013-b032 -->
have required a more difficult mental correlation of

<a id="p013-b033"></a>

<!-- p013-b033 -->
the pieces of information.                                        lization types and means of depicting

<a id="p013-b034"></a>

<!-- p013-b034 -->
Another variation between Monmonier and

<a id="p013-b035"></a>

<!-- p013-b035 -->
Gluck’s animations and this study which might

<a id="p013-b036"></a>

<!-- p013-b036 -->
explain the higher user rating of “flickering” than                                 commented that more            infor-

<a id="p013-b037"></a>

<!-- p013-b037 -->
Monmonier and Gluck’s “blinking” is interactivity.                mation would be useful, suggesting a range of

<a id="p013-b038"></a>

<!-- p013-b038 -->
In Monmonier and Gluck’s initial animations, users                saturation/value             represent a range in re-

<a id="p013-b039"></a>

<!-- p013-b039 -->
have no opportunity to control the rate of speed at               liability

<a id="p013-b040"></a>

<!-- p013-b040 -->
which the script operates. By giving the subject the              corporate additional lineage data and provide

<a id="p013-b041"></a>

<!-- p013-b041 -->
control to turn off or on the flashing information,               geographic referencing

<a id="p013-b042"></a>

<!-- p013-b042 -->
subjects can adjust how much or little of the flash-              networks would provide information

<a id="p013-b043"></a>

<!-- p013-b043 -->
informed decisions.

<a id="p013-b044"></a>

<!-- p013-b044 -->
The incorporation

<a id="p013-b045"></a>

<!-- p013-b045 -->
Ql  Q 6 p=O.69                     liability information

<a id="p013-b046"></a>

<!-- p013-b046 -->
feasible at this time. Technologically

<a id="p013-b047"></a>

<!-- p013-b047 -->
Experts

<a id="p013-b048"></a>

<!-- p013-b048 -->
continuum of display from “no reliability

<a id="p013-b049"></a>

<!-- p013-b049 -->
“static”          cannot be incorporated
                                                                  systems.
                                                                  depicted   With the implementation

<a id="p013-b050"></a>

<!-- p013-b050 -->
questions one and six.                    data reliability            accuracy  of data

<a id="p013-b051"></a>

<!-- p013-b051 -->
CAGE0 23 4-D

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
422              B. J. Evans

<a id="p014-b002"></a>

<!-- p014-b002 -->
interpretations  should increase and better decisions             Information Systems: John Wiley & Sons, New York,
should result.                                                    p. 158-167.
                                                              MacEachren. A. M.. 1992. Visualizine uncertain infor-
                            REFERENCES                            mation: Cartographic Perspectives, VT13, p. 10-19.
                                                              MacEachren, A. M., 1994, Time as a cartographic vari-
Beard, M. K., Buttenfield, B. P., and Clapham, S. B.,             able, in Hearnshaw, H. M. and Unwin, D. J., eds.,
    1991, Visualization of spatial data quality: Scientific       Visualization in Geographical Information Systems:
    Report for the Specialist Meeting, Santa Barbara,             John Wiley & Sons, New-York, p. 115-130. _
    California, NCGIA Technical Paper, 91-26, ACSM-           MacEachren, A. M., Howard, D., Von Wyss, M., Askov,
    ASPRS Annual Convention, v.6, Auto-Carto, v. 10,              D., and Taormino, T., 1993, Visualizing the health of
    p. 423-427.                                                   Chesapeake Bay: an uncertain endeavor: GIS-LIS
                                                                  Proc. v. 1, American Society for Photogrammetry and
Beard, K., and Mackaness, W., 1993, Visual access to              Remote Sensing/American Congress on Surveying and
    data quality in geographic information systems:               Mapping, Bethesda, Maryland, p. 449-458.
    Cartographica, v. 30, no. 2-3, p. 37-44.                  McGranahan, M., 1993, A cartographic view of spatial
                                                                  data quality: Cartographica, v. 30, no. 2-3, p. 8-19.
Brewer, C., 1994a, Color use guidelines for mapping and       McGuinness, C., van Wersch, A., and Stringer, P., 1993,
    visualization, in MacEachren, A. M. and Taylor, D. R.         User differences in a GIS environment: a protocol
    F., eds., Visualization in Modern Cartography:                study: Proc. Intern. Cartographic Conference,
    Elsevier, New York, p. 123-147.                               Cologne, Germany, p. 4788485.
                                                              Moellering, H., 1988, The proposed standard for digital
Brewer, C., 1994b, Guidelines for use of the perceptual           cartographic data: American Cartographer, v. 15,
    dimensions of color for mapping and visualization:            no. 1, p. 9-142ed.
    Proc. Intern. Sot. Optical Engineering (SPIE), v. 2171,   Monmonier, M., 1992, Authoring graphic scripts: experi-
    p. 5463.                                                      ences and principles: Cartography and GIS, v. 19,
                                                                  no. 4, p. 247-260.
Buttenfield, B., 1993, Representing data quality:             Monmonier, M., and Gluck, M., 1994, Focus groups for
    Cartographica, v. 30, no. 2-3, p. l-6.                        design improvement in dynamic cartography:
                                                                  Cartography and Geographic Information Systems,
Buttenfield, B., and Beard, M. K., 1994, Graphical and            v. 21, no. 1, p. 3747.
    geographical components of data quality, in               NIST (National Institute of Standards and Technology),
    Hearnshaw, H. M., and Unwin, D. J., eds.,                      1992, Federal Information Processing Standard,
    Visualization in Geographical Information Systems:            Publication 173 (Spatial Data Transfer Standard): U.S.
    John Wiley & Sons, New York, p. 150-157.                      Department of Commerce, Washington, D.C., var-
                                                                  iously paged.
Fisher, P. F., 1993, Visualizing uncertainty in soil maps by  Potash, L. M., 1977, Design of maps and map-related
    animation: Cartographica, v. 30, no. 2-3, p. 20-27.           research: Human Factors, v. 19, no. 2, p. 139-150.
                                                              Rheingans, P., and Tebbs, B., 1990, A tool for dynamic
Gilmartin, P. P., 1986, Maps, mental imagery, and gender          explorations of color mappings: Computer Graphics,
    in the recall of geographical information: American           v. 24, no. 2, p. 145-146.
    Cartographer, v. 13, no. 4, p. 3355344.                   van der Wel, F. J. M., Hootsman, R. M., and Ormeling,
                                                                  F. J., 1994, Visualization of data quality, in
Gilmartin, P. P., and Patton, J. C., 1984, Comparing the          MacEachren, A. M. and Taylor, D. R. F., eds.,
    sexes on spatial abilities: map-use skills: Ann.              Visualization in Modern Cartography: Elsevier, New
    Association of American Geographers, v. 74, no. 4,            York, p. 313-331.
    p. 605-619.                                               Wright, J. K., 1942, Map makers are human: American
                                                                  Cartographic Society of New York, reprinted in
Goodchild, M., Buttenfield, B., and Wood, J., 1994a,              Cartographica, Monograph 19, 1977, p. 8-25.
    Introduction to visualizing data validity, in
    Hearnshaw, H. M. and Unwin, D. J., eds.,
    Visualization in Geographical Information Systems:
    John Wiley & Sons, New York, p. 141-149.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Goodchild, M., Chih-Chang, L., and Leung, Y., 1994b,
    Visualizing fuzzy maps, in Hearnshaw, H. M. and
    Unwin, D. J., eds.. Visualization in Geographical
