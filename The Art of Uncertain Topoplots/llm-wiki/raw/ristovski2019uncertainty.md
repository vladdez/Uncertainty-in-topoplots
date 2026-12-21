---
id: "ristovski2019uncertainty"
title: "Uncertainty-Aware Visual Analysis of Radiofrequency Ablation Simulations"
source_file: "The Art of Uncertain Topoplots/papers/studies/ristovski2019uncertainty.pdf"
source_sha256: "0aa1a361fa0a2b307468d9b23dbfb85f25050f73d2c54b812c7b94f87793c28a"
extraction_format: 1
---

# Uncertainty-Aware Visual Analysis of Radiofrequency Ablation Simulations — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Computers & Graphics 79 (2019) 24–35

<a id="p001-b002"></a>

<!-- p001-b002 -->
Contents lists available at ScienceDirect

<a id="p001-b003"></a>

<!-- p001-b003 -->
Computers & Graphics

<a id="p001-b004"></a>

<!-- p001-b004 -->
journal homepage: www.elsevier.com/locate/cag

<a id="p001-b005"></a>

<!-- p001-b005 -->
Technical Section

<a id="p001-b006"></a>

<!-- p001-b006 -->
Uncertainty-aware visual analysis of radiofrequency ablation
simulations

<a id="p001-b007"></a>

<!-- p001-b007 -->
Gordan Ristovski a, Nicole Garbers a, Horst K. Hahn a,b, Tobias Preusser a,b, Lars Linsen a,c,∗

<a id="p001-b008"></a>

<!-- p001-b008 -->
a Jacobs University, Campus Ring 1, 28759 Bremen, Germany
b Fraunhofer Institute for Medical Image Computing MEVIS, Am Fallturm 1, 28359 Bremen, Germany
c Institute of Computer Science, Westfälische Wilhelms-Universität Münster, Einsteinstr. 62, 48149, Münster, Germany

<a id="p001-b009"></a>

<!-- p001-b009 -->
article info                     a b s t r a c t

<a id="p001-b010"></a>

<!-- p001-b010 -->
Article history:                 Radiofrequency (RF) ablation is a medical procedure for treating tumors by generating heat with RF cur-
Received 13 February 2018        rent using needle-like probes that are inserted into the tumor. During RF ablation the entire tumor shall
Revised 17 December 2018         be destroyed to avoid recurrence while keeping the destruction of surrounding healthy tissue minimal.
Accepted 17 December 2018        As the ablation area is affected by surrounding structures such as vessels, developing biomedical simula-
Available online 6 January 2019  tions that support treatment planning is an active research ﬁeld. The simulations assess the area based on
                                 patient-speciﬁc imaging data to lower the risk of under- or over-ablation. However, there are several sim-
Keywords:                        ulation parameters whose precise values are unknown. We capture and propagate these uncertainties by
Uncertainty visualization        deploying a stochastic simulation model and computing the uncertainties in the resulting ablation proba-
Medical visualization            bilities. We propose an uncertainty-aware interactive visual analysis system of the probabilities based on
                                 coordinated views of volume visualizations, a slice-based visualization of 2D uncertainty glyphs with a
                                 perceptually uniform color-coding, and parameter analysis plots. Using our interactive system, simulation
                                 experts can analyze the inﬂuence of their parameter choices on the ablation probabilities and their uncer-
                                 tainties. Moreover, our glyph encoding provides an inherent continuous level-of-detail approach during
                                 zooming interaction that makes it suitable for application in clinical settings. We apply our techniques
                                 to RF ablation simulations for liver tumor treatment and document their value within a controlled user
                                 study.

<a id="p001-b011"></a>

<!-- p001-b011 -->
© 2019 Elsevier Ltd. All rights reserved.

<a id="p001-b012"></a>

<!-- p001-b012 -->
1. Introduction                                                                     are completely ablated, but a minimum of healthy tissue is de-
                                                                                    stroyed as a collateral damage. Different applicator parameters and
    Radiofrequency (RF) ablation is an image-guided therapy for                     heating intensities inﬂuence the affected zone. Moreover, the vicin-
the treatment of dysfunctional tissues. Due to low collateral tis-                  ity of vessels creates a heat-sink effect. Therefore, computer as-
sue damage, low cost, and low complication rates, its usage has                     sistance in the form of patient-speciﬁc biomedical simulations of
become common practice in the treatment of tumors in liver, lung,                   the RF ablation procedure can support the doctors during treat-
kidney, or bone, where surgical resections are contraindicated [1].                 ment planning. They assess the simulation outcome to estimate
The treatment is done by percutaneous insertion of an RF applica-                   risk of under-ablation due to vascular cooling. Although the usage
tor in the tumor, through which an electric energy is induced. This                 of these simulations is not yet clinical routine, this is an active re-
leads to tumor tissue destruction by inductive heating. The treat-                  search area and various methods already exist to guide the doctors
ment is successful if the tumor area including a safety margin of                   towards making an optimal decision [3].
about 0.5–1 cm(cf., e.g., [2]) has been coagulated.
                                                                                        The outcome of the RF ablation simulations, however, depends
    For intervention planning, the doctors’ task is to choose opti-                 on various input parameters, the exact values of which are un-
mal position(s) for the RF applicator (constrained by accessibility)                known. Apart from the medical imaging errors that affect the cor-
and optimal ablation time such that the tumor (and safety area)                     rectness of the tissue segmentation results that are used as sim-
                                                                                    ulation input, it is, in particular, the biophysical material prop-
  ∗ Corresponding author at: Institute of Computer Science, Westfälische Wilhelms-  erties of the tissues that may vary signiﬁcantly between and
Universität Münster, Einsteinstr. 62, 48149, Münster, Germany.                      even within patients. Typically, average default values for biophys-
                                                                                    ical material properties taken from literature are chosen for the
     E-mail address: linsen@uni-muenster.de (L. Linsen).

<a id="p001-b013"></a>

<!-- p001-b013 -->
https://doi.org/10.1016/j.cag.2018.12.005
0097-8493/© 2019 Elsevier Ltd. All rights reserved.

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35  25

<a id="p002-b002"></a>

<!-- p002-b002 -->
Fig. 1. Perceptually uniform, visually scalable 2D glyphs encoding mean and standard deviation of radiofrequency ablation probabilities (left) compared to per-voxel proba-
bility distribution plots (right).

<a id="p002-b003"></a>

<!-- p002-b003 -->
simulations leading to a deterministic ablation result. In contrast,    still images shall convey all relevant information, where panning
we propose to use a stochastic simulation model, where we model         and zooming operations are widely accepted though. Thus, our
these environmental parameters [4] as random variables. They cap-       slice-based glyph visualizations can be used to convey the simu-
ture the uncertainty in the simulation’s input parameters and the       lation outcome to medical experts, where the uncertainty encod-
stochastic simulation computes how the uncertainty propagates to        ing reveals how much the medical experts can trust the simula-
the simulation output, see Section 3.                                   tion outcome. Hence, our approach can be used to communicate
                                                                        the simulation outcome to the medical experts and may make
    The stochastic simulation outputs a per-voxel probability distri-   it to clinical usage when simulations become an established part
bution of the temperature reached at each voxel. This temperature       in the clinical procedure.
serves as a basis to compute whether the tissue within the voxel
is ablated. However, this computation uses a model that assumes             We apply our visualizations to analyze simulations of RF ab-
thresholds, whose exact values are, again, uncertain. The temper-       lation of liver tumors, see Section 7, and evaluate our methods
ature distribution and the thresholds for computing ablation be-        with user studies, see Section 8. In a ﬁrst user study, we com-
come our control parameters [4]. We sample the control parameter        pare our glyph-based visual encoding to alternative approaches to
space to estimate their impact on the voxel ablation probability,       analyze how effective our method is in conveying the most likely
see Section 4. This step leads to an ablation probability distribu-     case and the amount of uncertainty. We decouple the tasks from
tion per voxel, cf. Fig. 1 (right).                                     the underlying RF ablation problem for more user inclusion, cf. [6].
                                                                        In a second user study, we test our interactive tool with simula-
    Our goal is to support simulation experts in analyzing the im-      tion experts. The traditional approach would be to run a deter-
pact of the simulation parameters on the ablation outcome. We           ministic simulation multiple times with different parameter set-
present an interactive visual analysis system that uses volume vi-      tings and compare the resulting scalar ﬁelds to estimate how much
sualization, slice-based uncertainty-aware visualization of the abla-   they differ [3]. We demonstrate that our tool can improve sim-
tion result, and parameter-space visualizations. The volume visual-     ulation parameter analysis when compared to the traditional ap-
ization provides the anatomical context of the affected area and its    proach. In a third user study, we tried to obtain informal feedback
surrounding structures. The slice-based view is the main compo-         from medical experts on the intuitiveness and usefulness of our
nent for analyzing the simulation outcome. It provides an overview      uncertainty-aware visualization approach of the ablation outcome
for the entire slice using a 2D glyph that encodes the most likely      to judge whether this could be used in clinical settings.
ablation outcome and its uncertainty. The parameter-space visual-
izations allow for a detailed analysis of the impact of an inspected        Our contributions can be summarized as capturing the uncer-
parameter on the result for a selected voxel. One may plot the ab-      tainties in RF ablation simulations and derive respective per-voxel
lation probability over varying parameter values or the probabil-       ablation probability distributions (C1), designing perceptually uni-
ity distribution, see Section 6. The user can interactively choose      formly colored glyphs with detail-on-demand that show the abla-
which parameter(s) to be analyzed and the glyphs are updated            tion mean and variation (C2), and providing an interactive visual
accordingly.                                                            analysis tool for the assessment of the impact of simulation pa-
                                                                        rameters on the resulting ablation likelihood and its uncertainty
    For the glyph design, several design goals were considered. The     (C3).
primary goal of the visualization of the ablation outcome is to re-
ﬂect the most likely case for each voxel. In the uncertainty-aware      2. Related work
context that we are aiming for, it should also reﬂect the uncer-
tainty of the outcome within each voxel. Finally, the glyph shall           Rieder et al. [3] visualize RF ablation simulation results by
scale visually. Here, we follow the idea that the visual encoding       proposing a traﬃc-light color map to distinguish ablated tumor ar-
provides an overview of the ablation outcome when looking at the        eas (including safety margin), unablated tumor areas, and ablated
whole slice, while proving more detail on demand when zooming           healthy tissue [7,8], but without considering uncertainty. They vi-
in to a local region of the slice [5]. Thus, our design choice was      sualize the data in 3D using color coding and contours. Similarly,
to use perceptually uniform color maps for encoding the ablation        we show the different probability zones (ablated, unablated, and
outcome and its uncertainty within a radial glyph, see Fig. 1 (left)    maybe ablated) in 3D, but we avoid showing any more informa-
and Section 5. It naturally provides a detail-on-demand rendering       tion in the volume renderer due to occlusion and show the details
with continuous levels of detail, as the colors within a glyph start    using 2D glyphs overlaid on the orthogonal slices instead. Bock
mixing perceptually when zooming out.                                   et al. [9] provide a similar system for deep brain stimulation inter-
                                                                        ventions, which is a related topic. Their volume visualizations use
    Our design also considers the usage in a clinical setting already.  similar rendering concepts as Rieder et al., but they also look into
When interviewing the medical experts about the requirements            uncertainty visualizations. Those, however, are decoupled from the
for uncertainty-aware visualizations in a clinical setting, there was
consensus that excessive interactive analyses are not desired and

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
26  G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35

<a id="p003-b002"></a>

<!-- p003-b002 -->
volume rendering in a separate non-spatial view, which is suitable      3. Stochastic simulation
for their purposes, but does not match our requirements.
                                                                            In order to visualize uncertainty, we ﬁrst need to esti-
    Ristovski et al. [10] presented a taxonomy on uncertainty in        mate/quantify the uncertainty. The uncertainty estimation is based
medical visualization. According to their taxonomy our uncertainty      on the outcome of the stochastic simulation. In this section we
visualization problem falls into the category of 3D discrete random     want to provide the necessary background information explaining
ﬁelds with numerical events. Such random ﬁelds have been visual-        how the uncertainty is modeled in the simulation, which parame-
ized outside the medical context using level-crossing probabilities     ters are introduced during the simulation, and how the uncertain
and visualizing uncertain isocontours [11,12]. However, such 3D vi-     output is generated from uncertain input.
sualizations are view-dependent and the variability between the
surfaces is only visible at the cross section [10]. As such, these vi-      Many approaches exist to simulate RF ablation to predict the
sualizations would not convey the ablation probability distribution     coagulation area and, thus, support the treatment planning and
of individual voxels and are, therefore, not suitable for our pur-      the optimization of the RF applicator placement [21]. Tungjitku-
poses. Uncertainty visualizations in the medical context often vi-      solmun et al. [22] investigated the effect of the presence of one
sualize segmentation outcomes in the form of random ﬁelds with          blood vessel and its distance to the electrode during RF the proce-
binary events [13] or categorical events [14,15] depending on the       dure by a 3D ﬁnite element method (FEM) analysis. This approach
number of segmentation classes used. These approaches visualize         was extended by using vessels that are automatically reconstructed
probabilities of belonging to a segmentation class, which is a dif-     from CT scans of an artiﬁcially created vessel [23]. Kroeger et al.
ferent and arguably easier task than visualizing the probability dis-   [24] also consider the effect of water evaporation from the cells
tributions we are facing. The work by Raidou et al. [6] is closest      at high temperatures. Calculating the ablation result is based on
to our approach despite addressing a different medical application,     several input parameters for which typically standard values are
namely radiotherapy response prediction. They use a color map on        chosen [25–27]. Rieder et al. [3] approximate and visualize the ab-
a 2D medical image slice to show the required radiation dose per        lation zone and the cooling blood ﬂow effect in areas close to the
voxel needed to destroy the tumor tissue. They add circles on top       applicator’s electrode for RF ablation at interactive rates. One can
of this to show the per-voxel variations. Hence, like us, they en-      interactively adjust the parameter settings, however, any given out-
code mean and variation per voxel. However, to our understanding,       put does not reﬂect what an effect a parameter change would have
the voxels do not depict an absolute value, but are data-dependent,     to it. The concept of including material parameter uncertainty us-
and between different data sets a circle of same size can show          ing generalized Polynomial Chaos was introduced by Altrogge et al.
different variations. The black circles may also make the underly-      [28] .
ing color diﬃcult to perceive when zoomed out. Our glyphs allow
for a natural detail-on-demand rendering that allows for perceiv-           Our RF ablation model is based on a system of partial differen-
ing means at any zoom level. Zhang et al. [16] also use glyphs to       tial equations (PDEs) consisting of the electric potential equation
show per-voxel variation, but they combine tensors from two dif-        and the time-dependent heat equation. Therefore, the model de-
ferent diffusion-weighted MRI images using a new tensor that en-        pends on the electrical and thermal properties of the tissues such
codes shape, scale, and orientation differences. Hence, they encode     as conductivity, heat capacity, and density. However, different tis-
values of different characteristics. Also, we want to avoid using 3D    sue types have different biological properties and even within one
glyphs due to inherent occlusion problems. Sanyal et al. [17] pro-      tissue type the values are not necessarily steady. There is both
posed 2D glyphs for the visualization of weather model ensem-           inter- and intra-subject variability of the properties and they even
ble uncertainty. However, the glyph design is conceptually different    depend on the current state of the tissue, e.g., the electrical con-
from ours. While Sanyal et al. are visualizing differences from the     ductivity depends on the temperature, the water content, and on
mean for each ensemble member, i.e., only the uncertainty, we are       the grade of destruction of the tissue [29]. The values used in sim-
visualizing the mean plus the uncertainty. The motivation behind        ulations are not patient-speciﬁc and are often based on ex-vivo
is that we want to convey the mean value at an overview level,          experiments of animal tissue. To account for this uncertainty, we
while providing the uncertainty only at a more detailed zoomed-         consider the biological tissue parameter not to have ﬁxed values
in level. We achieve that by using perceptually uniform color en-       but having a probability distribution. The PDE model is enhanced
coding, while Sanyal et al. use size to encode uncertainty for their    to a system of stochastic PDEs, which is used to propagate the un-
glyph design.                                                           certainty through the mathematical model to the output. As a re-
                                                                        sult, the resulting temperature ﬁeld is described by a probability
    In addition to conveying uncertainty, we also want to visually      distribution for each voxel.
analyze the impact of input parameters on the simulation outcome.
An overview on many different approaches on visual parameter                The probably easiest and most-known approach to handle un-
space analysis is given by Sedlmair et al. [4]. We borrow their ter-    certainty is the Monte Carlo approach. This sampling-based ap-
minology to characterize and describe our parameters. Within the        proach draws a large number of random samples and then runs a
medical application ﬁeld, Pretorius et al. [18] as well as Torsney-     deterministic simulation for each sample. It is easy to implement,
Weir et al. [19] propose methods for parameter space visualiza-         but has slow convergence. If the simulation model is complex, it
tion in image analysis. While they try to guide users towards areas     can be very time-consuming. Therefore, we use a stochastic FEM
that need reﬁnement and provide a visual overview of the param-         approach which needs more implementation effort but delivers re-
eters and their sampled values towards improving the segmenta-          sults faster. In the stochastic FEM the stochastic parameters (tissue
tion result, we want to convey how values are affected by parame-       properties, temperature) are represented by a polynomial chaos ex-
ter choices without aiming for correcting results. Brecheisen et al.    pansion. This non-sampling method describes the uncertain quan-
[20] present work in the context of ﬁber tracking from diffusion        tities as an expansion with deterministic coeﬃcients and random
tensor imaging data and notice that a small change in the param-        orthogonal bases. It was ﬁrst used for RF ablation simulations by
eter values of ﬁber-tracking algorithms can strongly affect the end     Altrogge et al. [28], but with a steady-state consideration. We ex-
results in the shape of the DTI ﬁbers visualized. They, therefore,      tended this model by using a time-dependent heat equation.
introduce a visualization tool that allows the user to visually ex-
plore how small variations in the parameters affects the end re-            For the basic concept of the implementation of stochastic PDEs
sult. However, their visualizations do not aggregate over parameter     and the polynomial chaos approach we refer to Preusser et al. [30].
settings to compute and encode uncertainties.                           The discretization of the resulting stochastic PDE system is done by
                                                                        a stochastic Galerkin method and piecewise multi-linear ﬁnite dif-
                                                                        ference schemes for random variables. The resulting temperature is

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35  27

<a id="p004-b002"></a>

<!-- p004-b002 -->
Fig. 2. Integrating the temperature PDF τ (left) results in CDF (right).       Consequently, the probability that a temperature T is reached
                                                                               within the considered voxel is given by
also given as a polynomial chaos expansion using Hermite polyno-
                                                                                   ∞
mials. We sample the polynomials to compute the expected value
                                                                                   τ (ξ )dξ = 1 − CDF (T ),
μ of temperature T at each voxel and its uncertainty in the form
of the standard deviation σ (assuming normal distribution), i.e., we             T
represent the simulation outcome for random variable ξ as
                                                                               since reaching a temperature means reaching any lower tempera-
τ (ξ ) = μ + σ ξ                                                          (1)  ture. For example, temperature A in Fig. 2 is reached with a prob-
                                                                               ability of 0.8, while temperature C is reached with a probability of
which is used for further computations and visualization.                      0.4. Given the CDF, we sample it at probability levels pi (horizontal
                                                                               lines in Fig. 2), determine the respective temperature value Ti for
4. Uncertainty-aware ablation computation                                      each sample CDF probability level pi (vertical lines in Fig. 2), com-

<a id="p004-b003"></a>

<!-- p004-b003 -->
The computation of whether the tissue within a voxel has been                  pute the CEM43 value vi = CEM43(Ti ) from the temperature value

<a id="p004-b004"></a>

<!-- p004-b004 -->
ablated or not is done by computing whether the thermal dose                   Ti for each sample, and aggregate the corresponding ablation prob-

<a id="p004-b005"></a>

<!-- p004-b005 -->
needed to destroy the cells has been reached [25,26]. The poten-               abilities Pabl (vi ) of all samples to obtain the ablation probability

<a id="p004-b006"></a>

<!-- p004-b006 -->
tial destruction of the cells is computed by the cumulative equiva-            distribution. For the sampling of the CDF, we capture the variation
lent minutes (CEM) that a temperature of 43◦C has been reached,                between the lower and upper quartile by equidistantly sampling
                                                                               between the 25% and 75% probabilities with a chosen step size
i.e., CEM43(T ) = tR(43−T ) where t is the time interval in minutes,           (by default set to 5%, which we experimentally found to be small
                                                                               enough). Fig. 2(right) sketches the sampling idea (not restricted
T is the temperature during time interval t, and R is the number               to the interval between the quartiles). Note that B − A = C − B be-
                                                                               cause of the non-linear shape of the CDF. If the uncertainty in
of minutes needed to compensate for a one-degree temperature                   the simulation output is low, then the temperature PDF is narrow
change either above or below the breakpoint (43◦C). Values for R
                                                                               (small σ ) and the temperature CDF is steep such that the samples’
have been determined empirically to be 0.72, if the temperature is
above 43◦C, and 0.13, if the temperature is below [27].                        temperature values almost coincide, leading to a narrow ablation
                                                                               PDF (as desired). The higher the uncertainties, the more the sam-
The determined CEM43 value can be compared against a                           ples’ temperature values vary, i.e., the wider the ablation PDF.

<a id="p004-b007"></a>

<!-- p004-b007 -->
threshold for a hard (binary) ablation decision. A soft decision can               Having computed the ablation probability distribution, we can

<a id="p004-b008"></a>

<!-- p004-b008 -->
be deployed instead by computing an ablation probability Pabl for              statistically determine the mean μabl and the standard deviation
                                                                               σ abl from the mean. Assuming normal distribution, we can de-
a CEM43 value v as                if v ≤ CEM43lb                               scribe the resulting ablation probability stochastically as π (ξ ) =
          ⎧                       if CEM43lb < v < CEM43ub                     μabl + σabl ξ .
          ⎪⎨0,                    if v ≥ CEM43ub
                 v − CEM43lb                                                       Sampling parameter space for uncertainty aggregation. The exam-
                                                                               ple above showed us how we can hide several environmental pa-
Pabl (v) = ⎪⎩CEM43ub − CEM43lb ,                                               rameters [4], representing the biophysical material properties, be-
                                                                               hind the stochastic simulation and result with one output control
               1 ,                                                             parameter [4], the temperature. We can then sample the feasible
                                                                               parameter values of the output at discrete locations and compute
It models a linear increase within the interval [CEM43lb, CEM43ub],            the ablation probabilities for each sample parameter value. The
where CEM43lb represents a lower bound, below which there is                   resulting set of values leads to a probability distribution for ev-
certainly no ablation, and CEM43ub represents an upper bound,                  ery voxel, that captures the ablation probability and the uncertain-
above which ablation is certain, Although the critical CEM43 that              ties stemming from the hidden environmental parameters. Assum-
needs to be reached is widely accepted as 340min (threshold for                ing normal distribution, the smaller the standard deviation is, the
hard decision), it has quite signiﬁcantly different error bounds with          more certain we are of the result, and the bigger it is, the more
an upper bound of 1000 min and a lower bound of 100min [27].                   variation there is between the possible output values. Therefore,
                                                                               we capture the per-voxel uncertainty associated with the mean
    Computing the ablation probability for the expected temper-                probability as the standard deviation of the PDF.

<a id="p004-b009"></a>

<!-- p004-b009 -->
ature value (T = μ) of a voxel provides us with the probability                    Of course, we do not need to limit ourselves to one control
                                                                               parameter. In fact, it was already discussed how the choice of
that the tissue is ablated in that voxel for the most likely case.             CEM43lb and CEM43ub can largely affect the ablation probability
However, our stochastic simulations also provide us with the un-               result. Therefore, in addition to sampling the temperature parame-
                                                                               ter from the simulation output, we can also sample some different
certainty (modeled by σ in Eq. (1)) in the resulting temperature               possible ranges of the threshold parameters CEM43lb and CEM43ub.
                                                                               This leads to a multi-dimensional parameter space. In our appli-
value, which should be propagated for computing the uncertainty                cation scenario in Section 7 we show exemplarily how the choice
in the ablation probability. Hence, we need to determine the abla-             of all these control parameters impact the ablation probability. Of
tion probability distribution from the temperature distribution for            course, while we only sample these three parameters in our ex-
each voxel. For this step, we compute the cumulative distribution              amples, one can easily exploit the impact of further parameters, as
function (CDF) for every voxel by integrating the temperature PDF              well.

<a id="p004-b010"></a>

<!-- p004-b010 -->
τ from Eq. (1) (cf. Fig. 2). For every temperature value T the CDF             5. Visual encoding of ablation probability distribution

<a id="p004-b011"></a>

<!-- p004-b011 -->
integrates the probability distribution up to point T:                             The main component of our interactive visual analysis system is
                                                                               the uncertainty-aware visualization of the ablation probability for
                         T                                                     the voxels within the spatial domain of the simulation. Since the
                                                                               spatial domain is volumetric and we are potentially interested in
CDF (T ) = τ (ξ )dξ .                                                          analyzing all voxels (and not just those lying on a surface however

<a id="p004-b012"></a>

<!-- p004-b012 -->
−∞

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
28  G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35

<a id="p005-b002"></a>

<!-- p005-b002 -->
it may be deﬁned), we follow the standard approach in medical          two assigned colors. Consequently, we decided to operate in the
visualization for such cases: A volume rendering is used for refer-    CIE L∗a∗b∗ color space. Within the CIE L∗a∗b∗ space, we can gener-
ence in one view and three axis-aligned slices are used in three
linked views to visualize the relevant information within those        ate a perceptually uniform color map by choosing a linear transi-
slices. Obviously, the choice of the axis-aligned slices can be in-
teractively modiﬁed by moving them along the directions of the         tion along a straight line between any two colors. Any other choice
respective axes. Then, the remaining task it is to visually encode
ablation probability and its uncertainty within the selected slices.   would lead to distortions. To obtain traﬃc-light colors, we have

<a id="p005-b003"></a>

<!-- p005-b003 -->
To make the design choices of the visual encoding, we ﬁrst         to use a straight line from a red to a green color, which actually
need to reﬂect the design goals. The most important quantity that
should be conveyed is how likely it is that the voxels within the      happens to pass through yellow colors. However, since we are dis-
slice are ablated. To convey this information we shall use the most
likely result of the ablation probability computation. The most        playing the colors on an RGB color monitor, we can only use CIE
                                                                       L∗a∗b∗ colors that have a valid RGB representation. Since the RGB
likely result is captured by the mean μabl of the normal distribu-     gamut in the CIE L∗a∗b∗ space is non-convex, one has to make sure

<a id="p005-b004"></a>

<!-- p005-b004 -->
tion computed in the preceding section. Hence, design goal (G1)        that the connection between the chosen endpoints lie completely
is to visually encode the means. However, our motivation was to
have an uncertainty-aware visualization, i.e., we would like to con-   within the RGB gamut.
vey where the simulation results are uncertain (G2). In addition to
displaying the location of uncertain voxels, we shall also have the        The third consideration is that when using red and green col-
amount of uncertainty quantiﬁable using our visual representation
(G3). The amount of uncertainty is quantiﬁed by the standard de-       ors, we should use a set the colors such that red-green color-blind

<a id="p005-b005"></a>

<!-- p005-b005 -->
viation σ abl computed in the preceding section, which shall be vi-    people are able to distinguish them. While the choice of using red,

<a id="p005-b006"></a>

<!-- p005-b006 -->
sually encoded. Moreover, our approach shall visually scale (G4),      yellow, and green colors determines the values of the chromatic-
i.e., when zooming out the most important information (the most        ity channels a∗ and b∗, we can use the luminance channel L∗ to

<a id="p005-b007"></a>

<!-- p005-b007 -->
likely case μabl) shall be maintained as much as possible, while ad-   make all colors distinguishable. It has been shown that color maps
ditional information (the uncertainty in the form of σ abl) shall be
                                                                       with increasing luminance are more intuitive to interpret for hu-
added when zooming in to a region of interest. This concept adopts
Schneiderman’s visual information seeking mantra “Overview ﬁrst,       mans and subtle luminance differences are also better perceived by
zoom and ﬁlter, then details-on-demand” [5]. Ideally, a single vi-
sual encoding is used for overview and detail view to avoid sudden     a human eye than subtle hue differences [31]. Hence, an increas-
jumps in the visual representation.
                                                                       ing luminance map allows for a better separation of close-by colors
    The design space can be described by representing each voxel
of the slices by a glyph (which includes a square glyph of the size    and allows red-green color-blind people to distinguish all colors.
of the voxel) and mapping the data values to the properties of the         Following these considerations, we picked the points R =
glyph. The glyph may vary in color properties (e.g., hue, luminance,
saturation), shape, size, texture, and orientation. Using glyphs that  (55, 75, 67) and G = (90, −67, 85) in the CIE L∗a∗b∗ model, which
ﬁll the entire space of a voxel uses the available space most effec-   correspond to R = (1, 0.17, 0.01) and G = (0.51, 1, 0.05) in the RGB
tively and scales best visually when zooming out. Hence, color or
texture shall be used. Since we are essentially interested in map-     color model. R represents ablation probability 0, G ablation proba-

<a id="p005-b008"></a>

<!-- p005-b008 -->
ping the expected ablation probability μabl and the standard devi-     bility 1, and any value in between is interpolated linearly between
ation σ abl, we have the choice of mapping them to two properties      R and G in the CIE L∗a∗b∗ color space.

<a id="p005-b009"></a>

<!-- p005-b009 -->
of a single glyph or to use two views of a slice with two mappings         Fig. 3(right) shows the resulting color map containing red, yel-
to one glyph property. Since switching between two views seems
cumbersome and distracting, we decided to go for mapping both          low, and green colors with increasing luminance and perceptual

<a id="p005-b010"></a>

<!-- p005-b010 -->
μabl and σ abl to one glyph. We validate this choice by comparing      uniformity. The three types of tissue being not ablated (μabl = 0),
to two views using color coding of μabl for the ﬁrst view and of       maybe ablated (μabl = 0.5), and ablated (μabl = 1) are shown in
σ abl for the second in our evaluation section.
                                                                       the top row of the ﬁgure illustrating the traﬃc-light concept.
    To fulﬁll all design goals, our glyphs use mapping to colors
which scales best visually (G4), have an average color that repre-        The standard deviation σ abl is also a continuous numerical at-

<a id="p005-b011"></a>

<!-- p005-b011 -->
sents the means μabl (G1), and uses additional colors to represent     tribute. Our design choice was to embed both mean and standard
the standard deviation σ abl (G2,G3). In the following, we explain
                                                                       deviation per voxel in one glyph. At a (zoomed-out) overview of
how the glyph design is implemented to achieve this.
                                                                       the visual encoding, the mean values (expected ablation probabil-
   The expected ablation probability μabl is a continuous numeri-
                                                                       ity) shall be perceived, while when zooming into an area of in-
cal attribute ranging from 0 to 1. Continuous numerical attributes
over a spatial domain are most intuitively and effectively encoded     terest more details shall be provided that allow for an assessment
using a continuous color mapping. For the design of the color map,
three considerations are important. First, from the application side,  of the ablation distribution in the form of the standard deviation.
one typically is interested in distinguishing three types of areas:
the non-ablated, the maybe-ablated, and the ablated areas. Hence,      Therefore, our design choice was to develop a glyph that uses color
the color map shall use three hues and smooth transitions between
them. Inspired by the traﬃc-light color map proposed by Rieder         mapping of the values μabl − σabl , μabl, and μabl + σabl for each
et al. [7], we decided to use red color for unablated, yellow for
maybe-ablated, and green for ablated tissue.                           voxel. When zooming out the three colors mix and one would

<a id="p005-b012"></a>

<!-- p005-b012 -->
The second design choice was to use a perceptually uniform         perceive the average color, which (using our perceptually uniform
color map, such that quantitatively the difference between two ab-
lation probabilities is represented by the perceptual distance of the  color map) would be the color assigned to μabl. When zooming in,

<a id="p005-b013"></a>

<!-- p005-b013 -->
the color mixing is resolved and all three colors can be perceived.

<a id="p005-b014"></a>

<!-- p005-b014 -->
What remains to discuss is how to arrange the three colors

<a id="p005-b015"></a>

<!-- p005-b015 -->
in a 2D color glyph (per voxel within the 2D slice). Since we

<a id="p005-b016"></a>

<!-- p005-b016 -->
are not encoding any directional information, the 2D glyph shall

<a id="p005-b017"></a>

<!-- p005-b017 -->
be isotropic. Concentric circles fulﬁll this property. Since we have

<a id="p005-b018"></a>

<!-- p005-b018 -->
to depict three colors, we use two concentric circles such that

<a id="p005-b019"></a>

<!-- p005-b019 -->
the area within the inner circle shows the color that is mapped

<a id="p005-b020"></a>

<!-- p005-b020 -->
to value μabl − σabl , the ring between the inner and outer cir-
                                                                       cle shows the color that is mapped to value μabl, and the area

<a id="p005-b021"></a>

<!-- p005-b021 -->
outside the outer circle shows the color that is mapped to value

<a id="p005-b022"></a>

<!-- p005-b022 -->
μabl + σabl . All color mappings are consistently using the percentu-

<a id="p005-b023"></a>

<!-- p005-b023 -->
ally uniform color map described above.

<a id="p005-b024"></a>

<!-- p005-b024 -->
Fig. 3(left) shows some example glyphs resulting from our de-

<a id="p005-b025"></a>

<!-- p005-b025 -->
sign choices. The top row shows glyphs with no uncertainty (σabl =
                                                                       0) and ablation probabilities μabl = 0, 0.5, and 1 (from left to

<a id="p005-b026"></a>

<!-- p005-b026 -->
right). No uncertainty leads to a single color per glyph. The sec-

<a id="p005-b027"></a>

<!-- p005-b027 -->
ond row shows glyphs with standard deviation σabl = 0.1 and ex-
                                                                       pected ablation probability μabl = 0.25, 0.5, and 0.75, respectively.

<a id="p005-b028"></a>

<!-- p005-b028 -->
The uncertainty is encoded by the color differences. The third row

<a id="p005-b029"></a>

<!-- p005-b029 -->
shows the same glyphs for σabl = 0.2, where the color differences

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35    29

<a id="p006-b002"></a>

<!-- p006-b002 -->
Fig. 3. 2D glyphs (left) encoding expected ablation probability μabl and its uncer-     Fig. 4. Coordinated views of volume rendering (top) and three orthogonal axis-
tainty in the form of standard deviation σ abl using a perceptually uniform red-        aligned slices for tumor ablation results using traﬃc-light colors without uncer-
yellow-green color mapping with increasing luminance (right). Top row: μabl = 0,        tainty visualization after 100 s (middle) and after 200 s (bottom). (For interpretation
0.5, and 1 for σabl = 0. Second row: μabl = 0.25, 0.5, and 0.75 for σabl = 0.1. Third   of the references to color in this ﬁgure, the reader is referred to the web version of
row: μabl = 0.25, 0.5, and 0.75 for σabl = 0.2. Fourth row: same as third row, but      this article.)

<a id="p006-b003"></a>

<!-- p006-b003 -->
color interpolation in RGB instead of CIE L∗a∗b∗ color space, which is not perceptu-    analyzing the impact of the simulation parameters on the ablation
ally uniform. (For interpretation of the references to color in this ﬁgure legend, the  probability distribution.
reader is referred to the web version of this article.)
                                                                                            The volume renderer uses a standard ray casting approach with
are obviously stronger. For comparison, the bottom row shows the                        categorical masks for switching on and off the rendering of all seg-
glyphs for the same case as in the third row, but now interpolating                     mented regions of interests, see Fig. 4. Such regions of interest in-
between our chosen colors R and G in the RGB color space, which                         clude the tumor (incl. safety margin), the healthy tissue (e.g., liver),
does not guarantee perceptual uniformity. The differences between                       and possibly surrounding structures (e.g., blood vessels). Based on
the third and fourth row are apparent.1                                                 the simulation result, these regions of interests are further subdi-
                                                                                        vided into ablated, maybe-ablated, and non-ablated regions, where
    To summarize the glyph design, we visually encode mean and                          the transfer functions used are consistent with the color mapping
standard deviation, i.e., the most likely case (G1) and the uncer-                      used for the 2D glyphs. However, the transfer functions use one
tainty, where the uncertain locations can be intuitively perceived                      ﬁxed color (red, yellow, or green) for the each subdivided region
(G2) and its amount can be estimated (G3). These claims will be                         of interest, as opaque volume renderings always exhibit the outer
backed up with a user evaluation in Section 8. We are embed-                            shell of the region, where the color may already transition to the
ding the glyphs in slice-based visualizations that can be zoomed                        color of the adjacent region, which may be misleading. Using
and panned, while the perceptual mixing of colors provides visual                       the volume rendering the simulation experts can, e.g., investigate
scaling to all zooming levels (G4). Hence, our design choices are                       the location of vessels, which may have affected the simulation
fulﬁlling all design goals that we had deﬁned.                                          outcome in its vicinity. Within the volume visualization, the ab-
                                                                                        lation probe can also be rendered to show its position and ori-
6. Interactive visual analysis                                                          entation, and the position of the 2D slices are indicated. Three
                                                                                        axis-aligned slices in transverse (or axial), coronal, and sagittal
    The visual encoding of the ablation probability distribution us-                    plane, respectively, are shown simultaneously using linked views.
ing 2D glyphs as described in the preceding section is embedded                         The slice-based views may show the segmented regions of inter-
in an interactive visual analysis system using coordinated views.                       est, where the ablation status (not, maybe, and certainly ablated)
The coordinated views consist of a volume renderer, the slice-                          within the tumor is indicated by the traﬃc lights, or it may show
based visualization of the 2D glyphs, and a parameter space visual-                     the 2D glyphs described above within the simulation domain. In
ization. The system is targeted at supporting simulation experts in                     the latter case, the contours of the segmented regions of interest
                                                                                        are shown to provide additional context, see Fig. 5. The thickness
  1 Please look at these images on the computer screen, as print-outs may alter the     of the drawn contours adjusts itself when zooming such that they
colors substantially depending on the printer settings.                                 are always visible while minimally occluding the glyphs.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
30  G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35

<a id="p007-b002"></a>

<!-- p007-b002 -->
Table 1
                                                                                    Tissue properties used in simulation.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Thermal conductivity            Electric conductivity
                                                                                           (W/Km)                          (S/m)
                                                                                           Mean/variance                   Mean/variance

<a id="p007-b004"></a>

<!-- p007-b004 -->
Blood  0.525/0.0441                    0.765/0.0936
                                                                                    Tumor  0.640/0.0655                    0.800/0.1024
                                                                                    Liver  0.555/0.0493                    0.385/0.02372

<a id="p007-b005"></a>

<!-- p007-b005 -->
Fig. 5. Ablation results at the end of the simulation using traﬃc-light colors for
ablation probabilities (left) and by adding uncertainty visualization using the 2D
glyphs in an overview (middle) and in a zoomed-in view (right).

<a id="p007-b006"></a>

<!-- p007-b006 -->
The parameter space visualization allows for the analysis of the                Fig. 6. Perceptually uniformly colored glyphs with same expected ablation proba-
impact of parameter choices on the ablation probability distribu-                   bility but low (left) or high (right) uncertainties in the maybe-ablated voxels. The
tion of each voxel. The interactive system allows the simulation                    certain outcome on the left indicates that those voxels are not yet fully ablated,
expert to select a parameter, whose parameter space is then sam-                    while the uncertain result on the right has some voxels that may already be fully
pled for uncertainty aggregation as described towards the end                       ablated.
of Section 4. Whenever a parameter is selected, the 2D glyphs
are updated such that the uncertainty that is encoded only re-                      the electric generator as well as the duration of treatment. We
ﬂects the uncertainty coming from the selected parameter. The                       set the simulated ablation process to 20 minutes. The parame-
user may also select multiple parameters simultaneously such that                   ters of the bio-physical model and their variance are given by an
their combination can be analyzed by sampling over a multi-                         included database. The tissue properties were represented as poly-
dimensional space. The default for visualizing the entire uncer-                    nomial chaos expansions with mean values and standard devi-
tainty in the simulation, e.g., if the uncertainty-aware ablation vi-               ations/variances as given in Table 1. We also modify the stan-
sualizations were shown to a medical expert, would be to use all                    dard deviations/variances in our investigations to examine their
parameters to estimate the uncertainty. However, for analyzing dif-                 inﬂuence.
ferent aspect of the simulation, the impact of individual param-
eters is of interest. After having selected a parameter whose im-                       Results. Fig. 4 shows how the ablation process progresses by de-
pact is to be investigated, the user can obtain an overview how                     picting ablation probabilities within the tumor using traﬃc-light
this parameter affects the simulation outcome by investigated the                   colors without uncertainty visualization after 100 and 200 s into
slices with the 2D glyphs. If a speciﬁc voxel draws the user at-                    the process. The top row shows the volume rendering of the liver
tention, e.g., by having a particularly high uncertainty under the                  (faint contour), the vessels (shown in blue), the probe position, and
given parameter settings, the user may click at the respective 2D                   the tumor (using traﬃc-light colors) after 100 s. The middle row
glyph and a linked view in a separate window shows a plot of the                    shows the respective three orthogonal slices. It can be observed
ablation probability over the chosen parameter range for the se-                    that the tumor partly starts heating up, but not enough yet, as the
lected voxel. Thus, the user can analyze how the probability of the                 absence of green color indicates that there is no fully ablated area.
selected voxel changes when altering the parameter’s value. Alter-                  The bottom row, instead, shows that there are some fully ablated
natively to plotting the exact quantities of the ablation probability               areas after 200 seconds. However, it can also be observed that the
over the parameter values, one can compute the mean probabil-                       probe position was suboptimal, as one side of the tumor is already
ity and the standard deviation around the mean for the selected                     fully ablated, while the other side is still completely non-ablated
voxel and the chosen parameter range and provide a more quali-                      (when considering the most likely case).
tative plot of the ablation probability distribution in the form of a
Gaussian curve (assuming normal distribution).                                          The ﬁnal result of the RF ablation simulation is shown in
                                                                                    Fig. 5 for one slice without (left) and with uncertainty visualization
    Finally, the interactive visual analysis system allows for chang-               (middle and right). It can be observed that the zoomed-out view
ing the time slice of the RF ablation simulation (using a slider)                   (middle) provides an overview of the ablation probabilities and, in
such that the simulation experts can investigate how the ablation                   particular, of the band of maybe-ablated voxels, which is very nar-
process progresses over time, which is also a valuable debugging                    row for the given example, thus, fulﬁlling design goals G1 and G4.
instrument of the simulation runs. The interactive visual analysis                  The zoomed-in view (right) allows for the analysis of the regions
system and the supported interaction mechanisms are also shown                      and amount of uncertainty in the simulation outcome, thus, ful-
in the accompanying video.                                                          ﬁlling design goals G2 and G3. The uncertainty is pretty small for
                                                                                    the given simulation example, as the three colors within each 2D
7. Application scenario                                                             glyph are quite similar.

<a id="p007-b007"></a>

<!-- p007-b007 -->
We applied our methods to a scenario of RF ablation simula-
tion in a liver with two tumors and a ﬁxed probe position lo-
cated inside one of the two tumors. A categorical mask encod-
ing liver tissue, vessels, and tumor was extracted from a mag-
netic resonance image of resolution 513 × 512 × 202 voxels with a
voxel size of 0.625 × 0.625 × 1.0 mm3 (spanning 32.06 × 32.0 × 20.2
cm3). The tumor boundaries were extended to include a safety
margin. The simulation was concentrated in a cube of 97 × 97 × 97
voxels. The user deﬁnes the probe’s position and the setting of

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35  31

<a id="p008-b002"></a>

<!-- p008-b002 -->
Fig. 7. Parameter analysis for non-ablated (left), maybe-ablated (middle) and ab-
lated (right) voxel: Investigating temperature probability percentage (top) and pa-
rameters CEM43lb (middle) and CEM43ub (bottom).

<a id="p008-b003"></a>

<!-- p008-b003 -->
Fig. 6 shows a zoomed-in visualization of an area for two sim-                   Fig. 8. Ablation probability distribution analysis for temperature probability (top),
ulation results with same mean ablation probabilities but with                       CEM43lb (middle), and CEM43ub (bottom) of voxel b) (left) and c) (right) from Fig. 6.
lower uncertainties on the left and higher uncertainties on the
right. The average of the three colors per glyph is the mean,                        Fig. 9. Analyzing how the choice of different parameters affects the underlying un-
i.e., the same in both visualization. However, the color differences                 certainties. (left) CEM43ub, (middle) CEM43lb and (right) temperature.
within the glyphs are not so prominent on the left and clearly
more pronounced on the right.                                                        notice that the temperature distribution exhibits a sharp peak, i.e.,
                                                                                     the temperature probability considered does not play a major role
    In Fig. 6 (right) some glyphs have been selected for further                     for the selected voxels.
analysis of the impact of parameters on the ablation probabil-
ity distribution. The ﬁrst investigation observes the impact of all                      Furthermore, we wanted to check whether these trends are
stochastically modeled input parameters of the RF ablation simula-                   globally true for the given RF ablation simulation. We, therefore,
tion. They result in the temperature probability distribution, from                  analyzed each of the three parameters individually by ﬁxing the
which we compute the ablation probability distribution. Fig. 7(top)                  others and updating the glyphs only based on one parameter at
shows the ablation probability plotted over the temperature prob-                    a time. Fig. 9 shows how the parameters affect a selected area.
ability percentage (ranging from 25% to 75%, see Section 4) for a                    It turns out that the trend in the analysis for Fig. 6 is global.
certainly non-ablated voxel a), a maybe-ablated voxel b), and a cer-                 In fact, CEM43lb affects mostly the outer maybe-ablated region
tainly ablated voxel d), where the labels refer to Fig. 6. We ob-                    (Fig. 9, (left)), CEM43ub affects mostly the inner maybe-ablated re-
serve that the certainly non-ablated and certainly ablated voxels                    gion (Fig. 9, (middle)), and sampling the temperature at different
have constant ablation probability, 0 and 1, as expected. For the                    probability values seems to have no effect on the overall ablation
maybe-ablated voxel, the ablation probability is in between, but it                  due to the persistent sharp peaks in the distribution, i.e., there is
is also almost constant with just a very slight decrease.                            almost no uncertainty coming from this parameter (Fig. 9, (right)).

<a id="p008-b004"></a>

<!-- p008-b004 -->
As discussed in Section 4, we can also analyze the impact                            Discussion. For certainly ablated or certainly non-ablated vox-
of other control parameters, e.g., the lower and upper bounds                        els, the ablation probability plotted over the parameter space is as
CEM43lb and CEM43ub used in the CEM43 computations.                                  expected constantly 0 or constantly 1, respectively. For the maybe-
                                                                                     ablated voxels a close-to-linear behavior was not necessarily to be
    We show the ablation probability plotted over changing param-                    expected, as the function we are sampling is generally non-linear,
eter CEM43lb in Fig. 7(middle) again for voxels (a), (b), and (d), and               see Fig. 2(right). However, for our simulation output the uncer-
do the same for parameter CEM43ub in Fig. 7(bottom). Here, we                        tainty was quite low, which leads to a rather steep function that
considered one-dimensional parameter space sampling, i.e., when                      is sampled and consequently an almost linear change occurs. We
sampling the parameter range of each parameter, the other param-                     tested whether we would get the expected behavior of the tem-
eters are kept constant. For the voxels (a) and (d) we observe again                 perature sampling if we ran the stochastic simulations with ex-
zero variation, i.e., changing these parameters does also not affect                 aggerated variances for the input parameter. We multiplied the
the result at these voxels. For voxel (b), there is a decrease with                  variances in Table 1 by a factor of ten to observe how it affects
increasing parameter value, which makes sense when looking at                        the uncertainty in the outcome. When comparing Fig. 10(a) to
the formula where the parameters are deployed. However, we also
observe that the slope in the plot for CEM43lb is much steeper, i.e.,
the choice of the CEM43lb parameter value has a much bigger ef-
fect on the result than CEM43ub.

<a id="p008-b005"></a>

<!-- p008-b005 -->
Alternatively, we can plot the ablation probability distribution
for the parameters. Since the analysis of maybe-ablated voxels
with underlying uncertainty is more interesting, we choose again
voxel (b) with ablation probability mean of 4.2% and standard de-
viation of 2.8% plus voxel (c) with a mean of 73.7% and standard
deviation of 2.3%. The results are shown in Fig. 8. We observe that
the voxel whose ablation probability is low (left) is mostly affected
by the CEM43lb change, while the voxel whose ablation probabil-
ity is high (right) is mostly affected by the CEM43ub change, but
it has uncertainty coming from CEM43lb, too. Moreover, one can

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
32  G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35

<a id="p009-b002"></a>

<!-- p009-b002 -->
Fig. 10. The effect of the temperature probability parameter on the RF simulation    Fig. 11. For one of the user studies we compared our glyphs (a) to showing juxta-
results with tenfold increased variance for input parameters in Table 1. (a) Glyph   posed images depicting the mean ablation probability and standard deviation sep-
visualization exhibits high uncertainties for maybe-ablated voxels. (b) Analysis of  arately (b)
ablation probability with changing temperature probability for a selected maybe-
ablated voxel. (c) Ablation probability distribution plot for the selected maybe-    ond investigation is concerned with the interactive visual analysis
ablated voxel.                                                                       of the simulation parameter impact again comparing against com-
                                                                                     mon practice. This investigation requires knowledge about RF abla-
Fig. 9(right) we observe that the ablation probabilities are now ex-                 tion simulations and only simulation experts were considered for
hibiting much higher uncertainties as expected. Investigating the                    this study. The third investigation was concerned with whether our
temperature parameter for a selected glyph of a maybe-ablated                        glyph-based visualization would also be useful when communicat-
voxel in Fig. 10(b), we observe how the temperature probability                      ing the uncertainty-aware ablation simulation outcome to medi-
decreases non-linearly when we change the temperature probabil-                      cal experts. Here, we interviewed medical experts. While the ﬁrst
ity value, as we expected from the applied sampling of Fig. 2. We                    two investigations were made within one experimental set-up of
also observe a high standard deviation in the respective ablation                    a controlled user study, the third investigation was an informal
probability distribution plot in Fig. 10 (c).                                        session. In the following, we will provide the details on all three
                                                                                     investigations.
    Our tool supports the visualization of the simultaneous impact
of multiple parameters. When restricting our analysis to a single                        Experimental set-up and methods. To evaluate our glyph design,
parameter, the glyphs provide an overview over the changes within                    we conducted a controlled user study where participants were
the region of interest. The probability distribution plots are then                  asked to complete three tasks using our glyphs as well as three
provided for interactively selected voxels in coordinated views. We                  alternative methods. The ﬁrst alternative does not show any ag-
observe that the nature of the probability distribution curves dif-                  gregated uncertainty information, but the users were supposed to
fer between high-uncertainty and low-uncertainty voxels, but are                     change the control parameters themselves and analyze the uncer-
similar for all high-uncertainty voxels and for all low-uncertainty                  tainty in the simulation outcome by looking at the outcome of in-
voxels (for a selected parameter). Hence, clicking at a few voxels                   dividual simulation runs and comparing them to each other. This
typically suﬃces for the analysis.                                                   alternative was chosen as it reﬂects common practice. The second
                                                                                     alternative showed the distribution plots for every voxel, which
    For our parameter analysis, we had chosen parameters that in-                    contains all statistical information (see Fig. 1, (right)). The users
ﬂuence the post-processing of the ablation probability computa-                      could zoom in to an area of interest, investigate the plots, and an-
tion. Parameters that serve as an input to the simulation can be                     alyze the uncertainties. We had decided against this alternative,
handled the same way, but it would require us to re-compute                          as it does not scale well. The third alternative split the mean and
the entire simulation for each parameter that we want to inves-                      standard deviation information into two separate images instead of
tigate. Since the simulation is currently not optimized for compu-                   aggregating and unifying them in a glyph (see Fig. 11). The users
tation times, this would have taken quite some time such that we                     would then need to switch between the alternatives and investi-
decided to investigate the post-processing parameters, which is a                    gate information about the mean and standard deviation. We had
similarly valuable investigation. The simulation time depends on                     decided against this alternative, as relating two plots to each other
the number of voxels, the highest order of the polynomial, and the                   is more demanding for the user.

<a id="p009-b003"></a>

<!-- p009-b003 -->
number of different random variables ξ . For our settings, one sim-                      The user study was conducted with 12 participants with a
                                                                                     computer science or mathematics background (3 females and 9
ulation run takes about 15 minutes on a standard PC, but there                       males, 20-35 years, no color vision deﬁciency). Four of them
is still space for improvements. For the clinical setting the most                   were simulation experts, the others had no respective expertise.
relevant analysis would actually be the impact of the probe place-                   Each participant was ﬁrst introduced to and acquainted with the
ment. The simulation would then be pre-computed for different                        visualization designs on a sample training data set. All participants
settings/probe placements in the framework of treatment prepara-                     performed each task for each design alternative but on different
tion. We plan to investigate that in future work.                                    data sets to avoid a learning effect. The participants’ performance
                                                                                     was evaluated based on the task-completion error, the completion
8. User evaluation                                                                   time, and the participant’s conﬁdence (on a 5-step Likert scale).
                                                                                     We also asked them to order the four design alternatives accord-
    To validate our approach, we conducted three studies that in-                    ing to their preference and for further informal feedback.
vestigate different aspects. The ﬁrst investigation is concerned
with evaluating how well our glyph design works for the listed                           The four simulation experts conducted a second user study
design goals in comparison to common practice and alternative                        within the same session. They had to fulﬁll a fourth task to evalu-
design choices. Here, we can abstract from the underlying appli-                     ate our interactive visual analysis system against common practice.
cation, which allows us to involve more participants including per-
sons who are not familiar with RF ablation simulations. The sec-                         To compute the errors when the participants were asked to re-
                                                                                     ply with a number, we computed the difference from the ground
                                                                                     truth in percentage. In case the participants had to provide an

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35  33

<a id="p010-b002"></a>

<!-- p010-b002 -->
order, the error was computed by the normalized Kendall τ dis-          lower quartiles, whiskers with 1.5 interquartile range, and outliers)
                                                                        and p-values for each comparison in the appendix (provided as
tance between the provided order and the correct order. The nor-        supplementary material).

<a id="p010-b003"></a>

<!-- p010-b003 -->
malized Kendall τ distance is the count of pairwise disagreements           Task T1, being fairly straight forward, was answered correctly by
                                                                        all participants. When comparing our glyphs against the manual
in the orders divided by the maximally possible disagreements.          parameter change, the mean conﬁdence for this task was a little
    To analyze the study outcome, we performed statistical signif-      bit lower (4.6) and the mean time was a little bit higher (19.75 s)
                                                                        for the visualization using our 2D glyphs than the perfect conﬁ-
icance computations following the pipeline proposed by Glaßer           dence (5) with a mean time of 14.6 s when using a single color, but
et al. [32]. We ﬁrst tested the distribution of the values against      none of these was statistically signiﬁcant. Likewise, when compar-
normality using the Shapiro–Wilk tests. In the case of non-normal       ing the glyphs with the alternative where we split the mean and
distribution, we applied the Friedman test on two related samples,      standard deviation in two separate images there was no statistical
since we were only interested in pairwise comparisons (alterna-         difference. Hence, the null hypotheses H011 and H013 were con-
tive vs. our approach). Hence, an ANOVA test that can handle more       ﬁrmed, i.e., even though we added some complexity to the visual-
than two conditions was not desired here. In case of normal distri-     ization by using our glyphs, this did not change the mean perfor-
bution we used the Student’s t-test for related samples. In all tests,  mance of the users when investigating the ablation probabilities.
we tested the p-value against a 0.05 threshold level.                   When comparing our method to showing the probability distribu-
                                                                        tion plots, however, we got a statistically signiﬁcant difference in
    Hypotheses and tasks. For all the conducted experiments, we         the time (p-value of 0.0001). Therefore, H012 was rejected, but the
start with the null hypothesis, H0, which assumes that the mean         results were in favor of our system (Hypothesis H112). Namely, it
of the two groups’ performances for the given task is equal. The        took signiﬁcantly less time to locate and zoom to areas of inter-
performances are evaluated based on the error when completing           est using our glyphs than when comparing plots, since looking at
the task, completion time, and conﬁdence. If there is a statistically   a 97 × 97 plot matrix the plot areas were indistinguishable and the
signiﬁcant evidence that for one of the performance measures this       users had to zoom in and slowly pan around to ﬁnd areas where
is not true, then the null hypothesis is rejected. In those cases,      the probabilities were changing.
we hope that the rejection was in favor of an alternative hypoth-
esis, H1, that using our visualization methods for the given task           When completing Task T2 using the manual parameter analy-
leads to a better performance than using alternatives. In the fol-      sis, a few users decided to give up and not answer the question
lowing, we are discussing the four tasks, and we denote the null        or randomly clicked on ﬁve voxels. Answering this task without
hypothesis for Task i when we compare our method to alternative         directly visualizing the uncertainty took a huge amount of time
j as H0ij, while its corresponding alternative hypothesis is denoted    (190.5 s on average) because of the necessity to play with param-
as H1ij.                                                                eter values compared to the time needed when directly displaying
                                                                        the uncertainty with glyphs (29.1 s on average). The two timings
    We ﬁrst tested H01j for Task T1, where we asked the partici-        are very signiﬁcantly different (p-value = 0.0004). Also, the con-
pants to click on any 5 voxels in the visualizations such that the      ﬁdence is signiﬁcantly lower when the users are not shown the
ablation probability is increasing, thus, testing design goal G1 (see   glyphs and have to use manual parameter analysis (Likert value of
Section 5). The visual scalability (G4) is also of relevance though,    3.92 when using glyphs compared to value of 1.54 without them,
as the task involved zooming and panning. For this task, we hope        and a p-value of 0.0005 when comparing the results). Most im-
that the null hypothesis is conﬁrmed, showing that the added vi-        portantly, the correctness was near-perfect when using uncertainty
sual complexity when using the uncertainty glyphs does not hin-         glyphs and very bad without them. The p-value for this compari-
der the relative estimation of the ablation probabilities.              son was calculated to 0.0005. Hence, the null hypothesis H021 was
                                                                        rejected in favor of the alternative hypothesis H121, because the
    For Task T2 we asked the participants to click on any 5 voxels      time to complete the task was signiﬁcantly better, the conﬁdence
in the visualizations such that the uncertainty is increasing, thus     when completing the task was signiﬁcantly higher and the error
testing design goal G2 (again affected by design goal G4). If H02j      was signiﬁcantly lower when using our uncertainty glyphs. Show-
were to be rejected, then we could check whether the rejection          ing probability distribution plots also showed a signiﬁcant differ-
was in favor of an alternative hypothesis, H12j, claiming that our      ence when comparing the time taken for the task (p-value of 0.01).
explicit encoding of uncertainty in the glyphs would lead to a bet-     Similar to the task before, this was due to the fact that the users
ter performance when using our method than without it in at least       took a lot of time to ﬁgure out where the areas of interest are
one of the performance measures.                                        by slowly panning the image with the plots. Neither the error nor
                                                                        the conﬁdence showed any signiﬁcant difference. As such, the null
    Task T3 required the participants to give exact numbers for ab-     hypothesis H022 was rejected in favor of the alternative hypoth-
lation probability and uncertainty for 3 voxels with and 3 vox-         esis H122 supporting our system. Finally, when we compared our
els without our glyphs, thus testing design goal G3 in addition to      system to splitting the information into mean probability and un-
design goal G1. If the null hypothesis, H03j, were to be rejected       certainty we got signiﬁcantly higher error value (p-value of 0.03)
for this task, and since we are using perceptually uniformly col-       when compared to our system. So, yet again, the null hypothe-
ored glyphs, our alternative hypothesis H13j was that we would          sis H023 was rejected in favor of the alternative hypothesis H122
have (statistically) signiﬁcantly better performance in our analy-      which supports the fact that our uncertainty glyphs allow for bet-
sis when calculating both the mean ablation probability as well         ter visual analysis.
as the underlying uncertainty in at least one of the performance
measures.                                                                   For Task T3, estimating the ablation uncertainty at each voxel
                                                                        had signiﬁcantly less error when showing glyphs than with the
    Finally, we evaluated the parameter space analysis, as we           manual parameter analysis (p-value is 0.0006). The mean error
wanted to see, whether it can be intuitively used by the domain         when computing the uncertainty was also lower when showing
experts. For this purpose, in Task T4 the participants were asked to    glyphs than without them, but the difference here was not sig-
sort three parameters based on the effect they have on the output       niﬁcant (p-value is 0.7). However, this comes at the expense of
for 1 voxel with our parameter visualization and 1 voxel without.       a larger amount of time to arrive at the decision when the un-
If we reject the null hypothesis H041, we can then check whether        certainties are not shown. In fact, the mean time is more than
it was in favor of the alternative, H141, that our parameter space
visualization would outperform the traditional assessments in at
least one of the performance measures.

<a id="p010-b004"></a>

<!-- p010-b004 -->
Results and discussion. In the following, we present and discuss
the results of the user evaluation. The statistical analysis outcome
is presented in the form of box plots (showing mean, upper and

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
34  G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35

<a id="p011-b002"></a>

<!-- p011-b002 -->
three times larger (138.5 s vs 41.53 s) when the uncertainties are    when completing the task, and the correctness of the task were
not shown, although doing an analysis on this shows that this dif-    much better when using our system.
ference is not signiﬁcant (p-value is 0.07). In summary, the null
hypothesis H031 could not be conﬁrmed, since we sometimes had             In the informal feedback, the simulation experts complimented
signiﬁcant differences in the performances, in favor of the alterna-  the glyph design for its subtlety and for being able to get used to
tive hypothesis H131. Although we cannot comment on the change        it very quickly. They very much liked the 3-color blending effect
in error in the mean ablation probability estimation, as it was not   when the glyphs are seen from far away and the added informa-
signiﬁcant, we got signiﬁcantly less error when calculating the per-  tion when the glyphs are seen from up-close. They said that they
voxel uncertainty as well as a signiﬁcantly better conﬁdence. When    could see themselves using this design to examine the important
comparing the glyphs with showing statistical plots, we did not get   parameters affecting the results in a simulation, that would in turn
signiﬁcant change in neither conﬁdence nor time. The time needed      allow them to disregard parameters that do not add uncertainty to
to navigate to the voxel of interest was now removed since we         the result to speed up the analysis.
concentrated on one particular voxel. We did, however, get signif-
icant differences in the estimation of the probability (p-value of        Medical experts’ feedback. For our third investigation, we in-
0.0002) in favor of the statistical plots, and signiﬁcant difference  volved four medical experts (3 male, 1 female) with different lev-
in the estimation of the uncertainties (p-value of 0.006) in favor    els of expertise (physician, senior physician, chief physician; 2–11
of our system. This surprised us, as we thought that since we are     years in the ﬁeld) and different specializations of radiology (oncol-
showing plots with exact values, both of these estimations would      ogy, interventional radiology, diagnostic radiology, clinical cardiol-
be in favor of the plots. It turned out that, while the means were    ogy) from three different countries (Germany, Italy, UK). The med-
easy to read off of the plots, the standard deviation estimations     ical experts were invited to join a workshop that we conducted.
were grossly overestimated, leading to the results being better in    Within a ﬁrst session of the workshop, we gave a presentation
favor of our system. H032 was rejected, but we cannot comment         to all of them where we introduced our approach on a theoret-
in terms of H132 because both measures where we had signiﬁ-           ical level and showed some static results in the form of images.
cant differences favored a different system. Finally, when splitting  This presentation was essential for them to understand the overall
the information into two images instead of aggregating them with      concept, how we derive uncertainties, and how the visualization
our glyphs, we got signiﬁcantly more error in both the probabil-      methods work that we use in our interactive system. Within a sec-
ity estimation (p-value of 0.0004) and uncertainty estimation (p-     ond session, the medical experts individually were shown the in-
value 0). Moreover, the time taken was signiﬁcantly higher (p-value   teractive functionality of our system. Here, we restricted ourselves
of 0.0002) as the users needed to switch between two images and       to the volume rendering in conjunction with the three slice-based
retain visual attention. As such, H033 was rejected in favor of H133  visualizations of the uncertainty-aware ablation outcome. We did
supporting the design of our glyphs.                                  not introduce the parameter space visualization, which was only
                                                                      meant for the simulation experts. We loaded real liver tumor data
    We can conclude that we conﬁrmed the null hypothesis for          and uncertainty-aware simulation results and showed them how
Task T1 (for all alternatives), proving that the added visual com-    they can interact with the system. Then, they had the chance to
plexity of our glyphs did not hinder the analysis process of the      freely operate with our systems themselves. They could load dif-
most likely case. Moreover, we rejected the null hypothesis in fa-    ferent data sets and analyze the ablation results and their uncer-
vor of the alternative hypothesis for Tasks T2 and T3 (for all al-    tainties using our glyphs within the interactive visual analysis tool.
ternatives), proving that adding the perceptually uniform uncer-      We assisted them in case they had any questions. We gave them
tainty glyphs improves the performance in analyzing uncertainty       the very broad task to analyze the ablation area and the uncer-
in terms of reduced error, reduced time, or higher conﬁdence,         tainties. We had a short questionnaire that we used to interrogate
but not at the expense of reducing the performance in analyz-         the medical experts. The questionnaire mainly asked whether the
ing the most likely result. The only exception was null hypothesis    tool was intuitive to use, whether our visual encoding using glyphs
H032, which we rejected, but for one aspect in favor of our glyphs    is effective and intuitive to interpret, whether the interactions are
and in another in favor of the alternative, which we can consider     simple enough for use in clinical settings, and whether such an
a tie between the two methods. We also tested whether there           uncertainty-aware approach is desirable for clinical use. We also
was a signiﬁcant difference in the performance of Tasks T1-T3 be-     asked for any further comments that they may have including pos-
tween simulation experts and non-experts, but this was never the      sible concerns or suggestions for improvements.
case.
                                                                          The ﬁrst striking ﬁnding of our interview was that none of
    When the users were ranking the 4 design alternatives with        the medical experts had ever thought of the uncertainty aspect.
respective to their preference, our system came by far above the      They all agreed that uncertainty is inherent in the process and
other systems (46 points), ahead of splitting the information (35     that capturing and conveying it is a good idea, but it had never
points), showing statistical plots (27 points), and manual parame-    occurred to them during their practice that they should include
ter analysis (12 points).                                             it into their assessments. Still, they thought that our efforts are
                                                                      worthwhile and may eventually make it to use in a clinical setting.
    Concerning the second part of our investigations, Task T4 was     All of them judged our interactive system to be intuitive, which be-
answered ﬂawlessly by the simulation experts when using our in-       came apparent during the interactive session, as they had no prob-
teractive uncertainty-aware visual analysis system, while none of     lems with interacting with our system and were capable to handle
them could answer it completely correctly when they had to do         the interactive analysis themselves without asking much for our
manual parameter manipulation. Because of the tedious parame-         help. The coordinated 2D and 3D views were generally appreci-
ter change, the time taken was signiﬁcantly higher (mean value of     ated. Their analysis was also targeted and they were able to ﬁnd
201.5 compared to mean value of 90.5 and a p-value of 0.009) and      areas of interest (e.g., areas of high uncertainty) easily themselves
the conﬁdence shown was signiﬁcantly lower (mean value of 2.125       without us pointing them to the areas of interests. Concerning the
compared to mean value of 4.25 and a p-value of 0.046). Because       glyphs, they liked the color encoding and judged it to be very intu-
of the small group of participants for this task (only the 4 sim-     itive. They also conﬁrmed that when interacting with our tool, they
ulation experts), statistical signiﬁcance computation is maybe not    were able to immediately identify regions of high uncertainty and
so meaningful. Nevertheless, the outcome indicates that the null      zoomed into these regions for a closer analysis. There was a gen-
hypothesis should be rejected in favor of the alternative hypothe-    eral agreement of these assessments among the four experts. One
sis H141, since the time taken to complete the task, the conﬁdence    of them pointed out that it may not be necessary to represent the

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
G. Ristovski, N. Garbers and H.K. Hahn et al. / Computers & Graphics 79 (2019) 24–35     35

<a id="p012-b002"></a>

<!-- p012-b002 -->
ablation result at the detailed level of individual voxels for a clin-                    [5] Shneiderman B. The eyes have it: a task by data type taxonomy for information
ical setting. A more aggregated encoding may be beneﬁcial, which                                visualizations. In: Proceedings of the IEEE symposium on visual languages. VL
is something to think about for future work. In summary, the feed-                              ’96. IEEE Computer Society; 1996. p. 336.
back from the medical experts on our glyph-based visualization
was very positive such that we may claim that it could also be                            [6] Raidou RG, Casares-Magaz O, Muren LP, Heide UAv d, Rorvik J, Breeuwer M,
used in clinical settings when the simulations make it to clinical                              et al. Visual analysis of tumor control models for prediction of radiotherapy
routine.                                                                                        response. Comput Gr Forum 2016;35(3):231–40.

<a id="p012-b003"></a>

<!-- p012-b003 -->
9. Conclusion and discussion                                                              [7] Rieder C, Weihusen A, Schumann C, Zidowitz S, Peitgen H. Visual support for
                                                                                                interactive post-interventional assessment of radiofrequency ablation therapy.
    We presented an approach for the interactive visual analysis                                Comput Gr Forum 2010;29(3):1093–102.
of RF ablation simulations, which includes uncertainty assessment
stemming from unknown parameter settings and the investigation                            [8] Rieder C, Geisler B, Bruners P, Isfort P, Na H-S, Mahnken AH, et al. Software-as-
of the inﬂuence of parameters on the simulation outcome. To our                                 sisted post-interventional assessment of radiofrequency ablation. In: Proceed-
knowledge this is the ﬁrst approach for visualizing the ablation                                ings of SPIE medical imaging, 9036; 2014. p. 1–8.
outcome together with its uncertainties. Our glyph-based approach
proved to be effective and intuitive. Moreover, we documented that                        [9] Bock A, Lang N, Evangelista G, Lehrke R, Ropinski T. Guiding deep brain stimu-
simulation experts can analyze simulation outcome much more                                     lation interventions by fusing multimodal uncertainty regions. In: Proceedings
eﬃciently and reliably when using our interactive visual system                                 of the IEEE Paciﬁc visualization symposium (PaciﬁcVis); 2013. p. 97–104.
when compared to the common approach of analyzing multiple
deterministic simulations individually.                                                  [10] Ristovski G, Preusser T, Hahn HK, Linsen L. Uncertainty in medical visualiza-
                                                                                                tion: towards a taxonomy. Comput Gr 2014;39(0):60–73.
    Common practice in clinical settings is often still neglecting
simulations for a better assessment of the ablation area. However,                       [11] Pöthkow K, Hege H-C. Positional uncertainty of isocontours: condition analysis
clinical research is quite active in this regard and the hope is that                           and probabilistic measures. IEEE Trans Vis Comput Gr 2010;17(10):1393–406.
simulations will be widely used also in clinical settings in the fu-
ture. It is acknowledged that the simulations provide a better as-                       [12] Pfaffelmoser T, Reitinger M, Westermann R. Visualizing the positional and ge-
sessment of the risk of under- and over-ablation, despite the fact                              ometrical variability of isosurfaces in uncertain scalar ﬁelds. In: Computer
that the simulations have some inherent uncertainties due to sim-                               graphics forum, 30. Wiley Online Library; 2011. p. 951–60.
plifying assumptions. In the future, we would like to include ad-
ditional sources of uncertainties, such as segmentation uncertainty                      [13] Praßni J-S, Ropinski T, Hinrichs KH. Uncertainty-aware guided volume segmen-
and needle position uncertainty, already in the simulation step.                                tation. IEEE Trans Vis Comput Gr 2010;16(6):1358–65.

<a id="p012-b004"></a>

<!-- p012-b004 -->
Declaration of interests                                                                 [14] Potter K, Gerber S, Anderson EW. Visualization of uncertainty without a mean.
                                                                                                IEEE Comput Gr Appl 2013;33(1):75–9.
    The authors declare that they have no known competing ﬁnan-
cial interests or personal relationships that could have appeared to                     [15] Al-Taie A, Hahn HK, Linsen L. Uncertainty estimation and visualization in prob-
inﬂuence the work reported in this paper.                                                       abilistic segmentation. Comput Gr 2014;39:48–59.

<a id="p012-b005"></a>

<!-- p012-b005 -->
Acknowledgments                                                                          [16] Zhang C, Schultz T, Lawonn K, Eisemann E, Vilanova A. Glyph-based com-
                                                                                                parative visualization for diffusion tensor ﬁelds. IEEE Trans Vis Comput Gr
    This work was supported by DFG under contract number                                        2016;22(1):797–806 .
LI 1530/19-1.
                                                                                         [17] Sanyal J, Zhang S, Dyer J, Mercer A, Amburn P, Moorhead R. Noodles: a tool for
Supplementary material                                                                          visualization of numerical weather model ensemble uncertainty. IEEE Trans Vis
                                                                                                Comput Gr 2010;16(6):1421–30.
    Supplementary material associated with this article can be
found, in the online version, at doi:10.1016/j.cag.2018.12.005.                          [18] Pretorius AJ, Bray M-A, Carpenter AE, Ruddle RA. Visualization of parameter
                                                                                                space for image analysis. IEEE Trans Vis Comput Gr 2011;17(12):2402–11.
References
                                                                                         [19] Torsney-Weir T, Saad A, Möller T, Hege H, Weber B, Verbavatz J, et al. Tuner:
 [1] Garrean S, Hering J, Saied A, Helton WS, Espat NJ. Radiofrequency ablation of              principled parameter ﬁnding for image segmentation algorithms using visual
       primary and metastatic liver tumors: a critical review of the literature. Am J           response surface exploration. IEEE Trans Vis Comput Gr 2011;17(12):1892–901.
       Surg 2008;195(4):508–20.
                                                                                         [20] Brecheisen R, Platel B, Vilanova A, ter H Romeny B. Parameter sensitivity visu-
 [2] Baegert C, Villard C, Schreck P, Soler L, Gangi A. Trajectory optimization for the         alization for DTI ﬁber tracking. IEEE Trans Vis Comput Gr 2009;15(6):1441–8.
       planning of percutaneous radiofrequency ablation of hepatic tumors. Comput
       Aided Surg 2007;12(2):82–90.                                                      [21] Berjano EJ. Theoretical modeling for radiofrequency ablation: state-of-the-art
                                                                                                and challenges for the future. BioMedical Eng OnLine 2006;5(1):24.
 [3] Rieder C, Kroeger T, Schumann C, Hahn HK. GPU-based real-time approxima-
       tion of the ablation zone for radiofrequency ablation. IEEE Trans Visual Comput   [22] Tungjitkusolmun S, Staelin ST, Haemmerich D, Tsai J-Z, Cao H, Webster JG,
       Gr 2011;17(12):1812–21.                                                                  et al. Three-dimensional ﬁnite-element analyses for radio-frequency hepatic
                                                                                                tumor ablation. IEEE Trans Biomed Eng 2002;49(1):3–9.
 [4] Sedlmair M, Heinzl C, Bruckner S, Piringer H, Möller T. Visual param-
       eter space analysis: a conceptual framework. IEEE Trans Vis Comput Gr             [23] Villard C, Soler L, Gangi A. Radiofrequency ablation of hepatic tumors: simula-
       2014;20(12):2161–70 .                                                                    tion, planning, and contribution of virtual reality and haptics. Comput Methods
                                                                                                Biomech Biomed Eng 2005;8(4):215–27.

<a id="p012-b006"></a>

<!-- p012-b006 -->
[24] Kröger T, Altrogge I, Preusser T, Pereira PL, Schmidt D, Weihusen A, et al. Nu-
                                                                                                merical simulation of radio frequency ablation with state dependent mate-
                                                                                                rial parameters in three space dimensions. Berlin, Heidelberg: Springer; 2006.
                                                                                                p. 380–8.

<a id="p012-b007"></a>

<!-- p012-b007 -->
[25] Sapareto SA, Dewey WC. Thermal dose determination in cancer therapy. Int J
                                                                                                Radiat Oncol Biol Phys 1984;10(6):787–800.

<a id="p012-b008"></a>

<!-- p012-b008 -->
[26] Dewhirst MW, Viglianti BL, Lora-Michiels M, Hoopes PJ, Hanson M. Thermal
                                                                                                dose requirement for tissue effect: experimental and clinical ﬁndings. Proc
                                                                                                SPIE Int Soc Opt Eng 2003;4954:37.

<a id="p012-b009"></a>

<!-- p012-b009 -->
[27] Graham S, Chen L, Leitch M, Peters R, Bronskill M, Foster F, et al. Quantifying
                                                                                                tissue damage due to focused ultrasound heating observed by MRI. Mag Res
                                                                                                Med 1999;41(2):321–8.

<a id="p012-b010"></a>

<!-- p012-b010 -->
[28] Altrogge I, Preusser T, Kroger T, Haase S, Patz T, Kirby M. Sensitivity analy-
                                                                                                sis for the optimization of radiofrequency ablation in the presence of material
                                                                                                parameter uncertainty. Int J Uncertain Quant 2012;2(3):295–321.

<a id="p012-b011"></a>

<!-- p012-b011 -->
[29] Bowman H. Heat transfer and thermal dosimetry. J Microwave Power
                                                                                                1981;16(2):121–33.

<a id="p012-b012"></a>

<!-- p012-b012 -->
[30] Preusser T, Scharr H, Krajsek K, Kirby RM. Building blocks for com-
                                                                                                puter vision with stochastic partial differential equations. Int J Comput Vis
                                                                                                2008;80(3):375–405.

<a id="p012-b013"></a>

<!-- p012-b013 -->
[31] Borland D, Ii RMT. Rainbow color map (still) considered harmful. IEEE Comput
                                                                                                Gr Appl 2007;27(2):14–17.

<a id="p012-b014"></a>

<!-- p012-b014 -->
[32] Glaßer S, Saalfeld P, Berg P, Merten N, Preim B. How to evaluate medical visu-
                                                                                                alizations on the example of 3d aneurysm surfaces. In: Bruckner S, Preim B, Vi-
                                                                                                lanova A, Hauser H, Hennemuth A, Lundervold A, editors. Eurographics work-
                                                                                                shop on visual computing for biology and medicine. The Eurographics Associ-
                                                                                                ation; 2016.
