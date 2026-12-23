---
id: "kardos2007assessing"
title: "Assessing Different Approaches to Visualise Spatial and Attribute Uncertainty in Socioeconomic Data Using the Hexagonal or Rhombus (HoR) Trustree"
source_file: "The Art of Uncertain Topoplots/papers/studies/kardos2007assessing.pdf"
source_sha256: "d3fa0f1437d658eb1c447fef4d7160d9464afe654f9715811fb424fc654035c7"
extraction_format: 1
---

# Assessing Different Approaches to Visualise Spatial and Attribute Uncertainty in Socioeconomic Data Using the Hexagonal or Rhombus (HoR) Trustree — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Computers, Environment and Urban Systems
                                                        31 (2007) 91–106
                                                                                             www.elsevier.com/locate/compenvurbsys

<a id="p001-b002"></a>

<!-- p001-b002 -->
Assessing diﬀerent approaches to visualise spatial
  and attribute uncertainty in socioeconomic data
  using the hexagonal or rhombus (HoR) trustree

<a id="p001-b003"></a>

<!-- p001-b003 -->
J. Kardos *, G.L. Benwell, A.B. Moore

<a id="p001-b004"></a>

<!-- p001-b004 -->
Spatial Information Research Centre, Department of Information Science, University of Otago,
                                                 P.O. Box 56, Dunedin, New Zealand

<a id="p001-b005"></a>

<!-- p001-b005 -->
Received 30 April 2004; received in revised form 21 July 2005; accepted 21 July 2005

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract

<a id="p001-b007"></a>

<!-- p001-b007 -->
The visualisation of uncertainty for socioeconomic data is a necessary task so that map users may
make well-informed and unambiguous decisions. This is particularly the case for choropleth map-
ping, which is well-known for implicitly highlighting the modiﬁable areal unit problem (MAUP),
resulting in often spurious choropleth areal unit boundaries, not deﬁned from geographical or
socioeconomic phenomena. This paper addresses this form of spatial uncertainty by diﬀusing ﬁxed
and arbitrary choropleth boundaries and simultaneously, traditional attribute uncertainty through
visualisation. The paper presents alternative ways of using the Hexagonal or Rhombus (HoR) quad-
tree tessellation (termed the trustree) for this purpose. Attribute uncertainty is expressed via tessel-
lation size, and choropleth spatial boundary uncertainty via tessellation location. An Internet survey
was conducted to assess the usability and eﬀectiveness of six diﬀerent trustree methods applied to
New Zealand 2001 census data. Results are given and show that a transparent HoR trustree over-
laying a choropleth map shown adjacent to the original choropleth is the most usable and the most
eﬀective way to express spatial and attribute uncertainty. Also, the HoR value-by-area display
with its original areal unit boundaries overlain was almost as eﬀective and usable. Future research
should focus on assessing real-world map participants using a variety of uncertainty visualisation
methods.
Ó 2006 Elsevier Ltd. All rights reserved.

<a id="p001-b008"></a>

<!-- p001-b008 -->
* Corresponding author. Tel.: +64 3 479 8142; fax: +64 3 479 8311.
    E-mail addresses: jkardos@infoscience.otago.ac.nz (J. Kardos), gbenwell@infoscience.otago.ac.nz (G.L.

<a id="p001-b009"></a>

<!-- p001-b009 -->
Benwell), amoore@infoscience.otago.ac.nz (A.B. Moore).

<a id="p001-b010"></a>

<!-- p001-b010 -->
0198-9715/$ - see front matter Ó 2006 Elsevier Ltd. All rights reserved.
doi:10.1016/j.compenvurbsys.2005.07.007

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
92  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p002-b002"></a>

<!-- p002-b002 -->
Keywords: Uncertainty; Visualisation; Tessellation; Attribute; Choropleth; Spatial; Boundary

<a id="p002-b003"></a>

<!-- p002-b003 -->
1. Introduction

<a id="p002-b004"></a>

<!-- p002-b004 -->
Uncertainty in spatial (and attribute) data arises from a mismatch of that data with the
real-world phenomenon it is trying to represent. This is inevitable and can be expressed in
many forms, from the systematic error of a GPS measurement to the vague boundaries asso-
ciated with certain natural land cover types (see Zhang & Goodchild, 2002; for a compre-
hensive overview of uncertainty). These two instances are examples of the state-of-the-art,
employing current knowledge and technology, and are abstractions or generalisations of reality.

<a id="p002-b005"></a>

<!-- p002-b005 -->
This paper looks into the hidden uncertainty associated with choropleth maps, and
examines a visualisation technique—the quadtree hierarchical data structure (and vari-
ants)—in particular its ability to reveal uncertainty to decision makers. There is a diﬀerent
kind of generalisation at play with choropleth maps, a spatial and attribute data aggrega-
tion to polygons that is introduced despite the fact that the original point data operated on
may be closer to reality.

<a id="p002-b006"></a>

<!-- p002-b006 -->
In the case of census data this is a necessary process to observe conﬁdentiality of indi-
viduals’ information. However, the boundaries of the polygons that are chosen tend to be,
for the most part, not semantically meaningful, yet they are displayed with an implied pre-
cision and accuracy. Although the principle of autocorrelation underlies the aggregation,
with homogeneity assumed throughout a polygon (MacEachren, 1995), the implied conti-
nuity fails at or near to the polygon boundaries. Aggregated attribute values on either side
of such a boundary can diﬀer greatly, with no geographic discontinuity, such as a river or
administrative district boundary, to explain it rationally (though sometimes a natural or
human-made geographic barrier does form the polygon boundary). Of course, there are
an inﬁnite amount of polygons that can be formed in this way, each combination yielding
a diﬀerent map. This is an expression of the Modiﬁable Areal Unit Problem (MAUP—
Openshaw & Taylor, 1981). This artiﬁcial scenario in the spatial plane is compounded
by spurious choice of attribute class limits or breaks.

<a id="p002-b007"></a>

<!-- p002-b007 -->
To explain the manifestation of uncertainty, and to demonstrate geovisualisation in a
decision support context, take an example: a large supermarket chain-store cannot decide
where to open a new store, with possible sites in many viable city districts. A random sur-
vey of 50 houses in each predetermined city district was conducted. The results were col-
lated and inserted into a GIS, using all 50 participants to obtain a generalised value for
each surveyed district. Unfortunately, when viewing the survey results two main assump-
tions will be prevalent: (1) all people living in each separate city district must have a similar
response to the 50 survey participants, and (2) the city district boundaries deﬁne a natural
survey break between areas. These two assumptions will not provide a truthful informa-
tion display and will lead to uncertainty (both attribute and spatial). It would be natural
for the survey result to be expressed as a choropleth map or visualisation, yet that map will
not conventionally show the uncertainty possessed by the data—if low-uncertainty data
was placed alongside high-uncertainty data on a map, there would be no visual property
that could be used to distinguish between the two groups of data (that is not to say that
uncertainty visualisation techniques do not exist—see Section 2). Therefore the uncer-
tainty generally only becomes apparent after a decision has been made and an unexpected
outcome arises based on that decision.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  93

<a id="p003-b002"></a>

<!-- p003-b002 -->
This paper attempts to rectify the situation by: (1) deﬁning a measure of attribute uncer-
tainty, (2) visually reducing subjectivity associated with choropleth spatial boundaries, (3)
expressing correlation between attribute and choropleth spatial boundary uncertainties
and (4) visualising the attribute and choropleth spatial boundary uncertainty using new
methods. Traditionally, spatial uncertainty is the locational diﬀerence between an actual
point, line or area of interest, compared to that location in a GIS model, however within
this paper the term spatial uncertainty refers to choropleth spatial boundary uncertainty,
as detailed above.

<a id="p003-b003"></a>

<!-- p003-b003 -->
This paper is organised as a progressive reasoning of analysis towards the ﬁnal goal,
an eﬀective representation of population data and its associated attribute and choropleth
spatial boundary uncertainty. First, an explanation why is it important to visualise un-
certainty is given, particularly when using a choropleth map expressing socioeconomic
data. Next, an explanation of how hierarchical tessellations can show attribute and choro-
pleth spatial boundary uncertainty is provided. This leads to a discussion on how attribute
and choropleth spatial boundary uncertainty relate through a multi-scale tessellation. New
visualisations using the Hexagonal or Rhombus (HoR) quadtree (Bell, Diaz, & Holroyd,
1989) are proposed, establishing links to prior research. These visualisations express attri-
bute and choropleth spatial boundary uncertainty in the Dunedin City, New Zealand 2001
census data. Last, six hypotheses corresponding to six new visualisations are deﬁned and
an Internet survey was conducted to test them. The hypotheses results are shown and then
discussed; followed by a conclusion.

<a id="p003-b004"></a>

<!-- p003-b004 -->
2. Why the visualisation of uncertainty?

<a id="p003-b005"></a>

<!-- p003-b005 -->
Decision makers need to know the extent of uncertainty in maps used in their day-to-
day activities allowing data quality assessments against tasks at hand. Researchers have
invested considerable time into deriving techniques to model uncertainty for spatial data
(Hunter, Caetano, & Goodchild, 1995), but their eﬀorts are yet to be seen in commercial
tools and applications, though there has been substantial research in this area. Within the
academic community, expressing uncertainty for spatial data is a key research challenge
put forward by Fairbairn, Andrienko, Andrienko, Buziek, and Dykes (2001) in a special
issue of Cartography and Geographic Information Science on Geovisualisation (Mac-
Eachren & Kraak, 2001). Fairbairn et al. (2001, p. 20) state, ‘Making information avail-
able about data uncertainty, [and ensuring] the suitability of a representation for a
particular task is essential, if users are to make informed decisions and we are to extend
the visualisation toolkit. A comprehensive program of research is needed to ensure the
development and test (in a variety of circumstances) eﬃciency of quality or uncertainty
indicators for new methods of representation’. This key research challenge was seen as
the foremost motivation behind this study. In particular, this paper will demonstrate
the development and testing the eﬃciency of a new visualisation of uncertainty method.

<a id="p003-b006"></a>

<!-- p003-b006 -->
A number of attribute uncertainty visualisation methods found in the literature are
worthy of note, nine of which are named and brieﬂy deﬁned: adjacent maps—where one
map displays spatial data and the other uncertainty information (MacEachren, Brewer, &
Pickle, 1998), texture overlay—where a map displays geographic information and an over-
lay of diﬀering textures in relevant locations express uncertainty (Monmonier, 1990), blur-
ring of areas—where more fuzzy or blurred geographic areas on the map display represent
higher degrees of uncertainty (MacEachren, 1992), obscuring fog—if more fog hides

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
94  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p004-b002"></a>

<!-- p004-b002 -->
geographic information, more uncertainty is associated with that location (MacEachren,
1992), diﬀerent sized squares on a remotely-sensed image to convey land cover classiﬁcation
uncertainty (Drecki, 2002), pixel mixture (e.g. for land use/land cover classiﬁcation)—where
all potential class categories are combined in colour using sub-pixels and fuzzy set theory
(De Gruijter, Walvoort, & van Gaans, 1997), saturation of colour—less saturated colours
(closer to a grey hue) represent higher degrees of uncertainty (Hengl, Walvoort, & Brown,
2002), sound—where a mouse or other display pointing device causes diﬀering levels or
pitch of sound to hear levels of uncertainty (Fisher, 1994a; Krygier, 1994), blinking areas—
where a diﬀerent colour scheme and choropleth uncertainty legend is used to ﬂash over the
existing choropleth map (Evans, 1997; Fisher, 1994b) and animation—where other poten-
tial realisations of uncertainty information (i.e. the outputs of Monte Carlo modelling) are
seen in an animation (Davis & Keller, 1997; Ehlschlaeger, Shortridge, & Goodchild, 1997).

<a id="p004-b003"></a>

<!-- p004-b003 -->
Additionally, there are a number of choropleth spatial boundary uncertainty visualisation
methods worth mentioning. Expressing spatial uncertainty for this research program
means expressing uncertainty around ﬁxed boundaries—either between spatial units or
category classes. Techniques to show boundary uncertainty typically exploit the crispness
or fuzziness of boundary edges such as the epsilon band (Perkal, 1956) or conﬁdence band
(McGranaghan, 1993). Fisher (1994b) explained that animation can show areas where
spatial data are uncertain using individual map pixels that constantly change. However,
these methods are not designed to express the spatial uncertainty of choropleth areal units
or areal unit generalisation—the important form of spatial uncertainty in this paper.
Pycnophylactic contours (Tobler, 1979) and zone centroids (Martin, 1989) are two possi-
ble techniques capable of managing these uncertainties. Kardos, Benwell, and Moore
(2005) previously devised a new method to express attribute uncertainty and choropleth
spatial boundary uncertainty simultaneously. This technique will now be brieﬂy deﬁned
providing background information to the research extension presented within this paper.

<a id="p004-b004"></a>

<!-- p004-b004 -->
3. The HoR quadtree to visualise attribute and spatial uncertainty

<a id="p004-b005"></a>

<!-- p004-b005 -->
The region quadtree is the fundamental data structure that this research is based upon
(a data structure is the computational framework in which data is stored—the two most
common data structures for spatial data are raster and vector). A quadtree utilises the
successive subdivision of a bounded image into four equal-sized quadrants (Samet, 1990)
which each recursively decompose until a threshold is met, traditionally until each quad-
rant becomes homogenous. The visual expression of the quadtree is a tessellation of var-
ious-sized squares (Fig. 1a). This research program (reported on in Kardos et al., 2005)
proposed to take the quadtree out of its original context and utilise its inherent variable
resolution and graphical structure to exhibit a degree of attribute and, it was hypothesised,
choropleth spatial boundary uncertainty. Spatial uncertainty, for the remainder of this
work, refers to choropleth spatial boundary uncertainty.

<a id="p004-b006"></a>

<!-- p004-b006 -->
3.1. Generating an attribute uncertainty value

<a id="p004-b007"></a>

<!-- p004-b007 -->
This study generated attribute uncertainty ﬁgures using data from the 2001 post-enu-
meration survey (Statistics New Zealand, 2002) as well as running Monte Carlo (MC)
simulations (the known random rounding within census data was not modelled). The
post-census survey showed an attribute error for census undercount by geographic

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  95

<a id="p005-b002"></a>

<!-- p005-b002 -->
Fig. 1. A quadtree (a), the HoR quadtree tessellation (b), and the HoR quadtree dividing over areal units based
on uncertainty levels (c).

<a id="p005-b003"></a>

<!-- p005-b003 -->
location, which was stochastically modelled through MC. The MC simulations used a nor-
mal distribution of random values with a mean of zero and a derived variance for each
feature. After performing iterations for each feature, mean and standard deviation layers
were produced. The mean and standard deviation layer for census undercount and census
data simulations were combined. By dividing the standard deviation layer by the mean
layer, an overall layer of relative attribute error was created. In this way the error from
the census data and the error from the undercount were propagated to give a combined
error value. These error values were the attribute uncertainty values used to generate
the visualisations within this study.

<a id="p005-b004"></a>

<!-- p005-b004 -->
3.2. Adapting the quadtree to display uncertainty

<a id="p005-b005"></a>

<!-- p005-b005 -->
The HoR quadtree’s associated tessellation of space (Fig. 1b) is used to express a mea-
sure of attribute and choropleth spatial boundary uncertainty. A program was developed,

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
96  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p006-b002"></a>

<!-- p006-b002 -->
TRUST (The Representation of Uncertainty using Scale-unspeciﬁc Tessellations) to gen-
erate uncertainty-driven quadtree tessellations (or trustrees). The HoR quadtree (Bell
et al., 1989) works in the same fashion as the region quadtree, only hexagons or rhombi
are used instead of squares. Fig. 1b shows an arrangement of four packed hexagons in
the lower-left quadrant. Together, these can form a unit at the next level up in the hierar-
chy (as has happened in the other three quadrants). The rhombus is a superimposed shape,
formed by lines connecting the midpoints of the hexagonal units; the two shape geometries
are interchangeable. Transparent cell-based tessellations were chosen to express uncer-
tainty (Fig. 1c) in a hitherto unexplored mode due to a number of factors. The rhombus
form was rejected early on as an eﬀective means of visualisation, due to a distracting opti-
cal illusion it possesses (see Fineman, 1996 for a discussion on Orbison’s illusion).

<a id="p006-b003"></a>

<!-- p006-b003 -->
(1) Hierarchical tessellations have the ability to impose variable resolution in appropri-
        ate areas. Instead of subdividing based on homogeneity of underlying cells, the level
        of uncertainty of the underlying choropleth map drives recursive subdivision.

<a id="p006-b004"></a>

<!-- p006-b004 -->
(2) Like uncertainty, hierarchical tessellations exhibit spatial autocorrelation in a
        stepwise yet relatively smooth fashion, consequently no sharp transitions between
        boundaries are present, unlike the traditional choropleth spatial boundaries.

<a id="p006-b005"></a>

<!-- p006-b005 -->
(3) Hierarchical tessellations can express an attribute uncertainty measure via cell size
        and spatial uncertainty associated with choropleth boundaries via cell location.
        Rather than deﬁning a numerical value for spatial uncertainty it was possible to clus-
        ter or divide choropleth areal units into regular tessellations, expressing uncertainty
        visually. The subjective origins of the choropleth boundary were transcended by the
        diﬀusion of the traditional and arbitrary crisp line into multi-sized, interconnected,
        spatially distributed cells.

<a id="p006-b006"></a>

<!-- p006-b006 -->
(4) The transparent tessellation can demonstrate two visual metaphors when shown
        overlaying a traditional choropleth map—this was the subject of another branch
        of research investigating the properties of the HoR quadtree for representing uncer-
        tainty. A metaphor of detail could be seen, whereby the tessellation subdivided more
        over areal units that were deemed less uncertain, and a metaphor of clutter could be
        seen whereby the tessellation becomes so small that the original areal unit data
        becomes hard to see. An Internet survey (using the same methodology outlined in
        Section 5) was conducted, whereby participants were shown HoR quadtree visuali-
        sations of varying densities and asked to judge which of the two metaphors applied.
        Detail was shown to be the principal visual metaphor seen with over 90% of the par-
        ticipants in support (see Kardos, Moore, & Benwell, 2005, for full results). This in
        agreement with a resolution metaphor, considered analogous to accuracy. Therefore,
        as more resolution (or detail) becomes available in a visualisation, there is less asso-
        ciated uncertainty and vice versa. The detail metaphor is assumed for the visualisa-
        tions researched.

<a id="p006-b007"></a>

<!-- p006-b007 -->
3.3. Extensions from the HoR trustree transparent overlay

<a id="p006-b008"></a>

<!-- p006-b008 -->
Having deﬁned the novel uncertainty visualisation technique, it was compared (using
Internet surveys) with nine of the already existing methods covered in Section 2, in both
square quadtree (Kardos, Moore, & Benwell, 2003a) and HoR quadtree form (Kardos,

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  97

<a id="p007-b002"></a>

<!-- p007-b002 -->
Moore, & Benwell, 2003b). Eﬀectiveness of visualisation was the criterion of assessment,
with blinking areas, map adjacency and texture overlay topping both surveys. The HoR
trustree fared better than the square quadtree, the former coming 4th in the second survey
(Kardos et al., 2003b), placing it well among the established visualisation techniques. The
result was also supported by literature indicating hexagons have more visual appeal than
squares, being less distracting (Carr, 1991; Carr, Olsen, & White, 1992; Olea, 1984; Scott,
1992)—see Kardos et al. (2003b) for more detail. However, the survey revealed that no
technique rated more usable than not, regarding the participants’ opinions as a whole,
which was disappointing, but this also revealed a question: what if the HoR quadtree
could be combined with the other top scoring visualisation methods? The answer to that
question follows.

<a id="p007-b003"></a>

<!-- p007-b003 -->
4. New HoR trustree visualisation techniques

<a id="p007-b004"></a>

<!-- p007-b004 -->
The new HoR trustree visualisations were developed to incorporate design aspects
from, previously rated eﬀective visualisations. First, an original choropleth map was
placed alongside the HoR trustree transparent overlay expressing uncertainty information
via map adjacency (Fig. 2a and b). Map adjacency has appealed to users in the past (see
MacEachren et al., 1998; MacEachren, 1994) and provides a clear view of the original map
as well as the uncertainty information. Second, instead of using the existing areal unit
boundaries to classify choropleth class values (i.e. population ﬁgures), a new visualisation
used the HoR trustree boundaries. The original areal unit boundaries were placed over the
new HoR trustree value-by-area map (Fig. 2c) in an emulation of texture overlay. By
doing so, uncertainty is treated as an integral part of the map, rather than a separate data-
set, as seen in work by Pang (2001). Original areal unit boundaries remained, allowing
users to deﬁne the amount of spatial uncertainty associated with a particular areal unit
of the choropleth. Last, variable speed animations were created using alternating images
of the HoR value-by-area map (Fig. 2d) and the original choropleth map (Fig. 2a), making
for blinking areas. Evans (1997) also produced alternating uncertainty images, however
the images from Evans showed the reliability of assignment for individual pixels in a land
use class map. The variable speed animations for this study showed an alternation between
the original choropleth population information and an unobstructed uncertainty represen-
tation. The overall visualisation presented population value, attribute uncertainty via trus-
tree size and choropleth spatial boundary uncertainty via trustree location (as explained in
Section 3.2). These alternating images were created at 12 diﬀerent speeds that a user could
select from, ranging from 0.2 of a second to 10 s.

<a id="p007-b005"></a>

<!-- p007-b005 -->
5. Surveying the new HoR trustree visualisations

<a id="p007-b006"></a>

<!-- p007-b006 -->
A survey was conducted over the Internet using the same questions and layout from
two previous visualisation surveys conducted by the authors (see Section 3.3). By using
a consistent survey methodology in this way, it became possible to formulate result set
conclusions using data from multiple surveys. Also, it was possible to use some of the par-
ticipants for many surveys. The Internet provided an excellent medium to convey visuali-
sations through, and also easily recorded responses using database technology. Also, the
Internet provided worldwide access to individuals in a GIS community. Other viable
survey methods were considered, including a controlled design experiment whereby all

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
98  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p008-b002"></a>

<!-- p008-b002 -->
Fig. 2. Dunedin city 2001 population shown as: (a) a choropleth map, (b) a choropleth map overlaid by the
transparent HoR trustree, (c) the HoR trustree value-by-area (colour signiﬁes population) with areal unit
boundaries overlaid, and (d) the HoR trustree value-by-area display used in conjunction with (a) creating variable
speed animations.

<a id="p008-b003"></a>

<!-- p008-b003 -->
participants would complete a questionnaire under consistent conditions (see Evans,
1997; MacEachren et al., 1998), even telephone or paper-based survey methods were

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  99

<a id="p009-b002"></a>

<!-- p009-b002 -->
investigated. However, these other methods could potentially provide narrow participant
groups, and telephone or paper based surveys were deemed impractical for uncertainty
visualisation. The Internet survey website design for this research mirrored previous
research surveys allowing for a comparison of result sets (Kardos et al., 2003a, 2003b).
The survey started with an explanation of the research being conducted, a deﬁnition of
terms and a hyperlink to an in-depth attribute and choropleth spatial boundary uncer-
tainty information section. The ﬁrst interaction by participants collected general informa-
tion data (do you use geographic information (GI)?, if so what for?; your experience using
GI—which was self assessed: beginner, intermediate, advanced or expert?; your occupa-
tion?; did you know that uncertainty can exist in GI visualisations and how would you
visualise uncertainty?). A new section was deﬁned and collected information whether par-
ticipants found each visualisation of uncertainty usable or not, based on their understand-
ing of the uncertainty concepts previously explained. If the visualisation was usable, then
the participant ranked the visualisation on a 1 (ineﬀective)—5 (eﬀective) scale to express
attribute, spatial and an overall ability to express uncertainty. If the visualisation was
ranked not usable, then multiple selection boxes were provided asking the participant to
select the reason why (i.e. Don’t Understand, Confusing, Complicated, Uncertainty Informa-
tion is Unreadable and Other). Also an optional comments box was provided following
each visualisation for the participants to use. Before the survey was posted, a number
of HoR trustree hypotheses were deﬁned:

<a id="p009-b003"></a>

<!-- p009-b003 -->
(1) A transparent HoR trustree visualisation can express choropleth spatial boundary
    and attribute uncertainty when shown overlaying an original choropleth map
    (Fig. 2b).

<a id="p009-b004"></a>

<!-- p009-b004 -->
(2) A transparent HoR trustree visualisation can express choropleth spatial boundary
    and attribute uncertainty overlaying a choropleth map shown adjacent to the origi-
    nal choropleth map, is more usable and eﬀective than the method explained in
    Hypothesis 1 (Fig. 2a and b).

<a id="p009-b005"></a>

<!-- p009-b005 -->
(3) The HoR value-by-area trustree expressing choropleth spatial boundary and attri-
    bute uncertainty with the original areal unit boundaries overlain is more usable
    and eﬀective than the method explained in Hypothesis 2 (Fig. 2c).

<a id="p009-b006"></a>

<!-- p009-b006 -->
(4) The HoR value-by-area trustree visualisation expressing choropleth spatial bound-
    ary and attribute uncertainty without the original areal unit boundaries overlain
    whilst shown adjacent to the original choropleth map, is more usable and eﬀective
    than the method explained in Hypothesis 3 (Fig. 2a and d).

<a id="p009-b007"></a>

<!-- p009-b007 -->
(5) The HoR value-by-area trustree visualisation expressing choropleth spatial bound-
    ary and attribute uncertainty with the original areal unit boundaries overlain whilst
    shown adjacent to the original choropleth map, is more usable and eﬀective than the
    method explained in Hypothesis 4 (Fig. 2a and c).

<a id="p009-b008"></a>

<!-- p009-b008 -->
(6) The blinking trustree visualisation expressing choropleth spatial boundary and attri-
    bute uncertainty without the original areal unit boundaries overlain ﬂashing over the
    original choropleth map, is more usable and eﬀective than the method explained in
    Hypothesis 5 (Fig. 2a and d).

<a id="p009-b009"></a>

<!-- p009-b009 -->
The hypotheses were ordered and designed to have blinking areas rate best followed by
map adjacency and then texture overlay. The hypotheses were formulated using the results
from two previous surveys as a template (where blinking areas rated best followed by map

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
100  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p010-b002"></a>

<!-- p010-b002 -->
adjacency and then texture overlay, as explained in Section 3.3). The HoR trustree varia-
tion survey was then posted to 24 GIS list servers, mainly in the USA with some in
England.

<a id="p010-b003"></a>

<!-- p010-b003 -->
5.1. Survey results

<a id="p010-b004"></a>

<!-- p010-b004 -->
Sixty one complete survey responses were received and collated. A signiﬁcant majority
of participants worked in Government (38%), GIS (14%), Education and Training (9%),
Science (5%) or were Students (5%); whilst the others had various other backgrounds
(29%—i.e. engineering and mining, executive, sales and marketing, telecommunications
and transportation). The geographic information (GI) experience of the contributors ran-
ged from 61% self assessing as Intermediate or Advanced and 24% as an Expert. All apart
from one participant had used GI before. The majority of people (77%) used GI for view-
ing, presenting, creating, manipulating or making decisions from. Managing and research-
ing GI was also popular (60%). Only two participants did not previously consider that
uncertainty could be present in GI visualisations. Counting comments about how a par-
ticipant would visualise uncertainty showed a high response for shade, texture or colour
(19); symbology (12); text or numbers (10) and boundary manipulation (9).

<a id="p010-b005"></a>

<!-- p010-b005 -->
The results will be explained using the names visualisation 1 to 6 for the remainder of
the paper. These visualisations derive from Fig. 2 and correspond to the 6 respective
hypotheses. Fig. 3a shows participant results expressing if they found the visualisation
usable and therefore capable of showing uncertainty information. If they considered a
visualisation to be usable, the user was invited to rate that visualisation, based on ability
to express attribute uncertainty (Fig. 3b), spatial uncertainty (Fig. 3c) and overall uncer-
tainty (Fig. 3d). If a particular visualisation was considered not usable, the user was
invited to provide reasons why (Fig. 3e). The hypothesis results are summarised below
and in Table 1.

<a id="p010-b006"></a>

<!-- p010-b006 -->
• Hypothesis 1 was proved correct. Fifty eight percentage of the participants picked Visu-
  alisation 1 as usable. Eighty percentage of those people ranked the visualisation’s ability
  to express spatial uncertainty as moderate, good or excellent; and 74% gave the same
  assessment for expressing attribute uncertainty.

<a id="p010-b007"></a>

<!-- p010-b007 -->
• Hypothesis 2 was proved correct. Eighty ﬁve percentage of the participants found Visu-
  alisation 2 usable. Eighty two percentage of those people ranked the visualisation’s abil-
  ity to express spatial uncertainty as moderate, good or excellent; and 82% gave the same
  assessment for expressing attribute uncertainty. This shows that the transparent HoR
  trustree adjacent to an original choropleth map was more usable and eﬀective than not.

<a id="p010-b008"></a>

<!-- p010-b008 -->
• Hypothesis 3 was partly proved correct. The visualisation was not more usable, as only
  80% of the participants found Visualisation 3 usable, 5% less than Visualisation 2. But,
  the visualisation’s ability to express spatial and attribute uncertainty was proportionally
  better. 85% of those people ranked the visualisation’s ability to express spatial uncer-
  tainty as moderate, good or excellent; and 85% also gave the same assessment for
  expressing attribute uncertainty. Therefore, the HoR trustree as a value-by-area display
  with overlaying areal unit boundaries was more eﬀective than Visualisation 2, but not
  more usable.

<a id="p010-b009"></a>

<!-- p010-b009 -->
• Hypothesis 4 again was proved partly correct. Only 70% of the participants found Visu-
  alisation 4 usable, 10% less than Visualisation 3. But proportionally the visualisation’s

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  101

<a id="p011-b002"></a>

<!-- p011-b002 -->
Fig. 3. Survey graphs showing if six diﬀering visualisations, that correspond to the six respective hypotheses were
usable (a); if so, their ability ratings to express attribute uncertainty (b), choropleth spatial boundary uncertainty
(c) and an overall ability to express uncertainty (d). If a visualisation was not usable, then reasons why are
expressed in (e).

<a id="p011-b003"></a>

<!-- p011-b003 -->
ability to express spatial and attribute uncertainty was the best. Ninety seven percent-
   age of the people assessing this visualisation as usable also ranked the visualisation’s
   ability to express spatial uncertainty as moderate, good or excellent; and 95% gave
   the same assessment for expressing attribute uncertainty. Therefore, the HoR value-
   by-area, choropleth adjacency map was more eﬀective at expressing attribute and spa-
   tial uncertainties than Visualisation 3, but not more usable.
 • Hypothesis 5 was proved wrong. Sixty ﬁve percentage of the participants; 5% less than
   Visualisation 4, found Visualisation 5 usable. Eighty three percentage of those people
   ranked the visualisation’s ability to express spatial uncertainty as moderate, good or
   excellent; and 88% gave the same assessment for expressing attribute uncertainty.
   Therefore, hypothesis 5 was found to be incorrect, as Visualisation 5 was not more
   usable and eﬀective than Visualisation 4.

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
102             J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p012-b002"></a>

<!-- p012-b002 -->
Table 1
Results explaining if the six hypotheses are fully correct, partly correct or disproved

<a id="p012-b003"></a>

<!-- p012-b003 -->
Visualisation   Is the        Is the visualisation  Is the visualisation (more)  Could the H results be
and hypothesis  hypothesis    (more) usable         eﬀective (ME) at             statistically correct at a
number          veriﬁed? (H)  (MU) to express       expressing uncertainty       95% CI?
                              uncertainty
                                                                                 H       MU ME

<a id="p012-b004"></a>

<!-- p012-b004 -->
Spatial (S) Attribute (A)               SA

<a id="p012-b005"></a>

<!-- p012-b005 -->
1               Y             58%—Y                 80%—Y 74%—Y                  Y       Y  YY

<a id="p012-b006"></a>

<!-- p012-b006 -->
2               Y             85%—Y                 82%—Y 72%—N                  Y       Y  YY

<a id="p012-b007"></a>

<!-- p012-b007 -->
3               P             80%—N                 85%—Y 85%—Y                  Y       Y  YY

<a id="p012-b008"></a>

<!-- p012-b008 -->
4               P             70%—N                 97%—Y 95%—Y                  P       N  YY

<a id="p012-b009"></a>

<!-- p012-b009 -->
5               N             65%—N                 83%—N 88%—N                  P       Y  NN

<a id="p012-b010"></a>

<!-- p012-b010 -->
6               P             73%—Y                 82%—N 87%—N                  Y       Y  YY

<a id="p012-b011"></a>

<!-- p012-b011 -->
Also, results for the two parts of each hypothesis (usable and eﬀective) and if the hypotheses could be statistically
correct.
Fully correct—Y.
Partially correct—P.
Disproved—N.

<a id="p012-b012"></a>

<!-- p012-b012 -->
• Hypothesis 6 was partly proved correct. Seventy three percentage of the participants
  found Visualisation 6 usable, 8% more than Visualisation 5. But proportionally the
  visualisation’s ability to express spatial and attribute uncertainty was less. Eighty two
  percentage of the people that assessed the visualisation as usable also ranked the visu-
  alisation’s ability to express spatial uncertainty as moderate, good or excellent; and 87%
  gave the same assessment for expressing attribute uncertainty. Therefore, the blinking
  Visualisation 6 was more usable than Visualisation 5, but not more eﬀective.

<a id="p012-b013"></a>

<!-- p012-b013 -->
6. Discussion of results and conclusion

<a id="p012-b014"></a>

<!-- p012-b014 -->
The results in Table 1 have a 5.7% margin of error, using a 95% conﬁdence interval, thus
hypothesis 3 and 6 statistically could be fully correct. Also, hypothesis 5 could be partly cor-
rect, as the more usable results between Visualisation 4 and 5 were within the margin of
error. The results give an impression of what GIS users desire within an uncertainty visu-
alisation. The vast majority of the survey population came from a GIS or Government
background and all but two understood what an uncertainty visualisation was, therefore
the visualisation results could be looked upon as knowledgeable GIS user opinions.

<a id="p012-b015"></a>

<!-- p012-b015 -->
6.1. Discussion of the visualisation results

<a id="p012-b016"></a>

<!-- p012-b016 -->
From the results expressed in the previous section, Visualisation 2 (map adjacency) was
the most usable and the most eﬀective visualisation to express spatial and attribute uncer-
tainty. MacEachren (1994), MacEachren et al. (1998) and Kardos et al. (2003b) back up
that this can be a popular method to display the original map, plus a separate display of
uncertainty.

<a id="p012-b017"></a>

<!-- p012-b017 -->
Visualisation 3 came in second place for usability and eﬀectiveness. Visualisation 3
used a new visual method showing the HoR trustree quadrants as a value-by-area display
(texture overlay). Small tessellations exhibited more detail, inferring more resolution and
therefore less attribute uncertainty within the data at that areal unit. By changing the areal

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  103

<a id="p013-b002"></a>

<!-- p013-b002 -->
unit boundary deﬁnitions of an original choropleth map, an uninitiated map viewer may
be able to realise that choropleth boundaries do not represent the only way to separate a
geographic region. Therefore, the value-by-area trustree could potentially be another valid
representation for decision makers to use, one which incorporates uncertainty informa-
tion. Furthermore, Visualisation 3 has the original areal unit boundaries overlaying the
value-by-area trustree, allowing the viewer to determine the extent of choropleth spatial
boundary uncertainty. Both Visualisation 2 and Visualisation 3 use texture and colour
manipulation, boundary manipulation and symbology with legend information, to some
extent. All of these aspects were highly regarded as ‘a way to visualise uncertainty’ by
the survey participants, during the initial background survey questions.

<a id="p013-b003"></a>

<!-- p013-b003 -->
The results showed the other four visualisations proved less viable to express spatial
and attribute uncertainty. Blinking areas was expected to perform well-based on prior
research (Aerts, Clarke, & Keuper, 2003; Evans, 1997; Kardos et al., 2003a), but surpris-
ingly it did not, even though variable timed animations were made available. The most
popular time diﬀerence to change between the original map and the uncertainty display
was shared between 1 and 2 s.

<a id="p013-b004"></a>

<!-- p013-b004 -->
Overall, the survey results showed the techniques to be more eﬀective than all other pre-
vious surveys conducted by the authors. The two previous surveys assessed other visualisa-
tion of uncertainty techniques and failed to result in many techniques assessing more usable
than not. Kardos et al. (2003a) had 3 (map adjacency, blinking areas and texture overlay)
out of 9 techniques assess as usable, whilst Kardos et al. (2003b) had two methods rate at
50% usable (map adjacency and blinking areas). All Visualisations (1–6) presented in this
paper were selected as more usable than not as a means to express uncertainty information.

<a id="p013-b005"></a>

<!-- p013-b005 -->
6.2. Limitations of the survey content and design

<a id="p013-b006"></a>

<!-- p013-b006 -->
This survey was not conducted with other previous visualisation of uncertainty meth-
ods, so there could be bias towards the eﬀectiveness and usefulness of the visualisations,
as they were assessed in isolation. There might also be an unavoidable positive bias
towards the early visualisations because once an initial rating was been set; the other visu-
alisations were constrained to that level of assessment mark for the rest of the survey.
Next, it is possible that survey participants become more familiar with uncertainty visuali-
sations the more times they assess them, and therefore can see their eﬀectiveness better in
the later surveys conducted. This eﬀect has been mitigated somewhat through the on spec
method of sampling for these surveys through the various projects outlined in Section 3,
and including this project: a call is sent out on various mailing lists, and it is assumed that
the participant population select themselves, with no coercing from the survey coordina-
tors. Thus it is reasonable to assume that survey experience bias has been avoided, that the
participant population changes appreciably from survey to survey. Last, it is understood
that Internet surveys may not have a very good response rate. As Klassen and Jacobs
(2001) pointed out, Internet based surveys can yield low response rates, but the Internet
can still provide a better medium than traditional mail surveys.

<a id="p013-b007"></a>

<!-- p013-b007 -->
6.3. Limitations of the visualisation method

<a id="p013-b008"></a>

<!-- p013-b008 -->
The results show that the further the visualisation gets from the original areal unit
boundaries, the less usable it is deemed to be (the eroding of links with reality?), and

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
104  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p014-b002"></a>

<!-- p014-b002 -->
yet more adept at portraying uncertainty. Also, the rigidity of the HoR trustree may over-
power the ability for original information to be seen. In searching for a less rigid alterna-
tive structure that also retains enough cues with the original data to be usable (and this is
currently being researched), an option could be the interpolation of choropleth polygon
centroids to produce a smoothed surface (Martin, 1989). Although this lessens the empha-
sis on geometry that is not based on underlying geography (e.g. the hexagon boundaries of
the trustree; the majority of the choropleth boundaries), it could be argued that a
smoothed surface lends a false quantitative legitimacy to uncertainty values that may mis-
lead the map reader. For the trustree, spatial uncertainty was not deﬁned in its traditional
sense, rather the choropleth spatial boundary uncertainty was dealt with by spreading a
linear choropleth boundary into areal tessellations. This does not imply that the trustree
shows a true measure of spatial uncertainty or accuracy, but communicates a sense of this
through visualisation. The arbitrary nature of the tessellation geometry mirrors the arbi-
trary nature of the choropleth boundaries whilst eﬀecting this communication, so the tech-
nique has value. A smoothed surface would ignore choropleth boundaries altogether, so it
cannot convey spatial uncertainty in this way.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Whatever the means of visualisation, there are sources of data outside of the choropleth
that can be incorporated to reduce attribute and spatial uncertainty. Not all choropleth
boundaries lack spatial determinancy (e.g. rivers, administrative districts); these can be
identiﬁed and used as breaklines to form an abrupt discontinuity in the trustree, smooth
surface or other. Speciﬁc to census data, address point locations (if clustered in certain
areas of the choropleth polygon) can be used to indicate where the data (and the uncer-
tainty that comes with it) should really go, reducing uncertainty diﬀerentially within a
polygon. This is a phenomenon that could be represented visually.

<a id="p014-b004"></a>

<!-- p014-b004 -->
6.4. Other future recommendations and conclusions

<a id="p014-b005"></a>

<!-- p014-b005 -->
Throughout this study, the issue of temporal uncertainty (Tøssebro & Nyga˚rd, 2003)
has been ignored, and is a rich source for future research. In terms of a periodic census,
temporal uncertainty increases with time from a census date, which could be visualised
eﬀectively.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Additional research is needed to incorporate non-expert decision makers in surveys of
potential uncertainty visualisations (particularly those who are non-GIS experts), cur-
rently not addressed within this paper. Presently, all research has been focused on the cre-
ation and development of the trustree and its potential use within the GIS community,
whereas a ﬁnal goal would see such methods become mainstream within real world appli-
cations. Eventually, if uncertainty visualisations do become the norm within decision-
making environments, it could be possible to reduce the severity when a decision maker
selects an outcome using an untrustworthy spatial representation.

<a id="p014-b007"></a>

<!-- p014-b007 -->
Acknowledgements

<a id="p014-b008"></a>

<!-- p014-b008 -->
The authors would like to acknowledge the School of Business at Otago University for
funding and La¨ıd Bouzidi at IAE for hosting the primary author. We would also like to
thank the anonymous referees of this paper for their useful comments. Additional research
was conducted at IAE, Universite´ Jean Moulin Lyon 3, 6 cours Albert Thomas, BP 8242,
69365 Lyon Cedex 08, France.

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106  105

<a id="p015-b002"></a>

<!-- p015-b002 -->
References

<a id="p015-b003"></a>

<!-- p015-b003 -->
Aerts, J. C. J. H., Clarke, K. C., & Keuper, A. D. (2003). Testing popular visualization techniques for
    representing model uncertainty. Cartography and Geographic Information Science, 30, 249–261.

<a id="p015-b004"></a>

<!-- p015-b004 -->
Bell, S. B. M., Diaz, B. M., & Holroyd, F. C. (1989). The HoR quadtree: an optimal structure based on a non-
    square 4-shape. In S. R. Brooks (Ed.), Mathematics in remote sensing. Oxford, Chelmsford: Clarendon Press.

<a id="p015-b005"></a>

<!-- p015-b005 -->
Carr, D. B. (1991). Looking at large data sets using binned data plots. In A. Buja & P. Tukey (Eds.), Computing
    and graphics in statistics (pp. 7–39). New York: Springer-Verlag.

<a id="p015-b006"></a>

<!-- p015-b006 -->
Carr, D. B., Olsen, A. R., & White, D. (1992). Hexagon mosaic maps for display of univariate and bivariate
    geographical data. Cartography and Geographic Information Systems, 19, 228–236.

<a id="p015-b007"></a>

<!-- p015-b007 -->
Davis, T. J., & Keller, C. P. (1997). Modelling and visualizing multiple spatial uncertainties. Computers and
    Geosciences, 23, 397–408.

<a id="p015-b008"></a>

<!-- p015-b008 -->
De Gruijter, J. J., Walvoort, D. J. J., & van Gaans, P. F. M. (1997). Continuous soil maps—a fuzzy set
    approach to bridge the gap between aggregation levels of process and distribution models. Geoderma, 77,
    169–195.

<a id="p015-b009"></a>

<!-- p015-b009 -->
Drecki, I. (2002). Visualisation of uncertainty in geographic data. In W. Shi, P. F. Fisher, & M. F. Goodchild
    (Eds.), Spatial data quality (pp. 140–159). New York: Taylor and Francis.

<a id="p015-b010"></a>

<!-- p015-b010 -->
Ehlschlaeger, C. R., Shortridge, A. M., & Goodchild, M. F. (1997). Visualizing spatial data uncertainty using
    animation. Computers and Geosciences, 23, 387–395.

<a id="p015-b011"></a>

<!-- p015-b011 -->
Evans, B. J. (1997). Dynamic display of spatial data reliability: does it beneﬁt the map user? Computers and
    Geosciences, 23, 409–422.

<a id="p015-b012"></a>

<!-- p015-b012 -->
Fairbairn, D., Andrienko, G., Andrienko, N., Buziek, G., & Dykes, J. (2001). Representation and its relationship
    with cartographic visualization. Cartography and Geographic Information Science, 28, 13–28.

<a id="p015-b013"></a>

<!-- p015-b013 -->
Fineman, M. (1996). The nature of visual illusion. New York: Dover.
Fisher, P. (1994a). Hearing the reliability in classiﬁed remotely sensed images. Cartography and Geographical

<a id="p015-b014"></a>

<!-- p015-b014 -->
Information Systems, 21, 31–36.
Fisher, P. (1994b). Animation and sound for the visualization of uncertain spatial information. In H. M.

<a id="p015-b015"></a>

<!-- p015-b015 -->
Hearnshaw, D. J. Unwin, & Association for Geographic Information (Eds.). Visualization in geographical
    information systems (xv, pp. 24). Chichester, West Sussex, England; New York: Wiley & Sons.
Hengl, T., Walvoort, D. J. J., & Brown, A. (2002). Pixel and colour mixture: GIS techniques for visualisation of
    fuzzyness and uncertainty of natural resource inventories. In G. Hunter (Ed.), Proceedings: International
    symposium on spatial accuracy in natural resources and environmental science 10–12 July 2002, Melbourne,
    Australia (pp. 300–309).
Hunter, G. J., Caetano, M., & Goodchild, M. F. (1995). A methodology for reporting uncertainty in spatial
    database products. Journal of the Urban and Regional Information Systems Association, 7, 11–21.
Kardos, J., Benwell, G. L., & Moore, A. (2005). The visualisation of uncertainty for spatially referenced census
    data using hierarchical tessellations. Transactions in GIS, 9, 19–34.
Kardos, J., Moore, A., & Benwell, G. L. (2005). Exploring the hidden potential of common spatial data models to
    visualize uncertainty. Cartography and Geographic Information Science, 32(4), 359–367.
Kardos, J., Moore, A., & Benwell, G. L. (2003a). Visualising uncertainty in spatially-referenced attribute data
    using hierarchical spatial data structures. In D. Martin, P. Atkinson, & G. Foody (Eds.), GeoComputation
    2003. England: University of Southampton.
Kardos, J., Moore, A., & Benwell, G. L. (2003b). The visualisation of uncertainty in spatially-referenced attribute
    data using TRUSTworthy data structures. In P. Whigham (Ed.), SIRC 2003, Dunedin, New Zealand.
Klassen, R. D., & Jacobs, J. (2001). Experimental comparison of web, electronic and mail survey technologies
    in operations management. Journal of Operations Management, 1, 713–728.
Krygier, J. B. (1994). Sound and geographic visualization. In A. MacEachren & D. R. F. Taylor (Eds.),
    Visualization in the modern cartography (pp. 149–166). New York: Pergamon.
MacEachren, A., Brewer, C. A., & Pickle, L. W. (1998). Visualizing georeferenced data: representing reliability of
    health statistics. Environment and Planning A, 30, 1547–1561.
MacEachren, A., & Kraak, M.-J. (2001). Research challenges in geovisualisation. Cartography and Geographic
    Information Science, 28, 3–12.
MacEachren, A. M. (1992). Visualizing uncertain information. Cartographic Perspective, 13, 10–19.
MacEachren, A. M. (1994). Some truth with maps: A primer on symbolization and design. Washington, DC:
    Association of American Geographers.
MacEachren, A. M. (1995). How maps work: Representation, visualization, and design. New York: Guilford Press.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
106  J. Kardos et al. / Comput., Environ. and Urban Systems 31 (2007) 91–106

<a id="p016-b002"></a>

<!-- p016-b002 -->
Martin, D. (1989). Mapping population data from zone centroid locations. Transactions of the Institute of British
    Geographers, 14, 90–97.

<a id="p016-b003"></a>

<!-- p016-b003 -->
McGranaghan, M. (1993). A cartographic view of spatial data quality. Cartographica, 30, 8–19.
Monmonier, M. (1990). Strategies for the interactive exploration of geographic correlation. In Proceedings of the

<a id="p016-b004"></a>

<!-- p016-b004 -->
4th international symposium on spatial data handling, IGU (pp. 512–521).
Olea, R. A. (1984). Sampling design optimization for spatial functions. Mathematical Geology, 16, 369–392.
Openshaw, S., & Taylor, P. J. (1981). The modiﬁable areal unit problem. In N. Wrigley & R. J. Bennett (Eds.),

<a id="p016-b005"></a>

<!-- p016-b005 -->
Quantitative geography: A British view. London: Routledge and Kegan Paul.
Pang, A. (2001). Visualizing uncertainty in geo-spatial data. Workshop on the intersections between geospatial

<a id="p016-b006"></a>

<!-- p016-b006 -->
information and information technology for the National Academies committee of the Computer Science and
    Telecommunications Board, Arlington, VA (pp. 1–14).
Perkal, J. (1956). On Epsilon Length Bulletin de l’Academie. Polonaise des Sciences, 4, 399–403.
Samet, H. (1990). The design and analysis of spatial data structures. Reading, Mass: Addison-Wesley.
Scott, D. W. (1992). Multivariate density estimation; theory, practice and visualization. New York: Wiley.
Statistics New Zealand (2002). A report on the post-enumeration survey 2001, Wellington, Statistics New Zealand
    (p. 41).
Tobler, W. (1979). Smooth pycnophylactic interpolation for geographical regions. Journal of the American
    Statistical Association, 74, 519–536.
Tøssebro, E., Nyga˚rd, M. (2003). A discrete model for spatial data with temporal uncertainty. In 2nd IASTED
    international conference on information and knowledge sharing, Scottsdale, AZ, USA (pp. 57–68).
Zhang, J., & Goodchild, M. F. (2002). Uncertainty in geographical information. London: Taylor & Francis.

<a id="p016-b007"></a>

<!-- p016-b007 -->
J. Kardos Ph.D. student at the University of Otago, New Zealand and concurrently
     studied at Universite´ Jean Moulin Lyon 3, France. Received a Bachelor of Science in
     Information Science and Land and Spatial Information Studies, plus a Diploma for
     Graduates at Otago University. Research interests in visualising uncertainty in socio-
     economic data.
