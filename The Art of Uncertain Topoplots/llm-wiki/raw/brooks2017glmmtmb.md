---
id: "brooks2017glmmtmb"
title: "glmmTMB Balances Speed and Flexibility Among Packages for Zero-inflated Generalized Linear Mixed Modeling"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/brooks2017glmmtmb.pdf"
source_sha256: "7708f39ef6548c89fa0012e2d2e527bd7e5a14dc331ec2a3584ef00697b5d681"
extraction_format: 1
---

# glmmTMB Balances Speed and Flexibility Among Packages for Zero-inflated Generalized Linear Mixed Modeling — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                 378

<a id="p001-b002"></a>

<!-- p001-b002 -->
glmmTMB Balances Speed and Flexibility

<a id="p001-b003"></a>

<!-- p001-b003 -->
Among Packages for Zero-inﬂated

<a id="p001-b004"></a>

<!-- p001-b004 -->
Generalized Linear Mixed Modeling

<a id="p001-b005"></a>

<!-- p001-b005 -->
by Mollie E. Brooks, Kasper Kristensen, Koen J. van Benthem, Arni Magnusson, Casper W. Berg,
Anders Nielsen, Hans J. Skaug, Martin Mächler, Benjamin M. Bolker

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract Count data can be analyzed using generalized linear mixed models when observations
are correlated in ways that require random effects. However, count data are often zero-inﬂated,
containing more zeros than would be expected from the typical error distributions. We present a new
package, glmmTMB, and compare it to other R packages that ﬁt zero-inﬂated mixed models. The
glmmTMB package ﬁts many types of GLMMs and extensions, including models with continuously
distributed responses, but here we focus on count responses. glmmTMB is faster than glmmADMB,
MCMCglmm, and brms, and more ﬂexible than INLA and mgcv for zero-inﬂated modeling. One
unique feature of glmmTMB (among packages that ﬁt zero-inﬂated mixed models) is its ability to
estimate the Conway-Maxwell-Poisson distribution parameterized by the mean. Overall, its most
appealing features for new users may be the combination of speed, ﬂexibility, and its interface’s
similarity to lme4.

<a id="p001-b007"></a>

<!-- p001-b007 -->
Introduction

<a id="p001-b008"></a>

<!-- p001-b008 -->
Observed response variables are often in the form of discrete count data, e.g., the number of times that
owl nestlings beg for food (Roulin and Bersier, 2007), counts of salamanders in streams (Price et al.,
2016), or counts of parasite eggs in fecal samples of sheep (Denwood et al., 2008). These counts are
often analyzed using generalized linear models (GLMs) and their extensions (O’Hara and Kotze, 2010;
Wilson and Grenfell, 1997). GLMs quantify how expected counts change as a function of predictor
variables, e.g., nestlings change their behavior depending on which parent they interact with (Roulin
and Bersier, 2007), salamander abundance decreases in streams affected by coal mining (Price et al.,
2016), and helminth infection intensity in sheep decreases in response to treatment with anthelmintic
drugs (Wang et al., 2017). Repeated measurements on the same individual, at the same location, or
observations during the same time period are often correlated; this correlation can be accounted for
using random effects in generalized linear mixed models (GLMMs; Bolker et al., 2009; Bolker, 2015).

<a id="p001-b009"></a>

<!-- p001-b009 -->
These types of count data are commonly modeled with GLMs and GLMMs using either Poisson
or negative binomial distributions. For the Poisson distribution, the variance is equal to the mean.
When data are overdispersed — meaning the variance is larger than the mean — they are often instead
modeled using the negative binomial distribution, which can be deﬁned as a mixture of Poisson
distributions with Gamma-distributed rates. Overdispersion can also be addressed by adding a
random effect with one level for each observation, i.e., a log-normal Poisson distribution (Elston et al.,
2001; Hadﬁeld, 2010; Harrison, 2014, 2015). Ignoring overdispersion causes conﬁdence intervals to
be too narrow and inﬂates the rate of false positives in statistical tests (Rhodes, 2015). When data
are either over- or underdispersed, they can be modeled with the lesser-known, Conway-Maxwell-
Poisson distribution (Shmueli et al., 2005; Lynch et al., 2014; Barriga and Louzada, 2014). Depending
on the dispersion, the upper tail of the Conway-Maxwell-Poisson distribution can be either longer
or shorter than that of the Poisson (Sellers and Shmueli, 2010). With two parameters, the Conway-
Maxwell-Poisson is a generalization of the Poisson distribution and, depending on the dispersion
parameter, it also includes the Bernoulli and geometric distributions as special cases (Sellers and
Shmueli, 2010). Among other generalizations, the Sichel and Delaporte distributions (Stasinopoulos
et al., 2017) provide ﬂexibility in skewness in addition to dispersion.

<a id="p001-b010"></a>

<!-- p001-b010 -->
For these distributions, the expected number of zeros decreases as the mean increases. However,
when multiple processes underlie the observed counts, the counts can contain many zeros even if the
mean is much greater than zero. For example, an observation of a stream with zero salamanders could
be a “structural” zero due to the stream being uninhabitable due to mining waste, or a “sampling”
zero due to the combination of a low mean (due to poor ecological suitability and/or low detectability)
and sampling variation (Price et al., 2016). Zero-inﬂated (more broadly zero-altered) GLMs allow us
to model count data using a mixture of a Poisson, negative binomial, or Conway-Maxwell-Poisson
distribution and a structural zero component. Models that ignore zero-inﬂation, or attempt to handle
it in the same way as simple overdispersion, can yield biased parameter estimates (Harrison, 2014).

<a id="p001-b011"></a>

<!-- p001-b011 -->
In this article, we outline the R packages available for ﬁtting models to count data while introducing
glmmTMB. We assume that the reader already has a basic understanding of GLMs (Buckley, 2015),

<a id="p001-b012"></a>

<!-- p001-b012 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                              379

<a id="p002-b002"></a>

<!-- p002-b002 -->
GLMMs (Bolker, 2015), and zero-altered models (Zeileis et al., 2008; Harrison, 2014)).

<a id="p002-b003"></a>

<!-- p002-b003 -->
Several R packages are available for ﬁtting zero-inﬂated models: pscl, INLA, MCMCglmm,
glmmADMB, mgcv, brms, and gamlss (Table 1; Zeileis et al., 2008; Rue et al., 2009; Hadﬁeld, 2010;
Skaug et al., 2012; Wood et al., 2016; Bürkner, 2017; Stasinopoulos et al., 2017). The widely-used pscl
package can ﬁt zero-inﬂated and hurdle GLMs with predictor variables on the zero-inﬂation using
maximum likelihood estimation (MLE: Zeileis et al., 2008). For example, pscl can be used to test
the hypothesis that sheep fecal egg counts depend on age and structural zeros depend on genotype.
However, pscl cannot model the correlation within sampling units caused by repeated samples; this
requires random effects. Omitting random effects and thereby ignoring correlation makes statistical
inference anti-conservative (Bolker et al., 2009; Bolker, 2015). Several other packages have similar
capabilities for ﬁtting zero-inﬂated GLMs (ﬂexmix, MXM, VGAM: Grün and Leisch, 2008; Lagani
et al., 2017; Yee, 2017), but in this paper we focus on packages that can also estimate random effects.
One such package is glmmADMB which can ﬁt zero-inﬂated GLMMs (Skaug et al., 2012). However,
glmmADMB cannot ﬁt models where the degree of zero-inﬂation varies across observational units;
thus, it is only appropriate for models where all observational units have an equal probability of
producing a structural zero. INLA has the same limitation as glmmADMB (Rue et al., 2009). The
mgcv package can only ﬁt zero-inﬂated GLMMs with predictors of zero-inﬂation when using a Poisson
distribution (Wood et al., 2016). The MCMCglmm and brms packages can ﬁt zero-inﬂated GLMMs
with predictors of zero-inﬂation, but they are relatively slow (as we will show) because they rely on
Markov chain Monte Carlo (MCMC) sampling (Bürkner, 2017; Hadﬁeld, 2010). gamlss is a ﬂexible
package that ﬁts generalized additive models with predictors on all parameters of a distribution; its
scope includes several zero-inﬂated and zero-altered distributions (Stasinopoulos et al., 2017).

<a id="p002-b004"></a>

<!-- p002-b004 -->
The list of features documented here is not exhaustive. It should be appreciated that brms, gamlss
and MCMCglmm have additional features that go beyond the scope of zero-inﬂated GLMMs (Bürkner,
2017; Stasinopoulos et al., 2017; Hadﬁeld, 2010). We focus on the process of ﬁtting models, largely
neglecting questions of statistical frameworks (frequentist vs. Bayesian) or post-ﬁtting procedures
such as inference and prediction. For example, having MCMC samples from a ﬁtted model allows a
wide range of inferential and predictive procedures.

<a id="p002-b005"></a>

<!-- p002-b005 -->
Here we introduce a new R package, glmmTMB, that estimates GLMs, GLMMs and extensions
of GLMMs including zero-inﬂated and hurdle GLMMs using ML. The ability to ﬁt these types of
models quickly and using a single package will make it easier to perform model selection. We focus
on zero-inﬂated counts, but note that there are many other distributions available in glmmTMB,
including continuous distributions. We demonstrate the package using two examples without going
into details of the reasons why a user would want to ﬁt these models. We use an example of salamander
abundance to show how to ﬁt and compare zero-inﬂated and hurdle GLMMs and then how to extract
results from a model. We then use variations of the salamander data to compare how the timings of
different packages scale with the number of observations and random effect levels. We use a classic
example of owl nestling behavior to compare the timing and parameter estimates from glmmTMB
with other R packages.

<a id="p002-b006"></a>

<!-- p002-b006 -->
Implementation of glmmTMB

<a id="p002-b007"></a>

<!-- p002-b007 -->
The design goal of glmmTMB is to extend the ﬂexibility of GLMMs in R while maintaining a familiar
interface. To maximize ﬂexibility and speed, glmmTMB’s estimation is done using the TMB package
(Kristensen et al., 2016), but users need not be familiar with TMB. We based glmmTMB’s interface
(e.g., formula syntax) on the lme4 package — one of the most widely used R packages for ﬁtting
GLMMs (Bates et al., 2015). Like lme4, glmmTMB uses MLE and the Laplace approximation to
integrate over random effects; unlike lme4, glmmTMB does not have the alternative options of doing
restricted maximum likelihood (REML) estimation nor using Gauss-Hermite quadrature to integrate
over random effects (Bolker et al., 2009; Bolker, 2015). The Laplace approximation may perform poorly
when there is little information available on each random effect level (Ogden, 2015). REML may be
added to glmmTMB in the future. The underlying implementation using TMB is a fundamental
difference compared to lme4 and provides glmmTMB with a speed advantage when estimating
non-Gaussian models (Figures 1 and 2) and gives it greater ﬂexibility in the classes of distributions it
can ﬁt (Table 1).

<a id="p002-b008"></a>

<!-- p002-b008 -->
The ﬂexibility of glmmTMB enables users to ﬁt and compare many varieties of models with
assurance that the log-likelihood values are calculated in a consistent way. Comparing likelihoods of
models ﬁt by multiple packages must be done carefully because some packages drop constants from
the log-likelihood calculations while others do not.

<a id="p002-b009"></a>

<!-- p002-b009 -->
A glmmTMB model has four main components: a conditional model formula, a distribution for
the conditional model, a dispersion model formula, and a zero-inﬂation model formula. Simple GLMs
and GLMMs can be ﬁt using the conditional model while leaving the zero-inﬂation and dispersion

<a id="p002-b010"></a>

<!-- p002-b010 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                                           380

<a id="p003-b002"></a>

<!-- p003-b002 -->
Feature                       glmmTMB      glmmADMB  MCMCglmm        brms  INLA     mgcv    gamlss
hurdle models1
predictors of zero-inﬂation             3                         5             10       2         2
predictors of dispersion                4                                                          2
zero-truncated distributions            6                                                          2
nbinom2 distribution                    9
nbinom1 distribution
compois distribution

<a id="p003-b003"></a>

<!-- p003-b003 -->
Delaporte distribution
Sichel distribution

<a id="p003-b004"></a>

<!-- p003-b004 -->
geometric distribution
PIG distribution

<a id="p003-b005"></a>

<!-- p003-b005 -->
weights

<a id="p003-b006"></a>

<!-- p003-b006 -->
offsets

<a id="p003-b007"></a>

<!-- p003-b007 -->
various RE structures
RE cor across components 7
MLE
MCMC samples8
multivariate responses 11
GAM 12

<a id="p003-b008"></a>

<!-- p003-b008 -->
Table 1: Features of packages that are used for modeling zero-inﬂated count data. This table only

<a id="p003-b009"></a>

<!-- p003-b009 -->
contains packages that can at least ﬁt zero-inﬂated Poisson GLMMs. lme4 is omitted because it

<a id="p003-b010"></a>

<!-- p003-b010 -->
can only estimate zero-inﬂation when wrapped in an expectation maximization algorithm (Bolker
et al., 2013). nbinom2 and nbinom1 are negative binomial distributions in which the variance increases
quadratically and linearly (respectively) with the mean. compois is the Conway-Maxwell-Poisson

<a id="p003-b011"></a>

<!-- p003-b011 -->
distribution. PIG is the Poisson inverse Gaussian distribution. Notes: 1 We restrict this to mean a single function

<a id="p003-b012"></a>

<!-- p003-b012 -->
call, rather than two separate models. 2 Not available with zero-inﬂation. 3 Conway-Maxwell-Poisson distribution parameterized

<a id="p003-b013"></a>

<!-- p003-b013 -->
by the mean. 4 Weights are often used to reduce the inﬂuence of some observations over others, e.g., Gurevitch and Hedges, 1999;
additionally, glmmTMB’s dispersion formula can be used to model heteroskedasticity. 5 Offsets can be implemented using priors. 6
See vignette("covstruct") for details. 7 Some packages allow for correlation across random effects from different components of

<a id="p003-b014"></a>

<!-- p003-b014 -->
the model (e.g., conditional and zero-inﬂation). 8 Here, we mean that MCMC samples can be obtained from an estimated model

<a id="p003-b015"></a>

<!-- p003-b015 -->
(i.e., joint samples from the full distribution, conditional on the data) whether it is estimated using MCMC sampling or MLE. In
the case of MLE, ﬂat priors are used for MCMC sampling and chains are initiated at the ML estimate. 9 See vignette("mcmc") for

<a id="p003-b016"></a>

<!-- p003-b016 -->
details. 10 This feature is available and widely used e.g., Chevin et al., 2015, but apparently unsupported by any formal evaluation.

<a id="p003-b017"></a>

<!-- p003-b017 -->
11 We exclude the possibility that the correlation structure of random effects makes a model mathematically equivalent to a

<a id="p003-b018"></a>

<!-- p003-b018 -->
multivariate response. 12 Here, we mean generalized additive modeling with automatic smoothness selection. However, a spline
can be included in any of these methods using the bs or ns functions from the splines package.

<a id="p003-b019"></a>

<!-- p003-b019 -->
formulas at their default values. The mean of the conditional model is speciﬁed using a two-sided
formula with the response variable on the left and predictors on the right, potentially including
random effects and offsets. This formula uses the same syntax as lme4. For example, if salamander
counts vary by species (spp) and vary randomly by site, then the formula for the dependence of mean
count on species could be

<a id="p003-b020"></a>

<!-- p003-b020 -->
count ~ spp + (1 | site)

<a id="p003-b021"></a>

<!-- p003-b021 -->
The distribution around the mean of the conditional model is speciﬁed using the argument family.
For the types of count data described in the introduction, the distribution will typically be either
Poisson or negative binomial. The Conway-Maxwell-Poisson is a less commonly known distribution
for count data that is ﬂexible enough to ﬁt both over- and underdispersed data. Following the standard
of glmmTMB described above, the Conway-Maxwell-Poisson distribution (family = compois) is
parameterized with the mean (Huang, 2017), which differs from the COMPoissonReg package(Sellers
et al., 2017). The Poisson, Conway-Maxwell-Poisson, and negative binomial distributions use a
log link by default, but other links can be speciﬁed as in family = poisson(link = "identity").
glmmTMB provides two parameterizations of the negative binomial which differ in the dependence
of the variance (σ2) on the mean (µ). For family = nbinom1, the variance increases linearly with the
mean as σ2 = µ(1 + α), with α > 0; for family = nbinom2, the variance increases quadratically with
the mean as σ2 = µ(1 + µ/θ), with θ > 0 (Hardin and Hilbe, 2007). For the Conway-Maxwell-Poisson
distribution, there is no closed form equation for the variance (Huang, 2017).

<a id="p003-b022"></a>

<!-- p003-b022 -->
With the default dispersion model (dispformula = ~ 1), the dispersion parameter (e.g., α or θ
for the negative binomial distribution) is identical for each observation. Alternatively, the dispersion
parameter can vary with ﬁxed effects; in this case, the dispersion model uses a log link. The dispersion
model can be used to account for heteroskedasticity. For example, if the response is more variable
(relative to the mean) as the year progresses, then a model with either negative binomial distribution
might use the one-sided formula dispformula = ~ DOY where DOY is the day of the year. When the
same variables are in the conditional and dispersion models, the mean-variance relationship can be
manipulated, but this could potentially lead to non-convergence issues. A description of the dispersion

<a id="p003-b023"></a>

<!-- p003-b023 -->
The R Journal Vol. 9/2, December 2017                                      ISSN 2073-4859

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                               381

<a id="p004-b002"></a>

<!-- p004-b002 -->
parameter for each distribution can be accessed by typing ?sigma.glmmTMB in R.
     The zero-inﬂation model describes the probability of observing an extra (i.e., structural) zero that

<a id="p004-b003"></a>

<!-- p004-b003 -->
is not generated by the conditional model. Zero-inﬂation creates an extra point mass of zeros in the
response distribution; the overall distribution is a mixture of the conditional model and zero-inﬂation
model (Lambert, 1992; Rhodes, 2015). The zero-inﬂation probability is bounded between zero and
one by using a logit link. For example, if salamanders emerged seasonally at each site, such that a
structural zero could occur either because a site was contaminated or because it was visited too early
in the season, then the model could include the one-sided formula ziformula = ~ DOY. The probability
of producing a structural zero can be modeled as equal for all observations with ziformula = ~ 1. In
glmmTMB, it is possible to include random effects in the conditional and zero-inﬂation models, but
not the dispersion model.

<a id="p004-b004"></a>

<!-- p004-b004 -->
Installation of glmmTMB

<a id="p004-b005"></a>

<!-- p004-b005 -->
The package is available from The Comprehensive R Archive Network (CRAN) via the command
install.packages("glmmTMB"). The current version is 0.2.0. Development versions are available from
GitHub and can be installed using devtools (Wickham and Chang, 2017). Current details for installing
development versions should be accessed on the GitHub page https://github.com/glmmTMB/glmmTMB.

<a id="p004-b006"></a>

<!-- p004-b006 -->
Examples and benchmarks

<a id="p004-b007"></a>

<!-- p004-b007 -->
To illustrate how to use glmmTMB and to compare it to other packages, we applied it to two data sets
that are distributed with glmmTMB. Additional code and graphs for these examples can be found in
Appendicies A and B.

<a id="p004-b008"></a>

<!-- p004-b008 -->
ABUNDANCE OF SALAMANDERS IN STREAMS

<a id="p004-b009"></a>

<!-- p004-b009 -->
Salamander data We demonstrate how to use features of glmmTMB to do model selection and output
model results using a data set of the abundance of salamanders (Figure 3). They were observed four
times at 23 sites in streams, some of which were impacted by coal mining; multiple species and life
stages of salamanders were observed. The data set contains covariates that may affect the habitat
suitability of a site and the ability of researchers to capture salamanders that inhabit the site (Price
et al., 2016, 2015). Price et al. analyzed the data using a Bayesian model with an ecological and a
sampling component; abundance was estimated with a hurdle Poisson model and then observations
were modeled as binomial samples from the abundance.

<a id="p004-b010"></a>

<!-- p004-b010 -->
Model ﬁtting and selection We ﬁt GLMMs, zero-inﬂated GLMMs, and hurdle models to the sala-
mander data with Poisson, Conway-Maxwell-Poisson, and negative binomial distributions on the
conditional model. For simplicity, we neglected some possible covariates. As a null model, we assumed
that counts varied by species (spp) and randomly by site (site). We ﬁt models where the mean count
additionally depended on mining status (mined). Our full zero-inﬂated GLMMs allowed both the
conditional and zero-inﬂation models to differ between mined and unmined sites. Full zero-inﬂated
and hurdle negative binomial GLMMs were ﬁt using the following commands (respectively) :

<a id="p004-b011"></a>

<!-- p004-b011 -->
zinb = glmmTMB(count~spp * mined + (1|site), zi=~spp * mined,
            data=Salamanders, family=nbinom2)

<a id="p004-b012"></a>

<!-- p004-b012 -->
hnb = glmmTMB(count~spp * mined + (1|site), zi=~spp * mined,
            data=Salamanders, family=truncated_nbinom2)

<a id="p004-b013"></a>

<!-- p004-b013 -->
As is generally the case for model formulas in R, the * indicates an interaction plus main effects. We
used Akaike information criteria (AIC) to compare all models via the AICtab function from the bbmle
package (Bolker and Team, 2017). For convenience, glmmTMB reports the log-likelihood of unconverged
models as NA and version 1.0.19 of bbmle puts these models at the bottom of AIC tables. The code for
ﬁtting these models and doing model selection is presented in Appendix A.

<a id="p004-b014"></a>

<!-- p004-b014 -->
Of the models we considered, the most parsimonious was a Conway-Maxwell-Poisson GLMM that
allowed counts to vary with species, mining, and their interaction. It did not include zero-inﬂation,
as is common in abundance models (Warton, 2005). Two zero-inﬂated negative binomial and one
zero-inﬂated Conway-Maxwell-Poisson model did not converge. Failed convergence is typically
caused by trying to estimate parameters for which the data do not contain information. Models that
do not converge should not be considered in model comparison. General model convergence issues
are discussed in vignette("troubleshooting",package="glmmTMB").

<a id="p004-b015"></a>

<!-- p004-b015 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                               382

<a id="p005-b002"></a>

<!-- p005-b002 -->
Model summary The summary of simple GLMMs from glmmTMB is modeled on the familiar
output format of lme4. To demonstrate the extra output from zero-inﬂation and dispersion models,
we present the summary from a more complicated model.

<a id="p005-b003"></a>

<!-- p005-b003 -->
glmmTMB(count ~ mined + (1|site), zi=~mined , disp=~DOY, Salamanders, family=nbinom2)

<a id="p005-b004"></a>

<!-- p005-b004 -->
Following the arguments in the function call above, this model allows the conditional mean to
depend on whether or not a site was mined and to vary randomly by site. It allows the number of
structural (i.e., extra) zeros to depend on mining. Additionally, it allows the dispersion parameter to
depend on the day of the year. This model can be represented by the following set of equations

<a id="p005-b005"></a>

<!-- p005-b005 -->
µ = E(count|u, NSZ) = exp(β0 + βminedno + u),  (1)

<a id="p005-b006"></a>

<!-- p005-b006 -->
u  ∼     N  0,  σ2  ,                          (2)

<a id="p005-b007"></a>

<!-- p005-b007 -->
u

<a id="p005-b008"></a>

<!-- p005-b008 -->
σ2 = Var(count|u, NSZ) = µ(1 + µ/θ),           (3)

<a id="p005-b009"></a>

<!-- p005-b009 -->
logit(p) = β0(zi) + βminedno (zi) , (4)

<a id="p005-b010"></a>

<!-- p005-b010 -->
(disp) (disp)
                      log(θ) = β0 + βDOY · DOY,                              (5)

<a id="p005-b011"></a>

<!-- p005-b011 -->
where u is a site speciﬁc random effect, NSZ is the event “non-structural zero“, p = 1 − Pr(NSZ) is
the zero inﬂation probability, and β’s are regression coefﬁcients with subscript denoting covariate/level
(with 0 denoting intercept).

<a id="p005-b012"></a>

<!-- p005-b012 -->
summary(glmmTMB(count~mined+(1|site), zi=~mined , disp=~DOY, Salamanders, family=nbinom2))

<a id="p005-b013"></a>

<!-- p005-b013 -->
#> Family: nbinom2 ( log )

<a id="p005-b014"></a>

<!-- p005-b014 -->
#> Formula:            count ~ mined + (1 | site)

<a id="p005-b015"></a>

<!-- p005-b015 -->
#> Zero inflation:               ~mined

<a id="p005-b016"></a>

<!-- p005-b016 -->
#> Dispersion:                   ~DOY

<a id="p005-b017"></a>

<!-- p005-b017 -->
#> Data: Salamanders

<a id="p005-b018"></a>

<!-- p005-b018 -->
#>

<a id="p005-b019"></a>

<!-- p005-b019 -->
#>      AIC     BIC logLik deviance df.resid

<a id="p005-b020"></a>

<!-- p005-b020 -->
#> 1735 1767 -861 1721                               637

<a id="p005-b021"></a>

<!-- p005-b021 -->
#>

<a id="p005-b022"></a>

<!-- p005-b022 -->
#> Random effects:

<a id="p005-b023"></a>

<!-- p005-b023 -->
#>

<a id="p005-b024"></a>

<!-- p005-b024 -->
#> Conditional model:

<a id="p005-b025"></a>

<!-- p005-b025 -->
#> Groups Name                Variance Std.Dev.

<a id="p005-b026"></a>

<!-- p005-b026 -->
#> site (Intercept) 0.134 0.366

<a id="p005-b027"></a>

<!-- p005-b027 -->
#> Number of obs: 644, groups: site, 23

<a id="p005-b028"></a>

<!-- p005-b028 -->
#>

<a id="p005-b029"></a>

<!-- p005-b029 -->
#> Conditional model:

<a id="p005-b030"></a>

<!-- p005-b030 -->
#>              Estimate Std. Error z value Pr(>|z|)

<a id="p005-b031"></a>

<!-- p005-b031 -->
#> (Intercept) -0.540            0.376 -1.44          0.15

<a id="p005-b032"></a>

<!-- p005-b032 -->
#> minedno          1.424        0.365 3.90 0.000098 ***

<a id="p005-b033"></a>

<!-- p005-b033 -->
#> ---

<a id="p005-b034"></a>

<!-- p005-b034 -->
#> Signif. codes: 0 *** 0.001 ** 0.01 * 0.05 . 0.1                  1

<a id="p005-b035"></a>

<!-- p005-b035 -->
#>

<a id="p005-b036"></a>

<!-- p005-b036 -->
#> Zero-inflation model:

<a id="p005-b037"></a>

<!-- p005-b037 -->
#>              Estimate Std. Error z value Pr(>|z|)

<a id="p005-b038"></a>

<!-- p005-b038 -->
#> (Intercept) 0.256             0.487 0.53 0.5988

<a id="p005-b039"></a>

<!-- p005-b039 -->
#> minedno      -2.244           0.745 -3.01 0.0026 **

<a id="p005-b040"></a>

<!-- p005-b040 -->
#> ---

<a id="p005-b041"></a>

<!-- p005-b041 -->
#> Signif. codes: 0 *** 0.001 ** 0.01 * 0.05 . 0.1                  1

<a id="p005-b042"></a>

<!-- p005-b042 -->
#>

<a id="p005-b043"></a>

<!-- p005-b043 -->
#> Dispersion model:

<a id="p005-b044"></a>

<!-- p005-b044 -->
#>              Estimate Std. Error z value Pr(>|z|)

<a id="p005-b045"></a>

<!-- p005-b045 -->
#> (Intercept) 0.0278            0.3177 0.09          0.93

<a id="p005-b046"></a>

<!-- p005-b046 -->
#> DOY          -0.3947          0.1537 -2.57             0.01 *

<a id="p005-b047"></a>

<!-- p005-b047 -->
#> ---

<a id="p005-b048"></a>

<!-- p005-b048 -->
#> Signif. codes: 0 *** 0.001 ** 0.01 * 0.05 . 0.1                  1

<a id="p005-b049"></a>

<!-- p005-b049 -->
This summary can be broken down into ﬁve sections. The top section is a general overview
containing a description of the model speciﬁcation (Family, Formula, Zero inflation, Dispersion,

<a id="p005-b050"></a>

<!-- p005-b050 -->
The R Journal Vol. 9/2, December 2017                                        ISSN 2073-4859

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                             383

<a id="p006-b002"></a>

<!-- p006-b002 -->
Data) and resulting information criteria. The information criteria can only be compared to models

<a id="p006-b003"></a>

<!-- p006-b003 -->
ﬁtted by packages that, like, glmmTMB, compute the full form of the log-likelihood without dropping
constant terms. The second section describes the variability of the Random effects. In this model,

<a id="p006-b004"></a>

<!-- p006-b004 -->
we only had random effects in the conditional model (equation 1), but random effects from the zero-

<a id="p006-b005"></a>

<!-- p006-b005 -->
inﬂation  model  (equation    4)  could  also  appear  here.  The  estimated  variance  0.134  is  σ2  in  equation  2.

<a id="p006-b006"></a>

<!-- p006-b006 -->
u
The third section describes the coefﬁcients of the Conditional model (β0 and βminedno in equation 1)

<a id="p006-b007"></a>

<!-- p006-b007 -->
including Wald Z statistics and p-values. Apart from the intercept, the estimates are all contrasts as is

<a id="p006-b008"></a>

<!-- p006-b008 -->
standard in regression models. This model has a log link as stated in the top line of the summary. The
fourth section describes the Zero-inflation model similarly to the Conditional model except that

<a id="p006-b009"></a>

<!-- p006-b009 -->
this model has a logit link. The zero-inﬂation model estimates the probability of an extra zero such that
a positive contrast indicates a higher chance of absence (e.g. minedno <0 means fewer absences in sites

<a id="p006-b010"></a>

<!-- p006-b010 -->
unaffected by mining); this is the opposite of the conditional model where a positive contrast indicates
a higher abundance (e.g., minedno >0 means higher abundances in sites unaffected by mining). The
estimates in this section correspond to β0(zi) and βminedno (zi) in equation 4. The last section provides
estimated coefﬁcients from the Dispersion model (equation 5), which uses a log link to keep the

<a id="p006-b011"></a>

<!-- p006-b011 -->
dispersion parameter θ positive. In contrast, a model with the default (simple) dispersion model

<a id="p006-b012"></a>

<!-- p006-b012 -->
would report the single dispersion parameter on the natural (rather than log) scale. To interpret the
dispersion parameters of any distribution, see ?sigma.glmmTMB.

<a id="p006-b013"></a>

<!-- p006-b013 -->
The current version of the summary function does not display uncertainty estimates for the random

<a id="p006-b014"></a>

<!-- p006-b014 -->
effects nor for single dispersion parameters, but conﬁdence intervals can be calculated using the
confint function. See ?confint.glmmTMB for details. All conﬁdence intervals produced by the current
version of the confint function are Wald intervals, based on the standard errors calculated using the

<a id="p006-b015"></a>

<!-- p006-b015 -->
delta method for the parameter on the scale of the internal parameterization (which varies by family).

<a id="p006-b016"></a>

<!-- p006-b016 -->
Additional model output using the predict and simulate functions from glmmTMB is demonstrated

<a id="p006-b017"></a>

<!-- p006-b017 -->
in appendix A (Figures 4, 5, 6, and 7).

<a id="p006-b018"></a>

<!-- p006-b018 -->
Timing comparisons Because glmmTMB is the only package that can ﬁt Conway-Maxwell-Poisson
GLMMs, it was not possible to do benchmarking with the most parsimonious model. Therefore, for
benchmarking, we used the second best model (∆ AIC=0.5 ) which substituted a negative binomial
response for the Conway-Maxwell-Poisson response. We measured the time required to ﬁt this model
using multiple packages. We performed three sets of timing benchmarks: (1) on simulated data
with the same structure as the original salamander data, (2) on the original data replicated to create
more observations per random effect level and the same number of random effect levels, (3) on
simulated data with increasing numbers of random effect levels and the same number of observations
per random effect level. Benchmarks were run in parallel using parLapply on a high performance
computing cluster with 12 cores. This performance should match running on a single core. We used
default values for all packages except with glmmADMB which required an additional argument
(extra.args="-ndi 1000000") to allocate additional memory. By default, brms runs four MCMC
chains while MCMCglmm runs one, which greatly affects their estimation time. However, it would be
simple to speed up ﬁtting of brms models by running the chains in parallel. For Bayesian methods, the
important aspect of timing is sampling efﬁciency (minimum effective samples per unit time, Bürkner,
2017), but this is not compatible with the MLE methods, so we limit our presentation of the timings of
the Bayesian methods.

<a id="p006-b019"></a>

<!-- p006-b019 -->
Benchmarking showed that ﬁtting the negative binomial model to simulated data with the same
structure as the original data was, on average, equally fast in glmmTMB and INLA, 14 times slower with
glmmADMB, 29 times slower with lme4, and 190 times slower with brms. mgcv ﬁt the model the fastest,
taking 0.03 times as long as glmmTMB. gamlss took 0.24 times as long as glmmTMB. With increasing
numbers of observations, the estimation times of all packages appeared to follow power law functions
(Figure 1). For simulated data sets with increasing numbers of random effect levels, estimation time
increased as a power-law function for all packages except INLA which had estimation times that
accelerated (Figure 2). The speed of glmmTMB for models with more random effect levels is due to the
sparseness handling by TMB. Benchmarking nuances such as memory usage and how timings scale
with model complexity could be investigated in more detail in future studies.

<a id="p006-b020"></a>

<!-- p006-b020 -->
BEGGING BEHAVIOR OF OWL NESTLINGS

<a id="p006-b021"></a>

<!-- p006-b021 -->
To further compare R packages for ﬁtting zero-inﬂated GLMMs, we analyzed counts of begging
behavior by owl nestlings. The full analyses can be found in Appendix B. This example previously
appeared in Zuur et al. (2009) and Bolker et al. (2013) and was originally published by Roulin and
Bersier (2007). We compared the estimates of ﬁxed effects and the amount of time required for ﬁtting
the same model in INLA, MCMCglmm, glmmADMB, mgcv, and brms (Rue et al., 2009; Hadﬁeld,
2010; Skaug et al., 2012; Wood et al., 2016; Bürkner, 2017). For brms and MCMCglmm, we used the

<a id="p006-b022"></a>

<!-- p006-b022 -->
The R Journal Vol. 9/2, December 2017                                                          ISSN 2073-4859

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                384

<a id="p007-b002"></a>

<!-- p007-b002 -->
1000
                            500

<a id="p007-b003"></a>

<!-- p007-b003 -->
lme4: 0.9
                           100 : 1
estimation time (seconds)  50         glmmADMB

<a id="p007-b004"></a>

<!-- p007-b004 -->
10                               glmmTMB: 1.1

<a id="p007-b005"></a>

<!-- p007-b005 -->
5                                  INLA: 0.8

<a id="p007-b006"></a>

<!-- p007-b006 -->
gamlss: 1.1

<a id="p007-b007"></a>

<!-- p007-b007 -->
1

<a id="p007-b008"></a>

<!-- p007-b008 -->
mgcv: 0.8

<a id="p007-b009"></a>

<!-- p007-b009 -->
644  1288       2576         3864 5152 6440

<a id="p007-b010"></a>

<!-- p007-b010 -->
number of observations

<a id="p007-b011"></a>

<!-- p007-b011 -->
Figure 1: The Salamander data set was replicated by 1, 2, 4, 6, 8, and 10 times to create larger data
sets. The time required to ﬁt the same model using functions glmmadmb,glmmTMB,inla, glmer.nb, and
gam was recorded. That model can be represented as glmmTMB(count ~ spp * mined + (1 |
site), Salamanders, family="nbinom2"). All models had the same number of parameters including

<a id="p007-b012"></a>

<!-- p007-b012 -->
random effect levels. Lines represent linear models ﬁt on the log-log scale. With increasing numbers of
observations (n), estimation times increased as a power-law function (nx) with exponents (x) reported

<a id="p007-b013"></a>

<!-- p007-b013 -->
next to model names.

<a id="p007-b014"></a>

<!-- p007-b014 -->
default number of iterations, burn-in samples, and thinning. In each package, we ﬁt zero-inﬂated
Poisson models with six ﬁxed effects, one random effect; we also accounted for overdispersion,
although sometimes (of necessity) in slightly different ways with different packages (e.g., negative
binomial vs. log-normal-Poisson models). We allowed zero-inﬂation to vary with food treatment and
vary randomly with nest. See Appendix B for details of these methods, including code.

<a id="p007-b015"></a>

<!-- p007-b015 -->
Estimates and conﬁdence (or credible) intervals (CI) from brms, mgcv, MCMCglmm, and INLA were
nearly identical to those of glmmTMB, when running the Bayesian models with ﬂat priors (Figures 8
and 9).

<a id="p007-b016"></a>

<!-- p007-b016 -->
Conclusions

<a id="p007-b017"></a>

<!-- p007-b017 -->
We have introduced an R package that can quickly estimate a variety of models including GLMs,
GLMMs, zero-inﬂated GLMMs, and hurdle models. By providing this ﬂexibility in a single package,
we reduce the need for researchers to learn multiple packages. Another beneﬁt is that models estimated
with a single package can be compared using likelihood-based methods including information criteria.
Using information criteria to select a model for the salamander data, we found that (among the
models we considered) zero-inﬂation did not improve the ﬁt; we expect that this will be a common
result. While glmmTMB allows users to easily ﬁt complicated models, a maximally complex model
might not be necessary and might not converge, as we saw here. Other packages have many of
the features implemented in glmmTMB, but none have the ability to ﬁt Conway-Maxwell-Poisson
GLMMs. Overall, glmmTMB is a very ﬂexible package for modeling count data with zero-inﬂated
GLMMs while still ranking highly in speed comparisons.

<a id="p007-b018"></a>

<!-- p007-b018 -->
Acknowledgements

<a id="p007-b019"></a>

<!-- p007-b019 -->
Thanks to S Price for providing the data on salamanders and for helpful comments on the manuscript.
Thanks to P-C Bürkner, J Hadﬁeld, M Bekker-Nielsen Dunbar, and two anonymous reviewers for
helpful comments on the manuscript. Thanks to A Zuur for providing the data on owl nestlings.

<a id="p007-b020"></a>

<!-- p007-b020 -->
The R Journal Vol. 9/2, December 2017                         ISSN 2073-4859

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                 385

<a id="p008-b002"></a>

<!-- p008-b002 -->
10000
                            5000

<a id="p008-b003"></a>

<!-- p008-b003 -->
estimation time (seconds)  1000                                          TMB: 1.1
                            500                                    glmm : 1.2

<a id="p008-b004"></a>

<!-- p008-b004 -->
50 l 100 me B: 1 4: . 0 3 .9                IN s: 0 L .7 A
                                            ADM                                  gamls

<a id="p008-b005"></a>

<!-- p008-b005 -->
10 glmm

<a id="p008-b006"></a>

<!-- p008-b006 -->
5

<a id="p008-b007"></a>

<!-- p008-b007 -->
1

<a id="p008-b008"></a>

<!-- p008-b008 -->
mgcv: 2.5

<a id="p008-b009"></a>

<!-- p008-b009 -->
23                      92  368  1472                 5888 11776

<a id="p008-b010"></a>

<!-- p008-b010 -->
random effect levels (sites)

<a id="p008-b011"></a>

<!-- p008-b011 -->
Figure 2: Data sets with increasing numbers of levels of the random effect were simulated based on a
negative binomial model ﬁt to the salamander data, glmmTMB(count ~ spp * mined + (1 | site),
Salamanders, family="nbinom2"). The time required to ﬁt the same model using functions glmmadmb,
glmmTMB, inla, glmer.nb, and gam was recorded. Each simulated data set had the same number of

<a id="p008-b012"></a>

<!-- p008-b012 -->
observations per random effect level — the same ratio as in the original data. Lines represent linear

<a id="p008-b013"></a>

<!-- p008-b013 -->
models ﬁt on the log-log scale.With increasing numbers of random effect levels (n), estimation times
increased as a power-law function (nx), except for INLA which accelerates. The exponents (x) are

<a id="p008-b014"></a>

<!-- p008-b014 -->
reported here as labels over the lines.

<a id="p008-b015"></a>

<!-- p008-b015 -->
Thanks to G Simpson for advice on capabilities of the mgcv package. This work was supported by
grants from the Swiss National Science Foundation (#IZ320Z0_161670) and from the AD Model Builder
Foundation to MEB.

<a id="p008-b016"></a>

<!-- p008-b016 -->
Bibliography

<a id="p008-b017"></a>

<!-- p008-b017 -->
G. D. Barriga and F. Louzada. The Zero-Inﬂated Conway-Maxwell-Poisson Distribution: Bayesian
   Inference, Regression Modeling and Inﬂuence Diagnostic. Statistical Methodology, 21:23–34, 2014.
   URL https://doi.org/10.1016/j.stamet.2013.11.003. [p378]

<a id="p008-b018"></a>

<!-- p008-b018 -->
D. Bates, M. Mächler, B. M. Bolker, and S. Walker. Fitting Linear Mixed-Effects Models Using Lme4.
   Journal of Statistical Software, 67(1):1–48, 2015. URL https://doi.org/10.18637/jss.v067.i01.
   [p379]

<a id="p008-b019"></a>

<!-- p008-b019 -->
B. Bolker and R. D. C. Team. bbmle: Tools for General Maximum Likelihood Estimation, 2017. URL
   https://CRAN.R-project.org/package=bbmle. R package version 1.0.20. [p381]

<a id="p008-b020"></a>

<!-- p008-b020 -->
B. M. Bolker. Linear and Generalized Linear Mixed Models. In G. A. Fox, S. Negrete-Yankelevich, and
   V. J. Sosa, editors, Ecological Statistics. Oxford University Press, Oxford, UK, 2015. [p378, 379]

<a id="p008-b021"></a>

<!-- p008-b021 -->
B. M. Bolker, M. E. Brooks, C. J. Clark, S. W. Geange, J. R. Poulsen, M. H. H. Stevens, and J.-S. S. White.
   Generalized Linear Mixed Models: a Practical Guide for Ecology and Evolution. Trends in Ecology &
   Evolution, 24(3):127–135, 2009. URL https://doi.org/10.1016/j.tree.2008.10.008. [p378, 379]

<a id="p008-b022"></a>

<!-- p008-b022 -->
B. M. Bolker, B. Gardner, M. Maunder, C. W. Berg, M. Brooks, L. Comita, E. Crone, S. Cubaynes,
   T. Davies, P. de Valpine, J. Ford, O. Gimenez, M. Kéry, E. J. Kim, C. Lennert-Cody, A. Magnusson,
   S. Martell, J. Nash, A. Nielsen, J. Regetz, H. Skaug, and E. Zipkin. Strategies for Fitting Nonlinear
   Ecological Models in R, AD Model Builder, and BUGS. Methods in Ecology and Evolution, 4(6):
   501–512, 2013. URL https://doi.org/10.1111/2041-210x.12044. [p380, 383, 393, 395]

<a id="p008-b023"></a>

<!-- p008-b023 -->
The R Journal Vol. 9/2, December 2017                                                   ISSN 2073-4859

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                               386

<a id="p009-b002"></a>

<!-- p009-b002 -->
Y. Buckley. Generalized Linear Models. In G. A. Fox, S. Negrete-Yankelevich, and V. J. Sosa, editors,
   Ecological Statistics. Oxford University Press, Oxford, UK, 2015. [p378]

<a id="p009-b003"></a>

<!-- p009-b003 -->
P.-C. Bürkner. brms: An R package for Bayesian multilevel models using Stan. Journal of Statistical
   Software, 80(1):1–28, 2017. URL https://doi.org/10.18637/jss.v080.i01. [p379, 383]

<a id="p009-b004"></a>

<!-- p009-b004 -->
L. Chevin, M. E. Visser, and J. Tufto. Estimating the variation, autocorrelation, and environmental
   sensitivity of phenotypic selection. Evolution, 69(9):2319–2332, 2015. URL https://doi.org/10.
   1111/evo.12741. [p380]

<a id="p009-b005"></a>

<!-- p009-b005 -->
M. J. Denwood, M. J. Stear, L. Matthews, S. W. J. Reid, N. Toft, and G. T. Innocent. The Distribution
   of the Pathogenic Nematode Nematodirus Battus in Lambs is Zero-Inﬂated. Parasitology, 135(10):
   1225–1235, 2008. URL https://doi.org/10.1017/s0031182008004708. [p378]

<a id="p009-b006"></a>

<!-- p009-b006 -->
D. A. Elston, R. Moss, T. Boulinier, C. Arrowsmith, and X. Lambin. Analysis of aggregation, a
   worked example: Numbers of ticks on red grouse chicks. Parasitology, 122(5):563–569, 2001. URL
   https://doi.org/10.1017/s0031182001007740. [p378, 394]

<a id="p009-b007"></a>

<!-- p009-b007 -->
B. Grün and F. Leisch. FlexMix Version 2: Finite Mixtures with Concomitant Variables and Varying
   and Constant Parameters. Journal of Statistical Software, 28(4):1–35, 2008. URL https://doi.org/10.
   18637/jss.v028.i04. [p379]

<a id="p009-b008"></a>

<!-- p009-b008 -->
J. Gurevitch and L. V. Hedges. Statistical Issues in Ecological Meta-Analyses. Ecology, 80(4):1142–1149,
   1999. ISSN 00129658, 19399170. URL https://doi.org/10.2307/177061. [p380]

<a id="p009-b009"></a>

<!-- p009-b009 -->
J. D. Hadﬁeld. MCMC Methods for Multi-Response Generalized Linear Mixed Models: The MCM-
   Cglmm R Package. Journal of Statistical Software, 33(2):1–22, 2010. URL https://doi.org/10.18637/
   jss.v033.i02. [p378, 379, 383, 394]

<a id="p009-b010"></a>

<!-- p009-b010 -->
J. W. Hardin and J. M. Hilbe. Generalized Linear Models and Extensions, 2007. [p380]

<a id="p009-b011"></a>

<!-- p009-b011 -->
X. A. Harrison. Using observation-level random effects to model overdispersion in count data in
   ecology and evolution. PeerJ, 2:e616, 2014. ISSN 2167-8359. URL https://doi.org/10.7717/peerj.
   616. [p378, 379]

<a id="p009-b012"></a>

<!-- p009-b012 -->
X. A. Harrison. A comparison of observation-level random effect and Beta-Binomial models for
   modelling overdispersion in Binomial data in ecology & evolution. PeerJ, 3:e1114, 2015. ISSN
   2167-8359. URL https://doi.org/10.7717/peerj.1114. [p378]

<a id="p009-b013"></a>

<!-- p009-b013 -->
A. Huang. Mean-Parametrized Conway–Maxwell–Poisson Regression Models for Dispersed Counts.
   Statistical Modelling, 17(6):1–22, 2017. URL https://doi.org/10.1177/1471082x17697749. [p380]

<a id="p009-b014"></a>

<!-- p009-b014 -->
K. Kristensen, A. Nielsen, C. W. Berg, H. Skaug, and B. Bell. TMB: Automatic Differentiation and
   Laplace Approximation. Journal of Statistical Software, 70(1):1–21, 2016. URL https://doi.org/10.
   18637/jss.v070.i05. [p379]

<a id="p009-b015"></a>

<!-- p009-b015 -->
V. Lagani, G. Athineou, A. Farcomeni, M. Tsagris, and I. Tsamardinos. Feature selection with the r
   package mxm: Discovering statistically equivalent feature subsets. Journal of Statistical Software,
   Articles, 80(7):1–25, 2017. URL https://doi.org/10.18637/jss.v080.i07. [p379]

<a id="p009-b016"></a>

<!-- p009-b016 -->
D. Lambert. Zero-Inﬂated Poisson Regression, with an Application to Defects in Manufacturing.
   Technometrics, 34(1):1–14, 1992. URL https://doi.org/10.2307/1269547. [p381]

<a id="p009-b017"></a>

<!-- p009-b017 -->
H. J. Lynch, J. T. Thorson, and A. O. Shelton. Dealing with under- and over-dispersed count data
   in life history, spatial, and community ecology. Ecology, 95(11):3173–3180, 2014. URL https:
   //doi.org/10.1890/13-1912.1. [p378]

<a id="p009-b018"></a>

<!-- p009-b018 -->
H. E. Ogden. A sequential reduction method for inference in generalized linear mixed models.
   Electronic Journal of Statistics, 9(1):135–152, 2015. URL https://doi.org/10.1214/15-ejs991. [p379]

<a id="p009-b019"></a>

<!-- p009-b019 -->
R. B. O’Hara and D. J. Kotze. Do Not Log-Transform Count Data. Methods in Ecology and Evolution, 1
   (2):118–122, 2010. URL https://doi.org/10.1111/j.2041-210x.2010.00021.x. [p378]

<a id="p009-b020"></a>

<!-- p009-b020 -->
S. J. Price, B. L. Muncy, S. J. Bonner, A. N. Drayer, and C. D. Barton. Data From: Effects of Mountaintop
   Removal Mining and Valley Filling on the Occupancy and Abundance of Stream Salamanders, 2015.
   URL https://doi.org/10.5061/dryad.5m8f6. [p381, 387]

<a id="p009-b021"></a>

<!-- p009-b021 -->
S. J. Price, B. L. Muncy, S. J. Bonner, A. N. Drayer, and C. D. Barton. Effects of Mountaintop Removal
   Mining and Valley Filling on the Occupancy and Abundance of Stream Salamanders. Journal of
   Applied Ecology, 53(2):459–468, 2016. URL https://doi.org/10.1111/1365-2664.12585. [p378, 381,
   387]

<a id="p009-b022"></a>

<!-- p009-b022 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                387

<a id="p010-b002"></a>

<!-- p010-b002 -->
J. R. Rhodes. Mixture Models for Overdispersed Data. In G. A. Fox, S. Negrete-Yankelevich, and V. J.
   Sosa, editors, Ecological Statistics. Oxford University Press, Oxford, UK, 2015. [p378, 381]

<a id="p010-b003"></a>

<!-- p010-b003 -->
A. Roulin and L.-F. Bersier. Nestling Barn Owls Beg More Intensely in the Presence of Their Mother
   than in the Presence of Their Father. Animal Behaviour, 74(4):1099–1106, 2007. URL https://doi.
   org/10.1016/j.anbehav.2007.01.027. [p378, 383, 393]

<a id="p010-b004"></a>

<!-- p010-b004 -->
H. Rue, S. Martino, and N. Chopin. Approximate Bayesian Inference for Latent Gaussian Models
   by Using Integrated Nested Laplace Approximations. Journal of the royal statistical society: Series
   B (statistical methodology), 71(2):319–392, 2009. URL https://doi.org/10.1111/j.1467-9868.2008.
   00700.x. [p379, 383]

<a id="p010-b005"></a>

<!-- p010-b005 -->
K. Sellers, T. Lotze, and A. Raim. COMPoissonReg: Conway-Maxwell Poisson (COM-Poisson) Regression,
   2017. URL https://CRAN.R-project.org/package=COMPoissonReg. R package version 0.4.1. [p380]

<a id="p010-b006"></a>

<!-- p010-b006 -->
K. F. Sellers and G. Shmueli. A Flexible Regression Model for Count Data. The Annals of Applied
   Statistics, 4(2):943–961, 2010. URL https://doi.org/10.1214/09-aoas306. [p378]

<a id="p010-b007"></a>

<!-- p010-b007 -->
G. Shmueli, T. P. Minka, J. B. Kadane, S. Borle, and P. Boatwright. A Useful Distribution for Fitting
   Discrete Data: Revival of the Conway-Maxwell-Poisson Distribution. Journal of the Royal Statistical
   Society C, 54(1):127–142, 2005. URL https://doi.org/10.1111/j.1467-9876.2005.00474.x. [p378]

<a id="p010-b008"></a>

<!-- p010-b008 -->
H. Skaug, D. Fournier, A. Nielsen, A. Magnusson, and B. M. Bolker. glmmADMB: Generalized Linear
   Mixed Models Using AD Model Builder, 2012. [p379, 383]

<a id="p010-b009"></a>

<!-- p010-b009 -->
M. D. Stasinopoulos, R. A. Rigby, G. Z. Heller, V. Voudouris, and F. De Bastiani. Flexible Regression and
   Smoothing: Using GAMLSS in R. CRC Press, 2017. [p378, 379]

<a id="p010-b010"></a>

<!-- p010-b010 -->
C. Wang, P. R. Torgerson, J. Höglund, and R. Furrer. Zero-inﬂated hierarchical models for faecal egg
   counts to assess anthelmintic efﬁcacy. Veterinary Parasitology, 235:20 – 28, 2017. ISSN 0304-4017.
   URL https://doi.org/10.1016/j.vetpar.2016.12.007. [p378]

<a id="p010-b011"></a>

<!-- p010-b011 -->
D. I. Warton. Many Zeros Does Not Mean Zero Inﬂation: Comparing the Goodness-of-Fit of Parametric
   Models to Multivariate Abundance Data. Environmetrics, 16(3):275–289, 2005. URL https://doi.
   org/10.1002/env.702. [p381]

<a id="p010-b012"></a>

<!-- p010-b012 -->
H. Wickham and W. Chang. devtools: Tools to Make Developing R Packages Easier, 2017. URL https:
   //CRAN.R-project.org/package=devtools. R package version 1.13.4. [p381]

<a id="p010-b013"></a>

<!-- p010-b013 -->
K. Wilson and B. T. Grenfell. Generalized Linear Modelling for Parasitologists. Parasitology Today, 13
   (1):33–38, 1997. [p378]

<a id="p010-b014"></a>

<!-- p010-b014 -->
S. N. Wood, N. Pya, and B. Säfken. Smoothing Parameter and Model Selection for General Smooth
   Models. Journal of the American Statistical Association, 111(516):1548–1563, 2016. URL https://doi.
   org/10.1080/01621459.2016.1180986. [p379, 383]

<a id="p010-b015"></a>

<!-- p010-b015 -->
T. W. Yee. VGAM: Vector Generalized Linear and Additive Models, 2017. URL https://CRAN.R-project.
   org/package=VGAM. R package version 1.0-4. [p379]

<a id="p010-b016"></a>

<!-- p010-b016 -->
A. Zeileis, C. Kleiber, and S. Jackman. Regression Models for Count Data in R. Journal of Statistical
   Software, 27(8):1–25, 2008. URL https://doi.org/10.18637/jss.v027.i08. [p379]

<a id="p010-b017"></a>

<!-- p010-b017 -->
A. F. Zuur, E. N. Ieno, N. J. Walker, A. A. Saveliev, and G. M. Smith. Mixed Effects Models and Extensions
   in Ecology with R. Springer-Verlag, 2009. [p383, 393]

<a id="p010-b018"></a>

<!-- p010-b018 -->
Appendix A: Salamander example comparing GLMMs, zero-inﬂated GLMMs,
and hurdle models using glmmTMB

<a id="p010-b019"></a>

<!-- p010-b019 -->
In this appendix, we reanalyze counts of salamanders in streams. Repeated samples of salamanders
were taken at 23 sites. Some of the sites were affected by mountain top removal coal mining. The data
was originally published in (Price et al., 2016) and was acquired from Dryad (Price et al., 2015). These
analyses are intended to be a simple demonstration of how to use some features of the glmmTMB
package, so we do not attempt to ﬁt all of the models that could be reasonable to try with the covariates
that were collected.

<a id="p010-b020"></a>

<!-- p010-b020 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                            388

<a id="p011-b002"></a>

<!-- p011-b002 -->
GP                                    PR           DM
                                       01234
40                            40                     30
                                                     20
30                            30                     10

<a id="p011-b003"></a>

<!-- p011-b003 -->
20                            20                      0
                                                           0
10                            10

<a id="p011-b004"></a>

<!-- p011-b004 -->
0                             0

<a id="p011-b005"></a>

<!-- p011-b005 -->
0.0 2.5 5.0 7.5 10.0                                      5   10

<a id="p011-b006"></a>

<!-- p011-b006 -->
EC−A                            EC−L               DES−L
                                       10 20 30               5 10
40         2           4      30                     30                     mined
30                            20                     20
20                            10                     10                             yes
10                                                                                  no
                               0                      0
 0                                  0                      0          15
        0

<a id="p011-b007"></a>

<!-- p011-b007 -->
DF
30

<a id="p011-b008"></a>

<!-- p011-b008 -->
20

<a id="p011-b009"></a>

<!-- p011-b009 -->
10

<a id="p011-b010"></a>

<!-- p011-b010 -->
0
    0.0 2.5 5.0 7.5

<a id="p011-b011"></a>

<!-- p011-b011 -->
Figure 3: Observed numbers of salamanders. Histograms show count data split into separate panels
for each salamander species or life stage. Each panel contains two overlaid histograms in which color
represents whether the site was affected by mining.

<a id="p011-b012"></a>

<!-- p011-b012 -->
Poisson models

<a id="p011-b013"></a>

<!-- p011-b013 -->
The syntax for ﬁtting GLMMs with glmmTMB is quite similar to using glmer. In the ﬁrst model, the
formula, count ~ spp + (1 | site), says that counts depend on species and vary randomly by
site. We also pass it the data frame, Salamanders, and specify a Poisson distribution using the family
argument. glmmTMB assumes that we want a log link with the Poisson distribution because that’s
the standard.

<a id="p011-b014"></a>

<!-- p011-b014 -->
pm0 = glmmTMB(count~spp + (1|site), Salamanders, family=poisson)
pm1 = glmmTMB(count~spp + mined + (1|site), Salamanders, family=poisson)
pm2 = glmmTMB(count~spp * mined + (1|site), Salamanders, family=poisson)

<a id="p011-b015"></a>

<!-- p011-b015 -->
Conway-Maxwell-Poisson models

<a id="p011-b016"></a>

<!-- p011-b016 -->
To ﬁt Conway-Maxwell-Poisson models, we use family=compois instead of poisson.

<a id="p011-b017"></a>

<!-- p011-b017 -->
cmpm0 = glmmTMB(count~spp + (1|site), Salamanders, family=compois)
cmpm1 = glmmTMB(count~spp + mined + (1|site), Salamanders, family=compois)
cmpm2 = glmmTMB(count~spp * mined + (1|site), Salamanders, family=compois)

<a id="p011-b018"></a>

<!-- p011-b018 -->
Negative binomial models

<a id="p011-b019"></a>

<!-- p011-b019 -->
nbm0 = glmmTMB(count~spp + (1|site), Salamanders, family=nbinom2)
nbm1 = glmmTMB(count~spp + mined + (1|site), Salamanders, family=nbinom2)
nbm2 = glmmTMB(count~spp * mined + (1|site), Salamanders, family=nbinom2)

<a id="p011-b020"></a>

<!-- p011-b020 -->
Unlike the Poisson, the negative binomial distribution has a dispersion parameter. If we expected
the counts to become more dispersed (relative to the mean) as the year progresses, then we could
use the dispersion formula to model how the dispersion changes with the day of the year (DOY) using
disp= ~ DOY.

<a id="p011-b021"></a>

<!-- p011-b021 -->
nbdm0 = glmmTMB(count~spp + (1|site), disp=~DOY, Salamanders, family=nbinom2)
nbdm1 = glmmTMB(count~spp + mined + (1|site), disp=~DOY, Salamanders, family=nbinom2)
nbdm2 = glmmTMB(count~spp * mined + (1|site), disp=~DOY, Salamanders, family=nbinom2)

<a id="p011-b022"></a>

<!-- p011-b022 -->
The R Journal Vol. 9/2, December 2017                                 ISSN 2073-4859

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                             389

<a id="p012-b002"></a>

<!-- p012-b002 -->
Zero-inﬂated models

<a id="p012-b003"></a>

<!-- p012-b003 -->
To ﬁt zero-inﬂated models, we use the ziformula argument, or glmmTMB will also recognize zi. This
is a formula that describes how the probability of an extra zero (i.e., structural zero) will vary with
predictors. In this example, we might assume that absences will at least vary by species (spp), so we
write zi= ~ spp. This formula only has a right side because the left side is always the probability
of having a structural zero in the response that was speciﬁed in the ﬁrst formula. The zero-inﬂation
probability is always modeled with a logit link to keep it between 0 and 1.

<a id="p012-b004"></a>

<!-- p012-b004 -->
Zero-inﬂation can be used with any of the distributions in glmmTMB, so we compare the same
conditional and zero-inﬂation models with Poisson, Conway-Maxwell-Poisson, and negative binomial
distributions.

<a id="p012-b005"></a>

<!-- p012-b005 -->
Warning messages tell us that zicmpm3, zinbm0, and zinbm1 do not converge. The convergence
warning refers to vignette("troubleshooting"); this vignette will expand as advice for troubleshoot-
ing convergence issues develops. It seems that zicmpm3 is overparameterized, but the problem with
zinbm0 and zinbm1 is that they only have mined in the conditional model and not the zero-inﬂation
model, so that they do not agree well with the data. Plotting the data and thinking carefully about the
models should help to avoid convergence issues.

<a id="p012-b006"></a>

<!-- p012-b006 -->
zipm0 = glmmTMB(count~spp +(1|site), zi=~spp, Salamanders, family=poisson)
zipm1 = glmmTMB(count~spp + mined +(1|site), zi=~spp, Salamanders, family=poisson)
zipm2 = glmmTMB(count~spp + mined +(1|site), zi=~spp + mined, Salamanders, family=poisson)
zipm3 = glmmTMB(count~spp * mined +(1|site), zi=~spp * mined, Salamanders, family=poisson)

<a id="p012-b007"></a>

<!-- p012-b007 -->
zicmpm0 = glmmTMB(count~spp +(1|site), zi=~spp, Salamanders, family=compois)
zicmpm1 = glmmTMB(count~spp + mined +(1|site), zi=~spp, Salamanders, family=compois)
zicmpm2 = glmmTMB(count~spp + mined +(1|site), zi=~spp + mined, Salamanders, family=compois)
zicmpm3 = glmmTMB(count~spp * mined +(1|site), zi=~spp * mined, Salamanders, family=compois)

<a id="p012-b008"></a>

<!-- p012-b008 -->
#> Warning in fitTMB(TMBStruc): Model convergence problem; non-positive-
#> definite Hessian matrix. See vignette( troubleshooting )

<a id="p012-b009"></a>

<!-- p012-b009 -->
zinbm0 = glmmTMB(count~spp +(1|site), zi=~spp, Salamanders, family=nbinom2)

<a id="p012-b010"></a>

<!-- p012-b010 -->
#> Warning in fitTMB(TMBStruc): Model convergence problem; non-positive-
#> definite Hessian matrix. See vignette( troubleshooting )

<a id="p012-b011"></a>

<!-- p012-b011 -->
zinbm1 = glmmTMB(count~spp + mined +(1|site), zi=~spp, Salamanders, family=nbinom2)

<a id="p012-b012"></a>

<!-- p012-b012 -->
#> Warning in fitTMB(TMBStruc): Model convergence problem; non-positive-
#> definite Hessian matrix. See vignette( troubleshooting )

<a id="p012-b013"></a>

<!-- p012-b013 -->
zinbm2 = glmmTMB(count~spp + mined +(1|site), zi=~spp + mined, Salamanders, family=nbinom2)
zinbm3 = glmmTMB(count~spp * mined +(1|site), zi=~spp * mined, Salamanders, family=nbinom2)

<a id="p012-b014"></a>

<!-- p012-b014 -->
#> Warning in fitTMB(TMBStruc): Model convergence problem; singular
#> convergence (7). See vignette( troubleshooting )

<a id="p012-b015"></a>

<!-- p012-b015 -->
Hurdle models

<a id="p012-b016"></a>

<!-- p012-b016 -->
We can also ﬁt hurdle models in a single model by using a truncated distribution for the conditional
model and adding zero-inﬂation.

<a id="p012-b017"></a>

<!-- p012-b017 -->
hpm0 = glmmTMB(count~spp + (1|site), zi=~spp, Salamanders, family=truncated_poisson)
hpm1 = glmmTMB(count~spp + mined + (1|site), zi=~spp + mined, Salamanders,

<a id="p012-b018"></a>

<!-- p012-b018 -->
family=truncated_poisson)
hpm2 = glmmTMB(count~spp * mined + (1|site), zi=~spp + mined, Salamanders,

<a id="p012-b019"></a>

<!-- p012-b019 -->
family=truncated_poisson)
hnbm0 = glmmTMB(count~spp + (1|site), zi=~spp, Salamanders, family=truncated_nbinom2)
hnbm1 = glmmTMB(count~spp + mined + (1|site), zi=~spp + mined, Salamanders,

<a id="p012-b020"></a>

<!-- p012-b020 -->
family=truncated_nbinom2)
hnbm2 = glmmTMB(count~spp * mined + (1|site), zi=~spp + mined, Salamanders,

<a id="p012-b021"></a>

<!-- p012-b021 -->
family=truncated_nbinom2)

<a id="p012-b022"></a>

<!-- p012-b022 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                              390

<a id="p013-b002"></a>

<!-- p013-b002 -->
Model comparison using AIC

<a id="p013-b003"></a>

<!-- p013-b003 -->
We can use AICtab to compare all the GLMMs, including zero-inﬂated and hurdle models. Here,
to save space, we only output the AICtable for the top four and bottom four models. The most
parsimonious model has a Conway-Maxwell-Poisson distribution with effects of species, mining, and
their interaction.

<a id="p013-b004"></a>

<!-- p013-b004 -->
AICtab(pm0, pm1, pm2,
          cmpm0, cmpm1, cmpm2,
          nbm0, nbm1, nbm2,
          nbdm0, nbdm1, nbdm2,
          zipm0, zipm1, zipm2, zipm3,
          zicmpm0, zicmpm1, zicmpm2, zicmpm3,
          zinbm0, zinbm1, zinbm2, zinbm3,
          hpm0, hpm1, hpm2,
          hnbm0, hnbm1, hnbm2)

<a id="p013-b005"></a>

<!-- p013-b005 -->
The top of the table

<a id="p013-b006"></a>

<!-- p013-b006 -->
model  df dAIC

<a id="p013-b007"></a>

<!-- p013-b007 -->
cmpm2 16 0.00

<a id="p013-b008"></a>

<!-- p013-b008 -->
nbm2   16 0.48

<a id="p013-b009"></a>

<!-- p013-b009 -->
nbdm2 17 1.99

<a id="p013-b010"></a>

<!-- p013-b010 -->
zicmpm2 18 2.09

<a id="p013-b011"></a>

<!-- p013-b011 -->
zinbm3 30 6.80

<a id="p013-b012"></a>

<!-- p013-b012 -->
and the bottom

<a id="p013-b013"></a>

<!-- p013-b013 -->
model  df dAIC

<a id="p013-b014"></a>

<!-- p013-b014 -->
hpm0   15 314

<a id="p013-b015"></a>

<!-- p013-b015 -->
pm0    8 330

<a id="p013-b016"></a>

<!-- p013-b016 -->
zicmpm3 30 NA

<a id="p013-b017"></a>

<!-- p013-b017 -->
zinbm0 16 NA

<a id="p013-b018"></a>

<!-- p013-b018 -->
zinbm1 17 NA

<a id="p013-b019"></a>

<!-- p013-b019 -->
The log-likelihood of the unconverged models is reported as NA so that these models appear at the end
of the AIC table. The negative log-likelihood could be extracted with zinbm1$fit$objective if it was

<a id="p013-b020"></a>

<!-- p013-b020 -->
needed.

<a id="p013-b021"></a>

<!-- p013-b021 -->
Plotting model results

<a id="p013-b022"></a>

<!-- p013-b022 -->
There are many decisions to make about marginalizing over or conditioning on the random ef-
fects. See discussion at https://cran.r-project.org/web/packages/merTools/vignettes/Using_
predictInterval.html.

<a id="p013-b023"></a>

<!-- p013-b023 -->
For demonstration purposes, we plot results from the top zero-inﬂated model zinbm3.

<a id="p013-b024"></a>

<!-- p013-b024 -->
Quick and dirty plot

<a id="p013-b025"></a>

<!-- p013-b025 -->
It’s easiest to see the pattern by using the predict function. To avoid marginalizing over or condition-
ing on random effects, we can reﬁt the best model without the random effect of site; however, this is
not ideal because it ignores the correlation within sites. We present a more rigorous version next.

<a id="p013-b026"></a>

<!-- p013-b026 -->
The predict function has a parameter zitype that speciﬁes whether you want predictions from
the conditional model, the zero-inﬂation model, or the expected response that combines both parts of
the model.

<a id="p013-b027"></a>

<!-- p013-b027 -->
zinbm3FE = glmmTMB(count~spp * mined, zi=~spp * mined, Salamanders,  family=nbinom2)
newdata0 = newdata = unique(Salamanders[,c("mined","spp")])
temp = predict(zinbm3FE, newdata, se.fit=TRUE, zitype="response")
newdata$predFE = temp$fit
newdata$predFE.min = temp$fit-1.96*temp$se.fit
newdata$predFE.max = temp$fit+1.96*temp$se.fit

<a id="p013-b028"></a>

<!-- p013-b028 -->
real=ddply(Salamanders, ~site+spp+mined, summarize, m=mean(count))

<a id="p013-b029"></a>

<!-- p013-b029 -->
ggplot(newdata, aes(spp, predFE, colour=mined))+geom_point()+

<a id="p013-b030"></a>

<!-- p013-b030 -->
The R Journal Vol. 9/2, December 2017                                ISSN 2073-4859

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                                                                     391

<a id="p014-b002"></a>

<!-- p014-b002 -->
geom_errorbar(aes(ymin=predFE.min, ymax=predFE.max))+
geom_point(data=real, aes(x=spp, y=m) )+
ylab("Average abundance \n including presences and absences")+
xlab("Species")

<a id="p014-b003"></a>

<!-- p014-b003 -->
15

<a id="p014-b004"></a>

<!-- p014-b004 -->
Average abundance                    10
   including presences and absences
                                                                                                                                 mined

<a id="p014-b005"></a>

<!-- p014-b005 -->
yes
                                                                                                                                                            no
                                      5

<a id="p014-b006"></a>

<!-- p014-b006 -->
0

<a id="p014-b007"></a>

<!-- p014-b007 -->
GP  PR  DM  EC−A EC−L DES−L  DF

<a id="p014-b008"></a>

<!-- p014-b008 -->
Species

<a id="p014-b009"></a>

<!-- p014-b009 -->
Figure 4: Estimated abundance ignoring correlation. Points represent site-speciﬁc average counts.
Error bars represent the 95% Wald-type conﬁdence intervals for the predicted average count.

<a id="p014-b010"></a>

<!-- p014-b010 -->
Alternative prediction method

<a id="p014-b011"></a>

<!-- p014-b011 -->
We can predict at the population mode, by setting the random effects to zero.

<a id="p014-b012"></a>

<!-- p014-b012 -->
X.cond = model.matrix(lme4::nobars(formula(zinbm3)[-2]), newdata0)
beta.cond = fixef(zinbm3)$cond
pred.cond = X.cond %*% beta.cond

<a id="p014-b013"></a>

<!-- p014-b013 -->
ziformula = zinbm3$modelInfo$allForm$ziformula #$
X.zi = model.matrix(lme4::nobars(ziformula), newdata0)
beta.zi = fixef(zinbm3)$zi
pred.zi = X.zi %*% beta.zi

<a id="p014-b014"></a>

<!-- p014-b014 -->
These are estimates of the linear predictors (i.e., predictions on the link scale: logit(prob) and log(cond)),
not the predictions themselves. The easiest thing to do for the point estimates of the unconditional
count (ucount) is to transform to the response scale and multiply:

<a id="p014-b015"></a>

<!-- p014-b015 -->
pred.ucount = exp(pred.cond)*(1-plogis(pred.zi))

<a id="p014-b016"></a>

<!-- p014-b016 -->
For the standard errors/conﬁdence intervals, we could use posterior predictive simulations (i.e., draw
multivariate normal samples from the parameter for the ﬁxed effects). This conditions on/ignores
uncertainty in the random-effect parameters.

<a id="p014-b017"></a>

<!-- p014-b017 -->
library(MASS)
set.seed(101)
pred.condpar.psim = mvrnorm(1000,mu=beta.cond,Sigma=vcov(zinbm3)$cond)
pred.cond.psim = X.cond %*% t(pred.condpar.psim)
pred.zipar.psim = mvrnorm(1000,mu=beta.zi,Sigma=vcov(zinbm3)$zi)
pred.zi.psim = X.zi %*% t(pred.zipar.psim)
pred.ucount.psim = exp(pred.cond.psim)*(1-plogis(pred.zi.psim))

<a id="p014-b018"></a>

<!-- p014-b018 -->
The R Journal Vol. 9/2, December 2017                                    ISSN 2073-4859

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                                                                     392

<a id="p015-b002"></a>

<!-- p015-b002 -->
ci.ucount = t(apply(pred.ucount.psim,1,quantile,c(0.025,0.975)))
ci.ucount = data.frame(ci.ucount)
names(ci.ucount) = c("ucount.low","ucount.high")
pred.ucount = data.frame(newdata0, pred.ucount, ci.ucount)

<a id="p015-b003"></a>

<!-- p015-b003 -->
These predicted counts should be close to the median counts, so we plot them together to compare.

<a id="p015-b004"></a>

<!-- p015-b004 -->
real.count = ddply(Salamanders, ~spp+mined, summarize, m=median(count), mu=mean(count))
ggplot(pred.ucount, aes(x=spp, y=pred.ucount, colour=mined))+geom_point(shape=1, size=2)+

<a id="p015-b005"></a>

<!-- p015-b005 -->
geom_errorbar(aes(ymin=ucount.low, ymax=ucount.high))+
   geom_point(data=real.count, aes(x=spp, y=m, colour=mined), shape=0, size=2)+
   geom_point(data=real.count, aes(x=spp, y=mu, colour=mined), shape=5, size=2)+
   ylab("Abundance \n including presences and absences")+
   xlab("Species")

<a id="p015-b006"></a>

<!-- p015-b006 -->
Abundance                            4
   including presences and absences
                                                                                                                                 mined

<a id="p015-b007"></a>

<!-- p015-b007 -->
yes
                                                                                                                                                            no
                                     2

<a id="p015-b008"></a>

<!-- p015-b008 -->
0

<a id="p015-b009"></a>

<!-- p015-b009 -->
GP  PR  DM  EC−A EC−L DES−L   DF

<a id="p015-b010"></a>

<!-- p015-b010 -->
Species

<a id="p015-b011"></a>

<!-- p015-b011 -->
Figure 5: Estimated abundance at mode. Circles represent predicted unconditional counts at the mode
(i.e., site effect = 0) and error bars represent the 95% conﬁdence intervals for that mode. Squares
represent the observed median and diamonds represent observed means calculated across samples
and sites. In this highly skewed data, the mode is closer to the mean than the median.

<a id="p015-b012"></a>

<!-- p015-b012 -->
Simulating from a ﬁtted model

<a id="p015-b013"></a>

<!-- p015-b013 -->
We could also examine the distribution of simulated values from the best ﬁtted model. For this we use
the function simulate.glmmTMB. This function works for zero-inﬂated and hurdle models as well as
less complex models.

<a id="p015-b014"></a>

<!-- p015-b014 -->
sims=simulate(nbm2, seed = 1, nsim = 1000)

<a id="p015-b015"></a>

<!-- p015-b015 -->
This function returns a list of vectors. The list has one element for each simulation (nsim) and the
vectors are the same shape as our response variable.

<a id="p015-b016"></a>

<!-- p015-b016 -->
simdatlist=lapply(sims, function(count){                     spp )])
   cbind(count, Salamanders[,c( site , mined ,

<a id="p015-b017"></a>

<!-- p015-b017 -->
})
simdatsums=lapply(simdatlist, function(x){

<a id="p015-b018"></a>

<!-- p015-b018 -->
ddply(x, ~spp+mined, summarize,
            absence=mean(count==0),
            mu=mean(count))

<a id="p015-b019"></a>

<!-- p015-b019 -->
The R Journal Vol. 9/2, December 2017                                     ISSN 2073-4859

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                 393

<a id="p016-b002"></a>

<!-- p016-b002 -->
})
ssd=do.call(rbind, simdatsums)

<a id="p016-b003"></a>

<!-- p016-b003 -->
Then we can plot them with the observations summarized in the same way.

<a id="p016-b004"></a>

<!-- p016-b004 -->
real = ddply(Salamanders, ~spp+mined, summarize,
                   absence=mean(count==0),
                   mu=mean(count))

<a id="p016-b005"></a>

<!-- p016-b005 -->
ggplot(ssd, aes(x=absence, color=mined))+
   geom_density(adjust=4)+
   facet_wrap(~spp)+
   geom_point(data=real, aes(x=absence, y=1, color=mined), size=2)+
   xlab("Probability that salamanders are not observed")+ylab(NULL)

<a id="p016-b006"></a>

<!-- p016-b006 -->
GP                                 PR  DM

<a id="p016-b007"></a>

<!-- p016-b007 -->
12

<a id="p016-b008"></a>

<!-- p016-b008 -->
8

<a id="p016-b009"></a>

<!-- p016-b009 -->
4

<a id="p016-b010"></a>

<!-- p016-b010 -->
0

<a id="p016-b011"></a>

<!-- p016-b011 -->
EC−A       EC−L         DES−L
12
                                                                                        mined
8
                                                                                              yes
4                                                                                             no

<a id="p016-b012"></a>

<!-- p016-b012 -->
0
                     DF 0.00 0.25 0.50 0.75 1.000.00 0.25 0.50 0.75 1.00

<a id="p016-b013"></a>

<!-- p016-b013 -->
12

<a id="p016-b014"></a>

<!-- p016-b014 -->
8

<a id="p016-b015"></a>

<!-- p016-b015 -->
4

<a id="p016-b016"></a>

<!-- p016-b016 -->
0
0.00 0.25 0.50 0.75 1.00

<a id="p016-b017"></a>

<!-- p016-b017 -->
Probability that salamanders are not observed

<a id="p016-b018"></a>

<!-- p016-b018 -->
Figure 6: Simulated zero counts. Each panel represents a different species or life stage of a species.
Densities are values from 1000 data sets simulated from our best ﬁt model. Points represent the
observed data.

<a id="p016-b019"></a>

<!-- p016-b019 -->
We can see that this model does a good job of capturing the observed zero counts.

<a id="p016-b020"></a>

<!-- p016-b020 -->
ggplot(ssd, aes(x=mu, color=mined))+
   geom_density(adjust=4)+
   facet_wrap(~spp)+
   geom_point(data=real, aes(x=mu, y=.5, color=mined), size=2)+
   xlab("Abundance including presences and absences")+ylab(NULL)

<a id="p016-b021"></a>

<!-- p016-b021 -->
Appendix B: Compare zero-inﬂated mixed models across R packages

<a id="p016-b022"></a>

<!-- p016-b022 -->
In this appendix, we analyze counts of begging behavior by owl nestlings. This example previously
appeared in similar forms (Zuur et al., 2009) and (Bolker et al., 2013); the data were originally published
by (Roulin and Bersier, 2007). The response variable is the number of calls from chicks (NCalls) in a
nest. Two changes from the example published in (Bolker et al., 2013) are that (1) we use an observation-
level random effect to account for overdispersion; (2) instead of assuming that the number of calls
is strictly proportional to brood size (i.e., using an offset of log(brood size)), we ﬁt the model with
log(brood size) as a predictor, equivalent to assuming that calls ∝ (brood size)γ, with γ not necessarily
equal to 1.

<a id="p016-b023"></a>

<!-- p016-b023 -->
The R Journal Vol. 9/2, December 2017                                    ISSN 2073-4859

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                            394

<a id="p017-b002"></a>

<!-- p017-b002 -->
GP                                  PR  DM

<a id="p017-b003"></a>

<!-- p017-b003 -->
9                             EC−L         DES−L
6
3
0

<a id="p017-b004"></a>

<!-- p017-b004 -->
EC−A

<a id="p017-b005"></a>

<!-- p017-b005 -->
9                                                               mined

<a id="p017-b006"></a>

<!-- p017-b006 -->
6                                                               yes

<a id="p017-b007"></a>

<!-- p017-b007 -->
3                                                               no

<a id="p017-b008"></a>

<!-- p017-b008 -->
0
                   DF 0.0 2.5 5.0 7.5 10.00.0 2.5 5.0 7.5 10.0

<a id="p017-b009"></a>

<!-- p017-b009 -->
9

<a id="p017-b010"></a>

<!-- p017-b010 -->
6

<a id="p017-b011"></a>

<!-- p017-b011 -->
3

<a id="p017-b012"></a>

<!-- p017-b012 -->
0
  0.0 2.5 5.0 7.5 10.0

<a id="p017-b013"></a>

<!-- p017-b013 -->
Abundance including presences and absences

<a id="p017-b014"></a>

<!-- p017-b014 -->
Figure 7: Simulated unconditional abundances. Each panel represents a different species or life stage
of a species. Densities are values from 1000 data sets simulated from our best ﬁt model. Points
represent the observed data.

<a id="p017-b015"></a>

<!-- p017-b015 -->
Since nests were repeatedly measured, Nest is included as a random effect; observation-level
random effects are incorporated to allow for overdispersion (Elston et al., 2001; Hadﬁeld, 2010).
Covariates of interest include the sex of the parent visiting the nest (SexParent), whether the chicks
were satiated or not (FoodTreatment), and the timing of the parent’s arrival (ArrivalTime).

<a id="p017-b016"></a>

<!-- p017-b016 -->
Preliminaries

<a id="p017-b017"></a>

<!-- p017-b017 -->
Load packages

<a id="p017-b018"></a>

<!-- p017-b018 -->
library(glmmTMB)
library(glmmADMB)
library(MCMCglmm)
library(brms)
library(INLA)
library(mgcv)
library(broom) #for tidy devtools::install_github("bbolker/broom")
library(plyr)
library(dplyr) #tidyverse
library(ggplot2); theme_set(theme_bw())
library(ggstance)#for position_dodgev

<a id="p017-b019"></a>

<!-- p017-b019 -->
Data organization and helper functions (hidden)

<a id="p017-b020"></a>

<!-- p017-b020 -->
data(Owls,package="glmmTMB")
Owls = plyr::rename(Owls, c(SiblingNegotiation="NCalls"))
Owls = transform(Owls,

<a id="p017-b021"></a>

<!-- p017-b021 -->
ArrivalTime=scale(ArrivalTime, center=TRUE, scale=FALSE),
                         obs=factor(seq(nrow(Owls))))

<a id="p017-b022"></a>

<!-- p017-b022 -->
The R Journal Vol. 9/2, December 2017                        ISSN 2073-4859

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                             395

<a id="p018-b002"></a>

<!-- p018-b002 -->
Constant zero-inﬂation

<a id="p018-b003"></a>

<!-- p018-b003 -->
Here we ﬁt the model with zero-inﬂation assumed to be constant across the data set, i.e., zero-inﬂation
is independent of the predictor variables.

<a id="p018-b004"></a>

<!-- p018-b004 -->
glmmTMB

<a id="p018-b005"></a>

<!-- p018-b005 -->
fixef1 = NCalls~(FoodTreatment + ArrivalTime) * SexParent + logBroodSize
form1 = update(fixef1, . ~ . + (1|Nest)+(1|obs))
time.tmb = tfun(m1.tmb <<- glmmTMB(form1,

<a id="p018-b006"></a>

<!-- p018-b006 -->
ziformula=~1, data = Owls,
                                                   family=poisson))

<a id="p018-b007"></a>

<!-- p018-b007 -->
glmmADMB

<a id="p018-b008"></a>

<!-- p018-b008 -->
With the additions to the model (logBroodSize as a covariate and observation-level random effects),
we were unsuccessful in ﬁtting the model with glmmADMB. Some variants (e.g., with observation-
level random effects, but with logBroodSize as an offset) were possible by modifying control settings
(i.e. admb.opts=admbControl(shess=FALSE,noinit=FALSE)), but even when successful these ﬁts were
very slow (>10 minutes).

<a id="p018-b009"></a>

<!-- p018-b009 -->
MCMCglmm

<a id="p018-b010"></a>

<!-- p018-b010 -->
Code for this example was modiﬁed from Bolker et al. (2013); a more complete description appears in
the supplementary material for that paper.

<a id="p018-b011"></a>

<!-- p018-b011 -->
fixef2 = NCalls~trait-1+ # intercept terms for both count and binary terms
      # other fixed-effect terms only apply to count term
      at.level(trait,1):logBroodSize+
      at.level(trait,1):((FoodTreatment+ArrivalTime)*SexParent)

<a id="p018-b012"></a>

<!-- p018-b012 -->
nfix = 8
# residual variances independent for count and binary terms;
# fixed to 1 for binary term
# random-effects variances independent for count and binary terms;
# fixed very small (1e-6) for binary term
prior_overdisp = list(R=list(V=diag(c(1,1)),nu=0.002,fix=2),

<a id="p018-b013"></a>

<!-- p018-b013 -->
G=list(list(V=diag(c(1,1e-6)),nu=0.002,fix=2)))
prior_overdisp_broodoff = c(prior_overdisp,

<a id="p018-b014"></a>

<!-- p018-b014 -->
list(B=list(mu=rep(0,nfix),
                                                            V=diag(rep(1e4,nfix)))))

<a id="p018-b015"></a>

<!-- p018-b015 -->
set.seed(101)
time.MCMCglmm = tfun(m1.MCMCglmm <<- MCMCglmm(fixef2,

<a id="p018-b016"></a>

<!-- p018-b016 -->
rcov=~idh(trait):units,
                                                     random=~idh(trait):Nest,
                                                     prior=prior_overdisp_broodoff,
                                                     data=Owls,
                                                     nitt=103000,
                                                     thin=100,
                                                     family="zipoisson",
                                                     verbose=FALSE))

<a id="p018-b017"></a>

<!-- p018-b017 -->
We adjusted the number of samples until the effective sample size of the most poorly sampled
parameter (the zero-inﬂation parameter, in this case) was greater than 500; with 100,000 samples
after a burn-in of 3,000, we achieved a minimum effective sample size of 568 (for the zero-inﬂation
parameter).

<a id="p018-b018"></a>

<!-- p018-b018 -->
brms

<a id="p018-b019"></a>

<!-- p018-b019 -->
time.brms = tfun(m1.brms <<- brm(form1, data = Owls,
                                                  iter=1000,
                                                  family="zero_inflated_poisson"))

<a id="p018-b020"></a>

<!-- p018-b020 -->
#> Compiling the C++ model

<a id="p018-b021"></a>

<!-- p018-b021 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                             396

<a id="p019-b002"></a>

<!-- p019-b002 -->
#> Start sampling

<a id="p019-b003"></a>

<!-- p019-b003 -->
One of the known advantages of Hamiltonian Monte Carlo, as implemented in Stan (on which
brms is built), is that it achieves high effective sample size per MCMC step; we were able to cut down
the number of samples considerably from the default of 2000 and still achieve a minimum effective
sample size of approximately 500 (the minimum effective sample size achieved was 460).

<a id="p019-b004"></a>

<!-- p019-b004 -->
We resample to estimate the time required for sampling only (i.e., not including model compilation

<a id="p019-b005"></a>

<!-- p019-b005 -->
time.brms2 = tfun(m1.brms2 <<- update(m1.brms))

<a id="p019-b006"></a>

<!-- p019-b006 -->
#> Start sampling

<a id="p019-b007"></a>

<!-- p019-b007 -->
INLA

<a id="p019-b008"></a>

<!-- p019-b008 -->
form2 = update(fixef1, . ~ . + f(Nest, model="iid") + f(obs, model="iid"))
time.inla = tfun(m1.inla <<-

<a id="p019-b009"></a>

<!-- p019-b009 -->
inla(form2,
                  family= "zeroinflatedpoisson1",
                  data=Owls))

<a id="p019-b010"></a>

<!-- p019-b010 -->
mgcv

<a id="p019-b011"></a>

<!-- p019-b011 -->
To the best of our knowledge, mgcv::gam is currently unable to ﬁt models with the combination
of zero-inﬂation and overdispersion (the ziplss() famiy that handles zero-inﬂation handles only
a ZIP case rather than zero-inﬂated negative binomial or other extensions, and observation-level
random effects cannot be ﬁt with gam’s random-effect approach). To address this issue, we ﬁtted a
GAM with zero-inﬂated Poisson responses and used a quasi-likelihood approach: i.e., estimating
overdispersion as [sum of squared Pearson residuals/residual degrees of freedom] and inﬂating the
parameter standard errors by the square root of the overdispersion.

<a id="p019-b012"></a>

<!-- p019-b012 -->
form3 = update(fixef1, . ~ . + s(Nest, bs="re"))
time.mgcv = tfun(m1.gam <<- gam(list(form3, ~ 1),

<a id="p019-b013"></a>

<!-- p019-b013 -->
data = Owls,
                                                family = ziplss(), method = "REML"))

<a id="p019-b014"></a>

<!-- p019-b014 -->
Comparing the results

<a id="p019-b015"></a>

<!-- p019-b015 -->
Timings:

<a id="p019-b016"></a>

<!-- p019-b016 -->
time (sec)

<a id="p019-b017"></a>

<!-- p019-b017 -->
mgcv                             0.2
glmmTMB                          2.5
INLA                             4.2
MCMCglmm                       53.0
brms (no compilation)          55.2
brms (with compilation)       115.6

<a id="p019-b018"></a>

<!-- p019-b018 -->
The deterministic methods (gam, glmmTMB and inla) were all fast; gam was fastest, because we ﬁtted
a simpler model (see above). The stochastic methods (MCMCglmm and brm) were about an order of
magnitude slower.

<a id="p019-b019"></a>

<!-- p019-b019 -->
Because we ran brms with ﬂat priors, the estimates are very close to the ML estimates of glmmTMB.
The most different results are from gam, because we used a quasi-likelihood model with a slightly
different implicit variance scaling.

<a id="p019-b020"></a>

<!-- p019-b020 -->
Complex zero-inﬂation

<a id="p019-b021"></a>

<!-- p019-b021 -->
Here we ﬁt the model with zero-inﬂation depending on some of the predictor variables. We can
no longer use glmmADMB or INLA (INLA allows the zero-inﬂation probabilities to depend on
covariates in hurdle models — “type 0” in the INLA documentation — but not for zero-inﬂated
models).

<a id="p019-b022"></a>

<!-- p019-b022 -->
The R Journal Vol. 9/2, December 2017     ISSN 2073-4859

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                         397

<a id="p020-b002"></a>

<!-- p020-b002 -->
SexParentMale

<a id="p020-b003"></a>

<!-- p020-b003 -->
logBroodSize                                              model
FTSatiated:SexParentMale
                                                                                  gam
                     FTSatiated                                                   INLA
ArrivalTime:SexParentMale                                                         brms
                                                                                  MCMCglmm
                                                                                  glmmTMB

<a id="p020-b004"></a>

<!-- p020-b004 -->
ArrivalTime

<a id="p020-b005"></a>

<!-- p020-b005 -->
−1.0  −0.5  0.0                  0.5  1.0

<a id="p020-b006"></a>

<!-- p020-b006 -->
Regression estimate

<a id="p020-b007"></a>

<!-- p020-b007 -->
Figure 8: Estimated ﬁxed-effect coefﬁcients: Estimates are from similar zero-inﬂated Poisson models
ﬁt using functions glmmTMB, MCMCglmm, brm, inla, and gam.

<a id="p020-b008"></a>

<!-- p020-b008 -->
glmmTMB

<a id="p020-b009"></a>

<!-- p020-b009 -->
form0 = update(fixef1, . ~ . + (1|Nest))
ziform = ~FoodTreatment+(1|Nest)
time.tmb_czi = tfun(m1.tmb_czi <<- glmmTMB(form0,

<a id="p020-b010"></a>

<!-- p020-b010 -->
ziformula=ziform,
                                                                 data = Owls, family=nbinom2))

<a id="p020-b011"></a>

<!-- p020-b011 -->
Attempting to ﬁt the glmmTMB model with a log Normal-Poisson model (i.e., a Poisson model
with observation-level random effects) and covariate-dependent zero-inﬂation led to convergence
failure, so we substituted a similar model (a negative-binomial model without observation-level
random effects).

<a id="p020-b012"></a>

<!-- p020-b012 -->
MCMCglmm

<a id="p020-b013"></a>

<!-- p020-b013 -->
fixef3 = NCalls~trait-1+ # intercept terms for both count and binary terms
      # fixed-effect terms for count term
      at.level(trait,1):logBroodSize+
      at.level(trait,1):((FoodTreatment+ArrivalTime)*SexParent)+
      # fixed-effect terms for binary term
      at.level(trait,2):FoodTreatment

<a id="p020-b014"></a>

<!-- p020-b014 -->
nfix = 9
# residual variances independent for count and binary terms;
# fixed to 1 for binary term
# random-effects variances now allow estimated variance for binary term
# as well
prior_overdisp_czi = list(R=list(V=diag(c(1,1)),nu=0.002,fix=2),

<a id="p020-b015"></a>

<!-- p020-b015 -->
G=list(list(V=diag(c(1,1)),nu=0.002)))
prior_overdisp_broodoff_czi = c(prior_overdisp_czi,

<a id="p020-b016"></a>

<!-- p020-b016 -->
list(B=list(mu=rep(0,nfix),
                                                               V=diag(rep(1e4,nfix)))))

<a id="p020-b017"></a>

<!-- p020-b017 -->
set.seed(101)
time.mcmc_czi=tfun(m1.mcmc_czi <<- MCMCglmm(fixef3,

<a id="p020-b018"></a>

<!-- p020-b018 -->
rcov=~idh(trait):units,
                                                     random=~idh(trait):Nest,
                                                     prior=prior_overdisp_broodoff_czi,
                                                     data=Owls,
                                                     nitt=153000,

<a id="p020-b019"></a>

<!-- p020-b019 -->
The R Journal Vol. 9/2, December 2017                                       ISSN 2073-4859

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                                   398

<a id="p021-b002"></a>

<!-- p021-b002 -->
family="zipoisson",
                                       verbose=FALSE))

<a id="p021-b003"></a>

<!-- p021-b003 -->
## warning message suppressed ...

<a id="p021-b004"></a>

<!-- p021-b004 -->
Minimum effective sample size: 884

<a id="p021-b005"></a>

<!-- p021-b005 -->
brms

<a id="p021-b006"></a>

<!-- p021-b006 -->
time.brms_czi = tfun(m1.brms_czi <<- brm(brmsformula(form1, zi=ziform),
                                                 data = Owls,
                                                 family="zero_inflated_poisson"))

<a id="p021-b007"></a>

<!-- p021-b007 -->
#> Compiling the C++ model

<a id="p021-b008"></a>

<!-- p021-b008 -->
#> Start sampling

<a id="p021-b009"></a>

<!-- p021-b009 -->
time.brms_czi2 = tfun(m1.brms_czi2 <<- update(m1.brms_czi))

<a id="p021-b010"></a>

<!-- p021-b010 -->
#> Start sampling

<a id="p021-b011"></a>

<!-- p021-b011 -->
mgcv

<a id="p021-b012"></a>

<!-- p021-b012 -->
time.mgcv_czi = tfun(m1.gam_czi <<- gam(list(form3,
                                                                    ~FoodTreatment+ s(Nest, bs = "re")),

<a id="p021-b013"></a>

<!-- p021-b013 -->
data = Owls, family = ziplss(), method = "REML"))

<a id="p021-b014"></a>

<!-- p021-b014 -->
Comparison                       time (sec)

<a id="p021-b015"></a>

<!-- p021-b015 -->
Timings:                                  0.3
                                          3.9
       mgcv                             53.1
       TMB                              88.5
       brms (no compilation)           174.4
       MCMCglmm
       brms (with compilation)

<a id="p021-b016"></a>

<!-- p021-b016 -->
SexParentMale

<a id="p021-b017"></a>

<!-- p021-b017 -->
FTSatiated:SexParentMale                                                           model
                     FTSatiated
                                                                                         mgcv
ArrivalTime:SexParentMale                                                                brms
                                                                                         MCMCglmm
                                                                                         glmmTMB

<a id="p021-b018"></a>

<!-- p021-b018 -->
ArrivalTime

<a id="p021-b019"></a>

<!-- p021-b019 -->
−0.4          −0.2  0.0            0.2  0.4

<a id="p021-b020"></a>

<!-- p021-b020 -->
Regression estimate

<a id="p021-b021"></a>

<!-- p021-b021 -->
Figure 9: Estimated ﬁxed-effect coefﬁcients: Estimates are from the same zero-inﬂated Poisson model
with predictors on zero-inﬂation ﬁt using functions glmmTMB, MCMCglmm, brm, and gam.

<a id="p021-b022"></a>

<!-- p021-b022 -->
Package versions:

<a id="p021-b023"></a>

<!-- p021-b023 -->
The R Journal Vol. 9/2, December 2017                                              ISSN 2073-4859

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
CONTRIBUTED RESEARCH ARTICLE                                                                        399

<a id="p022-b002"></a>

<!-- p022-b002 -->
#>  brms glmmADMB glmmTMB          INLA MCMCglmm               mgcv

<a id="p022-b003"></a>

<!-- p022-b003 -->
#> 1.10.2 0.8.5 0.2.0 17.6.20 2.25 1.8.20

<a id="p022-b004"></a>

<!-- p022-b004 -->
Mollie E. Brooks
National Institute of Aquatic Resources, Technical University of Denmark
Building 201, 2800 Lyngby
Denmark
Department of Evolutionary Biology and Environmental Studies, University of Zurich
Winterthurerstrasse 190, 8057 Zurich
Switzerland
orcid.org/0000-0001-6963-8326
MollieEBrooks@gmail.com

<a id="p022-b005"></a>

<!-- p022-b005 -->
Kasper Kristensen
National Institute of Aquatic Resources, Technical University of Denmark
Building 201, 2800 Lyngby
Denmark
kaskr@dtu.dk

<a id="p022-b006"></a>

<!-- p022-b006 -->
Koen J. van Benthem
Department of Evolutionary Biology and Environmental Studies, University of Zurich
Winterthurerstrasse 190, 8057 Zurich
Switzerland
koenvanbenthem@gmail.com

<a id="p022-b007"></a>

<!-- p022-b007 -->
Arni Magnusson
International Council for the Exploration of the Sea
H.C. Andersens Boulevard 44-46, 1553 Copenhagen
Denmark
arni.magnusson@ices.dk

<a id="p022-b008"></a>

<!-- p022-b008 -->
Casper W. Berg
National Institute of Aquatic Resources, Technical University of Denmark
Building 201, 2800 Lyngby
Denmark
cbe@aqua.dtu.dk

<a id="p022-b009"></a>

<!-- p022-b009 -->
Anders Nielsen
National Institute of Aquatic Resources, Technical University of Denmark
Building 201, 2800 Lyngby
Denmark
an@aqua.dtu.dk

<a id="p022-b010"></a>

<!-- p022-b010 -->
Hans J. Skaug
Department of Mathematics, University of Bergen
P.O. Box 7803, 5020 Bergen
Norway
Hans.Skaug@uib.no

<a id="p022-b011"></a>

<!-- p022-b011 -->
Martin Mächler
Seminar für Statistik, ETH Zurich
8092 Zurich
Switzerland
orcid.org/0000-0002-8685-9910
Maechler@stat.math.ethz.ch

<a id="p022-b012"></a>

<!-- p022-b012 -->
Benjamin M. Bolker
Department of Mathematics and Statistics, McMaster University
1280 Main St W, L8S4L8 Hamilton, Ontario
Canada
Department of Biology, McMaster University
1280 Main St W, L8S4L8 Hamilton, Ontario

<a id="p022-b013"></a>

<!-- p022-b013 -->
The R Journal Vol. 9/2, December 2017                                               ISSN 2073-4859

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
CONTRIBUTED RESEARCH ARTICLE                           400

<a id="p023-b002"></a>

<!-- p023-b002 -->
Canada

<a id="p023-b003"></a>

<!-- p023-b003 -->
orcid.org/0000-0002-2127-0443
Bolker@mcmaster.ca

<a id="p023-b004"></a>

<!-- p023-b004 -->
The R Journal Vol. 9/2, December 2017  ISSN 2073-4859
