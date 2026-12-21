---
id: "ehlschlaeger1997visualizing"
title: "Visualizing Spatial Data Uncertainty Using Animation"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-methods/ehlschlaeger1997visualizing.pdf"
source_sha256: "539aa91d1736ba173562b09c51029cee73852da40081e5c7c895c8c970fcbddc"
extraction_format: 1
---

# Visualizing Spatial Data Uncertainty Using Animation — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Computers% GeosciencesVol. 23, No. 4, pp. 387-395, 1997

<a id="p001-b002"></a>

<!-- p001-b002 -->
Pergamon                                                              0 1997ElsevierScienceLtd. All rights reserved

<a id="p001-b003"></a>

<!-- p001-b003 -->
PII: sOo98-3004(97)oooo5-8             Printed in Great Britain
                                                                             0098-3004/97$17.00+ 0.00

<a id="p001-b004"></a>

<!-- p001-b004 -->
VISUALIZING  SPATIAL DATA UNCERTAINTY                         USING
                                     ANIMATION

<a id="p001-b005"></a>

<!-- p001-b005 -->
CHARLES        R. EHLSCHLAEGER,l ASHTON M. SHORTRIDGE,* and MICHAEL
 ‘Department                                F. GOODCHILD’

<a id="p001-b006"></a>

<!-- p001-b006 -->
of Geography, Hunter College, New York, NY 10021, and ‘NCGIA, University of
                                    California, Santa Barbara, CA 93106

<a id="p001-b007"></a>

<!-- p001-b007 -->
(e-mail: chuck@everest.hunter.cuny.edu)

<a id="p001-b008"></a>

<!-- p001-b008 -->
(Received 4 October 1996; accepted 15 November 1996)

<a id="p001-b009"></a>

<!-- p001-b009 -->
Abstract-This paper examines methodologies for dynamically displaying information about uncer-
tainty. Modeling uncertainty in elevation data results in the generation of dozens or hundreds of realiz-
ations of the elevation surface. Producing animations of these surfaces is an approach to exploratory
data visualization that may assist the researcher in understanding the effect of uncertainty on spatial ap-
plications as well as in communicating the results of the research to a wider audience. A nonlinear
method for interpolation between the surface realizations is introduced which allows for smooth anima-
tion while maintaining the surface characteristics prescribed by the uncertainty model. 0 1997 Elsevier

<a id="p001-b010"></a>

<!-- p001-b010 -->
Science Ltd

<a id="p001-b011"></a>

<!-- p001-b011 -->
Key Words: Animation,       Uncertainty,  Spatial data, Digital elevation model, Optimal route, Random
fields.

<a id="p001-b012"></a>

<!-- p001-b012 -->
lNTRODUCTION                   alizations for the spatial dataset of interest (for
                                                       examples, see Openshaw, 1979; Goodchild, Sun,
Recent research has resulted in several models of      and Yang, 1992; Fisher, 1993a; Ehlschlaeger and
the uncertainty for spatial data and their appli-      Goodchild, 1994b; Ehlschlaeger and Shortridge,
cations (Dettinger and Wilson, 1981; Heuvelink,        1996). Examining these realizations (which may
Burrough, and Stein, 1989; Theobald, 1989;             number in the hundreds) and exploring the simi-
Goodchild, 1992; Goodchild, Sun, and Yang, 1992;       larities and differences between them can be a
Hootsman and van der Wel, 1993; Ehlschlaeger and       major challenge. The authors’ efforts to accomplish
Goodchild, 1994b). A model of uncertainty is often     this prompted an exploration of non-traditional
needed when the data available are too coarse or       forms of cartographic representation, including ani-
generalized for the application. In the example used   mation. A particular problem in the generation of
in this paper, the problem to be solved uses digital   smooth animations from a series of “stills” is the
elevation data with a sampling interval of 30 m, but   creation of intermediate images to blend from one
the only data available have a sampling interval of    still to the next. These intermediate images are criti-
3 arc set, approximately three times more coarse. In   cal for a smooth blending from one realization to
such situations, it is useful to know the uncertainty  the next, but if they lack the statistical character-
that has been introduced by using data that is too     istics of the actual realizations then the animation
coarse for the application. A model of uncertainty     will misrepresent the data and the form is inap-
can provide the answer, if it is capable of simulat-   propriate for analysis or communication.
ing the missing variation; in other words, the range
of possible 30 m DEMs that would be consistent            The following section discusses the goals and
with the available 3 arc set DEM. The parameters       methodology involved in the creation of the simu-
of this model would come, as they do in this paper,    lated surface realizations. The third section covers
from analysis of areas for which both 3 arc set and    the application of surface realizations to a least-cost
30 m DEMs are available for comparison. The situ-      path algorithm, which provides a measure for the
ation is not only theoretical; whereas complete        expected distribution of path costs. The fourth sec-
3 arc set DEM coverage is available for the 48 con-    tion describes the role that animation can play in
tiguous United States, many areas lack 30 m cover-     visualizing uncertainty: the user may develop a bet-
age (for current United States 30 m DEM coverage,      ter understanding for the impact of generalized
see USGS, 1996).                                       spatial data on the outcome of the least-cost path
                                                       algorithm. Then, the fifth section examines concep
   Stochastic approaches to modeling spatial uncer-    tual and practical issues for the interpolation
tainty result in the creation of many potential re-

<a id="p001-b013"></a>

<!-- p001-b013 -->
CAGE0 23.‘Q-C                             387

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
388  C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild

<a id="p002-b002"></a>

<!-- p002-b002 -->
between realizations necessary for generating an        uncorrelated sample points, E is a random variable
animated sequence. Finally, the paper addresses the     with mean 0.0 and variance 1.0 perturbing the re-
contribution animations may make in the analysis        alizations’ standard deviation, and Z(u) is a ran-
and communication of uncertainty in spatial data.       dom field perturbing all points u within the
Animation, if correctly produced, may offer an          realization. The following expressions define the
alternative to the usual examination of tens or hun-    remaining terms:
dreds of static maps during the exploratory phase
of data analysis, or to the usual slides and transpar-  m(m(n)=@pjc T,       (2)
encies developed for a presentation, It is worth in-
vestigating whether animation could provide any         I
additional benefits for uncertainty analysis beyond
simply keeping the audience awake during a presen-          w@(r)) = $p,
tation.
                                                                                 J
POTENTIAL REALIZATIONS OF THE LANDSCAPE
                                                        s2(s2(r=))c J-l ’ S2 (4) T(j) - m(S*T( ,)))’
   The research which resulted in this paper was                         j
primarily concerned with examining the impact of
spatial uncertainty in elevation data upon a corri-        : d,,,, 5 F       IAc u, v c v
dor location algorithm (Church, Loban, and              E
Lombard, 1992). The outcome of this analysis was
a large number of potential realizations of the el-        : Ftd,,,><D,
evation surface and the cost surface. This paper
concentrates on issues of representation, so the the-           : d,,,. 2 D
ory and methodology employed to generate the re-
alizations are covered only briefly here. The                                                                       (5)
interested reader is referred to Ehlschlaeger and
Shortridge (1996) for a more detailed discussion.       where m(m(T)) is the average mean for all
The following paragraphs provide a concise              sets; m(d (T)) is the average variance for all
description of the elevation uncertainty model.         sets; s2cs2 (T)) is the variance of the variances for
                                                        all sets; and Z(u) specifies the random field with
   For the purposes of this paper, we assume that       spatial dependence parameters where u is a point
the corridor location problem to be solved requires     on the random field with a theoretical mean of 0.0
a DEM of 30m sampling interval. However, such           and theoretical variance of 1.0, v is the set of points
data are not always available, and thus we examine      affecting II, v is the spatial autocorrelative effect
the effects of replacing them with coarser 3 arc set    between points tl and v, E,, is a random variable
data, using an error model calibrated in regions for    with a mean of 0.0 and variance of 1.0, d,,” is the
which both are available. We assume that the            distance between u and v, D is the minimum dis-
differences between the two resolutions are consist-    tance of spatial independence, E is the distance
ent between both areas: the area where the problem      decay exponent, and F is a parameter that adds
must be solved, and the area where both datasets        flexibility to the probability distribution function
are available. The relationship between 30 m and        model fitting process. Matching the spatial autocor-
the coarser 3 arc set data may be characterized by      relation using F is important in order to capture
examining the distribution of differences between       the terrain texture observed in the higher resolution
the two datasets at a large number, J, of randomly      dataset (Goodchild, 1986; Theobald, 1989), and
selected spatially uncorrelated locations on the sur-   was implemented as the GRASS command
face. The difference is modeled using the mean and      r.random.surface (Ehlschlaeger and Goodchild,
standard deviation of 96 sets of randomly drawn,        1994a). The result of performing this analysis is a
spatially independent points scattered across the       set of parameters defining the p.d.f. for modeling
surface. Unconditional stochastic simulation can        the uncertainty of the 3 arc set elevation surface:
then be employed to define a probability density
function (p.d.Q The p.d.f. generates random sur-               E(u) = m(u) - 6.57 + (23.53 + 5.06~)Z(u) (6)
faces with a Gaussian distribution matching the
mean and standard deviation observed in the differ-     where D = 4600, E = 0.07, and F = 200 for the
ence maps and is represented by:                        parameters of Z(u). Each surface created from
                                                        these parameters is a potential realization of what
       -0) = m(u) + m@(T)) + (m(s2(r))c)Z(u) (1)        the actual difference surface might be. By adding
                                                        each difference field to the 3 arc set surface, a large
where E(u) is a realization of the higher quality
30 m elevation data using the more generalized
3 arc set data m(u), T is a group of sets of spatially

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Visualizing spatial data uncertainty using animation                           389

<a id="p003-b002"></a>

<!-- p003-b002 -->
collection of alternative, equally probable models of                          method presents route cost information in anima-
the elevation surface is created.                                              tions of cost surface realizations.

<a id="p003-b003"></a>

<!-- p003-b003 -->
The digital elevation models cover a large study                               Using method one, as visualized in CD-Figure 2,
area around Santa Barbara, California, as depicted                             routes were generated connecting the two white
in CD-Figure 1 in the digital version of the paper.                            spheres. This figure portrays the terrain of the study
The 3 arc set dataset, USGS quad Los-Angeles-w,                                area (at a vertical exaggeration of 1.5) draped with
extends from 119-12O”W and from 3435”W. The                                    a representation of the 250 optimal paths. Because
terrain is characterized by mountainous topography                             the density of paths across certain portions of the
extending inland from the Pacific Ocean, punctu-                               test area was so great, displaying each path indivi-
ated by river valleys and narrow coastal plains. A                             dually on the same image was impossible. Instead,
test area several kilometers on each side was                                  we have colored the raster based on the number of
defined within this DEM. It extends from the                                   optimal routes passing through each cell. Out of the
coastal plain at the town of Goleta in the south                               250 realizations, 40 or more optimal paths traveled
across the Santa Ynez mountains to the Santa Ynez                              through blue cells, 20 or more optimal paths
river valley in the north. For the purposes of this                            through red cells, five or more paths through green
paper, we assumed that no 30 m data existed for                                cells, one path through yellow cells, and no optimal
this test area, and that we would have to determine                            paths through gray cells. The white line on the sur-
the location of a path within this area using 30 m                             face outlines the optimal route traced on the orig-
quality data.                                                                  inal 3 arc set dataset, which had a cost of 56,561
                                                                               units. Using the actual 30 m data for the test area,
   Six 30 m datasets outside of the test area were                             the optimal path had a cost of 61,368 and followed
compared to collocated data from the Los-Angeles-                              the red line in CD-Figure 2. The distribution, as
w DEM to develop parameters for the p.d.f. The                                 seen in the histogram in Figure 1 was unimodal; the
p.d.f. was used to generate 250 realizations simulat-                          mean cost of the 250 optimal paths was 64,034
ing 30 m quality elevation data for the test area.                             units with a standard deviation of 2991 units.
These elevation surfaces were processed to create
250 corridor realizations. The next section describes                             Although this information provided a good
how the corridor realizations may be used to                                   measure of expected costs, it left several questions
demonstrate uncertainty in the route location appli-                           unanswered. Since a major goal of spatial data
cation caused by the coarseness of the 3 arc set                               uncertainty research is to understand impacts of
elevation data.                                                                generalized map data on applications, these ques-
                                                                               tions include: Under what conditions does a rea-
            CORRIDOR LOCATION ANALYSIS                                         lized optimal path deviate from the optimal path on
                                                                               the 3 arc set dataset? Whereas it is obvious that the
   Generating accumulated cost surfaces is a two-                              quality of DEM necessarily depends on the choice
step procedure. First, a cost surface for each of the                          of start and stop locations, does the large spatial
250 realizations of the test area elevation datasets                           variability of optimal paths indicate that 3 arc set
was produced. Cost is a function of horizontal dis-                            elevation data are inadequate for determining the
tance, slope (Horn, 1981), and absolute elevation,                             optimal path between these two locations? Method
as calculated for each cell by the following:                                  two attempts to answer these questions through the
                                                                               generation and dynamic visualization of accumu-
  Cosr = 30 + 300 tan(Slope) + max(O, Elev - 400).
                                                                          (7)      36

<a id="p003-b004"></a>

<!-- p003-b004 -->
Second, two locations in the test area were cho-                                 24
sen to be the endpoints for a hypothetical path. For
each of the 250 realizations created in the first step,                             18
an accumulated cost surface was generated. The
value in each cell of the accumulated cost surface                                    6
represents the accumulated cost to travel to this cell
from both of the endpoints across the cost surface                                     26000 58000 6ooOO 62000 64000 66000 68Wl 70000 72OfM
produced in step one (Church, Loban, and
Lombard, 1992). The resulting cost pattern in any                                     Figure 1. Histogram of potential optimal paths.
single realization gives a visual indication of the
degree to which the character of the terrain restricts
the corridor of the least-cost path.

<a id="p003-b005"></a>

<!-- p003-b005 -->
The authors have explored two methods for dis-
playing realization results. The first method, used in
an earlier study, condenses optimal routes from all
realizations into a single, static map. The second

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
390  C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild

<a id="p004-b002"></a>

<!-- p004-b002 -->
lated cost surface realizations, rather than individ-     results and clarifying important points to the scien-
ual optimal paths.
                                                          tific community.
   We refer to each of these realizations as accumu-
lated cost surfaces, because they portray the aggre-      Spatial autocorrelative characteristics can play a
gate cost to travel to any particular cell on the
surface. These surfaces may be preferred to a             significant role in understanding the impact of
simple calculation of the optimal route for a given
elevation realization. In addition to showing a           uncertainty during the research process. This infor-
single specific optimal path, accumulated cost sur-
faces provide a better idea of the general optimal        mation can be especially critical in a spatial appli-
path corridor. By comparing the different patterns
from all of these realizations, the researcher can        cation for which the relative locations of objects are
gain insight into how uncertainty in the spatial data
affects the result of the path algorithm. Although        important (e.g. optimal path routes and viewshed
250 realizations were used to calculate the statistics
of DEM uncertainty for the optimal route problem,         analysis). The video “Random Fields and their use
a maximum of 35 were used in these animations.
                                                          in Representing         Spatial Autocorrelation”
   The colors in both static and dynamic depictions
of these accumulated cost surfaces (see the anima-        (Ehlschlaeger, 1994) communicates the importance
tions in “Optimal Route Movie”, as well as CD-
Fig. 4; both are in the digital version of this paper)    of spatial autocorrelation in representing spatial
attempt to maximize the contrast between the least
expensive optimal route and the most expensive op-        uncertainty. The video includes two animations,
timal route of the accumulated cost surfaces. The
color scheme employed is different from the one           both of which show the impact of potential sea-
used for the path image. The least expensive route
(or routes if multiple paths have the same cost)          level rise on the shoreline of Boston Harbor. The
within a realization are represented by white cells.
Black cells indicate the cells that fall within one per-  first animation, “Ignoring Autocorrelation Movie”,
cent of the least expensive optimal route cost in the
250 realizations. The colors then ramp from black         assumes the uncertainty term has a constant value
through blue and green to yellow (yellow cells have
accumulated costs 10% greater than the least ex-          for each realization. Although the magnitude of
pensive optimal path in the 250 realizations). Gray
cells have costs greater than 10% of that for the op-     error is represented correctly at every cell, the
timal path. The red line encompasses the set of cells
with costs below that of the most expensive optimal       shoreline shapes do not represent potential results.
path, 83,809 units, of any realization.
                                                          The second animation, “Spatial Autocorrelation
   We were interested in determining the effective-
ness of non-traditional methods of visualization for      Included Movie”, incorporates the spatial autocor-
illustrating the impact of uncertainty on the appli-
cation. The following section discusses the methods       relative characteristics of uncertainty. In both ani-
we employed to generate a smooth animation to
accomplish this.                                          mations, the amount of time a section of land

<a id="p004-b003"></a>

<!-- p004-b003 -->
ROLE OF ANIMATION IN VISUALIZING                  remains underwater represents the probability of
             UNCERTAINTY IN SPATIAL DATA
                                                          submergence given a 1.9 m rise in sea level.
   Data visualization may be categorized along a
continuum that stretches throughout the duration          However, the second animation details the effect of
of a research project (DiBiase, 1990). During the
early stages of the work, animation of uncertainty        ocean level rising on contiguous regions (e.g.
can be an invaluable aid for exploratory analysis of
the data. The methodology employed here to gener-         “What is the probability that this road will not be
ate animation sequences did not consume a large
amount of time, so incorporating animations into          covered with water?‘).
this phase is technically feasible. At the opposite
end of the continuum, graphic representations of          The spatial autocorrelative characteristics
the data and analysis can assist in communicating
                                                          described for the second animation movie are used

<a id="p004-b004"></a>

<!-- p004-b004 -->
in the realization for the animation developed in

<a id="p004-b005"></a>

<!-- p004-b005 -->
this study. Each realization possesses different land-

<a id="p004-b006"></a>

<!-- p004-b006 -->
scape elevation values. As a result of the changes to

<a id="p004-b007"></a>

<!-- p004-b007 -->
each elevation surface, the accumulated cost surface

<a id="p004-b008"></a>

<!-- p004-b008 -->
is also unique for each realization. In an attempt to

<a id="p004-b009"></a>

<!-- p004-b009 -->
portray both simultaneously, the main approach

<a id="p004-b010"></a>

<!-- p004-b010 -->
adopted in this paper employed a 2.5-dimensional

<a id="p004-b011"></a>

<!-- p004-b011 -->
perspective view of the test area with the accumu-

<a id="p004-b012"></a>

<!-- p004-b012 -->
lated cost surface draped over the elevation surface.

<a id="p004-b013"></a>

<!-- p004-b013 -->
Although visually appealing, the use of the perspec-

<a id="p004-b014"></a>

<!-- p004-b014 -->
tive view is not immune from criticism because of

<a id="p004-b015"></a>

<!-- p004-b015 -->
the problems of displaying three-dimensional data

<a id="p004-b016"></a>

<!-- p004-b016 -->
on a flat, two-dimensional screen. People may have

<a id="p004-b017"></a>

<!-- p004-b017 -->
trouble perceiving perspective models (due to distor-

<a id="p004-b018"></a>

<!-- p004-b018 -->
tion and obscured sections) and gathering useful in-

<a id="p004-b019"></a>

<!-- p004-b019 -->
formation from them (Dorling and Openshaw,

<a id="p004-b020"></a>

<!-- p004-b020 -->
1992). Therefore, for comparative purposes, a 2-D

<a id="p004-b021"></a>

<!-- p004-b021 -->
animation using elevation contours to portray the

<a id="p004-b022"></a>

<!-- p004-b022 -->
terrain was produced; it is viewable at the main ani-

<a id="p004-b023"></a>

<!-- p004-b023 -->
mation page. In either instance, however, the goal

<a id="p004-b024"></a>

<!-- p004-b024 -->
of the visualization is not to provide precise render-

<a id="p004-b025"></a>

<!-- p004-b025 -->
ing of the detail of a single scene, but to promote

<a id="p004-b026"></a>

<!-- p004-b026 -->
understanding of the magnitude of change between

<a id="p004-b027"></a>

<!-- p004-b027 -->
images.

<a id="p004-b028"></a>

<!-- p004-b028 -->
The spatial pattern of any single realization is not

<a id="p004-b029"></a>

<!-- p004-b029 -->
of particular interest, for no single realization is

<a id="p004-b030"></a>

<!-- p004-b030 -->
more likely than any other to approximate the

<a id="p004-b031"></a>

<!-- p004-b031 -->
actual elevation surface. Instead, more interesting

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Visualizing spatial data uncertainty using animation     391

<a id="p005-b002"></a>

<!-- p005-b002 -->
information may be gleaned from the details of the       routes on the realizations of the fine resolution
relationships between the realizations. The changes      30 m DEM are approximately 12% more expensive
in the width and route of the corridor illustrate the    than the optimal route on the coarse resolution
impact of uncertainty. If there is little change from    3 arc set DEM. The viewer will also notice realiz-
one realization to another, one can be fairly certain    ations for which the optimal path shifts to a dra-
that the least-cost path lies along a well-defined cor-  matically new location. The animation makes it
ridor. On the other hand, if change is dramatic, and     clear that there is no simple relationship between
a variety of differing corridors are suggested, then     the optimal routes on different realizations, or
error in the spatial data has translated into a great    between the optimal routes computed at different
deal of uncertainty in the application. Much can be      spatial resolutions. Some-fine resolution optimal
gleaned from comparing static images of multiple         paths are similar to the coarse-resolution optimum,
realizations, but developing an implicit understand-     but some are different. Clearly, the uncertainty
ing of the changes between each image can be time        introduced by resorting to coarse resolution data is
consuming. Researchers may benefit from the              propagated and amplified in the optimal routes. To
ability of animation to depict dynamically the           answer the two questions posed earlier, the anima-
range of uncertainty inherent in their data; they        tions demonstrate that there are no simple relation-
may spot relationships in the data, identify             ships between optimal paths at the two resolutions;
errors in their assumptions, or consider new             and coarse-resolution data are indeed inadequate
directions for research (Fisher, 1993b; van der          for the original purpose of finding an optimal path
Wel, Hootsmans, and Ormeling, 1994). The par-            between the two endpoints originally chosen.
ticular animation method employed may affect
how the viewer perceives the data and the re-               Although the animations in this study show a
lationships between variables. Although this work        particular situation for which uncertainty in coarse
does not address the impact of various anima-            data renders that data inadequate, conditions in
tion techniques on viewer perception, it does pre-       other situations may be such that uncertainty does
sent a method of interpolation which avoids              not invalidate the same coarse dataset. For
smoothing the intermediate images.                       example, CD-Figure 5 in the digital version of the
                                                         paper illustrates optimal paths between two
   Another role for animation during the explora-        different endpoints using the same cost equation
tory phase of research is the generation of ad-          and the same 250 surface realizations (graphic rep-
ditional information about the uncertainty of data       resentation is the same as for Fig. 2). The spatial
and how data uncertainty affects the application.        distribution of these optimal paths demonstrates
The process of interpolation employed here creates       that there is little difference between corridor sol-
a large number of statistically valid dependent re-      utions for the second set of endpoints. In this
alizations. Animating these images provides a natu-      instance, 3 arc set data is adequate.
ral way to view this massive influx of data in a
time-effective manner (Dorling, 1992). Viewers also         PRODUCING ANIMATIONS OF UNCERTAINTY
see the simultaneous movement of elevation and
accumulated cost surface, providing greater under-          The production of animations is not technically
standing for that relationship. As mentioned in the      difficult. By stringing together a sequence of realiz-
reviews section, there were two questions we wished      ations and smoothing the transitions between them,
to answer with this animation: Under what con-           one can readily create an animated sequence of
ditions does a realized optimal path deviate from        images using current technology and public domain
the 3 arc set optimal path? And, does the large          software. Significant theoretical issues arise, how--
spatial variability of optimal paths indicate that       ever, in developing the interpolation method and
3 arc set datasets are inadequate for determining        calibrating the frame sequencing. This section con-
the optimal path between these two locations? The        centrates on these factors.
animation in this study, “Optimal Route Movie”,
helps to answer these questions.                            A central issue for the production of a smooth
                                                         animation is the generation of intermediate images
   Observing the animation, the viewer may notice        to ensure that the transition between images is
several factors. The most obvious is that optimal        gentle and cohesive (MacEachren and DiBiase,
paths often change location and cost for reasons         1991). Allowing for a transition permits the viewer
not easily perceived simply by viewing the elevation     to see the magnitude and pattern of the differences
surface. Although the overall shape of the 3 arc set     in elevation and cost surface between the realiz-
dataset does not change, many smaller ridges and         ations. These intermediate images are interpolations
valleys appear and disappear within the realiz-          between the original realizations; we generated eight
ations. By comparing the images of the 3 arc set         interpolated images between each of the 35 realiz-
dataset and the 30 m dataset side-by-side, one           ations to develop a smooth transition, Nearly 90
notices that the 3 arc set dataset is missing many       percent of the frames in the animation, then, are
ridges and valleys apparent in the 30 m data. This       not original realizations; they are interpolated
missing terrain texture is apparently why optimal

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
392                              C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild

<a id="p006-b002"></a>

<!-- p006-b002 -->
Realization #I   - - - -------------~-.            olation results in intermediate images with different
                      ---,t-A-_,--__-I-___-.            characteristics than the independent realizations
     Realization#6                                      they tie together. Mean uncertainty is modeled cor-
                      -_-,-A---,---_--__--_             rectly, but variance of uncertainty is lower for the
             Seconds                                    linearly interpolated images. And, the spatial auto-
                                                        correlative characteristics of uncertainty are also
                                                        not representative. A nonlinear interpolation pre-
                                                        sented here solves this problem. The following
                                                        equations are used to interpolate between indepen-
                                                        dent realizations in “Optimal Route Movie”:
                      --__--_----- _-_ --_
                      --Y--r--------- 0__________________

<a id="p006-b003"></a>

<!-- p006-b003 -->
8            16  24

<a id="p006-b004"></a>

<!-- p006-b004 -->
&,.,=e~cos(~)+eYsin(~).             Osis 1 (8)

<a id="p006-b005"></a>

<!-- p006-b005 -->
where li,? is an “interpolated” random value

<a id="p006-b006"></a>

<!-- p006-b006 -->
between random values E, and cy with a mean of
                                                        0.0 and standard deviation of 1.0; and:

<a id="p006-b007"></a>

<!-- p006-b007 -->
Realization #3 - - -

<a id="p006-b008"></a>

<!-- p006-b008 -->
Z:,,(u)=Z~Y(u)cos(~)+ZY(u)sin(~),   Osis 1

<a id="p006-b009"></a>

<!-- p006-b009 -->
Figure 2. Timelines of animations: upper from “Optimal                                                                     (9)
Route Movie”, lower from “Spatial Autocorrelation
                                                        where Z:,(u) is an “interpolated” surface between
                             Included”.                 surfaces Z*(u) and Z,,(u), with every point having a
                                                        mean of 0.0 and a standard deviation of 1.0. We
images. In Figure 2 the upper timeline represents       draw attention to the word “interpolated” because
the animation sequence for “Optimal Route               we are trying to create values of Z:,,.(u) and E:.)
Movie”. The horizontal lines represent independent      that are appropriate for our p.d.f. and have values
realizations. The dark line represents the flow of      similar to nearby values of i. In place of a formal
“Optimal Route Movie”. Although there are only          proof, imagine the two endpoints x and y as or-
35 independent realizations, the 61 set animation       thogonal unit vectors. Since each vector in E;., and
portrays 306 different realizations of the optimal      Z’,,,(u) has a mean of 0.0 and standard deviation
path.                                                   of 1.0, we can retain their statistical properties by
                                                        locating intermediate realizations along a circle
   For this study of uncertainty, the statistical and   between them centered at the origin (which explains
spatial characteristics of the interpolated surfaces    the sin0 and cos() functions). By using the func-
must match the error model, or the resulting anima-     tions for ei,,. and Z:,+(u), interpolations of indepen-
tion will become a misleading visualization tool,       dent realizations are also (dependent) realizations in
or at least it will be much more difficult to           their own right. Since these interpolated images are
achieve desired results. For example, “Spatial          valid representations of the surface, the employ-
Autocorrelation Included Movie” used a linear in-       ment of the nonlinear function allows one to gener-
terpolation for the transitions. In order for the       ate visually accurate animations.
viewer to best view actual realizations, the authors
developed the lower timeline in Figure 2. The dark                                CONCLUSION
line represents the flow of the “SAI Movie”, with
the horizontal sections representing pauses in the         This paper presents a method for developing ani-
animation flow for 2 set at each independent realiz-    mations from realizations of a surface. By viewing
ation. Between each independent realization, the di-    the dynamic transformations of the surface, the
agonal lines represent intermediate frames              viewer can gain an understanding for the role that
morphing from one realization to the next. Because      uncertainty plays in the spatial outcome of the
these intermediate frames were not independent re-      analysis. The nonlinear interpolation method pre-
alizations, the goal of the “SAI Movie” was to          sented here maintains the equivalence of the inter-
allow half the time to be spent showing actual re-      mediate images to the distribution from which the
alizations, while the other half created a transition   independent realizations are drawn. The resulting
between realizations. Therefore, the animation was      frames exhibit the proper statistical characteristics
only able to show 29 realizations in 113 sec. In ad-    and are a valid means for visualizing uncertainty.
dition to only half of the time being spent viewing     The utility of these animations is perhaps greatest
realizations, terrain motion did not provide accu-      for exploratory analysis. The images are visually
rate visual clues of uncertainty in terrain esti-       complex, and more general audiences may find
mation.                                                 them most useful for a quick qualitative impression
                                                        of the magnitude of uncertainty.
   The interpolation method is clearly important for
animations of stochastic surfaces. Linear interp-

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Visualizing spatial data uncertainty using animation                                            393

<a id="p007-b002"></a>

<!-- p007-b002 -->
Viewing animations of spatial data uncertainty as                            REFERENCES
they affect applications also provides a good mech-
anism to facilitate visual perception of the probabil-        Beard, K., Buttenfield, B., and Clapham, S., 1991,
istic nature of uncertainty (Beard, Buttenfield, and
Clapham, 1991). In a deterministic world, we expect           NCGIA research initiative 7: visualization of spatial
answers to questions such as: “How long will the
optimal route be?” or “Where are the possible lo-             data quality: NCGIA Technical Paper 91-26, Santa
cations of optimal routes?“. Probabilistically, we
may never know what the actual answers will be                Barbara, California, 222 p.
with generalized datasets, but we may learn what
factors will determine the actual answers and how             Brown, B., 1992, SG3d, supporting information: U.S.
the actual answers relate to the information that is
unavailable. And, on occasions, we will learn that            Army Corps of Engineers, Construction Engineering
generalized data may be useful for meeting the
needs of specific applications requesting precise             Research Lab. Technical Paper, Champaign, Illinois,
data.
                                                              14 p.
   Several directions present themselves for further
exploration. This example is simple, as complex               Church, R. L., Loban, S. R., and Lombard, K., 1992, An
interactions go. The researcher is confronted with
only one independent variable, that being elevation,          interface for exploring spatial alternatives for a corri-
and one dependent variable, that being the cost sur-
face. Many spatial applications involve considerably          dor location problem: Computers & Geosciences, v. 18,
more inputs. Extending the methodology presented
here may produce a method for visualizing the role            no. 8, p. 1095-l 105.
uncertainty plays for each input layer individually
upon the outcome of the analysis. This research               Dettinger, M. D., and Wilson, J. L., 1981, First order
focused primarily upon the interpolation method,
but frame rate and duration are other key technical           analysis of uncertainty in numerical models of ground-
factors which affect perception of the animation.
These were examined in earlier work on the Boston             water flow: part 1: mathematical development: Water
Harbor data, but relationships between all three
factors merit continued exploration. Additional               Resources Research, v. 17, no. 1, p. 149-161.
research is also warranted to assess the relative ease
(or difficulty) people have in making sense of ani-           DiBiase, D., 1990, Visualization in the earth sciences: Bull.
mations of abstract concepts like uncertainty (see
Evans, 1996 for current research into viewers’ per-           College of Earth and Mineral Sciences, Pennsylvania
ception of simultaneous displays of spatial data and
their associated reliability). This direction is es-          State Univ., v. 59, no. 2, p. 13-18.
pecially important for understanding the role for
animations of uncertainty to communicate results              Dorling, D., 1992, Stretching space and splicing time:
to the community. Understanding how people per-
ceive spatial user animation representations should           from cartographic animation to interactive visualiz-
provide a stronger basis for developing more effec-
tive animations.                                              ation: Cartography and Geographic Information

<a id="p007-b003"></a>

<!-- p007-b003 -->
The implementation of the nonlinear interp-                Systems, v. 19, no. 4, p. 215-227.
olation method allows for the portrayal of uncer-
tainty as the image shifts smoothly through a series          Dorling, D., and Openshaw, S., 1992, Using computer ani-
of realizations. The resulting animation is a com-
plex visualization tool for perception of a complex           mation to visualize space-time patterns: Environment
spatial phenomenon. Dynamic visualization may
prove valuable for developing understanding and               & Planning B, v. 19, p. 639-650.
appreciation for the role data uncertainty plays in
spatial analysis.                                             Ehlschlaeger, C. R., 1994. Random fields and their use in

<a id="p007-b004"></a>

<!-- p007-b004 -->
representing spatial autocorrelation: Unpubl.

<a id="p007-b005"></a>

<!-- p007-b005 -->
Videotape, NCGIA, Santa Barbara, California.

<a id="p007-b006"></a>

<!-- p007-b006 -->
Ehlschlaeger, C. R., and Goodchild, M. F., 1994a,

<a id="p007-b007"></a>

<!-- p007-b007 -->
Uncertainty in spatial data: defining, visualizing, and

<a id="p007-b008"></a>

<!-- p007-b008 -->
managing data errors: Proc. GIS/LIS ‘94, Phoenix,

<a id="p007-b009"></a>

<!-- p007-b009 -->
Arizona, p. 246-253, LINK < http://everest.hunter.

<a id="p007-b010"></a>

<!-- p007-b010 -->
cuny.edu/-chuck/gislis,igislis.html> .

<a id="p007-b011"></a>

<!-- p007-b011 -->
Ehlschlaeger, C. R., and Goodchild, M. F.. 1994b,

<a id="p007-b012"></a>

<!-- p007-b012 -->
Dealing with uncertainty in categorical coverage maps:

<a id="p007-b013"></a>

<!-- p007-b013 -->
defining, visualizing, and managing data errors: Proc.,

<a id="p007-b014"></a>

<!-- p007-b014 -->
Workshop on GIS, Conference on Information and

<a id="p007-b015"></a>

<!-- p007-b015 -->
Knowledge Management, Gaithersburg, p. 86-91,

<a id="p007-b016"></a>

<!-- p007-b016 -->
LINK: < http://everest.hunter.cuny.edu/ N chuck/acm/

<a id="p007-b017"></a>

<!-- p007-b017 -->
paper.html >

<a id="p007-b018"></a>

<!-- p007-b018 -->
Ehlschlaeger, C., and Shortridge, A., 1996, Modeling el-

<a id="p007-b019"></a>

<!-- p007-b019 -->
evation uncertainty in geographical analysis: Proc.

<a id="p007-b020"></a>

<!-- p007-b020 -->
Spatial Data Handling ‘96, Delft, The Netherlands, v.

<a id="p007-b021"></a>

<!-- p007-b021 -->
2, p. 9B.15-9B.25, LINK: < http://everest.hunter.

<a id="p007-b022"></a>

<!-- p007-b022 -->
cuny.edu/ - chuck/SDH96/paper.html>

<a id="p007-b023"></a>

<!-- p007-b023 -->
Evans, B. J., 1996, Cartographic display of data-reliability:

<a id="p007-b024"></a>

<!-- p007-b024 -->
does it benefit the map user?: ICA Comission on

<a id="p007-b025"></a>

<!-- p007-b025 -->
Visualization Working Papers, LINK: <http://

<a id="p007-b026"></a>

<!-- p007-b026 -->
www.gis.psu.edu/ica/icavis/Evans/Evans.html    > (also

<a id="p007-b027"></a>

<!-- p007-b027 -->
see this issue).

<a id="p007-b028"></a>

<!-- p007-b028 -->
Fisher, P. F., 1993a, Algorithm and implementation uncer-

<a id="p007-b029"></a>

<!-- p007-b029 -->
tainty in viewshed analysis: Intern. Jour. Geographical

<a id="p007-b030"></a>

<!-- p007-b030 -->
Information Systems, v. 7, no. 4, p. 331-347.

<a id="p007-b031"></a>

<!-- p007-b031 -->
Fisher, P. F., 1993b, Visualizing uncertainty in soil maps

<a id="p007-b032"></a>

<!-- p007-b032 -->
by animation: Cartographica, v. 30, no. 2, p. 20-27.

<a id="p007-b033"></a>

<!-- p007-b033 -->
Goodchild, M. F., 1986, Spatial autocorrelation:

<a id="p007-b034"></a>

<!-- p007-b034 -->
CATMOG 47, Geo Books, Norwich, 57 p.

<a id="p007-b035"></a>

<!-- p007-b035 -->
Goodchild, M. F., 1992, Geographical data modeling:

<a id="p007-b036"></a>

<!-- p007-b036 -->
Computers & Geosciences, v. 18, no. 4, p. 401-408.

<a id="p007-b037"></a>

<!-- p007-b037 -->
Goodchild, M. F., Sun. G., and Yang, S., 1992,

<a id="p007-b038"></a>

<!-- p007-b038 -->
Development and test of an error model for categori-

<a id="p007-b039"></a>

<!-- p007-b039 -->
cal data: Intern. Jour. Geographical Information

<a id="p007-b040"></a>

<!-- p007-b040 -->
Systems, v. 6, no. 2, p. 87-104.

<a id="p007-b041"></a>

<!-- p007-b041 -->
Acknowledgmenrs-We  thank Alan MacEachren and                 Heuvelink, G. B. M., Burrough, P. A., and Stein, A.,

<a id="p007-b042"></a>

<!-- p007-b042 -->
Menno-Jan Kraak for their suggestions on this paper and       1989, Propagation of errors in spatial modelling with

<a id="p007-b043"></a>

<!-- p007-b043 -->
for the hard work they put in to make this special visualiz-  GIS: Intern. Jour. Geonranhical Information Systems.

<a id="p007-b044"></a>

<!-- p007-b044 -->
ation issue. In addition, the paper benefited from the con-   v. 3, no. 4, p. 303-322. - -

<a id="p007-b045"></a>

<!-- p007-b045 -->
structive and thoughtful comments of an anonymous             Hootsman, R., and van der Wel, F., 1993, Detection and

<a id="p007-b046"></a>

<!-- p007-b046 -->
reviewer.                                                     visualization of ambiguity and fuzziness in composite

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
394  C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild

<a id="p008-b002"></a>

<!-- p008-b002 -->
spatial datasets: Proc. EGIS (1993) Genoa, Italy., p_.  Theobald, D. M., 1989, Accuracy and bias issues in sur-
     1035-1046.
Horn, B. K. P., 1981, Hill shading and the reflectance      face representation, in Goodchild, M. F., and Gopal,
    map: Proc. IEEE, v. 69, no. 1, p. 14-47.
MacEachren, A. M., and DiBiase, D., 1991, Animated          S., eds., Accuracy of Spatial Databases: Taylor &
    maps of aggregate data: conceptual and practical pro-
    blems: Cartography and Geographic Information           Francis, London, p. 99-106.
    Systems, v. 18, no. 4, p. 221-229.
Openshaw, S., 1979, A methodology for using models for      USGS (1996) USGS 7.5 Minute DEM Coverage,
    planning purposes: Environment and Planning, v. 11,
    p. 879-896.                                             LINK:             < http://www-nmd.er.usgs.gov/metadata/7.5

<a id="p008-b003"></a>

<!-- p008-b003 -->
dem.html >

<a id="p008-b004"></a>

<!-- p008-b004 -->
van der Wel, F. J., Hootsmans, R. M., and Onneling, F.,

<a id="p008-b005"></a>

<!-- p008-b005 -->
1994, Visualization of data quality, in MacEachren, A.

<a id="p008-b006"></a>

<!-- p008-b006 -->
M., and Taylor, D. R. F., eds., Visualization in Modern

<a id="p008-b007"></a>

<!-- p008-b007 -->
Cartography: Pergamon, New York, p. 313-33 I.

<a id="p008-b008"></a>

<!-- p008-b008 -->
APPENDIX I

<a id="p008-b009"></a>

<!-- p008-b009 -->
Movies From: Visualizing Spatial Data Uncertainty
                                                                               Using Animation

<a id="p008-b010"></a>

<!-- p008-b010 -->
Four different animations illustrate many of the issues brought up in “Visualizing Spatial Data Uncertainty Using
Animation”. They are available in the digital version of this paper. The first two animations are from the video:
“Random Fields and their use in Representing Spatial Autocorrelation” (Ehlschlaeger, 1994). They are designed to com-
municate the importance of spatial autocorrelation. The third animation (a set of animations) shows different realiz-
ations of l-Degree DEM (3 arc set resolution) at 7.5’ DEM (30 m resolution) level quality 2.5-D surfaces with Optimal
Path solutions for that realization draped over them. Vertical resolution is exaggerated 1.5 times in all animations. See
the main text for a complete description of each movie. An alternative to perspective terrain views is provided by the
fourth animation. It uses dynamically changing contour lines to portray alterations in elevation between realizations.

<a id="p008-b011"></a>

<!-- p008-b011 -->
In order to facilitate the viewing of the movies, we have generated mpeg and quicktime versions of the animations.
There are various options depending on whether the user wishes to view a glimpse of each movie, or a longer version.
We have also created a version of the third animation with only two interpolations between realizations instead of eight.
This version shows three times as many independent realizations in the same time period, but it is more difficult to see
uncertainty effects in the DEM clearly, since the transition between images is less smooth.

<a id="p008-b012"></a>

<!-- p008-b012 -->
In the digital version, users may click on the file size (e.g. 2.4 megs) to retrieve the animation. Files should work well
using the appropriate Unix workstation software. On PCs, large .mov files will not load properly in QT for Windows 2.1
using a 486 at 66 mHz w/ 16 megs of RAM running Windows for Workgroups 3.11. The same computer can show .mpg
files using Net Toob (downloadable at < http://www.nettoob.com/ >).

<a id="p008-b013"></a>

<!-- p008-b013 -->
Ignoring Spatial Autocorrelation                       Quick Peek             Quicktime   Long Version    Quicktime
Spatial Autocorrelation Included                                              (.mov)                      (.mov)
                                                       W-w                                Mpeg
Optimal Route, 8 interpolations between realizations   (.mpg)                 0.4 megs   (mpg)            1.1 megs
Optimal Route, 2 interpolations between realizations                          0.5 megs
Optimal Route, 8 interpolations between realizations,  1.2 megs                          4.6 megs         7.2 megs
contour lines representing elevation                   1.3 megs               1.9 megs   3.0 megs         2.4 megs
                                                       10 Realizations        0.7 megs   35 Realizations
                                                                              8.9 megs
                                                       2.4 megs                          8.9 megs
                                                       I .4 megs                         5.0 megs

<a id="p008-b014"></a>

<!-- p008-b014 -->
APPENDIX II
                                                          Procedure

<a id="p008-b015"></a>

<!-- p008-b015 -->
Here is a step-by-step procedure to generate the potential realizations and animation in this paper. A Silicon Graphics

<a id="p008-b016"></a>

<!-- p008-b016 -->
workstation running IRIS 5.3 and GRASS 4.1 with SG3d (Brown, 1992) were used for this project. Shell scripts are

<a id="p008-b017"></a>

<!-- p008-b017 -->
available at the link: c: http://everest.hunter.cuny/Nchuck/CGFinal/pa~r.htm  >

<a id="p008-b018"></a>

<!-- p008-b018 -->
1. Randomly determine 250 samples of independent random points from the 3 arc set dataset using makeInd.csh

<a id="p008-b019"></a>

<!-- p008-b019 -->
2. Develop statistics from these points by comparing the difference between the 3 arc set dataset and available 30 m
data.

<a id="p008-b020"></a>

<!-- p008-b020 -->
3. Find the parameters that best fit the random surface model by fitting the difference of 3 arc set data to available 30 m
data. So far, every time the random surface model parameters D, E, and F were used to describe the p.d.f., the 3-D
solution space was valley shaped. The following shell scripts test various combinations of model parameters, moving
closer to the optimal combination: mCl.csh, mC2.csh, mC3.csh, mC4xsh. The goal of each shell script was to test 27
locations surrounding the best solution identified by that stage in the analysis. If a better solution was found, the next

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Visualizing spatial data uncertainty using animation                                                      395

<a id="p009-b002"></a>

<!-- p009-b002 -->
shell script would choose locations around the new optimal parameters. Otherwise, the next shell script would test 27
locations closer to the previous optimal solution.

<a id="p009-b003"></a>

<!-- p009-b003 -->
4. Employ the spatial statistical parameters from step 3 to generate 250 realizations using mukeVis.csh.

<a id="p009-b004"></a>

<!-- p009-b004 -->
5. Build nonlinear interpolations between realizations. Building an interpolation between realizations takes less time than
building the random surface. mukeInterp.csh

<a id="p009-b005"></a>

<!-- p009-b005 -->
6. (Optional) Check to see that interpolations of random surfaces have similar statistical and spatial statistical character-
istics as the original realizations. checkInterp.csh, InterpSSrxt.

<a id="p009-b006"></a>

<!-- p009-b006 -->
7. Generate optimal path for 3 arc set data and render it. Generate optimal path for 30 m data in the study area and

<a id="p009-b007"></a>

<!-- p009-b007 -->
render it. In an actual application, this data would not be available. But, it is important to check and determine
whether results meet expectations. visDred.csh, visDEM.csh.

<a id="p009-b008"></a>

<!-- p009-b008 -->
8. Determine range of optimum path values. Load data into spreadsheet for histogram. Develop color scheme to demon-
strate this range, and the color scheme to all the realizations. describeLCP.csh, makeColor.csh.

<a id="p009-b009"></a>

<!-- p009-b009 -->
9. Generate the script that runs the animation creation software. Finally, run the animation creation software script.
mMovieCsh.csh, makeMovie.csh
