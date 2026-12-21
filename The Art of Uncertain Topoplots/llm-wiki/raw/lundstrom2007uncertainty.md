---
id: "lundstrom2007uncertainty"
title: "lundstrom2007uncertainty"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/lundstrom2007uncertainty.pdf"
source_sha256: "afaf8eea4f7c4a24f67b168c55d84bb9bf4dd3759ff09a0c30bea189b0501772"
extraction_format: 1
---

# lundstrom2007uncertainty — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
1648  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007

<a id="p001-b002"></a>

<!-- p001-b002 -->
Uncertainty Visualization in Medical Volume Rendering
                               Using Probabilistic Animation

<a id="p001-b003"></a>

<!-- p001-b003 -->
Claes Lundstro¨m, Student Member, IEEE, Patric Ljung, Member, IEEE, Anders Persson,
                                                and Anders Ynnerman, Member, IEEE

<a id="p001-b004"></a>

<!-- p001-b004 -->
Abstract— Direct Volume Rendering has proved to be an eﬀective visualization method for medical data sets and has reached
      wide-spread clinical use. The diagnostic exploration, in essence, corresponds to a tissue classiﬁcation task, which is often complex
      and time-consuming. Moreover, a major problem is the lack of information on the uncertainty of the classiﬁcation, which can
      have dramatic consequences for the diagnosis. In this paper this problem is addressed by proposing animation methods to convey
      uncertainty in the rendering. The foundation is a probabilistic Transfer Function model which allows for direct user interaction with
      the classiﬁcation. The rendering is animated by sampling the probability domain over time, which results in varying appearance for
      uncertain regions. A particularly promising application of this technique is a “sensitivity lens” applied to focus regions in the data
      set. The methods have been evaluated by radiologists in a study simulating the clinical task of stenosis assessment, in which the
      animation technique is shown to outperform traditional rendering in terms of assessment accuracy.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Index Terms—Uncertainty, probability, medical visualization, volume rendering, transfer function.

<a id="p001-b006"></a>

<!-- p001-b006 -->
✦

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 Introduction

<a id="p001-b008"></a>

<!-- p001-b008 -->
Modern visualization techniques have successfully been applied to di-             There is a great risk that the process becomes far from the ideal un-
agnostic medical imaging and Direct Volume Rendering (DVR) has in                 biased exploration of all possibilities, in particular for physicians with
recent years matured into a routinely used tool in the clinical work.             limited experience of DVR.

<a id="p001-b009"></a>

<!-- p001-b009 -->
Nevertheless, the diagnostic work still presents signiﬁcant challenges               In this paper uncertainty visualization methods are proposed that
where existing DVR approaches are insufﬁcient. Uncertainty visual-                aim to increase the accuracy and efﬁciency of DVR as a diagnostic
ization is one such challenge and it is the focus of this paper.                  tool. Uncertainty visualization often deals with pre-classiﬁed data sets,

<a id="p001-b010"></a>

<!-- p001-b010 -->
The simplest way of working with DVR is to use static, pre-deﬁned              i.e. the probability values exist before the visualization process starts.
Transfer Functions (TFs), referred to as presets. This is common in               As the clinical routines show, however, it is highly relevant to explore
actual clinical usage for CT data sets, since the sample range is con-            the uncertainty inherent in the TF classiﬁcation. From this perspec-
sidered to be calibrated (the Hounsﬁeld scale). Experienced radiolo-              tive, it is necessary to distinguish between the two roles of the TF: the
gists have learned, however, to always question the presets, even in the          tissue classiﬁcation and the rendering appearance control. An explic-
CT case. The reason is that individual variations between patients and            itly probabilistic TF model is presented in this work, which separates
diagnostic tasks often make pre-deﬁned TFs inadequate. One example                the two roles and provides a direct control of the classifying criteria.

<a id="p001-b011"></a>

<!-- p001-b011 -->
is the false stenosis in ﬁgure 1, where a patient underwent an unneces-              Based on the probabilistic TF formulation, a number of animation
sary surgical procedure due to a misleading preset TF. An example of              schemes to convey relevant uncertainty are deﬁned. Image regions
an even more serious situation is pre-operative assessment of Abdom-              corresponding to conﬁdent tissue classiﬁcations will be static, whereas
inal Aortic Aneurysms. If the vessel width is incorrectly determined              uncertain parts will change over time. For each sample, the probability
from the image, a stent of the wrong size may be put into the aorta               of a material is reﬂected by the number of frames in which it appears
which is directly life-threatening. The fact that inadequate visualiza-           in the animation cycle.
tion parameters can change the apparent vessel width dramatically [15]
underlines the need of exploring all feasible visualization settings.                This paper contributes to several aspects of uncertainty visualiza-
                                                                                  tion research. A novel method to integrate animation in DVR is pre-
   Therefore, radiologists employ repeated manual TF adjustments to               sented. This solution avoids drawbacks of previous methods target-
study several possible visualization outcomes to be considered in the             ing uncertainty, such as being limited to data with distinct surfaces or
diagnosis. This routine is an ad hoc uncertainty assessment of the                suffering from decreased spatial precision when conveying indecisive
visualization parameters. A major drawback is that the manual adjust-             regions. Furthermore, by isolating the probabilistic part of the TF, the
ments are very time-consuming. Another important issue is that the                fuzziness of the material classiﬁcation is given a form that enables ad-
manual adjustments are not performed in a controlled manner. Even                 vanced visualization and interaction. Finally, the techniques presented
with moderately complex TFs, it is unlikely that the radiologist’s in-            constitute valuable tools in clinical use of DVR. This is demonstrated
teraction explores the full parameter space relevant to the diagnosis.            by a user study showing that the method outperforms traditional ren-

<a id="p001-b012"></a>

<!-- p001-b012 -->
dering in a simulated stenosis assessment task.

<a id="p001-b013"></a>

<!-- p001-b013 -->
• Claes Lundstro¨m is with the Center for Medical Image Science and                  The problem description is based on discussions with radiologists
   Visualization (CMIV), Linko¨ping University, and Sectra-Imtec AB, E-mail:      routinely using DVR at the Center for Medical Image Science and Vi-
   clalu@cmiv.liu.se.                                                             sualization (CMIV), Linko¨ping University. The patients referred to
                                                                                  CMIV are typically complex cases, requiring elaborate diagnostic as-
• Patric Ljung and Anders Ynnerman are with the Division for Visual               sessment using state-of-the-art Computed Tomography (CT) and Mag-
   Information Technology and Applications (VITA), Linko¨ping University,         netic Resonance (MR) imaging methods. In many of these cases, DVR
   E-mail: {plg,andyn}@itn.liu.se.                                                is used as a diagnostic tool.

<a id="p001-b014"></a>

<!-- p001-b014 -->
• Anders Persson is with the Center for Medical Image Science and

<a id="p001-b015"></a>

<!-- p001-b015 -->
Visualization (CMIV), Linko¨ping University, E-mail:                        2 Related work
      anders.persson@cmiv.liu.se.

<a id="p001-b016"></a>

<!-- p001-b016 -->
Manuscript received 31 March 2007; accepted 1 August 2007; posted online          Uncertainty visualization is often brought forward as one of the main
27 October 2007. Published 14 September 2007.                                     challenges for visualization research [9]. In this section the previous
For information on obtaining reprints of this article, please send e-mail to:     work most relevant to this paper is reviewed. For a broader discussion
tvcg@computer.org.                                                                on the cognitive theories concerning uncertainty visualization, refer to
                                                                                  the recent survey by Zuk and Carpendale [18].

<a id="p001-b017"></a>

<!-- p001-b017 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="p001-b018"></a>

<!-- p001-b018 -->
1077-2626/07/$25.00 © 2007 IEEE Published by the IEEE Computer Society

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                                1649

<a id="p002-b002"></a>

<!-- p002-b002 -->
3 Probabilistic Uncertainty Animation

<a id="p002-b003"></a>

<!-- p002-b003 -->
An initial issue in uncertainty visualization applications is to deﬁne a

<a id="p002-b004"></a>

<!-- p002-b004 -->
relevant type of uncertainty. In the medical context, the DVR applica-

<a id="p002-b005"></a>

<!-- p002-b005 -->
tion is traditionally provided with an unclassiﬁed data set. The expe-

<a id="p002-b006"></a>

<!-- p002-b006 -->
rience of the radiologists’ clinical DVR usage shows that the TF is in

<a id="p002-b007"></a>

<!-- p002-b007 -->
practise used as an interactive tool for fuzzy classiﬁcation of tissues.

<a id="p002-b008"></a>

<!-- p002-b008 -->
The methods proposed in this paper aim to formalize and automate the

<a id="p002-b009"></a>

<!-- p002-b009 -->
visualization of these classiﬁcation uncertainties.

<a id="p002-b010"></a>

<!-- p002-b010 -->
The classifying role of the TF deﬁnes the information needed for the

<a id="p002-b011"></a>

<!-- p002-b011 -->
uncertainty analysis. Therefore, this part needs to be separated from

<a id="p002-b012"></a>

<!-- p002-b012 -->
the second role, the appearance mapping. To this end, a probabilistic

<a id="p002-b013"></a>

<!-- p002-b013 -->
TF model is deﬁned in section 3.1. The model is then employed in

<a id="p002-b014"></a>

<!-- p002-b014 -->
Fig. 1. Static TF presets can lead to incorrect conclusions, even for      a method for probabilistic animation, described in section 3.2. The
calibrated intensities as in this CT angiography. The renderings were      fundamental idea is that a sequence of renderings is an adequate rep-
created by commercial DVR software in clinical use. Left: The ren-         resentation of information that cannot be conveyed in any single, static
dering using the standard TF indicates a stenosis, pointed out by the      image. Three different modes of probabilistic animation are presented
arrow. Based on this image, an unnecessary surgical procedure was per-     in section 3.3. Finally, an application of these techniques tailored for
formed. Right: Exploring other TF settings clearly shows that there is     the clinical work ﬂow, the sensitivity lens, is described in section 3.4.
no stenosis.
                                                                              At a general level, the beneﬁts of the methods proposed in this work
                                                                           can be summarized as follows. The uncertainty visualization is inte-

<a id="p002-b015"></a>

<!-- p002-b015 -->
grated in the DVR, as opposed to being an overlay on the standard

<a id="p002-b016"></a>

<!-- p002-b016 -->
rendering. As each frame is a familiar DVR image, the uncertainty in-

<a id="p002-b017"></a>

<!-- p002-b017 -->
There are a number of examples of uncertainty integrated in sur-        formation can be easily grasped by the user. The animation approach
face renderings. Grigoryan and Rheingans [6] employed a point cloud        provides a fast way of studying many alternative renderings. Another
approach, where points were offset from the estimated surface propor-      important property is that spatial precision is not decreased.

<a id="p002-b018"></a>

<!-- p002-b018 -->
tionally to the level of uncertainty. The work of Kindlmann et al. [10]    3.1 Explicitly Probabilistic Transfer Function
includes the visualization of shape uncertainty of an isosurface through
ﬂowline curvature. Rhodes et al. [17] targeted the uncertainty intro-      In the context of this paper, two main views on TFs can be distin-
duced by multiresolution models, mapping the isosurface conﬁdence          guished. The TF is seen as a classiﬁcation tool in both views, but there
to hue or texture. Finally, a broad range of uncertainty representations   is a difference in whether material probabilities are an implicit or ex-
for surface renderings was presented by Pang et al. [14].                  plicit part of the mapping. In the explicit case the application of a TF
                                                                           is modeled as a two-step approach. First the sample value s is mapped
   The above methods have limited use for volumetric data sets where       to a set of material probabilities pm(s), where m is the index among the
there are no distinct surfaces and so methods tailored for DVR are         M materials. Then the material probabilities are used to combine the
needed. Rheingans and Joshi [16] addressed positional uncertainty in       individual material colors cm = (rm, gm, bm, αm)T , which results in the
molecule models, among other methods proposing rendering of the            sample color c(s). Such an approach was employed in the initial DVR
likelihood domain itself. Djurcilov et al. [1] presented several ap-       implementation by Drebin et al. [2], according to equations 1 and 2.
proaches: probability values were mapped to opacity or used as an          Transparent regions are referred to as the null material (m = 0).
additional variable in a 2D TF. Moreover, a separate rendering of the

<a id="p002-b019"></a>

<!-- p002-b019 -->
probability volume was used to modulate the pixels of the rendered         M
image. A fundamental limitation of the latter approach is that regions     c(s) = ∑ pm(s) · cm
with high uncertainty can affect the rendering even if they are obscured                                                        (1)

<a id="p002-b020"></a>

<!-- p002-b020 -->
m=0

<a id="p002-b021"></a>

<!-- p002-b021 -->
in the regular visualization. Kniss et al. [11] proposed a framework for   cm = (αmrm, αmgm, αmbm, αm)T                         (2)
DVR of volumes with predeﬁned probabilistic classiﬁcation. The ap-

<a id="p002-b022"></a>

<!-- p002-b022 -->
proach is based on statistical risk and both DVR and surface rendering        In the implicitly probabilistic view the TF is seen as a direct map-
applications were shown.                                                   ping from sample value s to sample color c(s). This is the currently
                                                                           dominating approach and it is the view represented in recent DVR lit-
   Turning to the classiﬁcation aspect of the TF, the currently domi-      erature [7, 4]. Fuzzy classiﬁcation is typically achieved by connecting
nating TF approach is arguably to implicitly model material probabil-      material probability to the opacity level, giving low opacity to uncer-
ity. TF models where material probabilities are explicitly derived are     tain materials. In the terms of equation 1, the product pm(s) · αm is
more rare, even though DVR was ﬁrst developed with such a model by         integrated into αm(s).
Drebin et al. [2]. The few examples of recent DVR methods explicitly
dealing with the probability domain include the work of Lundstro¨m et         The objective of the uncertainty visualization in this work is to ex-
al. [12, 13], where a probabilistic model for pair-wise material sepa-     plore relevant alternative renderings, given a TF. The implicit repre-
ration was proposed that can be used to convey uncertainty. Further-       sentation is not suitable for this task. A crude form of sensitivity anal-
more, the visualization techniques of Kniss et al. [11] convey quan-       ysis can be made by perturbing the TF parameters, but there is no
titative statistical information and operate in the material probability   theoretical base providing control of the exploration. In contrast, the
domain, but the methods are restricted to pre-classiﬁed data sets.         explicit probability representation provides a well-deﬁned uncertainty
                                                                           domain.
   Motion perception is a prioritized preattentive process of human vi-
sion. Animation schemes for uncertainty visualization have been pro-          Therefore, the proposed TF model is explicitly probabilistic, de-
posed in several geographical applications. Gershon [5] proposed to        ﬁned as follows. Each material to be visualized is connected to an
animate an ordered set of segmentations to enhance visibility of fuzzy     individual TF component consisting of two parts, as shown in ﬁgure
structures. Another example is the work of Ehlschlaeger et al. [3],        2. The ﬁrst is the material appearance (rgbα), which in this work is
where spatial uncertainty was conveyed as a sequence of probabilistic      chosen to be static in order to promote simplicity in the interpreta-
realizations.                                                              tion of the rendered image. The second part is the classifying function
                                                                           pm(s) that maps intensity to material likelihood. The intensity-speciﬁc
   Many types of uncertainty sources have been considered in previous      material probabilities are the normalized likelihoods:

<a id="p002-b023"></a>

<!-- p002-b023 -->
work. In many cases, the probability values are assumed to exist before    pm(s) = M pm(s) (3)
the visualization process starts. In contrast, the focus of this paper is             ∑m =0 pm (s)
uncertainty arising from the TFs fuzzy classiﬁcation within DVR.

<a id="p002-b024"></a>

<!-- p002-b024 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
1650  LUNDSTRÖM ET AL: UNCERTAINTY VISUALIZATION IN MEDICAL VOLUME RENDERING USING PROBABILISTIC ANIMATION

<a id="p003-b002"></a>

<!-- p003-b002 -->
1.0 p1(s) p2(s)        p3(s)
      Likelihood
                                                                                                      a) Opacity
                                                                                                           b) Likelihood
                                                                                                                                                                                Anim. index, θ
                                            Intensity

<a id="p003-b003"></a>

<!-- p003-b003 -->
c1                c2   c3

<a id="p003-b004"></a>

<!-- p003-b004 -->
Intensity     a         b

<a id="p003-b005"></a>

<!-- p003-b005 -->
Fig. 2. In the explicitly probabilistic TF model, the familiar TF GUI        Fig. 4. Traditional DVR vs. probabilistic animation. a) Traditionally,
components deﬁne the material likelihood. The material appearance is         the TF maps an intensity value to a single color, a mixture of material
separated from the classiﬁcation process.                                    colors. b) The probabilistic animation maps an intensity value to an
                                                                             array of pure material colors.

<a id="p003-b006"></a>

<!-- p003-b006 -->
Intensity range

<a id="p003-b007"></a>

<!-- p003-b007 -->
3

<a id="p003-b008"></a>

<!-- p003-b008 -->
1

<a id="p003-b009"></a>

<!-- p003-b009 -->
2                              Θ

<a id="p003-b010"></a>

<!-- p003-b010 -->
θ     1

<a id="p003-b011"></a>

<!-- p003-b011 -->
0

<a id="p003-b012"></a>

<!-- p003-b012 -->
s

<a id="p003-b013"></a>

<!-- p003-b013 -->
Fig. 5. Fragment shader implementation of probabilistic uncertainty

<a id="p003-b014"></a>

<!-- p003-b014 -->
Fig. 3. Modeling probability by desaturation for an MR renal angiogra-       animation. From left to right: The sample intensity value s is a column
phy. Left: Traditional rendering, where it is hard to distinguish between    index into the material selection LUT. Together with the animation
thin tissue regions and regions with low tissue classiﬁcation probabil-      index θ , a material index is looked up and ﬁnally used to ﬁnd the
ity. Right: Desaturating uncertain regions using a probabilistic DVR         resulting sample color.

<a id="p003-b015"></a>

<!-- p003-b015 -->
approach. The TF consists of a single component describing the likeli-

<a id="p003-b016"></a>

<!-- p003-b016 -->
hood of vessel tissue.

<a id="p003-b017"></a>

<!-- p003-b017 -->
techniques can, however, be employed in combination with an arbi-

<a id="p003-b018"></a>

<!-- p003-b018 -->
The user deﬁnes pm(s) in a TF GUI, a convenient form is trapezoids        trary probabilistic classiﬁcation method.
in the [0.0, 1.0] likelihood range. Null material likelihood is implicitly
deﬁned:                                                                         The key part of the animated rendering is the derivation of the sam-
                                                                             ple color c(s) from the material probabilities. In a traditional render-
                                                                             ing, the process would be to mix the materials’ colors, weighted by
                                                                             the probabilities as described by equation 1. Introducing animation,

<a id="p003-b019"></a>

<!-- p003-b019 -->
M                                           the possibility to represent probability in the time dimension is added.
      p0(s) = max 0.0, 1.0 − ∑ pm(s)                                         A straight-forward linear mapping is employed: Having pm(s) = x%
                                                       (4)                   translates to setting c(s) = cm in x% of the frames in the animation.
                                                                             Doing this for all materials, the sequence of sample colors captures
                             m=1                                             the probabilistic properties of the sample. Applying this for all sam-
                                                                             ples in the volume will, consequently, capture the probabilistic proper-
   In some cases it is useful to compare standard and probabilistic TFs.     ties of the entire data set, see ﬁgure 6. Intensity values corresponding
                                                                             to uncertain material classiﬁcation will have varying color mapping
Therefore, a mapping between the two types has been developed for            in the rendering. Note that to achieve a relevant probabilistic repre-
                                                                             sentation in the animation, the material colors cannot be mixed in the
TFs with material-speciﬁc components. The proposed mapping is not            sampling stage. Color mixtures in the rendering only arise from depth-

<a id="p003-b020"></a>

<!-- p003-b020 -->
guaranteed to give useful results in all cases, but it is feasible for cer-
tain TF types. The material appearance cm is set to (rm, gm, bm, αˆ m)T ,
where αˆ m is the maximum opacity of the material. The material like-
lihood is a simple scaling of the opacity proﬁle:

<a id="p003-b021"></a>

<!-- p003-b021 -->
pm(s) = αm(s)/αˆ m             (5)                   wise compositing.
                                                                                Let Θ denote the total number of steps in the animation cycle. Thus,
   The beneﬁts of the explicitly probabilistic TF model extend beyond
being the foundation of the proposed uncertainty animation, described        the probabilistic animation scheme should map each intensity value to
in section 3.2. Having a separate probability component enables many         an array of Θ material colors, in contrast to the single rgbα value in
possibilities for visualization of statistical properties, also for non-     the traditional case. This is illustrated in ﬁgure 4. Expanding this to
animated renderings. An example is to connect uncertainty to color
desaturation, which has previously been proposed in other domains            the whole intensity range, the normal 1D look-up of material color
[8]. With explicit probabilities, it is straightforward to achieve this ef-
fect, see ﬁgure 3. Furthermore, working in a material likelihood GUI         mixtures is replaced by a 2D look-up of pure material colors. The
can beneﬁt the physicians’ understanding of the TF adjustment pro-           added dimension is named the animation index, θ . The animation is
cess as an exploration in form of classiﬁcation interaction rather than      achieved by cyclically changing the θ value for each rendered frame.
as an appearance modiﬁcation.                                                The resolution in the probability domain is controlled by the Θ value.
                                                                             The renderings of medical data sets in this paper have Θ = 16. The
3.2 Probabilistic Animation                                                  number of slots for each material in the animation cycle, nm(s), see
                                                                             eq. 6, must be transformed into an integer value. This is done in an

<a id="p003-b022"></a>

<!-- p003-b022 -->
iterative approach: assign a slot to the material having most slots, mˆ ,
                                                                             see eq. 7, then decrease nmˆ (s) by 1.0 and restart until all slots are ﬁlled.

<a id="p003-b023"></a>

<!-- p003-b023 -->
In this section animation techniques for exploring the domain of pos-                 nm(s) = pm(s) · Θ                                                                                         (6)
sible outcomes from a probabilistic classiﬁcation are proposed. In

<a id="p003-b024"></a>

<!-- p003-b024 -->
essence, the approach translates to a sequence of Monte Carlo sim-                 mˆ = argmaxm nm(s) , m = {0, 1, . . . , M}                                                                   (7)
ulations of the rendering. The classiﬁer in focus is the probabilistic TF

<a id="p003-b025"></a>

<!-- p003-b025 -->
model presented in section 3.1, resulting in a set of material probabil- The animation has been implemented as part of a GPU-based
ity values p0(s), . . . , pM(s) for each intensity value s. The animation texture-slicing volume renderer. The only modiﬁcation of the standard

<a id="p003-b026"></a>

<!-- p003-b026 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                                  1651

<a id="p004-b002"></a>

<!-- p004-b002 -->
0.2Opacity                                                                                 1.0
                                                                            Likelihood
                                                                                              α = 0.2               α = 0.05

<a id="p004-b003"></a>

<!-- p004-b003 -->
Intensity                                   Intensity

<a id="p004-b004"></a>

<!-- p004-b004 -->
a          b                                                                                           c

<a id="p004-b005"></a>

<!-- p004-b005 -->
Intensity range

<a id="p004-b006"></a>

<!-- p004-b006 -->
θ

<a id="p004-b007"></a>

<!-- p004-b007 -->
d       e                                                                             f                             g

<a id="p004-b008"></a>

<!-- p004-b008 -->
Intensity range

<a id="p004-b009"></a>

<!-- p004-b009 -->
θ

<a id="p004-b010"></a>

<!-- p004-b010 -->
h       i                                                                             j                             k

<a id="p004-b011"></a>

<!-- p004-b011 -->
Fig. 6. Probabilistic animation. The data set consists of a linear gradient in the horizontal direction. a) Traditional rendering with a clear bias

<a id="p004-b012"></a>

<!-- p004-b012 -->
towards the high-opacity red material. b) Corresponding traditional TF. c) Explicitly probabilistic TF used for the animations. d-f) Frames from
probabilistic animation (Θ = 4) in random mode, for θ = 0, 1, and 2. g) Schematic view of intensity ⇔ color mapping in random mode. h-j)
Frames from probabilistic animation (Θ = 4) in material sync mode, for θ = 0, 1, and 2. k) Schematic view of intensity ⇔ color mapping in
material sync mode.

<a id="p004-b013"></a>

<!-- p004-b013 -->
implementation is to replace the color-opacity look-up table (LUT) by                 Random           Base            Base
a material selection LUT and a material color array, see ﬁgure 5. The                 group            allocations     positions
material selection LUT is a 2D table, where each row spans the inten-                 order
sity range and the columns correspond to the Θ steps in the animation
cycle. The table is ﬁlled with material indices. Thus, each row repre-                                                      Random
sents a speciﬁc intensity ⇔ material mapping for an animation frame.                                                        position
The found material index points to the appropriate position of the ma-
terial color array, which yields the fragment color.                          Random mode Grouped random mode Material sync mode

<a id="p004-b014"></a>

<!-- p004-b014 -->
The material selection LUT is derived in software as soon as the TF     Fig. 7. The three proposed probabilistic animation modes. The modes
is changed. For each frame to render the animation index θ is updated,     are deﬁned by the arrangement of material entries across the anima-
which is used to sample the correct row of the material selection LUT.     tion index dimension, here illustrated for a single intensity value. Note
                                                                           that the number of entries for each material is the same across all
   The presented methods affect all samples of a certain intensity         modes. (Black = null material) Left: Random mode. The materials are
equally. An alternative would be to perform an individual material         randomly inserted according to the probabilities. Middle: Grouped ran-
color lookup for each sample, i.e. changing θ between samples. This        dom mode. The entries are grouped according to the material and the
entails, however, disadvantages in terms of computational complexity       groups are randomly placed. Right: Material sync mode. The materials
and reduced difference between animation frames, which is why this         are centered at a respective base position.
path has not been pursued.

<a id="p004-b015"></a>

<!-- p004-b015 -->
This paper focuses on the simple classiﬁcation of a 1D intensity
TF. The general case is that an arbitrary classiﬁcation scheme has pro-
duced a volume with material probabilities. The probabilistic anima-
tion is expected to generalize well, a theoretical discussion is given in
appendix A.

<a id="p004-b016"></a>

<!-- p004-b016 -->
3.3 Animation Modes                                                           The random mode is a straight-forward approach achieving the
                                                                           probabilistic animation effect. The motivation for the grouped ran-
As described above, the material probabilities connected to a certain      dom mode is that it has a smoother appearance than the random mode,
intensity value are represented by the relative number of entries of each  which mitigates the visual fatigue of looking at a ﬂickering image.
material in the corresponding column of the material selection LUT.        The beneﬁt of the material sync mode is that there will be an anima-
The term “animation array” will be used for such a column. The prob-       tion frame that shows the maximum extent of each material, at the
abilistic relevance is retained as long as the number of entries for each  animation index corresponding to the material’s base position. This
material is not changed, but the order of the entries can be changed       synchronization requires a sorting procedure for each value in the sam-
without losing the probability mapping. Different uncertainty visual-      ple range and is performed as follows. The algorithm should produce
ization effects can be achieved by elaborate arrangement within the        an array containing Θ material selections for each intensity value. A
array. Three animation modes have been deﬁned (see ﬁgures 6 and 7):        common base allocation span d and material base positions um are set:

<a id="p004-b017"></a>

<!-- p004-b017 -->
• Random mode. The population of the array is fully randomized.                           d = Θ/(M + 1) , um = m · d + d , (8)
                                                                                                                                     2
• Grouped random mode. The entries are grouped for each ma-
   terial, but the order and position of the groups are randomized.        Materials are entered into the array at the position closest to the

<a id="p004-b018"></a>

<!-- p004-b018 -->
• Material sync mode. Each material has a ﬁx base position in              base position. The base allocation is reserved for the corresponding
   the array, around which the material entries are centered.              material for its ﬁrst d selections, if there are so many. When all possi-
                                                                           ble base allocations are done, the remaining empty slots are ﬁlled with

<a id="p004-b019"></a>

<!-- p004-b019 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
1652  LUNDSTRÖM ET AL: UNCERTAINTY VISUALIZATION IN MEDICAL VOLUME RENDERING USING PROBABILISTIC ANIMATION

<a id="p005-b002"></a>

<!-- p005-b002 -->
materials having a number of entries exceeding the base allocation.

<a id="p005-b003"></a>

<!-- p005-b003 -->
Variations of the animation techniques can be put to use in different

<a id="p005-b004"></a>

<!-- p005-b004 -->
scenarios. An immediate, qualitative impression of the uncertainty is                                                           d2

<a id="p005-b005"></a>

<!-- p005-b005 -->
achieved by the random or grouped random modes at a fairly high                                                                Background
                                                                                                                                                    Wall + plaque
animation speed (e.g., 10 fps). For more detailed analysis of possible                                                          d1

<a id="p005-b006"></a>

<!-- p005-b006 -->
extents of a tissue, the material sync mode at a moderate animation

<a id="p005-b007"></a>

<!-- p005-b007 -->
speed (e.g., 5 fps) is appropriate. Another possibility is to use the

<a id="p005-b008"></a>

<!-- p005-b008 -->
material sync mode for TF tuning. Using a low animation speed (e.g.,

<a id="p005-b009"></a>

<!-- p005-b009 -->
2 fps), the user can ﬁx the TF at the animation step that best represents                                                       Vessel
                                                                                                                                lumen

<a id="p005-b010"></a>

<!-- p005-b010 -->
the features of interest.

<a id="p005-b011"></a>

<!-- p005-b011 -->
3.4 Sensitivity Lens

<a id="p005-b012"></a>

<!-- p005-b012 -->
A crucial part of the development of visualization schemes is to tailor      Fig. 8. Example of simulated stenosis assessment. The outer perimeter
the general techniques to ﬁt the speciﬁc application context. In the         of the vessel model has constant radius, whereas there is a concentric
clinical case, the usage needs to meet extreme demands on simplicity         plaque that creates a stenosis. The plaque proﬁle is a cosine curve. The
and efﬁciency since the physicians have very limited time for each           task is to assess the stenosis degree, d1/d2. The three materials vessel
diagnosis. A fact to be exploited for uncertainty animation is that this     lumen, vessel wall/plaque, and background have overlapping intensity
advanced exploration is seldom needed for the entire volume. The             distributions in order to make the task challenging. From left to right:
typical case is rather that a sensitivity analysis is wanted for a few       An example of a rendered frame in material sync mode. Cut-outs (red
essential regions.                                                           frame of full image) of vessel at two other time steps. A schematic
                                                                             model.
   Based on this observation, the sensitivity lens application is pro-

<a id="p005-b013"></a>

<!-- p005-b013 -->
posed, see ﬁgure 10. The lens consists of a small user-controlled

<a id="p005-b014"></a>

<!-- p005-b014 -->
region-of-interest in which the selected animation technique is applied      Table 1. Error Scores and Comparisons for Stenosis Assessment
while the rest of the image is rendered traditionally. This tool is ex-

<a id="p005-b015"></a>

<!-- p005-b015 -->
pected to be easy to master, since it can be used without parameter tun-     Method                                Median IQR
ing and since it resembles the familiar magnifying glass tool. Another
advantage is that potential visual fatigue from studying the animations      Material Sync                         7.5  1.0
is reduced thanks to the small region.
                                                                             Grouped Random                        13   3.5
   The sensitivity lens has potential to become an important tool in
                                                                             Traditional                           14   7.5

<a id="p005-b016"></a>

<!-- p005-b016 -->
the clinical DVR work ﬂow. As a consequence of the high radiologist          Comp.                                         p
workload, it is not uncommon that the technician scanning the patient                                                   0.0057
also works as the 3D expert. The technician sets the visualization pa-       Material Sync < Traditional                0.013
rameters and the radiologist merely rotates the volume during the diag-      Material Sync < Grouped Random
nostic review. There are signiﬁcant concerns for diagnosis quality with      Grouped Random < Traditional                0.35

<a id="p005-b017"></a>

<!-- p005-b017 -->
this approach, since the technician’s mistakes may directly inﬂuence

<a id="p005-b018"></a>

<!-- p005-b018 -->
the radiologist’s assessment. The sensitivity lens can in this situation

<a id="p005-b019"></a>

<!-- p005-b019 -->
act as a quality assurance tool, enabling the radiologist to explore al-        The result of the study is presented in table 1, method results at the
ternative renderings without requiring additional usage complexity in        top and pairwise comparisons at the bottom. The scores are aggre-
terms of TF modiﬁcation.                                                     gated assessment error, a lower score means a higher accuracy. The

<a id="p005-b020"></a>

<!-- p005-b020 -->
4 Results                                                                    score spread is presented as interquartile range (IQR). The statistical
                                                                             signiﬁcance level was set at p < 0.05 and the statistical analysis was
The tests of the proposed animation techniques evaluate aspects of           performed in StatView 5.0 (SAS Institute, Cary NC, USA).
the clinical usefulness. The results are divided into two parts. First,
results from an experimental study on stenosis assessment for sim-              The result shows that the material sync mode provides the highest
ulated vessels are shown. The second part consist of renderings of           accuracy in this task. The aggregated error for each subject/method
data sets from diagnostic situations where the classiﬁcation task of         combination was analyzed using Friedman’s test, which showed that
DVR is particularly challenging and sensitive to errors. Note that           there is signiﬁcant differences between the methods (p = 0.0069).
the still image presentation in this paper makes the frame-to-frame          Subsequent pairwise Wilcoxon tests showed that the material sync
differences appear overly subtle. Refer to the video ﬁle available           mode has signiﬁcantly lower error (higher accuracy), than the other
at http://www.cmiv.liu.se/Members/clalu/uncert.mpg for a correct im-         two methods. The grouped random animation has slightly lower me-
pression of the animation.                                                   dian than the traditional rendering, but the difference is not signiﬁcant.

<a id="p005-b021"></a>

<!-- p005-b021 -->
4.1 Simulated Clinical Task                                                     In order to establish a “gold standard” benchmark, the subjects also
                                                                             assessed the 24 vessels in a traditional rendering with free manual ad-

<a id="p005-b022"></a>

<!-- p005-b022 -->
A clinically relevant test of the beneﬁts of uncertainty animation is to     justment of the TF. The median accuracy was found to be 6, which
ﬁnd out whether it can increase the diagnostic accuracy in the chal-         means that the material sync mode, with a median of 7.5, comes quite
lenging case of MR angiographies. Therefore, an experimental study           close to the gold standard even though no TF adjustment was allowed
on simulated vessels was carried out, see ﬁgure 8. The test subjects         in that case.

<a id="p005-b023"></a>

<!-- p005-b023 -->
were twelve physicians, eleven radiologists and one cardiologist, all A brief interview was carried out with the physicians after the test.

<a id="p005-b024"></a>

<!-- p005-b024 -->
with clinical experience of stenosis assessment.                             Out of the tested methods, ten out of the twelve preferred the mate-

<a id="p005-b025"></a>

<!-- p005-b025 -->
The test was designed to resemble a low-quality data set in combi- rial sync mode in the test setup. Two reasons repeatedly came up as

<a id="p005-b026"></a>

<!-- p005-b026 -->
nation with an untuned and ﬁxed TF, when zooming in on a suspected motivation: that the vessel structure was clearly seen and that the syn-

<a id="p005-b027"></a>

<!-- p005-b027 -->
stenosis. Three rendering methods were tested for 24 vessels: tradi- chronization resembled the familiar manual back-and-forth TF adjust-

<a id="p005-b028"></a>

<!-- p005-b028 -->
tional static rendering and uncertainty animation in grouped random ment. Two physicians preferred the grouped random mode, but their

<a id="p005-b029"></a>

<!-- p005-b029 -->
and material sync modes. (To minimize the effort of the test subjects, accuracy was actually lowest for that method. Furthermore, there was

<a id="p005-b030"></a>

<!-- p005-b030 -->
the random mode was left out since it was assessed to be very similar consensus that uncertainty animation would improve accuracy and/or

<a id="p005-b031"></a>

<!-- p005-b031 -->
to grouped random mode in this test setup.) The animations were ﬁxed efﬁciency for difﬁcult stenosis assessments. Finally, nearly all physi-

<a id="p005-b032"></a>

<!-- p005-b032 -->
at 6.0 fps. The accuracy of each method was measured as the absolute cians stressed that in real clinical usage the physician must be able to

<a id="p005-b033"></a>

<!-- p005-b033 -->
error in assessing the stenoses on a four-grade scale. The details of the interactively control the uncertainty animation in terms of the speed

<a id="p005-b034"></a>

<!-- p005-b034 -->
study setup is given in appendix B.                                          and the underlying probabilistic TF.

<a id="p005-b035"></a>

<!-- p005-b035 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                                                       1653

<a id="p006-b002"></a>

<!-- p006-b002 -->
1.0Likelihood

<a id="p006-b003"></a>

<!-- p006-b003 -->
α = 0.025

<a id="p006-b004"></a>

<!-- p006-b004 -->
800 Intensity

<a id="p006-b005"></a>

<!-- p006-b005 -->
Fig. 9. Uncertainty animation in material sync mode for a MR renal angiography. Three examples of animation frames connecting visibility to
diﬀerent vessel probability levels. Rightmost, top: A screen shot from the application GUI. Bottom: The probabilistic TF.

<a id="p006-b006"></a>

<!-- p006-b006 -->
4.2 Renderings of Clinical Data Sets

<a id="p006-b007"></a>

<!-- p006-b007 -->
Radiologists consider MR angiographies to be a clinical examination                                               Likelihood  1.0           α = 0.08
with great need for uncertainty visualization. MR examinations are
preferred over CT scans since ionizing radiation is potentially dam-                                                                  α=    Intensity
aging and is to be avoided if possible. DVR of MR angiographies is,                                                                   0.01
however, time-consuming and error-prone. Static TFs can not be used
as the intensity scale varies between patients and an inadequate visual-                                                           400
ization can give an incorrect impression of the vessels that affects the
medical assessment [15]. The animated renderings have been applied
to several MR angiographies, two examples are shown next.

<a id="p006-b008"></a>

<!-- p006-b008 -->
Figure 9 shows the uncertainty animation in material sync mode for
a MR renal angiography. The diagnostic task is to determine loca-
tion and signiﬁcance of any stenoses. The vessels cannot be isolated
through any single setting of an intensity-based TF; when the minor
vessels appear, so do the kidneys and other parts. With the uncertainty
animation, the alternative visualizations can be explored by a single
TF setting.

<a id="p006-b009"></a>

<!-- p006-b009 -->
The sensitivity lens was of particular interest for clinical use. A       Fig. 10. The sensitivity lens applied to an MR renal angiography. Top
stenosis assessment application for another MR renal angiography is          left: A traditional rendering, a suspected stenosis is denoted by the ar-
shown in ﬁgure 10. If a non-blocked vessel is shown in one of the            row. Bottom row: The sensitivity lens applied to the suspicious region
alternative frames, this means that there is no stenosis, merely a region    reveals that there is no stenosis. The square in the middle shows uncer-
of lower contrast agent concentration. Many radiologists in the user         tainty animation in material sync mode while the other parts employ a
study of section 4.1 commented that uncertainty animation would be           traditional rendering. Top right: The probabilistic TF.
most useful as an additional check for regions of interest. In such a
focused review, the sensitivity lens was judged to be a highly suitable
tool.

<a id="p006-b010"></a>

<!-- p006-b010 -->
Despite the calibrated Hounsﬁeld scale, CT data sets often have
overlapping tissue intensity ranges which can cause ambiguous visu-
alizations. Such an example is the thyroid tumor in ﬁgure 11, where
the tumor extent in relation to the left carotid arteries is crucial to the
pre-operative planning. The highly different frames show that there
may be a large span of alternative visualizations even though the tra-
ditional, static rendering seems distinct.

<a id="p006-b011"></a>

<!-- p006-b011 -->
The ﬁnal example is an MR brain examination showing a large cyst,

<a id="p006-b012"></a>

<!-- p006-b012 -->
see ﬁgure 12. The important clinical question is if the cyst is distinctly

<a id="p006-b013"></a>

<!-- p006-b013 -->
separated from the hemorrhage, the two regions having very similar in-       Table 2. FPS Performance of Uncertainty Animation

<a id="p006-b014"></a>

<!-- p006-b014 -->
tensities. The uncertainty animation provides a controlled exploration

<a id="p006-b015"></a>

<!-- p006-b015 -->
of the extent of the tissues.                                                Data set     MR renal    CT neck                 MR brain

<a id="p006-b016"></a>

<!-- p006-b016 -->
On the tested system, the rendering performance was about 10%             Size         512x512x56  512x512x512             432x432x160
lower for the animation methods compared to the standard method,             Traditional       42.7         9.2                    31.0
see table 2. The derivation of the material selection LUT required 1-        Animation         38.4         8.2                    28.4

<a id="p006-b017"></a>

<!-- p006-b017 -->
3 ms. The test system was a PC with an AMD Athlon 64 CPU and

<a id="p006-b018"></a>

<!-- p006-b018 -->
an nVidia 8800 GTX graphics board with 768 MB, the volumes were

<a id="p006-b019"></a>

<!-- p006-b019 -->
rendered in a 512x512 view port.

<a id="p006-b020"></a>

<!-- p006-b020 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
1654  LUNDSTRÖM ET AL: UNCERTAINTY VISUALIZATION IN MEDICAL VOLUME RENDERING USING PROBABILISTIC ANIMATION

<a id="p007-b002"></a>

<!-- p007-b002 -->
Likelihood                α = 0.05  α = 0.15

<a id="p007-b003"></a>

<!-- p007-b003 -->
1.0

<a id="p007-b004"></a>

<!-- p007-b004 -->
100                     Intensity

<a id="p007-b005"></a>

<!-- p007-b005 -->
Fig. 12. MR brain examination. There is a tissue complex in the right
                                                                          brain hemisphere consisting of a cyst (a), a hemorrhage (b), and a ven-
                                                                          tricle (c), all three in the yellow-orange span. The complex is surrounded
                                                                          by an edema (green). The diagnostic task is to determine the borders
                                                                          between the cyst and the hemorrhage. Top left: Traditional render-
                                                                          ing. Top right: The probabilistic TF. Bottom row: Two zoom-ins of
                                                                          uncertainty animation frames in random mode.

<a id="p007-b006"></a>

<!-- p007-b006 -->
5 Conclusions

<a id="p007-b007"></a>

<!-- p007-b007 -->
In this paper probabilistic animation methods have been presented as

<a id="p007-b008"></a>

<!-- p007-b008 -->
an effective approach for uncertainty visualization. The foundation is

<a id="p007-b009"></a>

<!-- p007-b009 -->
an explicitly probabilistic formulation of the TF, having beneﬁts also

<a id="p007-b010"></a>

<!-- p007-b010 -->
for non-animated rendering. The proposed uncertainty animation can

<a id="p007-b011"></a>

<!-- p007-b011 -->
effectively expand the decision support for the physician running the

<a id="p007-b012"></a>

<!-- p007-b012 -->
visualization, as opposed to static, manually tuned renderings where

<a id="p007-b013"></a>

<!-- p007-b013 -->
important alternative presentations may be left out.

<a id="p007-b014"></a>

<!-- p007-b014 -->
A disadvantage of animation is that the movement and ﬂickering in

<a id="p007-b015"></a>

<!-- p007-b015 -->
the image causes visual fatigue. The proposed sensitivity lens applica-

<a id="p007-b016"></a>

<!-- p007-b016 -->
tion should, however, not suffer from this as the animation is limited

<a id="p007-b017"></a>

<!-- p007-b017 -->
to short periods and small regions. The fact that the animation speed

<a id="p007-b018"></a>

<!-- p007-b018 -->
cannot be greater than the overall frames per second in the rendering

<a id="p007-b019"></a>

<!-- p007-b019 -->
may be a limiting factor in some cases. An interesting area for future

<a id="p007-b020"></a>

<!-- p007-b020 -->
Opacity                                                             work is the representation of probability in the time domain, since per-

<a id="p007-b021"></a>

<!-- p007-b021 -->
ceived probability may be non-linearly mapped to the occupation ratio

<a id="p007-b022"></a>

<!-- p007-b022 -->
0.1                                                     in the animation cycle.

<a id="p007-b023"></a>

<!-- p007-b023 -->
The experimental study shows that for a ﬁxed TF setting, the un-

<a id="p007-b024"></a>

<!-- p007-b024 -->
400   Hounsﬁeld units                        certainty animation in material sync mode is clearly more efﬁcient for
                                                                          stenosis assessment than a static rendering. In fact, it comes quite close

<a id="p007-b025"></a>

<!-- p007-b025 -->
Likelihood  1.0                                                     to the “gold standard” of free manual adjustment, a clear indication
                                                                          that time-consuming TF interaction can to some extent be replaced by
                       α=    α=    α = 0.1                                uncertainty animation. Even though the intentionally poor conditions
                                                                          of the simulation would not be acceptable in a clinical situation, the
                       0.05  0.15

<a id="p007-b026"></a>

<!-- p007-b026 -->
400   Hounsﬁeld units                        physicians considered the test to have bearing on real diagnostic work.
                                                                             Even though the presented methods stem from studies of clinical

<a id="p007-b027"></a>

<!-- p007-b027 -->
diagnostic work, further studies are needed to assess the full impact of

<a id="p007-b028"></a>

<!-- p007-b028 -->
Fig. 11. CT examination of thyroid tumor. The top image is a tra- the proposed methods in a real clinical situation. An interesting ques-

<a id="p007-b029"></a>

<!-- p007-b029 -->
ditional diagnostic visualization with overlapping TF components for tion is the generality, whether the clinical usefulness of the uncertainty

<a id="p007-b030"></a>

<!-- p007-b030 -->
tumor (green), vessels (orange), and bone (white). The following three animation is limited to the sensitivity lens application or to angiogra-

<a id="p007-b031"></a>

<!-- p007-b031 -->
images are diﬀerent frames from an uncertainty animation in material      phies. The informative renderings in ﬁgures 11 and 12 indicate that
sync mode. The dramatic diﬀerences show that there is much inherent       the proposed method indeed can provide beneﬁts in a wide range of
uncertainty in the traditional rendering to be explored. The traditional  cases. Another topic for future work is to develop an intuitive user
and probabilistic TFs are given, the latter at the bottom.                control of the animation parameters.

<a id="p007-b032"></a>

<!-- p007-b032 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 13, NO. 6, NOVEMBER/DECEMBER 2007                                                    1655

<a id="p008-b002"></a>

<!-- p008-b002 -->
N

<a id="p008-b003"></a>

<!-- p008-b003 -->
3                                             Table 3. Test Subject Characteristics

<a id="p008-b004"></a>

<!-- p008-b004 -->
1

<a id="p008-b005"></a>

<!-- p008-b005 -->
p                                    2                      Θ                                                1 2 3 4 5 6 7 8 9 10 11 12
                                                                                                               37 46 53 37 55 60 37 53 51 51 56 37
p2 p3                      θ           1                                                                 Age   M F MMMM F MMMMM
           p1                                                                                             Sex  8 10 21 8 23 34 2 33 20 23 30 3
                                       0                                             Years of experience

<a id="p008-b006"></a>

<!-- p008-b006 -->
Fig. 13. Probabilistic animation in the general case: a volume classiﬁed

<a id="p008-b007"></a>

<!-- p008-b007 -->
with respect to M materials, exempliﬁed for M = 3. From left to right:               the controlled randomization ensured that two trials for a certain vessel was sep-
The material probability vector p = (p1, ..., pM) is looked up in the ma-            arated by at least 20 other trials. To familiarize the subjects with the task before
                                             M                                       the test, the setup was demonstrated by 12 dry-run trials (all method/stenosis
terial  probability  LUT,  restricted  by        pm  ≤  1.0.  The  found  value  is  degree combinations) where the TF could be adjusted and the accuracy of the
                                           ∑m=1                                      assessment was fed back to the subject. The “gold standard” test with free
a column index into the ΘxN material selection LUT. Together with the                manual TF adjustments was carried out for the 24 vessels after the main test.

<a id="p008-b008"></a>

<!-- p008-b008 -->
animation index θ , a material index is looked up and ﬁnally used to ﬁnd                The characteristics of the test subjects are given in table 3.

<a id="p008-b009"></a>

<!-- p008-b009 -->
the resulting sample color.

<a id="p008-b010"></a>

<!-- p008-b010 -->
Acknowledgements                                                                     References

<a id="p008-b011"></a>

<!-- p008-b011 -->
The authors thank Monica Tavanti, Nils Dahlstro¨m, and O¨ rjan Smedby                 [1] S. Djurcilov, K. Kim, P. F. J. Lermusiaux, and A. Pang. Volume rendering
for assistance in the experimental study design and evaluation. Thanks                     data with uncertainty information. In D. Ebert, J. Favre, and R. Peikert,
also to Johan Kihlberg and Petter Quick at CMIV for data set retrieval                     editors, Data Visualization ’01, pages 243–252,355–356. Springer, 2001.
and to the physicians in the user study. This work has been funded by
the Swedish Research Council, grant 621-2003-6582, and the Swedish                    [2] R. A. Drebin, L. Carpenter, and P. Hanrahan. Volume rendering. In Pro-
Foundation for Strategic Research through the Strategic Research Cen-                      ceedings of Computer Graphics and Interactive Techniques, volume 22,
ter MOVIII. There are pending patents based on this work.                                  pages 65–74. ACM SIGGRAPH, 1988.

<a id="p008-b012"></a>

<!-- p008-b012 -->
[3] C. R. Ehlschlaeger, A. M. Shortridge, and M. F. Goodchild. Visualiz-

<a id="p008-b013"></a>

<!-- p008-b013 -->
A Generalization of Probabilistic Animation                                          ing spatial data uncertainty using animation. Computers & Geosciences,
                                                                                     23:387–395, May 1997.

<a id="p008-b014"></a>

<!-- p008-b014 -->
The implemented probabilistic animation scheme is based on a classiﬁcation            [4] K. Engel, M. Hadwiger, J. Kniss, C. Rezk-Salama, and D. Weiskopf.
in form of a 1D intensity-based TF. The relevant starting point for an arbitrary           Real-Time Volume Graphics. A.K. Peters, Ltd, 2006.
classiﬁcation scheme is a volume with material probabilities. An outline of the
probabilistic animation for the general case is presented in ﬁgure 13. A sam-         [5] N. D. Gershon. Visualization of fuzzy data using generalized animation.
ple from the classiﬁed volume corresponds to a location in an M-dimensional                In Proceedings of IEEE Visualization ’92, pages 268–273, 1992.
material probability LUT. The material probability LUT points into an material
selection LUT and the sample color is then found in the material color array.         [6] G. Grigoryan and P. Rheingans. Point-based probabilistic surfaces to
                                                                                           show surface uncertainty. IEEE Transactions on Visualization and Com-
   The sizes of the LUTs are not expected to be a problem. Judging from the                puter Graphics, 10:564–573, 2004.
experience with the TF-based scheme, a size of 10M would be sufﬁcient for
the material probability LUT and can probably be reduced further for large M.         [7] C. D. Hansen and C. R. Johnson, editors. The Visualization Handbook.
Moreover, the restriction that the sum of probabilities is less than 1.0 allows            Elsevier Butterworth-Heinemann, 2005.
for reduced storage. The number of columns in the material selection LUT, N,
equals the number of unique ways to ﬁll Θ slots from a set of M + 1 material          [8] T. Hengl. Visualisation of uncertainty using the HSI colour model: com-
indices. This is known as the multichoose operation:                                       putations with colours. In Proceedings of the 7th International Confer-
                                                                                           ence on GeoComputation, pages 8–17, 2003.
               N(M, Θ) = (M + 1) + Θ − 1 = (M + Θ)! (9)
                                       Θ                M!Θ!                          [9] C. Johnson. Top scientiﬁc visualization research problems. IEEE Com-
                                                                                           puter Graphics and Applications, 24(4):13–17, July/August 2004.

<a id="p008-b015"></a>

<!-- p008-b015 -->
[10] G. Kindlmann, R. Whitaker, T. Tasdizen, and T. Mo¨ller. Curvature-based
                                                                                           transfer functions for direct volume rendering: Methods and applications.
                                                                                           In Proceedings IEEE Visualization 2003, pages 513–520, 2003.

<a id="p008-b016"></a>

<!-- p008-b016 -->
N(4, 10) = 286 N(8, 10) = 43758 N(4, 20) = 63756                           [11] J. M. Kniss, R. V. Uitert, A. Stevens, G.-S. Li, T. Tasdizen, and C. Hansen.
Thus, this LUT size is not a problem for reasonable values of M and Θ.                     Statistically quantitative volume visualization. In Proceedings IEEE Vi-
                                                                                           sualization 2005, pages 287–294, 2005.

<a id="p008-b017"></a>

<!-- p008-b017 -->
B Details of Experimental Study                                                      [12] C. Lundstro¨m, P. Ljung, and A. Ynnerman. Extending and simplifying
                                                                                           Transfer Function design in medical Volume Rendering using local his-
The vessel model, shown in ﬁgure 8, was validated as realistic by three radiolo-           tograms. In Proceedings EuroGraphics/IEEE Symposium on Visualiza-
gists before the start of the study. In order to make the assessment challenging,          tion 2005, pages 263–270, 2005.
the three materials (vessel lumen, vessel wall/plaque and background) were
given highly overlapping intensity distributions. A realistic appearance of the      [13] C. Lundstro¨m, P. Ljung, and A. Ynnerman. Local histograms for design
vessel lumen was achieved by making the intensity decrease for increasing ra-              of Transfer Functions in Direct Volume Rendering. IEEE Transactions
dius, causing the transition to the lower intensities of the wall and plaque to be-        on Visualization and Computer Graphics, 12:1570–1579, Nov/Dec 2006.
come very subtle. 24 different vessels were tested with randomized variations
in stenosis degree, but also other parameters (radius and horizontal position of     [14] A. T. Pang, C. M. Wittenbrink, and S. K. Lodha. Approaches to uncer-
vessel, vertically varying horizontal offset of vessel, and vertical position of           tainty visualization. The Visual Computer, 13:370–390, November 1997.
stenosis) were given varying values to make each test independent. Each vessel
was given a randomized TF, consisting of a single trapezoid, designed to be          [15] A. Persson, N. Dahlstro¨m, L. Engellau, E.-M. Larsson, T. Brismar, and
more or less suboptimal. The transformation of eq. 5 was used to create com-               O¨ . Smedby. Volume rendering compared with maximum intensity projec-
parable TFs for the methods. The TFs and the viewpoint were not adjustable.                tion for magnetic resonance angiography measurements of the abdominal
                                                                                           aorta. Acta Radiologica, 45:453–459, 2004.
   Each physician assessed the stenosis of the vessels on a four-degree scale:
0-25%, 25-50%, 50-75%, and 75-100%. For the case that the stenosis was not           [16] P. Rheingans and S. Joshi. Visualization of molecules with positional
assessable at all, the radiologist had a ﬁfth possible outcome, “Unknown”. The             uncertainty. In E. Gro¨ller, H. Lo¨ffelmann, and W. Ribarsky, editors, Data
scale was indexed 0, 1, 2, 3 and the absolute index difference to the target index         Visualization ’99, pages 299–306. Springer-Verlag Wien, 1999.
was used to measure accuracy. The “Unknown” response was given a ﬁx error
of 3.                                                                                [17] P. J. Rhodes, R. S. Laramee, R. D. Bergeron, and T. M. Sparr. Un-
                                                                                           certainty visualization methods in isosurface rendering. In M. Chover,
   In total, each test consisted of 72 trials, i.e. all method/vessel combinations.        H. Hagen, and D. Tost, editors, Eurographics 2003, Short Papers, pages
The order of the trials was determined by a controlled randomization. To avoid             83–88, 2003.
carry-over effects, the order in which the methods occurred was counterbal-
                                                                                     [18] T. Zuk and S. Carpendale. Theoretical analysis of uncertainty visual-
                                                                                           izations. In R. F. Erbacher, J. C. Roberts, M. T. Gro¨hn, and K. Bo¨rner,
                                                                                           editors, Visualization and Data Analysis 2006, volume 6060.

<a id="p008-b018"></a>

<!-- p008-b018 -->
anced both within each subject’s trial set and between the subjects. Moreover,

<a id="p008-b019"></a>

<!-- p008-b019 -->
Authorized licensed use limited to: UNIVERSITAETSBIBL STUTTGART. Downloaded on December 08,2026 at 14:05:27 UTC from IEEE Xplore. Restrictions apply.
