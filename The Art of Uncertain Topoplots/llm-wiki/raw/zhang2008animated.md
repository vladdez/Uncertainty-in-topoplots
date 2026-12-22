---
id: "zhang2008animated"
title: "zhang2008animated"
source_file: "The Art of Uncertain Topoplots/papers/candidates/2d-review/excluded/zhang2008animated.pdf"
source_sha256: "3e3657f02ea144bb29a7e50f340c5528c969099be167c6f2697a8fa3a66b1335"
extraction_format: 1
---

# zhang2008animated — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
ANIMATED REPRESENTATION OF UNCERTAINTY AND FUZZINESS IN DUTCH
                                     SPATIAL PLANNING MAPS

<a id="p001-b002"></a>

<!-- p001-b002 -->
Qiuju Zhang a, b, *, Connie A. Blok b, Xinming Tang a

<a id="p001-b003"></a>

<!-- p001-b003 -->
a Chinese Academy of Surveying and Mapping, Beijing 100039, China - (zhangqj, tang)@casm.ac.cn
 b International Institute for Geo-Information Science and Earth Observation (ITC), Geo-Information Processing

<a id="p001-b004"></a>

<!-- p001-b004 -->
Department, P.O.Box 6, 7500 AA Enschede, the Netherlands – blok@itc.nl

<a id="p001-b005"></a>

<!-- p001-b005 -->
KEY WORDS: Animation, Uncertainty, Fuzziness, Graphic variables, Dynamic visualization variables, Spatial planning, Usability
                        evaluation

<a id="p001-b006"></a>

<!-- p001-b006 -->
ABSTRACT:

<a id="p001-b007"></a>

<!-- p001-b007 -->
This paper concentrates on developing methods to effectively visualize uncertainty and fuzziness in animated representations by
various combinations of graphic and dynamic visualization variables, and selecting or developing a method by which the usability of
uncertainty and fuzziness displays in spatial planning maps can be evaluated. As a case study, provincial level spatial planning data
of Noord-Brabant, the Netherlands were used. A conceptual framework for animated representation of uncertainty and fuzziness in
Dutch spatial planning maps was proposed. Subsequently, the animated representations were designed and implemented in a
prototype. For the usability study, the prototype was evaluated in a focus group session and a task and questionnaire session. The
results show that animated representations can be recommended to make spatial planners better aware of uncertainty and fuzziness in
Dutch spatial planning maps than by using current visualizations.

<a id="p001-b008"></a>

<!-- p001-b008 -->
1. INTRODUCTION                             phase at lower than national levels, particularly at municipal
                                                                    level. One problem is that planners are not able to correctly
Spatial planning is a matter of policy by which the government      judge how some planning objects that are continuous in reality
gives conscious direction to spatial development and it also        influence options for possible future types of space (or land) use.
guides the process. Spatial planning in the Netherlands takes       This happens because these continuous features are
place within the administrative organization at three hierarchy     conventionally represented by crisp boundaries on the map. For
levels i.e., national, provincial and municipal levels. The         example, noise in reality consecutively decreases away from the
national level provides the global plan of the Netherlands.         noise source. The wind and other natural factors influence how
Detailed planning is done at municipal level where zoning plans     the noise spreads around the source. But noise in spatial
are produced. The Dutch Ministry of Housing, Spatial Planning       planning maps is usually expressed by a solid and crisp noise
and the Environment promotes the digitizing of spatial plans        contour around a noise source at one noise level only. Therefore,
into geographic datasets (DURP initiative). It aims at digital,     the planners are not able to understand their real impact. The
exchangeable and comparable spatial plans (Vullings et al.,         second problem is created by cartographic symbols that
2007). Therefore, there is a transition going on in which plans     incompletely define planning objects in spatial planning maps.
at all planning levels will be digitally stored and made available  The location, boundaries, orientation, size and/or shape of these
for users. Many municipalities and provinces have already           objects are not well defined, and can therefore not be judged
achieved digital plans for new spatial plans. The initial idea is   exactly. A typical example is a zone or arrow symbol to
that when plans are digitized and exchangeable, comparison of       indicate roughly how an ecological transition zone should be
them will not be a problem. However, the first experiences          extended, but its exact location, shape, size and sometimes
show that not all planning objects are comparable because some      direction are uncertain. Therefore, some spatial planning
of them are uncertain or fuzzy. Uncertainty and fuzziness limits    decisions which are made by spatial planners are based on
the preparation and use of digital spatial plans if they are not    uncertain information. The presence of the problems above
dealt with in a right way. To overcome these limitations, the       imposes research challenges on visualization of uncertainty and
GeO3 project “Omgaan met onzekere planobjecten bij                  fuzziness in spatial planning maps. By providing information
monitoring en analyse van ruimtelijk beleid” (dealing with          about data uncertainty and fuzziness in an explicit visual way,
uncertain planning objects to facilitate monitoring and analysis    spatial planners will be better aware and informed about the
of spatial policy) has been initiated in 2005. The objective of     uncertainty and fuzziness, and are then able to better evaluate
GeO3 project is to study various properties of uncertainty in       which options are available for future space use.
spatial planning objects, to define them and to suggest solutions
to deal with them. The GeO3 project has already delivered a         The basic method of visually representing uncertainty and
framework for dealing with the uncertainty in spatial planning      fuzziness is based on the direct application of Bertin’s (1983)
(Vullings et al., 2007). Improved visualization is one of the       graphic variables and their extensions (e.g. MacEachren, 1992).
solutions that is suggested to deal with the uncertainty and        The original set of graphic variables includes location, size,
fuzziness.                                                          (colour) value, grain (texture), colour (hue), orientation and
                                                                    shape. Still, other variables have been suggested as an addition
The problems of uncertainty and fuzziness which the improved        to the original variables of Bertin, for example: colour
visualization can deal with occur mostly in the plan preparation    saturation, crispness, transparency, resolution (MacEachren,

<a id="p001-b009"></a>

<!-- p001-b009 -->
* Corresponding author. Qiuju Zhang, zhangqj@casm.ac.cn.
                                                                              1043

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences. Vol. XXXVII. Part B2. Beijing 2008

<a id="p002-b002"></a>

<!-- p002-b002 -->
1992). Another way to improve the effectiveness of uncertainty      application of blurring was provided by Pang et al. (1997) in
and fuzziness representation is by applying dynamic                 which motion blurring was used in animation to indicate the
visualization variables. Six of these variables have been           range of motion paths. Blurring is recognized as an effective
originally elaborated by Dibiase et al. (1992) and MacEachren       method for signify uncertainty, because viewers intuitively
(1994), Blok (2005) concluded that two of them (rate of change      associate such visual representations with data uncertainty
and synchronization) can better be seen as effects (e.g. of         (Brown, 2004; Griethe & Schumann, 2006). Therefore blurring
interactions with other dynamic variables) and four dynamic         is often applied in current researches (e.g. Pang et al., 1997;
visualization variables are display date (or moment of display),    Botchen et al., 2005). The above four methods employ different
duration, sequence (or order) and frequency. In cartographic        visual variables i.e. crispness, resolution and transparency to
animation data are represented by graphic variables in the          signify uncertainty. All of them indicate immediate and
spatial dimensions of the maps. In addition, dynamic                intuitive contrast between certain and uncertain information
visualization variables are applied in the temporal dimensions      with the variation in these visual variables. Although these
(display time) of a running animation. The combination of           methods can not provide precise values of uncertainty, the user
graphic and dynamic visualization variables can provide some        can distinguish different levels of uncertainty. They are suitable
animated cartographic symbols, e.g. moving or blinking              to consider as alternative methods in this research to depict
symbols, which will be used to represent uncertainty and            uncertainty and fuzziness in spatial planning maps.
fuzziness in this paper.
                                                                    To represent uncertainty in an animated way, methods like
Visualization of geographic information uncertainty and             blinking and other animation techniques are developed. Several
fuzziness has been a subject of increasing attention from           authors have explored the potential of animation to represent
researchers since the beginning of 1990s. Applying appropriate      aspects of uncertainty. A typical example of animation is the
visualization techniques could provide more understandable          blinking effect which is created by employing frequency or
(spatial and temporal) information of fuzziness and data            duration of the display time of map features, usually
uncertainty (van der Wel et al., 1994). A number of visual          proportional to their fuzziness or uncertainty. Frequently
methods have been suggested and used for the visualization of       blinking objects on the screen can be used to indicate high
uncertainty and fuzziness. Some methods start with Bertin’s         uncertainty values while more stable displayed information
graphic variables. MacEachren (1992) considered colour              represent less uncertainty values (Fisher, 1994). Fisher (1993)
saturation as “the most logic one to use for depicting              illustrates a complex blinking effect by giving an example of
uncertainty”. He proposed to use saturated hues for map             soil grid cells which change their colour according to the
elements with a high level of certainty, while correspondingly      proportion of being assigned to one of the existing soil classes.
less saturated colours for less certain information, while Brown    While Fisher’s methods focused on direct representation of
& van Elzakker (1993) also argued that colour saturation is         uncertainty using frequency, others have emphasized
important, in addition to attribute information in a bivariate map  indirection representation of uncertainty through animated
(containing data and its uncertainty) . They also discussed the     sequences of realizations. MacEachren (1992) used sequential
practical limitations of the use of saturation to signify           alternating presentation as a method for presenting uncertainty.
uncertainty, such as low saturated colours may be difficult to      Ehlschlaeger et al. (1997) focused on animated visualization of
distinguish from each other. Van der Wel et al. (1994) used a       the impacts of elevation certainty. The focus is on optimal path
continuous scale of grey tones (i.e. colour value) to visualizing   calculations based on an array of 250 possible DEM
fuzzy class boundaries on a map. The result creates a perception    configurations. This animation presents sequences of complete
of focused and less focused areas which can correspondingly be      realizations rather than animated sequences of one category at a
understood as certain and less certain areas. Davis and Keller      time. Bastin et al. (2002) proposed a sequences animation to
(1997) concluded that the best way to statically represent          depict fuzziness of categorical data classification. While the
uncertain information is using colour hue, colour value, and        representation of uncertainty using animated cartographic
texture. Jiang et al. (1995) proposed a modified HLS (hue,          symbols has received some attention, Shepard (1994) proposed
lightness, saturation) colour system to display nominal             a range of animated symbols that exhibit ‘time-varying
categories by hue, data values by saturation and uncertainty by     symbolism behavior’ (i.e. animated cartographic symbol
lightness variations, and it was applied in fuzzy overlay           behavior). Symbol behaviors include blinking or
operations for visualizing fuzziness. Hengl (2003) presented a      motion/positional change, to visualize geographic data.
similar method using hue, saturation and intensity (lightness)      Although he did not apply the time-varying symbolism
colour models to represent uncertainty associated with spatial      behavior in the uncertainty or fuzziness domain, his framework
prediction of continuous and discrete variables in soil and         seems potentially useful. Animated cartographic symbols were
landform mapping. Among the above researches, the three             applied and evaluated in this research as well. In addition to
dimensions of colour (i.e. hue, value and saturation) play an       graphic and dynamic visualization variables, interaction can be
important role in representing uncertainty. Some approaches to      applied. A known example is the “clickable map” where
visualizing information uncertainty are centered on the use of      uncertainty can be represented by mouse interaction such as
extensions of graphic variables. MacEachren (1992) addressed        clicking (van der Wel et al., 1998). Howard and MacEachren
the potential of three other graphic variables to depict            (1996) proposed uncertainty representation by means of users
uncertainty: crispness; resolution and transparency, where more     interaction. More recently, Lucieer et al. (2004) utilized
transparent means lower level of uncertainty. In contrast with      interactivity to develop an exploratory visualization
transparency, Drecki (1999; 2002) proposed an opacity method        environment to enable the analysis of classification of remotely
because he argued that it was more logic to consider opaque         sensed imagery and related uncertainty. The techniques
objects as the certain one. Therefore, in his opacity method, the   presented above provided an overview of the visualization of
highly transparent objects indicate uncertainty while less          uncertainty or fuzziness. The decision on which of these
transparent objects are considered as certain ones. Blurring is     techniques to choose strongly depends on the intended goal.
the “removal of spatial high frequency details from
information” (Russ, 1999; Brown, 2004). An example of

<a id="p002-b003"></a>

<!-- p002-b003 -->
1044

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences. Vol. XXXVII. Part B2. Beijing 2008

<a id="p003-b002"></a>

<!-- p003-b002 -->
The remaining part of the paper is organized in six Sections as    Figure 1. A taxonomy of uncertainty and fuzziness in Dutch
below: Section 2 defines the concept of uncertainty and                         spatial planning maps in the context of this paper
fuzziness in Dutch spatial planning maps; how uncertainty and
fuzziness aspects can be visually represented is described in                     3. CONCEPTUAL FRAMEWORK
Section 3, animated cartographic symbols in relation to
uncertainty and fuzziness aspects of the planning objects are      3.1 Animated cartographic symbols
addressed in Section 3.1. Section 3.2 attempts to establish a
conceptual framework for the use of animated cartographic          In static maps, cartographic symbol appearance is controlled by
symbols to represent uncertainty and fuzziness aspects in spatial  the use of graphic variables. In animated maps, the graphic
planning maps. Section 4 analyses the evaluation and results.      variables may be made to vary in display time by means of
First, Section 4.1 highlights the case study data used in this     using dynamic visualization variables to reflect attributes of the
research. Section 4.2 describes the initial prototype design.      features (Shepard, 1994). Changing basic graphic variables
Section 4.3 first summarises the evaluation results of the         including location, size, value, grain (texture), colour (hue),
prototype in the focus group session, then analyses the usability  orientation and shape and their extensions including colour
results and finally discusses the results from both evaluations.   saturation, transparency and blurring can be used to represent
Section 5 outlines the main conclusion.                            animated cartographic symbols. Five aspects of uncertainty and
                                                                   fuzziness in spatial planning maps (location, boundary,
    2. UNCERTAINTY AND FUZZINESS IN SPATIAL                        orientation, size and shape) are distinguished in Section 2.
                          PLANNING MAPS                            Some animated cartographic symbols are suggested to deal with
                                                                   each of these aspects (see Table 1). From a design perspective,
The terms uncertainty and fuzziness are often confused. The        an effective animated cartographic symbol depends on ways in
aim of this Section is to remove possible confusion about          which the dynamic visualization variables are linked to graphic
intermixed terminology by defining the concepts in the context     variables (Blok, 2005). In this research, moment of display and
of Dutch spatial planning maps. The definition of uncertainty      order are the dominant dynamic visualization variables.
given by the GeO3 project is “the acknowledgement that one
does not know the situation of a system exactly because of
imperfect or incomplete information” (Vullings et al., 2007).
Uncertainty corresponds to a lack of knowledge about an object,
a fact that is usually caused by limitations of the observation.
The spatial planners are uncertain about the real situation of
planning objects in spatial planning maps due to imperfect
visual representations in the map by symbols that do not
indicate what the (level of) uncertainty is, therefore they are
unable to deal with it properly. Fuzziness is “a type of
imprecision in characterizing classes that for various reasons
cannot have, or do not have sharply defined boundaries.”
(Burrough, 1996). Fuzziness is usually an inherent property of
the geographic phenomenon itself. It means that the considered
object or phenomenon cannot be precisely represented, such as
a noise boundary and a coastline.

<a id="p003-b003"></a>

<!-- p003-b003 -->
For the two sources of uncertainty and fuzziness in spatial        Uncertainty    Animated cartographic symbols using
planning maps (which are incompletely defined planning             and fuzziness  change in the graphic variables in display
objects and discretely defined continuous phenomena, i.e. fuzzy    aspects        time
objects), five uncertainty and fuzziness aspects can be            Location       Location change Size change
distinguished in the geometric domain (see Figure 1). These are    Boundary
location, boundary, orientation, size and shape. Uncertainty and                  Colour          Transparency  Blurring
fuzziness exists in these five aspects. The five geometrical       Orientation    saturation      change
aspects of uncertainty and fuzziness are all applicable to line                   change,
symbols. It means that spatial planners need to deal with these    Size           Value fade
uncertainty and fuzziness aspects when they prepare spatial        Shape          Orientation
planning decisions for planning objects represented by line                       switch
symbols. Orientation as an aspect of uncertainty and fuzziness                    Size change
is not applicable to point and area symbols and to fuzzy point                    Shape morphing
planning objects because orientation does not have influence on
them when spatial planners prepare planning decisions.             Table 1. Animated cartographic symbols using change in the
Although line and area symbols can also be used to represent                    graphic variables in display time to represent aspects
fuzzy planning objects, this research focused on point sources                  of uncertainty and fuzziness
of noise, conventionally represented by (crisp) point symbols
only.                                                              3.2 Conceptual framework

<a id="p003-b004"></a>

<!-- p003-b004 -->
A conceptual framework for using animated cartographic
                                                                   symbols to represent uncertainty and fuzziness in Dutch spatial
                                                                   planning maps is shown in Figure 2. The components included
                                                                   in the conceptual framework are the graphic and dynamic

<a id="p003-b005"></a>

<!-- p003-b005 -->
1045

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences. Vol. XXXVII. Part B2. Beijing 2008

<a id="p004-b002"></a>

<!-- p004-b002 -->
visualization variables, animated cartographic symbols and the      planning objects. In such cases, nature and landscape
aspects of uncertainty and fuzziness. Combining these               values should be preserved, or else compensated.
components results in an animated representation of uncertain
and fuzzy planning objects. A combination of the graphic and      Figure 3. Overview of the Noord-Brabant regional plan 1
dynamic visualization variables can create animated
cartographic symbols and effective animated cartographic
symbols can be used to represent five aspects of uncertainty and
fuzziness of planning objects. A planning object which may
have some or all of the aspects of uncertainty and fuzziness can
be represented by a combination of animated cartographic
symbols. For example, a fuzzy point planning object includes
locational, boundary, size and shape uncertainty. Locational
uncertainty can be represented using locational change,
boundary uncertainty can be indicated by boundary blurring,
while size and shape uncertainty can be represented by size
change and shape morphing. Therefore, it is expected that the
combined effect of these animated cartographic symbols
together can reveal the uncertainty information of the fuzzy
point planning object.

<a id="p004-b003"></a>

<!-- p004-b003 -->
Sources of uncertainty and   Case data layers

<a id="p004-b004"></a>

<!-- p004-b004 -->
fuzziness                    Aquatic recreation
                                                                                               Landscape ecological zone
                                                                  Incompletely defined Point   Greenhouse farming
                                                                                               Noise area and boundaries
                                                                  planning objects      Line

<a id="p004-b005"></a>

<!-- p004-b005 -->
Area

<a id="p004-b006"></a>

<!-- p004-b006 -->
Discretely defined    Point

<a id="p004-b007"></a>

<!-- p004-b007 -->
continuous phenomena

<a id="p004-b008"></a>

<!-- p004-b008 -->
Table 2. Examples of uncertain and fuzzy planning objects used
                                                                               in this research

<a id="p004-b009"></a>

<!-- p004-b009 -->
Figure 2. A conceptual framework for animated representation      4.2 Prototype development
             of uncertainty and fuzziness of planning objects
                                                                  A prototype for the animated representation of uncertainty and
                          4. EVALUATION                           fuzziness of planning objects was designed and implemented
                                                                  based on the concepts indicated in the conceptual framework.
4.1 Case study                                                    The aim was to use the prototype for demonstration and testing
                                                                  of the animated representations of different planning objects to
The case study area is the province of Noord-Brabant which is     improve their usability. The appearance of the prototype is
located in the south of the Netherlands. The first plan map:      represented in Figure 4. Two map display windows were
main environment structure (“plankaart 1: ruimtelijke             designed in the prototype. The top left window is a map
hoofdstructuur”) of the Noord-Brabant regional plan of 2002       window for the representation of the regional planning map of
(Streekplan Noord-Brabant 2002) was chosen as case study data     the province Noord-Brabant. When a user clicks on uncertain or
in this research (see Figure 3). A subset of layers was selected  fuzzy planning objects, their animated representations are
as examples of uncertain or fuzzy planning objects (see Table     displayed in the right window (the animated representation
2), the selection was made such that the sources and aspects of   window) at a larger scale than in the map window. Therefore,
uncertainty and fuzziness conceptually defined in Section 2 are   the animated cartographic symbols can be better and more
both involved. The uncertainty and fuzziness information was      accurately displayed. The uncertainty information window at
extracted and summarized from the Noord-Brabant regional          the bottom was designed to display detailed uncertainty
plan text (Noord-Brabant, 2002). In addition, the three map       information in text about the planning objects. Examples of
layers that are emphasized in Figure 3 impose some limitations    point, line and area symbols that represent incompletely defined
on implementation plans in reality:                               planning objects and point symbols that represent discretely
                                                                  defined, continuous phenomena were selected for animated
      • GHS_nature and GHS_agriculture (GHS stands for            representation in the prototype (see Table 2). For each case, two
      Groene HoofdStructuur, or Main Green Structure). They       or three animated cartographic symbols were designed, taking
      should not be occupied by other planning objects because    into account their uncertainty information and the limitations of
      their boundaries and surface are strict;                    GHS nature and agriculture and AHS landscape (as indicated in
      • AHS_landscape (AHS stands for Agrarische                  section 4.1). A control panel which included BACK and NEXT
      HoofdStructuur, or Main Agricultural Structure). AHS        buttons was designed to facilitate usability testing. In addition,
      landscape areas sometimes might be mixed with other         some animated instructions to be displayed in the map window
                                                                  were designed to guide users through the usability tasks later on.

<a id="p004-b010"></a>

<!-- p004-b010 -->
1046

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences. Vol. XXXVII. Part B2. Beijing 2008

<a id="p005-b002"></a>

<!-- p005-b002 -->
The usability results are shown in Table 3. Analysis of the
                                                                    results and users feedback reveal that the difference of usability
                                                                    scores of different approaches for the same planning objects is
                                                                    very small. There is no obvious preference. In addition, one
                                                                    participant mentioned that he got confused about the point
                                                                    planning objects. He expected, for example, that aquatic
                                                                    recreation was a point object and did not understand why the
                                                                    symbols showed it as areas in the animated representation
                                                                    window. This confusion was caused by the fact that a planning
                                                                    object that is represented by a point symbol (e.g. a star) in a
                                                                    map that does not show uncertainty and fuzziness is represented
                                                                    as area symbol in the prototype to signify the space available
                                                                    for such a planning object. Therefore, point, line or area refers
                                                                    to the symbols on conventional planning maps, not necessarily
                                                                    to the planning objects themselves. Such confusion should be
                                                                    avoided in future research.

<a id="p005-b003"></a>

<!-- p005-b003 -->
Figure 4. The display of the prototype window             According to the literature (such as Nielsen, 1993), an optimal
                                                                    number of participants for a usability testing is 3-5. Although 9
4.3 Evaluation results and discussion                               participants are used in this research, it is not enough to really
                                                                    quantify the results and make them statistically valid with only
The usability of uncertainty and fuzziness display in spatial       9 test participants. Therefore, more participants are suggested
planning maps was evaluated after the prototype was developed.      for further research. Furthermore, if realistic planning tasks
The evaluation was done in two phases. The first evaluation         with detailed plan regulations could be employed to test the
was a focus group session which was selected as an evaluation       usability of the uncertainty and fuzziness representations, these
method because it is effective and fast for getting first           tasks may help the participants to better understand the
impressions about the prototype design. A goal of the focus         animated representations, and therefore more realistically assess
group evaluation was to obtain feedback on a first design of the    the animated representations.
symbols. In the focus group session, six domain experts
evaluated the effectiveness of the symbols in the context of        Planning    Animated    Number                  Average
their domain. Most experts mentioned that transparency is a         objects     approaches  of
useful graphic variable to design animated cartographic             types       number      answers                 score
symbols because the degree of transparency does not obscure
other planning objects in the spatial planning maps. The experts    Point              1         7   E  EF     S
could not indicate what their preference was in case of             planning
alternative visualizations for a planning object, because they      objects            2         6   3.29 3.57 3.29 3.83
believed that selection of the different methods should depend
on the tasks and user requirements. Finally, the question if such   Line               1         7   3.83 3.83 3.5  3.72
an animated representation could support experts to be better       planning           2         7
aware of, and informed about, the uncertainties, was addressed.     objects            3         9   3.71 3.86 4    3.87
All experts agreed that it would support spatial planners to be                        1         8
better aware of the uncertainty and fuzziness.                      Area                             3.14 3.14 3.14 3.14
                                                                    planning           2         9
After the focus group session, all reported wishes/suggestions      objects                          3 2.89 3.2     3.03
provided by domain experts were added to/changed in the                                1         6
prototype. Subsequently, a task and questionnaire session was       Continuous                       4.13 4 3.88 4.00
held to learn about the effectiveness, efficiency and the degree    planning           2         6
of satisfaction of the animated representations in the prototype.   objects                          3.33 3.33 3.22 3.29
Nine participants from ITC, from the fields of urban and
regional planning (6) and geovisualization (3) participated. The                                     3.67 3.67 3.33 3.56
questionnaire (consisting of mainly closed questions and
additonal options to explain answers) was considered for the                                         3.17 3.5  3    3.22
second session because it can be easily summarized and it gives
some quantitative results. The main goal was to assess the          Table 3. Averaged numerical results of the usability of
usability score of the proposed animated representations. The                    individual animated approaches for each type of
scenario of the test tasks was broadly described: an expert                      planning object (E= Effectiveness, EF= Efficiency,
involved in spatial planning needs to consult spatial plans in the               S= Satisfaction). The maximum possible score in
preparation phase of a regional implementation plan. He/she                      each case is 5
wants to become aware of the uncertainties and fuzziness of the
objects (e.g. be warned in case of a fuzzy boundary) to evaluate                             5. CONCLUSIONS
the impact on the execution of the spatial plans. The scenario
was accompanied by a number of tasks to be performed. The           The focus of this research was on the use of animated
tasks were formulated to assess the different animated              representations to display uncertainty and fuzziness in Dutch
representations of the four types of planning objects mentioned     spatial planning maps. The research has limited itself to
in Table 2.                                                         animated representations by means of the combination of
                                                                    graphic and dynamic visualization variables. Investigation into
                                                                    animated cartographic symbols and evaluation of their use in a
                                                                    prototype by different kinds of domain experts in spatial
                                                                    planning and visualization has been performed to meet the
                                                                    research objectives. The results show that all the suggested
                                                                    animated cartographic symbols that were tested gained
                                                                    moderate or higher than moderate effectiveness, efficiency and
                                                                    satisfaction. It means that the combination of the suggested

<a id="p005-b004"></a>

<!-- p005-b004 -->
1047

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences. Vol. XXXVII. Part B2. Beijing 2008

<a id="p006-b002"></a>

<!-- p006-b002 -->
variables can be recommended to aid spatial planners in making       Griethe, H., & Schumann, H., 2006. The Visualization of
better decisions, but some finetuning might still be necessary.      uncertain data: methods and problems. Paper presented at the
                                                                     Proceedings of SimVis'06, Magdeburg,Germany
                             REFERENCE
                                                                     Hengl, T., 2003. Visualisation of uncertainty using the HSI
Bastin, L., Fisher, P. F., & Wood, J., 2002. Visualizing             colour model: computations with colours. Paper presented at
uncertainty in multi-spectral remotely sensed imagery.               the Proceedings of the 7th International Conference on
Computers & Geosciences, 28(3), 337-350.                             GeoComputation, Southampton.

<a id="p006-b003"></a>

<!-- p006-b003 -->
Bertin, J., 1983. Semiology of graphics : diagrams, networks,        Howard, D., & MacEachren, A. M., 1996. Interface design for
maps. Madison: The University of Wisconsin Press.                    geographic visualization: Tools for representing reliability.
                                                                     Cartography and Geographic Information Science, 23(2), 59-77.
Blok, C. A., 2005. Dynamic visualization variables in
animation to support monitoring of spatial phenomena.                Jiang, B., Kainz, W., & Ormeling, F., 1995. A modified HLS
Universiteit Utrecht ITC, Utrecht Enschede.                          color system used in visualization of uncertainty. Paper
                                                                     presented at the Proceedings of GeoInformatics '95 Hong Kong:
Botchen, R. P., Weiskopf, D., & Ertl, T., 2005. Texture-Based        International Symposium on Remote Sensing, Geographic
Visualization of Uncertainty in Flow Fields. Paper presented at      Information Systems & Global Positioning Systems in
the IEEE Visualization 2005, Minneapolis,MN, USA.                    Sustainable Development and Monitoring, The Chinese
                                                                     University of Hong Kong, Hong Kong.
Brown, A., & van Elzakker, C. P. J. M., 1993. Use of colour in
the cartographic representation of information quality generated     Lucieer, A., Kraak, M. J. p., & Stein, A. p., 2004. Uncertainties
by a GIS. In: Proceedings 16th international cartographic            in segmentation and their visualisation. ITC, Enschede.
conference Cologne 3-9 May 1993 : Vol. 2, pp. 707-720.
                                                                     MacEachren, A. M., 1992. Visualizing uncertain information.
Brown, R., 2004. Animated Visual Vibrations as an Uncertainty        Cartographic perspectives, 13, 10-19.
Visualisation Technique. Paper presented at the Proceedings
International Conference on Computer Graphics and Interactive        MacEachren, A. M., 1994. Time as a cartographic variable. In
Techniques in Australasia and South East Asia, Singapore.            H. M. e. Hearnshaw & D. J. e. Unwin (Eds.), Visualization in
                                                                     geographical information systems (pp. 243). Chichester etc.:
Burrough, P. A., 1996. Natural objects with indeterminate            Wiley & Sons.
boundaries. In P. A. e. Burrough & A. U. e. Frank (Eds.),
Geographic objects with indeterminate boundaries (pp. 3-28).         Nielsen, J., 1993. Usability Engineering: San Diego: Academic
London etc.: Taylor & Francis.                                       Press.

<a id="p006-b004"></a>

<!-- p006-b004 -->
Davis, T. J., & Keller, C. P., 1997. Modelling and visualizing       Noord-Brabant., 2002. Streekplan Noord-Brabant 2002 'Brabant
multiple spatial uncertainties. Computers and Geosciences, 23,
397-408.                                                             in                        balans'.

<a id="p006-b005"></a>

<!-- p006-b005 -->
DiBiase, D., McEachren, A. M., Krygier, J. B., & Reeves, C.,         http://atlas.brabant.nl/streekplan/plantekst/nota/index.html
1992. Animation and the role of map design in scientific
visualization. Cartography and Geographic Information                (accessed 20 Apr. 2008).
Systems, 19, 201-214,265-266.
                                                                     Pang, A., Wittenbrink, C. M., & Lodha, S. K., 1997.
Drecki, I., 1999. Visualization of uncertainty in geographic data.   Approaches to uncertainty visualization. The Visual Computer,
In S. Wenzhong, M. F. e. Goodchild & P. F. e. Fisher (Eds.),         13, 370-390.
Proceedings of the international symposium on spatial data
quality : 18 - 20 July 1999, Hong Kong (pp. 260-271). Hong           Russ, J. C., 1999. Image processing handbook (Third edition
Kong: The Hong Kong Polytechnic University.                          ed.). Boca Raton: CRC Press.

<a id="p006-b006"></a>

<!-- p006-b006 -->
Drecki, I., 2002. Visualization of uncertainty in geographical       Shepard, I. D., 1994. Symbols with attitude: time-varying
data In W. e. Shi, P. F. e. Fisher & M. F. e. Goodchild (Eds.),      symbolism and data visualization. Paper presented at the British
Spatial data quality (pp. 140-159). London etc.: Taylor &            Cartographic Society Annual Technical Symposium, University
Francis.                                                             of Manchester.

<a id="p006-b007"></a>

<!-- p006-b007 -->
Ehlschlaeger, C. R., Shortridge, A. M., & Goodchild, M. F.,          van der Wel, F. J. M., Hootsmans, R. M., & Ormeling, F. J.,
1997. Visualizing spatial data uncertainty using animation.          1994. Visualization of data quality. In A. M. E. MacEachren &
Computers & Geosciences, 23(4), 387-395.                             D. R. E. Fraser Taylor (Eds.), Visualization in modern
                                                                     cartography (pp. 313-331). Amsterdam etc.: Elsevier.
Fisher, P. F., 1993. Visualizing Uncertainty in Soil Maps by
Animation. Cartographica: The International Journal for              van der Wel, F. J. M., Van der Gaag, L. C., & Gorte, B. G. H.,
Geographic Information and Geovisualization, 30(2), 20-27.           1998. Visual exploration of uncertainty in remote-sensing
                                                                     classification. Computers & Geosciences, 24(4), 335-343.
Fisher, P. F., 1994. Visualization of the reliability in classified
remotely sensed images. Photogrammetric Engineering &                Vullings, W., de Vries, M., & de Borman, L., 2007. Dealing
Remote Sensing, 60 (7), 905-910.                                     with uncertainty in spatial planning. Paper presented at the 10th
                                                                     AGILE international conference on geographic information
                                                                     secience Aalborg University, Denmark.

<a id="p006-b008"></a>

<!-- p006-b008 -->
1048
