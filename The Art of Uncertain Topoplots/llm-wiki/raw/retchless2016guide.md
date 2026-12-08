---
id: "retchless2016guide"
title: "retchless2016guide"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/retchless2016guide.pdf"
source_sha256: "7af706e31e92768f566ecd1e5874d2176d3bab11fc7976a20f343e41c3676937"
extraction_format: 1
---

# retchless2016guide — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
INTERNATIONAL JOURNAL OF CLIMATOLOGY
Int. J. Climatol. 36: 1143–1159 (2016)
Published online 14 July 2015 in Wiley Online Library
(wileyonlinelibrary.com) DOI: 10.1002/joc.4408

<a id="p001-b002"></a>

<!-- p001-b002 -->
Guidance for representing uncertainty on global temperature
                               change maps

<a id="p001-b003"></a>

<!-- p001-b003 -->
David P. Retchless* and Cynthia A. Brewer

<a id="p001-b004"></a>

<!-- p001-b004 -->
Department of Geography, The Pennsylvania State University, University Park, PA, USA

<a id="p001-b005"></a>

<!-- p001-b005 -->
ABSTRACT: Uncertainty in the spatial distribution of projected climate changes can be represented along with the magnitudes
of those changes using coincident-bivariate maps. While these maps are popular in climate change assessment reports, limited
empirical research has tested which combinations of colour (including variation in the visual variables of hue, lightness, and
saturation) and pattern (including variation in the visual variables of size, shape, spacing, orientation, and arrangement) are
best suited to mapping projected changes coincident with uncertainty. We evaluate eight coincident-bivariate techniques for
mapping global temperature (CMIP5 ensemble using RCP8.5 and RCP4.5 scenarios) and its uncertainty, each using 20-classes:
five temperature change classes combined with four uncertainty classes. Subjects ranked rectangular map regions by overall
amounts of temperature change and uncertainty; response accuracy was evaluated using Kendall’s Tau Distance. Maps using
colour for representing temperature change and pattern for uncertainty appear most suitable for retaining separability of
temperature and uncertainty information. Spot symbols for uncertainty (combining arrangement and lightness) overlaid on
hue/lightness for temperature performed best for uncertainty ranking, second best for temperature ranking, and were map
users’ preferred representation. If colour alone must be used for both variables, then a classed overlay of lightness/saturation
differences for uncertainty with hue/lightness for temperature change was preferred; such maps were strong performers on the
uncertainty-ranking task but interfered with map users’ ability to rank temperature change. Such a masking approach may be
the best choice if the goal is to actively prevent map users from making erroneous inferences based on highly uncertain model
output for climate change.

<a id="p001-b006"></a>

<!-- p001-b006 -->
KEY WORDS bivariate mapping; climate change; uncertainty

<a id="p001-b007"></a>

<!-- p001-b007 -->
Received 30 September 2014; Revised 2 March 2015; Accepted 18 May 2015

<a id="p001-b008"></a>

<!-- p001-b008 -->
1. Introduction                                                           uncertainty to support decision making (e.g. Brown and
                                                                          Wilby, 2012), this study focuses on these significant
For scientists and other creators of climate-change maps,                 representational challenges. Building on existing research
the cartographic communication of climate change uncer-                   on bivariate mapping and uncertainty representation (Kaye
tainty to policy makers and the public poses significant                  et al., 2012), it evaluates the effectiveness of eight bivari-
design challenges. Beyond the difficulties of choosing                    ate map styles for global temperature change and its
and calculating an appropriate uncertainty metric, the                    uncertainty (some novel, others widely used), develops
map maker must choose whether to display the uncer-                       recommendations for the use of these bivariate styles, and
tainty adjacent to or coincident with the thematic infor-                 concludes with a discussion of how the choice of uncer-
mation (e.g. changes in temperature or precipitation),                    tainty representation may affect the use of this information
whether and how to break the uncertainty into classes,                    when making decisions about climate change.
and which visual variables to use to represent the uncer-
tainty. This is a particularly challenging design problem                   Given the importance of communicating uncertainties
for the coincident type of bivariate map, which shows                     in climate-change outcomes, addressing these representa-
uncertainty on the same map as – and often overlaid or                    tional challenges is essential. Uncertainty is often included
blended with – the underlying thematic information. (In                   on the filled-isoline maps of temperature and precipitation
contrast, adjacent-bivariate maps show uncertainty on a                   change in the climate-change assessment reports of the
second, supplementary map placed next to the map show-                    Intergovernmental Panel on Climate Change (IPCC) and
ing the thematic information.) While other studies have                   the U.S. Global Change Research Program (USGCRP).
provided guidelines for the modelling of climate-change                   However, existing research has not assessed the effec-
                                                                          tiveness of the uncertainty representation techniques used
* Correspondence to: D. P. Retchless, Department of Geography, The        on these maps. While limited consideration has been
Pennsylvania State University, University Park, PA 16802, USA. E-mail:    given to the application of cartographic best practices to
dpr173@psu.edu                                                            climate-change maps (e.g. considerations regarding the
                                                                          choice of map projection in McKendry and Machlis,
The copyright line for this article was changed on 5 November 2015 after  2009), user studies are needed to assess the suitability of
original online publication.                                              the cartographic techniques used to represent uncertainty

<a id="p001-b009"></a>

<!-- p001-b009 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd on behalf of the Royal Meteorological Society.
This is an open access article under the terms of the Creative Commons Attribution-NonCommercial License, which permits use, distribution and
reproduction in any medium, provided the original work is properly cited and is not used for commercial purposes.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
1144  D. P. RETCHLESS AND C. A. BREWER

<a id="p002-b002"></a>

<!-- p002-b002 -->
on these maps. To address this gap, this paper reviews the      quant / quant           Size
existing literature on bivariate mapping and uncertainty                                        Lightness
representation, then extends this research by assessing map                       Size 1                Spacing
users’ accuracy in reading temperature change and uncer-                                                        Saturation
tainty from one of eight coincident-bivariate map styles for    Lightness 2 3
global temperature change.
                                                                Spacing 4 5 6
  Based on existing research, it was hypothesized that map
users would be able to separate and read temperature and        Saturation 7 8 9 10
uncertainty information more accurately when tempera-
ture was represented using colour and uncertainty was rep-      Hue 11 12 13 14 27 Hue                                      qual / qual
resented using pattern, than when both dimensions were
represented using colour. The results support this hypoth-      Shape 15 16 17 18 28 29 Shape
esis, while also pointing towards specific pattern-colour
and colour-colour combinations that are likely to be most       Orientation 19 20 21 22 30 31 32 Orientation
effective for particular design goals.
                                                                    Arrangement 23 24 25 26 33 34 35 36 Arrangement
2. Bivariate mapping
                                                                qual / quant
Bivariate maps are used to show the distribution of two                                 Size
spatial variables over the same map area. The bivariate                                         Lightness
mapping literature has considered how the use of many
combinations of colour and pattern affects map users’ abil-                                             Spacing
ity to attend to each variable separately or to understand the                                                  Saturation
relationship between them (e.g. MacEachren et al., 1998;
Edwards and Nelson, 2001; Deitrick and Edsall, 2006;                                                                    Hue
Viard et al., 2011). However, as discussed below, this lit-                                                                     Shape
erature has given only limited consideration to complex                                                                                  Orientation
colour combinations that may be suitable for small-scale,                                                                                        Arrangement
filled-isoline maps of temperature change and its uncer-
tainty. Moreover, many user studies of bivariate map-           Figure 1. Combinations of eight common visual variables. Darker
ping have been conducted in highly abstract, controlled                colours show pairs tested by Nelson (1999, 2000a, 2000b).
environments that assess map users’ ability to interpret
map elements outside of their cartographic context. Thus,       (or chroma; Morrison, 1984; MacEachren, 1994), focus
while the following review of the bivariate mapping liter-      (MacEachren, 1992; related to crispness, fill clarity, fog,
ature provides helpful guidance on how to design bivari-        and contour resolution), transparency (Wilkinson, 2012),
ate temperature-change maps, it also suggests areas where       and clarity (defined in MacEachren, 2004 to include
additional research is needed.                                  crispness, resolution, and transparency), among others.
                                                                A current cartography textbook by Slocum et al. (2009)
  While bivariate mapping can use adjacent map pairs            presents the set of visual variables as spacing, size, colour
or coincident display of both variables on a single map         hue, colour lightness, colour saturation, orientation, shape,
(e.g. MacEachren et al., 1998; Edwards and Nelson,              arrangement, and adds perspective height. As shown in
2001; Viard et al., 2011), this review will focus on            Figure 1, here we use the first eight visual variables from
coincident-bivariate maps. Coincident mapping of two or         Slocum et al. (2009), but do not use perspective height, as
more spatial variables can prove particularly challenging,      it has not been widely adopted in the literature.
since the variables must be represented in a way that
(1) allows map readers to distinguish them, but (2) also          We used the Munsell colour order system to design the
highlights the relationship between the variables. The          maps we tested, because it offers control over percep-
emphasis placed on each of these two goals will vary            tual differences along three perceptual dimensions – hue,
based on the purpose of the map; thus map makers must           value, and chroma – among the colours in individual map
carefully consider their design goals before selecting a        colour schemes. In the body of this paper, we discuss
bivariate technique. When designing a map to meet these         colour using more communicative terms: lightness for
goals, cartographers typically rely upon the visual vari-       Munsell value and saturation for Munsell chroma. Light
ables, with one (or more) of the visual variables used to       colours have high value and dark colours have low value.
represent each spatial variable. Visual variables are graph-    Desaturated colours are greyish or low chroma; saturated
ical marks on the screen or page that are used to encode        colours are vivid or high chroma. The term hue is com-
information (Huber et al., 2007). Bertin’s system of visual     mon to both vernacular language and the Munsell system.
variables is probably the most widely used, and includes        Colour names such as red, green, and purple describe hues
location, size, lightness, grain/texture, colour (primar-       and correspond to dominant wavelengths in light reflected
ily hue), orientation, and shape (Bertin, 1983). Several        or emitted. A full description of the appearance of a colour
authors have expanded upon this list, adding saturation         includes measures of all three perceptual dimensions. For
                                                                example, a typical ‘orange’ hue has middle lightness and
                                                                high saturation; but orange hues range from peach at high
                                                                lightness to brown at low lightness.

<a id="p002-b003"></a>

<!-- p002-b003 -->
We review several articles that have suggested
                                                                and evaluated combinations of visual variables for
                                                                coincident-bivariate maps with an emphasis on area sym-
                                                                bols (choropleth and filled-isoline maps). Based on this
                                                                review, we make preliminary recommendations about the
                                                                use of these symbol combinations for bivariate mapping.

<a id="p002-b004"></a>

<!-- p002-b004 -->
2.1. Choropleth maps

<a id="p002-b005"></a>

<!-- p002-b005 -->
The bivariate choropleth map is one of the more popu-
                                                                lar coincident-bivariate maps (Olson, 1981; Eyton, 1984;

<a id="p002-b006"></a>

<!-- p002-b006 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                1145

<a id="p003-b002"></a>

<!-- p003-b002 -->
Brewer, 1994). In tests of her ‘spectrally encoded’ bivari-     visual variable per data variable. For example, they may
ate choropleth for census data, Olson (1981) used variation     combine hue and lightness redundantly to represent one
in colour (hue and lightness) on two dimensions to show         variable and then use variations in pattern for the second
two sets of demographic variables on the same map. She          variable. Figure 5 shows the use of six visual variables for
found that while map users were not as accurate at iden-        two data variables, though we propose that increasing the
tifying correlation between variables using the bivariate       number of visual variables beyond four tends to decrease
choropleth map as they were when using adjacent maps            communicative effectiveness.
for each variable, those who performed better than guess-
ing on the bivariate choropleth map had scores that were        2.2. Preliminary recommendations for bivariate
better than with the adjacent maps. She also found that map     mapping
users understood the distributions and colours better when
an explanatory note was included in the legend.                 Several consistent findings from the bivariate mapping lit-
                                                                erature should guide future research. Hue × pattern spacing
  Pattern is also an option for representing variables on       (Figure 3) is a good choice when keeping the variables
bivariate choropleth maps. Unlike colour-filled bivariate       visually separable is an important design goal. Combina-
choropleth maps, which are limited to variation in the          tions of lightness or hue with shape (Figures 3 and 4) or
three dimensions of colour, pattern-filled maps may also        size (Figures 2 and 3) may also provide a visually sep-
vary by spacing, size, shape, orientation, or arrange-          arable presentation. Pattern spacing with spacing (cross
ment. MacEachren et al. (1998) compared colour- and             hatch, Figure 2) and hue with hue (Figure 4) are more suit-
pattern-filled methods for coincident-bivariate mapping of      able when trying to communicate correlation, or where the
U.S. death rates and their reliability. Two of these methods    goal is to prevent map users from attending to one variable
used colour only (hue or saturation) to indicate reliability,   independently of a second variable (e.g. where an indi-
while a third method used a pattern overlay for reliability;    cator of data quality is used to obscure thematic data in
all three methods showed underlying death rates using           low-confidence areas).
colour alone. Map users were asked to identify rates, clus-
ters, and reliability. Results demonstrated that users found      Numerous combinations of visual variables remain
the visually separable patterns to be more pleasant and         untested and could be explored in future research. The
easier to read than the integral colour schemes. Clusters in    majority of items in Figure 1 remain to be tested for
rate data were easier to identify using the pattern scheme,     area symbol maps, and the effects of combining focus,
since it could be ignored when desired. The pattern method      transparency, or clarity with other visual variables (includ-
was also more effective than the integral colour schemes        ing hue, lightness, and pattern spacing) remain to be
in prompting map users to recognize reliability for a map       compared.
area. However, the integral colour schemes were effec-
tive in preventing users from seeing unreliable clusters,       3. Uncertainty visualization and climate change
which might be more desirable when expecting a quick,
at-a-glance look at the data by readers. Several additional     Uncertainty may be a particularly good candidate for the
studies have also considered the use of pattern spacing in      application of these techniques for coincident-bivariate
bivariate mapping (also termed texture). Carstensen (1982)      mapping. The limited evidence available suggests that
found that using a cross-hatched pattern for representing       including uncertainty on maps need not interfere with other
both map variables communicated correlation effectively,        map-reading tasks (e.g. Viard et al., 2011) and may help
but variation in line spacing was difficult to use for shading  improve decisions (Deitrick and Edsall, 2006; Brickner
small enumeration units. Leitner and Buttenfield (2000)         et al., 2007; review from Harrower, 2003). Reviews of the
found higher accuracy when certainty was mapped using           literature have found that the use of graphics to commu-
lightness or spacing, as opposed to saturation, and that        nicate risk and uncertainty can be more attention grabbing
including certainty information did not alter response time.    than the use of text alone (Visschers et al., 2009) and that
                                                                including uncertainty on maps may be helpful to decision
  Figure 1 shows a matrix format for identifying combi-         makers (MacEachren et al., 2005). Research has also sug-
nations of pairs of visual variables for use on bivariate       gested that, at least for complex tasks, coincident mapping
choropleth and filled-isoline maps. With eight common           of uncertainty may lead to more accurate map assessments
visual variables, there are 36 pairs. Nelson (1999, 2000a,      than adjacent maps (e.g. Edwards and Nelson, 2001; Viard
2000b) has tested 16 of these pairs (shown in darker            et al., 2011).
colours in Figure 1). This matrix separates four visual vari-
ables suited to representing magnitude data (size, light-         Other research considering the effectiveness of Bertin’s
ness, pattern spacing, and saturation) and four suited to       visual variables for communicating uncertainty on maps
categorical data (hue, shape, orientation, arrangement).        (MacEachren et al., 1998; Leitner and Buttenfield, 2000;
The figure is thus divided into three general sections: (1)     Grigoryan and Rheingans, 2004) has found that, if the goal
quantitative/quantitative (purples) combinations, (2) quali-    is to allow map users to read thematic and uncertainty
tative/quantitative (oranges), and (3) qualitative/qualitative  information independently, uncertainty is best represented
(greens). Each of these groups is presented with pairs          using a visual variable that is easily separable from the
of visual variables in two-by-two example legends in            visual variable used to represent the thematic information
Figures 2–4. Mapmakers are not limited to using only one        (e.g. by using pattern overlays on colour-variant thematic

<a id="p003-b003"></a>

<!-- p003-b003 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
1146                                                D. P. RETCHLESS AND C. A. BREWER

<a id="p004-b002"></a>

<!-- p004-b002 -->
thin/thick line                            First ordered    High HL HH
                                                                                     variable
                              Size                                                                  Low LL LH
                                                                                                            Low High
                                long/
                               short                                                              Second ordered variable
                               dash                                                            Quantitative / Quantitative

<a id="p004-b003"></a>

<!-- p004-b003 -->
Lightness

<a id="p004-b004"></a>

<!-- p004-b004 -->
dark/
                 light

<a id="p004-b005"></a>

<!-- p004-b005 -->
Spacing

<a id="p004-b006"></a>

<!-- p004-b006 -->
close/
                far

<a id="p004-b007"></a>

<!-- p004-b007 -->
Saturation

<a id="p004-b008"></a>

<!-- p004-b008 -->
vivid/
              grayish

<a id="p004-b009"></a>

<!-- p004-b009 -->
small/large        light/dark   far/close               grayish/vivid

<a id="p004-b010"></a>

<!-- p004-b010 -->
Size           Lightness     Spacing                  Saturation

<a id="p004-b011"></a>

<!-- p004-b011 -->
Figure 2. Example pair combinations of four visual variables suited to ordered variables for quantitative/quantitative bivariate representations (purple
                                                                              area of Figure 1).

<a id="p004-b012"></a>

<!-- p004-b012 -->
Hue                                                                                 Categorical       p pL pH
                                                                                                    variable
              green/                                                                                               q qL qH
             purple                                                                                                    Low High
            & other
         hue pairs                                                                                                 Ordered variable
                                                                                                            Qualitative / Quantitative
         Shape

<a id="p004-b013"></a>

<!-- p004-b013 -->
square/
                star

<a id="p004-b014"></a>

<!-- p004-b014 -->
& other
      shape pairs

<a id="p004-b015"></a>

<!-- p004-b015 -->
Orientation

<a id="p004-b016"></a>

<!-- p004-b016 -->
vertical/
                angled

<a id="p004-b017"></a>

<!-- p004-b017 -->
Arrangement

<a id="p004-b018"></a>

<!-- p004-b018 -->
grid/
                  random

<a id="p004-b019"></a>

<!-- p004-b019 -->
small/large    light/dark   far/close   grayish/vivid

<a id="p004-b020"></a>

<!-- p004-b020 -->
Size      Lightness     Spacing      Saturation

<a id="p004-b021"></a>

<!-- p004-b021 -->
Figure 3. Example pair combinations of eight visual variables suited to pairings of categorical and ordered variables for qualitative/quantitative
                                                          bivariate representations (orange area of Figure 1).

<a id="p004-b022"></a>

<!-- p004-b022 -->
data). As noted in MacEachren et al. (1998), however,                 (removing all colour or other indications of the magnitude
there is a tension between this visually separable approach           of temperature change in highly uncertain areas) to show
and an approach that purposefully obscures thematic data              uncertainty on temperature change maps (Figure 6, IPCC,
in areas of low certainty; this masking approach may be the           2013); the draft of the latest U.S. National Climate Assess-
best choice in applications where the goal is to actively pre-        ment uses similar techniques to show uncertainty on maps
vent map users from making erroneous inferences based on              of precipitation change (Figure 7, Melillo et al., 2014).
highly uncertain thematic data.                                       Unlike these pattern-based methods, Kaye et al. (2012)
                                                                      have proposed a bivariate colour-blending technique for
  The authors of climate change assessments and other                 showing change in temperature and precipitation and their
researchers have developed several methods for represent-             respective uncertainty (Figure 8). Specifically, they pro-
ing uncertainty on climate change maps. The IPCC Fifth                pose using alpha blending in an RGB space to mix white
Assessment Report uses both pattern and white masking

<a id="p004-b023"></a>

<!-- p004-b023 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd                   Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                                                          1147

<a id="p005-b002"></a>

<!-- p005-b002 -->
blue/red                                     First categorical
                                                                        variable
 Hue                                                                                        p ps pt

<a id="p005-b003"></a>

<!-- p005-b003 -->
green/                                                                                      q qs qt
purple
                                                                                                  st
       Shape                           circle/triangle                                    Second categorical

<a id="p005-b004"></a>

<!-- p005-b004 -->
diamond/                                             square/                               variable
             oval                                           star                      Qualitative / Qualitative

<a id="p005-b005"></a>

<!-- p005-b005 -->
& other pair                                       horizontal/vertical - right half

<a id="p005-b006"></a>

<!-- p005-b006 -->
Orientation                                                                 upward/
                                                                            downward
         vertical/                                                          - angle of left half
         angled
 & other pairs

<a id="p005-b007"></a>

<!-- p005-b007 -->
Arrangement                                                                                             grid/
                                                                                                        random
                 grid/
            random

<a id="p005-b008"></a>

<!-- p005-b008 -->
green/purple   blob/square    angled/vertical centered/right-side - inner circle
                        & other pairs  & other pairs
                                                      Orientation Arrangement
                           Hue           Shape

<a id="p005-b009"></a>

<!-- p005-b009 -->
Figure 4. Example pair combinations of four visual variables suited to categorical variables for qualitative/qualitative bivariate representations (green
                                                                              area of Figure 1).

<a id="p005-b010"></a>

<!-- p005-b010 -->
Rows:               Size                                                        Column variable uses
                                                                                      Size, Hue, Arrangement redundantly
           dark/        small/large
           light                                                                      Row variable uses
                                      (a)                                             Lightness, Spacing, Saturation redundantly
Lightness
                             +                                                        Resulting in nine pairings of visual variables:
          close/                     (b)                                              cells 2,4,7,12,13,14,24,25,26 in Figure 1
              far
                             +                                       (d)              small, large,
  Spacing                             (c)                               +             green, blue,
                                         +                                            grid random
           vivid/
       grayish          small/large                                                                  (e)

<a id="p005-b011"></a>

<!-- p005-b011 -->
Saturation                Size                                                                              dark,
 Columns:                                                                                                   close,
                                                                                                            vivid

<a id="p005-b012"></a>

<!-- p005-b012 -->
light,
                                                                                                            far,
                                                                                                            grayish

<a id="p005-b013"></a>

<!-- p005-b013 -->
green/blue                           grid/random

<a id="p005-b014"></a>

<!-- p005-b014 -->
Hue                           Arrangement

<a id="p005-b015"></a>

<!-- p005-b015 -->
Figure 5. Combinations of six visual variables used redundantly to represent two data variables. The top bivariate is lightness × size (a), with spacing
(b), and then saturation (c) to further distinguish rows. Examples d and e add redundant use of hue and arrangement with size on the columns, but

<a id="p005-b016"></a>

<!-- p005-b016 -->
these are category representations used with ordered ones and produce a final result (e) that is likely difficult to read.

<a id="p005-b017"></a>

<!-- p005-b017 -->
with the ‘pure’ colours (high saturation hues) used to repre-        Kaye et al. (2012) – we conducted an online survey to
sent the thematic variables; the more the white added to the         test how these techniques affected map users’ ability
thematic colours (increasing lightness and lowering satu-            to read each variable independently, and to determine
ration), the higher the uncertainty. While these maps use            which of these techniques they preferred to use for these
many of the bivariate techniques proposed in the bivari-             map tasks. Survey respondents completed the tasks using
ate mapping literature, studies have yet to consider their           one of 20 randomly assigned maps, varied across 10
effectiveness in the climate change context.                         map styles (the eight coincident-bivariate techniques, an
                                                                     adjacent-bivariate control, and a temperature-change only
4. Methods                                                           control) and two greenhouse gas concentration trajecto-
                                                                     ries (RCP 8.5 and 4.5). The following sections describe
To determine advantages and disadvantages of a set of                the design of the maps, the tasks used to test map-reading
eight coincident-bivariate techniques for mapping global             ability and preference, the structure of the survey used to
temperature change and its uncertainty – including meth-             administer these tasks, and the recruitment and sampling
ods used by IPCC (2013), Melillo et al. (2014), and                  strategy used for this survey.

<a id="p005-b018"></a>

<!-- p005-b018 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd                          Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
1148  D. P. RETCHLESS AND C. A. BREWER

<a id="p006-b002"></a>

<!-- p006-b002 -->
Figure 6. IPCC (2013) Figures SPM.1b (top) and SPM.8a (bottom), showing use of pattern and white masking for uncertainty of temperature-change
distributions. SPM.1b shows observed change in surface temperatures over the last century. A + sign pattern is applied to grid cells where the trend
is significant at the 10% level; areas where data availability does not permit a ‘robust estimate’ are masked (left white). SPM.8a shows projected
change in surface temperature over the next century for two green house gas concentration pathways: RCP 2.6 (aggressive mitigation) and RCP 8.5
(business as usual). These maps use pattern in two ways. A hatching pattern indicates high uncertainty (‘regions where the multi-model mean is small
compared to natural internal variability’). A stippling pattern indicates low uncertainty (‘regions where the multi-model mean is large compared to

<a id="p006-b003"></a>

<!-- p006-b003 -->
natural internal variability’). Reproduced with permission, as described at https://www.ipcc.ch/home_copyright.shtml.

<a id="p006-b004"></a>

<!-- p006-b004 -->
Figure 7. Melillo et al. (2014), Figure 2.14, titled ‘Projected Precipita-  several dozen different models. As suggested in Kaye
tion Change by Season,’ showing a hatching pattern for high-certainty       et al. (2012), uncertainty values for each gird cell were
areas and white masking for low certainty areas, over diverging colours     calculated using a signal-to-noise ratio: the multi-model
                                                                            average temperature change for the cell (signal) divided by
   for precipitation change. U.S. government work in public domain.         the standard error across the estimates from these models
                                                                            (noise). To provide a more diverse set of temperature
4.1. Map design                                                             and uncertainty distributions for testing in the survey,
                                                                            maps were developed using both a high radiative forcing,
All maps of temperature change and its certainty were                       business-as-usual scenario (RCP8.5) and a more moderate
produced using CMIP5 climate model output down-                             radiative forcing scenario entailing a significant commit-
loaded through the KNMI Climate Explorer website                            ment to mitigating emissions by mid-century (RCP4.5).
(climexp.knmi.nl; van Oldenborgh, 2014). Global
temperature-change data were calculated as the difference                     In addition to using the same climate data, all maps
between average annual near-surface air temperatures                        shared several design elements. Following best practices
for 2071–2100 and those for 1981–2010. The averages                         for climate-change mapping (McKendry and Machlis,
for each period were determined using an ensemble of                        2009), the model output from KNMI Climate Explorer
                                                                            was reprojected from a latitude-by-longitude projection to
                                                                            the equal area Mollweide projection. To make the maps
                                                                            more accessible to U.S. audiences, the temperature change
                                                                            data were converted from Celsius to Fahrenheit. To ensure
                                                                            compatibility with the bivariate colour-mixing technique
                                                                            proposed in Kaye et al. (2012), 20 classes were used on
                                                                            the bivariate maps: five temperature change classes and
                                                                            four uncertainty classes. Temperature change was clas-
                                                                            sified using equal intervals of 2 ∘F, except for the class
                                                                            for the highest temperature change, which included val-
                                                                            ues between 8 ∘F and the maximum temperature change
                                                                            for the dataset (12∘ for RCP 4.5, and 20∘ for RCP8.5).

<a id="p006-b005"></a>

<!-- p006-b005 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                1149

<a id="p007-b002"></a>

<!-- p007-b002 -->
Figure 8. Figure 10a from Kaye et al. (2012), showing use of white mixing for representing certainty of global temperature change. Licenced under
          CC-BY 3.0; terms available at http://www.geoscientific-model-development.net/general_information/license_and_copyright.html.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Other design elements – such as continent outlines, scale,      output to survey participants in terms of its certainty rather
and spatial resolution – were designed to be similar to         than its uncertainty, we use ‘certainty’ when describing the
those used in existing global temperature change maps           study’s methods and results in the remainder of this paper.
(e.g. Figure 6) and held constant across map styles.
                                                                  These climate data and general design elements were
  Uncertainty values (signal-to-noise ratios) were placed       then used to develop a set of eight coincident-bivariate map
in four equal interval classes to create easily-interpretable   styles (Figure 11). Maps styles were developed in ArcGIS
high, medium-high, medium-low, and low certainty cate-          10.1; Adobe Illustrator was used to blend a partially
gories that each contained the same range of uncertainty        opaque certainty layer with underlying temperature change
values. (The Overlay/Unclassed map style was an excep-          information for two of the map styles (Overlay/Classed
tion; as its name suggests, the uncertainty values on this      and Overlay/Unclassed). The eight map styles imple-
style were left unclassified.) Given the non-expert audi-       mented a diverse set of bivariate techniques, including
ence for this survey, we chose to describe these uncertainty    five colour × colour combinations (Figure 11(a)–(e)) and
classes in terms of levels of certainty, rather than levels of  three colour × pattern combinations (Figure 11(f)–(h)).
uncertainty. Although climate scientists generally consider     Figure 11 shows only a narrow strip of each of these map
model output in terms of its uncertainty (e.g. Hawkins and      styles; survey respondents saw a full, global view of their
Sutton, 2009), we chose to use certainty rather than uncer-     assigned map style. Given the public’s familiarity with
tainty to avoid double negatives (e.g. ‘low uncertainty’)       weather maps that use colour-filled isolines to show tem-
that could confuse survey participants; this choice echoes      peratures (Fabrikant et al., 2010), colour was used to show
the IPCC’s use of ‘nearly certain’ to describe findings         temperature change on all eight bivariate styles. More-
with very low probabilistic uncertainty in its public-facing    over, because filled-isoline maps of temperature change
reports (Mastrandrea et al., 2010). Thus, we labelled the       projections typically use red, orange, and purple hues
class with the lowest uncertainty ‘High certainty’ and the      to represent areas with warmer temperatures, these hues
class with the highest uncertainty ‘Low certainty’; the         were used to represent the warmer temperatures projected
two middle classes were not labelled. The classes were          by the models used in this study; as shown in Figures 9 and
labelled with these descriptions rather than the actual         10, the basic colour scheme for temperature change used
signal-to-noise ratio values because study participants         on most maps in this study was based on the five-class
needed only ordinal-level certainty information to com-         version of the colourblind-friendly yellow-orange-red
plete the map tasks, and because it was expected that par-      scheme from ColorBrewer2.org (modified in some maps
ticipants would find signal-to-noise ratios confusing and       to provide greater variation in hue).
nonintuitive. In line with the recommendations for bivari-
ate mapping from Olson (1981), the bivariate maps also            The first two coincident-bivariate styles, Chroma and
included a description of the two map variables and their       Chroma & Value (Figure 11(a) and (b)), were devel-
relationship; this description explained that the certainty     oped using a Munsell colour space (chosen for its per-
levels shown on the map were a measure of the precision of      ceptually equal steps on the hue, value, and chroma
the associated temperature change projections. Figures 9        dimensions of the colour space). They were designed to
and 10 show how these classes and descriptions were             compare the effects on map reading for two colour × colour
implemented for adjacent and coincident-bivariate map           coincident-bivariate techniques: one that shows certainty
styles, respectively. Because these maps presented model        using only the saturation dimension of colour, and another
                                                                that shows certainty using both saturation and lightness.

<a id="p007-b004"></a>

<!-- p007-b004 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
1150  D. P. RETCHLESS AND C. A. BREWER

<a id="p008-b002"></a>

<!-- p008-b002 -->
Figure 9. Adjacent map style showing temperature change and its certainty for moderate radiative forcing (RCP 4.5). Includes descriptive text (‘In
high-certainty areas … ’) and region boxes A-G for ranking questions. A univariate version showing only temperature change (style: None) eliminated
the certainty map and used the following descriptive text: ‘This map shows information about global temperature change. The amount of warming

<a id="p008-b003"></a>

<!-- p008-b003 -->
is shown from left to right on the legend in yellow to red.’

<a id="p008-b004"></a>

<!-- p008-b004 -->
Figure 10. Example of coincident-bivariate map style (Squares) showing temperature change and its certainty for moderate radiative forcing (RCP
                                           4.5). Includes descriptive text and region boxes A-G for ranking questions.

<a id="p008-b005"></a>

<!-- p008-b005 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd                                                                                                                                                                                                                      GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE
on behalf of the Royal Meteorological Society.

<a id="p009-b002"></a>

<!-- p009-b002 -->
Int. J. Climatol. 36: 1143–1159 (2016)                                                          Figure 11. Eight bivariate map styles used in ranking questions, classified by certainty representation method: (a) Chroma, (b) Chroma & Value, (c) Overlay/Classed), (d) Overlay/Unclassed, (e) White Mixing, (f)  1151
                                                                                                                                                                             Lines, (g) Spots, and (h) Squares. Maps shown use high radiative forcing (RCP 8.5).

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
1152  D. P. RETCHLESS AND C. A. BREWER

<a id="p010-b002"></a>

<!-- p010-b002 -->
The next two coincident bivariates, Overlay/Classed and        style was consistent with that of the other bivariate map
Overlay/Unclassed (Figure 11(c) and (d)), blend a par-         styles, the size of the small certainty map was designed
tially opaque greyscale with the temperature-change data,      to match the size of the large bivariate legends included
creating a ‘fog’ like effect similar to that proposed in       on the other styles. It was expected that those using the
MacEachren (1992). The Overlay/Unclassed style did not         Adjacent map style would be able to read both temper-
classify the certainty values used in the grey overlay,        ature and certainty values more accurately than users of
permitting comparison with the effect of classifying cer-      other styles. The second control was a univariate style
tainty on the map-reading task. Both styles of grey over-      called None (similar to the map in Figure 9, but without
lay reduce the saturation and lightness of the saturated       the small certainty map) that showed only temperature
colours representing temperature change. An additional         change. Because there was no certainty information in
style, White Mixing (Figure 11(e)), is visually similar to     this style that could interfere with map user’s understand-
the Munsell-based Chroma & Value, but is designed to           ing of the temperature change information, these maps
replicate the white-mixing bivariate technique for com-        were designed to serve as a baseline for the temperature
municating temperature change and its certainty pro-           change map-reading task. Rather than skip survey ques-
posed in Kaye et al. (2012). Unlike Chroma & Value,            tions about certainty, survey takers who were assigned
the Kaye-derived style broadens the hues used to include       this univariate style were asked to use their intuition to
a light blue for small amounts of temperature change,          determine where certainty might be high or low, creating
and follows the IPCC in ‘whiting-out’ the least certain        a low-accuracy, ‘no better than chance,’ control for the
category.                                                      certainty map-reading tasks.

<a id="p010-b003"></a>

<!-- p010-b003 -->
The first patterned coincident bivariate, Lines              4.2. Map-reading and preference tasks
(Figure 11(f)) uses complex line symbols to show cer-
tainty. As first developed in MacEachren et al. (1998),        To assess accuracy in reading temperature change and cer-
each line symbol was composed of two lines, one black          tainty from these maps, survey respondents were randomly
and one white, to improve contrast with the thematic data      assigned to one of the 10 map styles and used it to complete
beneath the certainty layer. In the style we tested, black     two map-reading tasks. The first task asked respondents to
and white closely spaced lines are used to indicate low        rank seven regions – shown on the map using rectangular
certainty, while sparser grey and white lines are used to      boxes labelled A-G (Figures 9 and 10) – from the largest
indicate higher certainty. The line pattern uses the visual    overall increase in temperature (#1) to the smallest over-
variable spacing to distinguish certainty classes. The opac-   all increase in temperature (#7), with the ranking based on
ity of the underlying temperature change data was also         the average temperature increase over the entire extent of
reduced slightly in less certain areas, thereby lightening     each region. The second map task asked respondents to use
and desaturating them. The second patterned bivariate,         the same map to rank the same seven regions from high-
Spots (Figure 11(g)) is based on the IPCC’s approach           est overall certainty (#1) to lowest overall certainty (#7),
to representing temperature change and certainty, which        with rankings again based on the average certainty over
includes ‘whiting-out’ the least certain category and using    the entire extent of each rectangular region. Respondents
a grid of black dots to indicate high-certainty areas. The     were asked to rank regions by average temperature change
IPCC approach only has three certainty categories; for         and certainty values over their entire extent because this
consistency with the other techniques tested, a fourth         was believed to be a more complex – and realistic – map
certainty category was created using a disordered speckle      task than simply asking respondents to read values at spe-
of white spots for the second lowest certainty category.       cific points. This region-ranking task was loosely based on
Spots use arrangement (grid versus random) and lightness       a task developed in Deitrick and Edsall (2006) for evaluat-
(white versus black) visual variables. The final patterned     ing how adding certainty information to a choropleth map
bivariate, Squares (Figures 10 and 11(h)), is based on         of water use affected rankings of regions by priority for a
a technique proposed in Drecki (2002) that varies the          water conservation campaign.
visual variable size for the thematic data at gridded points
based on its certainty. Gosling et al. (2011) also used this     The same regions were used on all map styles. These
technique to map temperature change in their report on         regions were chosen so that they would contain a diverse
climate change in the United Kingdom. Consistent with          set of combinations of temperature change and certainty
research suggesting that combinations of size with hue         values, including high-high, high-low, low-high, and
or lightness are separable (Nelson, 2000b), it was hoped       low-low pairings of these two variables. To simplify
that this style would allow map users to independently         comparison of results across the two levels of radiative
read temperature and certainty. For a summary of these         forcing, the regions were also chosen to ensure that the
coincident-bivariate styles, including the visual variables    objectively correct rank order would be the same under
used and citations for the bivariate techniques, see Table 1.  both. Table 2 shows these objectively correct rankings.

<a id="p010-b004"></a>

<!-- p010-b004 -->
In addition to these eight coincident-bivariate map            Because the climate data provide objective ranks for the
styles, two controls were also developed. The first con-       temperature change and certainty for each region, they can
trol – shown in Figure 9 – placed a small, greyscale map       be used to assess the accuracy of respondents’ subjective
of certainty alongside a larger map of temperature change.     rankings. Kendall’s Tau Distance – a popular measure of
To ensure that the size and layout of this Adjacent map        the similarity of ranks that counts the number of pair-wise
                                                               inversions of order in one ranking compared to the other

<a id="p010-b005"></a>

<!-- p010-b005 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                1153

<a id="p011-b002"></a>

<!-- p011-b002 -->
Table 1. Visual variables used for temperature and certainty representation in adjacent and coincident map styles, with associated
figure numbers and citations. Muinsell-based colour naming is used here because the map colours and contrast between classes were

<a id="p011-b003"></a>

<!-- p011-b003 -->
measured using that system.

<a id="p011-b004"></a>

<!-- p011-b004 -->
Map style         Figure  Adjacent/   Visual variables:             Visual variables:          Citation for bivariate
                          coincident    temperature                     certainty                    techniques
Adjacent             8     Adjacent
None                 8                Hue (yellow to red)           Value (light to dark)      NA
Chroma             10a        NA      Value (light to dark)                                    NA
Chroma & Value     10b                Hue (yellow to red)           NA (temperature only)      MacEachren et al. (1998)
                          Coincident  Value (light to dark)                                    Brewer and Suchan (2001)
                                      Hue (yellow to purple)        Chroma (grey to vivid)
                          Coincident  Value (light to dark)                                    MacEachren (1992)
                                      Hue (yellow to purple)        Chroma (grey to vivid)
                                                                    Value (light to dark)      MacEachren (1992)
                                      Value (light to dark)
                                                                    Value (dark to light)      Kaye et al. (2012)
Overlay /Classed  10c Coincident Hue (yellow to red)                Chroma (grey to vivid)

<a id="p011-b005"></a>

<!-- p011-b005 -->
Value (light to dark)         Value (dark to light)
                                                                    Chroma (grey to vivid)
                                      Chroma (grey to vivid)
                                                                    Value (light to dark)
Overlay /Unclassed 10d Coincident Hue (yellow to red)
                                                                    Chroma (grey to vivid)
                                      Value (light to dark)

<a id="p011-b006"></a>

<!-- p011-b006 -->
Chroma (grey to vivid)

<a id="p011-b007"></a>

<!-- p011-b007 -->
White Mixing      10e Coincident Hue (blue to

<a id="p011-b008"></a>

<!-- p011-b008 -->
reddish-purple)

<a id="p011-b009"></a>

<!-- p011-b009 -->
Lines                                       Value (light to dark)   Spacing (dense to sparse)  MacEachren et al. (1998)
Spots                                       Chroma (grey to vivid)  Value (dark-light-dark)    IPCC (2013)
                  10f Coincident Hue (yellow to red)                                           Drecki (2002)
                                            Value (light to dark)   Arrangement (noisy to
                                            Chroma (grey to vivid)  ordered)
                  10g Coincident Hue (yellow to red)                Value (light–dark)

<a id="p011-b010"></a>

<!-- p011-b010 -->
Squares           9, 10h  Coincident  Value (light to dark)         Size (small to large)
                                      Chroma (grey to vivid)        Value (light to dark)
                                      Hue (yellow to red)
                                      Value (light to dark)
                                      Chroma (grey to vivid)

<a id="p011-b011"></a>

<!-- p011-b011 -->
Table 2. Objective (correct) rankings of rectangular regions A–G    To answer, respondents clicked on a map in the gallery.
for temperature change and certainty. Regions with ranking        The map preference task was administered after the
1 have the highest average temperature change and certainty;      ranking task so that only the map style to which respon-
                                                                  dents were assigned would affect their region rankings.
               regions with ranking 7 have the lowest.
                                                                  4.3. Survey structure
                  ABCDEFG
                                                                  In addition to the map-reading and preference tasks
Temperature 6 2 1 3 7 5 4                                         described above, the survey also included several basic
                                                                  demographic questions, as well as timers on question
Certainty         1 54 6723                                       pages to measure roughly how long respondents took to
                                                                  answer each question. The demographics questions were
(Stuart, 1977) – was used to compare the accuracy of              asked primarily so that the sample could be compared with
respondents’ subjective temperature change and certainty          the general U.S. population. Moreover, the question about
rankings to these objectively correct rankings. Rankings          education was expected to explain some of the variance
with distances closer to zero are more similar, while those       in user accuracy on the region-ranking tasks, since map
with distances closer to 21 (the highest possible distance        reading and other spatial skills generally improve with
between two rankings of seven items) are more different.          more education and training (Newcombe and Frick, 2010).
If the distance is zero then the lists are identical.             Timers were used because, in line with the results from
                                                                  Nelson’s selective-attention studies, the time spent on each
  After completing the region-ranking tasks for both              ranking task was expected to interact with the bivariate
temperature change and certainty, respondents who were            technique’s effect on user accuracy. Table 3 shows these
assigned to one of the coincident-bivariate maps com-             survey sections.
pleted a map preference task. These respondents were
shown a gallery displaying all eight of the coincident-           4.4. Recruitment and sampling
bivariate map styles, and asked:
                                                                  Survey respondents were recruited using Mechanical
       If you had to take this survey again, which of             Turk (https://www.mturk.com/), and were then directed
       the following ways of representing tempera-                to the SurveyGizmo survey-hosting website (http://www.
       ture change and its uncertainty do you think
       would be easiest to use?

<a id="p011-b012"></a>

<!-- p011-b012 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
1154  D. P. RETCHLESS AND C. A. BREWER

<a id="p012-b002"></a>

<!-- p012-b002 -->
Table 3. Order of survey sections. All map tasks included timers  Table 4. Demographics of survey respondents compared to 2010
                     to measure completion time.                                              U.S. census data

<a id="p012-b003"></a>

<!-- p012-b003 -->
Survey section                                                    Demographic variable       Number of Percentage of    Percentage
                                                                                             respondents†† respondents  from 2010
1. Welcome page, random assignment to map style                                                                         U.S. census
2. Temperature change ranking task
3. Certainty ranking task                                         Gender
4. Ranking harm to environment, suitability for nature reserve
5. Map style preference task                                      Male                       139  51.7%                 49.2%
6. Demographics questions (gender, age, and education)                                            48.3%                 50.8%
7. Thank you and presentation of session-id code                  Female                     130
                                                                                                  18.8%                 13.1%
surveygizmo.com/) to complete the survey. Mechanical              Age*                            42.4%                 17.5%
Turk is an online marketplace run by Amazon.com where                                             29.2%                 36.7%
researchers and other persons offer to pay workers (known         18 – 24                    51    9.6%                 32.7%
as ‘Turkers’) to complete surveys and other ‘Human
Intelligence Tasks’ (known as ‘HITs,’ these are generally         25 – 34                    115   0.4%                 14.5%†
small, online tasks that are not amenable to machine                                              10.1%                 28.4%†
automation, but are easy for humans to complete). Turkers         35 – 54                    79
were offered a small payment (25–40 cents, in line with                                           41.6%                 31.1%†
payments offered by other Mechanical Turk employers for           55+                        26
similar 10-min surveys) to complete the survey. To enable                                         47.9%                 26.0%†
comparison of respondents’ demographic information                Educational attainment*
with both existing research on the demographics of U.S.
Turkers and the demographics of the United States as a            12th grade or less         1
whole, Mechanical Turk was set to require that respon-
dents be located in the United States. Mechanical Turk            Graduated high school      27
was used to recruit survey respondents because it provides
a convenient and low-cost way to gather a large number            or equivalent
of responses from a diverse population (Buhrmester et al.,
2011) that has been shown to be generally similar to the          Some college, no           111
United States as a whole (albeit somewhat younger and
better educated; see Ross et al., 2010). It was also hoped        degree/Associate’s
that the limited time and attention that Turkers can be
expected to devote to HITs – especially those that, like          degree
this survey, offer only nominal compensation – would
mimic real-world map use environments, where members              Bachelor’s degree or       128
of the public or policy makers may have time to glance
only briefly at the climate change maps included in news          higher
stories or assessment reports.
                                                                  *Sample distribution is significantly different from distribution for U.S. population
5. Results                                                        (Chi-Square goodness-of-fit test, p < 0.0001). †2008–2012 American Community
                                                                  Survey 5-Year Estimates. ††274 total respondents; some respondents elected not
5.1. Demographics                                                 to complete demographic questions.

<a id="p012-b004"></a>

<!-- p012-b004 -->
Of the 346 respondents who began the survey, 274 (79%)                             20K tau distance:
completed it. Table 4 summarizes the demographics for                         temperature
this sample and compares them to 2010 census data for the                          15
United States as a whole. Sample gender (48.3% female,
51.7% male) was not significantly different from that of the                       10
United States as a whole for 2010, as recorded in the U.S.
decennial census. However, consistent with Ross et al.                               5
(2010), participating Turkers were somewhat younger and
better educated than the general U.S. population.                                    0
                                                                                             Adjacent None Color Pattern
5.2. Temperature-change ranking                                                                             Map style group

<a id="p012-b005"></a>

<!-- p012-b005 -->
Most respondents were quite accurate when ranking the             Figure 12. Boxplot of Kendal’s Tau Distance between objective and
map regions by temperature change, regardless of the              subjective rankings of map regions by temperature change for four
map style used. As shown in Figure 12, the Kendal’s
                                                                                                groups of map styles.

<a id="p012-b006"></a>

<!-- p012-b006 -->
Tau Distance between the respondents’ subjective rankings
                                                                  of the map regions (from largest to smallest temperature
                                                                  change) and the objectively correct ranking was generally
                                                                  quite low; the median distance for each of the four groups
                                                                  of map styles (none, adjacent, pattern, and colour) was
                                                                  less than two, and the interquartile range for each included
                                                                  zero. However, as the dots and asterisks on the boxplot
                                                                  show, there were also many outliers (points beyond 1.5
                                                                  times the interquartile range) who performed poorly on the
                                                                  temperature-change ranking task.

<a id="p012-b007"></a>

<!-- p012-b007 -->
Negative binomial regression was used to test for sig-
                                                                  nificant relationships between map style and Kendal’s Tau
                                                                  Distance for temperature-change ranking. Negative bino-
                                                                  mial regression was chosen because it is suitable for count
                                                                  data like Kendal’s Tau Distance and is particularly appro-
                                                                  priate when – as here – these data include many zeros

<a id="p012-b008"></a>

<!-- p012-b008 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                                                              1155

<a id="p013-b002"></a>

<!-- p013-b002 -->
and show evidence of overdispersion (Figure 12; Gardner          Table 5. Negative binomial regression: Kendall’s Tau distance
et al., 1995). The Adjacent style was used as the refer-                                       (temperature)
ence category because it was expected to be the most
accurate for both ranking tasks (the coincident display          Map style                           𝛽                               SE       e𝛽
of temperature-change and certainty in other map styles
was expected to interfere with reading either variable           Adjacent†                           –                                –        –
separately), and because it was in fact observed to have         None                             1.200                             .4340  3.321
the lowest Kendal’s Tau Distance (highest accuracy) for          Colour
both temperature-change and certainty ranking tasks. To          Chroma                           1.183                             .4787  3.263
account for the possibility of obtaining a significant result    Chroma & Value                   1.805*                            .4678  6.078
by chance due to multiple comparisons (between the ref-          Overlay/Classed                  1.531*                            .4609  4.621
erence category and each other map style), p-values were         Overlay/Unclassed              −0.046                              .5093  0.955
Bonferroni-corrected by multiplying them by the number           White Mixing                     1.059                             .4505  2.882
of comparisons (10 in this model) before evaluating signif-      Pattern
icance (for a description of the Bonferroni correction, see      Lines                            1.468*                            .4325  4.338
Bland and Altman, 1995).                                         Spots                            0.592                             .5037  1.807
                                                                 Squares                          0.824                             .4469  2.280
  Table 5 shows the results of the negative binomial regres-     Covariates
sion for the temperature-change ranking task. Because                                           −0.720                              .2693  0.487
the negative binomial model used a log-link function, the        (Education ≥ Bachelor’s
effect size (𝛽) indicates expected change in the log of the      Degree) × (Age > 34)
distance score when moving from the reference category
(the Adjacent style) to the category of interest (another        †Reference category. *p < .01. p-values are Bonferroni-corrected.
style), assuming all other variables are held constant.
Exponentiating this effect size transforms it into a distance                         6                                             Map style
score ratio, which is easier to interpret. The distance score
ratio is defined as the expected ratio of the distance score     Mean K tau distance  4                                             Adjacent
for the category of interest to the distance score for the ref-     (temperature)                                                   None
erence category, again assuming all other variables are held                          2                                             Chroma
constant. Thus, the distance score ratio for the Chroma &                                                                           Chroma & Value
Value style of 6.078 indicates that, holding all other vari-                                                                        Overlay/Classed
ables constant, respondents using Chroma & Value had                                                                                Overlay/Unclassed
distance scores that were just over six times higher than the                                                                       White mixing
distance scores for respondents using the Adjacent style.                                                                           Lines
In addition to Chroma & Value, two other styles also had                                                                            Spots
distance scores significantly higher (p < .01) than those                                                                           Squares
for the Adjacent style: Overlay/Classed (about 4.6 times
higher) and Lines (about 4.3 times higher). These large dis-                                                                        All respondents
tance score ratios indicate only a small absolute difference
between Adjacent and other styles because distance scores                             0
for Adjacent are close to zero (Figure 12).
                                                                                         False            True
  Covariates for question completion time and/or demo-
graphics were included in the regression model if they                                (Education ≥ Bachelor’s degree) & (Age > 34)
improved the model fit. For temperature change, a variable
combining education and age was included. As shown               Figure 13. Interaction plot showing the effect of a variable com-
in Table 5 and Figure 13, respondents who had at least a         bining education and age on mean Kendal’s Tau Distance for
bachelor’s degree and were older than age 34 had distance        temperature-change ranking task across map styles. Plot shows that,
scores that were about 50% lower than other respondents,         compared to respondents who were younger or had not completed a bach-
although this effect was not significant (p > .05) when          elor’s degree (left side of plot, or ‘false’), respondents who were older and
Bonferroni corrected. This effect was observed across            better educated (right side of plot, or ‘true’) generally had lower distance
all map styles except for Chroma & Value and Lines,              scores. This was true for respondents in all map styles, except ‘Chroma
which showed no effect and a slight increase, respectively
(Figure 13).                                                                                   & Value’ and ‘Lines.’

<a id="p013-b003"></a>

<!-- p013-b003 -->
5.3. Certainty ranking                                           task (Figure 14), respondents’ distance scores for cer-
                                                                 tainty ranking were generally much higher than those
Respondents were generally less accurate at ranking map          for temperature ranking. Respondents using Adjacent or
regions by certainty than at ranking the same regions            pattern-based map styles had somewhat more accurate
by temperature change. As shown in the boxplot for               certainty rankings (lower distance scores) than those
the Kendal’s Tau Distance for the certainty-ranking              using map styles that showed certainty by varying the
                                                                 dimensions of colour (hue, lightness, and/or saturation)
                                                                 or included no certainty information (respondents using
                                                                 this representation had to guess which regions would have
                                                                 higher certainty).

<a id="p013-b004"></a>

<!-- p013-b004 -->
The results of the negative binomial regression (Table 6)
                                                                 for the certainty-ranking task support these findings. As
                                                                 expected, respondents who performed the task without
                                                                 any certainty information (None) performed worst, with
                                                                 distance scores approximately twice those for respon-
                                                                 dents who used the Adjacent style. Respondents using
                                                                 map styles that represented certainty using one or more
                                                                 of the dimensions of colour also performed significantly

<a id="p013-b005"></a>

<!-- p013-b005 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd     Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
1156                                      D. P. RETCHLESS AND C. A. BREWER

<a id="p014-b002"></a>

<!-- p014-b002 -->
20                                                     map of temperature change and certainty, then they
                                                                        would prefer to use the patterned Spots style. Figure 16
K tau distance:  15                                                     shows the percentage of respondents who preferred each
   temperature                                                          coincident-bivariate map style. Among colour-based
                 10                                                     styles, White Mixing was the second most popular style
                                                                        and Overlay/Unclassed was the third. While the most
                 5                                                      popular style was patterned, the other two patterned styles
                                                                        (Lines and Squares) were less popular than any of the
                0                                                       styles that used colour or overlays (a form of colour
                         Adjacent None Color Pattern                    blending) to represent certainty.
                                       Map style group
                                                                        6. Discussion
Figure 14. Boxplot of Kendal’s Tau Distance between objective and
subjective rankings of map regions by certainty for four groups of map  The results supported our hypothesis that map users would
                                                                        be able to separate and read temperature and uncertainty
                                       styles.                          information more accurately when temperature was rep-
                                                                        resented using colour and uncertainty was represented
Table 6. Negative binomial regression: Kendall Tau distance             using pattern. When compared to the highest-performing
                                (certainty)                             map style (Adjacent, Figure 9) on the certainty rank-
                                                                        ing task, none of the three patterned styles were signifi-
Map style                          𝛽       SE       e𝛽                  cantly different, while all five of the colour-based styles
                                                                        were significantly worse. Of these five colour-based styles,
Adjacent†                          –        –        –                  Chroma & Value (Figure 11(b)) and Overlay/Classed
None                             0.780**  .1406  2.181                  (11(c)) were the best performers on the certainty-ranking
Colour                                                                  task; White Mixing (11(e)) was the third best performing
Chroma                           0.684**  .1511  1.982                  style, while the Chroma (11(a)) and Overlay/Unclassed
Chroma & Value                   0.529*   .1521  1.697                  (11(d)) representations performed worst. These results
Overlay/Classed                  0.515*   .1493  1.674                  suggest that when the dimensions of colour (hue, light-
Overlay/Unclassed                0.650**  .1534  1.916                  ness, and saturation) are used to represent both primary
White Mixing                     0.574**  .1420  1.775                  and secondary variables on a bivariate raster map, map
Pattern                                                                 users’ ability to read the secondary variable (certainty in
Lines                            0.253    .1435  1.288                  this study) will improve if it is shown using a classified rep-
Spots                            0.351    .1587  1.421                  resentation that includes some variation in lightness (as did
Squares                          0.371    .1437  1.449                  all of the colour-based representations in this study other
Covariates                                                              than the Chroma-only map).
                               −0.172     .0623 0.842
Education ≥ Bachelor’s Degree  −0.002*    .0006 0.998                     Interestingly, the two colour-based styles that per-
Ranking time (s)                                                        formed best on the certainty ranking – Chroma & Value
                                                                        (Figure 11(b)) and Overlay/Classed (11(c)) – were the
†Reference category. *p < .01, **p < .001. p-values are                 only two colour-based styles to perform significantly
Bonferroni-corrected.                                                   worse than the Adjacent style on the temperature-ranking
                                                                        task. This may be because these styles used variation
worse – with distance scores one-and-a-half to two times                in lightness to represent both variables (temperature
higher – than those using the Adjacent style.                           change and certainty), which may have made it more
                                                                        difficult for map users to separate the temperature change
  Two covariates – education and completion time for the                information from the certainty information. Lending
certainty-ranking task, in seconds – improved model fit                 further support to this hypothesis, the only patterned
and were therefore included in the regression. Respondents              style to perform significantly worse than Adjacent on
with at least a bachelor’s degree had distance scores that              the temperature-ranking task – Lines (11(f)) – was also
were about 15% lower than other respondents. While                      the only patterned style to use a subtle variation in light-
this effect was observed across all map styles except for               ness (in addition to its variation in line spacing) to ‘fade
Chroma and Spots (which both showed an increase in                      out’ less certain areas. However, two other colour-based
distance scores with education, as shown in Figure 15(a))               styles – Overlay/Unclassed (11(d)) and White Mixing
this effect was not significant (p > .05) when Bonferroni               (11(e)) – also used variation in lightness to represent both
corrected (Table 6). An increase in ranking time decreased              variables, but did not perform significantly worse than
distance scores for all styles (Figure 15(b)); this effect              Adjacent. For Overlay/Unclassed, map users’ attention
was significant and resulted in an approximately 0.2%                   may have been drawn to the temperature-change variable
decrease in distance score for each additional second taken             since it was classified while certainty was not, making it
to complete the ranking task (Table 6).                                 easier to perform the temperature-ranking task. For White

<a id="p014-b003"></a>

<!-- p014-b003 -->
5.4. Map preference

<a id="p014-b004"></a>

<!-- p014-b004 -->
A plurality of respondents (32.23%) indicated that if they
had to take the survey again using a coincident-bivariate

<a id="p014-b005"></a>

<!-- p014-b005 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                                                        1157

<a id="p015-b002"></a>

<!-- p015-b002 -->
Map style

<a id="p015-b003"></a>

<!-- p015-b003 -->
12                                                                   Adjacent

<a id="p015-b004"></a>

<!-- p015-b004 -->
None

<a id="p015-b005"></a>

<!-- p015-b005 -->
Chroma

<a id="p015-b006"></a>

<!-- p015-b006 -->
Chroma & Value

<a id="p015-b007"></a>

<!-- p015-b007 -->
Mean K tau distance (Certainty)  10                                                                   Overlay/Classed

<a id="p015-b008"></a>

<!-- p015-b008 -->
Overlay/Unclassed

<a id="p015-b009"></a>

<!-- p015-b009 -->
White mixing

<a id="p015-b010"></a>

<!-- p015-b010 -->
Lines

<a id="p015-b011"></a>

<!-- p015-b011 -->
Spots

<a id="p015-b012"></a>

<!-- p015-b012 -->
8 Squares

<a id="p015-b013"></a>

<!-- p015-b013 -->
All respondents

<a id="p015-b014"></a>

<!-- p015-b014 -->
6

<a id="p015-b015"></a>

<!-- p015-b015 -->
4

<a id="p015-b016"></a>

<!-- p015-b016 -->
2

<a id="p015-b017"></a>

<!-- p015-b017 -->
0

<a id="p015-b018"></a>

<!-- p015-b018 -->
False         True             <1                          ≥1

<a id="p015-b019"></a>

<!-- p015-b019 -->
Education ≥ Bachelor’s degree      Ranking time (Minutes)

<a id="p015-b020"></a>

<!-- p015-b020 -->
Figure 15. Interaction plots showing the effect of a) education and b) ranking time on mean Kendal’s Tau Distance for certainty-ranking task across
map styles. Plots show that, compared to respondents who had not completed a bachelor’s degree (left side of left plot) or took less than 1 min to
complete the ranking task (left side of right plot), respondents who were better educated or took more time (right side of plots) generally had lower

<a id="p015-b021"></a>

<!-- p015-b021 -->
distance scores. This was true for respondents in all map styles, except ‘Chroma’ and ‘Spots’ for the effects of education (left plot).

<a id="p015-b022"></a>

<!-- p015-b022 -->
If you took the survey again, which map would you
                                                                             prefer to use?

<a id="p015-b023"></a>

<!-- p015-b023 -->
6.61% 1.24% 8.26%                                   Color–Chroma

<a id="p015-b024"></a>

<!-- p015-b024 -->
7.44%                       Color–Chroma & Value

<a id="p015-b025"></a>

<!-- p015-b025 -->
7.85%                Overlay/Classed
                                                                                                Overlay/Unclassed

<a id="p015-b026"></a>

<!-- p015-b026 -->
32.23%                                                         Color–White mixing

<a id="p015-b027"></a>

<!-- p015-b027 -->
Pattern-Lines

<a id="p015-b028"></a>

<!-- p015-b028 -->
14.05%                  Pattern-Spots

<a id="p015-b029"></a>

<!-- p015-b029 -->
Pattern-Squares

<a id="p015-b030"></a>

<!-- p015-b030 -->
NA

<a id="p015-b031"></a>

<!-- p015-b031 -->
5.37%  16.94%

<a id="p015-b032"></a>

<!-- p015-b032 -->
Figure 16. Preferred coincident-bivariate map style (among respondents who used a coincident-bivariate map to complete the survey).

<a id="p015-b033"></a>

<!-- p015-b033 -->
Mixing, the wider variation in hue from low temperature                 • If the goal is to develop a map where the temperature
change to high temperature change may have made this                       change and uncertainty are easily separable, map styles
temperature information easier to read; even so, the strong                that use colour for representing temperature change and
temperature-ranking performance for White Mixing is                        pattern for uncertainty appear most suitable. Among
somewhat surprising, since temperature information was                     patterned styles explored in the study, Spots may be
completely ‘whited out’ for the lowest certainty levels on                 best suited to this goal; it was the best performer among
these maps.                                                                coincident-bivariate styles for certainty ranking, the sec-
                                                                           ond best performer among these styles for temperature
7. Conclusions                                                             ranking, had the highest percentage of users choose it
                                                                           as their preferred style, and is likely familiar to many
The results discussed above suggest that rather than a                     audiences since a similar style is already widely used in
single optimal technique for representing uncertainty on                   climate assessment reports.
temperature-change maps, the suitability of the techniques
for coincident-bivariate mapping explored in this study                 • In contrast, if the dimensions of colour must be used
will likely vary based on the map maker’s goals.                           for both variables (e.g. if coloured areas are small), and
                                                                           keeping these variables separable remains a goal, then

<a id="p015-b034"></a>

<!-- p015-b034 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd           Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
1158  D. P. RETCHLESS AND C. A. BREWER

<a id="p016-b002"></a>

<!-- p016-b002 -->
styles like Chroma & Value, Overlay/Classed, or White         Geophysical Union and the Society for Risk Analysis for
   Mixing that use hue and lightness for variation in the        their helpful feedback; Penn State Geography’s Gould
   primary variable (temperature change) and saturation          Center for research space and equipment; and the Soci-
   and lightness for variation in the secondary variable         ety for Risk Analysis for supporting the corresponding
   (certainty) are preferred. Care should be taken, however,     author’s travel to the SRA 2012 annual meeting to present
   to ensure that the contrast among hues used for the           this research.
   primary variable is sufficient to keep its classes distinct.
• If the goal is to obscure the primary variable in areas          Climate data for maps is from the CMIP5 multi-model
   where the secondary variable indicates low certainty or       ensemble dataset (http://cmip-pcmdi.llnl.gov/cmip5/
   confidence, either pattern or colour-based styles may         citation.html). We acknowledge the World Climate
   be appropriate. Lines is likely the best patterned style      Research Programme’s Working Group on Coupled Mod-
   for meeting this goal, as its use of graduated spacing        elling, which is responsible for CMIP, and we thank the
   (and a subtle ‘fading’ of the lightness of the underly-       climate modeling groups (listed at http://cmip-pcmdi.
   ing temperature representation) appeared to communi-          llnl.gov/cmip5/docs/CMIP5_modeling_groups.pdf) for
   cate certainty clearly while interfering somewhat with        producing and making available their model output. For
   map users’ ability to read and rank temperature change.       CMIP the U.S. Department of Energy’s Program for
   For colour-based styles, Chroma & Value and Over-             Climate Model Diagnosis and Intercomparison provides
   lay/Classed were similarly strong performers on the           coordinating support and led development of software
   certainty-ranking task and also appeared to interfere         infrastructure in partnership with the Global Organization
   somewhat with map users’ ability to rank temperature          for Earth System Science Portals. We also acknowledge
   change. However, as noted above, increasing the range         KNMI Climate Explorer (http://climexp.knmi.nl/) for
   of hues used to show temperature change on these map          hosting and providing access to processed versions of
   styles could lessen this interference, making them bet-       the CMIP5 data used to create this map. World coast-
   ter suited to meeting the goal of separability but more       line made using public domain data from Natural Earth
   poorly suited to masking areas where the amount of tem-       (http://www.naturalearthdata.com/about/terms-of-use/).
   perature change is highly uncertain.
                                                                 References
  While this study considered the ability of map users
to read either temperature change or uncertainty indepen-        Bertin J. 1983. Semiology of Graphics: Diagrams, Networks, Maps. The
dently of the other variable, the tasks analysed here did not       University of Wisconsin Press: Madison, WI.
require users to combine temperature and uncertainty to
perform rankings or make other decisions. Future research        Bland JM, Altman DG. 1995. Multiple significance tests: the Bonferroni
should explore how the combinations of visual variables             method. Br. Med. J. 310(6973): 170.
studied here (and by others) affect decisions that are based
on the simultaneous assessment of both variables. In a por-      Brewer CA. 1994. Color use guidelines for mapping and visualization. In
tion of this study not discussed above, we attempted to             Visualization in Modern Cartography, MacEachren AM, Taylor DRF
assess this by asking survey respondents to rank the seven          (eds). Pergammon: Oxford, UK, 123–147.
map regions by expected harm to plant and animal life and
suitability for a nature reserve; however, analysis of these     Brewer CA, Suchan TA. 2001. Mapping Census 2000: The Geography
rankings suggested that respondents used only the temper-           of US Diversity. U.S. Census Bureau: Washington, DC.
ature information to complete these ranking tasks, ignoring
certainty. Thus, future studies of how map users combine         Brickner MS, Sheffer D, Alef Y, Brickner I, Sirkis A. 2007. Better
these two types of information to make decisions should             decision making through representation and reduction of uncertainty
consider developing tasks that: (1) explicitly require map          in C3I information system. DTIC Document. Air Force Research
users to take uncertainty information into account; and (2)         Laboratory: Wright-Patterson AFB, Ohio.
use regions that have clear, objectively correct decision
outcomes for different temperature-uncertainty combina-          Brown C, Wilby RL. 2012. An alternate approach to assessing climate
tions (perhaps by using artificial data to create high-low,         risks. Eos Trans. Am. Geophys. Union 93(41): 401–402.
high-high, low-low, and low-high combinations). Such
additional research could build on the results presented         Buhrmester M, Kwang T, Gosling SD. 2011. Amazon’s mechanical turk:
here, further clarifying the choice of visual variables for         a new source of inexpensive, yet high-quality, data? Perspect. Psychol.
representing uncertainty on temperature-change maps, and            Sci. 6(1): 3–5.
thereby improving the communication of this essential
information to both policy makers and the public.                Carstensen LW Jr. 1982. A continuous shading scheme for two-variable
                                                                    mapping. Cartographica 19(3): 53–70.
Acknowledgements
                                                                 Deitrick S, Edsall R. 2006. The influence of uncertainty visualization
The authors thank Dr. Alex Klippel and Jennifer Mason;              on decision making: an empirical evaluation. In Progress in Spatial
attendees of the fall 2012 meetings of the American                 Data Handling, Riedl A, Kainz W, Elmes GE (eds). Springer: Berlin,
                                                                    Germany, 719–738.

<a id="p016-b003"></a>

<!-- p016-b003 -->
Drecki I. 2002. Visualisation of uncertainty in geographical data. In
                                                                    Spatial Data Quality, Shi W, Fisher P, Goodchild MF (eds). CRC
                                                                    Press: Boca Raton, Florida, 144–164.

<a id="p016-b004"></a>

<!-- p016-b004 -->
Edwards LD, Nelson ES. 2001. Visualizing data certainty: a case study
                                                                    using graduated circle maps. Cartogr. Perspect. 38: 19–36.

<a id="p016-b005"></a>

<!-- p016-b005 -->
Eyton JR. 1984. Complementary-color, two-variable maps. Ann.
                                                                    Assoc. Am. Geogr. 74(3): 477–490, doi: 10.1111/j.1467-8306.1984.
                                                                    tb01469.x.

<a id="p016-b006"></a>

<!-- p016-b006 -->
Fabrikant SI, Hespanha SR, Hegarty M. 2010. Cognitively inspired and
                                                                    perceptually salient graphic displays for efficient spatial inference
                                                                    making. Ann. Assoc. Am. Geogr. 100(1): 13–29.

<a id="p016-b007"></a>

<!-- p016-b007 -->
Gardner W, Mulvey EP, Shaw EC. 1995. Regression analyses of
                                                                    counts and rates: Poisson, overdispersed Poisson, and negative bino-
                                                                    mial models. Psychol. Bull. 118(3): 392–404, doi: 10.1037/0033-
                                                                    2909.118.3.392.

<a id="p016-b008"></a>

<!-- p016-b008 -->
Gosling SN, Dunn R, Carrol F, Christidis N, Fullwood J, de Gusmao D,
                                                                    Golding N, Good L, Hall T, Kendon L. 2011. Climate: observations,

<a id="p016-b009"></a>

<!-- p016-b009 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
GUIDANCE FOR MAPPING UNCERTAINTY OF GLOBAL TEMPERATURE CHANGE                                1159

<a id="p017-b002"></a>

<!-- p017-b002 -->
projections and impacts. UK Met Office. Nottingham ePrints: Notting-         IPCC fifth assessment report on consistent treatment of uncertainties.
  ham, UK.                                                                     Intergovernmental Panel on Climate Change (IPCC). IPCC: Geneva,
Grigoryan G, Rheingans P. 2004. Point-based probabilistic surfaces to          Switzerland.
  show surface uncertainty. IEEE Trans. Vis. Comput. Graph. 10(5):           McKendry JE, Machlis GE. 2009. Cartographic design and the quality
  564–573, doi: 10.1109/TVCG.2004.30.                                          of climate change maps. Clim. Change 95(1): 219–230.
Harrower M. 2003. Representing uncertainty: does it help people make         Melillo JM, Richmond TC, Yohe GW eds. 2014. Climate Change
  better decisions. In UCGIS Workshop: Geospatial Visualization and            Impacts in the United States: The Third National Climate Assessment.
  Knowledge Discovery Workshop. University Consortium for Geo-                 U.S. Global Change Research Program: Washington, DC.
  graphic Information Science: Ithaca, NY, 1–7.                              Morrison JL. 1984. Applied cartographic communication: map symbol-
Hawkins E, Sutton R. 2009. The potential to narrow uncertainty                 ization for atlases. Cartographica 21(1): 44–84, doi: 10.3138/X43X-
  in regional climate predictions. Bull. Am. Meteorol. Soc. 90(8):             4479-4G34-J674.
  1095 – 1107.                                                               Nelson ES. 1999. Using selective attention theory to design bivariate
Huber S, Sieber R, Ruegsegger M, Hurni L. 2007. Multivariate mapping           point symbols. Cartogr. Perspect. 32: 6–28.
  in high quality atlases. In Proceedings of the 23th International Car-     Nelson ES. 2000a. Designing effective bivariate symbols: the influence
  tographic Conference (ICC). International Cartographic Association:          of perceptual grouping processes. Cartogr. Geogr. Inf. Sci. 27(4):
  Moscow, 1–10.                                                                261–278, doi: 10.1559/152304000783547786.
IPCC. 2013. Climate Change 2013: The Physical Science Basis. Con-            Nelson ES. 2000b. The impact of bivariate symbol design on task
  tribution of Working Group I to the Fifth Assessment Report of the           performance in a map setting. Cartographica 37(4): 61–78.
  Intergovernmental Panel on Climate Change. Cambridge University            Newcombe NS, Frick A. 2010. Early education for spatial intelligence:
  Press: Cambridge, UK.                                                        why, what, and how. Mind Brain Educ 4(3): 102–111.
Kaye N, Hartley A, Hemming D. 2012. Mapping the climate: guid-               Olson JM. 1981. Spectrally encoded two-variable maps. Ann. Assoc. Am.
  ance on appropriate techniques to map climate variables and their            Geogr. 71(2): 259–276.
  uncertainty. Geosci. Model Dev. 4: 245–256, doi: 10.5194/gmd-              Ross J, Irani L, Silberman MS, Zaldivar A, Tomlinson B. 2010. Who
  5-245-2012.                                                                  are the crowdworkers? Shifting demographics in mechanical turk. In
Leitner M, Buttenfield BP. 2000. Guidelines for the display of attribute       CHI ’10 Extended Abstracts on Human Factors in Computing Systems.
  certainty. Cartogr. Geogr. Inf. Sci. 27(1): 3–14, doi: 10.1559/15230         ACM: New York, NY, 2863–2872. doi: 10.1145/1753846.1753873.
  4000783548037.                                                             Slocum TA, McMaster RB, Kessler FC, Howard HH. 2009. Thematic
MacEachren AM. 1992. Visualizing uncertain information. Cartogr.               Cartography and Geovisualization. Pearson Prentice Hall: Upper
  Perspect. 13(13): 10–19.                                                     Saddle River, NJ.
MacEachren AM. 1994. Some Truth with Maps: A Primer on Symboliza-            Stuart A. 1977. Spearman-like computation of Kendall’s tau. Br. J.
  tion and Design. Association of American Geographers: Washington,            Math. Stat. Psychol. 30(1): 104–112, doi: 10.1111/j.2044-8317.1977.
  DC.                                                                          tb00729.x.
MacEachren AM. 2004. How Maps Work: Representation, Visualization,           Van Oldenborgh GJ. 2014. KNMI Climate Explorer. http://climexp.
  and Design. The Guilford Press: New York City, New York.                     knmi.nl/ (accessed 5 May 2014).
MacEachren AM, Brewer CA, Pickle LW. 1998. Visualizing georefer-             Viard T, Caumon G, Lévy B. 2011. Adjacent versus coincident repre-
  enced data: representing reliability of health statistics. Environ. Plan.    sentations of geospatial uncertainty: which promote better decisions?
  A 30: 1547–1561.                                                             Comput. Geosci. 37(4): 511–520.
MacEachren AM, Robinson A, Hopper S, Gardner S, Murray R,                    Visschers VHM, Meertens RM, Passchier WWF, De Vries NNK.
  Gahegan M, Hetzler E. 2005. Visualizing geospatial information               2009. Probability information in risk communication: a review of the
  uncertainty: what we know and what we need to know. Cartogr. Geogr.          research literature. Risk Anal. 29(2): 267–287, doi: 10.1111/j.1539-
  Inf. Sci. 32(3): 139–160.                                                    6924.2008.01137.x.
Mastrandrea MD, Field CB, Stocker TF, Edenhofer O, Ebi KL, Frame             Wilkinson L. 2012. The grammar of graphics. In Handbook of Computa-
  DJ, Held H, Kriegler E, Mach KJ, Matschoss PR, Plattner GK,                  tional Statistics, Gentle JE, Härdle WK, Mori Y (eds). Springer: Berlin
  Yohe GW, Zwiers FW. 2010. Guidance note for lead authors of the              and Heidelberg, Germany, 375–414.

<a id="p017-b003"></a>

<!-- p017-b003 -->
© 2015 The Authors. International Journal of Climatology published by John Wiley & Sons Ltd  Int. J. Climatol. 36: 1143–1159 (2016)
on behalf of the Royal Meteorological Society.
