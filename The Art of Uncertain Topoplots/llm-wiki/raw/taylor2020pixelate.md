---
id: "taylor2020pixelate"
title: "Pixelate to Communicate: Visualising Uncertainty in Maps of Disease Risk and Other Spatial Continua"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/taylor2020pixelate.pdf"
source_sha256: "f4a20676832794529fae6241d7865a8f05662d01c9fdb3750fed797161c51326"
extraction_format: 1
---

# Pixelate to Communicate: Visualising Uncertainty in Maps of Disease Risk and Other Spatial Continua — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
arXiv:2005.11993v1 [stat.AP] 25 May 2020  Pixelate to communicate: visualising uncertainty in maps of
                                                        disease risk and other spatial continua

<a id="p001-b002"></a>

<!-- p001-b002 -->
Aimee R Taylor1,a,b, James A Watsonc,d, Caroline O Buckeea

<a id="p001-b003"></a>

<!-- p001-b003 -->
1Corresponding author: ataylor@hsph.harvard.edu

<a id="p001-b004"></a>

<!-- p001-b004 -->
aDepartment of Epidemiology, Harvard T. H. Chan School of Public Health, Boston, MA 02115, USA; bBroad Institute
                                          of MIT and Havard, Cambridge, MA, 02142, USA; cMahidol-Oxford Tropical Medicine Research Unit, Faculty of Tropi-
                                          cal Medicine, Mahidol University, Bangkok, 10400, Thailand; dCentre for Tropical Medicine and Global Health, Nuﬃeld
                                          Department of Medicine, University of Oxford, New Richards Building, Old Road Campus, Roosevelt Drive, Oxford, OX3
                                          7LG, UK

<a id="p001-b005"></a>

<!-- p001-b005 -->
Keywords: Uncertainty visualisation; geostatistics; isopleth risk map; Plasmodium falciparum

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract

<a id="p001-b007"></a>

<!-- p001-b007 -->
Maps have long been been used to visualise estimates of spatial variables, in particular disease burden
                                          and risk. Predictions made using a geostatistical model have uncertainty that typically varies spatially.
                                          However, this uncertainty is diﬃcult to map with the estimate itself and is often not included as a result,
                                          thereby generating a potentially misleading sense of certainty about disease burden or other important vari-
                                          ables. To remedy this, we propose simultaneously visualising predictions and their associated uncertainty
                                          within a single map by varying pixel size. We illustrate our approach using examples of malaria incidence,
                                          but the method could be applied to predictions of any spatial continua with associated uncertainty.

<a id="p001-b008"></a>

<!-- p001-b008 -->
Introduction

<a id="p001-b009"></a>

<!-- p001-b009 -->
The contemporary relevance of disease mapping cannot be overstated in view of pandemics such as covid-19.
                                          Since the removal of a contaminated water pump handle following John Snow’s pioneering map of cholera
                                          in London (1854) [1], disease maps have informed decisions in public health and epidemiology. Increasingly,
                                          researchers, governments, and organisations like the WHO and the UN set their priorities based on spatially
                                          varying predictions of disease burden. Interpolation and extrapolation from observed data using statistical
                                          models allow for prediction of disease burden at arbitrarily ﬁne scales. These predictions have associated
                                          uncertainty. Communication of spatially heterogeneous uncertainty is vital to avoid misinterpretation and
                                          to highlight data gaps.

<a id="p001-b010"></a>

<!-- p001-b010 -->
Maps of disease risk typically depict spatially varying predictions either shaded-in-area (cloropleth risk
                                          map) or distributed over a spatial continuum (isopleth risk map) [1, 2]. We focus on the latter. Isopleth
                                          maps can be used to depict spatial continua of any type, including ﬁxed phenomena (e.g. elevation).
                                          Traditional isopleth maps feature isopleths (e.g. contour lines). Contemporary ones tend to represent
                                          variations across spatial continua using colour and shade.

<a id="p001-b011"></a>

<!-- p001-b011 -->
Predictions depicted by isopleth maps are typically generated using geostatistical or geospatial models
                                          [3, 4]. (Geospatial is a general term that applies to a wide class of models including geostatistical models
                                          that are speciﬁcally concerned with spatial continua). To understand the uncertainty associated with
                                          predictions made using geostatistical models (and their geospatial counterparts), we brieﬂy describe the
                                          geostatistical framework, albeit separate from that of visualisation.

<a id="p001-b012"></a>

<!-- p001-b012 -->
Under a geostatistical model it is assumed that there is a latent spatially continuous stochastic process
                                          (e.g. unobserved malaria risk) that underpins a measurement variable whose realisations we can observe
                                          (e.g. malaria cases) [3]. Given possibly noisy observations of the measurement variable at discrete sampling
                                          locations, a common goal is to predict this variable elsewhere (e.g. predict malaria cases at unsampled

<a id="p001-b013"></a>

<!-- p001-b013 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
locations). Via the covariance structure of the stochastic process, the model imposes spatial correlation
between observations. Typically, the predictive variance for locations distant from sampled locations
exceeds that of nearby predictions. Sampling locations are often spatially heterogeneous (malaria case
observations, for example, are almost always sparse and clustered in places with better access to care).
As such, uncertainty can be highly variable in space (spatial heteroscedasticity). In addition to data on
the measurement variable, spatial data on explanatory variables (e.g. elevation, vegetation) are sometimes
included in the model to improve predictive accuracy and can thus inﬂuence the spatial heteroscedasticity.

<a id="p002-b002"></a>

<!-- p002-b002 -->
Advances in computational methods and large scale data collection, especially for explanatory variables,
support highly resolved predictions (e.g. on a 5 km grid in the latest global malaria maps [5, 6]). This
has led to proliﬁc high-proﬁle mapping exercises in many ﬁelds, notably in public health, e.g. [7, 8, 5, 6].
Highly resolved maps are aesthetically pleasing. However, this high resolution can be extremely misleading,
creating an illusion of precision where there is sometimes none. Maps of spatially varying uncertainty
sometimes accompany predictions in the main text, e.g. [5]. However, due to restricted space, they are
often incomplete (accompany a subset of predictions) or relegated to supplementary ﬁles. Other times
they are simply ignored due to the diﬃculty of visual comparison across multiple maps; see illustrative
example.

<a id="p002-b003"></a>

<!-- p002-b003 -->
We propose varying pixel size as a simple, visually intuitive method to merge predictions and their
uncertainty, thereby ensuring uncertainty visualisation in a single map. To support our proposal and
demonstrate our method, we provide a simple R package, pixelate (github.com/artaylor85/pixelate).

<a id="p002-b004"></a>

<!-- p002-b004 -->
Results

<a id="p002-b005"></a>

<!-- p002-b005 -->
Methodological overview

<a id="p002-b006"></a>

<!-- p002-b006 -->
Our main result is a proposed method to visualise uncertainty in maps of disease risk and other spatial
continua using pixelation. Speciﬁcally, we propose varying pixel size such that areas of high average
uncertainty are unresolved, while areas with high average certainty are resolved (analogous to highly
versus lowly resolved satellite images), thereby inviting a sense of precision only in areas where conﬁdence
is merited. To vary pixel sizes, predictions are ﬁrst grouped into a number of large initial pixels (squares or
rectangles comprising many predictions), whose lower bound is speciﬁed. The average uncertainty of the
predictions within each large initial pixel is then computed; and, for each large initial pixel, predictions are
either averaged across it (if the average uncertainty within it is high), or across smaller pixels nested within
it (if the average uncertainty within it is lower). The resulting plot of averaged predictions is deliberately
and selectively pixelated, similar to a photo that is deliberately and selectively pixelated to disguise a
person’s identity. For each large initial pixel, the size of any nested pixels depends on the quantile interval
into which the associated average uncertainty falls, where quantiles are based on the empirical distribution
of average uncertainty across all large initial pixels, and the number of quantile intervals (thus diﬀerent pixel
sizes) is user-speciﬁed. Quantile interval allocation plots show how uncertainty varies across large initial
pixels; while tables summarising pixel dimensions quantify how pixel size translates to average uncertainty
(see the vignette of package pixelate). The smallest pixel contains a single prediction; the per-pixel
prediction count of larger pixels is calculated according to above mentioned parameters (plus two others
that control the rate at which nested pixels scale); see the documentation of the pixelate function in the
pixelate package. Pixelation can thus be ﬁne tuned according to the needs of the researcher. Pixelation
parameters should be reported alongside pixelated maps, similar to model parameters. It is also important
to report if spatial covariance is accounted for, since pixelation relies on averaging uncertainty at the largest
pixel size; see [9] and the vignette of the pixelate package for full details.

<a id="p002-b007"></a>

<!-- p002-b007 -->
2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
(a) Pixelated prediction map.
                    5

<a id="p003-b002"></a>

<!-- p003-b002 -->
0

<a id="p003-b003"></a>

<!-- p003-b003 -->
Latitude (degrees)   −5                                                                                                                                                              Average
                                                                                                                                                                                     median
                               Pixel                                                                                                                                                 incidence
                               sizes
                                                                                                                                                                                     0.5
                    −10
                                                                                                                                                                                     0.4

<a id="p003-b004"></a>

<!-- p003-b004 -->
0.3

<a id="p003-b005"></a>

<!-- p003-b005 -->
0.2

<a id="p003-b006"></a>

<!-- p003-b006 -->
0.1

<a id="p003-b007"></a>

<!-- p003-b007 -->
0.0

<a id="p003-b008"></a>

<!-- p003-b008 -->
15                       20          25                                                                       30                       35

<a id="p003-b009"></a>

<!-- p003-b009 -->
Longitude (degrees)

<a id="p003-b010"></a>

<!-- p003-b010 -->
(b) Unpixelated prediction map                                                                                                   (c) Uncertainty map

<a id="p003-b011"></a>

<!-- p003-b011 -->
5
                                                                                                                                                     5

<a id="p003-b012"></a>

<!-- p003-b012 -->
0
                                                                                                                                                     0

<a id="p003-b013"></a>

<!-- p003-b013 -->
Latitude (degrees)
                                                                                                                          Latitude (degrees)
 −5                                                                                          −5                                                                                                95% credible
−10                                                                                                                                                                                            interval width
                                                                       Median
                    15                                                 incidence                                                                                                                       0.5
                                                                                                                                                                                                       0.4
                                                                       0.5                                                                                                                             0.3
                                                                                                                                                                                                       0.2
                                                                       0.4                                                                                                                             0.1
                                                                                                                                                                                                       0.0
                                                                       0.3                                                                    −10                                    35

<a id="p003-b014"></a>

<!-- p003-b014 -->
0.2

<a id="p003-b015"></a>

<!-- p003-b015 -->
0.1

<a id="p003-b016"></a>

<!-- p003-b016 -->
0.0

<a id="p003-b017"></a>

<!-- p003-b017 -->
20      25               30      35
                                                                                                                          15
                                          Longitude (degrees)                                                                                           20  25                   30

<a id="p003-b018"></a>

<!-- p003-b018 -->
Longitude (degrees)

<a id="p003-b019"></a>

<!-- p003-b019 -->
Figure 1: Pixelation of predicted 2017 P. falciparum incidence (cases per person per annum) in central
Africa [6]. Panel 1a shows pixelated predictions; panels 1b and 1c show the original predictions and their
uncertainties (adaptations of Figures 4 and S40 of [6]). The bottom-left inset of panel 1b delineates the
central African region. The lower bound on the number of large initial pixels in both the horizontal and
vertical direction was set to 12. Other parameters were set to default values: six diﬀerent pixel sizes (zoom
to see the smallest) that scale by iterative multiplication with factor one.

<a id="p003-b020"></a>

<!-- p003-b020 -->
3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Mapping malaria burden with uncertainty

<a id="p004-b002"></a>

<!-- p004-b002 -->
Our proposed methodological approach supports spatially continuous predictions of any kind provided
that they have an associated measure of uncertainty. We illustrate our method using predicted malaria
incidence: in a single map (Figure 1a) we represent both predictions of Plasmodium falciparum incidence
and the corresponding uncertainty (Figures 1b and 1c, adaptations of Figures 4 and S40 of [6]).

<a id="p004-b003"></a>

<!-- p004-b003 -->
In Figure 1a, areas with high average uncertainty around the predicted P. falciparum incidence are
visualised with large pixels and are thus unresolved, e.g. parts of the Democratic Republic of the Congo;
areas of relative certainty are visualised with smaller pixels and are thus more resolved, e.g. Uganda. The
pixelated risk map also includes areas of missing predictions (blue) and of predictions that are zero with
certainty (white). These are excluded from the pixelation process and thus appear exactly as they do in
the original unpixelated map of predicted incidence (Figure 1b).

<a id="p004-b004"></a>

<!-- p004-b004 -->
By merging into a single map (Figure 1a) predictions (Figure 1b) and their uncertainty (Figure 1c),
pixelation allows the consumer of the map to make decisions based on both types information concurrently.
For example, considering enhanced surveillance, areas of high and low priority can be identiﬁed rapidly:
high priority areas with high but uncertain risk are pixelated and dark; low priority areas with low
but uncertain risk are pixelated and pale (Figure 1a). Meanwhile, resources can be allocated rapidly
among areas with adequate surveillance: high priority areas with certain high risk are resolved and dark;
low priority areas with certain low risk are resolved and pale (Figure 1a). Such operationally relevant
information - critical for policy markers - cannot be extracted from the standalone map of unpixelated
predictions (Figure 1b), and is diﬃcult to extract rapidly from Figures 1b and 1c side-by-side: without
referring to Figure 1a, we challenge the reader to identify accurately and rapidly areas of 1) certain high
risk; 2) uncertain high risk; 3) uncertain low risk and 4) certain low risk.

<a id="p004-b005"></a>

<!-- p004-b005 -->
The variation in pixel size in Figure 1a invites a sense of precision only in areas where conﬁdence is
merited. Among these resolved regions, high certainty is expected where epidemiological data are dense,
e.g. likely Uganda (assuming that the temporal density shown in Figure S1 of [6] correlates with spatial
density). However, information from explanatory variables can also contribute to increased certainty. For
example, despite presumably sparse epidemiological data, the central region of the Albertine rift has low
uncertainty (including many predictions that are zero with certainty), likely due to elevation. In future
work, we will develop interactive maps that provide per-pixel summaries of the diﬀerent contributions to
average certainty. However, this requires enhancing model output as well as its visualisation.

<a id="p004-b006"></a>

<!-- p004-b006 -->
Discussion

<a id="p004-b007"></a>

<!-- p004-b007 -->
The problem of visualising uncertainty in maps of spatial continua is notoriously hard. We propose one so-
lution based on pixelation. Pixelation has been used previously to communicate uncertainty in chloropleth
maps [10]. The R package Vizumap (github.com/lydialucchesi/Vizumap) includes a function pixelate
for cloropleth map pixelation. It also supports other visualisations of mapped uncertainty including bivari-
ate choropleth and exceedance probability (EP) maps [10, 11]. Bivariate maps (e.g. of disease prevalence
and its uncertainty [7]) have been described as visual puzzles: very sophisticated but not very intuitive
[1]. EP maps convey probabilities (e.g. the probability that a disease exceeds a speciﬁed prevalence [8]),
thus provide actionable insight for policy makers [11]. They do not circumvent an illusion of precision,
however.

<a id="p004-b008"></a>

<!-- p004-b008 -->
Our approach averts misleading illusions of precision and is intuitive, but it does have it own limitations.
The perception of area (e.g. pixel size) varies across diﬀerent people [1]. However, in most cases, mapping
aims to provide a relative overview (e.g. to enable policy makers to identify quickly priority regions) not
absolute numbers. Perception may also diﬀer according to expertise: to a geostatistician, smoothness in
the covariance structure is a hallmark of data sparsity, whereas we rely on a non-technical interpretation of
smoothness: regions with relative certainty are depicted using smaller pixels and are thus more resolved,
akin to an information rich satellite image. Since mapping is intended to transfer knowledge e.g. from the
geostatistician to a policy maker, we think its more appropriate to rely on a non-technical interpretation.
Other limitations are surmountable: if there is no spatial variation among pixelated predictions, spatial
variation in uncertainty will be invisible. In this case, it would make more sense to plot uncertainty
directly (e.g. Figure 1c). Finally, it is important to note that pixelation is a visualisation approach only.

<a id="p004-b009"></a>

<!-- p004-b009 -->
4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Visualisation alone cannot correct for inadequate model output (e.g. if the coverage of the prediction
variance is poor, if the predictions are outdated, or if spatial covariance is unaccounted for).

<a id="p005-b002"></a>

<!-- p005-b002 -->
Conclusion

<a id="p005-b003"></a>

<!-- p005-b003 -->
Pixelation provides a simple, ﬂexible, and intuitive way to combine spatially continuous predictions with
their uncertainty thereby enhancing communication and veracity. Uncertainty visualisation for maps of
spatial continua is especially important in public health, where increasingly maps of disease risk are
central for policy planning and research. Our proposed method provides proof of concept. Experiments
are needed to determine the impact of parameter choices, to check for visual distortion, and to compare
with alternative approaches.

<a id="p005-b004"></a>

<!-- p005-b004 -->
Methods

<a id="p005-b005"></a>

<!-- p005-b005 -->
All code was written in R [12]. The package pixelate centres around a single function whose output is
visualised using functions from the packages ggplot2 [13] and sf [14]. Shape ﬁle data used in the plots
were obtained using function getShp from the R package malariaAtlas [15]. Dark red was chosen to
depict higher levels of both incidence and uncertainty following [1]. The optimal choice and interpretation
of colour is beyond the scope of this brief report, however. The script written to generate the plots,
pixelate plots.R, is available online: github.com/jwatowatson/Pixelation.

<a id="p005-b006"></a>

<!-- p005-b006 -->
We illustrate the our proposal using spatial predictions of P. falciparum malaria incidence in 2017 [6],
available from the Malaria Atlas Project. Speciﬁcally, we downloaded posterior predictive summaries of P.
falciparum incidence by selecting ANNUAL MEAN OF PF INCIDENCE at map.ox.ac.uk/malaria-burden-
data-download/. We formatted the downloads using the script format pf incidence.R in the data-raw/
directory of the pixelate source package, available online (github.com/artaylor85/pixelate).

<a id="p005-b007"></a>

<!-- p005-b007 -->
Acknowledgements

<a id="p005-b008"></a>

<!-- p005-b008 -->
A.R.T. and C.O.B. are supported by a Maximizing Investigators Research Award for Early Stage Investi-
gators (R35 GM-124715). The funding source had no involvement in any part of the paper or the decision
to submit it for publication. Thanks are extended to Luke Bornn for helpful discussion.

<a id="p005-b009"></a>

<!-- p005-b009 -->
Conception and design: A.R.T; acquisition of data: J.A.W; supervision: C.O.B; interpretation and writing: all authors
contributed. All authors have no conﬂict of interest to disclose.

<a id="p005-b010"></a>

<!-- p005-b010 -->
References

<a id="p005-b011"></a>

<!-- p005-b011 -->
[1] Edward R Tufte. The visual display of quantitative information, volume 2. Graphics press
      Cheshire, CT, 2001.

<a id="p005-b012"></a>

<!-- p005-b012 -->
[2] Pierre Goovaerts. Geostatistical analysis of disease data: accounting for spatial support and
      population density in the isopleth mapping of cancer mortality risk using area-to-point poisson
      kriging. International Journal of Health Geographics, 5(1):52, 2006.

<a id="p005-b013"></a>

<!-- p005-b013 -->
[3] Peter J Diggle, Jonathan A Tawn, and RA Moyeed. Model-based geostatistics. Journal of the
      Royal Statistical Society: Series C (Applied Statistics), 47(3):299–350, 1998.

<a id="p005-b014"></a>

<!-- p005-b014 -->
[4] Tomislav Hengl, Madlene Nussbaum, Marvin N Wright, Gerard BM Heuvelink, and Benedikt
      Gr¨aler. Random forest as a generic framework for predictive modeling of spatial and spatio-
      temporal variables. PeerJ, 6:e5518, 2018.

<a id="p005-b015"></a>

<!-- p005-b015 -->
5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
[5] Katherine E Battle, Tim CD Lucas, Michele Nguyen, Rosalind E Howes, Anita K Nandi,
      Katherine A Twohig, Daniel A Pfeﬀer, Ewan Cameron, Puja C Rao, Daniel Casey, et al.
      Mapping the global endemicity and clinical burden of plasmodium vivax, 2000–17: a spatial
      and temporal modelling study. The Lancet, 394(10195):332–343, 2019.

<a id="p006-b002"></a>

<!-- p006-b002 -->
[6] Daniel J Weiss, Tim CD Lucas, Michele Nguyen, Anita K Nandi, Donal Bisanzio, Katherine E
      Battle, Ewan Cameron, Katherine A Twohig, Daniel A Pfeﬀer, Jennifer A Rozier, et al.
      Mapping the global prevalence, incidence, and mortality of Plasmodium falciparum, 2000–17:
      a spatial and temporal modelling study. The Lancet, 394(10195):322–331, 2019.

<a id="p006-b003"></a>

<!-- p006-b003 -->
[7] Local Burden of Disease Child Growth Failure Collaborators and others. Mapping child
      growth failure across low-and middle-income countries. Nature, 577(7789):231, 2020.

<a id="p006-b004"></a>

<!-- p006-b004 -->
[8] Kebede Deribe, Aimable Mbituyumuremyi, Jorge Cano, Mbonigaba Jean Bosco, Emanuele
      Giorgi, Eugene Ruberanziza, Ursin Bayisenge, Uwayezu Leonard, Jean Paul Bikorimana, An-
      iceth Rucogoza, et al. Geographical distribution and prevalence of podoconiosis in rwanda: a
      cross-sectional country-wide survey. The Lancet Global Health, 7(5):e671–e680, 2019.

<a id="p006-b005"></a>

<!-- p006-b005 -->
[9] Peter W Gething, Anand P Patil, and Simon I Hay. Quantifying aggregated uncertainty in
      Plasmodium falciparum malaria prevalence and populations at risk via eﬃcient space-time
      geostatistical joint simulation. PLoS Computational Biology, 6(4):e1000724, 2010.

<a id="p006-b006"></a>

<!-- p006-b006 -->
[10] Lydia R Lucchesi and Christopher K Wikle. Visualizing uncertainty in areal data with bivari-
      ate choropleth maps, map pixelation and glyph rotation. Stat, 6(1):292–302, 2017.

<a id="p006-b007"></a>

<!-- p006-b007 -->
[11] PM Kuhnert, DE Pagendam, R Bartley, DW Gladish, SE Lewis, and ZT Bainbridge. Making
      management decisions in the face of uncertainty: a case study using the burdekin catchment
      in the great barrier reef. Marine and Freshwater Research, 69(8):1187–1200, 2018.

<a id="p006-b008"></a>

<!-- p006-b008 -->
[12] R Core Team. R: A Language and Environment for Statistical Computing. R Foundation for
      Statistical Computing, Vienna, Austria, 2018.

<a id="p006-b009"></a>

<!-- p006-b009 -->
[13] Hadley Wickham. ggplot2: Elegant Graphics for Data Analysis. Springer-Verlag New York,
      2016.

<a id="p006-b010"></a>

<!-- p006-b010 -->
[14] Edzer Pebesma. Simple Features for R: Standardized Support for Spatial Vector Data. The
      R Journal, 10(1):439–446, 2018.

<a id="p006-b011"></a>

<!-- p006-b011 -->
[15] Daniel Pfeﬀer, Tim Lucas, Daniel May, Joseph Harris, Jennifer Rozier, Katherine Twohig,
      Ursula Dalrymple, Carlos Guerra, Catherine Moyes, Mike Thorn, Michele Nguyen, Samir
      Bhatt, Ewan Cameron, Daniel Weiss, Rosalind Howes, Katherine Battle, Harry Gibson, and
      Peter Gething. malariaatlas: an r interface to global malariometric data hosted by the malaria
      atlas project. Malaria Journal, 17(1):352, 2018.

<a id="p006-b012"></a>

<!-- p006-b012 -->
6
