---
id: "gebauer2019uni"
title: "Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles"
source_file: "The Art of Uncertain Topoplots/papers/studies/gebauer2019uni.pdf"
source_sha256: "b294a3415f3c97f2dd125f6595066e7ba2ec49b08ed9021ca2903590b823a995"
extraction_format: 1
---

# Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
EuroVis Workshop on Trustworthy Visualization (TrustVis) (2019)
R. Kosara, K. Lawonn, L. Linsen, and N. Smit (Editors)

<a id="p001-b002"></a>

<!-- p001-b002 -->
Uni- and Multi-modal Uncertainty Visualization
                         in 2D Scalar Field Ensembles

<a id="p001-b003"></a>

<!-- p001-b003 -->
Eike Gebauer and Lars Linsen

<a id="p001-b004"></a>

<!-- p001-b004 -->
Westfälische Wilhelms-Universität Münster, Germany

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract
The aim of uncertainty-aware scalar ﬁeld visualization is to convey the most likely case, but also the uncertainty associated with
it. In scientiﬁc simulations, uncertainty can be modeled using an ensemble approach. Statistics are then drawn from the ensem-
ble outcome to compute the most likely case and its uncertainty. However, the statistical distributions do not necessarily need
to be uni-modal. We present an approach to visualize uncertain 2D scalar ﬁelds that extends existing uni-modal distributions
based on colored heightﬁelds and 2D glyphs to multi-modal ones. We compare the approaches by conducting user experiments
for both the uni- and multi-modal case.

<a id="p001-b006"></a>

<!-- p001-b006 -->
1. Introduction                                                        2. Related Work

<a id="p001-b007"></a>

<!-- p001-b007 -->
Uncertainty in physical simulations is commonly captured by gen-       Early attempts to visualize uncertainty in 2D scalar ﬁelds are based
erating multiple simulation runs forming an ensemble. In partic-       on color coding mean and standard deviation by heights and/or
ular, when using a Monte Carlo approach one tries to sample            color. Potter et al. [PWB∗09] visualized the mean by color and
the uncertainty in the input parameters to map the uncertainty to      standard deviation by color in a juxtaposed view or by isocontours
the simulation outcome. Then, statistics can be computed from          or heights in the same view. Sanyal et al. [SZB∗09] encoded mean
the ensemble to estimate the uncertainties in the outcome. Early       as height and standard deviation by 1D glyphs or color. They per-
approaches for visualizing uncertainties from ensemble data pro-       formed a comparative study, but there was no clear winner. Re-
posed to use colored heightﬁelds to visualize mean and stan-           cently, Ristovski et al. [RGH∗19] proposed to use 2D glyphs that
dard deviation of 2D scalar ﬁeld ensembles from climate simu-          encode both mean and standard deviation. They compared their ap-
lations [PWB∗09, SZB∗09]. Colored heightﬁeld visualizations are        proach to juxtaposed views of color-encoded mean and standard
simple and, thus, were considered to be intuitive and easy to use.     deviation [PWB∗09] to document advantages of the glyphs. Juxta-
                                                                       posed views have the issue that it is difﬁcult to precisely investigate
   Many approaches have been proposed since to tackle uncertainty      corresponding locations in both views. Ristovski et al. [RGH∗19]
visualization in 3D scalar ﬁelds, e.g., [PRH10, PH10, PRW11], but      ruled out heighﬁeld visualizations [PWB∗09,SZB∗09] arguing that
most effective visual encodings still operate on 2D slices. Recently,  necessary interactions are not desirable in the clinical context to
Ristovski et al. [RGH∗19] proposed to use circular 2D glyphs to        which they applied their tool. In general though, it is worth inves-
encode uncertainty in 2D slices of 3D scalar ﬁelds. They also derive   tigating how their 2D glyphs compare to heightﬁelds, which we
the uncertainties as mean and standard deviation from simulation       investigate in this paper. Since the study by Sanyal et al. [SZB∗09]
ensembles, but in a medical context. Such slice-based approaches       had no clear winner, we decided to use color-coded heightﬁelds,
have the advantage over heightﬁelds that no occlusion and depth        which was also proposed by Potter et al. [PWB∗09]. Moreover, all
perception issues occur, i.e., no interaction is necessary to observe  these approaches assume uni-modal distributions of function val-
all visualized data.                                                   ues within the ensemble. We propose novel visualizations that ex-
                                                                       tend both approaches (colored heightﬁelds and 2D glyphs) to multi-
   For this paper, we re-implemented in a ﬁrst step the approaches     modal distributions.
of Sanyal et al. [SZB∗09] and Ristovski et al. [RGH∗19], see Sec-
tion 3, and performed a user study to evaluate their effectiveness        In this paper, we restrict ourselves to 2D scalar ﬁelds. Such
and interpretability, see Section 4. While both approaches restrict    2D scalar ﬁelds often occur in climate simulations, which we use
themselves to uni-modal uncertainty distributions, we propose ex-      as an application ﬁeld. Obviously, extensions to 3D scalar ﬁelds
tensions of both approaches to multi-modal uncertainty distribu-       are desirable. However, we argue that effective uncertainty visu-
tions, see Section 5. We also evaluate the extensions in a compar-     alizations in volume visualization, that allow for quantitative and
ative user study, see Section 6. For the evaluation, we apply our      not only qualitative estimations of uncertainty (cf. [SE17]), oper-
methods to climate simulation ensemble data.                           ate in 2D by using slices or clipping planes through the 3D vol-

<a id="p001-b008"></a>

<!-- p001-b008 -->
c 2019 The Author(s)
Eurographics Proceedings c 2019 The Eurographics Association.

<a id="p001-b009"></a>

<!-- p001-b009 -->
DOI: 10.2312/trvis.20191184                                            https://www.eg.org                                           https://diglib.eg.org

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
8  E. Gebauer and L. Linsen / Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles

<a id="p002-b002"></a>

<!-- p002-b002 -->
ume. Ristovski et al. [RGH∗19] follow this argumentation and only        σx, the three areas encode µx − σx (inner circle), µx (ring), and µx +
use 2D views, as quantiﬁcation is important for medical applica-         σx (outside the ring) by applying a perceptually uniform color map.
tions. Praßni et al. [PRH10] used 3D uncertainty visualizations, but     The idea behind this design is that the color variation within a glyph
decided to combine them with 2D views for quantitative assess-           represents the uncertainty, while the three colors mix perceptually
ments. Pöthkow et al. [PH10] and Pfaffelmoser et al. [PRW11] also        when zooming out and one perceives the mean color encoding µx,
used 3D visualizations, but they are most effective when combin-         see Figure 2 (mid). Figure 2 (right) shows a zoomed in version,
ing them with clipping planes, i.e., again operating on 2D views.        where the glyphs become visible.
Also, approaches that visualize ensembles by bands such as func-
tional [SG11], curve [MWK14], or contour box plots [WMK13]               4. Evaluation of Uni-modal Uncertainty Visualizations
are most effective on 2D slices. Thus, we argue that visualizing un-
certainty in 2D scalar ﬁelds should still be regarded as an important    In a ﬁrst experiment, we want to compare the two visual encodings
research task, as it is still the most effective way for visualizing 3D  presented in Section 3 assuming uni-modal distributions of function
scalar ﬁeld uncertainty.                                                 values.

<a id="p002-b003"></a>

<!-- p002-b003 -->
3. Uncertainty Visualizations for Uni-modal Distributions                Hypotheses. When providing scales for height values and for the
                                                                         color map legend (not shown in the ﬁgures), our hypothesis is
Given an ensemble of 2D scalar ﬁelds                                     that quantiﬁcation is more precise when reading heights than when
                    S := { fi : R2 → R, i = 1, . . . , n} .              reading values off a color map. Hence, we assume that means are
                                                                         more precisely read when working with heightﬁelds, while stan-
Then, the distribution of the ensemble’s function values at any posi-    dard deviation errors should not differ for the two approaches.
tion x ∈ R2 can be summarized by its statistical moments. In partic-     Moreover, we hypothesize that the interactions with the heightﬁeld
ular, when assuming a uni-modal non-skewed normal distribution,          would require more time to fulﬁll the analysis tasks and that the in-
the ﬁrst two statistical moments (mean and variance) describe the        teractions would make the users feel less conﬁdent that they found
distribution. We denote the mean of the ensemble S’s function val-       the right answer.
ues in x by
                                                                         Tasks. Common visual analysis tasks can be described as localiza-
                                     1n                                  tion, quantiﬁcation, and comparison. We have developed respective
                                                                         tasks for both mean and standard deviation. More precisely, the
                    µx := ∑ fi(x) .                                      six tasks can be listed as: (1/2) Localize the largest mean/standard
                                                                         deviation. (3/4) Read mean/standard deviation at a selected posi-
                                     n i=1                               tion. (5/6) Choose the larger mean/standard deviation among two
                                                                         selected positions.
Instead of the variance, one can also compute its square root, i.e.,
the standard deviation in x from the mean µx, which we denote by         Experiments. We selected 15 participants (4 female, age 22–26
                                                                         years with 2 outliers at age 57, no or corrected visual deﬁciencies)
   σx :=  1 n∑ ( fi(x) − µx)2 .                                          with no experience in uncertainty/ensemble visualization (7 partici-
                                                                         pants had experience with navigating in 2D/3D environments). We
          n i=1                                                          used two climate simulation data sets, where a sufﬁcient number
                                                                         of positions were pre-selected. Given the relatively low amount of
Assuming that the ensemble approximates the uni-modal non-               participants, we performed a within-subject study, i.e., all partici-
skewed normal distribution of an uncertain phenomenon, the mean          pants performed all tasks on both visualization methods. A counter-
µx represents the expected value in x, while the standard deviation      balanced design was chosen for the order of the visualization meth-
σx is a measure for the uncertainty in the expected value. In par-       ods. We assured that no task was performed on the same data twice.
ticular, if all ensemble members agree, i.e., fi(x) = µx for all i, the  For data sets we used multiple time steps of a climate simulation
standard deviation vanishes and there is no uncertainty.                 ensemble with n = 10 simulation runs. Before starting the experi-
                                                                         ments, the participants were given some time to familiarize them-
Colored Heightﬁelds. To visualize an uncertain scalar ﬁeld, one          selves with the visualizations and the analysis tasks and to ask
is primarily interested in observing the expected ﬁeld value, i.e.,      questions. The participants were told that we estimate errors and
the ensemble’s mean for all points x ∈ R2 within the domain of           record task execution times, where the primary goal was to fulﬁll
the scalar ﬁeld. An uncertainty-aware visualization then, in addi-       the tasks correctly. The task completion error is computed as the
tion, depicts the uncertainty in the form of the standard deviation at   absolute value of the differences between the correct and the cho-
all points x ∈ R2. We follow the colored heightﬁeld approach pre-        sen mean/standard deviation (for tasks 1–4) or as binary correctness
sented by Sanyal et al. [SZB∗09], where the mean is encoded by           values (tasks 5–6). Finally, the participants were also asked to ﬁll in
height and standard deviation by color. For color map generation,        a questionnaire after the tasks to rate their conﬁdence (on a 5-step
we follow the guidelines by Kovesi [Kov15]. Figure 1 shows an            Likert scale) in the reported results.
example. Obviously, due to occlusion and depth perception issues
multiple views are necessary to fully observe the encoded informa-       Analysis. To statistically analyze the outcome of the experiments,
tion.                                                                    we ﬁrst test the distributions for normality using the Shapiro-Wilk

<a id="p002-b004"></a>

<!-- p002-b004 -->
2D Glyphs. The 2D glyphs propsed by Ristovski et al. [RGH∗19]
have a circular shape (isotropic encoding) and use three areas (inner
circle, ring, outside the ring) for each glyph at a position x, see
Figure 2 (left). Instead of encoding mean µx and standard deviation

<a id="p002-b005"></a>

<!-- p002-b005 -->
c 2019 The Author(s)
                                                                         Eurographics Proceedings c 2019 The Eurographics Association.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
E. Gebauer and L. Linsen / Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles                                                        9

<a id="p003-b002"></a>

<!-- p003-b002 -->
Figure 1: Multiple views on colored heightmaps (height encodes mean, color encodes standard deviation) for uni-modal uncertainty-aware
2D scalar ﬁeld visualization. White areas represent land and have no data.

<a id="p003-b003"></a>

<!-- p003-b003 -->
Figure 2: (left) 2D glyph design illustrated for µx = 0.75 in top row and µx = 0.25 in bottom row with σx = 0, i.e., no uncertainty, in left
column, σx = 0.1 in mid column, and σx = 0.2 in right column. (mid) Zoomed-out and (right) zoomed-in view of 2D glyphs for uni-modal
uncertainty-aware 2D scalar ﬁeld visualization. White areas represent land and have no data.

<a id="p003-b004"></a>

<!-- p003-b004 -->
test. In case of normality, we perform a one-way ANOVA test for          5. Uncertainty Visualizations for Multi-modal Distributions
statistical signiﬁcance of the null hypothesis against p-value level
0.05. Otherwise, we apply the Wilcoxon signed rank test instead.         The visualizations presented above assume a uni-modal non-

<a id="p003-b005"></a>

<!-- p003-b005 -->
Results and Discussion. We ﬁrst present the error analysis results       skewed normal distribution of the function values fi(x) at a given
for the tasks involving the mean. Surprisingly, there was no sta-
tistical signiﬁcance for task 1 (p-value 0.76) or for task 3 (p-value    location x. Hence, it assumes that the mean is indeed the most likely
0.40). Only for task 5, the error is signiﬁcantly lower for the height-
ﬁeld visualization (p-value 0.0016). For other tasks, we did not ﬁnd     case. It could, however, also be that the function values fi(x) are
support for our hypothesis that heights are easier to read than col-
ors.                                                                     high for half of the simulation runs and low for the other half. The

<a id="p003-b006"></a>

<!-- p003-b006 -->
Next, we look into the error analysis results for the tasks involv-   mean µx would then be in between and would represent a value that
ing the standard deviation. Surprisingly at ﬁrst glance, the error was
signiﬁcantly higher for all tasks when using the 2D glyphs (task 2:      has never occurred in any of the simulation runs. Hence, the mean
p-value 0.019, task 4: p-value 0.000005, task 6: p-value 0.0016).
Hence, we reject the hypothesis that both visualizations would per-      would not be suitable to represent the ensemble in x. One could use
form equally well for reading standard deviation values. We assume
that the reason for this outcome is that the 2D glyphs are not explic-   the median instead of the mean to account for skewness, but the
itly encoding the standard deviation. Instead, the standard deviation
needs to be estimated as the difference between two colors, which        median would also not represent the ensemble well. Thus, a better
apparently is much more difﬁcult than just reading one color value.
                                                                         solution is to use a mixture model, i.e., the distribution is a mixture
   Finally, we look into task completion time and conﬁdence aver-
aged over all tasks. Indeed, the conﬁdence levels were much higher       of uni-variate distributions. Assuming as before non-skewed nor-
when using the 2D glyphs (p-value 0.009) such that we can con-
clude that the necessary interactions make the user less secure (hy-     mal  distributions,  we  use  a  Gaussian  mixture    model:  Let  N  (µ  j  ,  σ2   )
pothesis conﬁrmed). On the other hand, for the task completion
times there was no signiﬁcant difference (p-value 0.71, hypothesis                                                                                         j
not conﬁrmed). We believe that the reason may be that the zooming
interactions for the 2D glyph visualization (task 1/2) and the color     be a normal distribution with mean µ j and standard deviation σ j,
difference estimation (tasks 2/4/6) took some additional time.
                                                                         then a Gaussian mixture model with k modes is given by
 c 2019 The Author(s)
Eurographics Proceedings c 2019 The Eurographics Association.                                           k
                                                                                                                            2

<a id="p003-b007"></a>

<!-- p003-b007 -->
∑ α jN(µ j, σ j )

<a id="p003-b008"></a>

<!-- p003-b008 -->
j=1

<a id="p003-b009"></a>

<!-- p003-b009 -->
with weights α j. Given a distribution of function values fi(x) for
                                                                         i = 1, . . . , n, we ﬁt a Gaussian mixture model using the expectation
                                                                         maximization algorithm, cf. [LLBP12]. The expectation maximiza-
                                                                         tion algorithms assumes as an input the number of modes k, which
                                                                         is typically unknown. A common strategy is to execute the algo-
                                                                         rithm for different k and evaluate the quality of the ﬁt using an in-
                                                                         formation criterion such as the Bayesian or the Akaike information
                                                                         criterion. Despite the fact that only the Bayesian information cri-
                                                                         terion considers the number of samples n, the Akaike information
                                                                         criterion worked better in our experiments.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
10  E. Gebauer and L. Linsen / Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles

<a id="p004-b002"></a>

<!-- p004-b002 -->
Colored Heightﬁelds. The design space for extending the colored            Figure 3: 2D glyph designs for multi-modal distributions: (left)
heightﬁeld approach to multi-modal distributions is limited. Due           pie-chart glyph and (right) isotropic glyph for k = 2.
to the issue with juxtaposed views of ﬁnding corresponding lo-
cations, we rejected this option. Drawing multiple colored height-         mode at a selected position. Comparison task: (12) Choose the
ﬁelds with transparency in one view was considered an option, but          largest mean among all modes of two selected positions. The ex-
it quickly turned out to be impossible to read color values from the       periments were conducted as before with the same participants,
blended surface renderings. Hence, the only option that remained           same data sets, same set-up, and same protocol. The analysis was
was to follow the idea of using animations, which was already pro-         also conducted as before, only that now we have to compare three
posed in the early work by Lundström et al. [LPLY07] and picked            conditions. For more than two conditions, we applied the Friedman
up by Liu et al. [LLBP12]. While these approaches show anima-              test in case of no normal distribution. If it reported statistical signif-
tions of ensemble members respectively Gaussian mixture modes              icance, the Bonferroni-Dunn test was used as a pairwise post-hoc
in direct volume rendering, our goal is to explicitly encode mean          signiﬁcance test.
and standard deviation using the color heightﬁelds. Hence, we al-
ternate between the different modes for each location x indepen-              The results show that the errors for the three tested condi-
dently. Assuming a Gaussian mixture with k modes and weights               tions (animated heightﬁeld, two glyph designs) were approximately
α j, j = 1, . . . , k, for location x, we alternate through all modes and  equal among all tasks. No statistical difference was reported (p-
render the jth mode for a duration of α jC seconds, where C is the         values between 0.19 and 0.95). However, for both average conﬁ-
duration of one animation cycle. Obviously, if our algorithm only          dence (p-value 0.00000003) and average task completion time (p-
detects one mode for location x, i.e., if k = 1, there is no animation.    value 0.00002) the differences were strongly statistically signiﬁcant
                                                                           in favor of the glyph designs. The pairwise comparison between an-
2D Glyphs. When extending the 2D glyphs for multi-modal dis-               imated heightﬁelds and any of the two glyph designs also reported
tributions, we do not need to consider juxtaposition, animation, or        strong statistical signiﬁcance, whereas there was no signiﬁcant dif-
overlay. Instead, we can adjust the glyph design. We follow two            ference between the two glyph designs. Thus, we can conclude that
design choices. Since the weights α j sum up to one, they represent        the hypotheses that animated heightﬁelds lead to lower conﬁdence
percentages and we can generate a pie-chart design making use of           and higher timings were both conﬁrmed, while the hypothesis that
a visual encoding familiar even to novices. Thus, we cut the 2D            the animated heightﬁelds also produce higher errors was not sup-
glyphs into slices of size α j and ﬁll each slice independently with       ported.
the colors of the respective mode values µ j − σ j, µ j, and µ j + σ j as
in the uni-modal case, see Figure 3 (left) for a bi-modal case.            7. Conclusion

<a id="p004-b003"></a>

<!-- p004-b003 -->
Because the pie-chart design is not an isotropic encoding, we           We have extended existing approaches for uncertainty visualiza-
consider the alternative design choice of using concentric circles.        tions of scalar ﬁeld ensembles from uni-modal to multi-modal dis-
Since the modes are sorted by their mean, we can render the color-         tributions. We evaluated the approaches for both uni-modal and
coded means in that order using k rings. The width of the rings is         multi-modal cases. We have seen that heightﬁelds and glyphs per-
proportional to the weights α j. The circle in the middle shows the        form generally equal for the uni-modal case, where the glyph de-
color for value µ1 − σ1, while the area outside the rings shows the        sign had the disadvantage of not explicitly encoding standard devi-
color for value µk + σk, see Figure 3 (right). Thus, we produce an         ation (which can be considered a task formulation issue) while the
isotropic encoding at the expense of not showing the standard de-          heightﬁelds led to lower conﬁdence and higher completion times
viations of all modes. We consider this a suitable choice, as in the       presumably due to the interactions. For the multi-modal case, there
case of multiple modes, the means already reﬂect the distribution          was no difference in errors, but the animated heightﬁelds led to
well. On the other hand, introducing more rings for standard devi-         even lower conﬁdence and even higher completion times. No dif-
ation encoding would have made the glyphs rather complex, one              ference in the performance of the two glyph designs was found
may have confused means with means ± standard deviations, and              such that it depends on the speciﬁc application, which to pick, i.e.,
colors may not be sorted anymore due to overlap of neighboring             whether isotropy is more important or the encoding of all standard
modes.                                                                     deviations.

<a id="p004-b004"></a>

<!-- p004-b004 -->
6. Evaluation of Multi-modal Uncertainty Visualizations

<a id="p004-b005"></a>

<!-- p004-b005 -->
The evaluation of the multi-modal visualizations follows the same
approach as the one for uni-modal visualizations. Our hypothe-
ses are that animations induce a higher cognitive challenge, which
makes the task completion more cumbersome, leading to higher
errors, larger timings, and less conﬁdence. Moreover, we do not
expect any signiﬁcant difference in the results for the two glyph
designs. The tasks were adjusted to the multi-modal settings. Lo-
calization tasks: (7/8) Localize the smallest/largest mean among all
modes within a region of interest. Quantiﬁcation tasks: (9/10/11)
Read all means/largest mode/standard deviation of ﬁrst and last

<a id="p004-b006"></a>

<!-- p004-b006 -->
c 2019 The Author(s)
                                                                           Eurographics Proceedings c 2019 The Eurographics Association.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
E. Gebauer and L. Linsen / Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles  11

<a id="p005-b002"></a>

<!-- p005-b002 -->
References

<a id="p005-b003"></a>

<!-- p005-b003 -->
[Kov15] KOVESI P.: Good colour maps: How to design them. CoRR
   abs/1509.03700 (2015). 2

<a id="p005-b004"></a>

<!-- p005-b004 -->
[LLBP12] LIU S., LEVINE J. A., BREMER P., PASCUCCI V.: Gaus-
   sian mixture model based volume visualization. In IEEE Symposium
   on Large Data Analysis and Visualization (LDAV) (2012), pp. 73–77.
   doi:10.1109/LDAV.2012.6378978. 3, 4

<a id="p005-b005"></a>

<!-- p005-b005 -->
[LPLY07] LUNDSTRÖM C., PERSSON A., LJUNG P., YNNERMAN A.:
   Uncertainty visualization in medical volume rendering using probabilis-
   tic animation. IEEE Transactions on Visualization and Computer Graph-
   ics 13, 06 (Nov. 2007), 1648–1655. doi:10.1109/TVCG.2007.
   70608. 4

<a id="p005-b006"></a>

<!-- p005-b006 -->
[MWK14] MIRZARGAR M., WHITAKER R. T., KIRBY R. M.: Curve
   boxplot: Generalization of boxplot for ensembles of curves. IEEE
   Transactions on Visualization and Computer Graphics 20, 12 (Dec.
   2014), 2654–2663. URL: doi.ieeecomputersociety.org/
   10.1109/TVCG.2014.2346455, doi:10.1109/TVCG.2014.
   2346455. 2

<a id="p005-b007"></a>

<!-- p005-b007 -->
[PH10] PÖTHKOW K., HEGE H.-C.: Positional uncertainty of isocon-
   tours: Condition analysis and probabilistic measures. IEEE Transactions
   on Visualization and Computer Graphics, 99 (2010), 1–15. 1, 2

<a id="p005-b008"></a>

<!-- p005-b008 -->
[PRH10] PRASSNI J.-S., ROPINSKI T., HINRICHS K. H.: Uncertainty-
   aware guided volume segmentation. IEEE Transactions on Visualization
   and Computer Graphics 16, 6 (Dec. 2010), 1358–1365. 1, 2

<a id="p005-b009"></a>

<!-- p005-b009 -->
[PRW11] PFAFFELMOSER T., REITINGER M., WESTERMANN R.: Vi-
   sualizing the positional and geometrical variability of isosurfaces in un-
   certain scalar ﬁelds. Computer Graphics Forum 30, 3 (2011), 951–960.
   1, 2

<a id="p005-b010"></a>

<!-- p005-b010 -->
[PWB∗09] POTTER K., WILSON A., BREMER P.-T., WILLIAMS D.,
   DOUTRIAUX C., PASCUCCI V., JOHNSON C.: Visualization of un-
   certainty and ensemble data: Exploration of climate modeling and
   weather forecast data with integrated ViSUS-CDAT systems. Journal of
   Physics: Conference Series 180 (jul 2009), 012089. doi:10.1088/
   1742-6596/180/1/012089. 1

<a id="p005-b011"></a>

<!-- p005-b011 -->
[RGH∗19] RISTOVSKI G., GARBERS N., HAHN H. K., PREUSSER T.,
   LINSEN L.: Uncertainty-aware visual analysis of radiofrequency abla-
   tion simulations. Computers & Graphics 79 (2019), 24 – 35. doi:
   10.1016/j.cag.2018.12.005. 1, 2

<a id="p005-b012"></a>

<!-- p005-b012 -->
[SE17] SAKHAEE E., ENTEZARI A.: A statistical direct volume render-
   ing framework for visualization of uncertain data. IEEE Transactions on
   Visualization and Computer Graphics 23, 12 (Dec 2017), 2509–2520.
   doi:10.1109/TVCG.2016.2637333. 1

<a id="p005-b013"></a>

<!-- p005-b013 -->
[SG11] SUN Y., GENTON M. G.: Functional boxplots. Journal of
   Computational and Graphical Statistics 20, 2 (2011), 316–334. doi:
   10.1198/jcgs.2011.09224. 2

<a id="p005-b014"></a>

<!-- p005-b014 -->
[SZB∗09] SANYAL J., ZHANG S., BHATTACHARYA G., AMBURN P.,
   MOORHEAD R. J.: A user study to compare four uncertainty visualiza-
   tion methods for 1D and 2D datasets. IEEE Transactions on Visualiza-
   tion and Computer Graphics 15, 6 (2009), 1209–1218. 1, 2

<a id="p005-b015"></a>

<!-- p005-b015 -->
[WMK13] WHITAKER R. T., MIRZARGAR M., KIRBY R. M.: Con-
   tour boxplots: A method for characterizing uncertainty in feature sets
   from simulation ensembles. IEEE Transactions on Visualization and
   Computer Graphics 19, 12 (Dec. 2013), 2713–2722. doi:10.1109/
   TVCG.2013.143. 2

<a id="p005-b016"></a>

<!-- p005-b016 -->
c 2019 The Author(s)
Eurographics Proceedings c 2019 The Eurographics Association.
