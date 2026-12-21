---
id: "correll2018task"
title: "Value-Suppressing Uncertainty Palettes"
source_file: "The Art of Uncertain Topoplots/papers/studies/correll2018task.pdf"
source_sha256: "cceb70d9b044e489d263d5c8d23f585050e90a8cb86325b9883c5147b3689817"
extraction_format: 1
---

# Value-Suppressing Uncertainty Palettes — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
CHI 2018 Paper                                                                                                  CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p001-b002"></a>

<!-- p001-b002 -->
Value-Suppressing Uncertainty Palettes

<a id="p001-b003"></a>

<!-- p001-b003 -->
Michael Correll           Dominik Moritz                                                                                                   Jeffrey Heer
   Tableau Research     University of Washington                                                                                       University of Washington

<a id="p001-b004"></a>

<!-- p001-b004 -->
mcorrell@tableau.com  domoritz@cs.washington.edu                                                                                             jheer@uw.edu

<a id="p001-b005"></a>

<!-- p001-b005 -->
ABSTRACT                                                                                                           Bivariate Map of                 Value Suppressing
Understanding uncertainty is critical for many analytical tasks.                                                Value and Uncertainty               Uncertainty Palette
One common approach is to encode data values and uncer-
tainty values independently, using two visual variables. These                                                  Low Value  High Value  Low Value                         High Valu
resulting bivariate maps can be difﬁcult to interpret, and in-                                                                                                                      e
terference between visual channels can reduce the discrim-                                    Low Uncertainty
inability of marks. To address this issue, we contribute Value-                                                                                                          Low Uncerta
Suppressing Uncertainty Palettes (VSUPs). VSUPs allocate                                                                                                                         inty
larger ranges of a visual channel to data when uncertainty
is low, and smaller ranges when uncertainty is high. This                                     High Uncertainty                                      High Unc
non-uniform budgeting of the visual channels makes more                                                                                                   ertainty
economical use of the limited visual encoding space when
uncertainty is low, and encourages more cautious decision-                                                                             Sample Data
making when uncertainty is high. We demonstrate several
examples of VSUPs, and present a crowdsourced evaluation                                      Figure 1: A standard bivariate map (left) and a VSUP (right),
showing that, compared to traditional bivariate maps, VSUPs                                   used to encode an identical 10x10 grid of random data. Both
encourage people to more heavily weight uncertainty informa-                                  use the same visual channels to encode value (position along
tion in decision-making tasks.                                                                the Viridis [46] color map) and uncertainty (lightness and
                                                                                              saturation). However, the VSUP uses a tree-like structure to
ACM Classiﬁcation Keywords                                                                    allocate colors, deﬁning more bins when uncertainty is low.
H.5.0. Information Interfaces and Presentation (e.g. HCI):                                    This non-uniform budgeting affords better discrimination be-
General                                                                                       tween values when uncertainty is low, even though the VSUP
                                                                                              has fewer color bins (in this case, 15 to the bivariate map’s 16).
Author Keywords                                                                               This tree-like structure also discourages analysis in regions
Uncertainty Visualization; Color Perception; Thematic Maps;                                   where uncertainty may be unacceptably high.
Semiotics.
                                                                                              mark properties. Due to the interference and interplay be-
INTRODUCTION                                                                                  tween different visual variables, bivariate maps may suffer
Uncertainty is an inescapable component of collecting, analyz-                                from limited discriminability.
ing, and presenting data. A common goal in the communica-
tion of uncertainty is promoting uncertainty-aware decisions:                                 In this paper, we contribute Value-Suppressing Uncertainty
the audience should be aware of the risks and rewards of cer-                                 Palettes (VSUPs) for integrating data and uncertainty informa-
tain decisions, modulate their conﬁdence in their conclusions,                                tion in visualizations. VSUPs intentionally alias together data
and perhaps refrain from making a decision at all if there is                                 values with high uncertainty, affording greater discriminability
too much uncertainty. A way that designers can contribute to                                  as uncertainty decreases. Traditional bivariate maps might
this goal is by ensuring that uncertainty information is well-                                be thought of as a 2D square, with differing outputs for each
integrated with the rest of the data. That is, it should be                                   combination of value and uncertainty. In contrast, VSUPs can
difﬁcult to discount or ignore the uncertainty in a dataset.                                  be conceptualized as arcs: as uncertainty increases, values are
                                                                                              mapped to smaller and smaller sets of outputs, culminating
Simultaneous presentation of uncertainty and value necessi-                                   in a singularity where all inputs are mapped to an identical,
tates the construction of a bivariate map — a relation, in terms                              highly uncertain mark regardless of data value. Figure 1 shows
of visual variables, between 2-tuples (value, uncertainty) and                                examples of both a traditional bivariate map and a VSUP.

<a id="p001-b006"></a>

<!-- p001-b006 -->
Permission to make digital or hard copies of all or part of this work for personal or         We describe the motivations for VSUPs, provide examples of
classroom use is granted without fee provided that copies are not made or distributed         their utility for decision-making under uncertainty, and assess
for proﬁt or commercial advantage and that copies bear this notice and the full citation      VSUPs in a crowdsourced experiment. Our results indicate
on the ﬁrst page. Copyrights for components of this work owned by others than the
author(s) must be honored. Abstracting with credit is permitted. To copy otherwise, or
republish, to post on servers or to redistribute to lists, requires prior speciﬁc permission
and/or a fee. Request permissions from permissions@acm.org.

<a id="p001-b007"></a>

<!-- p001-b007 -->
CHI 2018, April 21–26, 2018, Montreal, QC, Canada

<a id="p001-b008"></a>

<!-- p001-b008 -->
© 2018 Copyright held by the owner/author(s). Publication rights licensed to ACM.
ISBN 978-1-4503-5620-6/18/04. . . $15.00
DOI: https://doi.org/10.1145/3173574.3174216

<a id="p001-b009"></a>

<!-- p001-b009 -->
Paper 642                                                                                                                                                                Page 1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
CHI 2018 Paper                                                      CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p002-b002"></a>

<!-- p002-b002 -->
that VSUPs create close integration between uncertainty and         value and uncertainty of a given data point requires consult-
data. This integration has a demonstrable effect on decision-       ing two separate charts. To integrate uncertainty information
making, leading viewers to make more cautious choices that          into an analysis, we focus on the construction of bivariate
avoid high uncertainty.                                             maps, where value and uncertainty information is displayed
                                                                    simultaneously in a spatially co-located manner.
RELATED WORK
Despite the acknowledged importance of uncertainty in un-           Bivariate maps can, in principle, be constructed from the com-
derstanding data, explicit representations of uncertainty are       bination of any two visual variables (such as shape and color,
often missing from visualizations [5]. This is partially due        or size and texture). For example Ware’s “textons” [49] over-
to the complexity of uncertainty as a concept. In typologies        lay glyphs on top of regions to simultaneously encode two
from Thomson et al. [42] and Buttenﬁeld & Beard [7], the            quantitative values. However, for spatial visualizations like
authors note that many, occasionally contradictory, concepts        choropleth maps, heatmaps, and treemaps, visual channels
can fall under the category of “uncertainty,” including data        such as position and length are reserved for data variables
quality, sampling error, credibility, and provenance.               other than value (such as geographic location or relative size).
                                                                    In these situations, data value is often encoded using color.
Reviewing the state of the art in uncertainty visualization in      Bivariate maps in these settings therefore typically rely on
the ﬁeld, Greithe et al. [20] and Brodlie et al. [6] present        a visual channel related to color for encoding a secondary
lists of potential techniques for conveying uncertainty in con-     variable, such as opacity [39] or pixel noise [26].
cert with data. Some of these options (interaction, animation,
and soniﬁcation) are not applicable for static charts; even for     Colors in univariate quantitative color maps should be sufﬁ-
dynamic charts, many users do not interact with charts in suf-      ciently far apart as to be perceptually distinguishable [48], and
ﬁcient detail to recover uncertainty information [44]. While        vary in lightness as well as hue to afford an implicit ordering
we acknowledge the potential utility of these techniques in         of value [2, 37]. Different choices of color maps can high-
uncertainty visualization (for instance, the animation used         light different features of the data, and should be chosen with
to convey sampling error in Hullman et al.’s Hypothetical           care [38]. These principles extend to bivariate color maps,
Outcome Plots [24]), we limit the scope of our discussion to        with the additional consideration that our perception of color
techniques which center on static charts.                           channels lacks orthogonality. That is, while we can perceive
                                                                    e.g., the height of a bar in a bar chart independently of its
Visual Variables for Uncertainty                                    width, a particular property of a color (e.g., its redness, satu-
One challenge of uncertainty visualization is that the decision     ration, transparency, etc.) affect how its other properties are
to explicitly encode uncertainty increases the dimensionality       perceived [15, 50]. Many color channels such as hue and satu-
of the data, and so requires the use of (at least one) additional   ration are therefore perceptually integral, which complicates
visual channel [6]. Uncertainty therefore inherently increases      their use in bivariate maps.
the visual complexity of a visualization. When the data are
already complex to convey, and many of the more common or           Another recurring design consideration when constructing
accurate visual variables are in use, allocating an additional di-  color maps is whether to quantize data into a discrete set of
mension is non-trivial. As the number of dimensions increases,      colors, or to encode data using a continuous mapping. While
ﬁnding visual variables that are both perceptually accurate (in     continuous color maps afford greater ﬁdelity in presenting val-
either estimation of quantity or discrimination of category)        ues [32], non-linearity in human color perception introduces
as well as perceptually separable from all the other encoding       errors in extracting numeric values from continuous colors [2].
channels, becomes increasingly difﬁcult.                            Quantizing a color map is therefore an exercise in balancing
                                                                    perceptual error and quantization error [13]. Discrete maps
A further hurdle is that not all visual variables are well-suited   offer ﬁner control over this balance, which can result in better
for conveying uncertainty. MacEachren et al. [27] evaluate          performance in tasks involving heatmaps [34].
a number of visual variables with respect to their semiotic
ﬁt for representing uncertainty. They observe that certain          In general, the quality of bivariate color maps is a multivariate
visual variables such as blurriness and transparency seem to        measure involving consideration of not just the component
have a more intuitive connection to uncertainty than other          color channels, but also the interpolation scheme and the color
variables such as shape or hue. Unfortunately, Boukhelifa           of the surround [1]. However, even simple bivariate maps can
et al. [4] ﬁnd that many visual variables habitually used for       be difﬁcult for a general audience to interpret: due to their
conveying uncertainty, such as blur and value, are also difﬁcult    additional complexity, Wainer & Francolini [47] reported high
to estimate. This results in a preference/performance gap           levels of error for participants even for “elementary” graph
where designers must choose between encoding uncertainty            reading tasks, and additionally that bivariate legends were
in a way that is intuitive but error prone, or use higher ﬁdelity   more difﬁcult to memorize and internalize than their univariate
channels that may not intuitively convey uncertainty.               equivalents. Therefore, bivariate maps in practice are often
                                                                    limited to a small set of output colors [36, 43] (say, a 4x4
Bivariate Maps                                                      matrix as in Figure 1).
While uncertainty can be visualized entirely separately from
the rest of the data (for instance, in a juxtaposed chart), this    Given that bivariate maps, for reasons of either practicality
runs the risk that uncertainty information becomes ignor-           or perceptual ﬁdelity, have only a limited budget of outputs,
able [31]. It also complicates analysis, as interpreting the        we adapt an insight from Dunn [14] that these limited cate-

<a id="p002-b003"></a>

<!-- p002-b003 -->
Paper 642                                                           Page 2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
CHI 2018 Paper                                                      CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p003-b002"></a>

<!-- p003-b002 -->
gories ought to be assigned with regards to their importance to     statistically spurious visual patterns, and the highlighting of
analysis tasks, rather than uniformly. Our Value-Suppressing        regions of interest [11].
Uncertainty Palettes apply this insight to data with uncertainty.
Frequently, uncertain information ought to be weighted less         VSUPs rely on an underlying quantization tree that governs
heavily in a decision-making process, or have less prominence       how values are discretized. Values above a certain uncertainty
in an analysis, than information with high certainty.               threshold are mapped to a singular “root” node. As uncertainty
                                                                    decreases, the tree branches into leaves, which evenly divide
Correll et al. [8, 9] use a precursor of VSUPs in their             the data domain. The data value of a parent is the midpoint
LayerCake genomics visualization tool, where marks repre-           of all of its children. These leaves can then branch again, up
senting genomic data with increasing uncertainty are mapped         to a designer-speciﬁed stopping point. The layers quantize
to a smaller and smaller set of increasingly grey colors, creat-    the uncertainty domain, and sibling nodes quantize the data
ing the effect of uncertain values retreating into a “conﬁdence     domain. Figure 1 shows a VSUP with a tree with a branching
fog” while highly certain values remain prominent. Other bi-        factor of 2 and 4 layers, resulting in an output range with 15
variate visualizations implicitly alias together uncertain values   distinct colors.
through perceptual integrality. For instance, if uncertainty is
encoded by transparency, a maximally uncertain glyph may be         Since the visual channel used to encode uncertainty (e.g.,
entirely transparent, and so impossible to distinguish from any     saturation, lightness, transparency) often reduces the ability of
other maximally uncertain glyph. Other channels with a semi-        people to distinguish colors, VSUPs have the added beneﬁt
otic connection to uncertainty, such as saturation, value, blur,    of creating bivariate palettes that are perceptually easier to
or size, have similar deleterious effects on the disambiguation     distinguish, by reducing color resolution in precisely the areas
of colors and shapes. In both cases, the property of aliasing       where color disambiguation would be most difﬁcult anyway.
is ad hoc, and places no guarantees on the discriminability         For instance, the two closest colors in the VSUP in Figure 1
of colors. The binning and degradation approach of VSUPs            are 1.4 units farther apart in CIELAB color space than the two
makes the choice to alias values explicit to both the designer      closest colors in the traditional bivariate map.
and the viewer, and results in a bivariate mapping with known
perceptual properties.                                              JavaScript code for generating VSUPs for use in D3 [3] charts
                                                                    is available at https://github.com/uwdata/vsup.
VALUE-SUPPRESSING UNCERTAINTY PALETTES
Value-Suppressing Uncertainty Palettes (VSUPs) are a tech-          Design Considerations
nique for creating bivariate maps of data value and uncertainty.    There are multiple choices that designers must make before
VSUPs make two central assumptions about bivariate maps:            creating a VSUP. Speciﬁcally, they must choose which visual
                                                                    channels map to value (1), uncertainty (2), and the structure
1. There is a limited budget for perceptual discriminability.       of the underlying VSUP tree (3).

<a id="p003-b003"></a>

<!-- p003-b003 -->
2. Differences among certain data are more germane than             When selecting a visual channel to represent uncertainty, we
   differences among uncertain data.                                recommend channels with both a strong semiotic connection
                                                                    to uncertainty (such as those recommended by MacEachren et
In some cases, these assumptions are violated. For instance, an     al. [27]) as well as a relatively large number of perceptually
analyst might be interested in “long tail risks” or other “black    distinguishable levels (such as those evaluated by Boukhelifa
swan events,” where the impact of a value, no matter how            et al. [4]). Here, we focus on a combination of increasing
uncertain, must be considered and planned for [41]. Other           luminance and decreasing saturation, as in Hengl & Tooma-
analysis tasks (such as ﬁltering out outliers), require increased,  nian [23]. Correll & Gleicher [10] provide evidence that even
rather than decreased, discriminability when uncertainty is         audiences without statistical training can successfully interpret
high. However, for many information fusion tasks, the as-           uncertainty information encoded in these channels.
sumption is that uncertainty is related to data quality, or the
variability of data values [35].                                    When selecting a visual channel to represent value, the de-
                                                                    signer should consider the perceptual integrality of the value
If both of these assumptions hold, then it follows that the         and uncertainty visual channels. For instance, we use the
designer of a bivariate map should allocate more mark types         Viridis [46] color map frequently in this paper, as many stan-
to certain values, and fewer mark types to uncertain values.        dard color ramps (such as sequential ColorBrewer [22] ramps),
VSUPs codify this decision by reducing the number of mark           following usual best practices, interpolate in both hue and lu-
categories for representing value as uncertainty increases.         minance [48]. This interpolation in luminance interferes with
This means that data encoded using a VSUP will make visible         our uncertainty encoding, introducing ambiguity. Ramps such
only the largest of differences in uncertain data, but highlight    as Viridis, which avoid very light and very dark colors, reduce
comparatively small differences in value when uncertainty           this ambiguity.
is low. VSUPs therefore act as both a ﬁltering mechanism
(in that values with too much uncertainty are mapped to the         When determining the quantization tree, the design should be
same glyph), as well as an implicit test of effect size (in that    careful to avoid having too many output colors. For reasons
smaller and smaller changes in value are visible as uncertainty     of memorability and complexity, Wainer & Francolini [47]
decreases). This strategy of dampening low quality or highly        suggest no more than 16 distinct outputs in bivariate maps. For
uncertain values in maps in order to focus on more informative      a binary quantization tree, this results in a maximum tree depth
regions has measurable beneﬁts, including the removal of            of 4, as seen in Figure 1. In general, for tasks that require

<a id="p003-b004"></a>

<!-- p003-b004 -->
Paper 642                                                           Page 3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Wednesday                                                                                                        Day of the Week                                        0
                                                                                                                                                                                                                                         1
                                                                       Thursday                                                                                                                                                    2            Standar
                                                                                                                                                                                                                             3                       d Mean
                                                                       Friday                                                                                                                                          4                                  E
                                                                                                                                                                                                                                                           rror
CHI 2018 Paper                                                         Saturday                                                                                                                                                                                                                         CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p004-b002"></a>

<!-- p004-b002 -->
Sunday

<a id="p004-b003"></a>

<!-- p004-b003 -->
0 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24
                                                       Departure Time

<a id="p004-b004"></a>

<!-- p004-b004 -->
Monday                         Departure Delay (minutes)
                                                                                                                                                                             Tuesday
                                                                                                                                                                             Wednesday                   0     10  20         30                   40
                                                                                                                                                                             Thursday
                                                                                                                                                                             Friday                                                                    0
                                                                                                                                                                             Saturday
                                                                                                                                                                             Sunday     Day of the Week                                                1      Standard Mean Error
0 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24
                                                       Departure Time                                                                                                                                                                                  2

<a id="p004-b005"></a>

<!-- p004-b005 -->
3

<a id="p004-b006"></a>

<!-- p004-b006 -->
4

<a id="p004-b007"></a>

<!-- p004-b007 -->
Clinton Lead

<a id="p004-b008"></a>

<!-- p004-b008 -->
-20  -10  0        10      20

<a id="p004-b009"></a>

<!-- p004-b009 -->
8

<a id="p004-b010"></a>

<!-- p004-b010 -->
6                   Lead / Margin of Error

<a id="p004-b011"></a>

<!-- p004-b011 -->
Figure 2: Average departure delay for different times of the                                                                                                                                                                                                                                                                           4
day and days of the week visualized with a 2D uncertainty
map. Horizontal position is the hour of scheduled departure,                                                                                                                                                                                                                                                                           2
and vertical position is the day of the week.
                                                                                                                                                                                                                                                                                                                                       0

<a id="p004-b012"></a>

<!-- p004-b012 -->
Monday                            Departure Delay (minutes)                                                                Figure 4: Polling data prior to the 2016 U.S. Presidential
                                                                                                                                                                             Tuesday                                                                                                                    Election, encoded in a traditional 2D bivariate map. The
                                                                                                                                                                             Wednesday                         5 10 15 20 25 30 35                     40                                               redness and blueness show the polling lead for Trump and
                                                                                                                                                                             Thursday                                                                                                                   Clinton, respectively. But many polls had high margins of
                                                                                                                                                                             Friday                      0                                                                                              error, creating uncertainty about the election results.
                                                                                                                                                                             Saturday
                                                                                                                                                                             Sunday     Day of the Week                                                    0
0 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24
                                                       Departure Time                                                                                                                                                                           Standar1
                                                                                                                                                                                                                                                     d Mean
                                                                                                                                                                                                                                                          E2
                                                                                                                                                                                                                                                           rror
                                                                                                                                                                                                                              3

<a id="p004-b013"></a>

<!-- p004-b013 -->
4

<a id="p004-b014"></a>

<!-- p004-b014 -->
Figure  3:  Flight  delay          data                                Monday  with                                                                                                                    a VSUP. Departure Delay (minutes)
                                                                                                                                                                                                            0  10      20         30                   40
                                                  encoded

<a id="p004-b015"></a>

<!-- p004-b015 -->
Tuesday                                                                                                                                                                             0

<a id="p004-b016"></a>

<!-- p004-b016 -->
Wednesday                                                                                                        Day of the Week                                                    1                       Standard Mean Error            Clinton Lead

<a id="p004-b017"></a>

<!-- p004-b017 -->
Thursday                                                                                                                  -20  -15 -10 -5 0 5 10 15      20
                                                                                                                                                                                                                                                                      2
                                                                                                                                                                                                                                                                                                                                           8
ﬁner-grade distinctions between uncertFaridaiynty, the depth of the

<a id="p004-b018"></a>

<!-- p004-b018 -->
tree could be increased. For tasks invoSatlurvdaying ﬁner-grade d3is-                                                                                                                                                                                                                                                           Lead / M6
                                                                                                                                                                                                                                                                                                                                     argin of E
tinctions between value, the branching fSaundcay tor of the tree cou4ld                                                                                                                                                                                                                                                                    rror4

<a id="p004-b019"></a>

<!-- p004-b019 -->
06      7 8 9 10 11 12 13 14 15 16 17  18 19 20  21 22 23 24          increase                                                                                                                                the         number                                                                                          2

<a id="p004-b020"></a>

<!-- p004-b020 -->
be   increased. However,                these     factors
                 Departure Time

<a id="p004-b021"></a>

<!-- p004-b021 -->
of colors, and so designers should moderate between legend                                                                                                                                                                                                                                                           0

<a id="p004-b022"></a>

<!-- p004-b022 -->
complexity and data ﬁdelity. Beyond these two parameters,                                                                                                                                                                                                                                               Figure 5: Polling data prior to the 2016 U.S. Presidential
                                                                                                                                                                                                                                                                                                        Election, encoded with a VSUP.
non-uniform binning would allow the designer to target par-

<a id="p004-b023"></a>

<!-- p004-b023 -->
ticular distributions or important subregions of the data that

<a id="p004-b024"></a>

<!-- p004-b024 -->
would otherwise be difﬁcult to visualize in a limited palette,

<a id="p004-b025"></a>

<!-- p004-b025 -->
as in Dunn’s [14] dynamic bivariate maps. As an additional                                                                                                                                                                                                                                              has sufﬁcient color resolution to show a quasi-linear trend.
                                                                                                                                                                                                                                                                                                        Uncertainty is high only for a few bins for which there are
form of control, prior tools using VSUP-like techniques, such                                                                                                                                                                                                                                           small number of ﬂights, either on the weekends or late at night.
                                                                                                                                                                                                                                                                                                        The VSUP does not obscure any signiﬁcant trends in the high
as LayerCake [8], allow the analyst to control the bins in the                                                                                                                                                                                                                                          uncertainty data, despite having fewer color categories overall.

<a id="p004-b026"></a>

<!-- p004-b026 -->
tree through interaction with the color legend.                                                                                                                                                                                                                                                         2016 Pre-Election Polling
                                                                                                                                                                                                                                                                                                        Using a public data set from Wikipedia [51] of the statewide
EXAMPLES                                                                                                                                                                                                                                                                                                polls that were conducted closest to the 2016 U.S. presidential
                                                                                                                                                                                                                                                                                                        election, we created a choropleth map showing which candi-
We present a set of examples showing how VSUPs can be                                                                                                                                                                                                                                                   date was leading in the polls. We calculated uncertainty as the
applied to real-world datasets. VSUPs allocate color bins                                                                                                                                                                                                                                               size of the lead in terms of margin of error (lead/margin). The
asymmetrically amongst value and uncertainty regions, afford-                                                                                                                                                                                                                                           AP style guide for reporters suggests that a candidate leading
ing greater discriminability in regions of the chart that warrant                                                                                                                                                                                                                                       by more than two margins of error is said to be “signiﬁcantly
closer scrutiny, while discouraging exploration of regions with                                                                                                                                                                                                                                         ahead” in the polls [17]. As the lead becomes closer to the mar-
noisy or unreliable signals.                                                                                                                                                                                                                                                                            gin of error, there is more doubt about the electoral outcome,
                                                                                                                                                                                                                                                                                                        and smaller leads are less deﬁnitive.
Air Travel Delay
Using a public data set from the U.S. Bureau of Transporta-                                                                                                                                                                                                                                             By providing more color categories when the margin of error
tion Statistics [33], we created a heatmap showing average                                                                                                                                                                                                                                              was relatively small, the VSUP map shows that, in many of the
ﬂight delay for different times of the day and days of the                                                                                                                                                                                                                                              states leaning towards Hillary Clinton, her lead was quite small.
week fopr U.S. carriers in January 2017. We use standard er-                                                                                                                                                                                                                                            The VSUP map, by limiting inferences about which candidate
ror (s / n) as our measure of uncertainty. We created two                                                                                                                                                                                                                                               was leading when the uncertainty is high, also prevents the
alternate heatmaps of this delay information. Figure 2 shows                                                                                                                                                                                                                                            viewer from making strong claims about the outcome of the
a traditional bivariate map, whereas Figure 3 shows a VSUP                                                                                                                                                                                                                                              election in highly volatile states, even if a state is leaning one
generated under the same constraints.                                                                                                                                                                                                                                                                   way or the other. Given the relative volatility in polling data,
                                                                                                                                                                                                                                                                                                        this caution is warranted.
Both maps illustrate a similar trend: ﬂight delays are shorter
towards the beginning of the day, increasing on average over
time. The traditional bivariate map affords only a coarse
examination of this trend: two visible “blocks” of color, early
in the day, and later in the afternoon. The VSUP, in contrast,

<a id="p004-b027"></a>

<!-- p004-b027 -->
Paper 642                                                                                                                                                                                                                                                                                                            Page 4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
CHI 2018 Paper                                                      CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p005-b002"></a>

<!-- p005-b002 -->
EVALUATION                                                          types. This resulted in (4+4+2+1)=11 valid targets. For each
We performed two crowdsourced experiments on Amazon’s               trial, we placed one example of each of these 11 targets ran-
Mechanical Turk to evaluate the effectiveness of VSUPs for          domly in a heatmap; the remaining 13 cells of the heatmap
integrating uncertainty and value information in visualizations.    were randomly sampled from this target list. Thus there could
This focus on integration meant that we limited our experimen-      be multiple correct locations in each trial, deterring a strategy
tal tasks to scenarios where the participants needed to consider    of looking for “oddball” colors.
both value and uncertainty before making a decision. Each
experiment focused on one of two separate tasks:                    We selected this task both as a way of assessing the ability
                                                                    of people to successfully encode and decode values using a
1. An identiﬁcation task, where we gave participants charts         bivariate map, and to provide training for the prediction task
   with value and uncertainty information, and asked them to        (since we reused the bivariate maps in that task). We measured
   locate speciﬁc regions. E.g., “click on the region of the        performance both in terms of accuracy (did the participant
   chart with a value of 0.1 and an uncertainty of 0.2.”            select the correct point) as well as response time.

<a id="p005-b003"></a>

<!-- p005-b003 -->
2. A prediction task, inspired by the game Battleship, where        We recruited 24 participants for this task: 12 female, 12 male,
   we gave participants charts with both forecast and forecast      (Mage= 31, SDage = 7.8). Each of the participants saw the data
   uncertainty information, and asked the participants to place     encoded as each of 8 types of bivariate encoding and legend,
   tokens on the board in order to minimize danger. E.g.,           with 8 replications, for a total of 64 stimuli. Figure 6 shows
   “place your 5 ships on the safest locations on the board.”       these factor levels.

<a id="p005-b004"></a>

<!-- p005-b004 -->
We limited our population to Turkers from the United States,        Hypotheses
with a prior task approval rate of at least 90%. As the experi-     We had two initial hypotheses, informed by prior work:
mental tasks required multi-hue color perception, we presented
participants with a set of Ishihara plates [21] as a pre-test, and  1. Juxtaposed maps, by introducing a second search task to
excluded participants who either misidentiﬁed the values in            the identiﬁcation task (searching for the proper values in
the plates, or who self-reported as having a color vision de-          two, rather than one map), would have poorer performance
ﬁciency (CVD) in the post-test. Based on piloting, we paid             than other conditions.
participants $2 for participation, for a target rate of $8/hour.
After completion of the main tasks, we solicited demographic        2. Continuous maps require more speciﬁc and accurate color
information, including a risk aversion assay from Mandrik &            matching between value and color, and so would have
Bao [29]. Participants from the ﬁrst experiment were excluded          poorer performance than discrete conditions.
from participating in the second.
                                                                    We had no strong hypotheses about the shape of the legend
Experimental materials, including data tables and stimuli           (square vs. wedge), but, as the wedge shape makes more uncer-
generation code, are available at https://github.com/uwdata/        tain bins in the legend smaller (and thus potentially harder to
vsup-paper.                                                         disambiguate), we included it as a check against VSUPs which
                                                                    explicitly alias uncertain values. For this identiﬁcation task,
Identiﬁcation Experiment                                            which did not involve reasoning with uncertainty, but simply
We wished to determine what effects, if any, our various design     matching colors to a color legend, we also did not have strong
considerations had on performance at a basic analysis task:         hypotheses about performance differences between VSUPs
using a bivariate legend to interpret a heatmap. There are a        and traditional discrete bivariate maps.
number of design decisions to be made even after one has
determined which two visual channels will be used to encode         Results
value and uncertainty. In particular:                               We performed a repeated measures ANOVA on our results to
                                                                    measure the effect of juxtaposed versus superimposed maps,
1. Whether or not to juxtapose or superimpose the data and          and continuous versus discrete legends, on accuracy. Partici-
   uncertainty maps.                                                pant ID was included as a random effect. Figure 7 shows the
                                                                    performance of each of our 8 conditions.
2. Whether or not to discretize each visual channel, or encode
   values continuously.                                             The results support our ﬁrst hypothesis. Juxtaposition was
                                                                    a signiﬁcant effect (F(1, 166) = 5.5,p = 0.02). A post-hoc
3. Whether or not to use a square legend, which gives equal         t-test conﬁrmed (t = 2.5, p = 0.01) that superimposed charts
   area to each bin, or a wedge legend, which reduces in size       (M = 0.58, SD = 0.50) performed signiﬁcantly better than jux-
   as uncertainty increases.                                        taposed (M = 0.51, SD = 0.49) ones. For our identiﬁcation
                                                                    task, juxtaposition requires at least two search tasks (one to
4. If discretizing, whether to employ a VSUP or a standard          locate squares with the correct data value, another to locate
   quantization scheme.                                             ones with the correct uncertainty value), which introduces
                                                                    additional error compared to conditions where value and un-
For the identiﬁcation task, we gave participants a 5x5 heatmap,     certainty are displayed simultaneously.
and asked them to click on a region of the heatmap that en-
codes a particular (value, uncertainty) pair. To support compa-     The results also support our second hypothesis. Discretization
rability across conditions, we chose a set of target pairs such     was a signiﬁcant effect (F(1, 166) = 30,p < 0.01). A post-hoc
that each target mapped to a unique color across all encoding       t-test conﬁrmed (t = 6.1, p < 0.01) that charts with discrete

<a id="p005-b005"></a>

<!-- p005-b005 -->
Paper 642                                                           Page 5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
CHI 2018 Paper                                                                                                     CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p006-b002"></a>

<!-- p006-b002 -->
Wedge Square       Wedge Square  Wedge Square                                            Discrete  Continuous
      Legend Style

<a id="p006-b003"></a>

<!-- p006-b003 -->
Sample Data

<a id="p006-b004"></a>

<!-- p006-b004 -->
VSUP  Traditional Bivariate Continous Bivariate                             Juxtaposed Univariate

<a id="p006-b005"></a>

<!-- p006-b005 -->
Figure 6: The 8 conditions from the identiﬁcation experiment. Juxtaposed maps require participants to make an error-prone
connection between areas in two separate maps in order to make a decision that integrates value and uncertainty. Traditional
bivariate maps integrate both value and uncertainty. VSUPs attempt to improve on traditional bivariate maps by reducing color
resolution as uncertainty increases, discouraging conclusions based on noisy or imprecise data.

<a id="p006-b006"></a>

<!-- p006-b006 -->
Chart Type (Legend Type)                       VSUP (Wedge)

<a id="p006-b007"></a>

<!-- p006-b007 -->
VSUP (Square)                                                       Figure 8: The prediction task. The participant has a list of
                                                                                                                   locations, and ought to place their ships on locations with low
                                          Traditional (Wedge)                                                      probability of attack, and high certainty in this probability.
                                                                                                                   Ships above the heatmap have yet to be placed.
                                         Traditional (Square)
                                                                                                                   Prediction Experiment
                                       Juxtaposed (Discrete)                                                       For the prediction task, we gave participants the rules of a
                                                                                                                   game similar to Battleship. Greis et al. [18] employ these
                                  Juxtaposed (Continuous)                                                          game-like experimental tasks to assess how different visual
                                                                                                                   designs communicate uncertainty information, which can be
                                        Continuous (Wedge)                                                         abstract or complex, to the general audience. In our task, the
                                                                                                                   participant and a (ﬁctional) adversary have to place tokens
                                        Continuous (Square)                                                        representing ships on a 5x5 spatial grid, with the expectation
                                                                                                                   that certain squares will be hit by missiles. Players have
                                                                    0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0    to place all their tokens before continuing. The objective
                                                                                                         Accuracy  is to minimize the number of your own ships that are hit.
                                                                                                                   In our task, participants were given a map representing the
Figure 7: Accuracy results for the identiﬁcation experiment.                                                       predictions of missile strikes in each location on the grid.
For examples of each condition, see Figure 6. Juxtaposing                                                          The value component was the ship’s danger if placed on the
two univariate maps for both value and uncertainty requires                                                        square. The uncertainty component was the conﬁdence in
an error-prone search task for identiﬁcation tasks. Continuous                                                     this prediction. Other studies of uncertainty representation,
rather than discrete bivariate maps requires an error-prone                                                        such as in Cox et al. [12], have used “prediction + prediction
color encoding and estimation task. Discrete bivariate maps,
both VSUPs and otherwise, avoid these issues. The conﬁdence
intervals are bootstrapped 95% CIs of trimmed means.

<a id="p006-b008"></a>

<!-- p006-b008 -->
bins (M = 0.63, SD = 0.48) performed signiﬁcantly better
than charts with continuous color maps (M = 0.47, SD = 0.5).
The lack of quantization bias in continuous maps is countered
by the perceptual error in precisely estimating value from color.
Relying on a discrete set of output colors simpliﬁes this task.
We performed a second ANOVA among the superimposed dis-
crete charts to determine the effect of legend shape (wedge or
square) and quantization scheme (VSUP or standard) on per-
formance, with participant ID as a random factor. We did not
ﬁnd a signiﬁcant effect for either the legend shape (F(1, 70) =
0.04, p = 0.84) or the quantization scheme (F(1, 70) = 1.4,
p = 0.24).

<a id="p006-b009"></a>

<!-- p006-b009 -->
Paper 642                                                                                                                                 Page 6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
CHI 2018 Paper                                                        CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p007-b002"></a>

<!-- p007-b002 -->
uncertainty” stimuli to elicit differences in decision-making               Danger                                                             Danger
between visualizations of uncertainty.
                                                                   0  0.25  0.5     0.75  1                                           0  0.25  0.5     0.75  1
Our stimuli were created by randomly sampling from values
that fell within each of the 16 bins of the 4x4 2D bivariate                                 0                                                                  0
color map. This resulted in 16 samples. The remaining 9
samples were “bad” values, with low safety and high certainty.                                                                                                                                                              0
This created 4 quartile categories of uncertainty, with a skew
towards the highest quartile. This stimuli design meant that,                                0.25                                                               0.25                                                        4
while participants had at least one “safe” square (low danger
with high certainty), they were forced to make at least some                                                                                                                                                   Uncertainty  8
guesses in other quartiles.                                                                                                           Uncertainty
                                                                                             0.5                                                                0.5                                                         12
We selected this task in order to promote risk-averse behavior.
Tversky & Kahneman [45] illustrate that framings in terms                                    0.75                                                               0.75                                                        16
of gains or losses produce reliably different outcomes. In
particular, there is greater perceived value in avoiding large                                                                     1                                                  1
losses as opposed to striving for a large gain [25]. Our results
from the prior study indicate that discrete, non-juxtaposed           Traditional Bivariate Map                                                VSUP
maps outperformed the other bivariate maps we selected, so
we limited our study to only 4 types: square and wedge bi-         Figure 9: 2D histogram of placements from the prediction
variate maps. While other map types might produce different        experiment. For each trial, participants were asked to place
patterns of decision-making (for instance, the juxtaposed map      5 tokens on heatmaps encoding both predicted safety, and
might encourage participants to ignore uncertainty information     uncertainty in these predictions. There were intentionally more
altogether), their low accuracy for our previous information       tokens to place than there were “safe and certain” locations
fusion tasks led us to discard them, as it would be difﬁcult to    (top left corner). When looking at traditional 2D maps (left),
distinguish between different patterns of predictions caused       participants favored safe but uncertain locations (bottom left
by the design, and different patterns caused by simply mis-        corner). When looking at VSUPs (right), participants favored
reading the heatmap. Having fewer conditions also afforded         locations that were less safe, but more certain.)
a within-subjects design that controlled for the variation in
interpersonal differences in strategies and risk-aversion, while   mation, and encourage caution by highlighting the ambiguity
limiting the potential effects of learning and fatigue from large  introduced by uncertain data. In particular:
numbers of stimuli.
                                                                   1. Participants would avoid targets with high uncertainty
The ideal strategy from a value-maximizing standpoint would           when using a VSUP.
be to place tokens on areas with the lowest predicted danger
(highest expected value), ignoring the uncertainty information.    2. This would result in a tradeoff where they would also choose
However, as with roulette and other similar games of chance,          targets with higher danger when using a VSUP.
the variability in expected value is relevant when considering
where to place bets [30]. A risky player would choose guesses      As with the prior experiment, we had no strong hypotheses
with high expected value, regardless of the uncertainty of those   for square vs. wedge-shaped legends, but included both as a
points. A more conservative guesser might eschew high-risk,        check against the potential implicit VSUP-like properties of
high-reward locations, resulting in a lower average value of       wedge-shaped legends.
guesses, but also lower uncertainty. We therefore measured
the distribution of both value and uncertainty of the tokens       Results
placed by the participants.                                        Consistent with our ﬁrst experiment, we found no signiﬁcant
                                                                   effect of legend shape on either uncertainty (F(1, 61) = 0.01,
We recruited 24 participants for this task: 12 female, 12 male,    p = 0.92) or value (F(1, 61) = 3.1, p = 0.08) of guesses. This
(Mage= 37, SDage = 9.8). Our selected square and wedge maps        result suggests that wedge- and square-shaped legends pro-
were either VSUPs or traditional bivariate maps, for a 2 (square   mote similar patterns of decision-making. Overall, we pre-
or wedge legend) x 2 (VSUP or standard) factorial design,          fer to employ the wedge-shaped legend for VSUPs, and the
with 6 replications, for a total of 24 stimuli. Prior to the main  square-shaped legend for traditional maps, as it makes the
task, we included a short replication of the identiﬁcation task    conceptual differences between the two more apparent.
from the prior experiment (with 12 stimuli) for training and
exclusion purposes. 3 people with unacceptably low accuracy        The results partially support our ﬁrst hypothesis. We per-
on the training task (6%, 6%, and 25% accuracy compared to         formed a repeated measures ANOVA on our results to measure
a mean of 70%) were excluded from analysis.                        the effect of VSUP versus standard quantizations, and square-
                                                                   versus wedge-shaped legends, on average uncertainty in bets.
Hypotheses                                                         We found no signiﬁcant effect of quantization scheme on aver-
We had two hypotheses, stemming from our belief that VSUPs         age guess uncertainty (F(1, 61) = 0.05, p = 0.83). This result
promote better integration between uncertainty and value infor-    indicates that there does not appear to be a uniform pattern
                                                                   of risk aversion between the two scale types. However, given
                                                                   our quartile-based stimuli design, the central tendency of un-
                                                                   certainty would not necessarily capture caution in guesses.
                                                                   To capture differences in this non-normal distribution, and to
                                                                   test our belief that VSUP users would avoid highly uncertain
                                                                   regions, we performed a one-sided two-sample, Kolmogorov-
                                                                   Smirnov test on the distributions of uncertainty in guesses in
                                                                   the VSUP and traditional bivariate conditions. We found a sig-
                                                                   niﬁcant difference (D = 0.5, p = 0.03), and an inspection of
                                                                   the distribution shows that participants using VSUPs were less

<a id="p007-b003"></a>

<!-- p007-b003 -->
Paper 642                                                                                                                                                                                                                   Page 7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
CHI 2018 Paper                                                        CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p008-b002"></a>

<!-- p008-b002 -->
likely to make guesses with very high uncertainty. Figure 9           as it requires searching for connections in two separate charts.
shows this result.                                                    In our experiments, the error introduced by juxtaposition out-
                                                                      weighed the beneﬁts of having simpler univariate scales rather
The results support our second hypothesis. A similar ANOVA            than bivariate ones (accuracy of 58% vs. 51% for superim-
for average danger value of guesses found a signiﬁcant effect         posed and juxtaposed charts, respectively). In our experimen-
of quantization scheme (F(1, 59) = 17, p < 0.01). A post-hoc          tal data, where value and uncertainty were not well-correlated,
t-test conﬁrmed (t = 2.3, p = 0.02) that guesses made with            there were no reliable visual landmarks in common amongst
VSUPs had signiﬁcantly higher average danger (M = 0.32,               the value and uncertainty charts, which may have made it difﬁ-
SD = 0.17) (and so lower expected value) than traditional             cult for participants to perform quick correspondence between
maps (M = 0.29, SD = 0.18).                                           value in one chart, and uncertainty in the other. Given this
                                                                      error-prone information fusion, we recommend either the use
These two results, taken together, suggest that VSUPs led             of superposition or explicit encoding for information fusion
participants to moderate their guesses: avoiding highly un-           tasks involving uncertainty. At the very least, designers should
certain regions, but willing to “gamble” more on regions of           use interaction (such as highlighting across charts) to make
middling certainty (as in Figure 9). In our design, where these       comparison in dense juxtaposed charts easier.
gambles were usually poor (due to the predominance of “bad”
cells), this moderation resulted in guesses with higher average       Discrete vs. Continuous Encodings
danger. However, when expected value and uncertainty are              When using color to encode data, designers must make the de-
orthogonal, this moderation can be beneﬁcial, or at least not         cision whether or not to separate the data into discrete classes
harmful. Indeed, for guesses with middling and low uncer-             of color outputs, or to employ a continuous and class-less
tainty (quartiles 1-3), where this orthogonality was present,         scale. This, in turn, introduces a trade-off between quantiza-
there was no signiﬁcant difference (t = 1.56, p = 0.11) in            tion error (the sampling error introduced by binning the data)
average danger between VSUP (M = 0.30, SD = 0.24) and                 and perceptual error (the error introduced by the viewer as
traditional (M = 0.29, SD = 0.24) conditions.                         they decode the color). There is also a cost in terms of expres-
                                                                      sivity and consistency: a designer might wish for quantitative,
DISCUSSION                                                            continuous information to be represented continuously [28].
Our experimental results have a number of implications for
designers wishing to employ bivariate maps for encoding un-           However, for bivariate color maps, where often the color chan-
certainty. Both of our experiments show that the way that             nels for each variable are not perceptually separable, it can
uncertainty information is presented can have a measurable            be difﬁcult to decode the color into its component parts. In
impact on decision-making. VSUPs make a number of de-                 our identiﬁcation experiment this perceptual decoding error
sign choices in presenting uncertainty. Firstly, they present         was high. Continuous maps performed the worst of all of our
uncertainty information simultaneously (superimposed) with            other bivariate map types (47% accuracy vs. 63% accuracy for
value, rather than in juxtaposed charts. Secondly, they encode        discrete maps). Echoing the results of Padilla et al. [34], we
value and uncertainty via discrete, quantized bins, rather than       hold that the error introduced by quantization, which is known
continuously. Lastly, they are designed to alias and suppress         and bounded, has performance beneﬁts even for continuous
uncertain values, rather than certain values. Our experiments         data, if the perceptual error is sufﬁciently high. Bivariate maps,
provide evidence about the potential impact of each of these          where the integrality of channels raise this perceptual error,
choices on performance for information fusion tasks. We               are a prime example of such a scenario. We advise designers
will discuss the impact of our experimental ﬁndings on the            to avoid continuous bivariate color scales when possible, and
consideration of each of these design decisions in turn.              instead employ discrete scales with a relatively small number
                                                                      of categories.
Juxtaposition vs. Superposition
Gleicher et al. [16] propose three major categories for vi-           Risk Averse vs. Risk Seeking Decision-Making
sualizations that support comparison: juxtaposition (where            It is often difﬁcult for the general audience to successfully
two variables are visualized in adjacent charts), superposition       make use of uncertainty information. In order to minimize the
(where the two variables are encoded simultaneously in a sin-         complexity of uncertainty, uncertain information is often visu-
gle chart) and explicit encoding (where the two variables are         alized in a binary way, where values either meet some explicit
reduced to a single calculated variable, which is directly visu-      uncertainty standard, or do not. These binary encodings for un-
alized). Juxtaposition has a number of advantages for bivariate       certain information, such as error bars for estimates, or “cones
data of this sort: ﬁrstly, there are no issues of the integrality of  of uncertainty” for hurricane paths, result in binary patterns of
different components of color perception, as there are separate       decision-making that do not accurately reﬂect the underlying
maps for both uncertainty and value. Secondly, juxtaposed             uncertainty in the data [12, 10]. On the other hand, present-
displays allow viewers to separately consider patterns in value       ing more detailed uncertainty information may overwhelm or
and uncertainty. The literature also suggests that superposition,     confuse the viewer [19].
which requires a bivariate scale, results in poor accuracy even
for basic identiﬁcation tasks [47].                                   VSUPs are in a middle ground between sparse but simple,
                                                                      and dense but complex presentations of uncertainty. At high
However, our results indicate that juxtaposed visualizations          levels of uncertainty, VSUPs have only one output color, and
have a substantial drawback for information fusion tasks. Inte-       so explicitly prevent any decoding of value. This narrowing of
grating information from juxtaposed heatmaps is error-prone,

<a id="p008-b003"></a>

<!-- p008-b003 -->
Paper 642                                                             Page 8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
CHI 2018 Paper                                                     CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p009-b002"></a>

<!-- p009-b002 -->
options is reﬂected not only in the quantization scheme, but       and a particular item’s encoding in a VSUP cannot be used
also in the shape of the legend, narrowing as the uncertainty      as a proxy for a test of statistical signiﬁcance. As with other
increases. We selected this design to promote risk-averse          quantized forms of data analysis, including histograms and
decision-making. That is, people should be hesitant to make        geospatial binning, analysts and designers should consider the
strong predictions or decisions about values when uncertainty      distribution of values before quantizing.
is high. Our prediction experiment, drawing from Kahneman
& Tversky’s prospect theory [25], was further designed to          Conclusion
elicit avoidance of uncertain data, by framing the predictions     Uncertainty, data quality, or conﬁdence values are often con-
in terms of minimizing losses, rather than maximizing gains.       sidered separately from the data itself, relegated to tooltips or
This framing was reﬂected in participants mostly making safe       visually distant supplemental charts. We contend, in contrast,
and certain guesses (low danger, high certainty). Where the        that uncertainty information ought to be directly integrated
differences in decision-making occurred were where the partic-     within a shared chart. This integration introduces additional
ipants had exhausted the set of safe and certain locations, and    complexity in the design and presentation of data. Value-
were forced to value either certainty or expected value. A risk    Suppressing Uncertainty Palettes represent one strategy for
seeker would choose uncertain locations if the reward were         dealing with this complexity, by assigning mark properties in
high enough, whereas a risk-avoider would select locations         a way that supports the disambiguation of values in data where
with less uncertainty, even with a lower payoff. Participants      uncertainty is low, but suppresses these judgments when uncer-
using VSUPs were likelier to make these risk-avoiding deci-        tainty is high. This decision of how to allocate visual variables
sions than when they were using traditional bivariate maps.        promotes patterns of decision-making that make responsible
Beyond VSUPs, this result indicates that the designers of vi-      use of uncertainty information, discouraging comparison of
sualizations can have ﬁne-grained control over the types of        values in unreliable regions of the data, and promoting com-
decision-making their visualizations promote. Visualization        parison in regions of high certainty.
designers should consider not just ﬁdelity to the underlying
dataset, but also the decision strategies their designs support.   ACKNOWLEDGMENTS
                                                                   This work was supported by a Moore Foundation Data-Driven
Limitations and Future Work                                        Discovery Investigator Award.
VSUPs assume that uncertain values ought to have less visual
impact than highly certain values. VSUPs therefore act both as     REFERENCES
a kind of ﬁltering device as well as a bivariate representation.    1. Jürgen Bernard, Martin Steiger, Sebastian Mittelstädt,
This assumption holds in scenarios like the polling dataset             Simon Thum, Daniel Keim, and Jörn Kohlhammer. 2015.
(Figure 5), where the expectation is that highly uncertain data         A survey and task-based quality assessment of static 2D
is unreliable or should otherwise be downweighted in analysis.          colormaps. In SPIE/IS&T Electronic Imaging.
If the analyst has a different interpretation of uncertainty, or        International Society for Optics and Photonics,
wishes to quickly and orthogonally analyze the distributions            93970M–93970M.
of uncertainty and value, other strategies, such as juxtaposed
maps, may be more appropriate. VSUPs are designed for the           2. David Borland and Russell M Taylor II. 2007. Rainbow
integration of value and uncertainty. Designers should take             color map (still) considered harmful. IEEE Computer
care in considering when and how this integration is desirable.         Graphics and Applications 27, 2 (2007). DOI:

<a id="p009-b003"></a>

<!-- p009-b003 -->
Our experiments dealt with cases where both uncertainty                  http://dx.doi.org/10.1109/MCG.2007.323435
and value were represented by color. The perceptual non-
separability of color channels is well-known [15, 50], and so       3. Michael Bostock, Vadim Ogievetsky, and Jeffrey Heer.
the concept of a limited “budget” of distinguishable marks              2011. D3 data-driven documents. IEEE Transactions on
easier to quantify and illustrate. In principle, a VSUP can             Visualization and Computer Graphics 17, 12 (2011),
be created for any combination of visual variables. All that            2301–2309. DOI:
is required is a perceptual model of the interaction between
these two variables. Where these models exist, as with the               http://dx.doi.org/10.1109/TVCG.2011.185
interaction between size and color [40], the creation of VSUPs
is straightforward. Where these models do not exist, or where       4. Nadia Boukhelifa, Anastasia Bezerianos, Tobias Isenberg,
the perceptual interaction is too complex to efﬁciently model,          and Jean-Daniel Fekete. 2012. Evaluating sketchiness as
experimental work remains to be done before VSUPs can be                a visual variable for the depiction of qualitative
considered a feasible design strategy. We are currently ex-             uncertainty. IEEE Transactions on Visualization and
perimenting with the creation of VSUPs using these other                Computer Graphics 18, 12 (2012), 2769–2778. DOI:
channels, such as color and size.
                                                                         http://dx.doi.org/10.1109/TVCG.2012.220
VSUPs, like other mappings involving quantization, are also
highly sensitive to the binning scheme used. Uncertain data         5. Nadia Boukhelifa and David John Duke. 2009.
with values that fall very close to bin boundaries may end up           Uncertainty visualization: why might it fail?. In CHI’09
having large color differences, even though they may be close           Extended Abstracts on Human Factors in Computing
in value. The comparison to effects tests is therefore imperfect,       Systems. ACM, 4051–4056. DOI:

<a id="p009-b004"></a>

<!-- p009-b004 -->
http://dx.doi.org/10.1145/1520340.1520616

<a id="p009-b005"></a>

<!-- p009-b005 -->
6. Ken Brodlie, Rodolfo Allendes Osorio, and Adriano
                                                                        Lopes. 2012. A review of uncertainty in data
                                                                        visualization. In Expanding the frontiers of visual

<a id="p009-b006"></a>

<!-- p009-b006 -->
Paper 642                                                          Page 9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
CHI 2018 Paper                                                  CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p010-b002"></a>

<!-- p010-b002 -->
analytics and visualization. Springer, 81–109. DOI:             Presented Uncertainty Inﬂuences User Behavior. In
                                                                     Proceedings of the 9th Nordic Conference on
      http://dx.doi.org/10.1007/978-1-4471-2804-5_6                  Human-Computer Interaction. ACM, 52. DOI:

<a id="p010-b003"></a>

<!-- p010-b003 -->
7. Barbara Buttenﬁeld and M Kate Beard. 1994. Graphical              http://dx.doi.org/10.1145/2971485.2971535
     and geographical components of data quality.
    Visualization in geographic information systems (1994),     19. Miriam Greis, Jessica Hullman, Michael Correll,
    150–157.                                                         Matthew Kay, and Orit Shaer. 2017. Designing for
                                                                     Uncertainty in HCI: When Does Uncertainty Help?. In
 8. Michael Correll, Adam L Bailey, Alper Sarikaya,                  Proceedings of the 2017 CHI Conference Extended
     David H O’Connor, and Michael Gleicher. 2015.                  Abstracts on Human Factors in Computing Systems.
     LayerCake: a tool for the visual comparison of viral deep       ACM, 593–600. DOI:
     sequencing data. Bioinformatics (2015), btv407. DOI:
                                                                      http://dx.doi.org/10.1145/3027063.3027091
      http://dx.doi.org/10.1093/bioinformatics/btv407
                                                                20. Henning Griethe, Heidrun Schumann, and others. 2006.
 9. Michael Correll, Subhadip Ghosh, David O’Connor, and             The visualization of uncertain data: Methods and
     Michael Gleicher. 2011. Visualizing virus population            problems. In SimVis. 143–156.
     variability from next generation sequencing data. In 2011
     IEEE Symposium on Biological Data Visualization            21. LeGrand H Hardy, Gertrude Rand, and M Catherine
    (BioVis). IEEE, 135–142. DOI:                                    Rittler. 1945. Tests for the detection and analysis of
                                                                     color-blindness. I. The Ishihara test: an evaluation. JOSA
      http://dx.doi.org/10.1109/BioVis.2011.6094058                  35, 4 (1945), 268–275. DOI:

<a id="p010-b004"></a>

<!-- p010-b004 -->
10. Michael Correll and Michael Gleicher. 2014. Error bars            http://dx.doi.org/10.1364/JOSA.35.000268
     considered harmful: Exploring alternate encodings for
     mean and error. IEEE Transactions on Visualization and     22. Mark Harrower and Cynthia A Brewer. 2003.
     Computer Graphics 20, 12 (2014), 2142–2151. DOI:                ColorBrewer. org: an online tool for selecting colour
                                                                     schemes for maps. The Cartographic Journal 40, 1
      http://dx.doi.org/10.1109/TVCG.2014.2346298                    (2003), 27–37.

<a id="p010-b005"></a>

<!-- p010-b005 -->
11. Michael Correll and Jeffrey Heer. 2017. Surprise!           23. Tomislav Hengl and Norair Toomanian. 2006. Maps are
     Bayesian Weighting for De-Biasing Thematic Maps.                not what they seem: representing uncertainty in
     IEEE Transactions on Visualization and Computer                 soil-property maps. In Proc. Accuracy. 805–813.
     Graphics 23, 1 (2017), 651–660. DOI:
                                                                24. Jessica Hullman, Paul Resnick, and Eytan Adar. 2015.
      http://dx.doi.org/10.1109/TVCG.2016.2598618                    Hypothetical outcome plots outperform error bars and
                                                                     violin plots for inferences about reliability of variable
12. Jonathan Cox, Donald House, and Michael Lindell. 2013.           ordering. PloS one 10, 11 (2015), e0142444. DOI:
     Visualizing uncertainty in predicted hurricane tracks.
     International Journal for Uncertainty Quantiﬁcation 3, 2         http://dx.doi.org/10.1371/journal.pone.0142444
     (2013). DOI:http://dx.doi.org/10.1615/Int.J.
                                                                25. Daniel Kahneman and Amos Tversky. 1979. Prospect
      UncertaintyQuantification.2012003966                           theory: An analysis of decision under risk. Econometrica:
                                                                     Journal of the econometric society (1979), 263–291. DOI:
13. Michael W Dobson. 1973. Choropleth maps without class
     intervals?: a comment. Geographical Analysis 5, 4                http://dx.doi.org/10.2307/1914185
     (1973), 358–360. DOI:
                                                                26. Lydia R Lucchesi and Christopher K Wikle. 2017.
      http://dx.doi.org/10.1111/j.1538-4632.1973.tb00498.x           Visualizing uncertainty in areal data with bivariate
                                                                     choropleth maps, map pixelation and glyph rotation. Stat
14. Richard Dunn. 1989. A dynamic approach to two-variable           (2017). DOI:http://dx.doi.org/10.1002/sta4.150
     color mapping. The American Statistician 43, 4 (1989),
     245–252. DOI:http://dx.doi.org/10.2307/2685372             27. Alan M MacEachren, Robert E Roth, James O’Brien,
                                                                     Bonan Li, Derek Swingley, and Mark Gahegan. 2012.
15. W. R. Garner and G. L. Felfoldy. 1970. Integrality of            Visual semiotics & uncertainty visualization: An
     stimulus dimensions in various types of information             empirical study. IEEE Transactions on Visualization and
     processing. Cognitive Psychology 1, 3 (1970), 225–241.          Computer Graphics 18, 12 (2012), 2496–2505. DOI:
     DOI:http://dx.doi.org/10.1016/0010-0285(70)90016-2
                                                                      http://dx.doi.org/10.1109/TVCG.2012.279
16. Michael Gleicher, Danielle Albers, Rick Walker, Ilir
     Jusuﬁ, Charles D Hansen, and Jonathan C Roberts. 2011.     28. Jock Mackinlay. 1986. Automating the design of
     Visual comparison for information visualization.                graphical presentations of relational information. Acm
     Information Visualization 10, 4 (2011), 289–309. DOI:          Transactions On Graphics (Tog) 5, 2 (1986), 110–141.

<a id="p010-b006"></a>

<!-- p010-b006 -->
http://dx.doi.org/10.1177/1473871611416549                29. Carter A Mandrik and Yeqing Bao. 2005. Exploring the
                                                                     concept and measurement of general risk aversion.
17. N Goldstein. 1994. The Associated Press Stylebook and            NA-Advances in Consumer Research Volume 32 (2005).
     Libel Manual. Fully Revised and Updated. ERIC.
                                                                30. Leonard Mlodinow. 2009. The drunkard’s walk: How
18. Miriam Greis, Passant El Agroudy, Hendrik Schuff,                randomness rules our lives. Vintage. 81–104 pages.
     Tonja Machulla, and Albrecht Schmidt. 2016.
     Decision-Making under Uncertainty: How the Amount of

<a id="p010-b007"></a>

<!-- p010-b007 -->
Paper 642                                                       Page 10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
CHI 2018 Paper                                                   CHI 2018, April 21–26, 2018, Montréal, QC, Canada

<a id="p011-b002"></a>

<!-- p011-b002 -->
31. Dominik Moritz, Danyel Fisher, Bolin Ding, and Chi                function of size. In Color and Imaging Conference, Vol.
     Wang. 2017. Trust, but Verify: Optimistic Visualizations         2014. Society for Imaging Science and Technology,
     of Approximate Queries for Exploring Big Data. In                253–258.
     Proceedings of the 33rd annual ACM conference on
     Human factors in computing systems. ACM. DOI:               41. Nassim Nicholas Taleb and Mark Blyth. 2011. The black
                                                                      swan of Cairo: How suppressing volatility makes the
      http://dx.doi.org/10.1145/3025453.3025456                       world less predictable and more dangerous. Foreign
                                                                     Affairs (2011), 33–39.
32. Jean-Claude Muller. 1979. Perception of Continuously
     Shaded Maps. Annals of the Association of American          42. Judi Thomson, Elizabeth Hetzler, Alan MacEachren,
     Geographers 69, 2 (1979), 240–249. DOI:                          Mark Gahegan, and Misha Pavel. 2005. A typology for
                                                                      visualizing uncertainty. In Electronic Imaging 2005.
      http://dx.doi.org/10.1111/j.1467-8306.1979.tb01254.x            International Society for Optics and Photonics, 146–157.

<a id="p011-b003"></a>

<!-- p011-b003 -->
33. Bureau of Transportation Statistics. 2016. Airline Delays,   43. Bruce E Trumbo. 1981. A theory for coloring bivariate
     Cancellations and Tarmac Times. (2016).                          statistical maps. The American Statistician 35, 4 (1981),
                                                                      220–226. DOI:http://dx.doi.org/10.2307/2683294
      http://www.rita.dot.gov/bts/data_and_statistics/by_
      mode/airline_and_airports/airline_delay.html               44. Archie Tse. 2016. Why We Are Doing Fewer Interactives.
                                                                      (2016). https://github.com/archietse/malofiej-2016/
34. Lace Padilla, P Samuel Quinan, Miriah Meyer, and                  blob/master/tse-malofiej-2016-slides.pdf Maloﬁej.
     Sarah H Creem-Regehr. 2017. Evaluating the Impact of
     Binning 2D Scalar Fields. IEEE Transactions on              45. Amos Tversky and Daniel Kahneman. 1985. The framing
    Visualization and Computer Graphics 23, 1 (2017),                 of decisions and the psychology of choice. In
     431–440. DOI:                                                    Environmental Impact Assessment, Technology
                                                                     Assessment, and Risk Analysis. Springer, 107–129. DOI:
      http://dx.doi.org/10.1109/TVCG.2016.2599106
                                                                       http://dx.doi.org/10.1007/978-3-642-70634-9_6
35. Maria Riveiro. 2007. Evaluation of uncertainty
     visualization techniques for information fusion. In 10th    46. Stéfan van der Walt and Nathaniel Smith. 2015. mpl
     International Conference on Information Fusion. IEEE,            colormaps. https://bids.github.io/colormap/, (2015).
    1–8. DOI:http://dx.doi.org/10.1109/ICIF.2007.4408049
                                                                 47. Howard Wainer and Carl M Francolini. 1980. An
36. Philip K Robertson and John F O’Callaghan. 1986. The              Empirical Inquiry Concerning Human Understanding of
     generation of color sequences for univariate and bivariate       Two-Variable Color Maps. American Statistician (1980),
     mapping. IEEE Computer Graphics and Applications 6, 2            81–93. DOI:http://dx.doi.org/10.2307/2684111
     (1986), 24–32. DOI:
                                                                 48. Colin Ware. 1988. Color sequences for univariate maps:
      http://dx.doi.org/10.1109/MCG.1986.276688                       Theory, experiments and principles. IEEE Computer
                                                                      Graphics and Applications 8, 5 (1988), 41–49. DOI:
37. Bernice E Rogowitz and Alan D Kalvin. 2001. The
     "Which Blair Project": a quick visual method for                  http://dx.doi.org/10.1109/38.7760
     evaluating perceptual color maps. In Visualization, 2001.
    VIS’01. Proceedings. IEEE, 183–556. DOI:                     49. Colin Ware. 2009. Quantitative texton sequences for
                                                                      legible bivariate maps. IEEE Transactions on
      http://dx.doi.org/10.1109/VISUAL.2001.964510                   Visualization and Computer Graphics 15, 6 (2009). DOI:

<a id="p011-b004"></a>

<!-- p011-b004 -->
38. Bernice E Rogowitz, Lloyd A Treinish, Steve Bryson,                http://dx.doi.org/10.1109/TVCG.2009.175
     and others. 1996. How not to lie with visualization.
     Computers in Physics 10, 3 (1996), 268–273. DOI:            50. Colin Ware. 2012. Information visualization: perception
                                                                      for design. Elsevier.
      http://dx.doi.org/10.1063/1.4822401
                                                                 51. Wikipedia. 2017. Statewide opinion polling for the
39. Robert E Roth, Andrew W Woodruff, and Zachary F                   United States presidential election, 2016. (2017). https:
     Johnson. 2010. Value-by-alpha maps: An alternative
     technique to the cartogram. The Cartographic Journal 47,          //en.wikipedia.org/wiki/Statewide_opinion_polling_for_
     2 (2010), 130–140. DOI:                                           the_United_States_presidential_election,_2016

<a id="p011-b005"></a>

<!-- p011-b005 -->
http://dx.doi.org/10.1179/000870409X12488753453372

<a id="p011-b006"></a>

<!-- p011-b006 -->
40. Maureen Stone, Danielle Albers Szaﬁr, and Vidya Setlur.
     2014. An engineering model for color difference as a

<a id="p011-b007"></a>

<!-- p011-b007 -->
Paper 642                                                        Page 11
