---
id: "ma2026reframing"
title: "Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/ma2026reframing.pdf"
source_sha256: "b8561f51feae058031a5ba9bcefff6c96b5f70948ea2286820833517d0d81e23"
extraction_format: 1
---

# Reframing Spatial Uncertainty Visualisation with a Layered Grammar of Graphics — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
arXiv:2610.40258v1 [stat.CO] 29 Oct 2026  REFRAMING SPATIAL UNCERTAINTY VISUALISATION WITH A
                                                          LAYERED GRAMMAR OF GRAPHICS

<a id="p001-b002"></a>

<!-- p001-b002 -->
A PREPRINT

<a id="p001-b003"></a>

<!-- p001-b003 -->
Maggie Xueqi Ma
                                                                         Research School of Finance, Actuarial Studies and Statistics

<a id="p001-b004"></a>

<!-- p001-b004 -->
Australian National University
                                                                                                    Canberra, 2000

<a id="p001-b005"></a>

<!-- p001-b005 -->
Weihao Li
                                                                         Research School of Finance, Actuarial Studies and Statistics

<a id="p001-b006"></a>

<!-- p001-b006 -->
Australian National University
                                                                                                    Canberra, 2000

<a id="p001-b007"></a>

<!-- p001-b007 -->
Quan Vu
                                                                                       School of Mathematics and Statistics

<a id="p001-b008"></a>

<!-- p001-b008 -->
University of Sydney
                                                                                                     Sydney, 2006

<a id="p001-b009"></a>

<!-- p001-b009 -->
Francis Hui
                                                                         Research School of Finance, Actuarial Studies and Statistics

<a id="p001-b010"></a>

<!-- p001-b010 -->
Australian National University
                                                                                                    Canberra, 2000

<a id="p001-b011"></a>

<!-- p001-b011 -->
Emi Tanaka
                                                                         Research School of Finance, Actuarial Studies and Statistics

<a id="p001-b012"></a>

<!-- p001-b012 -->
Australian National University
                                                                                                    Canberra, 2000

<a id="p001-b013"></a>

<!-- p001-b013 -->
emi.tanaka@anu.edu.au

<a id="p001-b014"></a>

<!-- p001-b014 -->
October 30, 2026

<a id="p001-b015"></a>

<!-- p001-b015 -->
ABSTRACT

<a id="p001-b016"></a>

<!-- p001-b016 -->
Communicating both estimated values and their associated uncertainties presents a particular chal-
                                                 lenge in spatial visualisation because spatial coordinates already occupy the primary visual channels,
                                                 leaving relatively few channels available for encoding uncertainty alongside the estimated values. A
                                                 range of visualisation techniques has been developed to address this challenge, including bivariate
                                                 choropleth maps, pixel maps, and glyph maps. However, existing implementations typically treat
                                                 these techniques as dedicated visualisations rather than expressing them through the composable
                                                 elements of a grammar of graphics. We reframe uncertainty visualisation as an extension of the
                                                 layered grammar of graphics, allowing uncertainty-speciﬁc representations to be composed, cus-

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p002-b002"></a>

<!-- p002-b002 -->
tomised, and extended alongside other graphical components. We demonstrate this perspective by
           integrating uncertainty visualisation into the layered architecture of ggplot2, accommodating these
           techniques while also motivating new approaches such as the dual map for selective attention be-
           tween estimated values and their associated uncertainties. We implement the framework in the R
           package ggincerta and demonstrate its application through three case studies.

<a id="p002-b003"></a>

<!-- p002-b003 -->
Keywords data visualisation • ggplot2 • glyph map • areal data • bivariate palette

<a id="p002-b004"></a>

<!-- p002-b004 -->
1 Introduction

<a id="p002-b005"></a>

<!-- p002-b005 -->
Visualisation of spatial data is a fundamental component of spatial analysis and communication, enabling the explo-
ration, interpretation, and dissemination of spatial information. However, spatial data are often subject to various
forms of uncertainty arising from measurement error, sampling, modelling, and other sources (Li et al. 2018). Effec-
tively visualising this uncertainty alongside estimated values is crucial for supporting informed decision-making and
fostering a deeper understanding of spatial phenomena (MacEachren 1992, Kinkeldey et al. 2017).

<a id="p002-b006"></a>

<!-- p002-b006 -->
Producing a visualisation involves two related considerations: selecting an appropriate visualisation method and choos-
ing a tool to implement it. For the former, one of the most straightforward approaches is to display uncertainty in a
separate plot alongside the estimated values, as shown in Figure 1. However, such displays may lead viewers to over-
look or underestimate uncertainty and make it difﬁcult to perceive joint patterns between the estimated value and its
associated uncertainty (Correll et al. 2018).

<a id="p002-b007"></a>

<!-- p002-b007 -->
Value        Uncertainty

<a id="p002-b008"></a>

<!-- p002-b008 -->
low                           low

<a id="p002-b009"></a>

<!-- p002-b009 -->
medium

<a id="p002-b010"></a>

<!-- p002-b010 -->
high  high

<a id="p002-b011"></a>

<!-- p002-b011 -->
Figure 1: Juxtaposed visualisation of estimated values and uncertainty for the North Carolina data. Estimated values
are shown in the main choropleth map, while uncertainty is displayed separately in the smaller adjacent map.

<a id="p002-b012"></a>

<!-- p002-b012 -->
We focus primarily on areal data in this paper, although some methods may also be applicable to other spatial data
settings, including geostatistical (point-referenced) data (Cressie 2015). In an areal data setting, space is typically
partitioned into a ﬁnite set of discrete units, such as administrative regions, with attribute values measured, estimated,
or reported at the level of these units (Banerjee et al. 2014). A central concern is therefore how to represent and
communicate both these regional attribute values and their associated uncertainty.

<a id="p002-b013"></a>

<!-- p002-b013 -->
Integrating uncertainty directly into the same view provides a natural alternative, but introduces additional challenges.
In spatial maps, geographic location and areal extent already occupy key visual attributes commonly used in statisti-
cal graphics, including horizontal and vertical position and area. This leaves fewer options for encoding additional
variables such as uncertainty. Beyond this encoding constraint, human attention is also limited. When too much infor-
mation competes for attention, a display may increase cognitive burden and become more difﬁcult to interpret (Healey
& Enns 2012, Haroz & Whitney 2012).

<a id="p002-b014"></a>

<!-- p002-b014 -->
Despite these challenges, a substantial body of spatial uncertainty visualisation methods has been developed, with
established taxonomies describing their diversity (Kinkeldey et al. 2014). Representative approaches include bivariate
colour schemes, pixelation, glyphs, and animation. However, this growing collection of methods remains fragmented,

<a id="p002-b015"></a>

<!-- p002-b015 -->
2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p003-b002"></a>

<!-- p003-b002 -->
with individual techniques often described in isolation and without a common language for conceptualising their under-
lying design principles. This makes it difﬁcult to identify the visual elements central to each method and complicates
the analysis, comparison, and interpretation of their respective effects.

<a id="p003-b003"></a>

<!-- p003-b003 -->
At the same time, methods must be translated to tools to produce desired graphics. A well-designed visualisation
tool should not only reproduce a particular visual output, but also provide a consistent grammatical structure across
different methods, support ﬂexible modiﬁcation, and remain compatible and extensible within broader visualisation
workﬂows. ggplot2 is a dominant visualisation tool in R, largely due to the power of the grammar of graphics that
underpins it (Wilkinson 2005). This grammatical structure is applicable across visualisation practices and allows the
visual design of speciﬁc methods to be abstracted into more general graphical objects. Many visualisation packages
build on ggplot2 to varying degrees, but not all preserve this grammatical structure. This can limit users’ ability to
fully exploit the ﬂexibility and extensibility of ggplot2, while introducing additional cognitive and practical burdens.

<a id="p003-b004"></a>

<!-- p003-b004 -->
In this article, we propose the R package ggincerta as a “native” approach to implementing spatial uncertainty
visualisation within the ggplot2 system. It supports a range of visualisation methods, including bivariate choropleth
maps, pixel maps, and glyph maps, and introduces a new dual map representation. Its integration with ggplot2
provides a consistent syntax and composable visualisation components, including layers and scales. This allows
all supported methods to follow the same compositional framework and be customised using the broader ggplot2
ecosystem.

<a id="p003-b005"></a>

<!-- p003-b005 -->
The remainder of the paper is organised as follows. Section 2 reviews the development of spatial uncertainty visualisa-
tion methods, their underlying design principles, and their implementation in existing R packages. Section 3 compares
the overall workﬂow of ggincerta with that of Vizumap through the construction of a bivariate colour map. Sec-
tion 4 introduces the visualisation methods implemented in ggincerta, together with their user-facing functions, key
parameters, and underlying implementation within the ggplot2 system. The methods are demonstrated and discussed
using simulated data that combine different spatial patterns of values and uncertainty. Section 5 presents three repre-
sentative case studies to demonstrate the broader applicability and compatibility of the package across different spatial
data settings. Finally, Section 6 discusses the main contributions, limitations, and directions for future work.

<a id="p003-b006"></a>

<!-- p003-b006 -->
2 Related work

<a id="p003-b007"></a>

<!-- p003-b007 -->
Visual encoding determines how data attributes are mapped to perceptual features and can be described in terms of
marks and channels: marks correspond to geometric primitives, while channels represent attributes through properties
such as position, colour, size, and shape (Bertin 2010, Munzner 2014). Existing research has therefore explored a
range of visual channels for representing uncertainty, with methods broadly categorised as colour-based, focus-based,
or geometry-based (Boukhelifa et al. 2012).

<a id="p003-b008"></a>

<!-- p003-b008 -->
Bivariate colour mapping represents two variables jointly within a single colour palette. For an estimate and its
uncertainty, both typically ordered quantities, a Sequential–Sequential scheme can assign a separate colour sequence
to each variable and combine them to represent their joint values (Brewer 1994, Stone 2016). Figure 2 shows an
example based on the North Carolina shape ﬁle from the sf package, using simulated values and standard deviations.

<a id="p003-b009"></a>

<!-- p003-b009 -->
Several perceptual principles warrant particular consideration when value and uncertainty are represented together.
One is congruence: the mapping between data values and visual symbols should be consistent with how those symbols
are naturally interpreted. Another is perceptual separability, which allows each variable to be interpreted with minimal
interference from the other (Murrell 2026). These considerations are particularly relevant to bivariate colour maps,
where two variables are represented within a shared colour space. For the bivariate colour scheme used in Figure 2,
a central challenge is perceptual interference between the two colour dimensions. When both variables contribute to
a blended colour, changes in one dimension can affect the perception of the other, making their relative magnitudes
difﬁcult to recover independently (Correll et al. 2018). This interference can become more pronounced as the number
of classes increases and distinctions between neighbouring colour combinations become ﬁner. One strategy is to assign
the two variables to visually distinct colour dimensions as far as possible. For example, hue may be used primarily to
encode one variable, while uncertainty is represented through lightness, saturation, or opacity. This choice can also
improve congruence, as uncertainty may be represented intuitively by making more uncertain observations lighter, less
saturated, or more transparent (MacEachren et al. 2012). However, complete separability remains difﬁcult because
colour dimensions are perceptually interdependent. Multi-hue schemes introduce a further trade-off: although hue
may help distinguish the two variables, it is less congruent with ordered data because hue has no inherent perceptual
ordering.

<a id="p003-b010"></a>

<!-- p003-b010 -->
These limitations motivate the use of extrinsic visualisations, which introduce additional graphical elements such as
glyphs rather than relying only on colour (Kinkeldey et al. 2014). Since glyphs are constructed graphical objects, their
visual properties can be deliberately designed to encode uncertainty through channels such as size, shape, orientation,

<a id="p003-b011"></a>

<!-- p003-b011 -->
3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
sd                                                                                                A PREPRINT - OCTOBER 30, 2026

<a id="p004-b002"></a>

<!-- p004-b002 -->
4
                                                                                                                                                                         3
                                                                                                                                                                         2
                                                                                                                                                                         1
                                                                                                                                                                         0
                                                                                                                                                                          −3−2−1 0 1 2 3

<a id="p004-b003"></a>

<!-- p004-b003 -->
value

<a id="p004-b004"></a>

<!-- p004-b004 -->
Figure 2: Bivariate choropleth map of North Carolina. The colour grid guide shows the blue-based ramp representing
uncertainty variable (sd), generated independently from a uniform distribution, and the yellow-based ramp representing
the estimated value, generated independently from a standard normal distribution.

<a id="p004-b005"></a>

<!-- p004-b005 -->
and geometric distortion (Pang et al. 1997). An inﬂuential early example is the ray-glyph map proposed by Carr et al.
(1992), in which the angle of a line segment represents the estimated value, while a shaded arc attached to the glyph
conveys the associated conﬁdence interval. Subsequent studies have explored a variety of colour-ﬁlled glyph designs
and used different visual attributes to represent uncertainty, including edge crispness (MacEachren et al. 2005) and
rotation angle (Lucchesi & Wikle 2017).
Many approaches for visualising spatial uncertainty were developed within the geographic information systems (GIS)
and cartographic literature, where communicating data reliability has long been an important concern (MacEachren
et al. 2005). The widespread availability of geographically referenced image data stored on ﬁxed pixel lattices, such
as satellite imagery, also motivated early work on visualising uncertainty associated with individual pixels (Evans
1997, Fisher 1993). More broadly, irregular areal units can be divided into regular spatial tessellations, a common
practice in spatial analysis and discrete global grid systems (Sahr et al. 2003). Dividing areal units into smaller spatial
elements also creates more opportunities to introduce visual variation within each region. In a statistical context, values
assigned to these smaller units can be sampled from an underlying distribution, allowing within-region variation to
reﬂect uncertainty in the original areal estimates. This idea was proposed and implemented by Lucchesi & Wikle
(2017) and was subsequently developed into the R package Vizumap.
ggplot2 provides a widely adopted implementation of the layered grammar of graphics in R (Wickham 2010, 2016),
enabling graphical components to be ﬂexibly combined and extended. Within the R ecosystem, packages such as
biscale (Prener et al. 2022), multiscales, pixelate (Taylor et al. 2020), and ggdibbler (Mason, Cook, Good-
win & VanderPlas 2026) provide implementations of bivariate colour schemes, spatial gridding, and pixelation-based
displays. Vizumap (Lucchesi et al. 2021) additionally provides dedicated plotting functions for several spatial uncer-
tainty visualisations. However, these packages differ in the extent to which their functionality is expressed through
native ggplot2 components, affecting how individual graphical elements can be accessed, customised, and composed.

<a id="p004-b006"></a>

<!-- p004-b006 -->
3 Comparison with Existing Visualisation Practice

<a id="p004-b007"></a>

<!-- p004-b007 -->
Before introducing the functions in ggincerta, we use the construction of Figure 2 as a practical example to il-
lustrate the effects of grammar-level integration and provide an initial comparison between different implementation
approaches. Vizumap is a package developed speciﬁcally for uncertainty visualisation of areal data and covers many
of the visualisation methods discussed above, making it a useful representative of tools that use ggplot2 without
adopting its formal extension framework. Although Vizumap already provides a relatively comprehensive solution
for spatial uncertainty visualisation, it uses ggplot2 primarily as a rendering engine. This is a common and effective
way among specialised R visualisation packages, but it adopts a different workﬂow from that of a native ggplot2
extension and offers less direct access to the compositional structure of the grammar. The development of ggincerta

<a id="p004-b008"></a>

<!-- p004-b008 -->
4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p005-b002"></a>

<!-- p005-b002 -->
was motivated by this difference in design philosophy: to integrate uncertainty visualisation natively into the ggplot2
ecosystem through a grammar-consistent extension package.

<a id="p005-b003"></a>

<!-- p005-b003 -->
We can gain an initial impression of the practical beneﬁts of this shift by comparing the code 4.1 used to generate
a bivariate choropleth map in ggincerta with the corresponding code 3.1 in Vizumap. The most immediate differ-
ence is the amount of code required, particularly the number of intermediate objects that need to be deﬁned. With
ggincerta, users can generate the same result through a single ggplot2 layer expression, whereas Vizumap requires
multiple separate function calls. This simpliﬁcation also reduces the chance of errors while improving readability and
facilitating debugging.

<a id="p005-b004"></a>

<!-- p005-b004 -->
Code 3.1 Bivariate choropleth mapping with Vizumap

<a id="p005-b005"></a>

<!-- p005-b005 -->
1 library(Vizumap)

<a id="p005-b006"></a>

<!-- p005-b006 -->
2 data(nc)

<a id="p005-b007"></a>

<!-- p005-b007 -->
3 nc_dat <- read.uv(data = nc, estimate = "value", error = "sd")

<a id="p005-b008"></a>

<!-- p005-b008 -->
4 nc_pal <- build_palette(

<a id="p005-b009"></a>

<!-- p005-b009 -->
5 name = "usr",

<a id="p005-b010"></a>

<!-- p005-b010 -->
6 colrange = list(

<a id="p005-b011"></a>

<!-- p005-b011 -->
7  colour = c("gold", "red4"),

<a id="p005-b012"></a>

<!-- p005-b012 -->
8  difC = c(4, 4)))

<a id="p005-b013"></a>

<!-- p005-b013 -->
9 biv_map <- build_bmap(

<a id="p005-b014"></a>

<!-- p005-b014 -->
10 data = nc_dat,

<a id="p005-b015"></a>

<!-- p005-b015 -->
11 geoData = nc,

<a id="p005-b016"></a>

<!-- p005-b016 -->
12 id = "NAME",

<a id="p005-b017"></a>

<!-- p005-b017 -->
13 palette = nc_pal,

<a id="p005-b018"></a>

<!-- p005-b018 -->
14 terciles = TRUE)

<a id="p005-b019"></a>

<!-- p005-b019 -->
15 biv_key <- build_bkey(data = nc_dat, palette = nc_pal, terciles = TRUE)

<a id="p005-b020"></a>

<!-- p005-b020 -->
16 attach_key(map = biv_map, mapkey = biv_key)

<a id="p005-b021"></a>

<!-- p005-b021 -->
Table 1 divides the overall process into ﬁve aspects to highlight differences in how the two packages construct the
visualisation. Although ggincerta provides functionality corresponding to the individual steps in Vizumap, these
steps operate as interconnected parts of a uniﬁed ggplot2 workﬂow. Modiﬁcations to the data or palette can therefore
propagate consistently throughout the plot. Some steps can also be omitted by relying on the sensible defaults provided
by ggplot2. When bivariate maps and glyph maps require guide types beyond those provided by default in ggplot2,
Vizumap generates the guides as separate graphical objects and appends them to the plot using patchwork. While
straightforward, this approach breaks coherence between the plot and its legend therefore prevents it from being
controlled through the overall theme. By contrast, ggincerta provides dedicated scale functions with built-in guides
for these map types.

<a id="p005-b022"></a>

<!-- p005-b022 -->
Table 1: Comparison of the workﬂows of Vizumap and ggincerta.

<a id="p005-b023"></a>

<!-- p005-b023 -->
Aspect                      Vizumap                                ggincerta

<a id="p005-b024"></a>

<!-- p005-b024 -->
Data preparation            Dedicated read.uv() function           Direct input to ggplot()
Data manipulation           Separate build_*() functions           Integrated scales and stats
Scales                      Separate palette and key construction  ggplot2 scale functions
Composition                 Manual map–key assembly                Integrated layers and guides
Workﬂow                     Sequential function calls              Layered grammar of graphics

<a id="p005-b025"></a>

<!-- p005-b025 -->
Beyond individual functions and code, grammatical integration also clariﬁes the underlying logic of the visualisation
workﬂow. Users can understand how a plot is constructed through concepts and skills already familiar to much of the
R visualisation community, rather than treating an unfamiliar specialised function as a black box.

<a id="p005-b026"></a>

<!-- p005-b026 -->
5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p006-b002"></a>

<!-- p006-b002 -->
4 Methods for spatial uncertainty visualisation

<a id="p006-b003"></a>

<!-- p006-b003 -->
We designed the R package ggincerta to map value and uncertainty to a range of visual representations through
native integration with ggplot2. This allows uncertainty visualisations to be constructed within standard ggplot2
workﬂows, retaining functionality such as transformations, faceting, and theming. At the time of writing, ggincerta
supports bivariate colour, pixel, and glyph-based representations, and introduces a dual map representation. All meth-
ods presented below are static visualisations. Dynamic approaches like animation fall outside the scope of ggincerta.

<a id="p006-b004"></a>

<!-- p006-b004 -->
4.1 Bivariate choropleth map

<a id="p006-b005"></a>

<!-- p006-b005 -->
Bivariate choropleth maps represent two variables jointly through a two-dimensional colour scheme. In Figure 2, the
two variables deﬁne the data space, with their combinations determining the colour encoding. Unlike the conventional
mapping of one variable to one aesthetic in ggplot2, ggincerta uses the duo() function to bundle the estimated
value and its uncertainty into a single list-based object mapped to fill or colour. The scale_*_bivariate family
then discretises the two variables and assigns a colour to each resulting category through the selected palette.

<a id="p006-b006"></a>

<!-- p006-b006 -->
Code block 4.1 demonstrates the basic workﬂow for generating Figure 2 in ggincerta. The ggplot call and geom_sf
specify the input data and aesthetic mappings for constructing the choropleth map layer. The class of this object
allows ggplot2’s scale-dispatch mechanism to select scale_fill_bivariate() automatically, without explicitly
specifying the scale.

<a id="p006-b007"></a>

<!-- p006-b007 -->
Code 4.1 Bivariate choropleth mapping with ggincerta

<a id="p006-b008"></a>

<!-- p006-b008 -->
1 ggplot(nc) +
  2 geom_sf(aes(fill = duo(value, sd)))

<a id="p006-b009"></a>

<!-- p006-b009 -->
As illustrated in Figure 2, bivariate colour mapping retains the geometric structure of a conventional choropleth map
and therefore does not require a new Geom. Instead, its distinctive operation is the mapping of paired variables to
a single colour aesthetic. This is implemented through specialised scales and guides, while the existing geom_sf()
continues to provide the geometric layer.

<a id="p006-b010"></a>

<!-- p006-b010 -->
One of the key contributions of ggincerta as a visualisation tool is its increased ﬂexibility, achieved by expanding
the range of visual conﬁgurations exposed through the underlying bivariate_scale() constructor and user-facing
functions such as scale_fill_bivariate(). Broadly, these controls can be grouped into two aspects: data transfor-
mation, palette and guide control.

<a id="p006-b011"></a>

<!-- p006-b011 -->
4.1.1 Data binning and transformation

<a id="p006-b012"></a>

<!-- p006-b012 -->
Following the discrete combinatorial structure of bivariate mapping, guide_bivariate() is represented as a
grid with four bins per variable by default. However, the actual number of bins may vary, as shown in Fig-
ure 2 where the value variable is divided into six groups. This occurs because bivariate_scale() uses
scales::breaks_pretty() to generate interpretable breakpoints for constructing equally spaced bins. The argu-
ment n_breaks speciﬁes only the desired number of intervals, so the actual number may vary depending on the data
range. Users can disable this behaviour with nice.breaks = FALSE, use quantile-based breakpoints with quantile
= TRUE, or directly control the partitioning and data range through the breaks and limits arguments. In addition to
controlling bin boundaries, users can apply transformations through the transform argument, with binning performed
on the transformed values.

<a id="p006-b013"></a>

<!-- p006-b013 -->
4.1.2 Palettes and guides in scales

<a id="p006-b014"></a>

<!-- p006-b014 -->
Another important consideration in bivariate palette design is the balance of visual emphasis between value and un-

<a id="p006-b015"></a>

<!-- p006-b015 -->
certainty. Uncertainty usually serves as supplementary information about the reliability or conﬁdence associated with

<a id="p006-b016"></a>

<!-- p006-b016 -->
the primary data variable. To illustrate this issue, Figure 3 presents a simulated dataset combining two spatial signal

<a id="p006-b017"></a>

<!-- p006-b017 -->
patterns, a directional trend and a localised hotspot, with three uncertainty patterns: a constant level, a west-to-east

<a id="p006-b018"></a>

<!-- p006-b018 -->
gradient, and a localised hotspot. The signal trend increases towards the southeast, while the uncertainty gradient

<a id="p006-b019"></a>

<!-- p006-b019 -->
increases from west to east. The signal and uncertainty hotspots share the same location. For county 𝑖, we simulate
                                                        2
a  response  𝑌𝑖  =  𝜇𝑖  + 𝜀𝑖,  where  𝜀𝑖  ∼  𝑁  (0,  𝜎  𝑖  ),  𝜇𝑖  represents  the  underlying  signal,  and  𝜎𝑖  follows  the  speciﬁed

<a id="p006-b020"></a>

<!-- p006-b020 -->
uncertainty pattern.

<a id="p006-b021"></a>

<!-- p006-b021 -->
When uncertainty is constant (top row of Figure 3), the underlying signal may remain perceptible, although its visibility
varies across spatial patterns and may be reduced compared with a univariate choropleth map. With a ﬁxed standard
deviation, the mapped colours are restricted to a single row of the bivariate colour grid, narrowing the available colour
range and potentially reducing visual contrast. When uncertainty itself exhibits a spatial pattern (middle and bottom

<a id="p006-b022"></a>

<!-- p006-b022 -->
6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p007-b002"></a>

<!-- p007-b002 -->
rows), it introduces additional colour variation that may compete with the underlying signal, potentially obscuring or
confounding its spatial structure.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Hotspot  Linear

<a id="p007-b004"></a>

<!-- p007-b004 -->
Constant SD

<a id="p007-b005"></a>

<!-- p007-b005 -->
sd1.4
                                1.2
Gradient SD                     1.0
                                0.8
                                0.6

<a id="p007-b006"></a>

<!-- p007-b006 -->
−4 −2 0 2 4 6

<a id="p007-b007"></a>

<!-- p007-b007 -->
value

<a id="p007-b008"></a>

<!-- p007-b008 -->
Hotspot SD

<a id="p007-b009"></a>

<!-- p007-b009 -->
Figure 3: Faceted plots showing combinations of spatial signal and standard deviation patterns. Columns represent
hotspot and linear trend patterns in the underlying spatial signal, while rows represent the spatial patterns in the
standard deviation of the Gaussian distributions from which county-level values are simulated.

<a id="p007-b010"></a>

<!-- p007-b010 -->
Consequently, both the visual channels used to encode uncertainty and the manner in which they are integrated with
value representations should be adapted to the analytical and interpretive goals of the visualisation work. This idea is
closely related to the “focusing” metaphor proposed by MacEachren (1992), where uncertain information is visually
pushed “out of focus” through reductions in saturation, clarity, or visual intensity, while more certain information
remains visually prominent.

<a id="p007-b011"></a>

<!-- p007-b011 -->
Subsequent development in ggincerta expanded this design by supporting a broader range of bivariate palette
methods. These extensions are implemented through bivar_fade_palette() function, which can be sup-
plied via the palette_fun argument in bivariate_scale(). Rather than directly blending two colour ramps,
bivar_fade_palette() ﬁrst generates a single colour ramp from the supplied colours as the value aesthetic, and
then attenuates the intensity of a speciﬁed visual property along the uncertainty dimension. By default, uncer-
tainty is encoded through variations in lightness, although transparency and desaturation can also be used through
the fade argument, with available options including "lighten", "alpha", and "desaturate". In addition,
bivar_fade_palette() allows colours to be speciﬁed independently for each value bin, providing a more ﬂexi-
ble and practical approach to bivariate colour mapping. Compared with the previous colour blending palette, Figure 4
shows that the colour fading palette provides a better balance between the perceptual strength of the two variables.
When uncertainty is spatially constant and remains at a moderate level, sufﬁcient colour contrast is retained so that the
underlying signal pattern is not overly attenuated. Across the simulated combinations, one empirical observation is
that when the spatial patterns of the signal and uncertainty are less aligned, each tends to remain more visually distin-
guishable. In contrast, stronger spatial overlap can obscure the signal more substantially. This behaviour is consistent
with the intended role of uncertainty visualisation: where uncertainty is high, the visual prominence of an unstable
spatial signal should be reduced so that its limited reliability is communicated more clearly.

<a id="p007-b012"></a>

<!-- p007-b012 -->
Beyond these two automatically generated palettes within bivariate_scale(), ggincerta also provides a manual
palette interface that allows users to fully control the mapping by supplying the complete set of colours for all bivariate
combinations. The underlying manual_bivariate_scale() constructor is exposed through user-facing functions
such as scale_fill_bivariate_manual(), whose usage is analogous to the manual scale functions in ggplot2.

<a id="p007-b013"></a>

<!-- p007-b013 -->
Another approach speciﬁcally designed for uncertainty visualisation is the Value-Suppressing Uncertainty Palette
(VSUP), where distinctions between values are progressively reduced at higher uncertainty levels in order to direct
perceptual attention toward more reliable regions (Correll et al. 2018). As shown in Figure 5, the visual appearance
differs from the classical bivariate colour map in Figure 2 through the use of a fan-shaped legend that directly reﬂects
the underlying division of data space. Uncertainty is encoded along the radial direction, while the granularity of value
representation decreases toward the inner rings and increases toward the outer rings. Consequently, lower uncertainty

<a id="p007-b014"></a>

<!-- p007-b014 -->
7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Hotspot           A PREPRINT - OCTOBER 30, 2026

<a id="p008-b002"></a>

<!-- p008-b002 -->
Constant SD           Linear
Gradient SD
Hotspot SD                                                     1.4
                                                               1.2
                                                               1.0
                                                               0.8
                                                               0.6

<a id="p008-b003"></a>

<!-- p008-b003 -->
−4 −2 0 2 4 6

<a id="p008-b004"></a>

<!-- p008-b004 -->
value
                                                                                                                         sd
             Figure 4: Faceted bivariate choropleth maps using colour fade palette on simulated data.                                     Uncertainty

<a id="p008-b005"></a>

<!-- p008-b005 -->
regions retain a broader range of distinguishable colours, whereas higher uncertainty regions gradually converge to-
ward grey tones. This design encourages viewers to perceptually deemphasise unreliable information and focus on
more trustworthy regions.

<a id="p008-b006"></a>

<!-- p008-b006 -->
ggincerta provides scale_fill_vsup() to implement this palette method together with its corresponding guide.
The layers argument controls the number of uncertainty levels, while branch speciﬁes the number of value subdivi-
sions introduced at each successive layer. The colours argument in scale_fill_vsup() speciﬁes the colours used
for the lowest uncertainty level. If the number of supplied colours differs from the baseline number of value categories,
vsup_palette() interpolates the colours to generate the base palette.

<a id="p008-b007"></a>

<!-- p008-b007 -->
Hotspot  Linear

<a id="p008-b008"></a>

<!-- p008-b008 -->
Constant SD

<a id="p008-b009"></a>

<!-- p008-b009 -->
−3.03                                                                                      Value   5.10
                                                                                                                                    0.60
                                                                                                                           1.04

<a id="p008-b010"></a>

<!-- p008-b010 -->
Gradient SD                                                                                                                      0.87
Hotspot SD
                                                                                                                                 1.13

<a id="p008-b011"></a>

<!-- p008-b011 -->
1.40

<a id="p008-b012"></a>

<!-- p008-b012 -->
Figure 5: Faceted bivariate choropleth maps using VSUP on simulated data.

<a id="p008-b013"></a>

<!-- p008-b013 -->
Guides are naturally generated alongside scales and serve as interpretative devices that help viewers establish the
relationship between aesthetic mappings and the underlying data, such as axes for position scales and legends for
colour and ﬁll scales in ggplot2 (Wickham 2016). In ggincerta, guide_bivariate() and guide_vsup() work
alongside their corresponding scales to communicate the joint mapping of value and uncertainty to colour.

<a id="p008-b014"></a>

<!-- p008-b014 -->
8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p009-b002"></a>

<!-- p009-b002 -->
4.2 Pixel map

<a id="p009-b003"></a>

<!-- p009-b003 -->
In a pixel map, each areal unit is subdivided into smaller cells, with values sampled from a distribution parame-
terised by the corresponding estimate and uncertainty. Hexagonal pixels are used by default in ggincerta for their
isotropic properties and reduced visual interference (Carr et al. 1992), with square and rectangular alternatives also
supported. As this process primarily involves spatial tessellation and grouped random sampling, ggincerta imple-
ments it through a specialised StatPixel within geom_sf_pixel(). The distribution argument supports normal
and uniform distributions, while the seed argument ensures reproducibility. For colour mapping, duo_pixel() bun-
dles value and uncertainty into a single mapping object and automatically invokes scale_fill_pixel(), providing
a continuous colour scale consistent with scale_fill_distiller().

<a id="p009-b004"></a>

<!-- p009-b004 -->
Figure 6 produces a markedly different perceptual balance from the colour-based methods above. The primary variable
largely determines the resulting visualisation, while standard deviation is encoded more implicitly through perturba-
tions rather than through a separate visual channel. As a result, uncertainty has a more limited inﬂuence on the overall
appearance of the map. When uncertainty is constant, the perturbation is distributed relatively uniformly across space,
leaving the display visually similar to a conventional choropleth map. When the signal and uncertainty patterns over-
lap, the signal is still attenuated to some extent, although substantially less than in the preceding bivariate colour maps.
The trade-off is that uncertainty becomes much less directly interpretable. Although local regions of higher uncertainty
can sometimes be identiﬁed, the broader spatial pattern is difﬁcult to assess from the display alone.

<a id="p009-b005"></a>

<!-- p009-b005 -->
Hotspot  Linear

<a id="p009-b006"></a>

<!-- p009-b006 -->
Constant SD                   estimate
Gradient SD
                                     2.5
                                     0.0
                                     −2.5

<a id="p009-b007"></a>

<!-- p009-b007 -->
Hotspot SD

<a id="p009-b008"></a>

<!-- p009-b008 -->
Figure 6: Faceted pixel maps on simulated data

<a id="p009-b009"></a>

<!-- p009-b009 -->
4.3 Glyph map
A glyph map (Figure 7) is essentially a point-based map in which each spatial region is represented by a glyph
positioned at a representative location, such as its centroid. This abstraction can reduce perceptual bias introduced by
irregular administrative boundaries and unequal region sizes, which was one of the motivations behind earlier glyph
map designs (Lucchesi & Wikle 2017). In ggincerta, geom_sf_glyph() supports multiple glyph designs with
uncertainty encoded through properties such as rotation angle and facial expression, while remaining compatible with
bivariate colour scales and other uncertainty-aware mapping components.

<a id="p009-b010"></a>

<!-- p009-b010 -->
Unlike pixelation, constructing glyphs involves extending both the statistical transformation and geometric representa-
tion of a layer. Accordingly, ggincerta deﬁnes StatSfPin and GeomSfPin: the former generates glyph geometries
from spatial objects and aesthetic mappings, while the latter integrates these geometries into the ggplot2 rendering
pipeline.

<a id="p009-b011"></a>

<!-- p009-b011 -->
4.3.1 Glyph designs
Regular-shaped glyphs, including circles, squares, triangles, and hexagons, are provided as additional representations
in ggincerta. By default, geom_sf_glyph() converts each areal geometry into a representative point using the user-
speciﬁable point_fun argument. The resulting layer functions similarly to geom_point() and supports bivariate
colour mapping through duo() and the corresponding bivariate scales, such as scale_colour_bivariate(). This
produces a point-based bivariate colour map in which glyphs replace polygons as the geographic display units.

<a id="p009-b012"></a>

<!-- p009-b012 -->
9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p010-b002"></a>

<!-- p010-b002 -->
Another glyph design combines a semicircle and a triangle to form a drop shape (Lucchesi & Wikle 2017). This
can be generated by setting the shape argument in geom_sf_glyph() to "drop". Uncertainty is encoded through
the rotation angle of the glyph, ranging from −𝜋/2 to 𝜋/2 for the minimum and maximum uncertainty values. This
mapping is supported by the custom angle aesthetic and its corresponding scale_angle_continuous() function
and guide.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Hotspot  Linear

<a id="p010-b004"></a>

<!-- p010-b004 -->
Constant SD                   value
Gradient SD
Hotspot SD                           5.0
                                     2.5
                                     0.0
                                     −2.5

<a id="p010-b005"></a>

<!-- p010-b005 -->
sd

<a id="p010-b006"></a>

<!-- p010-b006 -->
0.0
                                           0.7

<a id="p010-b007"></a>

<!-- p010-b007 -->
1.4

<a id="p010-b008"></a>

<!-- p010-b008 -->
Figure 7: Faceted glyph maps using drop-shaped glyphs on simulated data. Colour represents the simulated value,
while the rotation angle of each drop glyph represents the standard deviation.

<a id="p010-b009"></a>

<!-- p010-b009 -->
ggincerta also includes glyphs based on Chernoff faces, in which dimensions of a multivariate observation are
mapped to facial characteristics, such as nose length or mouth curvature (Chernoff 1973). Although this represen-
tation draws on the familiarity of human facial expressions, its perceptual effectiveness remains contested (Morris
et al. 2000). When the shape argument is speciﬁed as "chernoff", glyphs are rendered as faces using the grob
drawing functions provided by the ggChernoff package. The newly deﬁned smile aesthetic and its corresponding
scale_smile_continuous() function allow uncertainty to be mapped to facial expression.

<a id="p010-b010"></a>

<!-- p010-b010 -->
4.3.2 Dual map

<a id="p010-b011"></a>

<!-- p010-b011 -->
A dual map combines a glyph map with a colour-ﬁlled choropleth map, implemented through the wrapper layer func-
tion geom_sf_dualmap(). The design of this two-layer display assigns the colour of the central glyph to represent
the estimated value, while the surrounding polygon ﬁll is mapped to uncertainty. Accordingly, the default ﬁll scale
is deﬁned as a greyscale gradient to avoid competing for visual attention. This design allows the two variables to be
represented through separate mappings, scales, and guides, such that their original values remain directly interpretable.
When combined with other bivariate scales provided in ggincerta, the dual map framework is also technically ca-
pable of displaying three or more variables simultaneously, although such complexity may not constitute effective
visualisation practice from a perceptual perspective.

<a id="p010-b012"></a>

<!-- p010-b012 -->
The drop-shaped glyph map in Figure 7 and the dual map in Figure 8 both adopt an extrinsic approach to uncertainty
visualisation. Their main difference lies in how visual attention is distributed across space, as illustrated by the two
simulated examples. In the glyph map, colour continues to carry the dominant spatial structure of the simulated value.
In the dual map, uncertainty occupies the surrounding areal ﬁll and therefore extends continuously across each region,
giving it a much stronger spatial presence. As a result, the broader pattern of uncertainty can be perceived more readily
at a glance in the dual map, although this visual prominence does not necessarily imply greater effectiveness for every
analytical task.

<a id="p010-b013"></a>

<!-- p010-b013 -->
A potential limitation of dual maps is that simultaneous contrast may affect glyph colour perception, particularly
through variations in background lightness (Brewer 1997). The default greyscale background is intended to reduce
chromatic interference between the polygon and glyph colours.

<a id="p010-b014"></a>

<!-- p010-b014 -->
10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p011-b002"></a>

<!-- p011-b002 -->
Hotspot  Linear

<a id="p011-b003"></a>

<!-- p011-b003 -->
Constant SD                   value
Gradient SD
                                     5.0

<a id="p011-b004"></a>

<!-- p011-b004 -->
2.5

<a id="p011-b005"></a>

<!-- p011-b005 -->
0.0

<a id="p011-b006"></a>

<!-- p011-b006 -->
−2.5

<a id="p011-b007"></a>

<!-- p011-b007 -->
sd

<a id="p011-b008"></a>

<!-- p011-b008 -->
1.2

<a id="p011-b009"></a>

<!-- p011-b009 -->
1.0

<a id="p011-b010"></a>

<!-- p011-b010 -->
Hotspot SD                    0.8

<a id="p011-b011"></a>

<!-- p011-b011 -->
0.6

<a id="p011-b012"></a>

<!-- p011-b012 -->
Figure 8: Faceted dual maps of simulated data. The central glyph colour encodes the simulated value, while the
surrounding ﬁll colour encodes the standard deviation.

<a id="p011-b013"></a>

<!-- p011-b013 -->
5 Application

<a id="p011-b014"></a>

<!-- p011-b014 -->
In this section, we demonstrate ggincerta with three real-world applications: child undernutrition in Bangladesh,
fMRI measures from brain scans, and a factorial experiment for crop improvement project. Each application highlights
particular strengths of ggincerta.

<a id="p011-b015"></a>

<!-- p011-b015 -->
5.1 Spatial prevalence of child undernutrition in Bangladesh

<a id="p011-b016"></a>

<!-- p011-b016 -->
A common form of areal data consists of population health, household socioeconomic, and other census-related indi-
cators aggregated over administrative regions. Our ﬁrst case study considers this common setting and illustrates how
ggincerta can be used to visualise regional estimates alongside their associated uncertainty. The data are drawn
from a study of child undernutrition in Bangladesh by Das et al. (2022), which examined several key indicators, in-
cluding stunting (low height-for-age), underweight (low weight-for-age), and wasting (low weight-for-height). They
used model-based small area estimation to obtain more granular, cross-classiﬁed spatio-demographic estimates at the
district level, together with their associated standard errors. To show the spatial variation in both undernutrition preva-
lence and estimation uncertainty, Das et al. (2022) presented bivariate choropleth maps created by Vizumap. Using
the supplementary data, we reproduced the map of stunting with ggincerta, as shown in Figure 9.

<a id="p011-b017"></a>

<!-- p011-b017 -->
In this case, the bivariate choropleth map provides an overview of spatial heterogeneity. For example, Figure 9 shows
relatively favourable child undernutrition outcomes in southwestern Bangladesh, where both stunting prevalence and
its associated uncertainty are comparatively low, with higher values becoming more prominent toward the east and
northeast.

<a id="p011-b018"></a>

<!-- p011-b018 -->
However, the bivariate choropleth may overstate spatial variation in some way. Although approximately 80% of the
standard errors lie between 2.0 and 2.4, small differences may cross bin boundaries and produce abrupt shifts in the
blended colours. The pixel map makes this limited variation more apparent while retaining the broader spatial pattern
in the estimates. It may therefore provide a more faithful representation when the objective is to communicate both
regional trends and their associated uncertainty.

<a id="p011-b019"></a>

<!-- p011-b019 -->
5.2 Trait reliability of task fMRI measures in children across brain regions

<a id="p011-b020"></a>

<!-- p011-b020 -->
Our second application extends spatial visualisation beyond geographical regions to the cerebral cortex. We use data
from a study of the reliability and longitudinal stability of task-related activation measured using functional magnetic
resonance imaging (fMRI) (Kennedy et al. 2022). The data comprise 148 cortical parcels deﬁned by the Destrieux
parcellation (Destrieux et al. 2010). For the n-back 2-back versus 0-back contrast, we visualise the estimated group-
level mean activation and its within-session reliability, derived from the ﬁxed-effect intercept and variance components
of a linear mixed-effects model, respectively. Although these measures do not form an estimate–uncertainty pair in
the conventional statistical sense, reliability provides complementary information for interpreting regional activation.

<a id="p011-b021"></a>

<!-- p011-b021 -->
11

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p012-b002"></a>

<!-- p012-b002 -->
se2.7                      estimate

<a id="p012-b003"></a>

<!-- p012-b003 -->
2.3                             45
                                                                 40
                                 2.0                             35
                                                                 30
                                 1.4                             25
                                   17.6 25.9 29.7 43.4           20

<a id="p012-b004"></a>

<!-- p012-b004 -->
estimate

<a id="p012-b005"></a>

<!-- p012-b005 -->
Figure 9: Bivariate colour map (left) and pixel map (right) of estimated stunting prevalence and its associated standard
error across districts in Bangladesh.

<a id="p012-b006"></a>

<!-- p012-b006 -->
We use scale_fill_bivariate() to jointly encode activation and reliability on two-dimensional cortical maps
(Figure 11) and three-dimensional cortical surfaces (Figure 10). The 2D atlas is obtained from ggsegFreeSurfer,
while the 3D surfaces are rendered using ggcube. Both ﬁgures use the same tertile breakpoints calculated from the
parcel-level data to ensure consistent colour mapping. Code 5.1 illustrates the key steps for generating the top-left 3D
view in Figure 10. The complete implementation is provided in the Supplementary Materials.

<a id="p012-b007"></a>

<!-- p012-b007 -->
Code 5.1 3D bivariate cortical mapping with ggincerta

<a id="p012-b008"></a>

<!-- p012-b008 -->
1 ggplot(filter(brain_triangles, hemi == "left"),

<a id="p012-b009"></a>

<!-- p012-b009 -->
2 aes(x = x, y = y, z = z,

<a id="p012-b010"></a>

<!-- p012-b010 -->
3     group = triangle_group,

<a id="p012-b011"></a>

<!-- p012-b011 -->
4     fill = duo(activity, reliability))

<a id="p012-b012"></a>

<!-- p012-b012 -->
5) +

<a id="p012-b013"></a>

<!-- p012-b013 -->
6 geom_polygon_3d() +

<a id="p012-b014"></a>

<!-- p012-b014 -->
7 scale_fill_bivariate(

<a id="p012-b015"></a>

<!-- p012-b015 -->
8     breaks = list(activity_breaks, reliability_breaks)

<a id="p012-b016"></a>

<!-- p012-b016 -->
9 )+

<a id="p012-b017"></a>

<!-- p012-b017 -->
10 coord_3d(0, -90, -90)

<a id="p012-b018"></a>

<!-- p012-b018 -->
Figures 11 and 10 reveal distinct spatial patterns in regional activation and reliability, with neighbouring cortical
parcels often exhibiting similar colour combinations. Notably, regions with relatively high reliability do not neces-
sarily exhibit high activation, as reﬂected by the prominent blue regions across both hemispheres. Conversely, some
regions with higher activation exhibit relatively low reliability, indicated by the pale yellow colours. These contrasting
combinations demonstrate how bivariate colour mapping provides additional context for interpreting regional activa-
tion that would not be apparent from an activation map alone.

<a id="p012-b019"></a>

<!-- p012-b019 -->
5.3 Factorial experimental designs

<a id="p012-b020"></a>

<!-- p012-b020 -->
The visualisations available in the ggincerta package are not restricted to spatial data. For instance, the bivariate scale
can be applied to any geometric object. To illustrate its versatility, we consider a factorial experiment investigating
the effects of aluminium chloride (AlCl3) concentration and acidity, measured by pH, on canola root growth based on
a real consulting problem. The experiment consists of two treatment factors: pH level and AlCl3 concentration. The
treatment is applied to 26 tubs across two benches.

<a id="p012-b021"></a>

<!-- p012-b021 -->
12

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p013-b002"></a>

<!-- p013-b002 -->
0.78
                                                                                     0.35
                                                                                     0.27
                                                                                     0.13

<a id="p013-b003"></a>

<!-- p013-b003 -->
−0.5 0.0 1.0 2.0

<a id="p013-b004"></a>

<!-- p013-b004 -->
activity

<a id="p013-b005"></a>

<!-- p013-b005 -->
Figure 10: 3D brain plots of regional activity intensity and reliability mapped using a bivariate colour scale, shown
from medial and lateral views of the left and right hemispheres.
     reliability
left                                                                reliability

<a id="p013-b006"></a>

<!-- p013-b006 -->
0.78

<a id="p013-b007"></a>

<!-- p013-b007 -->
0.35

<a id="p013-b008"></a>

<!-- p013-b008 -->
right                                                                          0.27

<a id="p013-b009"></a>

<!-- p013-b009 -->
0.13
                                                                                  −0.5 0.0 1.0 2.0

<a id="p013-b010"></a>

<!-- p013-b010 -->
activity

<a id="p013-b011"></a>

<!-- p013-b011 -->
Figure 11: 2D brain plots showing superior, lateral, medial, and inferior views of the left hemisphere (top row) and
right hemisphere (bottom row).

<a id="p013-b012"></a>

<!-- p013-b012 -->
13

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p014-b002"></a>

<!-- p014-b002 -->
Figure 12 applies the bivariate scale to visualise the application of the two treatment factors. This visualisation helps to
see the distribution of the factorial treatment structure across the tubs, which can either help to assess the experimental
design or provide a map for conducting the experiment.

<a id="p014-b003"></a>

<!-- p014-b003 -->
13bench_col                                                                          20
12                                                                              AlCl316
11                                                                                   12
10
                                                                                      0
 9                                                                                       3.8 4.3 5 6.5
 8
 7                                                                                            pH
 6
 5
 4
 3
 2
 1

<a id="p014-b004"></a>

<!-- p014-b004 -->
1             2

<a id="p014-b005"></a>

<!-- p014-b005 -->
bench_row

<a id="p014-b006"></a>

<!-- p014-b006 -->
Figure 12: A factorial experimental design consisting of two treatment factors: pH level and aluminium chloride
concentration.

<a id="p014-b007"></a>

<!-- p014-b007 -->
6 Discussion

<a id="p014-b008"></a>

<!-- p014-b008 -->
In this paper, we have presented ggincerta, a ggplot2 extension package specialised for spatial uncertainty visualisa-
tion. We described the functions and parameter settings for the supported visualisation methods and used simulated
value–uncertainty patterns to illustrate how these methods can place different perceptual emphasis on the underlying
information. Compact encodings such as bivariate colour mapping allow estimates and uncertainty to be represented
within a single visual channel, but can also introduce competition between the two quantities. Pixel- and glyph-based
representations redistribute this visual emphasis, making different aspects of the estimate or uncertainty more salient.
These differences make the choice of visualisation task-dependent, motivating multiple options within a common
grammar rather than a single prescribed approach.

<a id="p014-b009"></a>

<!-- p014-b009 -->
A central contribution of ggincerta is its native integration with the layered grammar of ggplot2. The compar-
ison with Vizumap illustrates how different levels of integration can affect functionality and usability. Rather than
prescribing a ﬁxed set of graphical components, ggincerta deﬁnes only those required by each visual encoding and
inherits the remaining functionality from ggplot2. This approach ensures consistency with the existing system while
facilitating the reuse and composition of components across the broader ggplot2 extension ecosystem.

<a id="p014-b010"></a>

<!-- p014-b010 -->
While our simulated examples and case studies demonstrate the ﬂexibility of the supported methods, they do not
establish which methods or parameter settings best support particular analytical tasks. Recent experimental work by
Mason, Rogers, Kleffner & Cook (2026) examines uncertainty visualisation through signal suppression, highlighting
the importance of evaluating how visual encodings affect the perception of statistical signals. An important avenue
for future research is therefore to systematically investigate how data patterns, visualisation methods, and design
choices interact to inﬂuence visual interpretation. The consistent framework provided by ggincerta facilitates such
comparisons, which could inform practical design guidance and future reﬁnements of the visualisation methods.

<a id="p014-b011"></a>

<!-- p014-b011 -->
Acknowledgments

<a id="p014-b012"></a>

<!-- p014-b012 -->
Weihao Li acknowledges support from the Grains Research and Development Corporation (GRDC) as part of the
Analytics for the Australian Grains Industry (AAGI) initiative (UOA2301-005OPX).

<a id="p014-b013"></a>

<!-- p014-b013 -->
14

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p015-b002"></a>

<!-- p015-b002 -->
7 Supplementary Material

<a id="p015-b003"></a>

<!-- p015-b003 -->
Figure reproduction code: Complete R code for reproducing all ﬁgures presented in the article, including simulated
           examples and three applications. (PDF ﬁle)

<a id="p015-b004"></a>

<!-- p015-b004 -->
Supporting datasets: All datasets used to generate the ﬁgures in the article, including simulated spatial data and
           datasets from the three applications. (ZIP ﬁle)

<a id="p015-b005"></a>

<!-- p015-b005 -->
Computational details

<a id="p015-b006"></a>

<!-- p015-b006 -->
The R package ggincerta (Ma & Tanaka 2026) is available on CRAN, with its source code hosted on GitHub. All
data and R code required to reproduce the ﬁgures are provided in the supplementary material, and the article was
prepared using Quarto.

<a id="p015-b007"></a>

<!-- p015-b007 -->
We used R v. 4.6.0 (R Core Team 2026) and the following R packages: ggcube v. 0.1.0 (Kling 2026), ggpattern v.
1.3.1 (FC et al. 2026), patchwork v. 1.3.2 (Pedersen 2025), sf v. 1.1.3 (Pebesma 2018, Pebesma & Bivand 2023),
tidyverse v. 2.0.0 (Wickham et al. 2019).

<a id="p015-b008"></a>

<!-- p015-b008 -->
References

<a id="p015-b009"></a>

<!-- p015-b009 -->
Banerjee, S., Carlin, B. P. & Gelfand, A. E. (2014), Hierarchical Modeling and Analysis for Spatial Data, Chapman
   & Hall/CRC Monographs on Statistics and Applied Probability, 2 edn, CRC Press.

<a id="p015-b010"></a>

<!-- p015-b010 -->
Bertin, J. (2010), Semiology of Graphics: Diagrams, Networks, Maps, Esri Press.
   URL: https://www.esri.com/en-us/esri-press/browse/semiology-of-graphics-diagrams-networks-maps

<a id="p015-b011"></a>

<!-- p015-b011 -->
Boukhelifa, N., Bezerianos, A., Isenberg, T. & Fekete, J.-D. (2012), ‘Evaluating sketchiness as a visual variable for
   the depiction of qualitative uncertainty’, IEEE Transactions on Visualization and Computer Graphics 18(12), 2769–
   2778.

<a id="p015-b012"></a>

<!-- p015-b012 -->
Brewer, C. A. (1994), Color use guidelines for mapping and visualization, in A. M. MacEachren & D. R. F. Taylor,
   eds, ‘Visualization in Modern Cartography’, Vol. 2 of Modern Cartography Series, Academic Press, pp. 123–147.
   URL: https://www.sciencedirect.com/science/article/pii/B9780080424156500144

<a id="p015-b013"></a>

<!-- p015-b013 -->
Brewer, C. A. (1997), ‘Evaluation of a model for predicting simultaneous contrast on color maps’, The Professional
   Geographer 49(3), 280–294.
   URL: https://doi.org/10.1111/0033-0124.00077

<a id="p015-b014"></a>

<!-- p015-b014 -->
Carr, D. B., Olsen, A. R. & White, D. (1992), ‘Hexagon mosaic maps for display of univariate and bivariate geograph-
   ical data’, Cartography and Geographic Information Systems 19(4), 228–236.

<a id="p015-b015"></a>

<!-- p015-b015 -->
Chernoff, H. (1973), ‘The use of faces to represent points in k-dimensional space graphically’, Journal of the American
   Statistical Association 68(342), 361–368.
   URL: http://www.jstor.org/stable/2284077

<a id="p015-b016"></a>

<!-- p015-b016 -->
Correll, M., Moritz, D. & Heer, J. (2018), Value-Suppressing Uncertainty Palettes, in ‘Proceedings of the 2018 CHI
   Conference on Human Factors in Computing Systems’, CHI ’18, Association for Computing Machinery, New York,
   NY, USA, pp. 1–11.
   URL: https://doi.org/10.1145/3173574.3174216

<a id="p015-b017"></a>

<!-- p015-b017 -->
Cressie, N. (2015), Statistics for Spatial Data, Revised Edition, Wiley Classics Library, 2 edn, John Wiley & Sons.

<a id="p015-b018"></a>

<!-- p015-b018 -->
Das, S., Baffour, B. & Richardson, A. (2022), ‘Prevalence of child undernutrition measures and their spatio-
   demographic inequalities in Bangladesh: An application of multilevel Bayesian modelling’, BMC Public Health
   22(1), 1008.

<a id="p015-b019"></a>

<!-- p015-b019 -->
Destrieux, C., Fischl, B., Dale, A. & Halgren, E. (2010), ‘Automatic parcellation of human cortical gyri and sulci
   using standard anatomical nomenclature’, NeuroImage 53(1), 1–15.
   URL: https://www.sciencedirect.com/science/article/pii/S1053811910008542

<a id="p015-b020"></a>

<!-- p015-b020 -->
Evans, B. J. (1997), ‘Dynamic display of spatial data-reliability: Does it beneﬁt the map user?’, Computers & Geo-
   sciences 23(4), 409–422.

<a id="p015-b021"></a>

<!-- p015-b021 -->
FC, M., Davis, T. L. & ggplot2 authors (2026), ggpattern: ‘ggplot2’ Pattern Geoms. R package version 1.3.1.
   URL: https://CRAN.R-project.org/package=ggpattern

<a id="p015-b022"></a>

<!-- p015-b022 -->
Fisher, P. F. (1993), ‘Visualizing uncertainty in soil maps by animation’, Cartographica 30(2-3), 20–27.

<a id="p015-b023"></a>

<!-- p015-b023 -->
15

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p016-b002"></a>

<!-- p016-b002 -->
Haroz, S. & Whitney, D. (2012), ‘How capacity limits of attention inﬂuence information visualization effectiveness’,
  IEEE Transactions on Visualization and Computer Graphics 18(12), 2402–2410.

<a id="p016-b003"></a>

<!-- p016-b003 -->
Healey, C. & Enns, J. (2012), ‘Attention and visual memory in visualization and computer graphics’, IEEE Transac-
   tions on Visualization and Computer Graphics 18(7), 1170–1188.

<a id="p016-b004"></a>

<!-- p016-b004 -->
Kennedy, J. T., Harms, M. P., Korucuoglu, O., Astaﬁev, S. V., Barch, D. M., Thompson, W. K., Bjork, J. M. & Anokhin,
  A. P. (2022), ‘Reliability and stability challenges in ABCD task fMRI data’, NeuroImage 252, 119046.
   URL: https://www.sciencedirect.com/science/article/pii/S1053811922001756

<a id="p016-b005"></a>

<!-- p016-b005 -->
Kinkeldey, C., MacEachren, A. M., Riveiro, M. & Schiewe, J. (2017), ‘Evaluating the effect of visually represented
   geodata uncertainty on decision-making: Systematic review, lessons learned, and recommendations’, Cartography
   and Geographic Information Science 44(1), 1–21.

<a id="p016-b006"></a>

<!-- p016-b006 -->
Kinkeldey, C., MacEachren, A. M. & Schiewe, J. (2014), ‘How to assess visual communication of uncertainty? a
   systematic review of geospatial uncertainty visualisation user studies’, The Cartographic Journal 51(4), 372–386.
   URL: https://doi.org/10.1179/1743277414Y.0000000099

<a id="p016-b007"></a>

<!-- p016-b007 -->
Kling, M. (2026), ggcube: 3D Plotting with ‘ggplot2’. R package version 0.1.0.
   URL: https://CRAN.R-project.org/package=ggcube

<a id="p016-b008"></a>

<!-- p016-b008 -->
Li, L., Ban, H., Wechsler, S. P. & Xu, B. (2018), 1.22 - spatial data uncertainty, in B. Huang, ed., ‘Comprehensive
   Geographic Information Systems’, Elsevier, Oxford, pp. 313–340.

<a id="p016-b009"></a>

<!-- p016-b009 -->
Lucchesi, L. R., Kuhnert, P. M. & Wikle, C. K. (2021), ‘Vizumap: an R package for visualising uncertainty in spatial
   data’, Journal of Open Source Software 6(59), 2409.
   URL: https://doi.org/10.21105/joss.02409

<a id="p016-b010"></a>

<!-- p016-b010 -->
Lucchesi, L. R. & Wikle, C. K. (2017), ‘Visualizing uncertainty in areal data with bivariate choropleth maps, map
   pixelation and glyph rotation’, Stat 6(1), 292–302.
   URL: https://onlinelibrary.wiley.com/doi/abs/10.1002/sta4.150

<a id="p016-b011"></a>

<!-- p016-b011 -->
Ma, X. & Tanaka, E. (2026), ggincerta: Extend ‘ggplot2’ with Layers and Scales for Spatial Uncertainty Visualization.
   R package version 0.2.1.
   URL: https://CRAN.R-project.org/package=ggincerta

<a id="p016-b012"></a>

<!-- p016-b012 -->
MacEachren, A. M. (1992), ‘Visualizing uncertain information’, Cartographic Perspectives (13), 10–19.

<a id="p016-b013"></a>

<!-- p016-b013 -->
MacEachren, A. M., Robinson, A., Hopper, S., Gardner, S., Murray, R., Gahegan, M. & Hetzler, E. (2005), ‘Visualiz-
   ing geospatial information uncertainty: What we know and what we need to know’, Cartography and Geographic
  Information Science 32(3), 139–160.

<a id="p016-b014"></a>

<!-- p016-b014 -->
MacEachren, A. M., Roth, R. E., O’Brien, J., Li, B., Swingley, D. & Gahegan, M. (2012), ‘Visual semiotics
  & uncertainty visualization: An empirical study’, IEEE Transactions on Visualization and Computer Graphics
   18(12), 2496–2505.

<a id="p016-b015"></a>

<!-- p016-b015 -->
Mason, H., Cook, D., Goodwin, S. & VanderPlas, S. (2026), ggdibbler: Add Uncertainty to Data Visualisations. R
   package version 0.6.5.
   URL: https://CRAN.R-project.org/package=ggdibbler

<a id="p016-b016"></a>

<!-- p016-b016 -->
Mason, H., Rogers, R., Kleffner, A. & Cook, D. (2026), ‘Colour blinded by the noise’.
   URL: https://arxiv.org/abs/2608.17976

<a id="p016-b017"></a>

<!-- p016-b017 -->
Morris, C. J., Ebert, D. S. & Rheingans, P. L. (2000), Experimental analysis of the effectiveness of features in Chernoff
   faces, in W. R. Oliver, ed., ‘28th AIPR Workshop: 3D Visualization for Data Exploration and Decision Making’,
  Vol. 3905, International Society for Optics and Photonics, SPIE, pp. 12 – 17.
   URL: https://doi.org/10.1117/12.384865

<a id="p016-b018"></a>

<!-- p016-b018 -->
Munzner, T. (2014), Visualization Analysis and Design, A K Peters/CRC Press, New York.

<a id="p016-b019"></a>

<!-- p016-b019 -->
Murrell, P. (2026), How Data Visualisation Works, The University of Auckland. Version 0.9 (build 2026-03-24).

<a id="p016-b020"></a>

<!-- p016-b020 -->
Pang, A., Wittenbrink, C. & Lodha, S. (1997), ‘Approaches to uncertainty visualization’, The Visual Computer
   13(8), 370–390.

<a id="p016-b021"></a>

<!-- p016-b021 -->
Pebesma, E. (2018), ‘Simple Features for R: Standardized Support for Spatial Vector Data’, The R Journal 10(1), 439–
  446.
   URL: https://doi.org/10.32614/RJ-2018-009

<a id="p016-b022"></a>

<!-- p016-b022 -->
16

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
A PREPRINT - OCTOBER 30, 2026

<a id="p017-b002"></a>

<!-- p017-b002 -->
Pebesma, E. & Bivand, R. (2023), Spatial Data Science: With applications in R, Chapman and Hall/CRC.
   URL: https://r-spatial.org/book/

<a id="p017-b003"></a>

<!-- p017-b003 -->
Pedersen, T. L. (2025), patchwork: The Composer of Plots. R package version 1.3.2.
   URL: https://CRAN.R-project.org/package=patchwork

<a id="p017-b004"></a>

<!-- p017-b004 -->
Prener, C., Grossenbacher, T., Zehr, A. & Stevens, J. (2022), ‘biscale: Tools and Palettes for Bivariate Thematic
   Mapping’.
   URL: https://cran.r-project.org/web/packages/biscale/index.html

<a id="p017-b005"></a>

<!-- p017-b005 -->
R Core Team (2026), R: A Language and Environment for Statistical Computing, R Foundation for Statistical Com-
   puting, Vienna, Austria.
   URL: https://www.R-project.org/

<a id="p017-b006"></a>

<!-- p017-b006 -->
Sahr, K., White, D. & Kimerling, A. J. (2003), ‘Geodesic discrete global grid systems’, Cartography and Geographic
  Information Science 30(2), 121–134.

<a id="p017-b007"></a>

<!-- p017-b007 -->
Stone, M. (2016), A Field Guide to Digital Color, A K Peters/CRC Press, New York.
Taylor, A. R., Watson, J. A. & Buckee, C. O. (2020), ‘Pixelate to communicate: visualising uncertainty in maps of

<a id="p017-b008"></a>

<!-- p017-b008 -->
disease risk and other spatial continua’. arXiv:2005.11993 [stat].
   URL: http://arxiv.org/abs/2005.11993
Wickham, H. (2010), ‘A layered grammar of graphics’, Journal of Computational and Graphical Statistics 19(1), 3–
   28.
Wickham, H. (2016), ggplot2: Elegant Graphics for Data Analysis, Springer-Verlag New York.
   URL: https://ggplot2.tidyverse.org
Wickham, H., Averick, M., Bryan, J., Chang, W., McGowan, L. D., François, R., Grolemund, G., Hayes, A., Henry,
   L., Hester, J., Kuhn, M., Pedersen, T. L., Miller, E., Bache, S. M., Müller, K., Ooms, J., Robinson, D., Seidel, D. P.,
   Spinu, V., Takahashi, K., Vaughan, D., Wilke, C., Woo, K. & Yutani, H. (2019), ‘Welcome to the tidyverse’, Journal
   of Open Source Software 4(43), 1686.
Wilkinson, L. (2005), The Grammar of Graphics, Statistics and Computing, Springer-Verlag, New York.
   URL: http://link.springer.com/10.1007/0-387-28695-0

<a id="p017-b009"></a>

<!-- p017-b009 -->
17
