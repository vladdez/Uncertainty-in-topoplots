---
id: "haghshenas2007weaving"
title: "haghshenas2007weaving"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/haghshenas2007weaving.pdf"
source_sha256: "ea439b56a11cce39f6465283aae131b4b51119a698863ada8e8a0ec36d02cf68"
extraction_format: 1
---

# haghshenas2007weaving — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
1270  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007

<a id="p001-b002"></a>

<!-- p001-b002 -->
Weaving Versus Blending: a quantitative assessment of the

<a id="p001-b003"></a>

<!-- p001-b003 -->
information carrying capacities of two alternative methods for

<a id="p001-b004"></a>

<!-- p001-b004 -->
conveying multivariate data with color

<a id="p001-b005"></a>

<!-- p001-b005 -->
Haleh Hagh-Shenas, Sunghee Kim, Victoria Interrante, Member, IEEE and Christopher Healey, Member, IEEE

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract—In many applications, it is important to understand the individual values of, and relationships between, multiple related
          scalar variables deﬁned across a common domain. Several approaches have been proposed for representing data in these situations.
          In this paper we focus on strategies for the visualization of multivariate data that rely on color mixing. In particular, through a series
          of controlled observer experiments, we seek to establish a fundamental understanding of the information-carrying capacities of two
          alternative methods for encoding multivariate information using color: color blending and color weaving. We begin with a baseline
          experiment in which we assess participants’ abilities to accurately read numerical data encoded in six different basic color scales
          deﬁned in the L*a*b* color space. We then assess participants’ abilities to read combinations of 2, 3, 4 and 6 different data values
          represented in a common region of the domain, encoded using either color blending or color weaving. In color blending a single mixed
          color is formed via linear combination of the individual values in L*a*b* space, and in color weaving the original individual colors are
          displayed side-by-side in a high frequency texture that ﬁlls the region. A third experiment was conducted to clarify some of the trends
          regarding the color contrast and its effect on the magnitude of the error that was observed in the second experiment. The results
          indicate that when the component colors are represented side-by-side in a high frequency texture, most participants’ abilities to infer
          the values of individual components are signiﬁcantly improved, relative to when the colors are blended. Participants’ performance was
          signiﬁcantly better with color weaving particularly when more than 2 colors were used, and even when the individual colors subtended
          only 3 minutes of visual angle in the texture. However, the information-carrying capacity of the color weaving approach has its limits.
          We found that participants’ abilities to accurately interpret each of the individual components in a high frequency color texture typically
          falls off as the number of components increases from 4 to 6. We found no signiﬁcant advantages, in either color blending or color
          weaving, to using color scales based on component hues thatare more widely separated in the L*a*b* color space. Furthermore, we
          found some indications that extra difﬁculties may arise when opponent hues are employed.

<a id="p001-b007"></a>

<!-- p001-b007 -->
Index Terms—Color, perception, visualization, color weaving, color blending.

<a id="p001-b008"></a>

<!-- p001-b008 -->
1 INTRODUCTION

<a id="p001-b009"></a>

<!-- p001-b009 -->
Domains related to analysis and understanding of the turbulent ﬂow,            other integrated methods including the following articles [4], [9], [5],
meteorology, geology and astronomy are a few examples of applica-              [14], [8], [7], [3].

<a id="p001-b010"></a>

<!-- p001-b010 -->
tions in which the ﬁeld experts regularly look at and make decisions           The idea of ”small multiples” [12] presents an efﬁcient perception

<a id="p001-b011"></a>

<!-- p001-b011 -->
based on the relationship between several continuous or segmented task in which by decoding the design of one slice of data, observers

<a id="p001-b012"></a>

<!-- p001-b012 -->
variables. As a result, one of the primary struggles of Multivariate gain cognitive access to the rest of the data in other slices which are

<a id="p001-b013"></a>

<!-- p001-b013 -->
Visualization is managing the difﬁcult task of effectively layering the expressed in the same manner. The familiarity and consistency of a de-

<a id="p001-b014"></a>

<!-- p001-b014 -->
data. Unfortunately, the cumulative effect of the layers and their in- sign with this characteristic enables the observers to maintain a better

<a id="p001-b015"></a>

<!-- p001-b015 -->
teraction result in unwanted colors and patterns that might mislead an focus on the changes in the information.

<a id="p001-b016"></a>

<!-- p001-b016 -->
observer into perceiving correlations or interactions that do not exist        Other popular strategies for showing color coded data, include as-

<a id="p001-b017"></a>

<!-- p001-b017 -->
among the original layers of data. Presenting the user with too much sembling several semi-transparent layers on top of each other; show-

<a id="p001-b018"></a>

<!-- p001-b018 -->
information may clutter the display and overwhelm the observer. It ing all layers covering the same space sequentially in time by giving

<a id="p001-b019"></a>

<!-- p001-b019 -->
is thus imperative to keep the layers as distinct from each other as the user the ability of going back and forth through them and ﬁnally

<a id="p001-b020"></a>

<!-- p001-b020 -->
possible and if they are combined, it is done in a perceptually com- presenting various variables in separate maps.

<a id="p001-b021"></a>

<!-- p001-b021 -->
prehensible manner. Additionally, the layering of information must                This paper focuses on strategies for the visualization of multivari-
provide coherence and precision by remaining faithful to the proper            ate data that rely on color mixing. Particularly, we aim to provide
relationship among the layers of information such that different pieces        quantitative assessment of the relative effectiveness of two of these
of information can be visually compared to each other [12], [13].              representations: color blending and color weaving. In color blend-

<a id="p001-b022"></a>

<!-- p001-b022 -->
Various strategies have been proposed for representing multivariate ing, the most common approach in data representation using color, a

<a id="p001-b023"></a>

<!-- p001-b023 -->
datasets with color, textons, icons and other graphical objects. Exam- single composite color is used to convey the values of multiple color-

<a id="p001-b024"></a>

<!-- p001-b024 -->
ples of these methods are using various types of glyph for segmented encoded quantities. In color weaving, a form of which was recently

<a id="p001-b025"></a>

<!-- p001-b025 -->
data, combining color and texture for multivariate visualizations and developed for ﬂow illustration, the individual colors of multiple vari-

<a id="p001-b026"></a>

<!-- p001-b026 -->
ables are separately woven to form a ﬁne-grained texture pattern. Part

<a id="p001-b027"></a>

<!-- p001-b027 -->
of our future research is to compare the effectiveness of multiple maps

<a id="p001-b028"></a>

<!-- p001-b028 -->
• Haleh Hagh-Shenas is with Boston Scientiﬁc, E-mail: haleh@cs.umn.edu. each representing one of the variables in a multivariate ﬁeld, to a rep-

<a id="p001-b029"></a>

<!-- p001-b029 -->
• Sunghee Kim is with Gettysburg College, E-mail:skim@gettysburg.edu.          resentation which combines all variables side by side in one display

<a id="p001-b030"></a>

<!-- p001-b030 -->
• Victoria Interrante is with University of Minnesota,                         using different colors.

<a id="p001-b031"></a>

<!-- p001-b031 -->
E-mail:interran@cs.umn.edu.                                              The main motivation behind color weaving is to facilitate the task of

<a id="p001-b032"></a>

<!-- p001-b032 -->
• Christopher Healey is with North Carolina State University,                  ﬁnding unknown patterns among different variables involved in a mul-

<a id="p001-b033"></a>

<!-- p001-b033 -->
E-mail:healey@cs.ncsu.edu.                                               tivariate dataset. The user studies are designed to provide observers

<a id="p001-b034"></a>

<!-- p001-b034 -->
Manuscript received 31 March 2007; accepted 1 August 2007; posted online       with an estimate of the error observers may expect when utilizing this
27 October 2007. Published 14 September 2007.                                  representation.
For information on obtaining reprints of this article, please send e-mail to:
tvcg@computer.org.                                                                In Section 1.1 we present some of the previous studies that are the
                                                                               most related to ours including those in the ﬁeld of cartography which

<a id="p001-b035"></a>

<!-- p001-b035 -->
has devoted a considerable amount of effort to investigating the de-

<a id="p001-b036"></a>

<!-- p001-b036 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="p001-b037"></a>

<!-- p001-b037 -->
1077-2626/07/$25.00 © 2007 IEEE Published by the IEEE Computer Society

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                              1271

<a id="p002-b002"></a>

<!-- p002-b002 -->
Fig. 1. Three slices of the L*a*b* color space used to construct the color ramps. From left to right: at L=62, L= 79.5, L=97

<a id="p002-b003"></a>

<!-- p002-b003 -->
velopment and evaluation of two dimensional media for representing gions. Results suggest that three variable color dot maps are at least as

<a id="p002-b004"></a>

<!-- p002-b004 -->
segmented and continuous data.                                             effective as several single black and white dot maps in portraying the

<a id="p002-b005"></a>

<!-- p002-b005 -->
We begin with a baseline experiment, in which we assess partici- regions.

<a id="p002-b006"></a>

<!-- p002-b006 -->
pants’ abilities to accurately read numerical data encoded in six dif-        Urness et. al. [14] introduced the concept of color weaving in the
ferent basic color scales deﬁned in the L*a*b* color space. We then        context of ﬂow visualization. They presented a method for simulta-
assess participants’ abilities to read combinations of 2, 3, 4 and 6 dif-  neously representing multiple co-located colors through coloring the
ferent data values represented in a common region of the domain, en-       strokes of LIC textures; these textures were then used to illustrate the
coded using either color blending or color weaving.                        relevant ﬂow data. The perceptual effectiveness of this method is still

<a id="p002-b007"></a>

<!-- p002-b007 -->
Although our present experiments employ census data, in which unstudied.

<a id="p002-b008"></a>

<!-- p002-b008 -->
a single value of a particular variable applies to a moderately sized         When people view color images, they think in terms of perceptual
region of the domain, our ultimate objective is to facilitate the effec-   dimensions such as saturation or darkness. Thus, a successful color
tive representation of multiple co-located continuous distributions, in    design can utilize these perceptual dimensions and map them to the
which each variable typically assumes a slightly different value at ev-    logical structures of the data to allow its organization to be readily
ery point across the domain; our use of high frequency textures in the     perceived [1]. In [1] Brewer describes a set of guidelines for using
present study is intended to lay the foundation for these subsequent       color for visualization in the ﬁeld of cartography and presents an efﬁ-
investigations.                                                            cient method for visualizing two overlapping variables in maps. These

<a id="p002-b009"></a>

<!-- p002-b009 -->
2 PREVIOUS WORK                                                            guidelines can be applied to choropleth thematic maps, ﬁlled isoline
                                                                           maps, and qualitative areal-extent maps. Depending on the nature of

<a id="p002-b010"></a>

<!-- p002-b010 -->
Shelton and Glimartin [6], investigated how quickly and accurately         the data she suggests four color schemes: binary, qualitative, sequen-
map readers viewing choropleth maps on monitors were able to iden-         tial, and diverging. For example Categorical differences can be shown
tify to which class an areal unit on the map belonged to. They pro-        by a diverging color scheme that emphasizes the meaningful midpoint
vided cartographers with empirical guidelines regarding the level of       in the data. However, this method can only be effectively used if the
map reading accuracy that might be expected for choropleth maps.           number of data bins is very small.
The maps in question had between 4 and 8 classes and were produced
in shades of gray, green or magenta. As expected, increasing the num-         Some researchers including Byron [2] utilized a triaxial-graph
ber of classes on the map led to a decrease in the accuracy rate and       method for the visual portrayal of soil texture in maps and geographic
an increase in the reaction times of participants. Hue also affected the   information systems. He displayed the trivariate nature of soil texture
accuracy rates and the reaction times.                                     by generating a color legend in shape of a triangular graph known as
                                                                           the soil textural triangle. The three sides of this equilateral triangle
   In an extensive study [10], Mersey investigated the effectiveness of    characterized the composition of the soil in terms of its percentage of
color in symbolizing information on thematic maps. A large number of       sand, silt, or clay. Soil texture was thus spectrally encoded by assign-
subjects evaluated the effectiveness of various graded color schemes.      ing one of the additive primaries (red, green, blue) to each axis of the
These test maps employed six distinct color schemes and four different     triangle. The relative intensity of each color varied with the amounts
number of data categories. Subjects were asked to perform ten tasks,       of sand, silt, or clay. The color value for a speciﬁc location was found
which attempted to duplicate realistic map use tasks dealing with both     by adding the amount of the three primaries.
speciﬁc and general map information. Some tasks were performed
by conferring to the map directly where others were completed from            Although a few effective methods exist for color based representa-
memory. The research emphasized a number of complex interactions           tion of two and three variables with binned data, in case of continuous
among several variables: the choice of color scheme, the number of         data the common method is to blend the colors. The effectiveness of
data classes presented on the map and the nature of the task to be         blending the colors in conveying the correct information is not thor-
                                                                           oughly investigated.

<a id="p002-b011"></a>

<!-- p002-b011 -->
performed with maps.                                                       We hypothesized that despite the complications that were likely to

<a id="p002-b012"></a>

<!-- p002-b012 -->
In one of the earliest studies in cartographic multivariate visual- arise when showing the colors side by side, this method had undeni-

<a id="p002-b013"></a>

<!-- p002-b013 -->
ization, Rogers and Groop [11] developed a multi pattern sparse col- able advantage over blending if the colors were chosen to be percep-

<a id="p002-b014"></a>

<!-- p002-b014 -->
ored dot map to portray multiple distributions in the same map. A tually as distant from each other as possible. This paper commences

<a id="p002-b015"></a>

<!-- p002-b015 -->
user study was conducted to compare the relative effectiveness of the the investigation of capabilities of information carrying ability of color

<a id="p002-b016"></a>

<!-- p002-b016 -->
multi pattern dot map to single distribution dot maps by asking partic- weaving. That is done by asking basic map reading questions involv-

<a id="p002-b017"></a>

<!-- p002-b017 -->
ipants to do various map reading tasks. Analysis of the participants’ ing variables that have a unique value over a segmented two dimen-

<a id="p002-b018"></a>

<!-- p002-b018 -->
responses was based on the consistency with which region boundaries sional domain. This method with a minor change has the potential of

<a id="p002-b019"></a>

<!-- p002-b019 -->
within a map were found and the internal accuracy of identiﬁed re- being extended to continuous data. The effectiveness of this method

<a id="p002-b020"></a>

<!-- p002-b020 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
1272                                                                     HAGH-SHENAS ET AL: WEAVING VERSUS BLENDING…

<a id="p003-b002"></a>

<!-- p003-b002 -->
for representing continuous datasets is being investigated by the au-
thors.

<a id="p003-b003"></a>

<!-- p003-b003 -->
In each of the following three experiments presented in this paper,
participants were asked a direct acquisition map reading task and the
accuracy of the answers under each condition was statistically ana-
lyzed and compared to each other. Speciﬁcally these three experiments
were designed to give visualization researchers a quantitative measure
of the accuracy they can expect in representing their data using color
with color weaving or color blending.

<a id="p003-b004"></a>

<!-- p003-b004 -->
3 EXPERIMENT 1

<a id="p003-b005"></a>

<!-- p003-b005 -->
Experiment 1 was designed to assess participants’ baseline ability to
accurately read numerical data encoded via the intensity of a single
displayed color. Speciﬁcally the focus of this experiment was to re-
veal any differences in the ability of the observers in performing map
reading tasks with any of the chosen colors. The experiment was also
used to provide a comparing baseline for the map reading error for
experiment one. We observed that essentially the differences among
the capability of each colors in delivering the data were negligible. In
addition, the difference in the map reading error in different states was
not statistically signiﬁcant.

<a id="p003-b006"></a>

<!-- p003-b006 -->
3.1 Choosing the Colors

<a id="p003-b007"></a>

<!-- p003-b007 -->
Fig. 3. Experiment 1, example of a display; State in question: North
                                                                                                   Dakota; Variable: the percentages of population below poverty level

<a id="p003-b008"></a>

<!-- p003-b008 -->
from a single color ramp, representing the value of a particular data
                                                                         attribute for that state. The actual data values were obtained from the
                                                                         2000 census data, but the particular assignment of data values to states
                                                                         was randomized in experiments 1 and 2 to prevent people from using
                                                                         domain knowledge about the midwestern US. The six data distribu-
                                                                         tions were: median household income, percentage of the population
                                                                         with a high school degree, percentage of the population with a college
                                                                         degree, percentage of the population living below the poverty line, me-
                                                                         dian cost of a single family dwelling, and home ownership rate. Each
                                                                         color ramp was tied to one speciﬁc variable throughout experiment 1
                                                                         and experiment 2. The map size was chosen to be equal to the map size
                                                                         in experiment 2 which was the maximum possible map size viewable
                                                                         on the 19 inch monitors used for the study, when showing the legends
                                                                         for all the six variables. The background color was chosen to be a neu-
                                                                         tral gray with the L value halfway between the largest and smallest L
                                                                         values in our color ramps(L=79).

<a id="p003-b009"></a>

<!-- p003-b009 -->
Fig. 2. Color Ramps for all the experiments

<a id="p003-b010"></a>

<!-- p003-b010 -->
Table 1.

<a id="p003-b011"></a>

<!-- p003-b011 -->
We deﬁned the base colors by choosing six evenly spaced points                       Display Speciﬁcation
around a circle of constant saturation in a plane of constant luminance
in a region of the L*a*b* color space that ﬁt within our monitor gamut.  Distance to monitor                     95.2 cm or 37.5 in
Two circles were chosen at L=62 and L=97. Figure 1 shows the max-        Monitor resolution                              1280x1024
imum, minimum and the mid point slices in the portion of the color       Width and Height of the maps
space we chose. From L=62 to L=97, we created six different per-         Width and Height of the screen  17.8x12.2 cm or 7x4.8 in
ceptually linear single-hued color ramps, by continuously increasing                                      38x30.2 cm or 15x12 in
the luminance and saturation values of each of the six different base
colors. In order to test the observers ability to read the minimum and      A total number of 216 displays were shown to each of the observers.
maximum values accurately, we extended our color ramp on both sides      For each variable a map reading question was asked for each of the
such that the ﬁnal color ramps included a continuous range of colors     states present in the maps. This amounted to 72 (12x6) displays, each
between the minimum and maximum values in addition to the right          of which was repeated 3 times to ensure the accuracy of the results
and left extensions which consisted of colors which didn’t exist in the  (72*3). These displays were shown randomly to each of the partici-
maps. Color ramps are presented in Figure 2. The maximum value           pants.
for each variable was tied to a color at L=62 and the minimum value
was mapped to the corresponding color at L=97.                              A chin rest was employed to ﬁx the distance between the partic-
                                                                         ipant’s eyes to the monitor at the appropriate level. The display’s
3.2 Method                                                               speciﬁcations can be viewed in Table 1.

<a id="p003-b012"></a>

<!-- p003-b012 -->
Apparatus                                                                Procedure

<a id="p003-b013"></a>

<!-- p003-b013 -->
The stimuli consisted of six maps of the twelve midwestern United Participants color vision ability was assessed using a collection of

<a id="p003-b014"></a>

<!-- p003-b014 -->
States, in which each state was ﬁlled with a different constant color Ishihara plates.

<a id="p003-b015"></a>

<!-- p003-b015 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007  1273

<a id="p004-b002"></a>

<!-- p004-b002 -->
A question appeared on each display asking the observers to evalu-      Fig. 5. Experiment 1: Average over the median relative error in the map
ate the color in a particular state by clicking on and dragging the small  reading task for nine participants. Each bar corresponds to one of the
slider -a black triangle-.                                                 participants

<a id="p004-b003"></a>

<!-- p004-b003 -->
On each trial in this experiment, the participants task was to
identify the value of a particular data attribute for a particular state
by: reading the color from the map, setting a slider to the matching
color on the provided color scale, and then clicking on the state to
indicate that their selection is ﬁnal. Figure 3 shows a screen shot from
one trial. All participants were provided with a printed outline map
showing the correspondence of names to states. All trials on which
the state was mis-identiﬁed were discarded. Clicking on the state was
added as an extra assurance that the observer was in fact looking at
the correct state when performing the task. We did not enforce any
breaks during any of the experiments mentioned in this paper. It was
merely suggested that the participants take short breaks looking away
from the monitor if they felt too tired.

<a id="p004-b004"></a>

<!-- p004-b004 -->
Participants
There were a total of 9 participants (three females, six males
aged 18-38) for this experiment. The participants were graduate,
undergraduates and academic staff from University of Minnesota,
Gettysburg College and North Carolina State University. Participants
were compensated 5 dollars per half an hour for completing the
experiment and they took on average an hour and a half to complete
the study.

<a id="p004-b005"></a>

<!-- p004-b005 -->
3.3 Result

<a id="p004-b006"></a>

<!-- p004-b006 -->
periment 2. The ANOVA analysis showed that the difference among
                                                                           different colors and among different states were negligible. Figure 5
                                                                           shows the average over the median relative error in the map reading
                                                                           task for each of the nine participants.

<a id="p004-b007"></a>

<!-- p004-b007 -->
4 EXPERIMENT 2

<a id="p004-b008"></a>

<!-- p004-b008 -->
The goal of this experiment was to quantify the differences among the
                                                                           three conditions for visualizing multivariate data when variables are
                                                                           overlapping in a region: blending the colors representing each over-
                                                                           lapping variable, representing the overlapping variables by letting the
                                                                           colors coexist in that area with a small texton high frequency pattern
                                                                           and again with a larger texton high frequency pattern.

<a id="p004-b009"></a>

<!-- p004-b009 -->
4.1 Method

<a id="p004-b010"></a>

<!-- p004-b010 -->
Apparatus

<a id="p004-b011"></a>

<!-- p004-b011 -->
The stimuli in experiment 2 consisted of a series of maps of the twelve

<a id="p004-b012"></a>

<!-- p004-b012 -->
midwestern United States in which the values of either two, three, four

<a id="p004-b013"></a>

<!-- p004-b013 -->
or six different data distributions were simultaneously represented via

<a id="p004-b014"></a>

<!-- p004-b014 -->
either color-blending, in which the separate color layers were made

<a id="p004-b015"></a>

<!-- p004-b015 -->
semi-transparent and then overlaid to form a single composite repre-

<a id="p004-b016"></a>

<!-- p004-b016 -->
sentation, or color-weaving, in which the separate color layers were

<a id="p004-b017"></a>

<!-- p004-b017 -->
Fig. 4. Scatter plot of actual vs. average user answers in Experiment 1    individually sampled at independent pixels deﬁned by a random noise
                                                                           function and then stitched together to form a ﬁnely patchworked, uni-

<a id="p004-b018"></a>

<!-- p004-b018 -->
ﬁed representation. In case of the blended images, the ﬁnal color was

<a id="p004-b019"></a>

<!-- p004-b019 -->
equivalent to averaging the L*a*b* values of the individual overlap-

<a id="p004-b020"></a>

<!-- p004-b020 -->
Participants were uniformly able to perform the task in experiment ping colors. We tested noise patterns of two different spatial frequen-

<a id="p004-b021"></a>

<!-- p004-b021 -->
1 with fairly good accuracy. We calculated the relative error per dis- cies: small noise, in which each pixel subtended 3 minutes of visual

<a id="p004-b022"></a>

<!-- p004-b022 -->
play by dividing the pixel difference between the actual value and se- angle, and large noise, in which each pixel subtended 6 minutes of vi-

<a id="p004-b023"></a>

<!-- p004-b023 -->
lected value of the position of the black triangle over the maximum sual angle, and participants viewed all images from a ﬁxed distance

<a id="p004-b024"></a>

<!-- p004-b024 -->
possible error (the size of a color ramp in pixel). The average relative enforced by a chin rest. Screen shots of the sample stimuli are shown

<a id="p004-b025"></a>

<!-- p004-b025 -->
error, computed over all participants and all colors, was 6.02%, with a in Figure 6.

<a id="p004-b026"></a>

<!-- p004-b026 -->
standard error of 0.57%. Figure 4 shows a scatter plot of the average      This experiment included a total number of 153 displays. The maps

<a id="p004-b027"></a>

<!-- p004-b027 -->
errors for the displays, computed over the nine participants. The error were the same size as in experiment 1. However this time, 2 or more

<a id="p004-b028"></a>

<!-- p004-b028 -->
bars show the extents of the 95% conﬁdence intervals, and each point variables were overlapping across all the states. All 2 ways (15 dis-

<a id="p004-b029"></a>

<!-- p004-b029 -->
is color-coded according to the base color of the color scale used for plays), 3 ways (20 displays), 4 ways (15 displays) and 6 way(1 display)

<a id="p004-b030"></a>

<!-- p004-b030 -->
that trial. A single number giving the average of the median relative combination of the 6 variables were considered (51 trials). Three con-

<a id="p004-b031"></a>

<!-- p004-b031 -->
error per observer, was added into the overall chart of results from ex- ditions for combining the colors were investigated. Under the ﬁrst

<a id="p004-b032"></a>

<!-- p004-b032 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
1274                                                                             HAGH-SHENAS ET AL: WEAVING VERSUS BLENDING…

<a id="p005-b002"></a>

<!-- p005-b002 -->
pattern and ﬁnally for the third condition the colors coexisted by cov-
                                                                           ering different levels of a 4 pixel size noise pattern. The patterns were
                                                                           made by ﬁlling the area of the map by a noise pattern of the appropriate
                                                                           size and posterizing the pattern into 2, 3, 4 and 6 different levels while
                                                                           equalizing the image histogram to get approximately the same num-
                                                                           ber of pixels for each of the gray level values. This procedure ensured
                                                                           that there were approximately the equal number of pixels belonging to
                                                                           each of the coexisting colors(variables) in the states.

<a id="p005-b003"></a>

<!-- p005-b003 -->
In order to remove the effect of any learning, for each of cases of the
                                                                           2 variables, 3 variables, 4 variables and 6 variables we chose a random
                                                                           swapping of the values belonging to each state while at the same time
                                                                           ensuring that for each of the overlapping conditions, the same maps
                                                                           were used in making the blend, small size noise and big size noise
                                                                           versions.

<a id="p005-b004"></a>

<!-- p005-b004 -->
In order to present a set of cognitively organized tasks to the
                                                                           observers, each observer was shown a random order of the following
                                                                           sets: all the blended images, all the small noise images and all the
                                                                           large size noise images. Within each of the blended, small noise and
                                                                           big noise groups, they randomly saw all the 2 variables, 3 variables, 4
                                                                           and 6 variables respectively.

<a id="p005-b005"></a>

<!-- p005-b005 -->
Procedure
                                                                           Due to the large number of displays we were not able to test all
                                                                           the states nor were we able to include repeated measures. The
                                                                           instruction guided the participants to only look at the state of Iowa
                                                                           and make their color evaluations by adjusting up to six sliders each of
                                                                           which corresponding to one of the overlapping or coexisting variables.

<a id="p005-b006"></a>

<!-- p005-b006 -->
Participants
                                                                           Eighteen people (four females fourteen males, aged 21-38) partici-
                                                                           pated in this experiment. Six of the participants were from university
                                                                           of Minnesota, six were recruited from Gettysburg College and six
                                                                           from NCSU.

<a id="p005-b007"></a>

<!-- p005-b007 -->
4.2 Data Analysis and General Results

<a id="p005-b008"></a>

<!-- p005-b008 -->
As shown in Figure 7 the results from Experiment 2 indicate that the

<a id="p005-b009"></a>

<!-- p005-b009 -->
error rates were signiﬁcantly lower when the original color informa-

<a id="p005-b010"></a>

<!-- p005-b010 -->
tion was available via the high frequency texture than when the colors

<a id="p005-b011"></a>

<!-- p005-b011 -->
were blended. In the case of the blended representation, error rates

<a id="p005-b012"></a>

<!-- p005-b012 -->
steadily rose as the number of components increased (a trend that we

<a id="p005-b013"></a>

<!-- p005-b013 -->
found statistically signiﬁcant in an ANOVA analysis). We observed

<a id="p005-b014"></a>

<!-- p005-b014 -->
weak evidence of a similar effect in the case of the woven textures, but

<a id="p005-b015"></a>

<!-- p005-b015 -->
it was not statistically signiﬁcant.

<a id="p005-b016"></a>

<!-- p005-b016 -->
An ANOVA analysis with a standard 95% conﬁdence interval com-

<a id="p005-b017"></a>

<!-- p005-b017 -->
pared two conditions: the type of color mixing (blending, small noise

<a id="p005-b018"></a>

<!-- p005-b018 -->
textures, large noise textures) and the number of variables in the map

<a id="p005-b019"></a>

<!-- p005-b019 -->
(2, 3, 4, or 6). Median accuracy for the target colors was used as a per-

<a id="p005-b020"></a>

<!-- p005-b020 -->
formance metric (see Section 3.3 describing Experiment 1’s results for

<a id="p005-b021"></a>

<!-- p005-b021 -->
a full explanation of how color accuracy was calculated). The ANOVA

<a id="p005-b022"></a>

<!-- p005-b022 -->
analysis showed that both the type of color mixing and the number
                                                                           of variables had a signiﬁcant main effect (mixing type: F = 16.68
                                                                           and p = 0.0035; number of variables: F = 52.51 and p < 0.001).

<a id="p005-b023"></a>

<!-- p005-b023 -->
Within mixing types, Tukey’s HSD analysis found that at the 95%

<a id="p005-b024"></a>

<!-- p005-b024 -->
level, blending was signiﬁcantly different from, and worse than, weav-

<a id="p005-b025"></a>

<!-- p005-b025 -->
ing.

<a id="p005-b026"></a>

<!-- p005-b026 -->
When looking at blended colors, the parwise comparison showed

<a id="p005-b027"></a>

<!-- p005-b027 -->
that 3 or 4 variables were signiﬁcantly less accurate than 2 variables,

<a id="p005-b028"></a>

<!-- p005-b028 -->
and 6 variables was signiﬁcantly less accurate than 3 or 4 variables.

<a id="p005-b029"></a>

<!-- p005-b029 -->
For both the small and the large noise textures, 6 variables was signif-

<a id="p005-b030"></a>

<!-- p005-b030 -->
Fig. 6. Experiment 2 stimuli, 6 variables. From top to bottom: Blending    icantly less accurate than 2, 3, or 4 variables.
6 colors, 2-pixel size noise, visual angle 3 minutes; 4-pixel size noise,     However the performance with 2,3 and 4 were not signiﬁcantly dif-
visual angle 6 minutes.
                                                                           ferent for either of the noise sizes. Subdividing results by number of
                                                                           variables (2, 3, 4, and 6), blending was signiﬁcantly less accurate than

<a id="p005-b031"></a>

<!-- p005-b031 -->
noise textures in all four cases, while there were no signiﬁcant differ-

<a id="p005-b032"></a>

<!-- p005-b032 -->
ences in accuracy between the small and large noise textures in any of

<a id="p005-b033"></a>

<!-- p005-b033 -->
condition, the 51 displays were made by blending the overlapping the four cases.

<a id="p005-b034"></a>

<!-- p005-b034 -->
variables in each state. The second condition included 51 displays         Interestingly, despite the conviction of the participants that the col-

<a id="p005-b035"></a>

<!-- p005-b035 -->
in which colors coexisted in an area by following a 2 pixel size noise ors could not be differentiated from each other in the case of blending

<a id="p005-b036"></a>

<!-- p005-b036 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                          1275

<a id="p006-b002"></a>

<!-- p006-b002 -->
more than 2 variables, all the participants were still able to perform     combinations were then matched with three lightness pairs: 1) one
the task with an accuracy rate of 70% or better. It is possible for dif-   color at L=72 and the other at L=76 (nearly equal); 2) one color at
ferent sets of colors to produce the same rendered result in case of the   L=68 and the other at L=80 (moderately close); and 3) one color at
blended images. This may be an important source of the error that          L=64 and the other at L=84 (more widely separated). This resulted
blended colors produce. Further experiments are needed to measure          in 45 displays representing the 45 different color-luminance pairs.
how much of the error is due to the ambiguity described above, and         Displaying the colors using either blending or noise textures produced
how much is due to the fact that blended colors are not as capable as      a total of 90 displays. Finally, we mirrored the L-values in each
weaved colors in conveying the individual color values.                    color-luminance pair (e.g. L=68 for the ﬁrst color and L=80 for the
                                                                           second, versus L=80 for the ﬁrst color and L=68 for the second). This
   It is well known that different surroundings can change the appear-     represents the ﬁnal set of 180 different displays presented during the
ance of a color. A perceptual process, called assimilation causes small    experiment. Three examples of the displays can be seen in Figure 8.
color areas to appear more similar to their surroundings. The process
of simultaneous contrast enhances the differences among colors be-
tween a larger patch of color and its surrounding color. These percep-
tual interaction between colors can change the perception of individual
colors by shifting the hue and thus making the map reading task difﬁ-
cult. Unfortunately there is no effective method to address these issues
and the designers are advised to note the presence of these problems.

<a id="p006-b003"></a>

<!-- p006-b003 -->
Fig. 7. Experiment 2, Average of Median Relative Error

<a id="p006-b004"></a>

<!-- p006-b004 -->
5 EXPERIMENT 3

<a id="p006-b005"></a>

<!-- p006-b005 -->
The color values used in Experiment 2 were deﬁned according to real
census data values. This means that the distribution of measurements,
although highly representative of what would be encountered in a typ-
ical visualization, was not necessarily uniform in its distributions, and
therefore may not be sufﬁcient to answer accurately questions we en-
countered about viewers’ ability (or inability) to accurately decompose
a composite color into its constituent components.

<a id="p006-b006"></a>

<!-- p006-b006 -->
To address this, we conducted a ﬁnal experiment designed to ex-
plore the effects of two conditions, hue separation and luminance dif-
ference, on the error rates in viewers’ judgments of the values of in-
dividual components in a 2-variable display. Speciﬁcally, we studied
two questions: 1) will error rates be larger, smaller, or the same for
reading color combinations where the hues are separated by 60, 120,
or 180-degrees in L*a*b* space? and 2) will error rates be larger,
smaller, or the same for reading color combinations where the lumi-
nance values of the individual components is nearly equal, moderately
close, or more widely separated?

<a id="p006-b007"></a>

<!-- p006-b007 -->
5.1 Method

<a id="p006-b008"></a>

<!-- p006-b008 -->
Apparatus

<a id="p006-b009"></a>

<!-- p006-b009 -->
A total of 180 displays were constructed by combining (via noise or Fig. 8. Bivariate representations where (from top to bottom) two hues

<a id="p006-b010"></a>

<!-- p006-b010 -->
blending) all possible combinations of two colors chosen from the six are 60 degrees apart, 120 degrees apart and 180 degrees apart in the

<a id="p006-b011"></a>

<!-- p006-b011 -->
colors used in the previous experiments. Each of these  6  = 15 hue        L*a*b* color space. The lightness gap was 12.
                                                        2

<a id="p006-b012"></a>

<!-- p006-b012 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
1276                                                                    HAGH-SHENAS ET AL: WEAVING VERSUS BLENDING…

<a id="p007-b002"></a>

<!-- p007-b002 -->
Procedure                                                               type (F = 26.12, p = 0.036) and luminance difference (F = 30.22,
The task in Experiment 3 was identical to the task in Experiment 2.     p < 0.001). Luminance difference is referred to as ΔL∗ in Figure 9.
Participants were asked to read the variables present in the map in     Errors were higher when colors were combined by blending than when
the state of Iowa. In order to remove any possible inﬂuence from the    they were interwoven. Tukey’s HSD analysis found that at the 95%
surrounding colors, all other states were colored white.                level the performance was signiﬁcantly better when the luminance val-
                                                                        ues of the component colors were closer to each other, which is counter
Participants                                                            intuitive. Looking separately at individual subsets of the data, divided
Four graduate students (two males, two females, aged 30-34), who        by mixture type and hue difference, we found a signiﬁcant main ef-
had passed the Ishihara test participated in the experiment. It took    fect of luminance difference in all cases except where the hues were
the participants approximately an hour and a half to two hours to       directly complementary. Looking separately at the results involving
complete the study.                                                     Blended colors and those involving the interwoven texture, we did not
                                                                        ﬁnd hue difference to have a signiﬁcant effect on error rates in any
5.2 Data Analysis and General Results                                   subset of the data (Table 2).

<a id="p007-b003"></a>

<!-- p007-b003 -->
6 DISCUSSION

<a id="p007-b004"></a>

<!-- p007-b004 -->
The results of our three experiments indicate that color weaving is con-

<a id="p007-b005"></a>

<!-- p007-b005 -->
sistently more effective than color blending for conveying the values

<a id="p007-b006"></a>

<!-- p007-b006 -->
of individual data distributions in a multivariate visualization. Error

<a id="p007-b007"></a>

<!-- p007-b007 -->
rates remain low for woven combinations of 2, 3 and 4 different col-

<a id="p007-b008"></a>

<!-- p007-b008 -->
ors and only begin to rise to a statistically signiﬁcant extent when the

<a id="p007-b009"></a>

<!-- p007-b009 -->
number of component colors increases to six. The advantage of weav-

<a id="p007-b010"></a>

<!-- p007-b010 -->
ing over blending persists even when the area subtended by each patch

<a id="p007-b011"></a>

<!-- p007-b011 -->
of continuous color is very small.

<a id="p007-b012"></a>

<!-- p007-b012 -->
Although the problem of inferring the values of the component col-

<a id="p007-b013"></a>

<!-- p007-b013 -->
ors in a blended mixture is inherently ill-posed, observers are able to

<a id="p007-b014"></a>

<!-- p007-b014 -->
perform this task fairly accurately, within a moderately constrained do-

<a id="p007-b015"></a>

<!-- p007-b015 -->
main, when presented with pairs of component colors that have nearly

<a id="p007-b016"></a>

<!-- p007-b016 -->
equal luminance values, although errors rise as the luminance values

<a id="p007-b017"></a>

<!-- p007-b017 -->
of the component colors begin to differ.

<a id="p007-b018"></a>

<!-- p007-b018 -->
We found no signiﬁcant advantages, in either color blending or

<a id="p007-b019"></a>

<!-- p007-b019 -->
color weaving, to using color scales based on component hues that

<a id="p007-b020"></a>

<!-- p007-b020 -->
are more widely separated in L*a*b* color space. On the contrary, we

<a id="p007-b021"></a>

<!-- p007-b021 -->
found some indications that extra difﬁculties may arise when opponent

<a id="p007-b022"></a>

<!-- p007-b022 -->
hues are employed. The relative independence of the error from hue

<a id="p007-b023"></a>

<!-- p007-b023 -->
separation is probably rooted in the design of the color ramps. Ob-

<a id="p007-b024"></a>

<!-- p007-b024 -->
servers only need to make a reasonable estimate of the lightness value

<a id="p007-b025"></a>

<!-- p007-b025 -->
for each variable in question and hue is only used for distinguishing

<a id="p007-b026"></a>

<!-- p007-b026 -->
the variables from each other. Additionally, observers know that each

<a id="p007-b027"></a>

<!-- p007-b027 -->
variable in question has an individual 2D space in the common do-

<a id="p007-b028"></a>

<!-- p007-b028 -->
main. It is possible that these two facts are sufﬁcient for making a

<a id="p007-b029"></a>

<!-- p007-b029 -->
reasonable variable estimation regardless of how close or far the hues

<a id="p007-b030"></a>

<!-- p007-b030 -->
in questions are from each other.

<a id="p007-b031"></a>

<!-- p007-b031 -->
Fig. 9. The average of the median relative error for Experiment 3, the

<a id="p007-b032"></a>

<!-- p007-b032 -->
X-axis divides results by the three hue difference angles 60, 120, and  7 CONCLUSION AND FUTURE WORK
180◦, the Y -axis show the median relative error averaged over partic-  The ultimate goal of this research was to make a contribution to the

<a id="p007-b033"></a>

<!-- p007-b033 -->
ipants, and the three shaded bars in each group show the results for
each luminance difference ΔL∗ = 4, 12, and 20.

<a id="p007-b034"></a>

<!-- p007-b034 -->
ﬁeld of multivariate visualization by presenting a design for which

<a id="p007-b035"></a>

<!-- p007-b035 -->
the related perceptual issues are relatively well understood. In order

<a id="p007-b036"></a>

<!-- p007-b036 -->
to fully understand the advantages or disadvantages of this design we

<a id="p007-b037"></a>

<!-- p007-b037 -->
Table 2. ANOVA Results Experiment 3, looking at the subsets of the      plan to apply this or similar representations to other methods of color
data                                                                    based multivariate visualization.

<a id="p007-b038"></a>

<!-- p007-b038 -->
The success of our design like many other graphical displays relies

<a id="p007-b039"></a>

<!-- p007-b039 -->
Type                         p value   F value                    on the ability of people in perceiving colors. Considering that 8% to
                                                                        12% of male population and 1% of females have some form of color
      Blend: Hue difference        0.1351       3.441                   deﬁciency, these designs potentially miscommunicate the information
      Blend: Luminance difference  < 0.001      20.54                   to a large percentage of population. The magnitude of the debilitating
      Noise: Hue difference        0.9976   0.002359                    effect of the errors caused by this condition on the accuracy of the
      Noise: Luminance difference  < 0.001      10.01                   variable estimation must be investigated.

<a id="p007-b040"></a>

<!-- p007-b040 -->
An important venue for our ongoing study is applying similar meth-

<a id="p007-b041"></a>

<!-- p007-b041 -->
ods to continuous datasets and examining the ability of the observers in

<a id="p007-b042"></a>

<!-- p007-b042 -->
The 720 trials for the 4 participants were collapsed and averaged recognizing patterns and exploring relationships among different visu-

<a id="p007-b043"></a>

<!-- p007-b043 -->
over trials with the same mixture type, hue difference, and luminance alized variables. User studies rigorously investigating the effectiveness

<a id="p007-b044"></a>

<!-- p007-b044 -->
difference.                                                             of these data representations in delivering recall and recognition-based

<a id="p007-b045"></a>

<!-- p007-b045 -->
A 3-way ANOVA over the conditions mixture type, hue difference, map reading tasks have to be conducted. Another venue of our current

<a id="p007-b046"></a>

<!-- p007-b046 -->
and luminance difference with a standard 95% conﬁdence interval was study is applying the same idea of weaving color to other forms of

<a id="p007-b047"></a>

<!-- p007-b047 -->
then performed. We found signiﬁcant main effects of both mixture textures.

<a id="p007-b048"></a>

<!-- p007-b048 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007  1277

<a id="p008-b002"></a>

<!-- p008-b002 -->
ACKNOWLEDGEMENTS

<a id="p008-b003"></a>

<!-- p008-b003 -->
This research was supported by the National Science Foundation
through grants ACI-9875368 and CNS-0323471, and by the University
of Minnesota through the Digital Technology Center. We are grateful
to Dr Gary Meyer, Seth Barrier and Clement Shimizu for helping us in
selecting colors and verifying the validity of the representation using
their L*a*b* color space exploration tools. We are also very grate-
ful to all of the participants in our experiments for their dedicated and
conscientious efforts throughout a long and tedious task. Finally, we
thank the reviewers for their thoughtful and constructive comments
which helped us improve the quality of this paper.

<a id="p008-b004"></a>

<!-- p008-b004 -->
REFERENCES

<a id="p008-b005"></a>

<!-- p008-b005 -->
[1] C. Brewer. Visualization in Modern Cartography, chapter 7, pages 123–
      147. Pergamon Press Inc., 1994.

<a id="p008-b006"></a>

<!-- p008-b006 -->
[2] J. R. Byron. Spectral encoding of soil texture: a new visualization
      method. In GIS/LIS Proceedings, pages 125–132, 1994.

<a id="p008-b007"></a>

<!-- p008-b007 -->
[3] E. Chlan and P. Rheingans. Multivariate glyphs for multi-object clus-
      ters. In INFOVIS ’05: Proceedings of the Proceedings of the 2005 IEEE
      Symposium on Information Visualization, pages 19–27, 2005.

<a id="p008-b008"></a>

<!-- p008-b008 -->
[4] C. Forsell, S. Seipel, and M. Lind. Simple 3d glyphs for multivariate
      spatial data. In INFOVIS ’05: Proceedings of the Proceedings of the 2005
      IEEE Symposium on Information Visualization, pages 119– 124, 2005.

<a id="p008-b009"></a>

<!-- p008-b009 -->
[5] M. Gahegan, D. Guo, A. MacEachren, and B. Zhou. Multivariate analysis
      and geovisualization with an integrated geographic knowledge. Cartog-
      raphy and Geographic Information Science, 32:113–132, 2005.

<a id="p008-b010"></a>

<!-- p008-b010 -->
[6] P. Gilmartin and E. Shelton. Choropleth maps on high-resolution crts the
      effect of number of classes and hue on communication. Cartographica,
      26(2):40–52, 1989.

<a id="p008-b011"></a>

<!-- p008-b011 -->
[7] C. Healey and J. Enns. Large datasets at a glance: Combining textures
      and colors in scientiﬁc visualization. IEEE Transactions on Visualization
      and Computer Graphics, 5(2), April-June 1999.

<a id="p008-b012"></a>

<!-- p008-b012 -->
[8] V. Interrante. Harnessing rich natural textures for multivariate visualiza-
      tion. IEEE Computer Graphics and Applications, pages 6–11, 2000.

<a id="p008-b013"></a>

<!-- p008-b013 -->
[9] R. Kirby, M. Marmanis, and D. Laidlaw. Visualizing multivalued data
      from 2d incompressible ﬂows using concepts from painting. In VIS ’99:
      Proceedings of the conference on Visualization ’99, pages 333–340, 1999.

<a id="p008-b014"></a>

<!-- p008-b014 -->
[10] J. Mersey. Color and thematic map design: the role of colour scheme
      and map complexity in choropleth map communication. Cartographica,
      27:1–157, 1990.

<a id="p008-b015"></a>

<!-- p008-b015 -->
[11] J. E. Rogers and R. E. Groop. Regional portrayal with multi-pattern color
      dot maps. Cartographica, 18(4):51–64, 1981.

<a id="p008-b016"></a>

<!-- p008-b016 -->
[12] E. Tufte. Envisioning Information. Graphics Press, 1990.
[13] E. Tufte. Visual Explanations. Graphics Press, 2002.
[14] T. Urness, V. Interrante, I. M. E. Longmire, and B. Ganapathisubramani.

<a id="p008-b017"></a>

<!-- p008-b017 -->
Effectively visualizing multivalued ﬂow data using color and texture. In
      VIS ’03: Proceedings of the 14th IEEE Visualization 2003 (VIS’03),
      pages 151–121, 2003.

<a id="p008-b018"></a>

<!-- p008-b018 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 07,2026 at 15:10:03 UTC from IEEE Xplore. Restrictions apply.
