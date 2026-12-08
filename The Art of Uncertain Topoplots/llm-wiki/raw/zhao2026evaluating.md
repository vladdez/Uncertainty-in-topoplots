---
id: "zhao2026evaluating"
title: "zhao2026evaluating"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/zhao2026evaluating.pdf"
source_sha256: "df943fe39882f1d931e0a1defdd93d180589acb01949025d2ee52bcf740001c8"
extraction_format: 1
---

# zhao2026evaluating — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
188  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p001-b002"></a>

<!-- p001-b002 -->
Evaluating judgment of spatial correlation in visual displays of scalar
                                 ﬁeld distributions

<a id="p001-b003"></a>

<!-- p001-b003 -->
Yayan Zhao and Matthew Berger

<a id="p001-b004"></a>

<!-- p001-b004 -->
Fig. 1: We study different visualization designs of 2D scalar ﬁeld distributions for the task of spatial correlation perception. We compare
     static (small multiples) versus dynamic (animation) visualization types, as well as multi-hue versus single-hue luminance-varying color
     scales. We study the frequency with which participants observe views that give evidence of correlation, as well as their accuracy in
     identifying the target correlated region.

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract—In this work we study the identiﬁcation of spatial correlation in distributions of 2D scalar ﬁelds, presented across different
     forms of visual displays. We study simple visual displays that directly show color-mapped scalar ﬁelds, namely those drawn from a
     distribution, and whether humans can identify strongly correlated spatial regions in these displays. In this setting, the recognition of
     correlation requires making judgments on a set of ﬁelds, rather than just one ﬁeld. Thus, in our experimental design we compare two
     basic visualization designs: animation-based displays against juxtaposed views of scalar ﬁelds, along different choices of color scales.
     Moreover, we investigate the impacts of the distribution itself, controlling for the level of spatial correlation and discriminability in spatial
     scales. Our study’s results illustrate the impacts of these distribution characteristics, while also highlighting how different visual displays
     impact the types of judgments made in assessing spatial correlation. Supplemental material is available at https://osf.io/zn4qy/

<a id="p001-b006"></a>

<!-- p001-b006 -->
Index Terms—Evaluation, spatial correlation, color maps

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 INTRODUCTION                                                                     Previous studies of correlation focus on relatively simple data
                                                                                sources, in turn leading to simple, often static and single-view, displays.
Visualization is at its best when perception of visualized data facili-         However, correlation is not limited to these settings. In particular, for
tates meaningful analysis of data. Towards this end, empirical stud-            scalar ﬁeld-based data, it is common to encounter a distribution of
ies within the visualization community have provided guidelines on              ﬁelds [9, 16, 37, 44], and correlation generalizes from just a pair of
what types of visualization designs work well for particular analytical         variables, to a set of variables. In particular, when highly correlated
tasks [18, 19, 21, 40, 49]. Among these tasks, the matter of correlation        variables are grouped together in a contiguous spatial region, this gives
has been extensively studied [4, 13, 31], and speciﬁcally, the question         rise to spatial correlation [3].
of whether or not correlation exists within a visual display of data. Vi-
sualization effectiveness of correlation has primarily been investigated           Spatial correlation analysis is of interest in numerous domains that
for pairs of variables, namely the task of determining whether two              yield scalar ﬁeld distributions. In one scenario, we might be provided
variables are related to one another, although more complex data, e.g.          ﬁelds drawn from a distribution, from which strongly correlated spatial
spatial autocorrelation in choropleth maps [4], has been considered.            regions help illustrate structural variability. For instance in climate
These studies shed light on effectiveness of different types of visual          science [33], it is common to run numerical simulations controlled
encodings [4, 46], and the impacts of different spatial structures used in      by initial conditions of some physical quantity, such as viscosity. In
visual encodings [13, 31].                                                      turn, the simulation output gives a scalar ﬁeld depicting a forecast of
                                                                                some numeric quantity, e.g. temperature. Running an ensemble of
 • Yayan Zhao and Matthew Berger are with Vanderbilt University. E-mail:        simulations over the parameter space gives a collection of ﬁelds, from
    yayan.zhao@vanderbilt.edu                                                   which a region of strong spatial correlation can highlight structures
                                                                                that are robust to changes in parameters of interest [31]. In another
Received 31 March 2025; revised 1 July 2025; accepted 15 July 2025.             scenario, we might build a probabilistic model for prediction over a
Date of publication 17 December 2025; date of current version 3 February 2026.  spatial domain, provided scattered data measurements as input, wherein
Digital Object Identifier no. 10.1109/TVCG.2025.3633830                         correlated regions can help in analyzing epistemic (model) uncertainty.
                                                                                Gaussian processes [47] are common in this setting, whereby posterior

<a id="p001-b008"></a>

<!-- p001-b008 -->
© 2025 The Authors. This work is licensed under a Creative Commons Attribution 4.0 License. For more information, see https://creativecommons.org/licenses/by/4.0/

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
ZHAO AND BERGER.: EVALUATING JUDGMENT OF SPATIAL CORRELATION IN VISUAL DISPLAYS OF SCALAR FIELD...  189

<a id="p002-b002"></a>

<!-- p002-b002 -->
inference leads to a distribution of scalar ﬁelds [48]. Identifying the     tiveness of a hypothetical outcome plot in visualizing the correlation
existence of highly correlated regions is helpful in numerous areas, e.g.   between pairs of variables. Many studies focus on more complex data
observing consistent/spurious structures within probabilistic surface       such as multi-dimensional scalar ﬁelds or geographic maps. For exam-
reconstruction [15, 39], or in the context of Bayesian optimization,        ple, Ferstl et al. [13] calculated the correlation between occurrences
analyzing the effects of covariance for adaptive data acquisition [26].     of iso-contours of multidimensional scalar ﬁelds, and visualized the
In the visualization community, numerous techniques have been pro-          derived statistical properties through a variant of variability plots for
posed to extract strongly correlated spatial regions [31, 46], and more     streamlines. Pfaffelmoser et al. [31] calculated global correlation struc-
broadly, summaries of a distribution via generalized notions of spatial     tures on a distribution of 2D scalar ﬁelds, and embedded the correlation
means and covariances [12, 13, 32], with the extracted spatial quantities   information into visualizations of other statistical quantities, namely
subsequently displayed for users in support of visual analysis.             the mean and standard deviation, via cluster coloring.

<a id="p002-b003"></a>

<!-- p002-b003 -->
In this paper, we are interested in studying human perception of            Existing methods approach the visualization of correlation in one
correlation in 2D scalar ﬁeld distributions. However, we depart from        of two ways. They derive statistical information such as correlation
existing techniques [13, 31] that make assumptions on what constitutes      structure from the data, and visualize the derived information on top
strongly correlated regions. Akin to prior perception studies [4, 46],      of the data. Alternatively, they evaluate the effectiveness of a given
we wish to see whether humans can perceive correlation using simpler,       visualization design, namely, whether humans can recognize the ex-
and more direct, visualizations of scalar ﬁelds, with a single ﬁeld         istence of correlation on a visual display of data. For example, many
visualized as a color-mapped image. Yet we must contend with a more         works [14, 22] quantiﬁed how humans perceive correlation of pairs of
complicated source of data: it is necessary to show a set of scalar ﬁelds,  variables in different visualization types. Beecham et al. [4] conducted
rather than just one, in order to make a judgment of correlation.           a set of crowdsourced experiments to determine the just noticeable
                                                                            difference (JND) between pairs of choropleth maps of geographic units
   We contribute a user study to test the effectiveness of visualization    controlling for spatial autocorrelation and geometric conﬁguration (vari-
designs in helping users make decisions on correlation, within the prob-    ance in spatial unit area).
lem setting of scalar ﬁelds sampled from a common distribution. Please
see Fig. 1 for an overview of our approach. We study visualizations         2.2 Color perception in visualization design
along two main axes: the type of visual display, and choice of color
scale. Speciﬁcally, we compare animation-based displays, in which           The focus of our work is closely related to color perception, in rela-
visualized scalar ﬁelds are shown as different frames in an animation,      tion to visualization design. A traditional guideline design is to favor
against small multiples displays, where ﬁelds are spatially arranged as     expressive visualization choices [28], and for encoding quantitative
a set of juxtaposed views. Moreover, we study two types of luminance-       data with color, this usually amounts to favoring luminance-varying
increasing color scales: one in which the hue is ﬁxed, and a multi-hue      color scales. These scales adjust color brightness in correspondence
color ramp. Our data is conceived via the construction of scalar ﬁeld       with data magnitude, aligning with the natural human perception that
distributions in which a predeﬁned spatial region is prescribed to have     interprets lighter colors as higher values and darker colors as lower val-
a speciﬁc level of correlation. In contrast, the rest of the ﬁeld is dis-   ues. Nevertheless, recent work has challenged this convention, largely
tributed under a Gaussian process prior [25] of prescribed length scale,    for color discriminability tasks [8, 41], as well as tasks pertaining to
in order to give rise to spatial structures of varying size. We study       pattern discrimination [34, 35], identifying that color scales need not
whether humans are able to perceive these correlated regions, while         strictly vary by luminance. Moreover, for color similarity tasks, further
also eliciting their judgment on where correlation exists.                  discernment along luminance-varying color scales indicate multi-hue
                                                                            scales are more effective than single-hue scales [24]. The beneﬁts and
   We summarize the ﬁndings of our study:                                   costs of multi-hue compared to single-hue in color scales for different
                                                                            inference tasks has been studied in detail [34]. It was found that for
    • We ﬁnd that small multiples leads to increased recognition of         color scales which have high color categorization such as rainbow,
      correlation over animation. This effect is most pronounced when       diverging, or multi-hue, humans have a bias of detecting changes in
      the discriminability level is smallest.                               global structure of scalar ﬁelds, but at the cost of reduced sensitivity to
                                                                            features deﬁned by small, localized changes. Yet, for color scales with
    • In eliciting judgments on where strongly correlated regions exist,    low color categorization such as single-hue, humans tend to focused on
      we ﬁnd animation gives improved accuracy over small multiples.        localized feature deﬁned by small variations.
      This is expected, since in an animation-based display, there is no
      need to spatially align views.                                           We are interested in the effectiveness of different color scales in how
                                                                            humans perceive a strongly correlated region on a distribution of 2D
    • However, we ﬁnd that this difference is primarily due to a trans-     scalar ﬁeld. This is related to the discrimination task concerning global
      lation in the user’s speciﬁed region, rather than a poor judgment     structure on scalar ﬁelds [34]. However, instead of discriminating
      on shape, represented as orientation and size.                        global structure, we evaluate humans’ abilities to identify the existence
                                                                            of strongly correlated regions, and their ability to accurately identify
    • The choice of color scale impacts both recognition and speciﬁca-      such regions. Nevertheless, we hypothesize that the choice of color
      tion of correlated regions. Multi-hue color ramps lead to increased   scale might still inﬂuence human effectiveness in this task. Indeed for
      recognition, yet also lead to users underestimating the speciﬁc       scalar ﬁeld visualization, prior work [27] has found that multi-hue color
      region where correlation exists.                                      scale outperforms monochromatic luminance varying color scales, for
                                                                            helping participants extract and compare summary statistics in time-
Our ﬁndings suggest that simple visualization design choices can be         constrained settings. Yet the task of identifying spatial correlation in
effective for making inferences on sets of scalar ﬁelds. Nevertheless,      scalar ﬁeld distributions is more complex, and cognitively demanding,
our study highlights conditions in which people face difﬁculties in         and thus the effects of color scale are less clear in this setting.
making correlation judgments; we believe these conditions can point to-
wards future work on dedicated methods for extracting, and visualizing,     2.3 Uncertainty visualization
correlated regions.
                                                                            Uncertainty visualization has received considerable attention in recent
2 RELATED WORK                                                              years; we refer the reader to the following surveys [18, 29] for an
                                                                            overview of techniques and evaluation methods. Uncertainty-based dis-
Our work is most closely related to (1) visualization of correlation, (2)   plays have, traditionally, focused on depicting a probability distribution
color perception in visualization design, (3) uncertainty visualization,    governing a random variable, whether the distribution is provided in
and (4) comparison between animation and small multiples. We discuss        closed form or given as samples drawn from a distribution. A common
each in turn.                                                               theme that drives uncertainty visualization design is to ensure the given
                                                                            display is actionable [5], allowing one to make decisions on a particular
2.1 Visualization of correlation

<a id="p002-b004"></a>

<!-- p002-b004 -->
The visualization of correlation has been extensively studied in recent
years [4, 13, 31]. For example, Hullman et al. [19] studied the effec-

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
190  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p003-b002"></a>

<!-- p003-b002 -->
task. Standard methods for showing summary statistics [1, 10] have           Height(A)Height Height
limitations in helping humans perform probabilistic reasoning for deci-
sion making. This has motivated alternative methods for uncertainty          Height(B)Height Height
displays, often depicting a continuous distribution as discrete events.
                                                                             Fig. 2: The strongly correlated regions on the 2D height ﬁelds move up
   For instance, quantile dot plot displays [23], show evenly-spaced         and down together in both (A) and (B). While (A) each location inside the
quantiles in a unit-based visualization, while HOPS [19] depict an ani-      region has its own height, which forms a complex 2D surface. in (B) all
mation of draws from an underlying probability distribution, alongside       locations inside that region share the same height, forming a ﬂat surface.
other annotations necessary for a given task (e.g. a level of probability).
These designs have been shown to help humans more intuitively reason         3.1 Background
about probabilities through a frequency-based framing, e.g. “a 20-out-       Correlation is a statistical measure that describes the extent to which
of-100 chance for an event”, and thus quantities such as cumulative          two random variables change together. For example, given two lo-
densities [20] become easier to infer in a graphical depiction. When con-    cations on a 2D height ﬁeld, we may view their heights as samples
sidering probability distributions that are more complex, e.g. not just a    from two underlying random variables, governed by a joint probability
single random variable, then visualization design choices become more        distribution. If the two locations have zero correlations, then they will
limited, as we must convey both the underlying data, and its uncertainty.    change arbitrarily across draws from the distribution. On the contrary, if
Nevertheless, HOPs have shown quite versatile in supporting complex          two random variables have a high positive correlation, then their heights
data governed by probability distributions, e.g. judging trends in times     are very likely to go up and down simultaneously for draws taken from
series [21], performing topology-based tasks over networks [49], as          the joint distribution. However, the visual patterns that result from high
well as helping reason about missing data imputation [38].                   correlation can vary. A given region for which all pairs of points have
                                                                             high correlation might manifest as values that are roughly the same
2.4 Animation vs small multiples                                             within draws, but vary between draws. This implies a ﬂat surface on a
                                                                             2D height ﬁeld moving up and down together as shown in Fig. 2(B).
Due to the nature of temporal data or data distributions, static visualiza-  Alternatively, the region might not be of constant height, but rather
tions such as small multiples and dynamic visualization like animation       vary in value, which means a 2D surface with a special spatial structure
have been widely used, and their effectiveness as has been extensively       that, nevertheless, induces a consistent change across draws, shown
studied for a variety of analysis tasks [2, 4, 6, 7, 11, 17, 36]. Robertson  in Fig. 2(A). In this paper, we are interested in the former, whereby
et al. [36] compared the effectiveness of small multiples and animation      a strongly correlated region gives similar values across draws. More
on trend visualization, and found that animation is fast and enjoyable       speciﬁcally, we want to investigate how human perceive this kind of
to humans for presentation of trends. At the same time, animation is         strongly correlated region on a distribution of 2D scalar ﬁeld, through
found to be less effective and accurate for the analysis of trend than       different visualization designs.
small multiples. They point out one possible reason behind this: if
humans are unfamiliar with the data, they do not know what part of              As previously discussed, numerous methods exist for extracting and
the data will be salient. A consequence is that they might focus on the      visualizing strongly correlated regions (c.f. Sec. 2.1). Alternatively,
wrong region throughout the animation. We anticipate similar problems        we may opt to show summary statistics concerning the data, e.g. the
to arise in 2D scalar ﬁeld distributions, a consequence of the rich and      mean ﬁeld, as well as per-location variance. However we eschew
varying 2D information across draws.                                         these visualization forms, and instead focus on simplicity in our study:
                                                                             directly show the data, as-is, via color-mapped scalar ﬁelds. If users can
   Brehmer et al. [7] further compared their effectiveness on trend          accurately make correlation judgments with such designs, this indicates
visualizations, limited to mobile devices with small displays. They          broader application of simple visualizations for analyzing complex data
advocated small multiples over animation since humans can identify           sources, calling into question the need for elaborate techniques.
the trend in less time with equal accuracy in most tasks, although they
are slightly less conﬁdent. They found that small multiples can better          Towards this end, we hypothesize three main data characteristics
help humans make detailed judgments on data such as angle or distance        of scalar ﬁeld distributions that will inﬂuence human perception of
between trails, which must rely on memory or visual cues instead             spatially correlated regions. The ﬁrst is the correlation strength: the
of eye movements during animation. However, for tasks requiring              higher the value, the more consistently humans will identify a region as
comparison across a full 2D display, animation yield better accuracy         being strongly correlated. Secondly, we hypothesize that the size of the
than small multiples, since it beneﬁts from shared coordinates rather        region is important. The larger the region, the easier it will be for hu-
than small multiples which use separate coordinates for individual plots.    mans to recognize correlation. The last factor is the discriminability of
For tasks related to identifying trajectory reversals, animation yield       the correlated region, namely the level of contrast with the background.
better performance than small multiples, which could be explained by         The higher the discriminability, the easier it should be for humans to
Gestalt principle of ’common fate’ in [30], that distractor items moving     recognize correlation.
cohesively in one direction are likely to be perceptually grouped.
                                                                                As for the visualization design, we are interested in comparing two
   Archambault et al. [2] compared the effectiveness of animation and        fundamental visualization types: small multiples and animation. Small
small multiples visualization of dynamic graphs, on helping human            multiples allows users to perform a detailed analysis on individual
gain understandings about the local(e.g. node degree changes; node           samples of the distribution. The design helps humans store detailed in-
appearance) and global(e.g. number of nodes; shortest path) properties       formation about individual draws, e.g. the existence or size of the region
of graph evolution over time. They found that small multiples seems to       with identical values, through visualization of individual plots, rather
perform better on topology-based tasks. This might be due to humans
having sufﬁcient time to read topological information in all time slices
at the same time. On the other hand, animation has signiﬁcantly higher
accuracy than small multiples when the inference tasks are related to
appearance of nodes or edges in the dynamic graph. This indicates that
the animated transitions between timeslices of dynamic graph is helpful
in inference tasks made along a temporal axis.

<a id="p003-b003"></a>

<!-- p003-b003 -->
3 BACKGROUND AND HYPOTHESIS

<a id="p003-b004"></a>

<!-- p003-b004 -->
In this section we discuss visualization design choices, those that sup-
port making inferences on spatial correlation for 2D scalar ﬁeld distri-
butions. We conclude with hypotheses about their effectiveness, which
serves as the basis for our study.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
ZHAO AND BERGER.: EVALUATING JUDGMENT OF SPATIAL CORRELATION IN VISUAL DISPLAYS OF SCALAR FIELD...                                                                      191

<a id="p004-b002"></a>

<!-- p004-b002 -->
than having humans store such information in memory [42]. In addition,      governed by a multivariate Gaussian. The mean parameter is ﬁxed to
a small multiples design leverages the human visual system’s ability        zero, while the covariance matrix, which we denote by Σ reﬂects all
to ensemble and contrast across different static representation [43] at     data characteristics:
the same time. This helps humans quickly identify commonalities and
differences across multiple draws, e.g. the maximal region that consis-                        Σi, j = exp −�xi − x j�2/σl2 + vi · v j,                           (1)
tently has identical values across draws. However, small multiples has
an inherent spatial alignment issue which may introduce error when          for row i and column j, corresponding to positions xi, x j ∈ R2 in the
humans are trying to compare the locations of regions across draws.
                                                                            domain of the ﬁeld, respectively. We break down the above equation in
   Regarding animation, as studied in many previous work about map
visualization and uncertainty visualization, animation of color maps is     the following.                                                      �2  /σ 2
a common way to convey draws from a 2D distribution. We consider
animation of color-mapped 2D scalar ﬁeld distribution as an instance of     Background         model.         The  term    exp(−�xi    −  x  j          l  )  is  intended
hypothetical outcome plots [19] (HOP), with each frame representing a
single sampled scalar ﬁeld from the distribution. Animation provides        to represent random background noise when taking draws from the
for a direct comparison across draws, in situ, without spatial alignment                             σ2
issues like small multiples, which may improve the accuracy of humans’      Gaussian.  The     term       is  the  length  scale,  controlling      for    the    similarity
perception about the location and size of the spatial correlated region.                               l
However, animation might lead humans astray, as it might be unclear         between pairs of points. As σl → 0, this gives a diagonal covariance
what to attend to in completing the task. Speciﬁcally, when human
are looking for a correlated region, they may be attracted to multiple      (excluding the foreground), and thus independence across positions.
regions due to the rich information stored in scalar ﬁelds. This is         Otherwise, the value of σl controls the level of dependence for two
different from 1D distributions [19] where human have a clear idea
about where to look during the animation. Since we do not allow             positions xi and x j in the domain. If their Euclidean distance is sufﬁ-
participants to replay the animation, they may choose a speciﬁc region      ciently large, relative to σl, then they will take on similar values when
which is likely to be the strongly correlated region after the ﬁrst few
frames, and focus their attentions on that region in subsequent frames      drawing samples.
to verify their assumptions. If humans attend to the wrong region at           Foreground model. We construct a vector v ∈ RN to determine the
ﬁrst, they will very likely obtain the wrong impression after watching
the animation. Moreover, animation may provide insufﬁcient time for         target region, namely, a spatial region in which all pairs of points have
humans to analyze and compare individual draws in detail, which might
make it hard to even recognize the target region of high correlation.       high covariance. Speciﬁcally, for a given index i with associated 2D
This is exacerbated when the correlation strength is low, the area of the
region is small, or the discriminability of the correlated region is low.   position xi, each entry of v is:

<a id="p004-b003"></a>

<!-- p004-b003 -->
In addition to visualization types, we are also interested in how the                       vi   =  σ2   exp    −(xi − s)T M(xi − s)         .                 (2)
color encoding of 2D scalar ﬁelds inﬂuences human judgment. Based
on previous work on the effects of color categorization on human                                         v
performance in discrimination tasks, we hypothesize that multi-hue
color scales will help humans better discriminate the target region of      When formed as an outer product vvT , and added to the covariance (c.f.
similar colors from the background, characterized as independence
across draws. Since multi-hue color scales tend to provide wider span       Eq. 1), draws from the distribution give the appearance of an ellipse
of hues for changes and variations, we want to investigate whether          at a speciﬁed region. Speciﬁcally, the vector s ∈ R2 is the center of
humans can ensemble the information provided by multi-hue color             the region, while the matrix M ∈ R2×2, M := QΛ2QT controls for the
scales across multiple draws, without exceeding their memory limit or
resulting in cognitive overload.                                            orientation (rotation matrix Q), as well as the lengths of the semi major
                                                                            & minor axes (entries on diagonal matrix Λ2). If the product vi · v j is
3.2 Hypotheses
                                                                            large, then their corresponding points xi and x j are more likely to be in
Based on the above discussion, we propose three hypotheses on how
different visualization designs will inﬂuence human perception:             the  interior  of  the  ellipse.  The  parameter  σ2       controls     for    the    inﬂuence

<a id="p004-b004"></a>

<!-- p004-b004 -->
(H1) Small multiples will give an improvement over animation in                                                              v
helping humans recognize strongly correlated regions in scalar ﬁelds.       of the foreground, relative to the background.

<a id="p004-b005"></a>

<!-- p004-b005 -->
(H2) Small multiples will introduce higher error in humans describ-         Once we have constructed the covariance matrix, we then derive
ing the strongly correlated region, in comparison to animation.             a correlation matrix via Σ¯ , and arrive at our scalar ﬁeld distribution
                                                                            p(v) = N (v|0, Σ¯ ). We use the correlation, rather than covariance, to
   (H3) Multi-hue luminance-varying color scale will make it easier
for humans to identify the existence of a spatially correlated region.      ensure that the scale of the values across draws is consistent. The

<a id="p004-b006"></a>

<!-- p004-b006 -->
These hypotheses inform the factors that underlie our experimental       visualization designs for our study display samples drawn from this
design, which we turn to next.
                                                                            distribution. We control for the factors of our data via the following:
4 EXPERIMENTAL DESIGN                                                                                                         σ2
                                                                            Correlation        strength.      The  parameter           represents   the       strength  of
4.1 Data generation                                                                                                             v
                                                                            correlation for the target region. For a sufﬁciently large value of σv2,
In generating stimuli for our study, we wish to control for (1) correla-    all pairs of points within the ellipse of our foreground model will have
tion strength, (2) the size of the target region, and (3) discriminability
of the target region from the background. Moreover, we wish to vary         a large covariance value, in comparison to pairs of points for which
(1) the shape of the target region, and (2) the location of the region,
to mitigate effects of recall in what participants should be looking for.   one point is inside of the ellipse, and the other is outside of the ellipse.
Towards theses goals, we represent a distribution of scalar ﬁelds as a
multivariate Gaussian. A scalar ﬁeld is represented as a discrete set       On the other hand, we wish to ensure that there is a smooth transition
of samples over a 2D domain, in practice a square regular grid with
ﬁxed spatial resolution s × s. We may thus ﬂatten this 2D grid of val-      between foreground and background, thus making less obvious the
ues to a vector, z ∈ RN with N = s · s, and it is this vector which is
                                                                            appearance of the ellipse. To achieve this, we adjust the diagonal

<a id="p004-b007"></a>

<!-- p004-b007 -->
matrix Λ2 such that for points xi at the boundary of the ellipse, their
                                                                            corresponding values vi are sufﬁciently small, approximately 0.1.

<a id="p004-b008"></a>

<!-- p004-b008 -->
Size (Shape length). The diagonal matrix Λ2 gives control on

<a id="p004-b009"></a>

<!-- p004-b009 -->
the size of the target region, e.g. the ellipse shape. Speciﬁcally, we

<a id="p004-b010"></a>

<!-- p004-b010 -->
associate size with the length of the minor axis of the ellipse – we

<a id="p004-b011"></a>

<!-- p004-b011 -->
denote this by λs =        Λ2 .   The  major   axis    is  assigned     a  random     value,

<a id="p004-b012"></a>

<!-- p004-b012 -->
11

<a id="p004-b013"></a>

<!-- p004-b013 -->
at most twice the length of the minor axis. This is done to introduce

<a id="p004-b014"></a>

<!-- p004-b014 -->
randomness in the presented shapes, and in turn suppress participants

<a id="p004-b015"></a>

<!-- p004-b015 -->
from memorizing the shape that they should be looking for.
                                                                               Discriminability. The length scale parameter σl, and the size pa-

<a id="p004-b016"></a>

<!-- p004-b016 -->
rameter λs, jointly represent the discriminability of the target region.

<a id="p004-b017"></a>

<!-- p004-b017 -->
We measure discriminability via the following ratio:

<a id="p004-b018"></a>

<!-- p004-b018 -->
a(σl , λs) = max(σl /λs, λs/σl ).                             (3)

<a id="p004-b019"></a>

<!-- p004-b019 -->
When a is close to 1, the spatial scale of the background model is
                                                                            comparable to that of the foreground target region. The target region
                                                                            will nevertheless remain distinct, since all pairs of points within the
                                                                            ellipse shape will take on similar values within a single draw (c.f. Fig. 2

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
192                                         IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p005-b002"></a>

<!-- p005-b002 -->
Background length scale                    region. For animation, we let participants provide their estimations of
                                                                                 frequency as a percentage from 0% to 100%. Although prior work has
                         0.01  0.1  0.1375                      0.175  0.275     shown the merits of counting [19], e.g. 10-in-100 times, users in our
         0.1                                                                     pilot studies found it more natural to express frequency as a percentage.
                                                                                 For small multiples, we let participants provide a count of how many
Size                                                                           images, within the display, contain a consistent target region that is
                                                                                 distinct from the background. This is contrast with the percentage
        0.175                                                                    framing of animation, as the number of images one can show in a small
                                                                                 multiples display is limited, and thus counting the number of images is
Fig. 3: We show draws from different 2D scalar ﬁeld distributions, giving        feasible to perform, and report. Given that each trial contains a target
different levels of discriminability for the target correlated region, relative  region of correlation, users might be tempted to always give an answer
to the background. Shown are 5 levels of the background length scale             of 100%. Yet the lowest level of correlation and discriminability gives
[0.01, 0.1, 0.1375, 0.175, 0.275], and 2 levels for size of the target region    visualized ﬁelds for which the target region is very difﬁcult to observe.
[0.1, 0.175]. When both of these are equal (0.1 or 0.175), then the level        Thus we decided that these trials would inhibit such pathological cases,
of discriminability is smallest, making the target region challenging to         and from the collected data, no participants answered with exclusive
recognize. In contrast, a small length scale (0.01) gives rise to high-          100% frequencies.
frequency noise, and thus eases recognition of the target region.
                                                                                    Task 2: description. In the task of recognition, although partici-
top row), in contrast with the background model giving noise of a                pants might be conﬁdent in reporting a strongly correlated region, it
limited set of spatial frequencies (c.f. Fig. 2 bottom row).                     is possible that what they perceive is incorrect, e.g. the actual target
                                                                                 region differs from what they perceive. Thus, for our second task we
   To better illustrate the factors of size and discriminability, in Fig. 3      wish to measure the accuracy of participants in describing the region
we show draws from different distributions that vary by background               that they perceive. For each trial in our study, upon conclusion of the
length scale σl (columns) and target region size λs (rows), holding              visual display, we show a blank canvas in place of the visualization.
ﬁxed correlation strength. For a sufﬁciently small σl, we ﬁnd that the           We then let participants brush, on this blank canvas, the target region
background model gives rise to high-frequency noise, for which we                of high spatial correlation. A single click of the brush gives a small, 5
expect the target region should be easy to recognize. On the other hand,         pixel-radius region of values varying between 0 and 1, where the values
when σl and λs are equal, e.g. either 0.1 or 0.175, then the frequency           smoothly decay away from the center according to a Gaussian function.
content of the noise will be compatible with the ellipse shape, thus             If a participant does not manage to ﬁnd any spatial correlated region
making it more difﬁcult to discriminate the target region.                       during their observation, they may specify that they “have not seen any
                                                                                 pattern”, without providing their frequency estimations or brush.
   Based on pilot studies, we decided that 2 levels for size λs (0.1,
0.175), and 5 levels of background length scale σl (0.01, 0.1, 0.1375,              To measure the accuracy of the user’s brush, we wish to quantify the
0.175, 0.275) allow us to study a variety of distributions that vary in dif-     spatial alignment between the user-speciﬁed region, and the ground-
ﬁculty level. To mitigate memorization of the target region across trials,       truth region. We consider two metrics for alignment: the intersection-
we randomize the center position of the ellipse (s) and the orientation          over-union metric (IoU), and the parameters corresponding to an afﬁne
(Q). The correlation strength is set to 4 levels (1.5, 2, 2.5, 3).               transformation designed to explicitly align the regions.

<a id="p005-b003"></a>

<!-- p005-b003 -->
4.2 Visual encodings of scalar ﬁelds                                                IoU. To compute IoU, we ﬁrst need to convert both the user’s brushed
                                                                                 region, and the target correlated region, into binary masks, where 1
For the color encoding of scalar ﬁeld distributions, we choose “Viridis”         indicates foreground, and 0 indicates background. As the user’s brushed
and “Blues” as representatives for multi-hue and single-hue luminance-           region is continuous, we binarize it by converting all values to 1 whose
varying color scales, respectively. Given a range of values, the Blues           brushed values exceed 0.2, and 0 otherwise. For the target region, we
color scale will vary the intensity of blue from light blue for a small          ﬁnd that a size-dependent threshold is necessary to obtain masks that
value, to dark navy for a large value. Viridis spans a range of hues, tran-      are consistent with the color maps. Speciﬁcally, we convert all values
sitioning smoothly from dark purple and blue at the low end, through             of Eq. 2 to 1 if they exceed 0.7 for size of 0.1, and exceed 0.99 for size
green and yellow, to bright yellow at the high end.                              of 0.175, and 0 otherwise. We then take the user’s binarized region,
                                                                                 denoted H, and the binarized ground truth, denoted G, and compute:
   These choices are motivated by prior work that has studied the
use of color scales that vary in hue for encoding quantitative data.                                     IoU = ∑ (H · G) , (4)
A conventional color design for quantitative data is one that strictly                                           ∑ H + ∑ G − ∑ (H · G)
varies in luminance, in particular for resolving details and emphasizing
contrast [45], both important aspects of our designed task. The Blues            where the sum is over all locations in the image.
and Viridis color scales are both designed to be perceptually uniform               Afﬁne transformation. As previously discussed in Sec. 3, we an-
in luminance, and so one might not expect variations in hue to offer
any additional cues to the user. Yet prior work has shown the effects            ticipate that a small multiples display will result in higher error for
of multi-hue color scales on color [24] and pattern [35] discrimination.         participants in describing the region, due to issues of spatial misalign-
Our setting is distinct in that users must aggregate multiple views to           ment. This should manifest as higher IoU, despite the fact that the
make a judgment, and so it is unclear whether these prior studies are            participant might have accurately recognized the target region. To
entirely predictive of the effects of multi-hue versus single-hue color          counter issues of spatial misalignment, we explicitly align the user’s
scales.                                                                          brushed region with the ground-truth. Speciﬁcally, for the binarized
                                                                                 target region, we ﬁnd the afﬁne transformation that best matches the
4.3 Design of tasks                                                              user’s binarized brushed region. We decompose an afﬁne transforma-
                                                                                 tion into (1) a translation, (2) an isotropic scaling, and (3) a rotation.
Our study aims to test how well participants can recognize a spatially           We perform a dense grid search over these three parameters, and select
correlated region. Moreover, if they do recognize the region, we further         the combination of parameters whose IoU with the brushed region is
aim to measure the accuracy of their description of the region.                  highest. We use these parameters as a way to better explain the cause
                                                                                 for high IoU, e.g. whether a user is accurately perceiving the scale of
   Task 1: recognition. We have designed a task to let participants pro-         the object, and only incurring error in its location.
vide an estimation of how frequently they notice the spatially correlated
                                                                                 4.4 Interface Design

<a id="p005-b004"></a>

<!-- p005-b004 -->
For the animation and small multiples conditions, there are a number of
                                                                                 important parameters that need to be set, namely the duration of time

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
ZHAO AND BERGER.: EVALUATING JUDGMENT OF SPATIAL CORRELATION IN VISUAL DISPLAYS OF SCALAR FIELD...  193

<a id="p006-b002"></a>

<!-- p006-b002 -->
for which the visualization is shown, the number of ﬁelds to display,        5 RESULTS AND FINDINGS
and speciﬁc to animation, the frame rate. We adopt the following
principle in choosing parameters: we aim to maximize the respective          In this section, we present our ﬁndings from two aspects. First, we study
strengths of the different visualization conditions, given a limited time    how visualization design, and data characteristics of the scalar ﬁeld
window to complete the task. To this end, for the animation condition,       distribution, inﬂuence the recognition of strongly correlated regions.
we ultimately settled on a frame rate of 6 frames per second (fps), and      Secondly, we study how such factors inﬂuence participant accuracy
animation time of 10 seconds. These parameters were determined via           in describing these regions. For the convenience of notation, in the
pilot studies. Speciﬁcally, we initially chose a frame rate of 10 fps,       following sections, we will denote visualization type as vis, color scale
but participants reported the animation was too fast to make accurate        as color, correlation strength as corr, length of the target region, namely
judgments, a consequence of the lack of ordering, and thus lack of           semi-minor axis of ellipse, as shape_l, and background length scale as
continuity, across draws. Moreover, we initially set the animation time      background_l.
to be 20 seconds, yet post-study, participants reported that they were
able to complete the task in a shorter amount of time. For each trial        5.1 Correlation recognition
we randomly sampled 30 scalar ﬁelds from a given distribution. We
replicated each sample twice and shufﬂed the sequence of all samples.        5.1.1 Model Design
The ﬁrst and last frame of the animation is set to a blank canvas. Once
users click on the Play button, they cannot pause the animation or slide     Since the estimation of frequency participants provided in each trial is
back and forth. Participants use a slider to report the frequency (0 -       a continuous variable ranging from 0 to 1, we employed a generalized
100%) with which they observed the region of spatial correlation. Once       linear mixed-effect model with beta regression to study what factors
the slider is set, participants then have the opportunity to brush over      – and factor combinations – are predictive of our response variable.
the blank canvas to specify where they believe the correlated region         Beta regression provides a ﬂexible way to model a bounded continuous
lies. If participants do not observe such a region, they do not need to      variable representing a proportion ranging from 0 to 1 (excluding 0 and
brush, and instead specify, via a button, they “have not seen any spatial    1). We transformed our response variable of frequency based via:
correlated region”.
                                                                                                 f req_ad just = f req × (n − 1) + 0.5 , (5)
   For the small multiples condition, we set the time duration to also be                                                       n
10 seconds, and thus participants across conditions spend equal time on
each trial. As in the animation condition, we show a blank canvas at the     in order to ensure the dependent variable excludes 0 and 1.
beginning and end of a trial, speciﬁcally in the top-left portion of the        We consider all possible interactions among all factors discussed
plot region, and users must complete the same tasks at the conclusion of
10 seconds. However, different from animation, we decide to show 10          in Section 4 in our initial model. We iteratively remove interactions
scalar ﬁelds, arranged in a 2 × 5 grid, randomized to inhibit participant    via backward model selection process, where we use the Bayesian
dependency on order. This choice has the limitation that data is not         information criteria as the basis for removal, favoring simple models
equivalent between conditions. If we ensure data is the same across          that still ﬁt well to observations. In the end, we obtain:
conditions, then in choosing a large number of ﬁelds (e.g. 30), this
plays to the strength of animation where we can easily show all such                      freq_adjust ∼ Beta(μ, φ )
data. However for small multiples this leads to an excessive number of                        logit(μ) = vis × shape_l + corr + color : corr
views to analyze and reconcile in a time-constrained setting, and recent
work gives evidence that large view count can impair performance [17].                                     + vis : color : shape_l
Conversely, a small number of ﬁelds (e.g. 10) makes the small multi-
ples design more manageable, yet we have few frames to display for                                         + shape_l : background_l
animation. In assigning a larger number of ﬁelds to animation than
small multiples, this ensures we are best utilizing both designs.                                          + shape_l : background_l : vis

<a id="p006-b003"></a>

<!-- p006-b003 -->
4.5 Study Procedures                                                                                       + shape_l : background_l : corr

<a id="p006-b004"></a>

<!-- p006-b004 -->
We conducted a 2 (visualization type, between) × 2 (color scale, be-                                       + (1 | user)
tween) x 4 (correlation strength, within) x 5 (background length scale,
within) × 2 (size, within) mixed-factors design for our study. We treat      In what follows, we list relevant effects for individual variable found
visualization and color scales as between-subjects factors to ensure         through our ﬁtted model, as well as interactions between variables.
consistent responses, and prevent comparative judgments across differ-
ent visual encodings. Participants complete a total of 40 trials, where      5.1.2 Results
we randomly generate a distribution of 2D scalar ﬁeld based on each
combination of (correlation strength, background length scale, shape         [shape_l; corr; shape_l × background_l] We ﬁrst start with data factors.
length) for each trial. The position and orientation of the ellipse for the  As shown in Figure 4, we found that the correlation strength (χ2 =
target function of each 2D scalar ﬁeld distribution is randomly sampled      1062.0631, D f = 3, p < 10−5), shape length (χ2 = 6.5606, D f =
on the 2D domain. We shufﬂed the sequence of trials for each partici-        1, p = 0.010426) and discriminability of the strongly correlated re-
pant in order to inhibit user dependencies and bias on the sequence of       gion (χ2 = 732.7736, D f = 8, p < 10−5) all have signiﬁcant effects
trials.                                                                      on self-reported frequency. The higher the correlation strength, the
                                                                             more likely participants can recognize the strongly correlated region.
   Participants were recruited through Proliﬁc, and completed the study      Moreover, the larger the length of the target region, or higher level of
remotely via a hosted website. We recruited 88 participants in total, and    discriminability, the easier it is for participants to recognize the target
assigned 22 participants to each combination of between subject factors.     region. This is independent of visualization design.
This study has been approved by the Institutional Review Board (IRB)
at the authors’ institution. We provide instructions and qualiﬁcation           [color × corr] In considering the color scale, we ﬁnd an interaction
test before the main study. In the instructions, we describe the task that   with correlation strength. More speciﬁcally, as shown in Fig. 5 (left)
participants are expected to complete, and provide participants with a       participants tend to recognize the existence of the target region (χ2 =
qualiﬁcation test across 2 trials that we determined to contain regions      14.4865, D f = 4, p = 0.005894) more frequently when the scalar ﬁeld
of high spatial correlation. Participants must successfully complete         distribution is visualized using Viridis color scale, compared to Blues
the qualiﬁcation to take part in the study. Pilot studies suggested that     color scale, but only when the correlation strength is relatively low,
our full study – instructions, qualiﬁcation, and 40 trials – required        such as 1.5 and 2.
approximately half an hour to complete.
                                                                                [vis × shape_l] Inspecting visualization type, we ﬁnd a signiﬁcant
                                                                             interaction with shape length (χ2 = 33.5110, D f = 1, p < 10−5). Using
                                                                             estimated marginal means, we ﬁnd no difference between the effects of
                                                                             small multiples or animation on recognition when the shape length is rel-
                                                                             atively small (0.1), as shown in Fig. 5 (right). However, when the shape
                                                                             length is relatively large (0.175), small multiples has a signiﬁcantly
                                                                             (odds.ratio = 0.61645, SE = 0.0831, z.ratio = −3.59, p = 0.00033)
                                                                             higher effect on the response variable than animation.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
194  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p007-b002"></a>

<!-- p007-b002 -->
Fig. 4: We summarize results for recognition of correlation. A higher cor-     Fig. 6: We show a summary of 3-way interactions between correlation
relation strength, or level of discriminability, helps participants recognize  strength, length of target region, and background length scale. We ob-
the existence of a strongly correlated region, regardless of visualization     serve the strongest effect of correlation strength when the ratio between
design.                                                                        shape length and background length scale (c.f. Eq. 3) is closest to 1,
                                                                               representative of a small level of discriminability.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Fig. 5: Our study reveals that recognition of correlation across different     5.2 Describing the correlated region – IoU
color scales is impacted by correlation strength (left) – the weaker the
correlation, the additional details in a multi-hue color scale (Viridis) aids  5.2.1 Model Design
in recognition. Moreover, we ﬁnd that small multiples leads to higher
recognition, but only when the shape length is large, suggesting that          We employed a linear mixed-effect regression model to study what
analyzing a set of juxtaposed views beneﬁts pattern recognition.               factors – and factor combinations – are predictive of spatial alignment,
                                                                               as measured through IoU. Similarly to Sec. 5.1, we considered all
   [corr × shape_l × background_l] We additionally ﬁnd interactions            possible interactions among factors in our initial model, and through
between correlation strength, shape length, and background length              reﬁnement we arrive at the following for our model:
scale (χ2 = 252.3033, D f = 27, p < 10−5). We ﬁnd that correlation
strength plays a stronger role when the discriminability level is low, as                         iou ∼ N(μ, σ 2)
shown in Fig. 6 Namely, when the strongly correlated region is less dis-                            μ = vis × shape_l + corr × shape_l
tinguishable from background, the consistency in the perceived pattern
(high correlation strength) becomes more relevant in recognition.                                         + shape_l : background_l

<a id="p007-b004"></a>

<!-- p007-b004 -->
[vis × shape_l × background_l] We further explored how discrim-                                        + shape_l : background_l : corr
inability level impacts recognition, and found a signiﬁcant interaction
between visualization type, shape length, and background length scale                                     + (1 | user)
(χ2 = 42.1022, D f = 8, p < 10−5). We analyze the result using esti-
mated marginal means, and ﬁnd that the small multiples design gives            5.2.2 Results
higher self-reported frequencies than animation. This is most prominent
when the discriminability level is highest, or when the length of the          [vis; vis × shape_l] We ﬁrst explore how the visualization designs
ellipse, and spatial scale of background noise, are similar (c.f. Eq. 3).      impact accuracy. We ﬁnd that the accuracy for animation is signiﬁ-
                                                                               cantly (χ2 = 16.6087, D f = 1, p = 4.594 × 10−5) more accurate than
   Discussion: our results highlight that, under certain conditions,           small multiples visualization. This veriﬁes our hypothesis (H2) re-
small multiples leads to higher recognition compared to animation (H1).        garding the inherent spatial alignment issues of small multiples. We
Speciﬁcally, the size of the ellipse becomes important, suggesting that        further ﬁnd interactions with visualization and shape length (χ2 =
a large region of correlation might be difﬁcult to rapidly perceive as         7.6138, D f = 1, p = 0.0058), in particular, we see a boost in accuracy
part of an animation, whereas with small multiples, participants have          for small multiples when the shape is larger (estimate = −0.0614, SE =
more time to analyze, and integrate, a set of views to help identify           0.00822, D f = 2877,t.ratio = −7.466, p < 0.0001); this effect is not
the region. Moreover, our results indicate that the Viridis color scale        found in animation. This indicates that spatial alignment is most pro-
can lead to higher recognition (H3), but only for the more challenging         nounced when the ground-truth region requires a high level of precision
scenario of lower correlation strength. A low correlation strength can         to accurately describe.
lead to low contrast between foreground and background across draws
from the distribution. A multi-hue color scale can offer more detail, e.g.        [shape_l × background_l × corr] Similar to the recognition sce-
color variation, gradient, and thus is likely supportive in recognizing        nario, for IoU-based alignment, we ﬁnd a signiﬁcant interaction be-
the target region, consistent with prior work [34, 35].                        tween shape length, background length scale, and correlation strength,
                                                                               please see Fig. 7 for a summary. In particular, for a low correlation
                                                                               strength, participant accuracy is reduced (χ2 = 44.9969, D f = 24, p =
                                                                               0.005830). We ﬁnd that the shape length impacts participant accu-
                                                                               racy – participants are less precise in their brush for smaller target re-
                                                                               gions. Moreover, the correlation strength impacts (χ2 = 44.9969, D f =
                                                                               24, p = 0.005830) participant accuracy, in particular, when the discrim-
                                                                               inability level is small. For example, when both shape length and
                                                                               background length scale are 0.175, participants have signiﬁcantly lower
                                                                               accuracy (estimate = −0.206, SE = 0.0305, D f = 2841.67,t.ratio =
                                                                               −6.7486, p < 10−5) when correlation strength is relatively low, e.g.
                                                                               1.5, compared to a high correlation strength, e.g. 3.5. In other words,
                                                                               when the strongly correlated region is not distinguishable compared
                                                                               to its background, correlation strength starts to play an increasingly
                                                                               important role in participant accuracy.

<a id="p007-b005"></a>

<!-- p007-b005 -->
Discussion: though we observe a reduction in performance for the
                                                                               small multiples condition, this needs to be understood in the context of
                                                                               IoU, as just one way to measure accuracy via position-wise alignment.
                                                                               As such this might not represent a user’s perception of the target region.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
ZHAO AND BERGER.: EVALUATING JUDGMENT OF SPATIAL CORRELATION IN VISUAL DISPLAYS OF SCALAR FIELD...  195

<a id="p008-b002"></a>

<!-- p008-b002 -->
Fig. 7: We show the accuracy of participants in describing the region,     Fig. 8: For the effect of translation misalignment in describing the target
measured in terms of IoU, summarized over all visualization conditions.    region, this is most pronounced when the correlation strength is smallest,
We ﬁnd (1) participants are less precise when the target region is small,  and the discriminability level is smallest.
and that (2) discriminability impacts performance, especially when the
correlation strength is low.                                               Fig. 9: We ﬁnd that small multiples consistently leads to higher mis-
                                                                           alignment, as measured by the translational component of an afﬁne
In observing a small multiples arrangement, a participant might form a     transformation between regions. This effect is consistent across the
good conception of the region, yet the necessity to aggregate multiple     different factors of the data.
views can lead to imprecision in specifying the region within just a
single view. The consequences of this imprecision are less clear, as
the speciﬁed region could be: (1) off by a translation, (2) equivalent to
the target region upon application of a uniform scaling, or (3) equiva-
lent, under a rotation. To address these matters, we estimate an afﬁne
transformation – one that is restricted to uniform scalings – to best
transform the target region to the user’s brushed region. We then extract
the translation, scaling, and rotation of each transformation, and use
each of these as dependent variables in building a predictive model.

<a id="p008-b003"></a>

<!-- p008-b003 -->
5.3 Describing the correlated region – translation

<a id="p008-b004"></a>

<!-- p008-b004 -->
5.3.1 Model Design

<a id="p008-b005"></a>

<!-- p008-b005 -->
We employed a linear mixed-effect regression model to study what
factors – and factor combinations – are predictive of the translational
component of the afﬁne transformation. Speciﬁcally, the dependent
variable corresponds to the Euclidean norm of the translation vector.
Similarly to Section 5.2, we considered all possible interactions among
all factors in our initial model, and arrived at the following model:

<a id="p008-b006"></a>

<!-- p008-b006 -->
translation ∼ N (μ, σ 2)                                       Fig. 10: (Left) Small multiples visualization introduces signiﬁcantly larger
                       μ = vis + corr + shape_l : background_l             error in participants localizing the target region, compared with animation.
                                                                           (Right) The Viridis scale will make humans more sensitive to details in
                            + shape_l : background_l : vis                 the ﬁeld the compared with the Blues scale, and thus more conservative
                                                                           about strongly correlated region with consistent color.
                            + shape_l : background_l : corr
                                                                           5.4 Describing the correlated region – uniform scaling
                            + (1 | user)                                   5.4.1 Model Design
                                                                           Although the translational component of the afﬁne transformation gives
5.3.2 Results                                                              a deeper insight into misalignment, it might not be the only explanation
                                                                           of error. Thus we next turn to the scaling component of the transforma-
[corr; shape_l × background_l] As shown in Fig. 8, we found that cor-      tion. We employ a linear mixed-effect regression model to study what
relation strength (χ2 = 104.1071, D f = 3, p < 10−5) and the discrim-      factors – and factor combinations – are predictive of scale, giving:
inability of strongly correlated region (χ2 = 115.7455, D f = 8, p <
10−5) have signiﬁcant effects. The higher the correlation strength, the                      scale ∼ N (μ, σ 2)
more accurate participants are in estimating the region’s location. Simi-                        μ = color × corr + shape_1 × corr
larly, the easier to recognize the region in a single draw, as measured                                + shape_l : background_l
by level of discriminability, the higher the accuracy.                                                 + shape_l : background_l : corr
                                                                                                       + (1 | user)
   [vis ; vis × shape_l × background_l ; vis × corr] We ﬁnd that
small multiples resulted in signiﬁcantly (estimate = −0.0396, SE =
0.00868434, D f = 87.1158482,t.ratio = −4.5654638, p =1.627 ×
10−5) more error in terms of translation compared to animation. More-
over, this effect is present across both shape length, and background
length scale (χ2 = 21.6055, D f = 9, p = 0.01022), as shown in Fig. 9.
These results imply that translational misalignment plays a role in ex-
plaining position-wise misalignment, as measured by IoU. Therefore,
a participant’s impression of the target region might be accurate (e.g.
the shape), but their speciﬁed location of the region might be inaccu-
rate. We note that error due to translation is not distributed equally
across conditions. The translation increases as the difﬁculty of the task
increases, e.g. lower levels of correlation and discriminability.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
196  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p009-b002"></a>

<!-- p009-b002 -->
5.4.2 Results                                                                although small multiples can better help humans recognize the exis-
                                                                             tence of correlation, it suffers from an inherent spatial alignment issue,
In our previous analysis, we had found that the inherent spatial align-      and will introduce larger error to human perception and summary of
ment issues of small multiples results in signiﬁcantly more error in         the correlated region. Such a position-wise measure of misalignment,
how participants perceive the location of the target region. However,        however, does not reveal why such error exists. Through explicitly
we ﬁnd that that it does not result in poor judgment on the size of the      ﬁnding a transformation to align a target region with the user’s brushed
region. Nevertheless, we do ﬁnd scale to have an impact on [color].          region, we may decompose error along translation, uniform scaling, and
As shown in Fig. 10 (right), we ﬁnd Viridis not only better helps par-       rotation. Under this perspective, we ﬁnd that small multiples largely
ticipants recognize the existence of strongly correlated region, as we       introduces errors in the location of the correlated region in comparison
discussed in Section 5.1, but also leads participants to underestimate       with animation, instead of the region’s orientation or size. This implies
(emmean = 0.937, SE = 0.0197, D f = 86.083) the size of the strongly         that the higher recognition in small multiples is not merely an illusion,
correlated region. Analogously, the Blues color scale leads partic-          but rather, participants accurately perceive the target region, and only
ipants to overestimate (emmean = 1.043, SE = 0.0197, D f = 86.66)            incur error in precisely localizing the region. Moreover, this decom-
the size of the strongly correlated region. As the transformation maps       position further highlights effects in color, revealing that the Viridis
the target region to the brushed region, a value larger than 1 indicates     color scale leads participants to underestimate size, in comparison to
overestimation, while a value less than 1 indicates underestimation.         the Blues color scale. This demonstrates a trade-off in correlation
                                                                             recognition: although the additional details in Viridis likely leads to
   [color × corr] We ﬁnd that the Blues color scale leads to less error      higher recognition of the target region, it comes at a cost of making
in scale compared to Viridis, for all levels of correlation strength except  overly conservative estimates in describing the region.
the lowest. This ﬁnding veriﬁes our hypothesis (H3) that multi-hue and
single-hue luminance-varying color scales indeed result in varying per-      6.1 Limitations and future work
ception of correlation in 2D scalar ﬁeld distributions. The more details
and contrast offered in a multi-hue color scale might lead participants      We acknowledge several limitations with our work. Our study is a
to be overly conservative in identifying a constant region of color.         ﬁrst step towards evaluating perceptual judgments of spatial correlation
                                                                             in 2D scalar ﬁeld distributions. As such, we limit the task to the
5.5 Describing the correlated region – rotation                              simplest kind of correlation pattern, where the correlated region is
                                                                             distinguished by having a constant value within a single draw. In
Lastly, we utilize the estimated rotational component of the afﬁne           relaxing this condition towards more complex correlation patterns (c.f.
transformation as a dependent variable, and employed a linear mixed-         Fig. 2-top), we believe our experimental design can serve as a basis
effect regression model to study if visualization types or color scales      for future studies. An additional factor in limiting our experimental
will inﬂuence human judgment. Through an iterative backward model            design is the consideration of just two color maps: Viridis and Blues.
selection and reﬁnement process, our resulting model indicated no            Although we believe these are representative of, respectively, multi-hue
signiﬁcant effects with respect to visualization type and color scale.       and single-hue luminance varying color scales, numerous other choices
This implies that the main effects of transformation are limited to          for sequential color scales exist, e.g. a fully desaturated color scale, or
translation (misalignment in small multiples) and a uniform scaling          using a rainbow-style color scale [34] to better emphasize details. We
(conservative estimation of shape in Viridis).                               note that our experimental design does not prohibit the study of such
                                                                             color scales, but rather, we precluded other color scales to reduce the
6 DISCUSSION                                                                 potential size of the study.

<a id="p009-b003"></a>

<!-- p009-b003 -->
In this work we investigated the perception of correlation within 2D            Furthermore, we found it necessary to manually set a number of
scalar ﬁeld distributions. We contributed a user study to explore the        parameters between visualization conditions. As discussed in Sec. 4.4,
effectiveness of different visualization types, namely animation-based       parameters were set to maximize the respective strengths of both vi-
displays and small multiples displays, as well as different color scales,    sualizations, given a limited time budget to complete the task. A
namely multi-hue and single hue color ramps. Through our data factors        consequence, however, is that the conditions are assigned different
– correlation strength, discriminability level – and different types of      data. If we relaxed the time constraint, it would be possible to address
judgment collected by participants – recognition of correlation, describ-    this limitation, as we could allow for users to casually browse a large
ing the region of correlation – our study revealed a number of ﬁndings       gallery of views in the small multiples design, potentially with the
that we summarize and elaborate on below.                                    aid of scrubbing interaction tools. Ultimately we opted against this
                                                                             experimental design as the increased ﬂexibility could introduce high
   We ﬁnd that even for weakly correlated distributions, participants        inter-participant variability. Furthermore, we decided on a simple way
can recognize the existence of correlation in around 31.8 ± 2.27% of         to display animated frames, whereas smooth inter-frame transitions
times through animation displays, and 37.7 ± 2.45% through small             could have potentially eased the task difﬁculty.
multiple displays. As for the highest correlation strength (noise =
3), participants can recognize the existence of correlation in around           Beyond addressing the aforementioned limitations, we see a number
77.3 ± 1.84% of times through animation, and 80.6 ± 1.64% of times           of directions for future work. We intend to expand our data generation
through small multiples. These ﬁndings suggest that simple and direct        framework towards more realistic settings. At the moment, we chose
displays of 2D scalar ﬁeld distributions have the ability to support         simple shapes for the target region – ellipses – to more easily control
visual analysis of such data. This stands in contrast with other, more       for the factor of shape. However, for ecological validity, shapes that are
complex visualizations based on derived spatial features, which might        more reﬂective of real-world correlated regions should be considered,
not be strictly necessary for analysis.                                      e.g. correlation structures found in climate-based simulation ensem-
                                                                             bles. Our method of controlling for shape, namely speciﬁcation of
   In addition, we ﬁnd a small multiples display can better help par-        the covariance matrix of a Gaussian, does not inhibit the speciﬁcation
ticipants recognize correlation in comparison to animation, provided         of more complex shapes, but rather, an adjustment to our foreground
the strongly correlated region is sufﬁciently large. For such large target   model. Moreover, although our study was limited to the use of color
regions, we hypothesize that the time constraints of animation can lead      maps, we plan to investigate other forms of scalar ﬁeld visualizations.
to uncertainty in participants on whether some observed views consist        Speciﬁcally, contour-based visualizations can give another perspective
of a coherent, recognizable region. In contrast, small multiples displays    on correlation, whether shown directly, or aggregated in a single view,
give users the time to analyze individual draws, and in turn relate and      e.g. as in contour box plots [46].
ensemble the information. In isolation, one view might not appear to
contain the target region, but when integrating the remaining views,         REFERENCES
one might be able to ﬁnd commonality in visual patterns and arrive at a
different conclusion.                                                         [1] Visualizing summary statistics and uncertainty. In Computer Graphics
                                                                                   Forum, vol. 29, pp. 823–832. Wiley Online Library, 2010. 3
   We further investigated how different visualization designs inﬂuence
the accuracy of their perception of correlated regions. For example,

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
ZHAO AND BERGER.: EVALUATING JUDGMENT OF SPATIAL CORRELATION IN VISUAL DISPLAYS OF SCALAR FIELD...  197

<a id="p010-b002"></a>

<!-- p010-b002 -->
[2] D. Archambault, H. Purchase, and B. Pinaud. Animation, small multiples,               user-centered visualizations of uncertainty in everyday, mobile predictive
      and the effect of mental map preservation in dynamic graphs. IEEE                    systems. In Proceedings of the 2016 chi conference on human factors in
      transactions on visualization and computer graphics, 17(4):539–552, 2010.            computing systems, pp. 5092–5103, 2016. 3
      3                                                                              [24] Y. Liu and J. Heer. Somewhere over the rainbow: An empirical assessment
                                                                                           of quantitative colormaps. In Proceedings of the 2018 CHI conference on
 [3] S. Banerjee, A. E. Gelfand, A. O. Finley, and H. Sang. Gaussian predictive            human factors in computing systems, pp. 1–12, 2018. 2, 5
      process models for large spatial data sets. Journal of the Royal Statistical   [25] D. J. MacKay et al. Introduction to gaussian processes. NATO ASI series
      Society Series B: Statistical Methodology, 70(4):825–848, 2008. 1                    F computer and systems sciences, 168:133–166, 1998. 2
                                                                                     [26] W. J. Maddox, M. Balandat, A. G. Wilson, and E. Bakshy. Bayesian opti-
 [4] R. Beecham, J. Dykes, W. Meulemans, A. Slingsby, C. Turkay, and                       mization with high-dimensional outputs. Advances in neural information
      J. Wood. Map lineups: Effects of spatial structure on graphical inference.           processing systems, 34:19274–19287, 2021. 2
      IEEE transactions on visualization and computer graphics, 23(1):391–400,       [27] V. A. Mateevitsi, M. E. Papka, and K. Reda. Science in a blink: Supporting
      2016. 1, 2, 3                                                                        ensemble perception in scalar ﬁelds. arXiv preprint arXiv:2406.14452,
                                                                                           2024. 2
 [5] N. Boukhelifa, C. R. Johnson, and K. Potter. Visualization and deci-            [28] T. Munzner. Visualization analysis and design. CRC press, 2014. 2
      sion making design under uncertainty. IEEE Computer Graphics and               [29] L. Padilla, M. Kay, and J. Hullman. Uncertainty visualization. 2020. 2
      Applications, 43(5):23–25, 2023. 2                                             [30] S. E. Palmer. Vision science: Photons to phenomenology. MIT press,
                                                                                           1999. 3
 [6] I. Boyandin, E. Bertini, and D. Lalanne. A qualitative study on the             [31] T. Pfaffelmoser and R. Westermann. Visualization of global correlation
      exploration of temporal changes in ﬂow maps with animation and small-                structures in uncertain 2d scalar ﬁelds. In Computer Graphics Forum,
      multiples. In Computer Graphics Forum, vol. 31, pp. 1005–1014. Wiley                 vol. 31, pp. 1025–1034. Wiley Online Library, 2012. 1, 2
      Online Library, 2012. 3                                                        [32] M. Pont, J. Vidal, J. Delon, and J. Tierny. Wasserstein distances, geodesics
                                                                                           and barycenters of merge trees. IEEE Transactions on Visualization and
 [7] M. Brehmer, B. Lee, P. Isenberg, and E. K. Choe. A comparative evaluation             Computer Graphics, 28(1):291–301, 2021. 2
      of animation and small multiples for trend visualization on mobile phones.     [33] S. M. Reckinger, M. R. Petersen, and S. J. Reckinger. A study of overﬂow
      IEEE Transactions on Visualization and Computer Graphics, 26(1):364–                 simulations using mpas-ocean: Vertical grids, resolution, and viscosity.
      374, 2019. 3                                                                         Ocean Modelling, 96:291–313, 2015. 1
                                                                                     [34] K. Reda. Rainbow colormaps: What are they good and bad for? IEEE
 [8] R. Bujack, T. L. Turton, F. Samsel, C. Ware, D. H. Rogers, and J. Ahrens.             Transactions on Visualization and Computer Graphics, 29(12):5496–5510,
      The good, the bad, and the ugly: A theoretical framework for the assess-             2022. 2, 7, 9
      ment of continuous colormaps. IEEE transactions on visualization and           [35] K. Reda and D. A. Szaﬁr. Rainbows revisited: Modeling effective col-
      computer graphics, 24(1):923–933, 2017. 2                                            ormap design for graphical inference. IEEE transactions on visualization
                                                                                           and computer graphics, 27(2):1032–1042, 2020. 2, 5, 7
 [9] K. Bykov, M. M.-C. Höhne, A. Creosteanu, K.-R. Müller, F. Klauschen,            [36] G. Robertson, R. Fernandez, D. Fisher, B. Lee, and J. Stasko. Effectiveness
      S. Nakajima, and M. Kloft. Explaining bayesian neural networks. arXiv                of animation in trend visualization. IEEE transactions on visualization
      preprint arXiv:2108.10346, 2021. 1                                                   and computer graphics, 14(6):1325–1332, 2008. 3
                                                                                     [37] J. Sanyal, S. Zhang, J. Dyer, A. Mercer, P. Amburn, and R. Moorhead.
[10] M. Correll and M. Gleicher. Error bars considered harmful: Exploring                  Noodles: A tool for visualization of numerical weather model ensemble
      alternate encodings for mean and error. IEEE transactions on visualization           uncertainty. IEEE transactions on visualization and computer graphics,
      and computer graphics, 20(12):2142–2151, 2014. 3                                     16(6):1421–1430, 2010. 1
                                                                                     [38] A. Sarma, S. Guo, J. Hoffswell, R. Rossi, F. Du, E. Koh, and M. Kay.
[11] M. Farrugia and A. Quigley. Effective temporal graph layout: A com-                   Evaluating the use of uncertainty visualisations for imputations of data
      parative study of animation versus static display methods. Information               missing at random in scatterplots. IEEE Transactions on Visualization and
      Visualization, 10(1):47–64, 2011. 3                                                  Computer Graphics, 29(1):602–612, 2022. 3
                                                                                     [39] S. Sellán and A. Jacobson. Stochastic poisson surface reconstruction.
[12] F. Ferstl, K. Bürger, and R. Westermann. Streamline variability plots                 ACM Transactions on Graphics (TOG), 41(6):1–12, 2022. 2
      for characterizing the uncertainty in vector ﬁeld ensembles. IEEE Trans-       [40] S. Srabanti, C. Veiga, E. Silva, M. Lage, N. Ferreira, and F. Miranda. A
      actions on Visualization and Computer Graphics, 22(1):767–776, 2015.                 comparative study of methods for the visualization of probability distri-
      2                                                                                    butions of geographical data. Multimodal Technologies and Interaction,
                                                                                           6(7):53, 2022. 1
[13] F. Ferstl, M. Kanzler, M. Rautenhaus, and R. Westermann. Visual analysis        [41] D. A. Szaﬁr. Modeling color difference for visualization design. IEEE
      of spatial variability and global correlations in ensembles of iso-contours.         transactions on visualization and computer graphics, 24(1):392–401, 2017.
      In Computer Graphics Forum, vol. 35, pp. 221–230. Wiley Online Library,              2
      2016. 1, 2                                                                     [42] J. J. Todd and R. Marois. Capacity limit of visual short-term memory in
                                                                                           human posterior parietal cortex. Nature, 428(6984):751–754, 2004. 4
[14] L. Harrison, F. Yang, S. Franconeri, and R. Chang. Ranking visualizations       [43] E. R. Tufte and P. R. Graves-Morris. The visual display of quantitative
      of correlation using weber’s law. IEEE transactions on visualization and             information, vol. 2. Graphics press Cheshire, CT, 1983. 4
      computer graphics, 20(12):1943–1952, 2014. 2                                   [44] K. Um, X. Hu, B. Wang, and N. Thuerey. Spot the difference: Accuracy
                                                                                           of numerical simulations via the human visual system. ACM Transactions
[15] S. Holalkere, D. Bindel, S. Sellán, and A. Terenin. Stochastic poisson                on Applied Perception (TAP), 18(2):1–15, 2021. 1
      surface reconstruction with one solve using geometric gaussian processes.      [45] C. Ware. Information visualization: perception for design. Morgan
      In Forty-second International Conference on Machine Learning, 2025. 2                Kaufmann, 2019. 5
                                                                                     [46] R. T. Whitaker, M. Mirzargar, and R. M. Kirby. Contour boxplots: A
[16] T. Höllt, A. Magdy, P. Zhan, G. Chen, G. Gopalakrishnan, I. Hoteit, C. D.             method for characterizing uncertainty in feature sets from simulation
      Hansen, and M. Hadwiger. Ovis: A framework for visual analysisof ocean               ensembles. IEEE Transactions on Visualization and Computer Graphics,
      forecast ensembles. IEEE Transactions on Visualization and Computer                  19(12):2713–2722, 2013. 1, 2, 9
      Graphics, 20(8):1114–1126, 2014. 1                                             [47] C. K. Williams and C. E. Rasmussen. Gaussian processes for machine
                                                                                           learning, vol. 2. MIT press Cambridge, MA, 2006. 1
[17] H. Hosseinpour, L. E. Matzen, K. M. Divis, S. C. Castro, and L. Padilla.        [48] J. Wilson, V. Borovitskiy, A. Terenin, P. Mostowsky, and M. Deisenroth.
      Examining limits of small multiples: Frame quantity impacts judgments                Efﬁciently sampling functions from gaussian process posteriors. In In-
      with line graphs. IEEE Transactions on Visualization and Computer                    ternational Conference on Machine Learning, pp. 10292–10302. PMLR,
      Graphics, 2024. 3, 6                                                                 2020. 2
                                                                                     [49] D. Zhang, E. Adar, and J. Hullman. Visualizing uncertainty in proba-
[18] J. Hullman, X. Qiao, M. Correll, A. Kale, and M. Kay. In pursuit of error:
      A survey of uncertainty visualization evaluation. IEEE transactions on
      visualization and computer graphics, 25(1):903–913, 2018. 1, 2

<a id="p010-b003"></a>

<!-- p010-b003 -->
[19] J. Hullman, P. Resnick, and E. Adar. Hypothetical outcome plots outper-
      form error bars and violin plots for inferences about reliability of variable
      ordering. PloS one, 10(11):e0142444, 2015. 1, 2, 3, 4, 5

<a id="p010-b004"></a>

<!-- p010-b004 -->
[20] H. Ibrekk and M. G. Morgan. Graphical communication of uncertain
      quantities to nontechnical people. Risk analysis, 7(4):519–529, 1987. 3

<a id="p010-b005"></a>

<!-- p010-b005 -->
[21] A. Kale, F. Nguyen, M. Kay, and J. Hullman. Hypothetical outcome
      plots help untrained observers judge trends in ambiguous data. IEEE
      transactions on visualization and computer graphics, 25(1):892–902, 2018.
      1, 3

<a id="p010-b006"></a>

<!-- p010-b006 -->
[22] M. Kay and J. Heer. Beyond weber’s law: A second look at ranking
      visualizations of correlation. IEEE transactions on visualization and
      computer graphics, 22(1):469–478, 2015. 2

<a id="p010-b007"></a>

<!-- p010-b007 -->
[23] M. Kay, T. Kola, J. R. Hullman, and S. A. Munson. When (ish) is my bus?

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
198  IEEE TRANSACTIONS ON VISUALIZATION AND COMPUTER GRAPHICS, VOL. 32, NO. 1, JANUARY 2026

<a id="p011-b002"></a>

<!-- p011-b002 -->
bilistic graphs with network hypothetical outcome plots (nethops). IEEE
     Transactions on Visualization and Computer Graphics, 28(1):443–453,
     2021. 1, 3
