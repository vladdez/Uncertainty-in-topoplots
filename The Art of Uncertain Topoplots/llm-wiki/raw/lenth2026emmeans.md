---
id: "lenth2026emmeans"
title: "emmeans: Estimated Marginal Means, aka Least-Squares Means"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/lenth2026emmeans.pdf"
source_sha256: "f80101251de6207ec69f97c15d5938e2228ee9497a0e6fac32334bee6b1f57c5"
extraction_format: 1
---

# emmeans: Estimated Marginal Means, aka Least-Squares Means — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Package ‘emmeans’

<a id="p001-b002"></a>

<!-- p001-b002 -->
November 23, 2026

<a id="p001-b003"></a>

<!-- p001-b003 -->
Type Package
Title Estimated Marginal Means, aka Least-Squares Means
Version 2.0.5
Date 2026-11-22
Maintainer Julia Piaskowski <julia.piask@gmail.com>
Depends R (>= 4.1.0)
Imports estimability (>= 1.4.1), graphics, methods, mvtnorm, numDeriv,

<a id="p001-b004"></a>

<!-- p001-b004 -->
rlang, stats, utils
Suggests bayesplot, bayestestR, biglm, brms, car, coda (>= 0.17),

<a id="p001-b005"></a>

<!-- p001-b005 -->
compositions, ggplot2 (>= 4.0.0), knitr, lattice, lme4,
       lmerTest (>= 2.0.32), logspline, MASS, mediation, mgcv,
       multcomp, multcompView, MuMIn, nlme, ordinal (>= 2014.11-12),
       pbkrtest (>= 0.4-1), rmarkdown, robmixglm, rsm, sandwich,
       scales, splines, testthat, tibble, xtable (>= 1.8-2)
Enhances CARBayes, coxme, gee, geepack, MCMCglmm, MCMCpack, mice,
       nnet, pscl, rstanarm, sommer, survival

<a id="p001-b006"></a>

<!-- p001-b006 -->
URL https://rvlenth.github.io/emmeans/,
       https://github.com/rvlenth/emmeans/

<a id="p001-b007"></a>

<!-- p001-b007 -->
BugReports https://github.com/rvlenth/emmeans/issues
LazyData yes
ByteCompile yes
Description Obtain estimated marginal means (EMMs) for many linear, generalized

<a id="p001-b008"></a>

<!-- p001-b008 -->
linear, and mixed models. Compute contrasts or linear functions of EMMs,
       trends, and comparisons of slopes. Plots and other displays.
       Least-squares means are discussed, and the term ``estimated marginal means''
       is suggested, in Searle, Speed, and Milliken (1980) Population marginal means
       in the linear model: An alternative to least squares means, The American
       Statistician 34(4), 216-221 <doi:10.1080/00031305.1980.10483031>.
License GPL-2 | GPL-3
Encoding UTF-8

<a id="p001-b009"></a>

<!-- p001-b009 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2                                         Contents

<a id="p002-b002"></a>

<!-- p002-b002 -->
VignetteBuilder knitr

<a id="p002-b003"></a>

<!-- p002-b003 -->
Config/roxygen2/version 8.1.0

<a id="p002-b004"></a>

<!-- p002-b004 -->
NeedsCompilation no

<a id="p002-b005"></a>

<!-- p002-b005 -->
Author Russell V. Lenth [aut, cph],
       Julia Piaskowski [cre, aut],
       Balazs Banfai [ctb],
       Ben Bolker [ctb],
       Paul Buerkner [ctb],
       Iago Giné-Vázquez [ctb],
       Maxime Hervé [ctb],
       Maarten Jung [ctb],
       Jonathon Love [ctb],
       Fernando Miguez [ctb],
       Hannes Riebl [ctb],
       Henrik Singmann [ctb],
       Alexis Derumigny [ctb],
       Paul Schmidt [ctb],
       Wes Brooks [ctb]

<a id="p002-b006"></a>

<!-- p002-b006 -->
Repository CRAN

<a id="p002-b007"></a>

<!-- p002-b007 -->
Date/Publication 2026-11-23 05:00:02 UTC

<a id="p002-b008"></a>

<!-- p002-b008 -->
Contents

<a id="p002-b009"></a>

<!-- p002-b009 -->
emmeans-package . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
           as.list.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
           as.mcmc.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
           auto.noise . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8
           cld.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
           comb_facs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
           contrast . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
           contrast-methods . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
           eff_size . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
           emm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24
           emmeans . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25
           emmGrid-class . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
           emmip . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30
           emmobj . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34
           emm_example . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36
           emm_list . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
           emm_options . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39
           emtrends . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43
           extending-emmeans . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45
           feedlot . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51
           fiber . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52
           hpd.summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53
           joint_tests . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
emmeans-package                                                      3

<a id="p003-b002"></a>

<!-- p003-b002 -->
Index  lsmeans . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58
       make.tran . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59
       MOats . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62
       models . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
       mvcontrast . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
       mvregrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64
       neuralgia . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65
       nutrition . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66
       oranges . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67
       pigs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68
       plot.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69
       pwpm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72
       pwpp . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73
       qdrg . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75
       rbind.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78
       ref_grid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80
       regrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87
       str.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89
       summary.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90
       ubds . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98
       untidy . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99
       update.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99
       xtable.emmGrid . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

<a id="p003-b003"></a>

<!-- p003-b003 -->
105

<a id="p003-b004"></a>

<!-- p003-b004 -->
emmeans-package  Estimated marginal means (aka Least-squares means)

<a id="p003-b005"></a>

<!-- p003-b005 -->
Description

<a id="p003-b006"></a>

<!-- p003-b006 -->
This package provides methods for obtaining estimated marginal means (EMMs, also known as
     least-squares means) for factor combinations in a variety of models. Supported models include
     [generalized linear] models, models for counts, multivariate, multinomial and ordinal responses,
     survival models, GEEs, and Bayesian models. For the latter, posterior samples of EMMs are pro-
     vided. The package can compute contrasts or linear combinations of these marginal means with
     various multiplicity adjustments. One can also estimate and contrast slopes of trend lines. Some
     graphical displays of these results are provided.

<a id="p003-b007"></a>

<!-- p003-b007 -->
Overview

<a id="p003-b008"></a>

<!-- p003-b008 -->
Vignettes A number of vignettes are provided to help the user get acquainted with the emmeans
            package and see some examples.

<a id="p003-b009"></a>

<!-- p003-b009 -->
Concept Estimated marginal means (see Searle et al. 1980 are popular for summarizing linear
            models that include factors. For balanced experimental designs, they are just the marginal
            means. For unbalanced data, they in essence estimate the marginal means you would have
            observed that the data arisen from a balanced experiment. Earlier developments regarding

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4  emmeans-package

<a id="p004-b002"></a>

<!-- p004-b002 -->
these techniques were developed in a least-squares context and are sometimes referred to as
         “least-squares means”. Since its early development, the concept has expanded far beyond
         least-squares settings.

<a id="p004-b003"></a>

<!-- p004-b003 -->
Reference grids The implementation in emmeans relies on our own concept of a reference grid,
         which is an array of factor and predictor levels. Predictions are made on this grid, and esti-
         mated marginal means (or EMMs) are defined as averages of these predictions over zero or
         more dimensions of the grid. The function ref_grid explicitly creates a reference grid that
         can subsequently be used to obtain least-squares means. The object returned by ref_grid is
         of class "emmGrid", the same class as is used for estimated marginal means (see below).

<a id="p004-b004"></a>

<!-- p004-b004 -->
Our reference-grid framework expands slightly upon Searle et al.’s definitions of EMMs, in
         that it is possible to include multiple levels of covariates in the grid.

<a id="p004-b005"></a>

<!-- p004-b005 -->
Models supported As is mentioned in the package description, many types of models are sup-
         ported by the package. See vignette("models", "emmeans") for full details. Some models may
         require other packages be installed in order to access all of the available features. For models
         not explicitly supported, it may still be possible to do basic post hoc analyses of them via the
         qdrg function.

<a id="p004-b006"></a>

<!-- p004-b006 -->
Estimated marginal means The emmeans function computes EMMs given a fitted model (or a pre-
         viously constructed emmGrid object), using a specification indicating what factors to include.
         The emtrends function creates the same sort of results for estimating and comparing slopes
         of fitted lines. Both return an emmGrid object.

<a id="p004-b007"></a>

<!-- p004-b007 -->
Summaries and analysis The summary.emmGrid method may be used to display an emmGrid ob-
         ject. Special-purpose summaries are available via confint.emmGrid and test.emmGrid, the
         latter of which can also do a joint test of several estimates. The user may specify by vari-
         ables, multiplicity-adjustment methods, confidence levels, etc., and if a transformation or link
         function is involved, may reverse-transform the results to the response scale.

<a id="p004-b008"></a>

<!-- p004-b008 -->
Contrasts and comparisons The contrast method for emmGrid objects is used to obtain con-
         trasts among the estimates; several standard contrast families are available such as deviations
         from the mean, polynomial contrasts, and comparisons with one or more controls. Another
         emmGrid object is returned, which can be summarized or further analyzed. For convenience,
         a pairs.emmGrid method is provided for the case of pairwise comparisons.

<a id="p004-b009"></a>

<!-- p004-b009 -->
Graphs The plot.emmGrid method will display side-by-side confidence intervals for the esti-
         mates, and/or “comparison arrows” whereby the *P* values of pairwise differences can be
         observed by how much the arrows overlap. The emmip function displays estimates like an
         interaction plot, multi-paneled if there are by variables. These graphics capabilities require
         the lattice package be installed.

<a id="p004-b010"></a>

<!-- p004-b010 -->
MCMC support When a model is fitted using MCMC methods, the posterior chains(s) of param-
         eter estimates are retained and converted into posterior samples of EMMs or contrasts thereof.
         These may then be summarized or plotted like any other MCMC results, using tools in, say
         coda or bayesplot.

<a id="p004-b011"></a>

<!-- p004-b011 -->
multcomp interface The as.glht function and glht method for emmGrids provide an interface to
         the glht function in the multcomp package, thus providing for more exacting simultaneous
         estimation or testing. The package also provides an emm function that works as an alternative
         to mcp in a call to glht.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
as.list.emmGrid                                                               5

<a id="p005-b002"></a>

<!-- p005-b002 -->
as.list.emmGrid  Convert to and from emmGrid objects

<a id="p005-b003"></a>

<!-- p005-b003 -->
Description

<a id="p005-b004"></a>

<!-- p005-b004 -->
These are useful utility functions for creating a compact version of an emmGrid object that may
     be saved and later reconstructed, or for converting old ref.grid or lsmobj objects into emmGrid
     objects.

<a id="p005-b005"></a>

<!-- p005-b005 -->
Usage
     ## S3 method for class 'emmGrid'
     as.list(x, model.info.slot = FALSE, ...)

<a id="p005-b006"></a>

<!-- p005-b006 -->
as.emm_list(object, ...)

<a id="p005-b007"></a>

<!-- p005-b007 -->
as.emmGrid(object, ...)

<a id="p005-b008"></a>

<!-- p005-b008 -->
Arguments

<a id="p005-b009"></a>

<!-- p005-b009 -->
x                An emmGrid object

<a id="p005-b010"></a>

<!-- p005-b010 -->
model.info.slot

<a id="p005-b011"></a>

<!-- p005-b011 -->
Logical value: Include the model.info slot? Set this to TRUE if you want to
                 preserve the original call and information needed by the submodel option. If
                 FALSE, only the nesting information (if any) is saved

<a id="p005-b012"></a>

<!-- p005-b012 -->
...              In as.emmGrid, additional arguments passed to update.emmGrid before return-

<a id="p005-b013"></a>

<!-- p005-b013 -->
ing the object. This argument is ignored in as.list.emmGrid

<a id="p005-b014"></a>

<!-- p005-b014 -->
object           Object to be converted to class emmGrid. It may be a list returned by as.list.emmGrid,
                 or a ref.grid or lsmobj object created by emmeans’s predecessor, the lsmeans
                 package. An error is thrown if object cannot be converted.

<a id="p005-b015"></a>

<!-- p005-b015 -->
Details

<a id="p005-b016"></a>

<!-- p005-b016 -->
An emmGrid object is an S4 object, and as such cannot be saved in a text format or saved without
     a lot of overhead. By using as.list, the essential parts of the object are converted to a list format
     that can be easily and compactly saved for use, say, in another session or by another user. Providing
     this list as the arguments for emmobj allows the user to restore a working emmGrid object.

<a id="p005-b017"></a>

<!-- p005-b017 -->
Value

<a id="p005-b018"></a>

<!-- p005-b018 -->
as.list.emmGrid returns an object of class list.
     as.emm_list returns an object of class emm_list.
     as.emmGrid returns an object of class emmGrid. However, in fact, both as.emmGrid and as.emm_list
     check for an attribute in object to decide whether to return an emmGrid or emm_list) object.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6                                                                       as.mcmc.emmGrid

<a id="p006-b002"></a>

<!-- p006-b002 -->
See Also
     emmobj

<a id="p006-b003"></a>

<!-- p006-b003 -->
Examples
      pigs.lm <- lm(log(conc) ~ source + factor(percent), data = pigs)
      pigs.sav <- as.list(ref_grid(pigs.lm))

<a id="p006-b004"></a>

<!-- p006-b004 -->
pigs.anew <- as.emmGrid(pigs.sav)
      emmeans(pigs.anew, "source")

<a id="p006-b005"></a>

<!-- p006-b005 -->
as.mcmc.emmGrid  Support for MCMC-based estimation

<a id="p006-b006"></a>

<!-- p006-b006 -->
Description

<a id="p006-b007"></a>

<!-- p006-b007 -->
When a model is fitted using Markov chain Monte Carlo (MCMC) methods, its reference grid
     contains a post.beta slot. These functions transform those posterior samples to posterior samples
     of EMMs or related contrasts. They can then be summarized or plotted using, e.g., functions in the
     coda package.

<a id="p006-b008"></a>

<!-- p006-b008 -->
Usage

<a id="p006-b009"></a>

<!-- p006-b009 -->
## S3 method for class 'emmGrid'
     as.mcmc(x, names = TRUE, sep.chains = TRUE, likelihood,

<a id="p006-b010"></a>

<!-- p006-b010 -->
NE.include = FALSE, ...)

<a id="p006-b011"></a>

<!-- p006-b011 -->
## S3 method for class 'emm_list'
     as.mcmc(x, which = 1, ...)

<a id="p006-b012"></a>

<!-- p006-b012 -->
## S3 method for class 'emmGrid'
     as.mcmc.list(x, names = TRUE, ...)

<a id="p006-b013"></a>

<!-- p006-b013 -->
## S3 method for class 'emm_list'
     as.mcmc.list(x, which = 1, ...)

<a id="p006-b014"></a>

<!-- p006-b014 -->
Arguments        An object of class emmGrid
     x
     names       Logical scalar or vector specifying whether variable names are appended to lev-
                 els in the column labels for the as.mcmc or as.mcmc.list result – e.g., column
     sep.chains  names of treat A and treat B versus just A and B. When there is more than one
                 variable involved, the elements of names are used cyclically.

<a id="p006-b015"></a>

<!-- p006-b015 -->
Logical value. If TRUE, and there is more than one MCMC chain available, an
                 mcmc.list object is returned by as.mcmc, with separate EMMs posteriors in
                 each chain.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
as.mcmc.emmGrid                                                                    7

<a id="p007-b002"></a>

<!-- p007-b002 -->
likelihood       Character value or function. If given, simulations are made from the corre-
NE.include       sponding posterior predictive distribution. If not given, we obtain the posterior
                 distribution of the parameters in object. See Prediction section below.
...
which            Logical value. If TRUE, non-estimable columns are kept but returned as columns
                 of NA values (this may create errors or warnings in subsequent analyses using,
                 say, coda). If FALSE, non-estimable columns are dropped, and a warning is
                 issued. (If all are non-estimable, an error is thrown.)

<a id="p007-b003"></a>

<!-- p007-b003 -->
arguments passed to other methods

<a id="p007-b004"></a>

<!-- p007-b004 -->
item in the emm_list to use

<a id="p007-b005"></a>

<!-- p007-b005 -->
Value
     An object of class mcmc or mcmc.list.

<a id="p007-b006"></a>

<!-- p007-b006 -->
Details

<a id="p007-b007"></a>

<!-- p007-b007 -->
When the object’s post.beta slot is non-trivial, as.mcmc will return an mcmc or mcmc.list ob-
     ject that can be summarized or plotted using methods in the coda package. In these functions,
     post.beta is transformed by post-multiplying it by t(linfct), creating a sample from the poste-
     rior distribution of LS means. In as.mcmc, if sep.chains is TRUE and there is in fact more than one
     chain, an mcmc.list is returned with each chain’s results. The as.mcmc.list method is guaranteed
     to return an mcmc.list, even if it comprises just one chain.

<a id="p007-b008"></a>

<!-- p007-b008 -->
Prediction

<a id="p007-b009"></a>

<!-- p007-b009 -->
When likelihood is specified, it is used to simulate values from the posterior predictive distribu-
     tion corresponding to the given likelihood and the posterior distribution of parameter values. Denote
     the likelihood function as f (y|θ, ϕ), where y is a response, θ is the parameter estimated in object,
     and ϕ comprises zero or more additional parameters to be specified. If likelihood is a function,
     that function should take as its first argument a vector of θ values (each corresponding to one row
     of object@grid). Any ϕ values should be specified as additional named function arguments, and
     passed to likelihood via .... This function should simulate values of y.

<a id="p007-b010"></a>

<!-- p007-b010 -->
A few standard likelihoods are available by specifying likelihood as a character value. They are:

<a id="p007-b011"></a>

<!-- p007-b011 -->
"normal" The normal distribution with mean θ and standard deviation specified by additional ar-
            gument sigma

<a id="p007-b012"></a>

<!-- p007-b012 -->
"binomial" The binomial distribution with success probability theta, and number of trials speci-
            fied by trials

<a id="p007-b013"></a>

<!-- p007-b013 -->
"poisson" The Poisson distribution with mean theta (no additional parameters)

<a id="p007-b014"></a>

<!-- p007-b014 -->
"gamma" The gamma distribution with scale parameter θ and shape parameter specified by shape

<a id="p007-b015"></a>

<!-- p007-b015 -->
Examples

<a id="p007-b016"></a>

<!-- p007-b016 -->
if (requireNamespace("coda"))
            emm_example("as.mcmc-coda")
            # Use emm_example("as.mcmc-coda", list = TRUE) # to see just the code

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8                                           auto.noise

<a id="p008-b002"></a>

<!-- p008-b002 -->
auto.noise  Auto Pollution Filter Noise

<a id="p008-b003"></a>

<!-- p008-b003 -->
Description

<a id="p008-b004"></a>

<!-- p008-b004 -->
Three-factor experiment comparing pollution-filter noise for two filters, three sizes of cars, and two
     sides of the car.

<a id="p008-b005"></a>

<!-- p008-b005 -->
Usage
     auto.noise

<a id="p008-b006"></a>

<!-- p008-b006 -->
Format

<a id="p008-b007"></a>

<!-- p008-b007 -->
A data frame with 36 observations on the following 4 variables.

<a id="p008-b008"></a>

<!-- p008-b008 -->
noise Noise level in decibels (but see note) - a numeric vector.
     size The size of the vehicle - an ordered factor with levels S, M, L.
     type Type of anti-pollution filter - a factor with levels Std and Octel
     side The side of the car where measurement was taken – a factor with levels L and R.

<a id="p008-b009"></a>

<!-- p008-b009 -->
Details

<a id="p008-b010"></a>

<!-- p008-b010 -->
The data are from a statement by Texaco, Inc., to the Air and Water Pollution Subcommittee of
     the Senate Public Works Committee on June 26, 1973. Mr. John McKinley, President of Texaco,
     cited an automobile filter developed by Associated Octel Company as effective in reducing pollu-
     tion. However, questions had been raised about the effects of filters on vehicle performance, fuel
     consumption, exhaust gas back pressure, and silencing. On the last question, he referred to the data
     included here as evidence that the silencing properties of the Octel filter were at least equal to those
     of standard silencers.

<a id="p008-b011"></a>

<!-- p008-b011 -->
Note
     While the data source claims that noise is measured in decibels, the values are implausible. I
     believe that these measurements are actually in tenths of dB (centibels?). Looking at the values
     in the dataset, note that every measurement ends in 0 or 5, and it is reasonable to believe that
     measurements are accurate to the nearest half of a decibel.

<a id="p008-b012"></a>

<!-- p008-b012 -->
Source

<a id="p008-b013"></a>

<!-- p008-b013 -->
The dataset was obtained from the Data and Story Library (DASL) at Carnegie-Mellon University.
     Apparently it has since been removed. The original dataset was altered by assigning meaningful
     names to the factors and sorting the observations in random order as if this were the run order of
     the experiment.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
cld.emmGrid                                                              9

<a id="p009-b002"></a>

<!-- p009-b002 -->
Examples

<a id="p009-b003"></a>

<!-- p009-b003 -->
# (Based on belief that noise/10 is in decibel units)
      noise.lm <- lm(noise/10 ~ size * type * side, data = auto.noise)

<a id="p009-b004"></a>

<!-- p009-b004 -->
# Interaction plot of predictions
      emmip(noise.lm, type ~ size | side)

<a id="p009-b005"></a>

<!-- p009-b005 -->
# Confidence intervals
      plot(emmeans(noise.lm, ~ size | side*type))

<a id="p009-b006"></a>

<!-- p009-b006 -->
cld.emmGrid   Compact letter displays

<a id="p009-b007"></a>

<!-- p009-b007 -->
Description

<a id="p009-b008"></a>

<!-- p009-b008 -->
A method for multcomp::cld() is provided for users desiring to produce compact-letter displays
     (CLDs). This method uses the Piepho (2004) algorithm (as implemented in the multcompView
     package) to generate a compact letter display of all pairwise comparisons of estimated marginal
     means. The function obtains (possibly adjusted) P values for all pairwise comparisons of means,
     using the contrast function with method = "pairwise". When a P value exceeds alpha, then the
     two means have at least one letter in common.

<a id="p009-b009"></a>

<!-- p009-b009 -->
Usage

<a id="p009-b010"></a>

<!-- p009-b010 -->
## S3 method for class 'emmGrid'
     cld(object, details = FALSE, sort = TRUE, by,

<a id="p009-b011"></a>

<!-- p009-b011 -->
alpha = 0.05, Letters = c("1234567890", LETTERS, letters),
        reversed = decreasing, decreasing = FALSE, signif.sets = FALSE,
        delta = 0, ...)

<a id="p009-b012"></a>

<!-- p009-b012 -->
## S3 method for class 'emm_list'
     cld(object, ..., which = 1)

<a id="p009-b013"></a>

<!-- p009-b013 -->
Arguments     An object of class emmGrid
     object
     details  Logical value determining whether detailed information on tests of pairwise
     sort     comparisons is displayed
     by
              Logical value determining whether the EMMs are sorted before the comparisons
     alpha    are produced. When TRUE, the results are displayed according to reversed.

<a id="p009-b014"></a>

<!-- p009-b014 -->
Character value giving the name or names of variables by which separate fam-
              ilies of comparisons are tested. If NULL, all means are compared. If missing,
              the object’s by.vars setting, if any, is used.

<a id="p009-b015"></a>

<!-- p009-b015 -->
Numeric value giving the significance level for the comparisons

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10                                                                             cld.emmGrid

<a id="p010-b002"></a>

<!-- p010-b002 -->
Letters      Character vector of letters to use in the display. Any strings of length greater
                 than 1 are expanded into individual characters

<a id="p010-b003"></a>

<!-- p010-b003 -->
reversed, decreasing

<a id="p010-b004"></a>

<!-- p010-b004 -->
Logical value (passed to multcompView::multcompLetters.) If TRUE, the or-
                           der of use of the letters is reversed. Either reversed or decreasing may be
                           specified, thus providing compatibility with both multcompView::multcompLetters(...,
                           reversed, ...) and multcomp::cld(..., decreasing, ...). In addition, if
                           both sort and reversed are TRUE, the sort order of results is reversed.

<a id="p010-b005"></a>

<!-- p010-b005 -->
signif.sets  Logical value. If FALSE (and delta = 0), a ‘traditional’ compact-letter display

<a id="p010-b006"></a>

<!-- p010-b006 -->
is constructed with groupings representing sets of estimates that are not statis-
                 tically different. If TRUE, the criteria are reversed so that two estimates sharing
                 the same symbol test as significantly different. See also delta.

<a id="p010-b007"></a>

<!-- p010-b007 -->
delta        Numeric value passed to test.emmGrid. If this is positive, it is used as an equiv-
                 alence threshold in the TOST procedure for two-sided equivalence testing. In
                 the resulting compact letter display, two estimates share the same grouping let-
                 ter only if they are found to be statistically equivalent – that is, groupings reflect
                 actual findings of equivalence rather than failure to find a significant difference.
                 When delta is nonzero, signif.sets is ignored.

<a id="p010-b008"></a>

<!-- p010-b008 -->
...          Arguments passed to contrast (for example, an adjust method)

<a id="p010-b009"></a>

<!-- p010-b009 -->
which        Which element of the emm_list object to process (If length exceeds one, only
                 the first one is used)

<a id="p010-b010"></a>

<!-- p010-b010 -->
Value

<a id="p010-b011"></a>

<!-- p010-b011 -->
A summary_emm object showing the estimated marginal means plus an additional column labeled
     .group (when signif.sets = FALSE), .signif.set (when signif.sets = TRUE), or .equiv.set
     (when delta > 0).

<a id="p010-b012"></a>

<!-- p010-b012 -->
Note

<a id="p010-b013"></a>

<!-- p010-b013 -->
We warn that the default display encourages a poor practice in interpreting significance tests. Such
     CLDs are misleading because they visually group means with comparisons P > alpha as though
     they are equal, when in fact we have only failed to prove that they differ. A better alternative if one
     wants to show groupings is to specify an equivalence threshold delta; then groupings will be based
     on actual findings of equivalence. Another way to display actual findings is to set signif.sets =
     TRUE, so that estimates in the same group are those found to be statistically different. Obviously,
     these different options require different interpretations of the results; the annotations and the label
     given the final column help guide how to assess the results.

<a id="p010-b014"></a>

<!-- p010-b014 -->
As further alternatives, consider pwpp (graphical display of P values) or pwpm (matrix display).

<a id="p010-b015"></a>

<!-- p010-b015 -->
References

<a id="p010-b016"></a>

<!-- p010-b016 -->
Piepho, Hans-Peter (2004) An algorithm for a letter-based representation of all pairwise compar-
     isons, Journal of Computational and Graphical Statistics, 13(2), 456-466.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
comb_facs                                                                           11

<a id="p011-b002"></a>

<!-- p011-b002 -->
Examples

<a id="p011-b003"></a>

<!-- p011-b003 -->
if (requireNamespace("multcomp"))
            emm_example("cld-multcomp")
            # Use emm_example("cld-multcomp", list = TRUE) # to just list the code

<a id="p011-b004"></a>

<!-- p011-b004 -->
comb_facs     Manipulate factors in a reference grid

<a id="p011-b005"></a>

<!-- p011-b005 -->
Description

<a id="p011-b006"></a>

<!-- p011-b006 -->
These functions manipulate the levels of factors comprising a reference grid by combining factor
     levels, splitting a factor’s levels into combinations of newly-defined factors, creating a grouping
     factor in which factor(s) levels are nested, or permuting the order of levels of a factor

<a id="p011-b007"></a>

<!-- p011-b007 -->
Usage
     comb_facs(object, facs, newname = paste(facs, collapse = "."),
        drop = FALSE, ...)

<a id="p011-b008"></a>

<!-- p011-b008 -->
split_fac(object, fac, newfacs, ...)

<a id="p011-b009"></a>

<!-- p011-b009 -->
add_grouping(object, newname, refname, newlevs, ...)

<a id="p011-b010"></a>

<!-- p011-b010 -->
add_submodels(object, ..., newname = "model")

<a id="p011-b011"></a>

<!-- p011-b011 -->
permute_levels(object, fac, pos)

<a id="p011-b012"></a>

<!-- p011-b012 -->
Arguments     An object of class emmGrid
     object
     facs     Character vector. The names of the factors to combine
     newname
     drop     Character name of grouping factor to add (different from any existing factor in
              the grid)
     ...      Logical value. If TRUE, any levels of the new factor that are dropped if all oc-
     fac      currences in the newly reconstructed object have weight zero. If FALSE, all
     newfacs  levels are retained. (This argument is ignored if there is no .wgt. column in
              object@grid.)
     refname
              arguments passed to other methods
              The name of a factor that is part of the grid in object

<a id="p011-b013"></a>

<!-- p011-b013 -->
A named list with the names of new factors and their levels. The names must
              not already exist in the object, and the product of the lengths of the levels must
              equal the number of levels of fac.

<a id="p011-b014"></a>

<!-- p011-b014 -->
Character name(s) of the reference factor(s)

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12                                                                                               comb_facs
     newlevs
              Character vector or factor of the same length as that of the (combined) levels for
     pos      refname. The grouping factor newname will have the unique values of newlevs
              as its levels. The order of levels in newlevs is the same as the order of the level
              combinations produced by expand.grid applied to the levels of refname – that
              is, the first factor’s levels change the fastest and the last one’s vary the slowest.

<a id="p012-b002"></a>

<!-- p012-b002 -->
Integer vector consisting of some permutation of the sequence 1:k, where k is
              the number of levels of fac. This determines which position each level of fac
              will occupy after the levels are permuted; thus, if the levels of fac are A,B,C,D,
              and pos = c(3,1,2,4), then the permuted levels will be B,C,A,D.

<a id="p012-b003"></a>

<!-- p012-b003 -->
Value
     A modified object of class emmGrid

<a id="p012-b004"></a>

<!-- p012-b004 -->
The comb_facs function

<a id="p012-b005"></a>

<!-- p012-b005 -->
comb_facs combines the levels of factors into a single factor in the reference grid (similar to
     interaction). This new factor replaces the factors that comprise it.

<a id="p012-b006"></a>

<!-- p012-b006 -->
Additional note: The choice of whether to drop levels or not can make a profound difference. If
     the goal is to combine factors for use in joint_tests, we advise against drop = TRUE because
     that might change the weights used in deriving marginal means. If combining factors in a nested
     structure, dropping unused cases can considerably reduce the storage required.

<a id="p012-b007"></a>

<!-- p012-b007 -->
The split_fac function

<a id="p012-b008"></a>

<!-- p012-b008 -->
The levels in newfacs are expanded via expand.grid into combinations of levels, and the factor
     fac is replaced by those factor combinations. Unlike add_grouping, this creates a crossed, rather
     than a nested structure. Note that the order of factor combinations is systematic with the levels of
     first factor in newfacs varying the fastest; and those factor combinations are assigned respectively
     to the levels of fac as displayed in str(object).

<a id="p012-b009"></a>

<!-- p012-b009 -->
The add_grouping function

<a id="p012-b010"></a>

<!-- p012-b010 -->
This function adds a grouping factor to an existing reference grid or other emmGrid object, such
     that the levels of one or more existing factors (call them the reference factors) are mapped to a
     smaller number of levels of the new grouping factor. The reference factors are then nested in a
     new grouping factor named newname, and a new nesting structure refname %in% newname. This
     facilitates obtaining marginal means of the grouping factor, and contrasts thereof.

<a id="p012-b011"></a>

<!-- p012-b011 -->
Additional notes: By default, the levels of newname will be ordered alphabetically. To dictate a
     different ordering of levels, supply newlevs as a factor having its levels in the desired order.

<a id="p012-b012"></a>

<!-- p012-b012 -->
When refname specifies more than one factor, this can fundamentally (and permanently) change
     what is meant by the levels of those individual factors. For instance, in the gwrg example below,
     there are two levels of wool nested in each prod; and that implies that we now regard these as four
     different kinds of wool. Similarly, there are five different tensions (L, M, H in prod 1, and L, M in
     prod 2).

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
comb_facs                                                                                  13

<a id="p013-b002"></a>

<!-- p013-b002 -->
The add_submodels function

<a id="p013-b003"></a>

<!-- p013-b003 -->
This function updates object with a named list of submodels specified in .... These are rbinded
     together and the corresponding rows for each submodel are assigned a factor named newname with
     levels equal to the names in .... This facilitates comparing estimates obtained from different
     submodels. For this to work, the underlying model object must be of a class supported by the
     submodel argument of update.emmGrid.

<a id="p013-b004"></a>

<!-- p013-b004 -->
The permute_levels function

<a id="p013-b005"></a>

<!-- p013-b005 -->
This function permutes the levels of fac. The returned object has the same factors, same by vari-
     ables, but with the levels of fac permuted. The order of the columns in object@grid may be
     altered.

<a id="p013-b006"></a>

<!-- p013-b006 -->
NOTE: fac must not be nested in another factor. permute_levels throws an error when fac is
     nested.

<a id="p013-b007"></a>

<!-- p013-b007 -->
NOTE: Permuting the levels of a numeric predictor is tricky. For example, if you want to dis-
     play the new ordering of levels in emmip(), you must add the arguments style = "factor" and
     nesting.order = TRUE.

<a id="p013-b008"></a>

<!-- p013-b008 -->
Examples

<a id="p013-b009"></a>

<!-- p013-b009 -->
mtcars.lm <- lm(mpg ~ factor(vs)+factor(cyl)*factor(gear), data = mtcars)
      (v.c.g <- ref_grid(mtcars.lm))
      (v.cg <- comb_facs(v.c.g, c("cyl", "gear")))

<a id="p013-b010"></a>

<!-- p013-b010 -->
# One use is obtaining a single test for the joint contributions of two factors:
      joint_tests(v.c.g)

<a id="p013-b011"></a>

<!-- p013-b011 -->
joint_tests(v.cg)

<a id="p013-b012"></a>

<!-- p013-b012 -->
# undo the 'comb_facs' operation:
      split_fac(v.cg, "cyl.gear", list(cyl = c(4, 6, 8), gear = 3:5))

<a id="p013-b013"></a>

<!-- p013-b013 -->
IS.glm <- glm(count ~ spray, data = InsectSprays, family = poisson)
      IS.emm <- emmeans(IS.glm, "spray")
      IS.new <- split_fac(IS.emm, "spray", list(A = 1:2, B = c("low", "med", "hi")))
      str(IS.new)

<a id="p013-b014"></a>

<!-- p013-b014 -->
fiber.lm <- lm(strength ~ diameter + machine, data = fiber)
      ( frg <- ref_grid(fiber.lm) )

<a id="p013-b015"></a>

<!-- p013-b015 -->
# Suppose the machines are two different brands
      brands <- factor(c("FiberPro", "FiberPro", "Acme"), levels = c("FiberPro", "Acme"))
      ( gfrg <- add_grouping(frg, "brand", "machine", brands) )

<a id="p013-b016"></a>

<!-- p013-b016 -->
emmeans(gfrg, "machine")

<a id="p013-b017"></a>

<!-- p013-b017 -->
emmeans(gfrg, "brand")

<a id="p013-b018"></a>

<!-- p013-b018 -->
### More than one reference factor
      warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14                                                                             contrast

<a id="p014-b002"></a>

<!-- p014-b002 -->
gwrg <- add_grouping(ref_grid(warp.lm),

<a id="p014-b003"></a>

<!-- p014-b003 -->
"prod", c("tension", "wool"), c(2, 1, 1,     1, 2, 1))
                                                 LB MB HB
              # level combinations:  LA MA HA

<a id="p014-b004"></a>

<!-- p014-b004 -->
emmeans(gwrg, ~ wool * tension) # some NAs due to impossible combinations

<a id="p014-b005"></a>

<!-- p014-b005 -->
emmeans(gwrg, "prod")

<a id="p014-b006"></a>

<!-- p014-b006 -->
## Using 'add_submodels' to compare adjusted and unadjusted means
    fibint.lm <- lm(strength ~ machine * diameter, data = fiber)
    fibsub <- add_submodels(emmeans(fibint.lm, "machine"),

<a id="p014-b007"></a>

<!-- p014-b007 -->
full = ~ ., additive = ~ . - machine:diameter, unadj = ~ machine)
    emmeans(fibsub, pairwise ~ model | machine, adjust = "none")

<a id="p014-b008"></a>

<!-- p014-b008 -->
# Permuting factor levels...
    str(v.c.g)
    str(permute_levels(v.c.g, "cyl", c(2,3,1)))

<a id="p014-b009"></a>

<!-- p014-b009 -->
contrast               Contrasts and linear functions of EMMs

<a id="p014-b010"></a>

<!-- p014-b010 -->
Description

<a id="p014-b011"></a>

<!-- p014-b011 -->
These methods provide for follow-up analyses of emmGrid objects: Contrasts, pairwise compar-
     isons, tests, and confidence intervals. They may also be used to compute arbitrary linear functions
     of predictions or EMMs.

<a id="p014-b012"></a>

<!-- p014-b012 -->
Usage

<a id="p014-b013"></a>

<!-- p014-b013 -->
contrast(object, ...)

<a id="p014-b014"></a>

<!-- p014-b014 -->
## S3 method for class 'emmGrid'
     contrast(object, method = "eff", interaction = FALSE, by,

<a id="p014-b015"></a>

<!-- p014-b015 -->
offset = NULL, scale = NULL, name = "contrast",
        options = get_emm_option("contrast"), type, adjust, simple,
        combine = FALSE, ratios = TRUE, parens, enhance.levels = TRUE, wts,
        ...)

<a id="p014-b016"></a>

<!-- p014-b016 -->
## S3 method for class 'emmGrid'
     pairs(x, reverse = FALSE, ...)

<a id="p014-b017"></a>

<!-- p014-b017 -->
## S3 method for class 'emmGrid'
     coef(object, ...)

<a id="p014-b018"></a>

<!-- p014-b018 -->
## S3 method for class 'emmGrid'
     weights(object, ...)

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
contrast            15

<a id="p015-b002"></a>

<!-- p015-b002 -->
Arguments           An object of class emmGrid
     object
     ...            Additional arguments passed to other methods
     method
                    Character value giving the root name of a contrast method (e.g. "pairwise" –
     interaction    see emmc-functions). Alternatively, a function of the same form, or a named
     by             list of coefficients (for a contrast or linear function) that must each conform
                    to the number of results in each by group. In a multi-factor situation, the factor
     offset, scale  levels are combined and treated like a single factor.

<a id="p015-b003"></a>

<!-- p015-b003 -->
name           Character vector, logical value, or list. If this is specified, method is ignored.
     options        See the “Interaction contrasts” section below for details.
     type
     adjust         Character names of variable(s) to be used for “by” groups. The contrasts or
     simple         joint tests will be evaluated separately for each combination of these variables.
     combine        If object was created with by groups, those are used unless overridden. Use by
     ratios         = NULL to use no by groups at all.

<a id="p015-b004"></a>

<!-- p015-b004 -->
parens         Numeric vectors of the same length as each by group. The scale values, if
                    supplied, multiply their respective linear estimates, and any offset values are
                    added. Scalar values are also allowed. (These arguments are ignored when
                    interaction is specified.)

<a id="p015-b005"></a>

<!-- p015-b005 -->
Character name to use to override the default label for contrasts used in table
                    headings or subsequent contrasts of the returned object.

<a id="p015-b006"></a>

<!-- p015-b006 -->
If non-NULL, a named list of arguments to pass to update.emmGrid, just after
                    the object is constructed.

<a id="p015-b007"></a>

<!-- p015-b007 -->
Character: prediction type (e.g., "response") – added to options

<a id="p015-b008"></a>

<!-- p015-b008 -->
Character: adjustment method (e.g., "bonferroni") – added to options

<a id="p015-b009"></a>

<!-- p015-b009 -->
Character vector or list: Specify the factor(s) not in by, or a list thereof. See the
                    section below on simple contrasts.

<a id="p015-b010"></a>

<!-- p015-b010 -->
Logical value that determines what is returned when simple is a list. See the
                    section on simple contrasts.

<a id="p015-b011"></a>

<!-- p015-b011 -->
Logical value determining how log and logit transforms are handled. These
                    transformations are exceptional cases in that there is a valid way to back-transform
                    contrasts: differences of logs are logs of ratios, and differences of logits are odds
                    ratios. If ratios = TRUE and summarized with type = "response", contrast
                    results are back-transformed to ratios whenever we have true contrasts (coef-
                    ficients sum to zero). For other transformations, there is no natural way to
                    back-transform contrasts, so even when summarized with type = "response",
                    contrasts are computed and displayed on the linear-predictor scale. Similarly,
                    if ratios = FALSE, log and logit transforms are treated in the same way as any
                    other transformation.

<a id="p015-b012"></a>

<!-- p015-b012 -->
character or NULL. If a character value, the labels for levels being contrasted
                    are parenthesized if they match the regular expression in parens[1] (via grep).
                    The default is emm_option("parens"). Optionally, parens may contain second
                    and third elements specifying what to use for left and right parentheses (default
                    "(" and ")"). Specify parens = NULL or parens = "a^" (which won’t match
                    anything) to disable all parenthesization.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16                  contrast

<a id="p016-b002"></a>

<!-- p016-b002 -->
enhance.levels  character or logical. If character, the levels of the named factors that are con-

<a id="p016-b003"></a>

<!-- p016-b003 -->
wts             trasted are enhanced by appending the name of the factor; e.g., if a factor
    x               named "trt" has levels A and B, a trt comparison is labeled trtA - trtB. If
    reverse         enhance.levels is logical, then if TRUE (the default), only factors with numeric
                    levels are enhanced; and of course if FALSE, no levels are enhanced. The levels
                    of by variables are not enhanced, and any names of factors that don’t exist are

<a id="p016-b004"></a>

<!-- p016-b004 -->
silently ignored. To enhance the labels beyond what is done here, change them
                    directly via levels<-.

<a id="p016-b005"></a>

<!-- p016-b005 -->
The wts argument for some contrast methods. You should omit this argument
                    unless you want unequal wts. Otherwise we recommend specifying wts = NA
                    which instructs that wts be obtained from object, separately for each by group.
                    If numerical wts are specified, they must conform to the number of levels in
                    each by group, and those same weights are used in each group.

<a id="p016-b006"></a>

<!-- p016-b006 -->
An emmGrid object

<a id="p016-b007"></a>

<!-- p016-b007 -->
Logical value - determines whether to use "pairwise" (if TRUE) or "revpairwise"
                    (if FALSE).

<a id="p016-b008"></a>

<!-- p016-b008 -->
Value

<a id="p016-b009"></a>

<!-- p016-b009 -->
contrast and pairs return an object of class emmGrid. Its grid will correspond to the levels of the
     contrasts and any by variables. The exception is that an emm_list object is returned if simple is a
     list and combine is FALSE.

<a id="p016-b010"></a>

<!-- p016-b010 -->
coef returns a data.frame containing the "parent" object’s grid, along with columns named c.1,
     c.2, ... containing the contrast coefficients used to produce the linear functions embodied in the
     object. coef() only returns coefficients if object is the result of a call to contrast(), and the
     parent object is the object that was handed to contrast. This is most useful for understanding
     interaction contrasts.

<a id="p016-b011"></a>

<!-- p016-b011 -->
weights returns the weights stored for each row of object, or a vector of 1s if no weights are
     saved.

<a id="p016-b012"></a>

<!-- p016-b012 -->
Pairs method

<a id="p016-b013"></a>

<!-- p016-b013 -->
The call pairs(object) is equivalent to contrast(object, method = "pairwise"); and pairs(object,
     reverse = TRUE) is the same as contrast(object, method = "revpairwise").

<a id="p016-b014"></a>

<!-- p016-b014 -->
Interaction contrasts

<a id="p016-b015"></a>

<!-- p016-b015 -->
When interaction is specified, interaction contrasts are computed. Specifically contrasts are gen-
     erated for each factor separately, one at a time; and these contrasts are applied to the object (the
     first time around) or to the previous result (subsequently). (Any factors specified in by are skipped.)
     The final result comprises contrasts of contrasts, or, equivalently, products of contrasts for the fac-
     tors involved. Any named elements of interaction are assigned to contrast methods; others are
     assigned in order of appearance in object@levels. The contrast factors in the resulting emmGrid
     object are ordered the same as in interaction.

<a id="p016-b016"></a>

<!-- p016-b016 -->
interaction may be a character vector or list of valid contrast methods (as documented for the
     method argument). If the vector or list is shorter than the number needed, it is recycled. Alterna-
     tively, if the user specifies contrast = TRUE, the contrast specified in method is used for all factors
     involved.

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
contrast                                                                                 17

<a id="p017-b002"></a>

<!-- p017-b002 -->
Simple contrasts

<a id="p017-b003"></a>

<!-- p017-b003 -->
simple is essentially the complement of by: When simple is a character vector, by is set to all the
     factors in the grid except those in simple. If simple is a list, each element is used in turn as simple,
     and assembled in an "emm_list". To generate all simple main effects, use simple = "each" (this
     works unless there actually is a factor named "each"). Note that a non-missing simple will cause
     by to be ignored.

<a id="p017-b004"></a>

<!-- p017-b004 -->
Ordinarily, when simple is a list or "each", the return value is an emm_list object with each entry
     in correspondence with the entries of simple. However, with combine = TRUE, the elements are all
     combined into one family of contrasts in a single emmGrid object using rbind.emmGrid.. In that
     case, the adjust argument sets the adjustment method for the combined set of contrasts.

<a id="p017-b005"></a>

<!-- p017-b005 -->
Note

<a id="p017-b006"></a>

<!-- p017-b006 -->
When object has a nesting structure (this can be seen via str(object)), then any grouping factors
     involved are forced into service as by variables, and the contrasts are thus computed separately in
     each nest. This in turn may lead to an irregular grid in the returned emmGrid object, which may not
     be valid for subsequent emmeans calls.

<a id="p017-b007"></a>

<!-- p017-b007 -->
Examples
      warp.lm <- lm(breaks ~ wool*tension, data = warpbreaks)
      (warp.emm <- emmeans(warp.lm, ~ tension | wool))

<a id="p017-b008"></a>

<!-- p017-b008 -->
contrast(warp.emm, "poly") # inherits 'by = "wool"' from warp.emm

<a id="p017-b009"></a>

<!-- p017-b009 -->
### Custom contrast coefs (we already have wool as 'by' thus 3 means to contrast)
      contrast(warp.emm, list(mid.vs.ends = c(-1,2,-1)/2, lo.vs.hi = c(1,0,-1)))

<a id="p017-b010"></a>

<!-- p017-b010 -->
pairs(warp.emm)

<a id="p017-b011"></a>

<!-- p017-b011 -->
# Effects (dev from mean) of the 6 factor combs, with enhanced levels:
      contrast(warp.emm, "eff", by = NULL,

<a id="p017-b012"></a>

<!-- p017-b012 -->
enhance.levels = c("wool", "tension"))

<a id="p017-b013"></a>

<!-- p017-b013 -->
pairs(warp.emm, simple = "wool") # same as pairs(warp.emm, by = "tension")

<a id="p017-b014"></a>

<!-- p017-b014 -->
# Do all "simple" comparisons, combined into one family
      pairs(warp.emm, simple = "each", combine = TRUE)

<a id="p017-b015"></a>

<!-- p017-b015 -->
## Not run:

<a id="p017-b016"></a>

<!-- p017-b016 -->
## Note that the following are NOT the same:
      contrast(warp.emm, simple = c("wool", "tension"))
      contrast(warp.emm, simple = list("wool", "tension"))
      ## The first generates contrasts for combinations of wool and tension
      ## (same as by = NULL)
      ## The second generates contrasts for wool by tension, and for
      ## tension by wool, respectively.

<a id="p017-b017"></a>

<!-- p017-b017 -->
## End(Not run)

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18                                                                           contrast-methods

<a id="p018-b002"></a>

<!-- p018-b002 -->
# An interaction contrast for tension:wool

<a id="p018-b003"></a>

<!-- p018-b003 -->
tw.emm <- contrast(warp.emm, interaction = c(tension = "poly", wool = "consec"),

<a id="p018-b004"></a>

<!-- p018-b004 -->
by = NULL)

<a id="p018-b005"></a>

<!-- p018-b005 -->
tw.emm  # see the estimates

<a id="p018-b006"></a>

<!-- p018-b006 -->
coef(tw.emm) # see the contrast coefficients

<a id="p018-b007"></a>

<!-- p018-b007 -->
# Use of scale and offset
    # an unusual use of the famous stack-loss data...
    mod <- lm(Water.Temp ~ poly(stack.loss, degree = 2), data = stackloss)
    (emm <- emmeans(mod, "stack.loss", at = list(stack.loss = 10 * (1:4))))
    # Convert results from Celsius to Fahrenheit:
    confint(contrast(emm, "identity", scale = 9/5, offset = 32))

<a id="p018-b008"></a>

<!-- p018-b008 -->
contrast-methods  Contrast families

<a id="p018-b009"></a>

<!-- p018-b009 -->
Description
     Functions with an extension of .emmc provide for named contrast families. One of the standard ones
     documented here may be used, or the user may write such a function.

<a id="p018-b010"></a>

<!-- p018-b010 -->
Usage
     pairwise.emmc(levs, exclude = integer(0), include, ...)

<a id="p018-b011"></a>

<!-- p018-b011 -->
revpairwise.emmc(levs, exclude = integer(0), include, ...)

<a id="p018-b012"></a>

<!-- p018-b012 -->
tukey.emmc(levs, reverse = FALSE, ...)

<a id="p018-b013"></a>

<!-- p018-b013 -->
poly.emmc(levs, max.degree = min(6, k - 1), ...)

<a id="p018-b014"></a>

<!-- p018-b014 -->
opoly.emmc(levs, max.degree = min(6, k - 1), scores, exclude = integer(0),
        include, ...)

<a id="p018-b015"></a>

<!-- p018-b015 -->
trt.vs.ctrl.emmc(levs, ref = 1, reverse = FALSE, exclude = integer(0),
        include, ...)

<a id="p018-b016"></a>

<!-- p018-b016 -->
trt.vs.ctrl1.emmc(levs, ref = 1, ...)

<a id="p018-b017"></a>

<!-- p018-b017 -->
trt.vs.ctrlk.emmc(levs, ref = length(levs), ...)

<a id="p018-b018"></a>

<!-- p018-b018 -->
dunnett.emmc(levs, ref = 1, ...)

<a id="p018-b019"></a>

<!-- p018-b019 -->
eff.emmc(levs, exclude = integer(0), include, wts = rep(1, length(levs)),
        ...)

<a id="p018-b020"></a>

<!-- p018-b020 -->
del.eff.emmc(levs, exclude = integer(0), include, wts = rep(1,

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
contrast-methods                                                          19

<a id="p019-b002"></a>

<!-- p019-b002 -->
length(levs)), ...)
consec.emmc(levs, reverse = FALSE, exclude = integer(0), include, ...)
mean_chg.emmc(levs, reverse = FALSE, exclude = integer(0), include, ...)
helmert.emmc(levs, exclude = integer(0), include, ...)
nrmlz.emmc(levs, family, ...)
wtcon.emmc(levs, wts = rep(1, length(levs)), cmtype = "GrandMean", ...)
identity.emmc(levs, exclude = integer(0), include, ...)

<a id="p019-b003"></a>

<!-- p019-b003 -->
Arguments         Vector of factor levels
     levs
     exclude      integer vector of indices, or character vector of levels to exclude from consider-
                  ation. These levels will receive weight 0 in all contrasts. Character levels must
     include      exactly match elements of levs.
     ...
     reverse      integer or character vector of levels to include (the complement of exclude).
     max.degree   An error will result if the user specifies both exclude and include.
     scores
                  Additional arguments, passed to related methods as appropriate
     ref
                  Logical value to determine the direction of comparisons
     wts
                  Integer specifying the maximum degree of polynomial contrasts
     family
     cmtype       Set of values of length length(levs) over which orthogonal polynomials are
                  computed. The default scores are the consecutive integers seq_along(levs).
                  (If exclude or include are used, the default scores are subsetted accordingly;
                  and if scores is specified, its length must be the same as that of the subsetted
                  levs).

<a id="p019-b004"></a>

<!-- p019-b004 -->
Integer(s) or character(s) specifying which level(s) to use as the reference. Char-
                  acter values must exactly match elements of levs (including any enhancements
                  – see examples)

<a id="p019-b005"></a>

<!-- p019-b005 -->
Optional weights to use with eff.emmc and del.eff.emmc contrasts. These
                  default to equal weights. If exclude or include are specified, wts may be
                  either the same length as levs or the length of the included levels. In the former
                  case, weights for any excluded levels are set to zero. wts has no impact on the
                  results unless there are at least three levels included in the contrast.

<a id="p019-b006"></a>

<!-- p019-b006 -->
name of contrast family to use

<a id="p019-b007"></a>

<!-- p019-b007 -->
the type argument passed to contrMat

<a id="p019-b008"></a>

<!-- p019-b008 -->
Details

<a id="p019-b009"></a>

<!-- p019-b009 -->
Each standard contrast family has a default multiple-testing adjustment as noted below. These
     adjustments are often only approximate; for a more exacting adjustment, use the interfaces provided
     to glht in the multcomp package.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20  contrast-methods

<a id="p020-b002"></a>

<!-- p020-b002 -->
pairwise.emmc, revpairwise.emmc, and tukey.emmc generate contrasts for all pairwise compar-

<a id="p020-b003"></a>

<!-- p020-b003 -->
isons among estimated marginal means at the levels in levs. The distinction is in which direction
    they are subtracted. For factor levels A, B, C, D, pairwise.emmc generates the comparisons A-B,
    A-C, A-D, B-C, B-D, and C-D, whereas revpairwise.emmc generates B-A, C-A, C-B, D-A, D-B,
    and D-C. tukey.emmc invokes pairwise.emmc or revpairwise.emmc depending on reverse. The
    default multiplicity adjustment method is "tukey", which is only approximate when the standard

<a id="p020-b004"></a>

<!-- p020-b004 -->
errors differ.

<a id="p020-b005"></a>

<!-- p020-b005 -->
poly.emmc and opoly.emmc generate orthogonal polynomial contrasts. poly.emmc uses equally-
    spaced factor levels; coefficients are derived from the poly function, but an ad hoc algorithm is used

<a id="p020-b006"></a>

<!-- p020-b006 -->
to scale them to integer coefficients that are (usually) the same as in published tables of orthogonal
    polynomial contrasts. On the other hand, opoly.emmc’s coefficients are always normalized (sum
    of squares equals 1), but allows the user to choose alternate reference points in scores, as in the
    contr.poly function. In both cases, the default multiplicity adjustment method is "none".

<a id="p020-b007"></a>

<!-- p020-b007 -->
trt.vs.ctrl.emmc and its relatives generate contrasts for comparing one level (or the average
    over specified levels) with each of the other levels. The argument ref should be the index(es)
    (not the labels) of the reference level(s). trt.vs.ctrl1.emmc is the same as trt.vs.ctrl.emmc
    with a reference value of 1, and trt.vs.ctrlk.emmc is the same as trt.vs.ctrl with a reference
    value of length(levs). dunnett.emmc is the same as trt.vs.ctrl. The default multiplicity
    adjustment method is "dunnettx", a close approximation to the Dunnett adjustment. Note in all of
    these functions, it is illegal to have any overlap between the ref levels and the exclude levels. If

<a id="p020-b008"></a>

<!-- p020-b008 -->
any is found, an error is thrown.

<a id="p020-b009"></a>

<!-- p020-b009 -->
consec.emmc and mean_chg.emmc are useful for contrasting treatments that occur in sequence. For
    a factor with levels A, B, C, D, consec.emmc generates the comparisons B-A, C-B, and D-C, while
    mean_chg.emmc generates the contrasts (B+C+D)/3 - A, (C+D)/2 - (A+B)/2, and D - (A+B+C)/3.
    With reverse = TRUE, these differences go in the opposite direction.

<a id="p020-b010"></a>

<!-- p020-b010 -->
eff.emmc and del.eff.emmc generate contrasts that compare each level with the average over all
    levels (in eff.emmc) or over all other levels (in del.eff.emmc). These differ only in how they
    are scaled. For a set of k EMMs, del.eff.emmc gives weight 1 to one EMM and weight -1/(k-
    1) to the others, while eff.emmc gives weights (k-1)/k and -1/k respectively, as in subtracting the
    overall EMM from each EMM. The default multiplicity adjustment method is "fdr". This is a
    Bonferroni-based method and is slightly conservative; see p.adjust.

<a id="p020-b011"></a>

<!-- p020-b011 -->
nrmlz.emmc is a wrapper that can be used with any other .emmc function that will normalize the

<a id="p020-b012"></a>

<!-- p020-b012 -->
contrast coefficients so that the sum of its squares equals 1. Just provide the root name of the
    function in family, along with any other arguments to pass to it.

<a id="p020-b013"></a>

<!-- p020-b013 -->
wtcon.emmc generates weighted contrasts based on the function contrMat function in the mult-
    comp package, using the provided type as documented there. If the user provides wts, they have
    to conform to the length of levs; however, if wts is not specified, contrast will fill-in what is re-
    quired, and usually this is safer (especially when by != NULL which usually means that the weights
    are different in each by group).

<a id="p020-b014"></a>

<!-- p020-b014 -->
identity.emmc simply returns the identity matrix (as a data frame), minus any columns specified
    in exclude. It is potentially useful in cases where a contrast function must be specified, but none is

<a id="p020-b015"></a>

<!-- p020-b015 -->
desired.

<a id="p020-b016"></a>

<!-- p020-b016 -->
Value

<a id="p020-b017"></a>

<!-- p020-b017 -->
A data.frame, each column containing contrast coefficients for levs. The "desc" attribute is used
     to label the results in emmeans, and the "adjust" attribute gives the default adjustment method for

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
contrast-methods                                                                        21

<a id="p021-b002"></a>

<!-- p021-b002 -->
multiplicity.

<a id="p021-b003"></a>

<!-- p021-b003 -->
Note

<a id="p021-b004"></a>

<!-- p021-b004 -->
Caution is needed in cases where the user alters the ordering of results (e.g., using the the "[...]"
     operator), because the contrasts generated depend on the order of the levels provided. For example,
     suppose trt.vs.ctrl1 contrasts are applied to two by groups with levels ordered (Ctrl, T1, T2)
     and (T1, T2, Ctrl) respectively, then the contrasts generated will be for (T1 - Ctrl, T2 - Ctrl) in the
     first group and (T2 - T1, Ctrl - T1) in the second group, because the first level in each group is used
     as the reference level.

<a id="p021-b005"></a>

<!-- p021-b005 -->
Examples

<a id="p021-b006"></a>

<!-- p021-b006 -->
warp.lm <- lm(breaks ~ wool*tension, data = warpbreaks)
      warp.emm <- emmeans(warp.lm, ~ tension | wool)
      contrast(warp.emm, "poly")
      contrast(warp.emm, "trt.vs.ctrl", ref = "M")
      ## Not run:
      ## Same when enhanced labeling is used:
      contrast(warp.emm, "trt.vs.ctrl",

<a id="p021-b007"></a>

<!-- p021-b007 -->
enhance.levels = "tension", ref = "tensionM")
      ## End(Not run)

<a id="p021-b008"></a>

<!-- p021-b008 -->
# Comparisons with grand mean
      contrast(warp.emm, "eff")
      # Comparisons with a weighted grand mean
      contrast(warp.emm, "eff", wts = c(2, 5, 3))

<a id="p021-b009"></a>

<!-- p021-b009 -->
# Compare only low and high tensions
      # Note pairs(emm, ...) calls contrast(emm, "pairwise", ...)
      pairs(warp.emm, exclude = 2)
      # (same results using exclude = "M" or include = c("L","H") or include = c(1,3))

<a id="p021-b010"></a>

<!-- p021-b010 -->
# Same contrasts as above but with normalized contrast coefficients
      contrast(warp.emm, "nrmlz", family = "pairwise", include = c(1, 3))

<a id="p021-b011"></a>

<!-- p021-b011 -->
### Setting up a custom contrast function
      revhelmert.emmc <- function(levs, ...) {

<a id="p021-b012"></a>

<!-- p021-b012 -->
M <- as.data.frame(contr.helmert(levs)[rev(seq_along(levs)), ])
            names(M) <- paste(rev(levs)[-1],"vs later")
            attr(M, "desc") <- "reverse Helmert contrasts"
            M
      }
      contrast(warp.emm, "revhelmert")

<a id="p021-b013"></a>

<!-- p021-b013 -->
## Not run:
      # See what is used for polynomial contrasts with 6 levels
      emmeans:::poly.emmc(1:6)

<a id="p021-b014"></a>

<!-- p021-b014 -->
## End(Not run)

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22                                                                        eff_size

<a id="p022-b002"></a>

<!-- p022-b002 -->
eff_size  Calculate Cohen effect sizes and confidence bounds thereof

<a id="p022-b003"></a>

<!-- p022-b003 -->
Description

<a id="p022-b004"></a>

<!-- p022-b004 -->
Standardized effect sizes are typically calculated using pairwise differences of estimates, divided
     by the SD of the population providing the context for those effects. This function calculates effect
     sizes from an emmGrid object, and confidence intervals for them, accounting for uncertainty in both
     the estimated effects and the population SD.

<a id="p022-b005"></a>

<!-- p022-b005 -->
Usage
     eff_size(object, sigma, edf, method = "pairwise", ...)

<a id="p022-b006"></a>

<!-- p022-b006 -->
Arguments     an emmGrid object, typically one defining the EMMs to be contrasted. If instead,
     object   class(object) == "emm_list", such as is produced by emmeans(model, pairwise
              ~ treatment), a message is displayed; the contrasts already therein are used;
     sigma    and method is replaced by "identity".
     edf
              numeric scalar, value of the population SD.
     method
     ...      numeric scalar that specifies the equivalent degrees of freedom for the sigma.
              This is a way of specifying the uncertainty in sigma, in that we regard our es-
              timate of sigma^2 as being proportional to a chi-square random variable with
              edf degrees of freedom. (edf should not be confused with the df argument that
              may be passed via ... to specify the degrees of freedom to use in t statistics and
              confidence intervals.)

<a id="p022-b007"></a>

<!-- p022-b007 -->
the contrast method to use to define the effects. This is passed to contrast after
              the elements of object are scaled.

<a id="p022-b008"></a>

<!-- p022-b008 -->
Additional arguments passed to contrast

<a id="p022-b009"></a>

<!-- p022-b009 -->
Details

<a id="p022-b010"></a>

<!-- p022-b010 -->
Any by variables specified in object will remain in force in the returned effects, unless overridden
     in the optional arguments.

<a id="p022-b011"></a>

<!-- p022-b011 -->
For models having a single random effect, such as those fitted using lm; in that case, the stats::sigma
     and stats::df.residual functions may be useful for specifying sigma and edf. For models with
     more than one random effect, sigma may be based on some combination of the random-effect vari-
     ances.

<a id="p022-b012"></a>

<!-- p022-b012 -->
Specifying edf can be rather unintuitive but is also relatively uncritical; but the smaller the value,
     the wider the confidence intervals for effect size. The value of sqrt(2/edf) can be interpreted as
     the relative accuracy of sigma; for example, with edf = 50, (2/50) = 0.2, meaning that sigma is
     accurate to plus or minus 20 percent. Note in an example below, we tried two different edf values
     as kind of a bracketing/sensitivity-analysis strategy. A value of Inf is allowable, in which case you
     are assuming that sigma is known exactly. Obviously, this narrows the confidence intervals for the
     effect sizes – unrealistically if in fact sigma is unknown.

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
eff_size                                                                                 23

<a id="p023-b002"></a>

<!-- p023-b002 -->
Value
     an emmGrid object containing the effect sizes

<a id="p023-b003"></a>

<!-- p023-b003 -->
Computation

<a id="p023-b004"></a>

<!-- p023-b004 -->
This function uses calls to regrid to put the estimated marginal means (EMMs) on the log scale.
     Then an extra element is added to this grid for the log of sigma and its standard error (where
     we assume that sigma is uncorrelated with the log EMMs). Then a call to contrast subtracts
     log{sigma} from each of the log EMMs, yielding values of log(EMM/sigma). Finally, the results
     are re-gridded back to the original scale and the desired contrasts are computed using method. In
     the log-scaling part, we actually rescale the absolute values and keep track of the signs.

<a id="p023-b005"></a>

<!-- p023-b005 -->
Note

<a id="p023-b006"></a>

<!-- p023-b006 -->
The effects are always computed on the scale of the linear-predictor; any response transformation
     or link function is completely ignored. If you wish to base the effect sizes on the response scale, it
     is not enough to replace object with regrid(object), because this back-transformation changes
     the SD required to compute effect sizes.

<a id="p023-b007"></a>

<!-- p023-b007 -->
Paired data: Be careful with paired-data situations, where Cohen’s d is typically referenced to the
     SD of the paired differences rather than the residual SD. You may need to enlarge sigma by a factor
     of sqrt(2) to obtain comparable results with other software.

<a id="p023-b008"></a>

<!-- p023-b008 -->
Disclaimer: There is substantial disagreement among practitioners on what is the appropriate
     sigma to use in computing effect sizes; or, indeed, whether any effect-size measure is appropri-
     ate for some situations. The user is completely responsible for specifying appropriate parameters
     (or for failing to do so).

<a id="p023-b009"></a>

<!-- p023-b009 -->
Cohen effect sizes do not even exist for generalized linear models or other models lacking an addi-
     tive residual error term.

<a id="p023-b010"></a>

<!-- p023-b010 -->
The examples here illustrate a sobering message that effect sizes are often not nearly as accurate as
     you may think.

<a id="p023-b011"></a>

<!-- p023-b011 -->
Examples
      fiber.lm <- lm(strength ~ diameter + machine, data = fiber)

<a id="p023-b012"></a>

<!-- p023-b012 -->
emm <- emmeans(fiber.lm, "machine")
      eff_size(emm, sigma = sigma(fiber.lm), edf = df.residual(fiber.lm))

<a id="p023-b013"></a>

<!-- p023-b013 -->
# or equivalently:
      eff_size(pairs(emm), sigma(fiber.lm), df.residual(fiber.lm), method = "identity")

<a id="p023-b014"></a>

<!-- p023-b014 -->
### Mixed model example:
if (require(nlme)) withAutoprint({

<a id="p023-b015"></a>

<!-- p023-b015 -->
Oats.lme <- lme(yield ~ Variety + factor(nitro),
                           random = ~ 1 | Block / Variety,
                           data = Oats)

<a id="p023-b016"></a>

<!-- p023-b016 -->
# Combine variance estimates
   VarCorr(Oats.lme)
   (totSD <- sqrt(214.4724 + 109.6931 + 162.5590))

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24                                                                            emm

<a id="p024-b002"></a>

<!-- p024-b002 -->
# I figure edf is somewhere between 5 (Blocks df) and 51 (Resid df)
         emmV <- emmeans(Oats.lme, ~ Variety)
         eff_size(emmV, sigma = totSD, edf = 5)
         eff_size(emmV, sigma = totSD, edf = 51)
      }, spaced = TRUE)

<a id="p024-b003"></a>

<!-- p024-b003 -->
emm          Support for multcomp::glht

<a id="p024-b004"></a>

<!-- p024-b004 -->
Description

<a id="p024-b005"></a>

<!-- p024-b005 -->
These functions and methods provide an interface between emmeans and the multcomp::glht
     function for simultaneous inference provided by the multcomp package.

<a id="p024-b006"></a>

<!-- p024-b006 -->
Usage
     emm(...)

<a id="p024-b007"></a>

<!-- p024-b007 -->
as.glht(object, ...)

<a id="p024-b008"></a>

<!-- p024-b008 -->
## S3 method for class 'emmGrid'
     as.glht(object, ...)

<a id="p024-b009"></a>

<!-- p024-b009 -->
Arguments    In emm, the specs, by, and contr arguments you would normally supply to
     ...     emmeans. Only specs is required. Otherwise, arguments are passed to other
             methods. You may also include a which argument; see Details.
     object
             An object of class emmGrid or emm_list

<a id="p024-b010"></a>

<!-- p024-b010 -->
Value

<a id="p024-b011"></a>

<!-- p024-b011 -->
emm returns an object of an intermediate class for which there is a multcomp::glht method.
     as.glht returns an object of class glht or glht_list according to whether object is of class
     emmGrid or emm_list. See Details below for more on glht_lists.

<a id="p024-b012"></a>

<!-- p024-b012 -->
Details for emm

<a id="p024-b013"></a>

<!-- p024-b013 -->
emm is meant to be called only from "glht" as its second (linfct) argument. It works similarly to
     multcomp::mcp, except with specs (and optionally by and contr arguments) provided as in a call
     to emmeans.

<a id="p024-b014"></a>

<!-- p024-b014 -->
If the specifications in ... would result in a list (i.e., an emm_list object), then by default, only the
     last element of that list is passed to glht. However, if ... contains a which argument consisting
     of integer values, the list elements with those indexes are selected and combined and passed on
     to glht. No checking is done on whether the indexes are valid, and the keyword which must be
     spelled-out.

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
emmeans                                                                              25

<a id="p025-b002"></a>

<!-- p025-b002 -->
Details for as.glht

<a id="p025-b003"></a>

<!-- p025-b003 -->
When no by variable is in force, we obtain a glht object; otherwise it is a glht_list. The latter
     is defined in emmeans, not multcomp, and is simply a list of glht objects. Appropriate con-
     venience methods coef, confint, plot, summary, and vcov are provided, which simply apply the
     corresponding glht methods to each member.

<a id="p025-b004"></a>

<!-- p025-b004 -->
Note

<a id="p025-b005"></a>

<!-- p025-b005 -->
The multivariate-t routines used by glht require that all estimates in the family have the same
     integer degrees of freedom. In cases where that is not true, a message is displayed that shows what
     df is used. The user may override this via the df argument.

<a id="p025-b006"></a>

<!-- p025-b006 -->
Examples

<a id="p025-b007"></a>

<!-- p025-b007 -->
if (require(multcomp, quietly = TRUE))
            emm_example("glht-multcomp")
            # Use emm_example("glht-multcomp", list = TRUE) # to see just the code

<a id="p025-b008"></a>

<!-- p025-b008 -->
emmeans      Estimated marginal means (Least-squares means)

<a id="p025-b009"></a>

<!-- p025-b009 -->
Description

<a id="p025-b010"></a>

<!-- p025-b010 -->
Compute estimated marginal means (EMMs) for specified factors or factor combinations in a linear
     model; and optionally, comparisons or contrasts among them. EMMs are also known as least-
     squares means.

<a id="p025-b011"></a>

<!-- p025-b011 -->
Usage

<a id="p025-b012"></a>

<!-- p025-b012 -->
emmeans(object, specs, by = NULL, fac.reduce = function(coefs) apply(coefs,
        2, mean), contr, options = get_emm_option("emmeans"), weights, offset, ...,
        tran)

<a id="p025-b013"></a>

<!-- p025-b013 -->
Arguments    An object of class emmGrid; or a fitted model object that is supported, such as
     object  the result of a call to lm or lmer. Many fitted-model objects are supported; see
     specs   vignette("models", "emmeans") for details.

<a id="p025-b014"></a>

<!-- p025-b014 -->
by      A character vector specifying the names of the predictors over which EMMs
             are desired. specs may also be a formula or a list (optionally named) of valid
             specs. Use of formulas is described in the Overview section below. Specifying
             . as the only factor name creates a list of specifications for all model terms.

<a id="p025-b015"></a>

<!-- p025-b015 -->
Note: We recommend against using two-sided formulas; see the note below for
             contr.

<a id="p025-b016"></a>

<!-- p025-b016 -->
A character vector specifying the names of predictors to condition on.

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26                                                                                                   emmeans
     fac.reduce
                 A function that combines the rows of a matrix into a single vector. This imple-
     contr       ments the “marginal averaging” aspect of EMMs. The default is the mean of
     options     the rows. Typically if it is overridden, it would be some kind of weighted mean
     weights     of the rows. If fac.reduce is nonlinear, bizarre results are likely, and EMMs
                 will not be interpretable. NOTE: If the weights argument is non-missing,
     offset      fac.reduce is ignored.
     ...
                 A character value or list specifying contrasts to be added. See contrast.
     tran        Note: contr is ignored when specs is a formula. Note 2:: We recommend
                 against using this argument; obtaining means and obtaining contrasts are two
                 different things, and it is best to do them in separate steps, using the contrast
                 function for the contrasts.

<a id="p026-b002"></a>

<!-- p026-b002 -->
If non-NULL, a named list of arguments to pass to update.emmGrid, just after
                 the object is constructed. (Options may also be included in ...; see the ‘options’
                 section below.)

<a id="p026-b003"></a>

<!-- p026-b003 -->
Character value, numeric vector, or numeric matrix specifying weights to use
                 in averaging predictions. See “Weights” section below. Also, if object is not
                 already a reference grid, weights (if it is character) is passed to ref_grid as
                 wt.nuis in case nuisance factors are specified. We can override this by spec-
                 ifying wt.nuis explicitly. This more-or-less makes the weighting of nuisance
                 factors consistent with that of primary factors.

<a id="p026-b004"></a>

<!-- p026-b004 -->
Numeric vector or scalar. If specified, this adds an offset to the predictions,
                 or overrides any offset in the model or its reference grid. If a vector of length
                 differing from the number of rows in the result, it is subsetted or cyclically
                 recycled.

<a id="p026-b005"></a>

<!-- p026-b005 -->
When object is not already a "emmGrid" object, these arguments are passed to
                 ref_grid. Common examples are at, cov.reduce, data, type, regrid, df,
                 nesting, and vcov.. Model-type-specific options (see vignette("models",
                 "emmeans")), commonly mode, may be used here as well. In addition, if the
                 model formula contains references to variables that are not predictors, you must
                 provide a params argument with a list of their names. These arguments may
                 also be used in lieu of options. See the ‘Options’ section below.

<a id="p026-b006"></a>

<!-- p026-b006 -->
Placeholder to prevent it from being included in .... If non-missing, it is added
                 to ‘options‘. See the ‘Options’ section.

<a id="p026-b007"></a>

<!-- p026-b007 -->
Details

<a id="p026-b008"></a>

<!-- p026-b008 -->
Users should also consult the documentation for ref_grid, because many important options for
     EMMs are implemented there, via the ... argument.

<a id="p026-b009"></a>

<!-- p026-b009 -->
Value

<a id="p026-b010"></a>

<!-- p026-b010 -->
When specs is a character vector or one-sided formula, an object of class "emmGrid". A num-
     ber of methods are provided for further analysis, including summary.emmGrid, confint.emmGrid,
     test.emmGrid, contrast.emmGrid, and pairs.emmGrid. When specs is a list or a formula
     having a left-hand side, the return value is an emm_list object, which is simply a list of emmGrid
     objects.

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
emmeans  27

<a id="p027-b002"></a>

<!-- p027-b002 -->
Overview

<a id="p027-b003"></a>

<!-- p027-b003 -->
Estimated marginal means or EMMs (sometimes called least-squares means) are predictions from
     a linear model over a reference grid; or marginal averages thereof. The ref_grid function identi-
     fies/creates the reference grid upon which emmeans is based.

<a id="p027-b004"></a>

<!-- p027-b004 -->
For those who prefer the terms “least-squares means” or “predicted marginal means”, functions
     lsmeans and pmmeans are provided as wrappers. See wrappers.

<a id="p027-b005"></a>

<!-- p027-b005 -->
If specs is a formula, it should be of the form ~ specs, ~ specs | by, contr ~ specs, or contr ~
     specs | by. The formula is parsed and the variables therein are used as the arguments specs, by,
     and contr as indicated. The left-hand side is optional (and we don’t recommend it), but if specified
     it should be the name of a contrast family (e.g., pairwise). Operators like * or : are needed in the
     formula to delineate names, but otherwise are ignored.

<a id="p027-b006"></a>

<!-- p027-b006 -->
We now also allow using . in specs. If this is done, we run joint_tests on the side to determine
     all relevant model terms, then replace specs with a corresponding list of specifications. This is a
     convenience, but it can create a sizeable emm_list object and it is coded rather inefficiently. While
     it is permissible to include contrasts via a contr argument or formula left-hand-side, we recommend
     instead doing this in a follow-up test with contrast.emm_list. Caution: In models with nested
     fixed effects, using . creates results where nested factors interact with nesting factors; in those
     cases, any contrasts you specify will go across nests, which is likely not what is desired.

<a id="p027-b007"></a>

<!-- p027-b007 -->
In the special case where the mean (or weighted mean) of all the predictions is desired, specify
     specs as ~ 1 or "1".

<a id="p027-b008"></a>

<!-- p027-b008 -->
A number of standard contrast families are provided. They can be identified as functions having
     names ending in .emmc – see the documentation for emmc-functions for details – including how
     to write your own .emmc function for custom contrasts.

<a id="p027-b009"></a>

<!-- p027-b009 -->
Weights

<a id="p027-b010"></a>

<!-- p027-b010 -->
If weights is a vector, its length must equal the number of predictions to be averaged to obtain each
     EMM. If a matrix, each row of the matrix is used in turn, wrapping back to the first row as needed.
     When in doubt about what is being averaged (or how many), first call emmeans with weights =
     "show.levels".
     If weights is a string, it should partially match one of the following:

<a id="p027-b011"></a>

<!-- p027-b011 -->
"equal" Use an equally weighted average.
     "proportional" Weight in proportion to the frequencies (in the original data) of the factor com-

<a id="p027-b012"></a>

<!-- p027-b012 -->
binations that are averaged over.
     "outer" Weight in proportion to each individual factor’s marginal frequencies. Thus, the weights

<a id="p027-b013"></a>

<!-- p027-b013 -->
for a combination of factors are the outer product of the one-factor margins
     "cells" Weight according to the frequencies of the cells being averaged.
     "flat" Give equal weight to all cells with data, and ignore empty cells.
     "show.levels" This is a convenience feature for understanding what is being averaged over. In-

<a id="p027-b014"></a>

<!-- p027-b014 -->
stead of a table of EMMs, this causes the function to return a table showing the levels that are
            averaged over, in the order that they appear.

<a id="p027-b015"></a>

<!-- p027-b015 -->
Outer weights are like the ’expected’ counts in a chi-square test of independence, and will yield
     the same results as those obtained by proportional averaging with one factor at a time. All except

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28                                                                emmeans

<a id="p028-b002"></a>

<!-- p028-b002 -->
"cells" uses the same set of weights for each mean. In a model where the predicted values are
    the cell means, cell weights will yield the raw averages of the data for the factors involved. Using
    "flat" is similar to "cells", except nonempty cells are weighted equally and empty cells are
    ignored.

<a id="p028-b003"></a>

<!-- p028-b003 -->
Counterfactuals

<a id="p028-b004"></a>

<!-- p028-b004 -->
Counterfactual reference grids (see the documentation for ref_grid) contain pairs of imputed and
     actual factor levels, and are handled in a special way. For starters, the weights argument is ignored
     and we always use "cells" weights. Our understanding is that if factors A, B are specified as coun-
     terfactuals, the marginal means for A should still be the same as if A were the only counterfactual.
     Accordingly, in computing these marginal means, we exclude all cases where B != actual_B, be-
     cause if A were the only counterfactual, B will stay at its actual level. We also take special pains

<a id="p028-b005"></a>

<!-- p028-b005 -->
to "remember" information about actual and imputed levels of counterfactuals so that appropriate
     results are obtained when emmeans is applied to a previous emmeans result.

<a id="p028-b006"></a>

<!-- p028-b006 -->
Offsets

<a id="p028-b007"></a>

<!-- p028-b007 -->
Unlike in ref_grid, an offset need not be scalar. If not enough values are supplied, they are
     cyclically recycled. For a vector of offsets, it is important to understand that the ordering of results
     goes with the first name in specs varying fastest. If there are any by factors, those vary slower
     than all the primary ones, but the first by variable varies the fastest within that hierarchy. See the
     examples.

<a id="p028-b008"></a>

<!-- p028-b008 -->
Options and ...

<a id="p028-b009"></a>

<!-- p028-b009 -->
Arguments that could go in options may instead be included in ..., typically, arguments such as
     type, infer, etc. that in essence are passed to summary.emmGrid. Arguments in both places are
     overridden by the ones in ....

<a id="p028-b010"></a>

<!-- p028-b010 -->
There is a danger that ... arguments could partially match those used by both ref_grid and
     update.emmGrid, creating a conflict. If these occur, usually they can be resolved by providing
     complete (or at least longer) argument names; or by isolating non-ref_grid arguments in options;
     or by calling ref_grid separately and passing the result as object. See a not-run example below.

<a id="p028-b011"></a>

<!-- p028-b011 -->
Also, when specs is a two-sided formula, or contr is specified, there is potential confusion con-
     cerning which ... arguments apply to the means, and which to the contrasts. When such confusion
     is possible, we suggest doing things separately (a call to emmeans with no contrasts, followed by a
     call to contrast). We treat adjust as a special case: it is applied to the emmeans results only if
     there are no contrasts specified, otherwise it is passed only to contrast.

<a id="p028-b012"></a>

<!-- p028-b012 -->
See Also
     ref_grid, contrast, vignette("models", "emmeans")

<a id="p028-b013"></a>

<!-- p028-b013 -->
Examples

<a id="p028-b014"></a>

<!-- p028-b014 -->
warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      emmeans (warp.lm, ~ wool | tension)
      # or equivalently emmeans(warp.lm, "wool", by = "tension")

<a id="page-029"></a>

## PDF page 29

<a id="p029-b001"></a>

<!-- p029-b001 -->
emmGrid-class                                                               29

<a id="p029-b002"></a>

<!-- p029-b002 -->
# 'adjust' argument ignored in emmeans, passed to contrast part...
emmeans (warp.lm, poly ~ tension | wool, adjust = "sidak")

<a id="p029-b003"></a>

<!-- p029-b003 -->
# 'adjust' argument NOT ignored ...
emmeans (warp.lm, ~ tension | wool, adjust = "sidak")

<a id="p029-b004"></a>

<!-- p029-b004 -->
# Get all sets of EMMs for this model
( allsets <- emmeans(warp.lm, ".") )
contrast(allsets, "eff") # all effects

<a id="p029-b005"></a>

<!-- p029-b005 -->
## Not run:
   ### Offsets: Consider a silly example:
   emmeans(warp.lm, ~ tension | wool, offset = c(17, 23, 47)) @ grid
   # note that offsets are recycled so that each level of tension receives
   # the same offset for each wool.
   # But using the same offsets with ~ wool | tension will probably not
   # be what you want because the ordering of combinations is different.

<a id="p029-b006"></a>

<!-- p029-b006 -->
## End(Not run)

<a id="p029-b007"></a>

<!-- p029-b007 -->
emmGrid-class  The emmGrid class

<a id="p029-b008"></a>

<!-- p029-b008 -->
Description

<a id="p029-b009"></a>

<!-- p029-b009 -->
The emmGrid class encapsulates linear functions of regression parameters, defined over a grid of pre-
     dictors. This includes reference grids and grids of marginal means thereof (aka estimated marginal
     means). Objects of class ‘emmGrid‘ may be used independently of the underlying model object.
     Instances are created primarily by ref_grid and emmeans, and several related functions.

<a id="p029-b010"></a>

<!-- p029-b010 -->
Slots

<a id="p029-b011"></a>

<!-- p029-b011 -->
model.info list. Contains the elements call (the call that produced the model), terms (its terms
            object), and xlev (factor-level information)

<a id="p029-b012"></a>

<!-- p029-b012 -->
roles list. Contains at least the elements predictors, responses, and multresp. Each is a
            character vector of names of these variables.

<a id="p029-b013"></a>

<!-- p029-b013 -->
grid data.frame. Contains the combinations of the variables that define the reference grid. In
            addition, there is an auxiliary column named ".wgt." holding the observed frequencies or
            weights for each factor combination (excluding covariates). If the model has one or more
            offset() calls, there is an another auxiliary column named ".offset.". Auxiliary columns
            are not considered part of the reference grid. (However, any variables included in offset calls
            are in the reference grid.)

<a id="p029-b014"></a>

<!-- p029-b014 -->
levels list. Each entry is a character vector with the distinct levels of each variable in the reference
            grid. Note that grid is obtained by applying the function expand.grid to this list

<a id="p029-b015"></a>

<!-- p029-b015 -->
matlevs list. Like levels but has the levels of any matrices in the original dataset. Matrix columns
            are always concatenated and treated as a single variable for purposes of the reference grid

<a id="page-030"></a>

## PDF page 30

<a id="p030-b001"></a>

<!-- p030-b001 -->
30                                                               emmip

<a id="p030-b002"></a>

<!-- p030-b002 -->
linfct matrix. Each row consists of the linear function of the regression coefficients for predicting
          its corresponding element of the reference grid. The rows of this matrix go in one-to-one
          correspondence with the rows of grid, and the columns with elements of bhat.

<a id="p030-b003"></a>

<!-- p030-b003 -->
bhat numeric. The regression coefficients. If there is a multivariate response, the matrix of coef-
          ficients is flattened to a single vector, and linfct and V redefined appropriately. Important:
          bhat must include any NA values produced as a result of collinearity in the predictors. These
          are taken care of later in the estimability check.

<a id="p030-b004"></a>

<!-- p030-b004 -->
nbasis matrix. The basis for the non-estimable functions of the regression coefficients. Every
          EMM will correspond to a linear combination of rows of linfct, and that result must be
          orthogonal to all the columns of nbasis in order to be estimable. If everything is estimable,
          nbasis should be a 1 x 1 matrix of NA.

<a id="p030-b005"></a>

<!-- p030-b005 -->
V matrix. The symmetric variance-covariance matrix of bhat

<a id="p030-b006"></a>

<!-- p030-b006 -->
dffun function having two arguments. dffun(k, dfargs) should return the degrees of freedom
          for the linear function sum(k*bhat), or NA if unavailable

<a id="p030-b007"></a>

<!-- p030-b007 -->
dfargs list. Used to hold any additional information needed by dffun.

<a id="p030-b008"></a>

<!-- p030-b008 -->
misc list. Additional information used by methods. These include at least the following: estName
          (the label for the estimates of linear functions), and the default values of infer, level, and
          adjust to be used in the summary.emmGrid method. Elements in this slot may be modified if
          desired using the update.emmGrid method.

<a id="p030-b009"></a>

<!-- p030-b009 -->
post.beta matrix. A sample from the posterior distribution of the regression coefficients, if
          MCMC methods were used; or a 1 x 1 matrix of NA otherwise. When it is non-trivial, the
          as.mcmc.emmGrid method returns post.beta %*% t(linfct), which is a sample from the
          posterior distribution of the EMMs.

<a id="p030-b010"></a>

<!-- p030-b010 -->
Methods

<a id="p030-b011"></a>

<!-- p030-b011 -->
All methods for these objects are S3 methods except for show. They include [.emmGrid, as.glht.emmGrid,
     as.mcmc.emmGrid, as.mcmc.list.emmGrid (see coda), cld.emmGrid (see multcomp), coef.emmGrid,
     confint.emmGrid, contrast.emmGrid, pairs.emmGrid, plot.emmGrid, predict.emmGrid, print.emmGrid,
     rbind.emmGrid, show.emmGrid, str.emmGrid, summary.emmGrid, test.emmGrid, update.emmGrid,
     vcov.emmGrid, and xtable.emmGrid

<a id="p030-b012"></a>

<!-- p030-b012 -->
emmip  Interaction-style plots for estimated marginal means

<a id="p030-b013"></a>

<!-- p030-b013 -->
Description
     Creates an interaction plot of EMMs based on a fitted model and a simple formula specification.

<a id="p030-b014"></a>

<!-- p030-b014 -->
Usage
     emmip(object, formula, ...)

<a id="p030-b015"></a>

<!-- p030-b015 -->
## Default S3 method:
     emmip(object, formula, type, CIs = FALSE, PIs = FALSE,

<a id="page-031"></a>

## PDF page 31

<a id="p031-b001"></a>

<!-- p031-b001 -->
emmip                                                                       31

<a id="p031-b002"></a>

<!-- p031-b002 -->
style, engine = get_emm_option("graphics.engine"), plotit = TRUE,
   nesting.order = FALSE, abbr.len = c(0, 0), ...)

<a id="p031-b003"></a>

<!-- p031-b003 -->
emmip_ggplot(emms, style = "factor", dodge = 0.2, xlab = labs$xlab,
   ylab = labs$ylab, tlab = labs$tlab, facetlab = "label_both", scale,
   dotarg = list(shape = "circle"), linearg = list(linetype = "solid"),
   CIarg = list(alpha = 0.4), PIarg = list(alpha = 0.25), col = NULL, ...)

<a id="p031-b004"></a>

<!-- p031-b004 -->
emmip_lattice(emms, style = "factor", xlab = labs$xlab, ylab = labs$ylab,
   tlab = labs$tlab, pch = c(1, 2, 6, 7, 9, 10, 15:20), lty = 1,
   col = NULL, ...)

<a id="p031-b005"></a>

<!-- p031-b005 -->
Arguments     An object of class emmGrid, or a fitted model of a class supported by the em-
     object   means package
     formula
              Formula of the form trace.factors ~ x.factors | by.factors. The EMMs
     ...      are plotted against x.factor for each level of trace.factors. by.factors
     type     is optional, but if present, it determines separate panels. Each element of this
              formula may be a single factor in the model, or a combination of factors using
     CIs      the * operator.
     PIs
              Additional arguments passed to emmeans (when object is not already an emmGrid
     style    object), predict.emmGrid, emmip_ggplot, or emmip_lattice.

<a id="p031-b006"></a>

<!-- p031-b006 -->
engine   As in predict.emmGrid, this determines whether we want to inverse-transform
              the predictions (type = "response") or not (any other choice). The default is
              "link", unless the "predict.type" option is in force; see emm_options. In
              addition, the user may specify type = "scale" to create a transformed scale for
              the vertical axis based on object’s response transformation or link function.

<a id="p031-b007"></a>

<!-- p031-b007 -->
Logical value. If TRUE, confidence intervals (or HPD intervals for Bayesian
              models) are added to the plot (works only with engine = "ggplot").

<a id="p031-b008"></a>

<!-- p031-b008 -->
Logical value. If TRUE, prediction intervals are added to the plot (works only
              with engine = "ggplot"). This is allowed only if the underlying model fam-
              ily is "gaussian". If both CIs and PIs are TRUE, the prediction intervals will
              be somewhat longer, lighter, and thinner than the confidence intervals. Addi-
              tional parameters to predict.emmGrid (e.g., sigma) may be passed via ....
              For Bayesian models, PIs require frequentist = TRUE and a value for sigma.

<a id="p031-b009"></a>

<!-- p031-b009 -->
Optional character value. This has an effect only when the horizontal variable is
              a single numeric variable. If style is unspecified or "numeric", the horizontal
              scale will be numeric and curves are plotted using lines (and no symbols). With
              style = "factor", the horizontal variable is treated as the levels of a factor
              (equally spaced along the horizontal scale), and curves are plotted using lines
              and symbols. When the horizontal variable is character or factor, or a combina-
              tion of more than one predictor, "factor" style is always used.

<a id="p031-b010"></a>

<!-- p031-b010 -->
Character value matching "ggplot" (default), "lattice", or "none". The
              graphics engine to be used to produce the plot. These require, respectively,
              the ggplot2 or lattice package to be installed. Specifying "none" is equivalent
              to setting plotit = FALSE.

<a id="page-032"></a>

## PDF page 32

<a id="p032-b001"></a>

<!-- p032-b001 -->
32                    emmip

<a id="p032-b002"></a>

<!-- p032-b002 -->
plotit            Logical value. If TRUE, a graphical object is returned; if FALSE, a data.frame is
    nesting.order     returned containing all the values used to construct the plot.
    abbr.len
                      Logical value. If TRUE, factors that are nested are presented in order according
    emms              to their nesting factors, even if those nesting factors are not present in formula.
    dodge             If FALSE, only the variables in formula are used to order the variables.
    xlab, ylab, tlab
    facetlab          Integer vector of length 1 or 2 used to specify that factor levels be abbrevi-
                      ated to the specified lengths, using abbreviate. Any values less than 1 are
    scale             ignored. abbr.len[1] applies to a factor plotted along the horizontal axis, and
                      abbr.len[2] (if present) applies to trace factors (shown in a legend) or by fac-
    dotarg            tors (shown in facet labels).
    linearg
    CIarg, PIarg      A data.frame created by calling emmip with plotit = FALSE. Certain variables
    col               and attributes are expected to exist in this data frame; see the section detailing
                      the rendering functions.
    pch
    lty               Numerical amount passed to ggplot2::position_dodge by which points and
                      intervals are offset so they do not collide.

<a id="p032-b003"></a>

<!-- p032-b003 -->
Character labels for the horizontal axis, vertical axis, and traces (the different
                      curves), respectively. The emmip function generates these automatically and
                      provides therm via the labs attribute, but the user may override these if desired.

<a id="p032-b004"></a>

<!-- p032-b004 -->
Labeller for facets (when by variables are in play). Use "label_value" to show
                      just the factor levels, or "label_both" to show both the factor names and factor
                      levels; "label_context" decides which based on how many by factors there
                      are. See the documentation for ggplot2::labellers.

<a id="p032-b005"></a>

<!-- p032-b005 -->
If not missing, an object of class scales::trans specifying a (usually) nonlin-
                      ear scaling for the vertical axis. For example, scales = scales::log_trans()
                      specifies a logarithmic scale. For fine-tuning purposes, additional arguments to
                      ggplot2::scale_y_continuous may be included in ... .

<a id="p032-b006"></a>

<!-- p032-b006 -->
list of arguments passed to geom_point to customize appearance of points. If
                      this includes shape and it is of length greater than 1, it is interpreted as a shape
                      palette instead.

<a id="p032-b007"></a>

<!-- p032-b007 -->
list of arguments passed to geom_line to customize appearance of lines. If
                      this includes linetype and it is of length greater than 1, it is interpreted as a
                      linetype.

<a id="p032-b008"></a>

<!-- p032-b008 -->
lists of arguments passed to geom_linerange to customize appearance of in-
                      tervals. (Note: the linetype aesthetic defaults to "solid" under the hood)

<a id="p032-b009"></a>

<!-- p032-b009 -->
With emmip_ggplot, this adds color = col (not colour) to all of the *arg lists.
                      This is intended for setting a common color for everything, such as a black-and-
                      white plot. With emmip_lattice, col specifies the colors to use for each group,
                      recycled as needed. If not specified, the default trellis colors are used.

<a id="p032-b010"></a>

<!-- p032-b010 -->
(Lattice only) The plotting characters to use for each group (i.e., levels of trace.factors).
                      They are recycled as needed.

<a id="p032-b011"></a>

<!-- p032-b011 -->
(Lattice only) The line types to use for each group. Recycled as needed.

<a id="p032-b012"></a>

<!-- p032-b012 -->
Value

<a id="p032-b013"></a>

<!-- p032-b013 -->
If plotit = FALSE, a data.frame (actually, a summary_emm object) with the table of EMMs that
     would be plotted. The variables plotted are named xvar and yvar, and the trace factor is named

<a id="page-033"></a>

## PDF page 33

<a id="p033-b001"></a>

<!-- p033-b001 -->
emmip                                                                              33

<a id="p033-b002"></a>

<!-- p033-b002 -->
tvar. This data frame has an added "labs" attribute containing the labels xlab, ylab, and tlab
for these respective variables. The confidence limits are also included, renamed LCL and UCL.

<a id="p033-b003"></a>

<!-- p033-b003 -->
If plotit = TRUE, the function returns an object of class "ggplot" or a "trellis", depending on
engine.

<a id="p033-b004"></a>

<!-- p033-b004 -->
Details

<a id="p033-b005"></a>

<!-- p033-b005 -->
If object is a fitted model, emmeans is called with an appropriate specification to obtain estimated
     marginal means for each combination of the factors present in formula (in addition, any arguments
     in ... that match at, trend, cov.reduce, or fac.reduce are passed to emmeans). Otherwise, if
     object is an emmGrid object, its first element is used, and it must contain one estimate for each
     combination of the factors present in formula.

<a id="p033-b006"></a>

<!-- p033-b006 -->
Rendering functions

<a id="p033-b007"></a>

<!-- p033-b007 -->
The functions emmip_ggplot and emmip_lattice are called when plotit == TRUE to render the
     plots; but they may also be called later on an object saved via plotit = FALSE (or engine =
     "none"). The functions require that emms contains variables xvar, yvar, and tvar, and attributes
     "labs" and "vars". Confidence intervals are plotted if variables LCL and UCL exist; and prediction
     intervals are plotted if LPL and UPL exist. Finally, it must contain the variables named in attr(emms,
     "vars").

<a id="p033-b008"></a>

<!-- p033-b008 -->
In emmip_ggplot, colors, linetypes, and shapes are all assigned to groups (according to tvar) unless
     overridden. So, for example, one may have different symbols for each group by simply specifying
     dotarg = list().

<a id="p033-b009"></a>

<!-- p033-b009 -->
Note

<a id="p033-b010"></a>

<!-- p033-b010 -->
Conceptually, this function is equivalent to interaction.plot where the summarization function
     is thought to return the EMMs.

<a id="p033-b011"></a>

<!-- p033-b011 -->
See Also
     emmeans, interaction.plot.

<a id="p033-b012"></a>

<!-- p033-b012 -->
Examples

<a id="p033-b013"></a>

<!-- p033-b013 -->
#--- Three-factor example
      noise.lm = lm(noise ~ size * type * side, data = auto.noise)

<a id="p033-b014"></a>

<!-- p033-b014 -->
# Separate interaction plots of size by type, for each side
      emmip(noise.lm, type ~ size | side)

<a id="p033-b015"></a>

<!-- p033-b015 -->
# Same using the "lattice" engine
      emmip(noise.lm, type ~ size | side, engine = "lattice")

<a id="p033-b016"></a>

<!-- p033-b016 -->
# One interaction plot, using combinations of size and side as the x factor
      # ... with added confidence intervals and some formatting changes
      emmip(noise.lm, type ~ side * size, CIs = TRUE,

<a id="p033-b017"></a>

<!-- p033-b017 -->
CIarg = list(linewidth = 1.5, alpha = 1, color = "orange"),
            dotarg = list(size = 2, shape = "square", color = "black"))

<a id="page-034"></a>

## PDF page 34

<a id="p034-b001"></a>

<!-- p034-b001 -->
34                                                                                  emmobj

<a id="p034-b002"></a>

<!-- p034-b002 -->
# Same using legacy theme
    with_emm_options(gg.theme = 1,

<a id="p034-b003"></a>

<!-- p034-b003 -->
emmip(noise.lm, type ~ side * size, CIs = TRUE,
                CIarg = list(linewidth = 1.5, alpha = 1, color = "orange"),
                dotarg = list(size = 2, shape = "square", color = "black")))

<a id="p034-b004"></a>

<!-- p034-b004 -->
# Create a black-and-white version of above with different linetypes
    # (Let the linetypes and symbols default to the palette)
    emmip(noise.lm, type ~ side * size, CIs = TRUE, col = "black",

<a id="p034-b005"></a>

<!-- p034-b005 -->
linearg = list(), dotarg = list(size = 4), CIarg = list(alpha = 1)) +
          ggplot2::theme_bw()

<a id="p034-b006"></a>

<!-- p034-b006 -->
# One interaction plot using combinations of type and side as the trace factor
    emmip(noise.lm, type * side ~ size)

<a id="p034-b007"></a>

<!-- p034-b007 -->
# Individual traces in panels
    emmip(noise.lm, ~ size | type * side)

<a id="p034-b008"></a>

<!-- p034-b008 -->
# Example for the 'style' argument
    fib.lm = lm(strength ~ machine * sqrt(diameter), data = fiber)
    fib.rg = ref_grid(fib.lm, at = list(diameter = c(12, 14, 15, 25, 36)))
    emmip(fib.rg, machine ~ diameter) # curves (because diameter is numeric)
    emmip(fib.rg, machine ~ diameter, style = "factor") # points and lines

<a id="p034-b009"></a>

<!-- p034-b009 -->
# For an example using extra ggplot2 code, see 'vignette("messy-data")',
    # in the section on nested models.

<a id="p034-b010"></a>

<!-- p034-b010 -->
### Options with transformations or link functions
    neuralgia.glm <- glm(Pain ~ Treatment * Sex + Age, family = binomial(),

<a id="p034-b011"></a>

<!-- p034-b011 -->
data = neuralgia)

<a id="p034-b012"></a>

<!-- p034-b012 -->
# On link scale:
    emmip(neuralgia.glm, Treatment ~ Sex)

<a id="p034-b013"></a>

<!-- p034-b013 -->
# On response scale:
    emmip(neuralgia.glm, Treatment ~ Sex, type = "response")

<a id="p034-b014"></a>

<!-- p034-b014 -->
# With transformed axis scale and custom scale divisions
    emmip(neuralgia.glm, Treatment ~ Sex, type = "scale",

<a id="p034-b015"></a>

<!-- p034-b015 -->
breaks = seq(0.10, 0.90, by = 0.10))

<a id="p034-b016"></a>

<!-- p034-b016 -->
emmobj  Construct an emmGrid object from scratch

<a id="p034-b017"></a>

<!-- p034-b017 -->
Description

<a id="p034-b018"></a>

<!-- p034-b018 -->
This allows the user to incorporate results obtained by some analysis into an emmGrid object, en-
     abling the use of emmGrid methods to perform related follow-up analyses.

<a id="page-035"></a>

## PDF page 35

<a id="p035-b001"></a>

<!-- p035-b001 -->
emmobj                                                                                       35

<a id="p035-b002"></a>

<!-- p035-b002 -->
Usage

<a id="p035-b003"></a>

<!-- p035-b003 -->
emmobj(bhat, V, levels, linfct = diag(length(bhat)), df = NA, dffun,
        dfargs = list(), post.beta = matrix(NA), nesting = NULL, se.bhat,
        se.diff, ...)

<a id="p035-b004"></a>

<!-- p035-b004 -->
Arguments

<a id="p035-b005"></a>

<!-- p035-b005 -->
bhat                    Numeric. Vector of regression coefficients

<a id="p035-b006"></a>

<!-- p035-b006 -->
V                       Square matrix. Covariance matrix of bhat

<a id="p035-b007"></a>

<!-- p035-b007 -->
levels                  Named list or vector. Levels of factor(s) that define the estimates defined by
                        linfct. If not a list, we assume one factor named "level"

<a id="p035-b008"></a>

<!-- p035-b008 -->
linfct                  Matrix. Linear functions of bhat for each combination of levels.

<a id="p035-b009"></a>

<!-- p035-b009 -->
df                      Numeric value or function with arguments (x, dfargs). If a number, that is

<a id="p035-b010"></a>

<!-- p035-b010 -->
used for the degrees of freedom. If a function, it should return the degrees of

<a id="p035-b011"></a>

<!-- p035-b011 -->
freedom for sum(x*bhat), with any additional parameters in dfargs.

<a id="p035-b012"></a>

<!-- p035-b012 -->
dffun                   Overrides df if specified. This is a convenience to match the slot names of the
                        returned object.

<a id="p035-b013"></a>

<!-- p035-b013 -->
dfargs                  List containing arguments for df. This is ignored if df is numeric.

<a id="p035-b014"></a>

<!-- p035-b014 -->
post.beta               Matrix whose columns comprise a sample from the posterior distribution of the
                        regression coefficients (so that typically, the column averages will be bhat). A
                        1 x 1 matrix of NA indicates that such a sample is unavailable.

<a id="p035-b015"></a>

<!-- p035-b015 -->
nesting                 Nesting specification as in ref_grid. This is ignored if model.info is supplied.

<a id="p035-b016"></a>

<!-- p035-b016 -->
se.bhat, se.diff

<a id="p035-b017"></a>

<!-- p035-b017 -->
Alternative way of specifying V. If se.bhat is specified, V is constructed using
                        se.bhat, the standard errors of bhat, and se.diffs, the standard errors of its
                        pairwise differences. se.diff should be a vector of length k*(k-1)/2 where k
                        is the length of se.bhat, and its elements should be in the order 12,13,...,1k,23,...2k,....
                        If se.diff is missing, V is computed as if the bhat are independent.

<a id="p035-b018"></a>

<!-- p035-b018 -->
...                     Arguments passed to update.emmGrid

<a id="p035-b019"></a>

<!-- p035-b019 -->
Details

<a id="p035-b020"></a>

<!-- p035-b020 -->
The arguments must be conformable. This includes that the length of bhat, the number of columns
     of linfct, and the number of columns of post.beta must all be equal. And that the product of
     lengths in levels must be equal to the number of rows of linfct. The grid slot of the returned
     object is generated by expand.grid using levels as its arguments. So the rows of linfct should
     be in corresponding order.

<a id="p035-b021"></a>

<!-- p035-b021 -->
The functions qdrg and emmobj are close cousins, in that they both produce emmGrid objects. When
     starting with summary statistics for an existing grid, emmobj is more useful, while qdrg is more
     useful when starting from an unsupported fitted model.

<a id="p035-b022"></a>

<!-- p035-b022 -->
Value
     An emmGrid object

<a id="page-036"></a>

## PDF page 36

<a id="p036-b001"></a>

<!-- p036-b001 -->
36                                                                           emm_example

<a id="p036-b002"></a>

<!-- p036-b002 -->
See Also
     qdrg, an alternative that is useful when starting with a fitted model not supported in emmeans.

<a id="p036-b003"></a>

<!-- p036-b003 -->
Examples

<a id="p036-b004"></a>

<!-- p036-b004 -->
# Given summary statistics for 4 cells in a 2 x 2 layout, obtain
      # marginal means and comparisons thereof. Assume heteroscedasticity
      # and use the Satterthwaite method
      levels <- list(trt = c("A", "B"), dose = c("high", "low"))
      ybar <- c(57.6, 43.2, 88.9, 69.8)
      s <- c(12.1, 19.5, 22.8, 43.2)
      n <- c(44, 11, 37, 24)
      se2 = s^2 / n
      Satt.df <- function(x, dfargs)

<a id="p036-b005"></a>

<!-- p036-b005 -->
sum(x * dfargs$v)^2 / sum((x * dfargs$v)^2 / (dfargs$n - 1))

<a id="p036-b006"></a>

<!-- p036-b006 -->
expt.emm <- emmobj(bhat = ybar, V = diag(se2),
          levels = levels, linfct = diag(c(1, 1, 1, 1)),
          df = Satt.df, dfargs = list(v = se2, n = n), estName = "mean")

<a id="p036-b007"></a>

<!-- p036-b007 -->
( trt.emm <- emmeans(expt.emm, "trt") )
    ( dose.emm <- emmeans(expt.emm, "dose") )

<a id="p036-b008"></a>

<!-- p036-b008 -->
rbind(pairs(trt.emm), pairs(dose.emm), adjust = "mvt")

<a id="p036-b009"></a>

<!-- p036-b009 -->
### Create an emmobj from means and SEs                                  "Victory")
    ### (This illustration reproduces the MOats example for Variety =         8.694507)
    means = c(71.50000, 89.66667, 110.83333, 118.50000)
    semeans = c(5.540591, 6.602048, 8.695358, 7.303221)
    sediffs = c(7.310571, 9.894724, 7.463615, 10.248306, 4.935698,
    foo = emmobj(bhat = means, se.bhat = semeans, se.diff = sediffs,

<a id="p036-b010"></a>

<!-- p036-b010 -->
levels = list(nitro = seq(0, .6, by = .2)), df = 10)
    plot(foo, comparisons = TRUE)

<a id="p036-b011"></a>

<!-- p036-b011 -->
emm_example  Run or list additional examples

<a id="p036-b012"></a>

<!-- p036-b012 -->
Description

<a id="p036-b013"></a>

<!-- p036-b013 -->
This function exists so as to provide cleaner-looking examples in help files when it must be run
     conditionally on another package. Typically we want to run the code (run = TRUE is the default), or
     otherwise just list it on the console (list = TRUE).

<a id="p036-b014"></a>

<!-- p036-b014 -->
Usage
     emm_example(name, run = !list, list = FALSE, ...)

<a id="page-037"></a>

## PDF page 37

<a id="p037-b001"></a>

<!-- p037-b001 -->
emm_list                                      37

<a id="p037-b002"></a>

<!-- p037-b002 -->
Arguments  Character name of file to run. We look for a file with this name (with ".R"
     name  appended) in the system files provided with emmeans.
           Logical choosing whether or not to run the example code
     run   Logical choosing whether or not to list the example code
     list  Used only by the developer
     ...

<a id="p037-b003"></a>

<!-- p037-b003 -->
Examples

<a id="p037-b004"></a>

<!-- p037-b004 -->
# List an example
      emm_example("qdrg-biglm", list = TRUE)

<a id="p037-b005"></a>

<!-- p037-b005 -->
# Run an example
      if (require(biglm))

<a id="p037-b006"></a>

<!-- p037-b006 -->
emm_example("qdrg-biglm")

<a id="p037-b007"></a>

<!-- p037-b007 -->
emm_list   The emm_list class

<a id="p037-b008"></a>

<!-- p037-b008 -->
Description
     An emm_list object is simply a list of emmGrid objects. Such a list is returned, for example, by
     emmeans with a two-sided formula or a list as its specs argument. Several methods for this class
     are provided, as detailed below. Typically, these methods just quietly do the same thing as their
     emmGrid methods, using the first element of the list. You can specify which to select a different
     element, or just run the corresponding emmGrid method on object[[k]].

<a id="p037-b009"></a>

<!-- p037-b009 -->
Usage
     ## S3 method for class 'emm_list'
     contrast(object, ..., which = NULL)

<a id="p037-b010"></a>

<!-- p037-b010 -->
## S3 method for class 'emm_list'
     pairs(x, ..., which = NULL)

<a id="p037-b011"></a>

<!-- p037-b011 -->
## S3 method for class 'emm_list'
     test(object, ..., which = seq_along(object))

<a id="p037-b012"></a>

<!-- p037-b012 -->
## S3 method for class 'emm_list'
     confint(object, ..., which = seq_along(object))

<a id="p037-b013"></a>

<!-- p037-b013 -->
## S3 method for class 'emm_list'
     plot(x, ..., which = 1)

<a id="p037-b014"></a>

<!-- p037-b014 -->
## S3 method for class 'emm_list'

<a id="page-038"></a>

## PDF page 38

<a id="p038-b001"></a>

<!-- p038-b001 -->
38                                                                                  emm_list

<a id="p038-b002"></a>

<!-- p038-b002 -->
coef(object, ..., which = NULL)

<a id="p038-b003"></a>

<!-- p038-b003 -->
## S3 method for class 'emm_list'
     linfct(object, ..., which = seq_along(object))

<a id="p038-b004"></a>

<!-- p038-b004 -->
## S3 method for class 'emm_list'
     str(object, ...)

<a id="p038-b005"></a>

<!-- p038-b005 -->
## S3 method for class 'emm_list'
     summary(object, ..., which = seq_along(object))

<a id="p038-b006"></a>

<!-- p038-b006 -->
## S3 method for class 'emm_list'
     print(x, ...)

<a id="p038-b007"></a>

<!-- p038-b007 -->
## S3 method for class 'emm_list'
     as.data.frame(x, ...)

<a id="p038-b008"></a>

<!-- p038-b008 -->
## S3 method for class 'summary_eml'
     as.data.frame(x, row.names = NULL, optional = FALSE,

<a id="p038-b009"></a>

<!-- p038-b009 -->
which, ...)

<a id="p038-b010"></a>

<!-- p038-b010 -->
Arguments

<a id="p038-b011"></a>

<!-- p038-b011 -->
object, x  an object of class emm_list

<a id="p038-b012"></a>

<!-- p038-b012 -->
...        additional arguments passed to corresponding emmGrid method. In addition, the

<a id="p038-b013"></a>

<!-- p038-b013 -->
user may include a logical argument drop that is akin to drop and the argument

<a id="p038-b014"></a>

<!-- p038-b014 -->
of the same name in subscripting matrices and data frames. When drop is TRUE

<a id="p038-b015"></a>

<!-- p038-b015 -->
(the default), then when the result is a list of length 1, the list structure is

<a id="p038-b016"></a>

<!-- p038-b016 -->
removed.

<a id="p038-b017"></a>

<!-- p038-b017 -->
which      integer vector specifying which elements to select; if NULL, we try to guess

<a id="p038-b018"></a>

<!-- p038-b018 -->
which elements make sense. Usually, this is all elements having names that

<a id="p038-b019"></a>

<!-- p038-b019 -->
start with ‘em’ or ‘ls’, or the first element if no matches are found. However, in

<a id="p038-b020"></a>

<!-- p038-b020 -->
coef.emm_list, these are the ones we exclude.

<a id="p038-b021"></a>

<!-- p038-b021 -->
row.names, optional

<a id="p038-b022"></a>

<!-- p038-b022 -->
Required arguments of as.data.frame, ignored

<a id="p038-b023"></a>

<!-- p038-b023 -->
Value

<a id="p038-b024"></a>

<!-- p038-b024 -->
a list of objects returned by the corresponding emmGrid method (thus, often, another emm_list
     object). However, if which has length 1, the one result is not wrapped in a list.

<a id="p038-b025"></a>

<!-- p038-b025 -->
summary.emm_list returns an object of class summary_eml, which is a list of summary_emm objects.

<a id="p038-b026"></a>

<!-- p038-b026 -->
The as.data.frame methods return a single data frame via as.data.frame(rbind(x)). See also
     rbind.emm_list and as.data.frame.emmGrid

<a id="p038-b027"></a>

<!-- p038-b027 -->
Note
     The plot method uses only the first element of which; the others are ignored.

<a id="page-039"></a>

## PDF page 39

<a id="p039-b001"></a>

<!-- p039-b001 -->
emm_options                                                39

<a id="p039-b002"></a>

<!-- p039-b002 -->
No export option is provided for printing an emm_list (see print.emmGrid). If you wish to export
these objects, you must do so separately for each element in the list.

<a id="p039-b003"></a>

<!-- p039-b003 -->
Examples
      mod <- lm(conc ~ source, data = pigs)
      obj <- emmeans(mod, pairwise ~ source)
      linfct(obj)
      coef(obj) # done only for the contrasts
      contrast(obj, "consec") # done only for the means
      contrast(obj, "eff", drop = FALSE) # kept as a list

<a id="p039-b004"></a>

<!-- p039-b004 -->
emm_options   Set or change emmeans options

<a id="p039-b005"></a>

<!-- p039-b005 -->
Description

<a id="p039-b006"></a>

<!-- p039-b006 -->
Use emm_options to set or change various options that are used in the emmeans package. These
     options are set separately for different contexts in which emmGrid objects are created, in a named
     list of option lists.

<a id="p039-b007"></a>

<!-- p039-b007 -->
Usage
     emm_options(..., disable)
     get_emm_option(x, default = emm_defaults[[x]])
     with_emm_options(..., expr)
     emm_defaults

<a id="p039-b008"></a>

<!-- p039-b008 -->
Arguments     Option names and values (see Details)
     ...
     disable  If non-missing, this will reset all options to their defaults if disable tests TRUE
              (but first save them for possible later restoration). Otherwise, all previously
     x        saved options are restored. This is important for bug reporting; please see the
     default  section below on reproducible bugs. When disable is specified, the other argu-
     expr     ments are ignored.

<a id="p039-b009"></a>

<!-- p039-b009 -->
Character value - the name of an option to be queried

<a id="p039-b010"></a>

<!-- p039-b010 -->
Value to return if x is not found

<a id="p039-b011"></a>

<!-- p039-b011 -->
Expression to evaluate. If missing, the last element of ... is used.

<a id="page-040"></a>

## PDF page 40

<a id="p040-b001"></a>

<!-- p040-b001 -->
40  emm_options

<a id="p040-b002"></a>

<!-- p040-b002 -->
Details

<a id="p040-b003"></a>

<!-- p040-b003 -->
emmeans’s options are stored as a list in the system option "emmeans". Thus, emm_options(foo =
     bar) is the same as options(emmeans = list(..., foo = bar)) where ... represents any previ-
     ously existing options. The list emm_defaults contains the default values in case the corresponding
     element of system option emmeans is NULL.

<a id="p040-b004"></a>

<!-- p040-b004 -->
Currently, the following main list entries are supported:

<a id="p040-b005"></a>

<!-- p040-b005 -->
ref_grid A named list of defaults for objects created by ref_grid. This could affect other
            objects as well. For example, if emmeans is called with a fitted model object, it calls ref_grid
            and this option will affect the resulting emmGrid object.

<a id="p040-b006"></a>

<!-- p040-b006 -->
emmeans A named list of defaults for objects created by emmeans or emtrends.

<a id="p040-b007"></a>

<!-- p040-b007 -->
contrast A named list of defaults for objects created by contrast.emmGrid or pairs.emmGrid.

<a id="p040-b008"></a>

<!-- p040-b008 -->
summary A named list of defaults used by the methods summary.emmGrid, predict.emmGrid,
            test.emmGrid, confint.emmGrid, and emmip. The only option that can affect the latter four
            is "predict.type".

<a id="p040-b009"></a>

<!-- p040-b009 -->
allow.na.levs A logical value that if TRUE (the default), allows NA to be among the levels of a
            factor. Older versions of emmeans did not allow this. So if problems come up (say in a messy
            dataset that includes incomplete cases), try setting this to FALSE.

<a id="p040-b010"></a>

<!-- p040-b010 -->
sep A character value to use as a separator in labeling factor combinations. Such labels are po-
            tentially used in several places such as contrast and plot.emmGrid when combinations of
            factors are compared or plotted. The default is " ".

<a id="p040-b011"></a>

<!-- p040-b011 -->
parens Character vector that determines which labels are parenthesized when they are contrasted.
            The first element is a regular expression, and the second and third elements are used as left
            and right parentheses. See details for the parens argument in contrast. The default will
            parenthesize labels containing the four arithmetic operators, using round parentheses.

<a id="p040-b012"></a>

<!-- p040-b012 -->
cov.keep The default value of cov.keep in ref_grid. Defaults to "2", i.e., two-level covariates
            are treated like factors.

<a id="p040-b013"></a>

<!-- p040-b013 -->
graphics.engine A character value matching c("ggplot", "lattice"), setting the default en-
            gine to use in emmip and plot.emmGrid. Defaults to "ggplot".

<a id="p040-b014"></a>

<!-- p040-b014 -->
gg.theme An integer. Set it to 1 or 2 if you want the appearance of plots used in emmeans version
            1.x.x or 2.x.x. Or set it to the actual theme that you want to use, e.g., emm_options(gg.theme
            = ggplot2::theme_dark())

<a id="p040-b015"></a>

<!-- p040-b015 -->
msg.interaction A logical value controlling whether or not a message is displayed when emmeans
            averages over a factor involved in an interaction. It is probably not appropriate to do this, un-
            less the interaction is weak. Defaults to TRUE.

<a id="p040-b016"></a>

<!-- p040-b016 -->
msg.nesting A logical value controlling whether or not to display a message when a nesting struc-
            ture is auto-detected. The existence of such a structure affects computations of EMMs. Some-
            times, a nesting structure is falsely detected – namely when a user has omitted some main
            effects but included them in interactions. This does not change the model fit, but it produces
            a different parameterization that is picked up when the reference grid is constructed. Defaults
            to TRUE.

<a id="p040-b017"></a>

<!-- p040-b017 -->
rg.limit An integer value setting a limit on the number of rows in a newly constructed reference
            grid. This is checked based on the number of levels of the factors involved; but it excludes
            the levels of any multivariate responses because those are not yet known. The reference grid

<a id="page-041"></a>

## PDF page 41

<a id="p041-b001"></a>

<!-- p041-b001 -->
emm_options  41

<a id="p041-b002"></a>

<!-- p041-b002 -->
consists of all possible combinations of the predictors, and this can become huge if there
            are several factors. An error is thrown if this limit is exceeded. One can use the nuisance
            argument of ref_grid to collapse on nuisance factors, thus making the grid smaller. Defaults
            to 10,000.
     simplify.names A logical value controlling whether to simplify (when possible) names in the
            model formula that refer to datasets – for example, should we simplify a predictor name like
            “data$trt” to just “trt”? Defaults to TRUE.
     opt.digits A logical value controlling the precision with which summaries are printed. If TRUE
            (default), the number of digits displayed is just enough to reasonably distinguish estimates
            from the ends of their confidence intervals; but always at least 3 digits. If FALSE, the system
            value getOption("digits") is used.
     pval.digits An integer indicating the precision with which p-values are printed. Integers between
            2 and 6 are acceptable; the default is 4. Floating point numbers are truncated. If a number
            outside the accepted range is used, the nearest acceptable integer will be used instead. Non-
            numeric arguments are ignored.
     back.bias.adj A logical value controlling whether we try to adjust bias when back-transforming.
            If FALSE, we use naive back transformation. If TRUE and sigma is available and valid, a
            second-order adjustment is applied to estimate the mean on the response scale. A warning is
            issued if no valid sigma is available
     enable.submodel A logical value. If TRUE, enables support for selected model classes to imple-
            ment the submodel option. If FALSE, this support is disabled. Setting this option to FALSE
            could save excess memory consumption.

<a id="p041-b003"></a>

<!-- p041-b003 -->
Some other options have more specific purposes:

<a id="p041-b004"></a>

<!-- p041-b004 -->
estble.tol Tolerance for determining estimability in rank-deficient cases. If absent, the value in
            emm_defaults$estble.tol) is used.

<a id="p041-b005"></a>

<!-- p041-b005 -->
save.ref_grid Logical value of TRUE if you wish the latest reference grid created to be saved in
            .Last.ref_grid. The default is FALSE.

<a id="p041-b006"></a>

<!-- p041-b006 -->
Options for lme4::lmerMod models Options lmer.df, disable.pbkrtest, pbkrtest.limit, disable.lmerTest,
            and lmerTest.limit options affect how degrees of freedom are computed for lmerMod ob-
            jects produced by the lme4 package). See that section of the "models" vignette for details.

<a id="p041-b007"></a>

<!-- p041-b007 -->
post.ci.method method for estimating confidence intervals for Bayesian models. Options are
            "HPD" (default) or "quantile".

<a id="p041-b008"></a>

<!-- p041-b008 -->
Value

<a id="p041-b009"></a>

<!-- p041-b009 -->
emm_options returns the current options (same as the result of ‘getOption("emmeans")’) – invis-
     ibly, unless called with no arguments.
     get_emm_option returns the currently stored option for x, or its default value if not found.
     with_emm_options() temporarily sets the options in ..., then evaluates try(expr) and returns
     the result.

<a id="p041-b010"></a>

<!-- p041-b010 -->
Reproducible bugs

<a id="p041-b011"></a>

<!-- p041-b011 -->
Most options set display attributes and such that are not likely to be associated with bugs in the code.
     However, some other options (e.g., cov.keep) are essentially configuration settings that may affect

<a id="page-042"></a>

## PDF page 42

<a id="p042-b001"></a>

<!-- p042-b001 -->
42                                                                             emm_options

<a id="p042-b002"></a>

<!-- p042-b002 -->
how/whether the code runs, and the settings for these options may cause subtle effects that may be

<a id="p042-b003"></a>

<!-- p042-b003 -->
hard to reproduce. Therefore, when sending a bug report, please create a reproducible example and

<a id="p042-b004"></a>

<!-- p042-b004 -->
make sure the bug occurs with all options set at their defaults. This is done by preceding it with
    emm_options(disable = TRUE).

<a id="p042-b005"></a>

<!-- p042-b005 -->
By the way, disable works like a stack (LIFO buffer), in that disable = TRUE is equivalent to
    emm_options(saved.opts = emm_options()) and emm_options(disable = FALSE) is equivalent
    to options(emmeans = get_emm_option("saved.opts")). To completely erase all options, use
    options(emmeans = NULL)

<a id="p042-b006"></a>

<!-- p042-b006 -->
Startup options

<a id="p042-b007"></a>

<!-- p042-b007 -->
emmeans’s options are kept in the system options in a list names emmeans. Thus, if the user wants
     certain options set on startup, this can be arranged by setting the emmeans option in one’s startup
     script. For example, the user’s .Rprofile file could contain:

<a id="p042-b008"></a>

<!-- p042-b008 -->
options(emmeans = list(summary = list(predict.type = "response"),
                                              lmer.df = "satterthwaite"))

<a id="p042-b009"></a>

<!-- p042-b009 -->
See Also
     update.emmGrid

<a id="p042-b010"></a>

<!-- p042-b010 -->
Examples

<a id="p042-b011"></a>

<!-- p042-b011 -->
## Not run:
      emm_options(ref_grid = list(level = .90),

<a id="p042-b012"></a>

<!-- p042-b012 -->
contrast = list(infer = c(TRUE,FALSE)),
                        estble.tol = 1e-6)
      # Sets default confidence level to .90 for objects created by ref.grid
      # AS WELL AS emmeans called with a model object (since it creates a
      # reference grid). In addition, when we call 'contrast', 'pairs', etc.,
      # confidence intervals rather than tests are displayed by default.

<a id="p042-b013"></a>

<!-- p042-b013 -->
## End(Not run)

<a id="p042-b014"></a>

<!-- p042-b014 -->
## Not run:
      emm_options(disable.pbkrtest = TRUE)
      # This forces use of asymptotic methods for lmerMod objects.
      # Set to FALSE or NULL to re-enable using pbkrtest.

<a id="p042-b015"></a>

<!-- p042-b015 -->
## End(Not run)

<a id="p042-b016"></a>

<!-- p042-b016 -->
# See tolerance being used for determining estimability
      get_emm_option("estble.tol")

<a id="p042-b017"></a>

<!-- p042-b017 -->
## Not run:
      # Set all options to their defaults
      emm_options(disable = TRUE)
      # ... and perhaps follow with code for a minimal reproducible bug,
      # which may include emm_options() clls if they are pertinent ...

<a id="page-043"></a>

## PDF page 43

<a id="p043-b001"></a>

<!-- p043-b001 -->
emtrends                                                                         43

<a id="p043-b002"></a>

<!-- p043-b002 -->
# restore options that had existed previously
emm_options(disable = FALSE)

<a id="p043-b003"></a>

<!-- p043-b003 -->
## End(Not run)

<a id="p043-b004"></a>

<!-- p043-b004 -->
# Temporarily alter the formatting of labels in an interaction contrast:
pigs.lm <- lm(inverse(conc) ~ source * factor(percent), data = pigs)
with_emm_options(parens = c("\\-", "<", ">"), sep = ": ",

<a id="p043-b005"></a>

<!-- p043-b005 -->
contrast(contrast(ref_grid(pigs.lm), "consec", by = "percent"),
            "consec", by = NULL))

<a id="p043-b006"></a>

<!-- p043-b006 -->
emtrends        Estimated marginal means of linear trends

<a id="p043-b007"></a>

<!-- p043-b007 -->
Description

<a id="p043-b008"></a>

<!-- p043-b008 -->
The emtrends function is useful when a fitted model involves a numerical predictor x interacting
     with another predictor a (typically a factor). Such models specify that x has a different trend
     depending on a; thus, it may be of interest to estimate and compare those trends. Analogous to the
     emmeans setting, we construct a reference grid of these predicted trends, and then possibly average
     them over some of the predictors in the grid.

<a id="p043-b009"></a>

<!-- p043-b009 -->
Usage
     emtrends(object, specs, var, delta.var = 0.001 * rng, max.degree = 1, ...)

<a id="p043-b010"></a>

<!-- p043-b010 -->
Arguments       A supported model object (not a reference grid)
     object
     specs      Specifications for what marginal trends are desired – as in emmeans. If specs is
     var        missing or NULL, emmeans is not run and the reference grid for specified trends
                is returned.
     delta.var
                Character value giving the name of a variable with respect to which a difference
                quotient of the linear predictors is computed. In order for this to be useful, var
                should be a numeric predictor that interacts with at least one factor in specs.
                Then instead of computing EMMs, we compute and compare the slopes of the
                var trend over levels of the specified other predictor(s). As in EMMs, marginal
                averages are computed for the predictors in specs and by. See also the “Gener-
                alizations” section below.

<a id="p043-b011"></a>

<!-- p043-b011 -->
The value of h to use in forming the difference quotient (f (x + h) − f (x))/h.
                Changing it (especially changing its sign) may be necessary to avoid numerical
                problems such as logs of negative numbers. The default value is 1/1000 of the
                range of var over the dataset.

<a id="page-044"></a>

## PDF page 44

<a id="p044-b001"></a>

<!-- p044-b001 -->
44                                                                                                    emtrends
     max.degree
                 Integer value. The maximum degree of trends to compute (this is capped at 5).
     ...         If greater than 1, an additional factor degree is added to the grid, with corre-
                 sponding levels for orders 1, 2, ..., max.degree. The estimates at var = x0
                 are equal to the coefficients of (x˘x0)degree based on interpolating over the
                 degree + 1 fitted values centered at x0 and spaced h apart. These are also
                 known as Newton divided differences.

<a id="p044-b002"></a>

<!-- p044-b002 -->
Additional arguments passed to ref_grid or emmeans as appropriate. See De-
                 tails.

<a id="p044-b003"></a>

<!-- p044-b003 -->
Details

<a id="p044-b004"></a>

<!-- p044-b004 -->
The function works by constructing reference grids for object with various values of var, and
     then calculating difference quotients of predictions from those reference grids. Finally, emmeans
     is called with the given specs, thus computing marginal averages as needed of the difference quo-
     tients. Any ... arguments are passed to the ref_grid and emmeans; examples of such optional
     arguments include optional arguments (often mode) that apply to specific models; ref_grid op-
     tions such as data, at, cov.reduce, mult.names, nesting, or transform; and emmeans options
     such as weights (but please avoid trend or offset.

<a id="p044-b005"></a>

<!-- p044-b005 -->
Value

<a id="p044-b006"></a>

<!-- p044-b006 -->
An emmGrid or emm_list object, according to specs. See emmeans for more details on when a list
     is returned.

<a id="p044-b007"></a>

<!-- p044-b007 -->
Generalizations

<a id="p044-b008"></a>

<!-- p044-b008 -->
Instead of a single predictor, the user may specify some monotone function of one variable, e.g.,
     var = "log(dose)". If so, the chain rule is applied. Note that, in this example, if object contains
     log(dose) as a predictor, we will be comparing the slopes estimated by that model, whereas spec-
     ifying var = "dose" would perform a transformation of those slopes, making the predicted trends
     vary depending on dose.

<a id="p044-b009"></a>

<!-- p044-b009 -->
Note

<a id="p044-b010"></a>

<!-- p044-b010 -->
In earlier versions of emtrends, the first argument was named model rather than object. (The
     name was changed because of potential mis-matching with a mode argument, which is an option for
     several types of models.) For backward compatibility, model still works provided all arguments are
     named.

<a id="p044-b011"></a>

<!-- p044-b011 -->
It is important to understand that trends computed by emtrends are not equivalent to polynomial
     contrasts in a parallel model where var is regarded as a factor. That is because the model object
     here is assumed to fit a smooth function of var, and the estimated trends reflect local behavior at
     particular value(s) of var; whereas when var is modeled as a factor and polynomial contrasts are
     computed, those contrasts represent the global pattern of changes over all levels of var.

<a id="p044-b012"></a>

<!-- p044-b012 -->
See the pigs.poly and pigs.fact examples below for an illustration. The linear and quadratic
     trends depend on the value of percent, but the cubic trend is constant (because that is true of a
     cubic polynomial, which is the underlying model). The cubic contrast in the factorial model has the
     same P value as for the cubic trend, again because the cubic trend is the same everywhere.

<a id="page-045"></a>

## PDF page 45

<a id="p045-b001"></a>

<!-- p045-b001 -->
extending-emmeans                                                                      45

<a id="p045-b002"></a>

<!-- p045-b002 -->
See Also
     emmeans, ref_grid

<a id="p045-b003"></a>

<!-- p045-b003 -->
Examples

<a id="p045-b004"></a>

<!-- p045-b004 -->
fiber.lm <- lm(strength ~ diameter*machine, data=fiber)
      # Obtain slopes for each machine ...
      ( fiber.emt <- emtrends(fiber.lm, "machine", var = "diameter") )
      # ... and pairwise comparisons thereof
      pairs(fiber.emt)

<a id="p045-b005"></a>

<!-- p045-b005 -->
# Suppose we want trends relative to sqrt(diameter)...
      emtrends(fiber.lm, ~ machine | diameter, var = "sqrt(diameter)",

<a id="p045-b006"></a>

<!-- p045-b006 -->
at = list(diameter = c(20, 30)))

<a id="p045-b007"></a>

<!-- p045-b007 -->
# Obtaining a reference grid
      mtcars.lm <- lm(mpg ~ poly(disp, degree = 2) * (factor(cyl) + factor(am)), data = mtcars)

<a id="p045-b008"></a>

<!-- p045-b008 -->
# Center trends at mean disp for each no. of cylinders
      mtcTrends.rg <- emtrends(mtcars.lm, var = "disp",

<a id="p045-b009"></a>

<!-- p045-b009 -->
cov.reduce = disp ~ factor(cyl))
      summary(mtcTrends.rg) # estimated trends at grid nodes
      emmeans(mtcTrends.rg, "am", weights = "prop")

<a id="p045-b010"></a>

<!-- p045-b010 -->
### Higher-degree trends ...

<a id="p045-b011"></a>

<!-- p045-b011 -->
pigs.poly <- lm(conc ~ poly(percent, degree = 3), data = pigs)
emt <- emtrends(pigs.poly, ~ degree | percent, "percent", max.degree = 3,

<a id="p045-b012"></a>

<!-- p045-b012 -->
at = list(percent = c(9, 13.5, 18)))
          # note: 'degree' is an extra factor created by 'emtrends'

<a id="p045-b013"></a>

<!-- p045-b013 -->
summary(emt, infer = c(TRUE, TRUE))

<a id="p045-b014"></a>

<!-- p045-b014 -->
# Compare above results with poly contrasts when 'percent' is modeled as a factor ...
pigs.fact <- lm(conc ~ factor(percent), data = pigs)
emm <- emmeans(pigs.fact, "percent")

<a id="p045-b015"></a>

<!-- p045-b015 -->
contrast(emm, "poly")
# Some P values are comparable, some aren't! See Note in documentation

<a id="p045-b016"></a>

<!-- p045-b016 -->
extending-emmeans       Support functions for model extensions

<a id="p045-b017"></a>

<!-- p045-b017 -->
Description

<a id="p045-b018"></a>

<!-- p045-b018 -->
This documents some functions and methods that may be useful to package developers wishing to
     add support for emmeans for their model objects.A user or package developer may add emmeans
     support for a model class by writing recover_data and emm_basis methods for that class. (Users

<a id="page-046"></a>

## PDF page 46

<a id="p046-b001"></a>

<!-- p046-b001 -->
46           extending-emmeans

<a id="p046-b002"></a>

<!-- p046-b002 -->
in need for a quick way to obtain results for a model that is not supported may be better served by the
    qdrg function.) There are several other exported functions that may be useful. See the "xtending"

<a id="p046-b003"></a>

<!-- p046-b003 -->
vignette for more details.

<a id="p046-b004"></a>

<!-- p046-b004 -->
Usage
     recover_data(object, ...)
     ## S3 method for class 'call'
     recover_data(object, trms, na.action, data = NULL,
        params = "pi", frame, pwts, addl.vars, ...)
     emm_basis(object, trms, xlev, grid, ...)
     .emm_register(classes, pkgname, qdrg = FALSE)
     .std.link.labels(fam, misc)
     .combine.terms(...)
     .aovlist.dffun(k, dfargs)
     .cmpMM(X, weights = rep(1, nrow(X)), assign = attr(X$qr, "assign"))
     .get.excl(levs, exc, inc)
     .get.offset(terms, grid)
     .my.vcov(object, vcov. = .statsvcov, ...)
     .all.vars(expr, retain = c("\\$", "\\[\\[", "\\]\\]", "'", "\""),
        ...)
     .diag(x, nrow, ncol)
     .num.key(levs, key)
     .emm_vignette(css = system.file("css", "clean-simple.css", package =
        "emmeans"), highlight = NULL, ...)
     .hurdle.support(cmu, cshape, cp0, cmean, zmu, zshape, zp0)
     .zi.support(zmu, zshape, zp0)

<a id="p046-b005"></a>

<!-- p046-b005 -->
Arguments    An object of the same class as is supported by a new method.
     object  Additional parameters that may be supported by the method.
     ...

<a id="page-047"></a>

## PDF page 47

<a id="p047-b001"></a>

<!-- p047-b001 -->
extending-emmeans  47

<a id="p047-b002"></a>

<!-- p047-b002 -->
trms               The terms component of object (typically with the response deleted, e.g. via
na.action          delete.response)
data
params             Integer vector of indices of observations to ignore; or NULL if none

<a id="p047-b003"></a>

<!-- p047-b003 -->
frame              Data frame. Usually, this is NULL. However, if non-null, this is used in place of
                   the reconstructed dataset. It must have all of the predictors used in the model,
pwts               and any factor levels must match those used in fitting the model.
addl.vars
                   Character vector giving the names of any variables in the model formula that
xlev               are not predictors. For example, a spline model may involve a local variable
grid               knots that is not a predictor, but its value is needed to fit the model. Names
classes            of parameters not actually used are harmless, and the default value "pi" (the
pkgname            only numeric constant in base R) is provided in case the model involves it. An
qdrg               example involving splines may be found at https://github.com/rvlenth/
fam                emmeans/issues/180.
misc
k, dfargs          Optional data.frame. Many model objects contain the model frame used when
                   fitting the model. In cases where there are no predictor transformations, this
                   model frame has all the original predictor values and so is usable for recovering
                   the data. Thus, if frame is non-missing and data is NULL, a check is made
                   on trms and if there are no function calls, we use data = frame. This can be
                   helpful because it provides a modicum of security against the possibility that the
                   original data used when fitting the model has been altered or removed.

<a id="p047-b004"></a>

<!-- p047-b004 -->
Optional vector of prior weights. Typically, this may be obtained from the fitted
                   model via weights(model). If this is provided, it is used to set weights as long
                   as it is non-NULL and the same length as the number of rows of the data.

<a id="p047-b005"></a>

<!-- p047-b005 -->
Character value or vector specifying additional predictors to include in the ref-
                   erence grid. These must be names of variables that exist, or you will get an
                   error. This may be useful if you need to do additional computations later on that
                   depend on these variables; e.g., bias adjustments for random slopes of variables
                   not among the fixed predictors.

<a id="p047-b006"></a>

<!-- p047-b006 -->
Named list of factor levels (excluding ones coerced to factors in the model for-
                   mula)

<a id="p047-b007"></a>

<!-- p047-b007 -->
A data.frame (provided by ref_grid) containing the predictor settings needed
                   in the reference grid

<a id="p047-b008"></a>

<!-- p047-b008 -->
Character names of one or more classes to be registered. The package must
                   contain the functions recover_data.foo and emm_basis.foo for each class
                   foo listed in classes.

<a id="p047-b009"></a>

<!-- p047-b009 -->
Character name of package providing the methods (usually should be the second
                   argument of .onLoad)

<a id="p047-b010"></a>

<!-- p047-b010 -->
Logical value. If FALSE, the recover_data and emm_basis methods are regis-
                   tered. If TRUE, the qdrg method for each class is registered instead.

<a id="p047-b011"></a>

<!-- p047-b011 -->
Result of call to family(object)

<a id="p047-b012"></a>

<!-- p047-b012 -->
A list intended for the @misc slot of an emmGrid object

<a id="p047-b013"></a>

<!-- p047-b013 -->
Arguments to .aovlist.dffun, which is made available as a convenience to
                   developers providing support similar to that provided for aovlist objects

<a id="page-048"></a>

## PDF page 48

<a id="p048-b001"></a>

<!-- p048-b001 -->
48                                                                       extending-emmeans

<a id="p048-b002"></a>

<!-- p048-b002 -->
X, weights, assign
                           Arguments for .cmpMM, which compacts a model matrix X into a much smaller

<a id="p048-b003"></a>

<!-- p048-b003 -->
matrix that has the same row space. Specifically, it returns the R portion of
                  its QR decomposition. If X is already of class qr, it is used directly. weights
                  should be the weights used in the model fit, and assign is used for unravelling
                  any pivoting done by qr.

<a id="p048-b004"></a>

<!-- p048-b004 -->
levs, key     The .num.key function returns the numeric indices of the levels in levs to the
                  set of all levels in key

<a id="p048-b005"></a>

<!-- p048-b005 -->
exc, inc      Arguments for .get.excl which is useful in writing .emmc functions for gen-
                  erating contrast coefficients, and supports arguments exclude or include for

<a id="p048-b006"></a>

<!-- p048-b006 -->
excluding or specifying which levels to use.

<a id="p048-b007"></a>

<!-- p048-b007 -->
terms         A terms component

<a id="p048-b008"></a>

<!-- p048-b008 -->
vcov.         Function or matrix that returns a suitable covariance matrix. The default is
                  .statsvcov which is stats::vcov. The .my.vcov function should be called
                  in place of vcov, and it supports the user being able to specify a different matrix
                  or function via the optional vcov. argument.

<a id="p048-b009"></a>

<!-- p048-b009 -->
expr, retain  Arguments for .all.vars, which is an alternative to all.vars that has special
                  provisions for retaining the special characters in retain, thus allowing model
                  specifications like y ~ data$trt * df[["dose"]]

<a id="p048-b010"></a>

<!-- p048-b010 -->
x, nrow, ncol Arguments for .diag, which is an alternative to diag that lacks its idiosyncrasy
                           of returning an identity matrix when x is of length 1.

<a id="p048-b011"></a>

<!-- p048-b011 -->
css, package, highlight

<a id="p048-b012"></a>

<!-- p048-b012 -->
Arguments for .emm_vignette, which is a clean and simple alternative to such
                           as html_document for use as the output style of a Markdown file. All the vi-

<a id="p048-b013"></a>

<!-- p048-b013 -->
gnettes in the emmeans package use this output style.

<a id="p048-b014"></a>

<!-- p048-b014 -->
cmu, zmu      In .hurdle.support and .zi.support, these specify a vector of back-transformed

<a id="p048-b015"></a>

<!-- p048-b015 -->
estimates for the count and zero model, respectively

<a id="p048-b016"></a>

<!-- p048-b016 -->
cshape, zshape Shape parameter for the count and zero model, respectively

<a id="p048-b017"></a>

<!-- p048-b017 -->
cp0, zp0      Function of (mu, shape) for computing Prob(Y = 0) for the count and zero

<a id="p048-b018"></a>

<!-- p048-b018 -->
model, respectively

<a id="p048-b019"></a>

<!-- p048-b019 -->
cmean         Function of (mu, shape) for computing the mean of the count model. Typically,
                  this just returns mu

<a id="p048-b020"></a>

<!-- p048-b020 -->
Value

<a id="p048-b021"></a>

<!-- p048-b021 -->
The recover_data method must return a data.frame containing all the variables that appear
     as predictors in the model, and attributes "call", "terms", "predictors", and "responses".
     (recover_data.call will provide these attributes.)
     The emm_basis method should return a list with the following elements:

<a id="p048-b022"></a>

<!-- p048-b022 -->
X The matrix of linear functions over grid, having the same number of rows as grid and the
            number of columns equal to the length of bhat.

<a id="p048-b023"></a>

<!-- p048-b023 -->
bhat The vector of regression coefficients for fixed effects. This should include any NAs that result
            from rank deficiencies.

<a id="p048-b024"></a>

<!-- p048-b024 -->
nbasis A matrix whose columns form a basis for non-estimable functions of beta, or a 1x1 matrix
            of NA if there is no rank deficiency.

<a id="page-049"></a>

## PDF page 49

<a id="p049-b001"></a>

<!-- p049-b001 -->
extending-emmeans  49

<a id="p049-b002"></a>

<!-- p049-b002 -->
V The estimated covariance matrix of bhat.

<a id="p049-b003"></a>

<!-- p049-b003 -->
dffun A function of (k, dfargs) that returns the degrees of freedom associated with sum(k *
      bhat).

<a id="p049-b004"></a>

<!-- p049-b004 -->
dfargs A list containing additional arguments needed for dffun.

<a id="p049-b005"></a>

<!-- p049-b005 -->
.std.link.llabels returns a modified version of misc with the appropriate information included
corresponding to the information in fam

<a id="p049-b006"></a>

<!-- p049-b006 -->
combine.terms returns a terms object resulting from combining all the terms or formulas in ....

<a id="p049-b007"></a>

<!-- p049-b007 -->
.get.offset returns the values, based on grid, of any offset component in terms

<a id="p049-b008"></a>

<!-- p049-b008 -->
.hurdle.support returns a matrix with 3 rows containing the estimated mean responses and the
differentials wrt cmu and zmu, resp.

<a id="p049-b009"></a>

<!-- p049-b009 -->
.zi.support returns a matrix with 2 rows containing the estimated probabilities of 0 and the dif-
ferentials wrt mu. See the section on hurdle and zero-inflated models.

<a id="p049-b010"></a>

<!-- p049-b010 -->
Details

<a id="p049-b011"></a>

<!-- p049-b011 -->
To create a reference grid, the ref_grid function needs to reconstruct the data used in fitting the
     model, and then obtain a matrix of linear functions of the regression coefficients for a given grid of
     predictor values. These tasks are performed by calls to recover_data and emm_basis respectively.
     A vignette giving details and examples is available via vignette("xtending", "emmeans")

<a id="p049-b012"></a>

<!-- p049-b012 -->
To extend emmeans’s support to additional model types, one need only write S3 methods for these
     two functions. The existing methods serve as helpful guidance for writing new ones. Most of
     the work for recover_data can be done by its method for class "call", providing the terms
     component and na.action data as additional arguments. Writing an emm_basis method is more
     involved, but the existing methods (e.g., emmeans:::emm_basis.lm) can serve as models. Certain
     recover_data and emm_basis methods are exported from emmeans. (To find out, do methods("recover_data").)
     If your object is based on another model-fitting object, it may be that all that is needed is to call one
     of these exported methods and perhaps make modifications to the results. Contact the developer if
     you need others of these exported.

<a id="p049-b013"></a>

<!-- p049-b013 -->
If the model has a multivariate response, bhat needs to be “flattened” into a single vector, and X and
     V must be constructed consistently.

<a id="p049-b014"></a>

<!-- p049-b014 -->
In models where a non-full-rank result is possible (often, you can tell by seeing if there is a
     singular.ok argument in the model-fitting function), summary.emmGrid and its relatives check
     the estimability of each prediction, using the nonest.basis function in the estimability package.

<a id="p049-b015"></a>

<!-- p049-b015 -->
The models already supported are detailed in the "models" vignette. Some packages may provide
     additional emmeans support for its object classes.

<a id="p049-b016"></a>

<!-- p049-b016 -->
Communication between methods

<a id="p049-b017"></a>

<!-- p049-b017 -->
If the recover_data method generates information needed by emm_basis, that information may be
     incorporated by creating a "misc" attribute in the returned recovered data. That information is then
     passed as the misc argument when ref_grid calls emm_basis.

<a id="page-050"></a>

## PDF page 50

<a id="p050-b001"></a>

<!-- p050-b001 -->
50                                  extending-emmeans

<a id="p050-b002"></a>

<!-- p050-b002 -->
Optional hooks

<a id="p050-b003"></a>

<!-- p050-b003 -->
Some models may need something other than standard linear estimates and standard errors. If so,
     custom functions may be pointed to via the items misc$estHook, misc$vcovHook and misc$postGridHook.
     If just the name of the hook function is provided as a character string, then it is retrieved using get.

<a id="p050-b004"></a>

<!-- p050-b004 -->
The estHook function should have arguments ‘(object, do.se, tol,...)’ where object is the
     emmGrid object, do.se is a logical flag for whether to return the standard error, and tol is the
     tolerance for assessing estimability. It should return a matrix with 3 columns: the estimates, stan-
     dard errors (NA when do.se==FALSE), and degrees of freedom (NA for asymptotic). The number
     of rows should equal ‘nrow(linfct(object)’. The vcovHook function should have arguments
     ‘(object, tol, ...)’ as described. It should return the covariance matrix for the estimates. Fi-
     nally, postGridHook, if present, is called at the very end of ref_grid; it takes one argument, the
     constructed object, and should return a suitably modified emmGrid object.

<a id="p050-b005"></a>

<!-- p050-b005 -->
Registering S3 methods for a model class

<a id="p050-b006"></a>

<!-- p050-b006 -->
The .emm_register function is provided as a convenience to conditionally register your S3 meth-
     ods for a model class, recover_data.foo and emm_basis.foo, where foo is the class name. Your
     package should implement an .onLoad function and call .emm_register if emmeans is installed.
     See the example.

<a id="p050-b007"></a>

<!-- p050-b007 -->
Support for Hurdle and Zero-inflated models

<a id="p050-b008"></a>

<!-- p050-b008 -->
The functions .hurdle.support and .zi.support help facilitate calculations needed to estimate
     the mean response (count model and zero model combined) of these models. .hurdle.support
     returns a matrix of three rows. The first is the estimated mean for a hurdle model, and the 2nd and
     3rd rows are differentials for the count and zero models, which needed for delta-method calcula-
     tions. To use these, regard the @linfct slot as comprising two sets of columns, for the count and
     zero models respectively. To do the delta method calculations, multiply the rows of the count part
     by its differentials times link$mu.eta evcaluated at that part of the linear predictor. Do the same
     for the zero part, using its differentials and mu.eta. If the resulting matrix is A, then the covariance
     of the mean response is AVA’ where Vis the @V slot of the object.

<a id="p050-b009"></a>

<!-- p050-b009 -->
The function zi.support works the same way, only it is much simpler, and is used to estimate the
     probability of 0 and its differential for either part of a zero-inflated model or hurdle model.

<a id="p050-b010"></a>

<!-- p050-b010 -->
See the code for emm_basis.zeroinfl and emm_basis.hurdle for how these are used with models
     fitted by the pscl package.

<a id="p050-b011"></a>

<!-- p050-b011 -->
Note

<a id="p050-b012"></a>

<!-- p050-b012 -->
Without an explicit data argument, recover_data returns the current version of the dataset. If the
     dataset has changed since the model was fitted, then this will not be the data used to fit the model. It
     is especially important to know this in simulation studies where the data are randomly generated or
     permuted, and in cases where several datasets are processed in one step (e.g., using dplyr). In those
     cases, users should be careful to provide the actual data used to fit the model in the data argument.

<a id="p050-b013"></a>

<!-- p050-b013 -->
See Also
     Vignette on extending emmeans

<a id="page-051"></a>

## PDF page 51

<a id="p051-b001"></a>

<!-- p051-b001 -->
feedlot                                                                               51

<a id="p051-b002"></a>

<!-- p051-b002 -->
Examples

<a id="p051-b003"></a>

<!-- p051-b003 -->
## Not run:                                                          class  'mymod',
#--- If your package provides recover_data and emm_grid methods for
#--- put something like this in your package code -- say in zzz.R:

<a id="p051-b004"></a>

<!-- p051-b004 -->
.onLoad <- function(libname, pkgname) {
      if (requireNamespace("emmeans", quietly = TRUE))
         emmeans::.emm_register("mymod", pkgname)

<a id="p051-b005"></a>

<!-- p051-b005 -->
}

<a id="p051-b006"></a>

<!-- p051-b006 -->
## End(Not run)

<a id="p051-b007"></a>

<!-- p051-b007 -->
feedlot          Feedlot data

<a id="p051-b008"></a>

<!-- p051-b008 -->
Description

<a id="p051-b009"></a>

<!-- p051-b009 -->
This is an unbalanced analysis-of-covariance example, where one covariate is affected by a factor.
     Feeder calves from various herds enter a feedlot, where they are fed one of three diets. The weight
     of the animal at entry is the covariate, and the weight at slaughter is the response.

<a id="p051-b010"></a>

<!-- p051-b010 -->
Usage
     feedlot

<a id="p051-b011"></a>

<!-- p051-b011 -->
Format

<a id="p051-b012"></a>

<!-- p051-b012 -->
A data frame with 67 observations and 4 variables:
     herd a factor with levels 9 16 3 32 24 31 19 36 34 35 33, designating the herd that a feeder calf

<a id="p051-b013"></a>

<!-- p051-b013 -->
came from.
     diet a factor with levels Low Medium High: the energy level of the diet given the animal.
     swt a numeric vector: the weight of the animal at slaughter.
     ewt a numeric vector: the weight of the animal at entry to the feedlot.

<a id="p051-b014"></a>

<!-- p051-b014 -->
Details

<a id="p051-b015"></a>

<!-- p051-b015 -->
The data arise from a Western Regional Research Project conducted at New Mexico State Univer-
     sity. Calves born in 1975 in commercial herds entered a feedlot as yearlings. Both diets and herds
     are of interest as factors. The covariate, ewt, is thought to be dependent on herd due to differ-
     ent genetic backgrounds, breeding history, etc. The levels of herd ordered to similarity of genetic
     background.
     Note: There are some empty cells in the cross-classification of herd and diet.

<a id="p051-b016"></a>

<!-- p051-b016 -->
Source

<a id="p051-b017"></a>

<!-- p051-b017 -->
Urquhart NS (1982) Adjustment in covariates when one factor affects the covariate. Biometrics 38,
     651-660.

<a id="page-052"></a>

## PDF page 52

<a id="p052-b001"></a>

<!-- p052-b001 -->
52                                                                       fiber

<a id="p052-b002"></a>

<!-- p052-b002 -->
Examples
      feedlot.lm <- lm(swt ~ ewt + herd*diet, data = feedlot)

<a id="p052-b003"></a>

<!-- p052-b003 -->
# Obtain EMMs with a separate reference value of ewt for each
      # herd. This reproduces the last part of Table 2 in the reference
      emmeans(feedlot.lm, ~ diet | herd, cov.reduce = ewt ~ herd)

<a id="p052-b004"></a>

<!-- p052-b004 -->
fiber  Fiber data

<a id="p052-b005"></a>

<!-- p052-b005 -->
Description
     Fiber data from Montgomery Design (8th ed.), p.656 (Table 15.10). Useful as a simple analysis-of-
     covariance example.

<a id="p052-b006"></a>

<!-- p052-b006 -->
Usage
     fiber

<a id="p052-b007"></a>

<!-- p052-b007 -->
Format
     A data frame with 15 observations and 3 variables:
     machine a factor with levels A B C. This is the primary factor of interest.
     strength a numeric vector. The response variable.
     diameter a numeric vector. A covariate.

<a id="p052-b008"></a>

<!-- p052-b008 -->
Details
     The goal of the experiment is to compare the mean breaking strength of fibers produced by the
     three machines. When testing this, the technician also measured the diameter of each fiber, and this
     measurement may be used as a concomitant variable to improve precision of the estimates.

<a id="p052-b009"></a>

<!-- p052-b009 -->
Source
     Montgomery, D. C. (2013) Design and Analysis of Experiments (8th ed.). John Wiley and Sons,
     ISBN 978-1-118-14692-7.

<a id="p052-b010"></a>

<!-- p052-b010 -->
Examples
      fiber.lm <- lm(strength ~ diameter + machine, data=fiber)
      ref_grid(fiber.lm)

<a id="p052-b011"></a>

<!-- p052-b011 -->
# Covariate-adjusted means and comparisons
      emmeans(fiber.lm, pairwise ~ machine)

<a id="page-053"></a>

## PDF page 53

<a id="p053-b001"></a>

<!-- p053-b001 -->
hpd.summary                                                         53

<a id="p053-b002"></a>

<!-- p053-b002 -->
hpd.summary       Summarize an emmGrid from a Bayesian model

<a id="p053-b003"></a>

<!-- p053-b003 -->
Description

<a id="p053-b004"></a>

<!-- p053-b004 -->
This function computes point estimates and HPD (or quantile) intervals for each factor combination
     in object@emmGrid. While this function may be called independently, it is called automatically by
     the S3 method summary.emmGrid when the object is based on a Bayesian model. (Note: the level
     argument, or its default, is passed as prob).

<a id="p053-b005"></a>

<!-- p053-b005 -->
Usage

<a id="p053-b006"></a>

<!-- p053-b006 -->
hpd.summary(object, prob, by, type, point.est = median,
        ci.method = get_emm_option("post.ci.method"), delta,
        bias.adjust = get_emm_option("back.bias.adj"), sigma, ...)

<a id="p053-b007"></a>

<!-- p053-b007 -->
Arguments         an emmGrid object having a non-missing post.beta slot
     object
     prob         numeric probability content for HPD intervals (note: when not specified, the
     by           current level option is used; see emm_options)
     type
     point.est    factors to use as by variables
     ci.method
                  prediction type as in summary.emmGrid
     delta
     bias.adjust  function to use to compute the point estimates from the posterior sample for
     sigma        each grid point

<a id="p053-b008"></a>

<!-- p053-b008 -->
...          character value matching "HPD" (default) or "quantile" (but actually not case-
                  sensitive). The default is to use HPD intervals (which are the shortest possible
                  intervals). Alternatively, choosing "quantile" uses the quantiles of the poste-
                  rior having equal tail probabilities.

<a id="p053-b009"></a>

<!-- p053-b009 -->
Numeric equivalence threshold (on the linear predictor scale regardless of type).
                  See the section below on equivalence testing.

<a id="p053-b010"></a>

<!-- p053-b010 -->
Logical value for whether to adjust for bias in back-transforming (type = "response").
                  This requires a value of sigma to exist in the object or be specified.

<a id="p053-b011"></a>

<!-- p053-b011 -->
Error SD assumed for bias correction (when type = "response". If not spec-
                  ified, object@misc$sigma is used, and a warning if it is not found or invalid.
                  Note: sigma may be a vector, as long as it conforms to the number of observa-
                  tions in the posterior sample.

<a id="p053-b012"></a>

<!-- p053-b012 -->
required but not used

<a id="p053-b013"></a>

<!-- p053-b013 -->
Value
     an object of class summary_emm

<a id="page-054"></a>

## PDF page 54

<a id="p054-b001"></a>

<!-- p054-b001 -->
54                                                                                     joint_tests

<a id="p054-b002"></a>

<!-- p054-b002 -->
Equivalence testing note

<a id="p054-b003"></a>

<!-- p054-b003 -->
If delta is positive, two columns labeled p.equiv and odds.eq are appended to the summary.
     p.equiv is the fraction of posterior estimates having absolute values less than delta. The odds.eq
     column is just p.equiv converted to an odds ratio; so it is the posterior odds of equivalence.

<a id="p054-b004"></a>

<!-- p054-b004 -->
A high value of p.equiv is evidence in favor of equivalence. It can be used to obtain something
     equivalent (in spirit) to the frequentist Schuirmann (TOST) procedure, whereby we would conclude
     equivalence at significance level α if the (1 − 2α) confidence interval falls entirely in the interval
     [−δ, δ]. Similarly in the Bayesian context, an equally strong argument for equivalence is obtained
     if p.equiv exceeds 1 − 2α.

<a id="p054-b005"></a>

<!-- p054-b005 -->
A closely related quantity is the ROPE (region of practical equivalence), obtainable via bayestestR::rope(object,
     range = c(-delta, delta)). Its value is approximately 100 * p.equiv / 0.95 if the default ci =
     0.95 is used. See also bayestestR’s issue #567.

<a id="p054-b006"></a>

<!-- p054-b006 -->
Finally, a Bayes factor for equivalence is obtainable by dividing odds.eq by the prior odds of
     equivalence, assessed or elicited separately.

<a id="p054-b007"></a>

<!-- p054-b007 -->
Note

<a id="p054-b008"></a>

<!-- p054-b008 -->
HPD intervals require the coda package to be installed on your system; otherwise an error is thrown.
     (So one way to sidestep that error is to specify ci.method = "quantile").

<a id="p054-b009"></a>

<!-- p054-b009 -->
See Also
     summary.emmGrid

<a id="p054-b010"></a>

<!-- p054-b010 -->
Examples

<a id="p054-b011"></a>

<!-- p054-b011 -->
if (require("coda"))
            emm_example("hpd.summary-coda")
            # Use emm_example("hpd.summary-coda", list = TRUE) # to see just the code

<a id="p054-b012"></a>

<!-- p054-b012 -->
joint_tests       Compute joint tests of the terms in a model

<a id="p054-b013"></a>

<!-- p054-b013 -->
Description

<a id="p054-b014"></a>

<!-- p054-b014 -->
This function produces an analysis-of-variance-like table based on linear functions of predictors in
     a model or emmGrid object. Specifically, the function constructs, for each combination of factors
     (or covariates reduced to two or more levels), a set of (interaction) contrasts via contrast, and then
     tests them using test with joint = TRUE. Optionally, one or more of the predictors may be used as
     by variable(s), so that separate tables of tests are produced for each combination of them.

<a id="page-055"></a>

## PDF page 55

<a id="p055-b001"></a>

<!-- p055-b001 -->
joint_tests                                                            55

<a id="p055-b002"></a>

<!-- p055-b002 -->
Usage
     joint_tests(object, by = NULL, show0df = FALSE, showconf = TRUE,
        cov.reduce = make.meanint(1), ...)

<a id="p055-b003"></a>

<!-- p055-b003 -->
make.meanint(delta = 1, npts = 2)

<a id="p055-b004"></a>

<!-- p055-b004 -->
meanint(x)

<a id="p055-b005"></a>

<!-- p055-b005 -->
make.symmint(ctr, delta = 1, npts = 2)

<a id="p055-b006"></a>

<!-- p055-b006 -->
symmint(ctr)

<a id="p055-b007"></a>

<!-- p055-b007 -->
Arguments        a fitted model, emmGrid, or emm_list. If the latter, its first element is used.
     object
     by          character names of by variables. Separate sets of tests are run for each combi-
     show0df     nation of these.
     showconf
                 logical value; if TRUE, results with zero numerator degrees of freedom are dis-
     cov.reduce  played, if FALSE they are skipped

<a id="p055-b008"></a>

<!-- p055-b008 -->
...         logical value. When we have models with estimability issues (e.g., missing
     delta, ctr  cells), then with showconf = TRUE, we test any remaining effects that are not
     npts        purely due to contrasts of a single term. If found, they are labeled (confounded).
     x           See vignette("xplanations") for more information.

<a id="p055-b009"></a>

<!-- p055-b009 -->
a function. If object is a fitted model, it is replaced by ref_grid(object,
                 cov.reduce = cov.reduce, ...). For this purpose, the functions meanint and
                 symmint are available for returning an interval around the mean or around zero,
                 respectively. Se the section below on covariates.

<a id="p055-b010"></a>

<!-- p055-b010 -->
additional arguments passed to ref_grid and emmeans

<a id="p055-b011"></a>

<!-- p055-b011 -->
arguments for make.meanint and make.symmint. delta sets the distance each
                 side of the center, so that the width of the interval is 2*delta.

<a id="p055-b012"></a>

<!-- p055-b012 -->
number of points to include in the interval

<a id="p055-b013"></a>

<!-- p055-b013 -->
argument for meanint and symmint

<a id="p055-b014"></a>

<!-- p055-b014 -->
Details

<a id="p055-b015"></a>

<!-- p055-b015 -->
In models with only factors, no covariates, these tests correspond to “type III” tests a la SAS, as
     long as equal-weighted averaging is used and there are no estimability issues. When covariates
     are present and they interact with factors, the results depend on how the covariate is handled in
     constructing the reference grid. See the section on covariates below. The point that one must
     always remember is that joint_tests always tests contrasts among EMMs, in the context of the
     reference grid, whereas SAS’s type III tests are tests of model coefficients – which may or may not
     have anything to do with EMMs or contrasts.

<a id="p055-b016"></a>

<!-- p055-b016 -->
Value

<a id="p055-b017"></a>

<!-- p055-b017 -->
a summary_emm object (same as is produced by summary.emmGrid). All effects for which there
     are no estimable contrasts are omitted from the results. There may be an additional row named

<a id="page-056"></a>

## PDF page 56

<a id="p056-b001"></a>

<!-- p056-b001 -->
56                                                                      joint_tests

<a id="p056-b002"></a>

<!-- p056-b002 -->
(confounded) which accounts for additional degrees of freedom for effects not accounted for in
    the preceding rows.

<a id="p056-b003"></a>

<!-- p056-b003 -->
The returned object also includes an "est.fcns" attribute, which is a named list containing the
    linear functions associated with each joint test. Each row of these is standardized to have length 1.
    No estimable functions are included for confounded effects.

<a id="p056-b004"></a>

<!-- p056-b004 -->
make.meanint returns the function function(x) mean(x) + delta * c(-1, 1), and make.symmint(ctr,
    delta) returns the function function(x) ctr + delta * c(-1, 1) (which does not depend on x).
    The cases with delta = 1, meanint = make.meanint(1) and symmint(ctr) = make.symmint(ctr,
    1) are retained for back-compatibility reasons. These functions are available primarily for use with
    cov.reduce.

<a id="p056-b005"></a>

<!-- p056-b005 -->
Dealing with covariates

<a id="p056-b006"></a>

<!-- p056-b006 -->
A covariate (or any other predictor) must have more than one value in the reference grid in order
     to test its effect and be included in the results. Therefore, when object is a model, we default to
     cov.reduce = meanint which sets each covariate at a symmetric interval about its mean. But when
     object is an existing reference grid, it often has only one value for covariates, in which case they
     are excluded from the joint tests.

<a id="p056-b007"></a>

<!-- p056-b007 -->
While having two points is sufficient when the covariate term has a linear trend, you need more than
     two when some kind of curved trend (polynomial, spline, etc.) is present – else joint_tests()
     will not show enough degrees of freedom for terms involving the covariate. You may specify these
     points manually using at, or by including an npts argument in cov.reduce, via make.meanint or
     make.symmint(). With some kinds of curved trends, the joint tests of covariate terms may become
     somewhat meaningless.

<a id="p056-b008"></a>

<!-- p056-b008 -->
Covariates present further complications in that their values in the reference grid can affect the joint
     tests of other effects. When covariates are centered around their means (the default), then the tests
     we obtain can be described as joint tests of covariate-adjusted means; and that is our intended use
     here. However, some software such as SAS and car::Anova adopt the convention of centering
     covariates around zero; and for that purpose, one can use cov.reduce = symmint(0) when calling
     with a model object (or in constructing a reference grid). However, adjusted means with covariates
     set at or around zero do not make much sense in the context of interpreting estimated marginal
     means, unless the covariate means really are zero.

<a id="p056-b009"></a>

<!-- p056-b009 -->
See the examples below with the toy dataset.

<a id="p056-b010"></a>

<!-- p056-b010 -->
Note

<a id="p056-b011"></a>

<!-- p056-b011 -->
joint_tests is flaky with models having nested fixed effects. In some cases, terms that could be
     relevant are not identified, or confounded with unidentifiable terms.

<a id="p056-b012"></a>

<!-- p056-b012 -->
See Also
     test

<a id="p056-b013"></a>

<!-- p056-b013 -->
Examples
      pigs.lm <- lm(log(conc) ~ source * factor(percent), data = pigs)

<a id="p056-b014"></a>

<!-- p056-b014 -->
(jt <- joint_tests(pigs.lm))  ## will be same as type III ANOVA

<a id="page-057"></a>

## PDF page 57

<a id="p057-b001"></a>

<!-- p057-b001 -->
joint_tests                                                                        57

<a id="p057-b002"></a>

<!-- p057-b002 -->
### Estimable functions associated with "percent"
attr(jt, "est.fcns") $ "percent"

<a id="p057-b003"></a>

<!-- p057-b003 -->
joint_tests(pigs.lm, weights = "outer") ## differently weighted

<a id="p057-b004"></a>

<!-- p057-b004 -->
joint_tests(pigs.lm, by = "source")      ## separate joint tests of 'percent'

<a id="p057-b005"></a>

<!-- p057-b005 -->
### Comparisons with type III tests in SAS          27))
toy = data.frame(                                   = toy)

<a id="p057-b006"></a>

<!-- p057-b006 -->
treat = rep(c("A", "B"), c(4, 6)),            and residuals)
      female = c(1, 0, 0, 1, 0, 0, 0, 1, 1, 0 ),
      resp = c(17, 12, 14, 19, 28, 26, 26, 34, 33,
toy.fac = lm(resp ~ treat * factor(female), data
toy.cov = lm(resp ~ treat * female, data = toy)
# (These two models have identical fitted values

<a id="p057-b007"></a>

<!-- p057-b007 -->
# -- SAS output  we'd get  with toy.fac  --               F Value   Pr > F
## Source            DF    Type III SS      Mean Square    404.60   <.0001
## treat               1   488.8928571      488.8928571             0.0002
## female              1    78.8928571       78.8928571      65.29  0.2741
## treat*female        1                       1.7500000      1.45
#                             1.7500000                             Pr > F
# -- SAS output  we'd get                --               F Value   <.0001
## Source            DF    with toy.cov     Mean Square    208.62   0.0002
## treat               1   Type III SS      252.0833333             0.2741
## female              1   252.0833333       78.8928571      65.29
## female*treat        1    78.8928571         1.7500000      1.45

<a id="p057-b008"></a>

<!-- p057-b008 -->
1.7500000

<a id="p057-b009"></a>

<!-- p057-b009 -->
joint_tests(toy.fac)  # female is regarded as a 2-level factor by default
joint_tests(toy.cov)

<a id="p057-b010"></a>

<!-- p057-b010 -->
## Treat 'female' as a numeric covariate (via cov.keep = 0)
## ... then tests depend on where we center things

<a id="p057-b011"></a>

<!-- p057-b011 -->
# Center around the mean
joint_tests(toy.cov, cov.keep = 0, cov.reduce = make.meanint(delta = 1))
# Center around zero (like SAS's results for toy.cov)
joint_tests(toy.cov, cov.keep = 0, cov.reduce = make.symmint(ctr = 0, delta = 1))
# Center around 0.5 (like SAS's results for toy.fac)
joint_tests(toy.cov, cov.keep = 0, cov.reduce = range)

<a id="p057-b012"></a>

<!-- p057-b012 -->
### Example with empty cells and confounded effects
low3 <- unlist(attr(ubds, "cells")[1:3])
ubds.lm <- lm(y ~ A*B*C, data = ubds, subset = -low3)

<a id="p057-b013"></a>

<!-- p057-b013 -->
# Show overall joint tests by C:
ref_grid(ubds.lm, by = "C") |> contrast("consec") |> test(joint = TRUE)

<a id="p057-b014"></a>

<!-- p057-b014 -->
# Break each of the above into smaller components:
joint_tests(ubds.lm, by = "C")

<a id="page-058"></a>

## PDF page 58

<a id="p058-b001"></a>

<!-- p058-b001 -->
58                                                                       lsmeans

<a id="p058-b002"></a>

<!-- p058-b002 -->
lsmeans   Wrappers for alternative naming of EMMs

<a id="p058-b003"></a>

<!-- p058-b003 -->
Description

<a id="p058-b004"></a>

<!-- p058-b004 -->
These are wrappers for emmeans and related functions to provide backward compatibility, or for
     users who may prefer to use other terminology than “estimated marginal means” – namely “least-
     squares means”. These functions also provide the functionality formerly provided by the lsmeans
     package, which is now just a front-end for emmeans.

<a id="p058-b005"></a>

<!-- p058-b005 -->
Usage
     lsmeans(...)
     lstrends(...)
     lsmip(...)
     lsm(...)
     lsmobj(...)
     lsm.options(...)
     get.lsm.option(x, default = emm_defaults[[x]])

<a id="p058-b006"></a>

<!-- p058-b006 -->
Arguments     Arguments passed to the corresponding emxxxx function
     ...      Character name of desired option
     x        default value to return if x not found
     default

<a id="p058-b007"></a>

<!-- p058-b007 -->
Details

<a id="p058-b008"></a>

<!-- p058-b008 -->
For each function with lsxxxx in its name, the same function named emxxxx is called. Any estimator
     names or list items beginning with “em” are replaced with “ls” before the results are returned

<a id="p058-b009"></a>

<!-- p058-b009 -->
Value

<a id="p058-b010"></a>

<!-- p058-b010 -->
The result of the call to emxxxx, suitably modified.
     get.lsm.option and lsm.options remap options from and to corresponding options in the em-
     means options system.

<a id="p058-b011"></a>

<!-- p058-b011 -->
See Also
     emmeans, emtrends, emmip, emm, emmobj, emm_options, get_emm_option

<a id="page-059"></a>

## PDF page 59

<a id="p059-b001"></a>

<!-- p059-b001 -->
make.tran                                                                          59

<a id="p059-b002"></a>

<!-- p059-b002 -->
Examples

<a id="p059-b003"></a>

<!-- p059-b003 -->
pigs.lm <- lm(log(conc) ~ source + factor(percent), data = pigs)
      lsmeans(pigs.lm, "source")

<a id="p059-b004"></a>

<!-- p059-b004 -->
make.tran         Response-transformation extensions

<a id="p059-b005"></a>

<!-- p059-b005 -->
Description

<a id="p059-b006"></a>

<!-- p059-b006 -->
The make.tran function creates the needed information to perform transformations of the response
     variable, including inverting the transformation and estimating variances of back-transformed pre-
     dictions via the delta method. make.tran is similar to make.link, but it covers additional trans-
     formations. The result can be used as an environment in which the model is fitted, or as the tran
     argument in update.emmGrid (when the given transformation was already applied in an existing
     model).

<a id="p059-b007"></a>

<!-- p059-b007 -->
Usage
     make.tran(type = c("genlog", "power", "boxcox", "sympower", "asin.sqrt",
        "atanh", "bcnPower", "scale"), alpha = 1, beta = 0, param, y, inner, ...)

<a id="p059-b008"></a>

<!-- p059-b008 -->
inverse(y)

<a id="p059-b009"></a>

<!-- p059-b009 -->
Arguments         The name of a standard transformation supported by stat::make.link, or of a
     type         special transformation described under Details.
     alpha, beta
     param        Numeric parameters needed for special transformations.

<a id="p059-b010"></a>

<!-- p059-b010 -->
y            If non-missing, this specifies either alpha or c(alpha, beta) (provided for
     inner        backward compatibility). Also, for the same reason, if alpha is of length more
     ...          than 1, it is taken as param.

<a id="p059-b011"></a>

<!-- p059-b011 -->
A numeric response variable used (and required) with type = "scale", where
                  scale(y) determines alpha and beta.

<a id="p059-b012"></a>

<!-- p059-b012 -->
another transformation. See the section on compound transformations

<a id="p059-b013"></a>

<!-- p059-b013 -->
Additional arguments passed to other functions/methods

<a id="p059-b014"></a>

<!-- p059-b014 -->
Value

<a id="p059-b015"></a>

<!-- p059-b015 -->
A list having at least the same elements as those returned by make.link. The linkfun component
     is the transformation itself. Each of the functions is associated with an environment where any
     parameter values are defined.
     inverse returns the reciprocal of its argument. It allows the "inverse" link to be auto-detected as
     a response transformation.

<a id="page-060"></a>

## PDF page 60

<a id="p060-b001"></a>

<!-- p060-b001 -->
60  make.tran

<a id="p060-b002"></a>

<!-- p060-b002 -->
Details

<a id="p060-b003"></a>

<!-- p060-b003 -->
The make.tran function returns a suitable list of functions for several popular transformations.
     Besides being usable with update, the user may use this list as an enclosing environment in fitting
     the model itself, in which case the transformation is auto-detected when the special name linkfun
     (the transformation itself) is used as the response transformation in the call. See the examples below.

<a id="p060-b004"></a>

<!-- p060-b004 -->
The primary purpose of make.tran is to support transformations that require additional parameters,
     specified as alpha and beta; these are the onse shown in the argument-matching list. However,
     standard transformations supported by stats::make.link are also supported. In the following
     discussion of ones requiring parameters, we use α and β to denote alpha and beta, and y to denote
     the response variable. The type argument specifies the following transformations:

<a id="p060-b005"></a>

<!-- p060-b005 -->
"genlog" Generalized logarithmic transformation: logβ(y + α), where y > −α. When β = 0 (the
            default), we use loge(y + α)

<a id="p060-b006"></a>

<!-- p060-b006 -->
"power" Power transformation: (y − β)α, where y > β. When α = 0, log(y − β) is used instead.

<a id="p060-b007"></a>

<!-- p060-b007 -->
"boxcox" The Box-Cox transformation (unscaled by the geometric mean): ((y − β)α − 1)/α,
            where y > β. When α = 0, log(y − β) is used.

<a id="p060-b008"></a>

<!-- p060-b008 -->
"sympower" A symmetrized power transformation on the whole real line: |y − β|α · sign(y − β).
            There are no restrictions on y, but we require α > 0 in order for the transformation to be
            monotone and continuous.

<a id="p060-b009"></a>

<!-- p060-b009 -->
"asin.sqrt" Arcsin-square-root transformation: sin−1(y/α)1/2. Typically, alpha will be either
            1 (default) or 100.

<a id="p060-b010"></a>

<!-- p060-b010 -->
"atanh" Arctanh transformation: tanh−1(y/α). Typically, alpha will be either 1 (default) or 100.

<a id="p060-b011"></a>

<!-- p060-b011 -->
"bcnPower" Box-Cox with negatives allowed, as described for the bcnPower function in the car
            package. It is defined as the Box-Cox transformation (zα − 1)/α of the variable z = y +
            (y2 + β2)1/2. Note that this requires both parameters and that beta > 0.

<a id="p060-b012"></a>

<!-- p060-b012 -->
"scale" This one is a little different than the others, in that alpha and beta are ignored; instead,
            they are determined by calling scale(y, ...). The user should give as y the response variable
            in the model to be fitted to its scaled version.

<a id="p060-b013"></a>

<!-- p060-b013 -->
Note that with the "power", "boxcox", or "sympower" transformations, the argument beta spec-
     ifies a location shift. In the "genpower" transformation, beta specifies the base of the logarithm
     – however, quirkily, the default of beta = 0 is taken to be the natural logarithm. For example,
     make.tran(0.5, 10) sets up the log10(y + 12 ) transformation. In the "bcnPower" transformation,
     beta must be specified as a positive value.

<a id="p060-b014"></a>

<!-- p060-b014 -->
For purposes of back-transformation, the ‘sqrt(y) + sqrt(y+1)’ transformation is treated exactly
                                                                                               √

<a id="p060-b015"></a>

<!-- p060-b015 -->
the same way as ‘2*sqrt(y)’, because both are regarded as estimates of 2 µ.

<a id="p060-b016"></a>

<!-- p060-b016 -->
Cases where make.tran may not be needed

<a id="p060-b017"></a>

<!-- p060-b017 -->
For standard transformations with no parameters, we usually don’t need to use make.tran; just the
     name of the transformation is all that is needed. The functions emmeans, ref_grid, and related ones
     automatically detect response transformations that are recognized by examining the model formula.
     These are log, log2, log10, log1p, sqrt, logit, probit, cauchit, cloglog; as well as (for a
     response variable y) asin(sqrt(y)), asinh(sqrt(y)), atanh(y), and sqrt(y) + sqrt(y+1). In
     addition, any constant multiple of these (e.g., 2*sqrt(y)) is auto-detected and appropriately scaled
     (see also the tran.mult argument in update.emmGrid).

<a id="page-061"></a>

## PDF page 61

<a id="p061-b001"></a>

<!-- p061-b001 -->
make.tran                                                                          61

<a id="p061-b002"></a>

<!-- p061-b002 -->
A few additional transformations may be specified as character strings and are auto-detected: "identity",
"1/mu^2", "inverse", "reciprocal", "log10", "log2", "asin.sqrt", "asinh.sqrt", and "atanh".

<a id="p061-b003"></a>

<!-- p061-b003 -->
Compound transformations

<a id="p061-b004"></a>

<!-- p061-b004 -->
A transformation that is a function of another function can be created by specifying inner for the
                                                                  √

<a id="p061-b005"></a>

<!-- p061-b005 -->
other function. For example, the transformation 1/ y can be created either by make.tran("inverse",
     inner = "sqrt") or by make.tran("power",-0.5). In principle, transformations can be com-
     pounded to any depth. Also, if type is "scale", y is replaced by inner$linkfun(y), because that
     will be the variable that is scaled.

<a id="p061-b006"></a>

<!-- p061-b006 -->
Note

<a id="p061-b007"></a>

<!-- p061-b007 -->
The genlog transformation is technically unneeded, because a response transformation of the form
     log(y + c) is now auto-detected by ref_grid.

<a id="p061-b008"></a>

<!-- p061-b008 -->
We modify certain make.link results in transformations where there is a restriction on valid pre-
     diction values, so that reasonable inverse predictions are obtained, no matter what. For example, if
     a sqrt transformation was used but a predicted value is negative, the inverse transformation is zero
     rather than the square of the prediction. A side effect of this is that it is possible for one or both
     confidence limits, or even a standard error, to be zero.

<a id="p061-b009"></a>

<!-- p061-b009 -->
Examples

<a id="p061-b010"></a>

<!-- p061-b010 -->
# Fit a model using an oddball transformation:
      bctran <- make.tran("boxcox", 0.368)
      warp.bc <- with(bctran,

<a id="p061-b011"></a>

<!-- p061-b011 -->
lm(linkfun(breaks) ~ wool * tension, data = warpbreaks))
      # Obtain back-transformed LS means:
      emmeans(warp.bc, ~ tension | wool, type = "response")

<a id="p061-b012"></a>

<!-- p061-b012 -->
### Using a scaled response...
      # Case where it is auto-detected:
      mod <- lm(scale(yield[, 1]) ~ Variety, data = MOats)
      emmeans(mod, "Variety", type = "response")

<a id="p061-b013"></a>

<!-- p061-b013 -->
# Case where scaling is not auto-detected -- and what to do about it:
      copt <- options(contrasts = c("contr.sum", "contr.poly"))
      mod.aov <- aov(scale(yield[, 1]) ~ Variety + Error(Block), data = MOats)
      emm.aov <- suppressWarnings(emmeans(mod.aov, "Variety", type = "response"))

<a id="p061-b014"></a>

<!-- p061-b014 -->
# Scaling was not retrieved, but we can do:
      emm.aov <- update(emm.aov, tran = make.tran("scale", y = MOats$yield[, 1]))
      emmeans(emm.aov, "Variety", type = "response")

<a id="p061-b015"></a>

<!-- p061-b015 -->
### Compound transformations
      # The following amount to the same thing:
      t1 <- make.tran("inverse", inner = "sqrt")
      t2 <- make.tran("power", -0.5)

<a id="p061-b016"></a>

<!-- p061-b016 -->
options(copt)

<a id="page-062"></a>

## PDF page 62

<a id="p062-b001"></a>

<!-- p062-b001 -->
62                                                                             MOats

<a id="p062-b002"></a>

<!-- p062-b002 -->
## Not run:
      ### An existing model 'mod' was fitted with a y^(2/3) transformation...

<a id="p062-b003"></a>

<!-- p062-b003 -->
ptran = make.tran("power", 2/3)
         emmeans(mod, "treatment", tran = ptran)

<a id="p062-b004"></a>

<!-- p062-b004 -->
## End(Not run)

<a id="p062-b005"></a>

<!-- p062-b005 -->
pigs.lm <- lm(inverse(conc) ~ source + factor(percent), data = pigs)
      emmeans(pigs.lm, "source", type = "response")

<a id="p062-b006"></a>

<!-- p062-b006 -->
MOats  Oats data in multivariate form

<a id="p062-b007"></a>

<!-- p062-b007 -->
Description
     This is the Oats dataset provided in the nlme package, but it is rearranged as one multivariate
     observation per plot.

<a id="p062-b008"></a>

<!-- p062-b008 -->
Usage
     MOats

<a id="p062-b009"></a>

<!-- p062-b009 -->
Format
     A data frame with 18 observations and 3 variables
     Variety a factor with levels Golden Rain, Marvellous, Victory
     Block an ordered factor with levels VI < V < III < IV < II < I
     yield a matrix with 4 columns, giving the yields with nitrogen concentrations of 0, .2, .4, and .6.

<a id="p062-b010"></a>

<!-- p062-b010 -->
Details
     These data arise from a split-plot experiment reported by Yates (1935) and used as an example in
     Pinheiro and Bates (2000) and other texts. Six blocks were divided into three whole plots, randomly
     assigned to the three varieties of oats. The whole plots were each divided into 4 split plots and
     randomized to the four concentrations of nitrogen.

<a id="p062-b011"></a>

<!-- p062-b011 -->
Source
     The dataset Oats in the nlme package.

<a id="p062-b012"></a>

<!-- p062-b012 -->
References
     Pinheiro, J. C. and Bates D. M. (2000) Mixed-Effects Models in S and S-PLUS, Springer, New York.
     (Appendix A.15)
     Yates, F. (1935) Complex experiments, Journal of the Royal Statistical Society Suppl. 2, 181-247

<a id="page-063"></a>

## PDF page 63

<a id="p063-b001"></a>

<!-- p063-b001 -->
models                                                                      63

<a id="p063-b002"></a>

<!-- p063-b002 -->
Examples

<a id="p063-b003"></a>

<!-- p063-b003 -->
MOats.lm <- lm (yield ~ Block + Variety, data = MOats)
      MOats.rg <- ref_grid (MOats.lm, mult.name = "nitro")
      emmeans(MOats.rg, ~ nitro | Variety)

<a id="p063-b004"></a>

<!-- p063-b004 -->
models          Models supported in emmeans

<a id="p063-b005"></a>

<!-- p063-b005 -->
Description

<a id="p063-b006"></a>

<!-- p063-b006 -->
Documentation for models has been moved to a vignette. To access it, use vignette("models",
     "emmeans").

<a id="p063-b007"></a>

<!-- p063-b007 -->
mvcontrast      Multivariate contrasts

<a id="p063-b008"></a>

<!-- p063-b008 -->
Description

<a id="p063-b009"></a>

<!-- p063-b009 -->
This function displays tests of multivariate comparisons or contrasts. The contrasts are constructed
     at each level of the variable in mult.name, and then we do a multivariate test that the vector of
     estimates is equal to null (zero by default). The F statistic and degrees of freedom are determined
     via the Hotelling distribution. that is, if there are m error degrees of freedom and multivariate
     dimensionality d, then the resulting F statistic has degrees of freedom (d, m − d + 1) as shown in
     Hotelling (1931).

<a id="p063-b010"></a>

<!-- p063-b010 -->
Usage

<a id="p063-b011"></a>

<!-- p063-b011 -->
mvcontrast(object, method = "eff", mult.name = object@roles$multresp,
        null = 0, by = object@misc$by.vars, adjust = c("sidak",
        p.adjust.methods), show.ests = FALSE, ...)

<a id="p063-b012"></a>

<!-- p063-b012 -->
Arguments       An object of class emmGrid
     object     A contrast method, per contrast.emmGrid
     method
     mult.name  Character vector of names of the factors whose levels define the multivariate
                means to contrast. If the model itself has a multivariate response, that is what is
     null       used. Otherwise, mult.name must be specified.
     by
                Scalar or conformable vector of null-hypothesis values to test against
     adjust     Any by variable(s). These should not include the primary variables to be con-
                trasted. For convenience, the by variable is nulled-out if it would result in no
     show.ests  primary factors being contrasted.
     ...        Character value of a multiplicity adjustment method ("none" for no adjustment).
                The available adjustment methods are more limited that in contrast, and any
                default adjustment returned via method is ignored.

<a id="p063-b013"></a>

<!-- p063-b013 -->
Logical flag determining whether the multivariate means are displayed
                Additional arguments passed to contrast

<a id="page-064"></a>

## PDF page 64

<a id="p064-b001"></a>

<!-- p064-b001 -->
64                                     mvregrid

<a id="p064-b002"></a>

<!-- p064-b002 -->
Value

<a id="p064-b003"></a>

<!-- p064-b003 -->
An object of class summary_emm containing the multivariate test results; or a list of the estimates and
     the tests if show.ests is TRUE. The test results include the Hotelling T 2 statistic, F ratios, degrees
     of freedom, and P values.

<a id="p064-b004"></a>

<!-- p064-b004 -->
Note

<a id="p064-b005"></a>

<!-- p064-b005 -->
If some interactions among the primary and mult.name factors are absent, the covariance of the
     multivariate means is singular; this situation is accommodated, but the result has reduced degrees
     of freedom and a message is displayed. If there are other abnormal conditions such as non-estimable
     results, estimates are shown as NA.

<a id="p064-b006"></a>

<!-- p064-b006 -->
While designed primarily for testing contrasts, multivariate tests of the mean vector itself can be
     implemented via method = "identity") (see the examples).

<a id="p064-b007"></a>

<!-- p064-b007 -->
References

<a id="p064-b008"></a>

<!-- p064-b008 -->
Hotelling, Harold (1931) "The generalization of Student’s ratio", Annals of Mathematical Statistics
     2(3), 360–378. doi:10.1214/aoms/1177732979

<a id="p064-b009"></a>

<!-- p064-b009 -->
Examples

<a id="p064-b010"></a>

<!-- p064-b010 -->
MOats.lm <- lm(yield ~ Variety + Block, data = MOats)
      MOats.emm <- emmeans(MOats.lm, ~ Variety | rep.meas)
      mvcontrast(MOats.emm, "consec", show.ests = TRUE) # mult.name defaults to rep.meas

<a id="p064-b011"></a>

<!-- p064-b011 -->
# Test each mean against a specified null vector
      mvcontrast(MOats.emm, "identity", name = "Variety",

<a id="p064-b012"></a>

<!-- p064-b012 -->
null = c(80, 100, 120, 140), adjust = "none")
      # (Note 'name' is passed to contrast() and overrides default name "contrast")

<a id="p064-b013"></a>

<!-- p064-b013 -->
# 'mult.name' need not refer to a multivariate response
      mvcontrast(MOats.emm, "trt.vs.ctrl1", mult.name = "Variety")

<a id="p064-b014"></a>

<!-- p064-b014 -->
mvregrid  Multivariate regridding

<a id="p064-b015"></a>

<!-- p064-b015 -->
Description
     This function is similar to regrid except it performs a multivariate transformation. This is useful,
     for instance, in multivariate models that have a compositional response.

<a id="p064-b016"></a>

<!-- p064-b016 -->
Usage
     mvregrid(object, transform = "response", mult.name, newname = mult.name,
        newlevs, fcn, ...)

<a id="page-065"></a>

## PDF page 65

<a id="p065-b001"></a>

<!-- p065-b001 -->
neuralgia                                                                      65

<a id="p065-b002"></a>

<!-- p065-b002 -->
Arguments       An emmGrid object
     object
     transform  The transformation to use in re-gridding. If "response", we apply the inverse
                of the multivariate transformation in object@misc$tran; otherwise, we re-grid
     mult.name  as if transform had been applied to the multivariate response. (Note that this
                will entail first re-gridding to the response scale if necessary.)
     newname
     newlevs    The name of the multivariate factor to be transformed. If missing, we use
     fcn        object@roles$multresp, and throw an error message if it is NULL or ambigu-
     ...        ous; in that case, the user must repeat the call with mult.name specified.

<a id="p065-b003"></a>

<!-- p065-b003 -->
the name to be given to the newly transformed variable

<a id="p065-b004"></a>

<!-- p065-b004 -->
levels of the newly created factor (must conform to the number of columns cre-
                ated by fcn). If missing, we use the column names of the newly created variable.

<a id="p065-b005"></a>

<!-- p065-b005 -->
The multivariate function to apply. If character, we look for it in the namespace
                of the compositions package.

<a id="p065-b006"></a>

<!-- p065-b006 -->
Additional arguments passed to fcn

<a id="p065-b007"></a>

<!-- p065-b007 -->
Details

<a id="p065-b008"></a>

<!-- p065-b008 -->
If a multivariate response transformation was used in fitting the model, its name is auto-detected,
     and in that case we need not specify fcn as long as its inverse can be found in the namespace of the
     compositions package. (That package need not be installed unless fcn is a character value.) For
     some such models, auto-detection process throws a warning message, especially if cbind is also
     present in the model formula.

<a id="p065-b009"></a>

<!-- p065-b009 -->
Currently, no bias-adjustment option is available.

<a id="p065-b010"></a>

<!-- p065-b010 -->
Value
     A new emmGrid object with the newly created factor as its last factor

<a id="p065-b011"></a>

<!-- p065-b011 -->
Examples

<a id="p065-b012"></a>

<!-- p065-b012 -->
if (requireNamespace("compositions"))
            emm_example("mvregrid")
            # Use emm_example("mvregrid", list = TRUE) # to see just the code

<a id="p065-b013"></a>

<!-- p065-b013 -->
neuralgia       Neuralgia data

<a id="p065-b014"></a>

<!-- p065-b014 -->
Description

<a id="p065-b015"></a>

<!-- p065-b015 -->
These data arise from a study of analgesic effects of treatments of elderly patients who have neu-
     ralgia. Two treatments and a placebo are compared. The response variable is whether the patient
     reported pain or not. Researchers recorded the age and gender of 60 patients along with the duration
     of complaint before the treatment began.

<a id="page-066"></a>

## PDF page 66

<a id="p066-b001"></a>

<!-- p066-b001 -->
66                                                                                      nutrition

<a id="p066-b002"></a>

<!-- p066-b002 -->
Usage
     neuralgia

<a id="p066-b003"></a>

<!-- p066-b003 -->
Format

<a id="p066-b004"></a>

<!-- p066-b004 -->
A data frame with 60 observations and 5 variables:

<a id="p066-b005"></a>

<!-- p066-b005 -->
Treatment Factor with 3 levels A, B, and P. The latter is placebo
     Sex Factor with two levels F and M
     Age Numeric covariate – patient’s age in years
     Duration Numeric covariate – duration of the condition before beginning treatment
     Pain Binary response factor with levels No and Yes

<a id="p066-b006"></a>

<!-- p066-b006 -->
Source

<a id="p066-b007"></a>

<!-- p066-b007 -->
Cai, Weijie (2014) Making Comparisons Fair: How LS-Means Unify the Analysis of Linear Models,
     SAS Institute, Inc. Technical paper 142-2014, page 12, http://support.sas.com/resources/
     papers/proceedings14/SAS060-2014.pdf

<a id="p066-b008"></a>

<!-- p066-b008 -->
Examples

<a id="p066-b009"></a>

<!-- p066-b009 -->
# Model and analysis shown in the SAS report:
      neuralgia.glm <- glm(Pain ~ Treatment * Sex + Age, family = binomial(),

<a id="p066-b010"></a>

<!-- p066-b010 -->
data = neuralgia)
      pairs(emmeans(neuralgia.glm, ~ Treatment, at = list(Sex = "F")),

<a id="p066-b011"></a>

<!-- p066-b011 -->
reverse = TRUE, type = "response", adjust = "bonferroni")

<a id="p066-b012"></a>

<!-- p066-b012 -->
nutrition       Nutrition data

<a id="p066-b013"></a>

<!-- p066-b013 -->
Description
     This observational dataset involves three factors, but where several factor combinations are missing.
     It is used as a case study in Milliken and Johnson, Chapter 17, p.202. (You may also find it in the
     second edition, p.278.)

<a id="p066-b014"></a>

<!-- p066-b014 -->
Usage
     nutrition

<a id="page-067"></a>

## PDF page 67

<a id="p067-b001"></a>

<!-- p067-b001 -->
oranges                                                                                67

<a id="p067-b002"></a>

<!-- p067-b002 -->
Format

<a id="p067-b003"></a>

<!-- p067-b003 -->
A data frame with 107 observations and 4 variables:

<a id="p067-b004"></a>

<!-- p067-b004 -->
age a factor with levels 1, 2, 3, 4. Mother’s age group.
     group a factor with levels FoodStamps, NoAid. Whether or not the family receives food stamp

<a id="p067-b005"></a>

<!-- p067-b005 -->
assistance.
     race a factor with levels Black, Hispanic, White. Mother’s race.
     gain a numeric vector (the response variable). Gain score (posttest minus pretest) on knowledge

<a id="p067-b006"></a>

<!-- p067-b006 -->
of nutrition.

<a id="p067-b007"></a>

<!-- p067-b007 -->
Details

<a id="p067-b008"></a>

<!-- p067-b008 -->
A survey was conducted by home economists “to study how much lower-socioeconomic-level moth-
     ers knew about nutrition and to judge the effect of a training program designed to increase their
     knowledge of nutrition.” This is a messy dataset with several empty cells.

<a id="p067-b009"></a>

<!-- p067-b009 -->
Source

<a id="p067-b010"></a>

<!-- p067-b010 -->
Milliken, G. A. and Johnson, D. E. (1984) Analysis of Messy Data – Volume I: Designed Experi-
     ments. Van Nostrand, ISBN 0-534-02713-7.

<a id="p067-b011"></a>

<!-- p067-b011 -->
Examples
      nutr.aov <- aov(gain ~ (group + age + race)^2, data = nutrition)

<a id="p067-b012"></a>

<!-- p067-b012 -->
# Summarize predictions for age group 3
      nutr.emm <- emmeans(nutr.aov, ~ race * group, at = list(age="3"))

<a id="p067-b013"></a>

<!-- p067-b013 -->
emmip(nutr.emm, race ~ group)

<a id="p067-b014"></a>

<!-- p067-b014 -->
# Hispanics seem exceptional; but this doesn't test out due to very sparse data
      pairs(nutr.emm, by = "group")
      pairs(nutr.emm, by = "race")

<a id="p067-b015"></a>

<!-- p067-b015 -->
oranges  Sales of oranges

<a id="p067-b016"></a>

<!-- p067-b016 -->
Description
     This example dataset on sales of oranges has two factors, two covariates, and two responses. There
     is one observation per factor combination.

<a id="p067-b017"></a>

<!-- p067-b017 -->
Usage
     oranges

<a id="page-068"></a>

## PDF page 68

<a id="p068-b001"></a>

<!-- p068-b001 -->
68                                                                                                   pigs

<a id="p068-b002"></a>

<!-- p068-b002 -->
Format

<a id="p068-b003"></a>

<!-- p068-b003 -->
A data frame with 36 observations and 6 variables:

<a id="p068-b004"></a>

<!-- p068-b004 -->
store a factor with levels 1 2 3 4 5 6. The store that was observed.
     day a factor with levels 1 2 3 4 5 6. The day the observation was taken (same for each store).
     price1 a numeric vector. Price of variety 1.
     price2 a numeric vector. Price of variety 2.
     sales1 a numeric vector. Sales (per customer) of variety 1.
     sales2 a numeric vector. Sales (per customer) of variety 2.

<a id="p068-b005"></a>

<!-- p068-b005 -->
Source
     This is (or once was) available as a SAS sample dataset.

<a id="p068-b006"></a>

<!-- p068-b006 -->
References

<a id="p068-b007"></a>

<!-- p068-b007 -->
Littell, R., Stroup W., Freund, R. (2002) SAS For Linear Models (4th edition). SAS Institute. ISBN
     1-59047-023-0.

<a id="p068-b008"></a>

<!-- p068-b008 -->
Examples

<a id="p068-b009"></a>

<!-- p068-b009 -->
# Example on p.244 of Littell et al.
      oranges.lm <- lm(sales1 ~ price1*day, data = oranges)
      emmeans(oranges.lm, "day")

<a id="p068-b010"></a>

<!-- p068-b010 -->
# Example on p.246 of Littell et al.
      emmeans(oranges.lm, "day", at = list(price1 = 0))

<a id="p068-b011"></a>

<!-- p068-b011 -->
# A more sensible model to consider, IMHO (see vignette("interactions"))
      org.mlm <- lm(cbind(sales1, sales2) ~ price1 * price2 + day + store,

<a id="p068-b012"></a>

<!-- p068-b012 -->
data = oranges)

<a id="p068-b013"></a>

<!-- p068-b013 -->
pigs  Effects of dietary protein on free plasma leucine concentration in pigs

<a id="p068-b014"></a>

<!-- p068-b014 -->
Description
     A two-factor experiment with some observations lost

<a id="p068-b015"></a>

<!-- p068-b015 -->
Usage
     pigs

<a id="page-069"></a>

## PDF page 69

<a id="p069-b001"></a>

<!-- p069-b001 -->
plot.emmGrid                                                                   69

<a id="p069-b002"></a>

<!-- p069-b002 -->
Format
     A data frame with 29 observations and 3 variables:

<a id="p069-b003"></a>

<!-- p069-b003 -->
source Source of protein in the diet (factor with 3 levels: fish meal, soybean meal, dried skim milk)
     percent Protein percentage in the diet (numeric with 4 values: 9, 12, 15, and 18)
     conc Concentration of free plasma leucine, in mcg/ml

<a id="p069-b004"></a>

<!-- p069-b004 -->
Source

<a id="p069-b005"></a>

<!-- p069-b005 -->
Windels HF (1964) PhD thesis, Univ. of Minnesota. (Reported as Problem 10.8 in Oehlert G
     (2000) A First Course in Design and Analysis of Experiments, licensed under Creative Commons,
     http://users.stat.umn.edu/~gary/Book.html.) Observations 7, 22, 23, 31, 33, and 35 have
     been omitted, creating a more notable imbalance.

<a id="p069-b006"></a>

<!-- p069-b006 -->
Examples

<a id="p069-b007"></a>

<!-- p069-b007 -->
pigs.lm <- lm(inverse(conc) ~ source + factor(percent), data = pigs)
         emmeans(pigs.lm, "source")

<a id="p069-b008"></a>

<!-- p069-b008 -->
plot.emmGrid  Plot an emmGrid or summary_emm object

<a id="p069-b009"></a>

<!-- p069-b009 -->
Description

<a id="p069-b010"></a>

<!-- p069-b010 -->
Methods are provided to plot EMMs as side-by-side CIs, and optionally to display “comparison
     arrows” for displaying pairwise comparisons.

<a id="p069-b011"></a>

<!-- p069-b011 -->
Usage

<a id="p069-b012"></a>

<!-- p069-b012 -->
## S3 method for class 'emmGrid'
     plot(x, y, type, CIs = TRUE, PIs = FALSE,

<a id="p069-b013"></a>

<!-- p069-b013 -->
comparisons = FALSE, colors, alpha = 0.05, adjust = "tukey",
        int.adjust = "none", intervals, ...)

<a id="p069-b014"></a>

<!-- p069-b014 -->
## S3 method for class 'summary_emm'
     plot(x, y, horizontal = TRUE, CIs = TRUE, xlab, ylab,

<a id="p069-b015"></a>

<!-- p069-b015 -->
facetlab = "label_both", layout, scale = NULL, colors, intervals,
        plotit = TRUE, ...)

<a id="p069-b016"></a>

<!-- p069-b016 -->
Arguments     Object of class emmGrid or summary_emm
     x        (Required but ignored)
     y

<a id="page-070"></a>

## PDF page 70

<a id="p070-b001"></a>

<!-- p070-b001 -->
70                                                                                               plot.emmGrid
     type
                  Character value specifying the type of prediction desired (matching "linear.predictor",
     CIs          "link", or "response"). See details under summary.emmGrid. In addition, the
     PIs          user may specify type = "scale", in which case a transformed scale (e.g., a
                  log scale) is displayed based on the transformation or link function used. Ad-
     comparisons  ditional customization of this scale is available through including arguments to
                  ggplot2::scale_x_continuous in ... .
     colors       Logical value. If TRUE, confidence intervals are plotted for each estimate.
                  Logical value. If TRUE, prediction intervals are plotted for each estimate. If
     alpha        object is a Bayesian model, this requires the ... arguments to include frequentist
     adjust       = TRUE and sigma = (some value). Note that the PIs option is not available with
     int.adjust   summary_emm objects – only for emmGrid objects. Also, prediction intervals are
     intervals    not available with engine = "lattice".
     ...          Logical value. If TRUE, “comparison arrows” are added to the plot, in such a way
     horizontal   that the degree to which arrows overlap reflects as much as possible the signifi-
     xlab         cance of the comparison of the two estimates. (A warning is issued if this can’t
     ylab         be done.) Note that comparison arrows are not available with ‘summary_emm‘
     facetlab     objects.

<a id="p070-b002"></a>

<!-- p070-b002 -->
layout       Optional character vector of colors to use for estimates, CIs, PIs, and comparison
     scale        arrows, respectively. If missing, these are derived from ink, paper, and accent
     plotit       in the theme’s geom element. ink is used for the estimates, accent is used for
                  comparison arrows, and a contrasting color to accent is blended with paper for
                  the intervals. If just one color is given, estimates and intervals are made from
                  various blends of that color and paper, and accent color is used for comparison
                  arrows.

<a id="p070-b003"></a>

<!-- p070-b003 -->
The significance level to use in constructing comparison arrows

<a id="p070-b004"></a>

<!-- p070-b004 -->
Character value: Multiplicity adjustment method for comparison arrows only.

<a id="p070-b005"></a>

<!-- p070-b005 -->
Character value: Multiplicity adjustment method for the plotted confidence in-
                  tervals only.
                  If specified, it is used to set CIs. This is the previous argument name for CIs
                  and is provided for backward compatibility.
                  Additional arguments passed to update.emmGrid, summary.emmGrid, predict.emmGrid,
                  or dotplot

<a id="p070-b006"></a>

<!-- p070-b006 -->
Logical value specifying whether the intervals should be plotted horizontally or
                  vertically

<a id="p070-b007"></a>

<!-- p070-b007 -->
Character label for horizontal axis

<a id="p070-b008"></a>

<!-- p070-b008 -->
Character label for vertical axis

<a id="p070-b009"></a>

<!-- p070-b009 -->
Character or function method used to label facets in a multi-panel plot (with the
                  ggplot engine). Default is "label_both", meaning that both factor names and
                  levels are shown, You can use "label_value" to save space, or "label_context"
                  to decide automatically (often wrongly). See the help page for ggplot2::labellers
                  Numeric value passed to dotplot when engine == "lattice".
                  Object of class trans (in the scales package) to specify a nonlinear scale. This
                  is used in lieu of type = "scale" when plotting a summary_emm object created
                  with type = "response". This is ignored with other types of summaries.
                  Logical value. If TRUE, a graphical object is returned; if FALSE, a data.frame is
                  returned containing all the values used to construct the plot.

<a id="page-071"></a>

## PDF page 71

<a id="p071-b001"></a>

<!-- p071-b001 -->
plot.emmGrid                                                                          71

<a id="p071-b002"></a>

<!-- p071-b002 -->
Value

<a id="p071-b003"></a>

<!-- p071-b003 -->
If plotit = TRUE, a graphical object is returned.

<a id="p071-b004"></a>

<!-- p071-b004 -->
If plotit = FALSE, a data.frame with the table of EMMs that would be plotted. In the latter case,
     the estimate being plotted is named the.emmean, and any factors involved have the same names as
     in the object. Confidence limits are named lower.CL and upper.CL, prediction limits are named
     lpl and upl, and comparison-arrow limits are named lcmpl and ucmpl. There is also a variable
     named pri.fac which contains the factor combinations that are not among the by variables.

<a id="p071-b005"></a>

<!-- p071-b005 -->
Details

<a id="p071-b006"></a>

<!-- p071-b006 -->
If any by variables are in force, the plot is divided into separate panels. For "summary_emm" objects,
     the ... arguments in plot are passed only to dotplot, whereas for "emmGrid" objects, the object
     is updated using ... before summarizing and plotting.

<a id="p071-b007"></a>

<!-- p071-b007 -->
In plots with comparisons = TRUE, the resulting arrows are only approximate, and in some cases
     may fail to accurately reflect the pairwise comparisons of the estimates – especially when estimates
     having large and small standard errors are intermingled in just the wrong way. Note that the maxi-
     mum and minimum estimates have arrows only in one direction, since there is no need to compare
     them with anything higher or lower, respectively. See the vignette("xplanations", "emmeans")
     for details on how these are derived.

<a id="p071-b008"></a>

<!-- p071-b008 -->
If adjust or int.adjust are not supplied, they default to the internal adjust setting saved in
     pairs(x) and x respectively (see update.emmGrid).

<a id="p071-b009"></a>

<!-- p071-b009 -->
Note

<a id="p071-b010"></a>

<!-- p071-b010 -->
In order to play nice with the plotting functions, any variable names that are not syntactically correct
     (e.g., contain spaces) are altered using make.names.

<a id="p071-b011"></a>

<!-- p071-b011 -->
Examples

<a id="p071-b012"></a>

<!-- p071-b012 -->
warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      warp.emm <- emmeans(warp.lm, ~ tension | wool)
      plot(warp.emm)

<a id="p071-b013"></a>

<!-- p071-b013 -->
plot(warp.emm, PIs = TRUE, comparisons = TRUE)

<a id="p071-b014"></a>

<!-- p071-b014 -->
with_emm_options(gg.theme = ggplot2::theme_dark(),
            plot(warp.emm, PIs = TRUE, comparisons = TRUE))

<a id="p071-b015"></a>

<!-- p071-b015 -->
plot(warp.emm, by = NULL, comparisons = TRUE, adjust = "none",
             horizontal = FALSE, colors = "blue")

<a id="p071-b016"></a>

<!-- p071-b016 -->
### Using a transformed scale (also demonstrating 'facetlab' argument)
      pigs.lm <- lm(log(conc + 2) ~ source * factor(percent), data = pigs)
      pigs.emm <- emmeans(pigs.lm, ~ percent | source)
      plot(pigs.emm, type = "scale", breaks = seq(20, 100, by = 10),

<a id="p071-b017"></a>

<!-- p071-b017 -->
facetlab = "label_value")

<a id="p071-b018"></a>

<!-- p071-b018 -->
# Based on a summary.
      # To get a transformed axis, must specify 'scale'; but it does not necessarily

<a id="page-072"></a>

## PDF page 72

<a id="p072-b001"></a>

<!-- p072-b001 -->
72                                                                 pwpm

<a id="p072-b002"></a>

<!-- p072-b002 -->
# have to be the same as the actual response transformation
      pigs.ci <- confint(pigs.emm, type = "response")
      plot(pigs.ci, scale = scales::log10_trans(),

<a id="p072-b003"></a>

<!-- p072-b003 -->
facetlab = \(x) ggplot2::label_both(x, sep = " = "))

<a id="p072-b004"></a>

<!-- p072-b004 -->
pwpm          Pairwise P-value matrix (plus other statistics)

<a id="p072-b005"></a>

<!-- p072-b005 -->
Description

<a id="p072-b006"></a>

<!-- p072-b006 -->
This function presents results from emmeans and pairwise comparisons thereof in a compact way. It
     displays a matrix (or matrices) of estimates, pairwise differences, and P values. The user may opt to
     exclude any of these via arguments means, diffs, and pvals, respectively. To control the direction
     of the pairwise differences, use reverse; and to control what appears in the upper and lower trian-
     gle(s), use flip. Optional arguments are passed to contrast.emmGrid and/or summary.emmGrid,
     making it possible to control what estimates and tests are displayed.

<a id="p072-b007"></a>

<!-- p072-b007 -->
Usage

<a id="p072-b008"></a>

<!-- p072-b008 -->
pwpm(emm, by, reverse = FALSE, pvals = TRUE, means = TRUE,
        diffs = TRUE, flip = FALSE, digits, ...)

<a id="p072-b009"></a>

<!-- p072-b009 -->
Arguments     An emmGrid object
     emm
     by       Character vector of variable(s) in the grid to condition on. These will create
              different matrices, one for each level or level-combination. If missing, by is set
     reverse  to emm@misc$by.vars. Grid factors not in by are the primary factors: whose
              levels or level combinations are compared pairwise.
     pvals
     means    Logical value passed to pairs.emmGrid. Thus, FALSE specifies "pairwise"
     diffs    comparisons (earlier vs. later), and TRUE specifies "revpairwise" comparisons
     flip     (later vs. earlier).

<a id="p072-b010"></a>

<!-- p072-b010 -->
digits   Logical value. If TRUE, the pairwise differences of the EMMs are included in
     ...      each matrix according to flip.

<a id="p072-b011"></a>

<!-- p072-b011 -->
Logical value. If TRUE, the estimated marginal means (EMMs) from emm are
              included in the matrix diagonal(s).

<a id="p072-b012"></a>

<!-- p072-b012 -->
Logical value. If TRUE, the pairwise differences of the EMMs are included in
              each matrix according to flip.

<a id="p072-b013"></a>

<!-- p072-b013 -->
Logical value that determines where P values and differences are placed. FALSE
              places the P values in the upper triangle and differences in the lower, and TRUE
              does just the opposite.

<a id="p072-b014"></a>

<!-- p072-b014 -->
Integer. Number of digits to display. If missing, an optimal number of digits is
              determined.

<a id="p072-b015"></a>

<!-- p072-b015 -->
Additional arguments passed to contrast.emmGrid and summary.emmGrid. You
              should not include method here, because pairwise comparisons are always used.

<a id="page-073"></a>

## PDF page 73

<a id="p073-b001"></a>

<!-- p073-b001 -->
pwpp                                                                                       73

<a id="p073-b002"></a>

<!-- p073-b002 -->
Value
     A matrix or ‘list‘ of matrices, one for each ‘by‘ level.

<a id="p073-b003"></a>

<!-- p073-b003 -->
Note
     If emm is the result of a Bayesian analysis, pwpm is based on a frequentist analysis

<a id="p073-b004"></a>

<!-- p073-b004 -->
See Also
     A graphical display of essentially the same results is available from pwpp

<a id="p073-b005"></a>

<!-- p073-b005 -->
Examples
      warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      warp.emm <- emmeans(warp.lm, ~ tension | wool)

<a id="p073-b006"></a>

<!-- p073-b006 -->
pwpm(warp.emm)

<a id="p073-b007"></a>

<!-- p073-b007 -->
# use dot options to specify noninferiority tests
      pwpm(warp.emm, by = NULL, side = ">", delta = 5, adjust = "none")

<a id="p073-b008"></a>

<!-- p073-b008 -->
pwpp         Pairwise P-value plot

<a id="p073-b009"></a>

<!-- p073-b009 -->
Description
     Constructs a plot of P values associated with pairwise comparisons of estimated marginal means.

<a id="p073-b010"></a>

<!-- p073-b010 -->
Usage

<a id="p073-b011"></a>

<!-- p073-b011 -->
pwpp(emm, method = "pairwise", by, sort = TRUE, values = TRUE,
        rows = ".", xlab, ylab, xsub = "", plim = numeric(0), add.space = 0,
        aes, ...)

<a id="p073-b012"></a>

<!-- p073-b012 -->
Arguments    An emmGrid object
     emm
     method  Character or list. Passed to contrast, and defines the contrasts to be dis-
             played. Any contrast method may be used, provided that each contrast in-
     by      cludes one coefficient of 1, one coefficient of -1, and the rest 0. That is, calling
             contrast(object, method) produces a set of comparisons, each with one es-
             timate minus another estimate.

<a id="p073-b013"></a>

<!-- p073-b013 -->
Character vector of variable(s) in the grid to condition on. These will create
             different panels, one for each level or level-combination. Grid factors not in
             by are the primary factors: whose levels or level combinations are compared
             pairwise.

<a id="page-074"></a>

## PDF page 74

<a id="p074-b001"></a>

<!-- p074-b001 -->
74                                                                                                       pwpp
     sort
                Logical value. If TRUE, levels of the factor combinations are ordered by their
     values     marginal means. If FALSE, they appear in order based on the existing ordering
                of the factor levels involved. Note that the levels are ordered the same way in
     rows       all panels, and in many cases this implies that the means in any particular panel
                will not be ordered even when sort = TRUE.
     xlab
     ylab       Logical value. If TRUE, the values of the EMMs are included in the plot. When
     xsub       there are several side-by-side panels due to by variable(s), the labels showing
     plim       values start stealing a lot of space from the plotting area; in those cases, it may
     add.space  be desirable to specify FALSE or use rows so that some panels are vertically
                stacked.
     aes
                Character vector of which by variable(s) are used to define rows of the panel
     ...        layout. Those variables in by not included in rows define columns in the array
                of panels. A "." indicates that only one row is used, so all panels are stacked
                side-by-side.

<a id="p074-b002"></a>

<!-- p074-b002 -->
Character label to use in place of the default for the P-value axis.

<a id="p074-b003"></a>

<!-- p074-b003 -->
Character label to use in place of the default for the primary-factor axis.

<a id="p074-b004"></a>

<!-- p074-b004 -->
Character label used as caption at the lower right of the plot.

<a id="p074-b005"></a>

<!-- p074-b005 -->
numeric vector of value(s) between 0 and 1. These are included among the
                observed p values so that the range of tick marks includes at least the range of
                plim. Choosing plim = c(0,1) will ensure the widest possible range.

<a id="p074-b006"></a>

<!-- p074-b006 -->
Numeric value to adjust amount of space used for value labels. Positioning of
                value labels is tricky, and depends on how many panels and the physical size
                of the plotting region. This parameter allows the user to adjust the position.
                Changing it by one unit should shift the position by about one character width
                (right if positive, left if negative). Note that this interacts with aes$label below.

<a id="p074-b007"></a>

<!-- p074-b007 -->
optional named list of lists. Entries considered are point, segment, and label,
                and contents are passed to the respective ggplot2::geom_xxx() functions. These
                affect rendering of points, line segments joining them, and value labels. Defaults
                are point = list(size = 2), segment = list(), and label = list(size = 2.5).

<a id="p074-b008"></a>

<!-- p074-b008 -->
Additional arguments passed to contrast and summary.emmGrid, as well as to
                geom_segment and geom_label

<a id="p074-b009"></a>

<!-- p074-b009 -->
Details

<a id="p074-b010"></a>

<!-- p074-b010 -->
Factor levels (or combinations thereof) are plotted on the vertical scale, and P values are plotted on
     the horizontal scale. Each P value is plotted twice – at vertical positions corresponding to the levels
     being compared – and connected by a line segment. Thus, it is easy to visualize which P values are
     small and large, and which levels are compared. In addition, factor levels are color-coded, and the
     points and half-line segments appear in the color of the other level. The P-value scale is nonlinear,
     so as to stretch-out smaller P values and compress larger ones. P values smaller than 0.0004 are
     altered and plotted in a way that makes them more distinguishable from one another.

<a id="p074-b011"></a>

<!-- p074-b011 -->
If xlab, ylab, and xsub are not provided, reasonable labels are created. xsub is used to note special
     features; e.g., equivalence thresholds or one-sided tests.

<a id="page-075"></a>

## PDF page 75

<a id="p075-b001"></a>

<!-- p075-b001 -->
qdrg                                                                              75

<a id="p075-b002"></a>

<!-- p075-b002 -->
Note

<a id="p075-b003"></a>

<!-- p075-b003 -->
If emm is the result of a Bayesian analysis, the plot is based on summaries with frequentist =
     TRUE.
     The ggplot2 and scales packages must be installed in order for pwpp to work.

<a id="p075-b004"></a>

<!-- p075-b004 -->
Additional plot aesthetics are available by adding them to the returned object; see the examples

<a id="p075-b005"></a>

<!-- p075-b005 -->
See Also
     A numerical display of essentially the same results is available from pwpm

<a id="p075-b006"></a>

<!-- p075-b006 -->
Examples

<a id="p075-b007"></a>

<!-- p075-b007 -->
pigs.lm <- lm(log(conc) ~ source * factor(percent), data = pigs)
      emm = emmeans(pigs.lm, ~ percent | source)
      pwpp(emm)
      pwpp(emm, method = "trt.vs.ctrl1", type = "response", side = ">")

<a id="p075-b008"></a>

<!-- p075-b008 -->
# custom aesthetics:
      my.aes <- list(point = list(shape = "square"),

<a id="p075-b009"></a>

<!-- p075-b009 -->
segment = list(linetype = "dashed", color = "red"),
                            label = list(family = "serif", fontface = "italic"))
      my.pal <- c("darkgreen", "blue", "magenta", "orange")
      pwpp(emm, aes = my.aes) + ggplot2::scale_color_manual(values = my.pal)

<a id="p075-b010"></a>

<!-- p075-b010 -->
qdrg  Quick and dirty reference grid

<a id="p075-b011"></a>

<!-- p075-b011 -->
Description

<a id="p075-b012"></a>

<!-- p075-b012 -->
This function may make it possible to compute a reference grid for a model object that is otherwise
     not supported.

<a id="p075-b013"></a>

<!-- p075-b013 -->
Usage

<a id="p075-b014"></a>

<!-- p075-b014 -->
qdrg(formula, data, coef, vcov, df, mcmc, object, subset, weights, contrasts,
        link, qr, ordinal, ...)

<a id="p075-b015"></a>

<!-- p075-b015 -->
## Default S3 method:
     qdrg(formula = stats::formula(object),

<a id="p075-b016"></a>

<!-- p075-b016 -->
data = try(recover_data.lm(object), silent = TRUE),
        coef = stats::coef(object), vcov = stats::vcov(object),
        df = stats::df.residual(object), mcmc, object, subset,
        weights = stats::weights(object), contrasts = object$contrasts,
        link = ifelse(!is.null(lnk <- object$family$link), lnk, object$link),
        qr = object$qr, ordinal, ...)

<a id="page-076"></a>

## PDF page 76

<a id="p076-b001"></a>

<!-- p076-b001 -->
76              qdrg

<a id="p076-b002"></a>

<!-- p076-b002 -->
Arguments       Formula for the fixed effects
     formula
     data       Dataset containing the variables in the model
     coef
     vcov       Fixed-effect regression coefficients (must conform to formula)
     df
     mcmc       Variance-covariance matrix of the fixed effects
     object
                Error degrees of freedom
     subset
     weights    Posterior sample of fixed-effect coefficients
     contrasts
     link       Optional model object. This rarely works!; but if provided, we try to set other
     qr         arguments based on an expectation that ‘object‘ has a similar structure to ‘lm‘
     ordinal    objects. See Details.
                Subset of data used in fitting the model
     ...
                Weights used in fitting the model

<a id="p076-b003"></a>

<!-- p076-b003 -->
List of contrasts specified in fitting the model

<a id="p076-b004"></a>

<!-- p076-b004 -->
Link function (character or list) used, if a generalized linear model. (Note: re-
                sponse transformations are auto-detected from formula)
                QR decomposition of the model matrix; used only if there are NAs in coef.
                list with elements dim and mode. ordinal$dim (integer) is the number of lev-
                els in an ordinal response. If ordinal is provided, the intercept terms are modi-
                fied appropriate to predicting an ordinal response, as described in vignette("models"),
                Section O, using ordinal$mode as the mode argument (if not provided, "latent"
                is assumed). (All modes are supported except ‘scale‘) For this to work, we ex-
                pect the first ordinal$dim - 1 elements of coef to be the estimated threshold
                parameters, followed by the coefficients for the linear predictor. Also, if mode
                requires back-transforming (e.g., "prob" or "mean.class"), the user may need
                to supply the link for it to work correctly.
                Optional arguments passed to ref_grid

<a id="p076-b005"></a>

<!-- p076-b005 -->
Details

<a id="p076-b006"></a>

<!-- p076-b006 -->
Usually, you need to provide either object; or formula, coef, vcov, data, and perhaps other pa-
     rameters. It is often fairly straightforward to figure out how to get these from the model object; see
     the documentation for the model class that was fitted. Sometimes one or more of these quantities
     contains extra parameters, and if so, you may need to subset them to make everything conformable.
     For a given formula and data, you can find out what is needed via colnames(model.matrix(formula,
     data)). (However, for an ordinal model, we expect the first ordinal.dim - 1 coefficients to re-
     place (Intercept). And for a multivariate model, we expect coef to be a matrix with these row
     names, and vcov to have as many rows and columns as the total number of elements of coef.)

<a id="p076-b007"></a>

<!-- p076-b007 -->
If object is specified, this function serves as a generic for dispatching a method for object’s class.
     See the arguments for qdrg.default to see how the arguments are determined by default. For many
     lm- or glm-like models, it may suffice override just one or two of these defaults. The possibility of
     a custom qdrg method also provides a minimal way for package developers to provide emmeans
     support: it doesn’t allow directly applying emmeans() on the model, but at least the user can obtain
     a reference grid, and then go from there. Note that when using a ‘qdrg‘ method, it is best for the

<a id="page-077"></a>

## PDF page 77

<a id="p077-b001"></a>

<!-- p077-b001 -->
qdrg                                                                                 77

<a id="p077-b002"></a>

<!-- p077-b002 -->
user to specify ‘object =‘ explicitly in the call, since ‘object‘ is not the first argument of ‘qdrg()‘.
However, if the first argument is not a formula, the function is retried with it as object.

<a id="p077-b003"></a>

<!-- p077-b003 -->
The functions qdrg and emmobj are close cousins, in that they both produce emmGrid objects. When
starting with summary statistics for an existing grid, emmobj is more useful, while qdrg is more
useful when starting from a fitted model.

<a id="p077-b004"></a>

<!-- p077-b004 -->
Value
     An emmGrid object constructed from the arguments

<a id="p077-b005"></a>

<!-- p077-b005 -->
Rank deficiencies

<a id="p077-b006"></a>

<!-- p077-b006 -->
Different model-fitting packages take different approaches when the model matrix is singular, but
     qdrg tries to reconcile them by comparing the linear functions created by formula to coefs and
     vcov. We may then use the estimability package to determine what quantities are estimable. For
     reconciling to work properly, coef should be named and vcov should have dimnames. To dis-
     able this name-matching action, remove the names from coef, e.g., by calling unname(). No
     reconciliation is attempted in multivariate-response cases. For more details on estimability, see the
     documentation in the estimability package.

<a id="p077-b007"></a>

<!-- p077-b007 -->
Note

<a id="p077-b008"></a>

<!-- p077-b008 -->
For backwards compatibility, an argument ordinal.dim is invisibly supported as part of ..., and
     if present, sets ordinal = list(dim = ordinal.dim, mode = "latent")

<a id="p077-b009"></a>

<!-- p077-b009 -->
See Also
     emmobj for an alternative way to construct an emmGrid.

<a id="p077-b010"></a>

<!-- p077-b010 -->
Examples

<a id="p077-b011"></a>

<!-- p077-b011 -->
# In these examples, use emm_example(..., list = TRUE) # to see just the code

<a id="p077-b012"></a>

<!-- p077-b012 -->
if (require(biglm, quietly = TRUE))
            emm_example("qdrg-biglm")

<a id="p077-b013"></a>

<!-- p077-b013 -->
if (require(coda, quietly = TRUE) && require(lme4, quietly = TRUE))
            emm_example("qdrg-coda")

<a id="p077-b014"></a>

<!-- p077-b014 -->
if (require(ordinal, quietly = TRUE))
            emm_example("qdrg-ordinal")

<a id="page-078"></a>

## PDF page 78

<a id="p078-b001"></a>

<!-- p078-b001 -->
78                                                                           rbind.emmGrid

<a id="p078-b002"></a>

<!-- p078-b002 -->
rbind.emmGrid      Combine or subset emmGrid objects

<a id="p078-b003"></a>

<!-- p078-b003 -->
Description

<a id="p078-b004"></a>

<!-- p078-b004 -->
These functions provide methods for rbind and [ that may be used to combine emmGrid objects
     together, or to extract a subset of cases. The primary reason for doing this would be to obtain
     multiplicity-adjusted results for smaller or larger families of tests or confidence intervals.

<a id="p078-b005"></a>

<!-- p078-b005 -->
Usage
     ## S3 method for class 'emmGrid'
     rbind(..., deparse.level = 1, adjust = "bonferroni")

<a id="p078-b006"></a>

<!-- p078-b006 -->
## S3 method for class 'emmGrid'
     e1 + e2

<a id="p078-b007"></a>

<!-- p078-b007 -->
## S3 method for class 'emmGrid'
     x[i, adjust, drop.levels = TRUE, ...]

<a id="p078-b008"></a>

<!-- p078-b008 -->
## S3 method for class 'emmGrid'
     head(x, n = 6, ...)

<a id="p078-b009"></a>

<!-- p078-b009 -->
## S3 method for class 'emmGrid'
     tail(x, n = 6, ...)

<a id="p078-b010"></a>

<!-- p078-b010 -->
## S3 method for class 'emmGrid'
     subset(x, subset, ...)

<a id="p078-b011"></a>

<!-- p078-b011 -->
## S3 method for class 'emm_list'
     rbind(..., which, adjust = "bonferroni")

<a id="p078-b012"></a>

<!-- p078-b012 -->
## S3 method for class 'summary_emm'
     rbind(..., which)

<a id="p078-b013"></a>

<!-- p078-b013 -->
force_regular(object)

<a id="p078-b014"></a>

<!-- p078-b014 -->
Arguments

<a id="p078-b015"></a>

<!-- p078-b015 -->
...                In rbind, object(s) of class emmGrid or summary_emm.  In others, additional
                       arguments passed to other methods
    deparse.level
    adjust             (required but not used)
    e1, e2, x, object  Character value passed to update.emmGrid
    i                  Objects of class emmGrid

<a id="p078-b016"></a>

<!-- p078-b016 -->
Integer vector of indexes

<a id="page-079"></a>

## PDF page 79

<a id="p079-b001"></a>

<!-- p079-b001 -->
rbind.emmGrid                                                                79

<a id="p079-b002"></a>

<!-- p079-b002 -->
drop.levels    Logical value. If TRUE, the "levels" slot in the returned object is updated to
               hold only the predictor levels that actually occur
n              integer number of entries to include (or exclude if negative)
subset         logical expression indicating which rows of the grid to keep
which          Integer vector of subset of elements to use; if missing, we use all elements.

<a id="p079-b003"></a>

<!-- p079-b003 -->
Value

<a id="p079-b004"></a>

<!-- p079-b004 -->
A revised object of class emmGrid

<a id="p079-b005"></a>

<!-- p079-b005 -->
The result of e1 + e2 is the same as rbind(e1, e2)

<a id="p079-b006"></a>

<!-- p079-b006 -->
The rbind method for emm_list objects simply combines the emmGrid objects comprising the first
     element of .... Note that the returned object is not yet summarized, so any adjust parameters
     apply to the combined emmGrid.

<a id="p079-b007"></a>

<!-- p079-b007 -->
The rbind method for summary_emm objects (or a list thereof) returns a single summary_emm ob-
     ject. This combined object preserves any adjusted P values or confidence limits in the original
     summaries, since those quantities have already been computed.

<a id="p079-b008"></a>

<!-- p079-b008 -->
force_regular adds extra (invisible) rows to an emmGrid object to make it a regular grid (all
     combinations of factors). This regular structure is needed by emmeans. An object can become
     irregular by, for example, subsetting rows, or by obtaining contrasts of a nested structure.

<a id="p079-b009"></a>

<!-- p079-b009 -->
Note

<a id="p079-b010"></a>

<!-- p079-b010 -->
rbind throws an error if there are incompatibilities in the objects’ coefficients, covariance struc-
     tures, etc. But they are allowed to have different factors; a missing level '.' is added to factors as
     needed.

<a id="p079-b011"></a>

<!-- p079-b011 -->
These functions generally reset by.vars to NULL; so if you want to keep any “by” variables, you
     should follow-up with update.emmGrid.

<a id="p079-b012"></a>

<!-- p079-b012 -->
Examples

<a id="p079-b013"></a>

<!-- p079-b013 -->
warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      warp.rg <- ref_grid(warp.lm)

<a id="p079-b014"></a>

<!-- p079-b014 -->
# Do all pairwise comparisons within rows or within  columns,    adjustment
# all considered as one faily of tests:              except for
w.t <- pairs(emmeans(warp.rg, ~ wool | tension))
t.w <- pairs(emmeans(warp.rg, ~ tension | wool))
rbind(w.t, t.w, adjust = "mvt")
update(w.t + t.w, adjust = "fdr") ## same as above

<a id="p079-b015"></a>

<!-- p079-b015 -->
# Show only 3 of the 6 cases
summary(warp.rg[c(2, 4, 5)])

<a id="p079-b016"></a>

<!-- p079-b016 -->
# After-the-fact 'at' specification
subset(warp.rg, wool == "A") ## or warp.rg |> subset(wool == "A")

<a id="p079-b017"></a>

<!-- p079-b017 -->
### Working with 'emm_list' objects

<a id="page-080"></a>

## PDF page 80

<a id="p080-b001"></a>

<!-- p080-b001 -->
80                                                                                ref_grid

<a id="p080-b002"></a>

<!-- p080-b002 -->
mod <- lm(conc ~ source + factor(percent), data = pigs)
      all <- emmeans(mod, list(src = pairwise ~ source, pct = consec ~ percent))
      rbind(all, which = c(2, 4), adjust = "mvt")

<a id="p080-b003"></a>

<!-- p080-b003 -->
### Irregular object
      tmp <- warp.rg[-1]
      ## emmeans(tmp, "tension") # will fail because tmp is irregular
      emmeans(force_regular(tmp), "tension") # will show some results

<a id="p080-b004"></a>

<!-- p080-b004 -->
ref_grid         Create a reference grid from a fitted model

<a id="p080-b005"></a>

<!-- p080-b005 -->
Description

<a id="p080-b006"></a>

<!-- p080-b006 -->
Using a fitted model object, determine a reference grid for which estimated marginal means are
     defined. The resulting ref_grid object encapsulates all the information needed to calculate EMMs
     and make inferences on them.

<a id="p080-b007"></a>

<!-- p080-b007 -->
Usage

<a id="p080-b008"></a>

<!-- p080-b008 -->
ref_grid(object, at, cov.reduce = mean,
        cov.keep = get_emm_option("cov.keep"), mult.names, mult.levs,
        options = get_emm_option("ref_grid"), data, df, type, regrid, nesting,
        offset, sigma, counterfactuals, nuisance = character(0), non.nuisance,
        wt.nuis = "equal", rg.limit = get_emm_option("rg.limit"), ...)

<a id="p080-b009"></a>

<!-- p080-b009 -->
Arguments        An object produced by a supported model-fitting function, such as lm. Many
     object      models are supported. See vignette("models", "emmeans").
     at
     cov.reduce  Optional named list of levels for the corresponding variables
     cov.keep
                 A function, logical value, or formula; or a named list of these. Each covariate
     mult.names  not specified in cov.keep or at is reduced according to these specifications. See
                 the section below on “Using cov.reduce and cov.keep”.
     mult.levs
                 Character vector: names of covariates that are not to be reduced; these are
                 treated as factors and used in weighting calculations. cov.keep may also in-
                 clude integer value(s), and if so, the maximum of these is used to set a threshold
                 such that any covariate having no more than that many unique values is auto-
                 matically included in cov.keep.

<a id="p080-b010"></a>

<!-- p080-b010 -->
Character value: the name(s) to give to the pseudo-factor(s) whose levels delin-
                 eate the elements of a multivariate response. If this is provided, it overrides the
                 default name(s) used for class(object) when it has a multivariate response
                 (e.g., the default is "rep.meas" for "mlm" objects).

<a id="p080-b011"></a>

<!-- p080-b011 -->
A named list of levels for the dimensions of a multivariate response. If there
                 is more than one element, the combinations of levels are used, in expand.grid
                 order. The (total) number of levels must match the number of dimensions. If
                 mult.name is specified, this argument is ignored.

<a id="page-081"></a>

## PDF page 81

<a id="p081-b001"></a>

<!-- p081-b001 -->
ref_grid                                                                                81

<a id="p081-b002"></a>

<!-- p081-b002 -->
options          If non-NULL, a named list of arguments to pass to update.emmGrid, just after

<a id="p081-b003"></a>

<!-- p081-b003 -->
the object is constructed.

<a id="p081-b004"></a>

<!-- p081-b004 -->
data             A data.frame to use to obtain information about the predictors (e.g. factor
                 levels). If missing, then recover_data is used to attempt to reconstruct the
                 data. See the note with recover_data for an important precaution.

<a id="p081-b005"></a>

<!-- p081-b005 -->
df               Numeric value. This is equivalent to specifying options(df = df). See update.emmGrid.

<a id="p081-b006"></a>

<!-- p081-b006 -->
type             Character value. If provided, this is saved as the "predict.type" setting. See
                 update.emmGrid and the section below on prediction types and transformations.

<a id="p081-b007"></a>

<!-- p081-b007 -->
regrid           Character, logical, or list. If non-missing, the reference grid is reconstructed via
                 regrid with the argument transform = regrid. See the section below on pre-
                 diction types and transformations. Note: This argument was named transform
                 in version 1.7.2 and earlier. For compatibility with old code, transform is still
                 accepted if found among ..., as long as it doesn’t match tran.

<a id="p081-b008"></a>

<!-- p081-b008 -->
nesting          If the model has nested fixed effects, this may be specified here via a character
                 vector or named list specifying the nesting structure. Specifying nesting

<a id="p081-b009"></a>

<!-- p081-b009 -->
overrides any nesting structure that is automatically detected. See the section

<a id="p081-b010"></a>

<!-- p081-b010 -->
below on Recovering or Overriding Model Information.

<a id="p081-b011"></a>

<!-- p081-b011 -->
offset           Numeric scalar value (if a vector, only the first element is used). This may

<a id="p081-b012"></a>

<!-- p081-b012 -->
be used to add an offset, or override offsets based on the model. A common
                 usage would be to specify offset = 0 for a Poisson regression model, so that

<a id="p081-b013"></a>

<!-- p081-b013 -->
predictions from the reference grid become rates relative to the offset that had

<a id="p081-b014"></a>

<!-- p081-b014 -->
been specified in the model.

<a id="p081-b015"></a>

<!-- p081-b015 -->
sigma            Numeric value to use for subsequent predictions or back-transformation bias

<a id="p081-b016"></a>

<!-- p081-b016 -->
adjustments. If not specified, we use sigma(object), if available, and NULL

<a id="p081-b017"></a>

<!-- p081-b017 -->
otherwise. Note: This applies only when the family is "gaussian"; for other

<a id="p081-b018"></a>

<!-- p081-b018 -->
families, sigma is set to NA and cannot be overridden.

<a id="p081-b019"></a>

<!-- p081-b019 -->
counterfactuals

<a id="p081-b020"></a>

<!-- p081-b020 -->
counterfactuals specifies character names of counterfactual factors. If this is

<a id="p081-b021"></a>

<!-- p081-b021 -->
non-missing, a reference grid is created consisting of combinations of counter-

<a id="p081-b022"></a>

<!-- p081-b022 -->
factual levels and the actual levels of those same factors. This grid is always

<a id="p081-b023"></a>

<!-- p081-b023 -->
converted to the response transformation scale and averaged over the actual fac-

<a id="p081-b024"></a>

<!-- p081-b024 -->
tor levels. See the section below on counterfactuals.
nuisance, non.nuisance, wt.nuis

<a id="p081-b025"></a>

<!-- p081-b025 -->
If nuisance is a vector of predictor names, those predictors are omitted from the

<a id="p081-b026"></a>

<!-- p081-b026 -->
reference grid. Instead, the result will be as if we had averaged over the levels of
                 those factors, with either equal or proportional weights as specified in wt.nuis
                 (see the weights argument in emmeans). The factors in nuisance must not inter-

<a id="p081-b027"></a>

<!-- p081-b027 -->
act with other factors, not even other nuisance factors. Specifying nuisance fac-

<a id="p081-b028"></a>

<!-- p081-b028 -->
tors can save considerable storage and computation time, and help avoid exceed-
                 ing the maximum reference-grid size (get_emm_option("rg.limit")). (Note:
                 For certain models where the emm_basis method returns a re-gridded parame-

<a id="p081-b029"></a>

<!-- p081-b029 -->
terization, nuisance factors cannot be used, and an error is thrown.)

<a id="p081-b030"></a>

<!-- p081-b030 -->
rg.limit         Integer limit on the number of reference-grid rows to allow (checked before any

<a id="p081-b031"></a>

<!-- p081-b031 -->
multivariate responses are included).

<a id="p081-b032"></a>

<!-- p081-b032 -->
...              Optional arguments passed to summary.emmGrid, emm_basis, and recover_data,

<a id="p081-b033"></a>

<!-- p081-b033 -->
such as params, vcov. (see Covariance matrix below), or options such as mode

<a id="p081-b034"></a>

<!-- p081-b034 -->
for specific model types (see vignette("models", "emmeans")).

<a id="page-082"></a>

## PDF page 82

<a id="p082-b001"></a>

<!-- p082-b001 -->
82  ref_grid

<a id="p082-b002"></a>

<!-- p082-b002 -->
Details

<a id="p082-b003"></a>

<!-- p082-b003 -->
To users, the ref_grid function itself is important because most of its arguments are in effect
     arguments of emmeans and related functions, in that those functions pass their ... arguments to
     ref_grid.

<a id="p082-b004"></a>

<!-- p082-b004 -->
The reference grid consists of combinations of independent variables over which predictions are
     made. Estimated marginal means are defined as these predictions, or marginal averages thereof.
     The grid is determined by first reconstructing the data used in fitting the model (see recover_data),
     or by using the data.frame provided in data.

<a id="p082-b005"></a>

<!-- p082-b005 -->
By “independent variables,” we mean (in most cases) the results of all.vars() applied to the
     fixed-effects part of the right-hand side of the model formula. Any random effects are excluded.
     Thus, if the model formula in an lme4::lmer call is yield ~ fert + seed*density + log(rain) +
     (1|block/plot), the independent variables are fert, seed, density, and rain (not log(rain)).
     In multivariate models, the dimension of the multivariate response is also considered an independent
     variable.

<a id="p082-b006"></a>

<!-- p082-b006 -->
The default reference grid is determined by the observed levels of any factors, the ordered unique
     values of character-valued predictors, and the results of cov.reduce for numeric predictors. These
     may be overridden using at. See also the section below on recovering/overriding model informa-
     tion.

<a id="p082-b007"></a>

<!-- p082-b007 -->
Value

<a id="p082-b008"></a>

<!-- p082-b008 -->
An object of the S4 class "emmGrid" (see emmGrid-class). These objects encapsulate everything
     needed to do calculations and inferences for estimated marginal means, and contain nothing that
     depends on the model-fitting procedure.

<a id="p082-b009"></a>

<!-- p082-b009 -->
Using cov.reduce and cov.keep

<a id="p082-b010"></a>

<!-- p082-b010 -->
The cov.keep argument was not available in emmeans versions 1.4.1 and earlier. Any covariates
     named in this list are treated as if they are factors: all the unique levels are kept in the reference grid.
     The user may also specify an integer value, in which case any covariate having no more than that
     number of unique values is implicitly included in cov.keep. The default for cov.keep is set and
     retrieved via the emm_options framework, and the system default is "2", meaning that covariates
     having only two unique values are automatically treated as two-level factors. See also the Note
     below on backward compatibility.

<a id="p082-b011"></a>

<!-- p082-b011 -->
There is a subtle distinction between including a covariate in cov.keep and specifying its values
     manually in at: Covariates included in cov.keep are treated as factors for purposes of weight-
     ing, while specifying levels in at will not include the covariate in weighting. See the mtcars.lm
     example below for an illustration.

<a id="p082-b012"></a>

<!-- p082-b012 -->
cov.reduce may be a function, logical value, formula, or a named list of these. If a single function,
     it is applied to each covariate. If logical and TRUE, mean is used. If logical and FALSE, it is equivalent
     to including all covariates in cov.keep. Use of ‘cov.reduce = FALSE’ is inadvisable because it can
     result in a huge reference grid; it is far better to use cov.keep.

<a id="p082-b013"></a>

<!-- p082-b013 -->
If a formula (which must be two-sided), then a model is fitted to that formula using lm; then in the
     reference grid, its response variable is set to the results of predict for that model, with the reference
     grid as newdata. (This is done after the reference grid is determined.) A formula is appropriate
     here when you think experimental conditions affect the covariate as well as the response.

<a id="page-083"></a>

## PDF page 83

<a id="p083-b001"></a>

<!-- p083-b001 -->
ref_grid  83

<a id="p083-b002"></a>

<!-- p083-b002 -->
To allow for situations where a simple lm() call as described above won’t be adequate, a formula
of the form ext ~ fcnname is also supported, where the left-hand side may be ext, extern, or
external (and must not be a predictor name) and the right-hand side is the name of an existing
function. The function is called with one argument, a data frame with columns for each variable
in the reference grid. The function is expected to use that frame as new data to be used to obtain
predictions for one or more models; and it should return a named list or data frame with replacement
values for one or more of the covariates.

<a id="p083-b003"></a>

<!-- p083-b003 -->
If cov.reduce is a named list, then the above criteria are used to determine what to do with co-
variates named in the list. (However, formula elements do not need to be named, as those names
are determined from the formulas’ left-hand sides.) Any unresolved covariates are reduced using
"mean".

<a id="p083-b004"></a>

<!-- p083-b004 -->
Any cov.reduce of cov.keep specification for a covariate also named in at is ignored.

<a id="p083-b005"></a>

<!-- p083-b005 -->
Interdependent covariates

<a id="p083-b006"></a>

<!-- p083-b006 -->
Care must be taken when covariate values depend on one another. For example, when a polynomial
     model was fitted using predictors x, x2 (equal to x^2), and x3 (equal to x^3), the reference grid will
     by default set x2 and x3 to their means, which is inconsistent. The user should instead use the at
     argument to set these to the square and cube of mean(x). Better yet, fit the model using a formula
     involving poly(x, 3) or I(x^2) and I(x^3); then there is only x appearing as a covariate; it will
     be set to its mean, and the model matrix will have the correct corresponding quadratic and cubic
     terms.

<a id="p083-b007"></a>

<!-- p083-b007 -->
Matrix covariates

<a id="p083-b008"></a>

<!-- p083-b008 -->
Support for covariates that appear in the dataset as matrices is very limited. If the matrix has but
     one column, it is treated like an ordinary covariate. Otherwise, with more than one column, each
     column is reduced to a single reference value – the result of applying cov.reduce to each column
     (averaged together if that produces more than one value); you may not specify values in at; and
     they are not treated as variables in the reference grid, except for purposes of obtaining predictions.

<a id="p083-b009"></a>

<!-- p083-b009 -->
Recovering or overriding model information

<a id="p083-b010"></a>

<!-- p083-b010 -->
Ability to support a particular class of object depends on the existence of recover_data and
     emm_basis methods – see extending-emmeans for details. The call methods("recover_data")
     will help identify these.

<a id="p083-b011"></a>

<!-- p083-b011 -->
Data. In certain models, (e.g., results of glmer.nb), it is not possible to identify the original dataset.
     In such cases, we can work around this by setting data equal to the dataset used in fitting the model,
     or a suitable subset. Only the complete cases in data are used, so it may be necessary to exclude
     some unused variables. Using data can also help save computing, especially when the dataset is
     large. In any case, data must represent all factor levels used in fitting the model. It cannot be used
     as an alternative to at. (Note: If there is a pattern of NAs that caused one or more factor levels to be
     excluded when fitting the model, then data should also exclude those levels.)

<a id="p083-b012"></a>

<!-- p083-b012 -->
Covariance matrix. By default, the variance-covariance matrix for the fixed effects is obtained
     from object, usually via its vcov method. However, the user may override this via a vcov. argu-
     ment, specifying a matrix or a function. If a matrix, it must be square and of the same dimension
     and parameter order of the fixed effects. If a function, must return a suitable matrix when it is called
     with arguments (object, ...). Be careful with possible unintended conflicts with arguments in

<a id="page-084"></a>

## PDF page 84

<a id="p084-b001"></a>

<!-- p084-b001 -->
84  ref_grid

<a id="p084-b002"></a>

<!-- p084-b002 -->
...; for example, sandwich::vcovHAC() has optional arguments adjust and weights that may
    be intended for emmeans() but will also be passed to vcov.().

<a id="p084-b003"></a>

<!-- p084-b003 -->
Nested factors. Having a nesting structure affects marginal averaging in emmeans in that it is done
    separately for each level (or combination thereof) of the grouping factors. ref_grid tries to discern

<a id="p084-b004"></a>

<!-- p084-b004 -->
which factors are nested in other factors, but it is not always obvious, and if it misses some, the user
    must specify this structure via nesting; or later using update.emmGrid. The nesting argument
    may be a character vector, a named list, or NULL. If a list, each name should be the name of a sin-
    gle factor in the grid, and its entry a character vector of the name(s) of its grouping factor(s). nested
    may also be a character value of the form "factor1 %in% (factor2*factor3)" (the parentheses

<a id="p084-b005"></a>

<!-- p084-b005 -->
are optional). If there is more than one such specification, they may be appended separated by

<a id="p084-b006"></a>

<!-- p084-b006 -->
commas, or as separate elements of a character vector. For example, these specifications are equiv-
    alent: nesting = list(state = "country", city = c("state", "country"), nesting = "state
    %in% country, city %in% (state*country)", and nesting = c("state %in% country", "city
    %in% state*country").

<a id="p084-b007"></a>

<!-- p084-b007 -->
Predictors with subscripts and data-set references

<a id="p084-b008"></a>

<!-- p084-b008 -->
When the fitted model contains subscripts or explicit references to data sets, the reference grid may
     optionally be post-processed to simplify the variable names, depending on the simplify.names op-
     tion (see emm_options), which by default is TRUE. For example, if the model formula is data1$resp
     ~ data1$trt + data2[[3]] + data2[["cov"]], the simplified predictor names (for use, e.g., in the
     specs for emmeans) will be trt, data2[[3]], and cov. Numerical subscripts are not simplified; nor
     are variables having simplified names that coincide, such as if data2$trt were also in the model.

<a id="p084-b009"></a>

<!-- p084-b009 -->
Please note that this simplification is performed after the reference grid is constructed. Thus, non-
     simplified names must be used in the at argument (e.g., at = list(`data2["cov"]` = 2:4).

<a id="p084-b010"></a>

<!-- p084-b010 -->
If you don’t want names simplified, use emm_options(simplify.names = FALSE).

<a id="p084-b011"></a>

<!-- p084-b011 -->
Prediction types and transformations

<a id="p084-b012"></a>

<!-- p084-b012 -->
Transformations can exist because of a link function in a generalized linear model, or as a response
     transformation, or even both. In many cases, they are auto-detected, for example a model formula of
     the form sqrt(y) ~ .... Even transformations containing multiplicative or additive constants, such
     as 2*sqrt(y + pi) ~ ..., are auto-detected. A response transformation of y + 1 ~ ... is not auto-
     detected, but I(y + 1) ~ ... is interpreted as identity(y + 1) ~ .... A warning is issued if it gets
     too complicated. Complex transformations like the Box-Cox transformation are not auto-detected;
     but see the help page for make.tran for information on some advanced methods.

<a id="p084-b013"></a>

<!-- p084-b013 -->
There is a subtle difference between specifying ‘type = "response"’ and ‘regrid = "response"’.
     While the summary statistics for the grid itself are the same, subsequent use in emmeans will yield
     different results if there is a response transformation or link function. With ‘type = "response"’,
     EMMs are computed by averaging together predictions on the linear-predictor scale and then back-
     transforming to the response scale; while with ‘regrid = "response"’, the predictions are already
     on the response scale so that the EMMs will be the arithmetic means of those response-scale pre-
     dictions. To add further to the possibilities, geometric means of the response-scale predictions are
     obtainable via ‘regrid = "log", type = "response"’. See also the help page for regrid.

<a id="p084-b014"></a>

<!-- p084-b014 -->
Order-of-processing issues: The regrid argument, if present, is acted on immediately after the
     reference grid is constructed, while some of the ... arguments may be used to update the object
     at the very end. Thus, code like ref_grid(mod, tran = "sqrt", regrid = "response") will not

<a id="page-085"></a>

## PDF page 85

<a id="p085-b001"></a>

<!-- p085-b001 -->
ref_grid  85

<a id="p085-b002"></a>

<!-- p085-b002 -->
work correctly if the intention was to specify the response transformation, because the re-grid is
done before it processes tran = "sqrt". To get the intended result, do regrid(ref_grid(mod,
tran = "sqrt"), transform = "response").

<a id="p085-b003"></a>

<!-- p085-b003 -->
Counterfactuals

<a id="p085-b004"></a>

<!-- p085-b004 -->
If counterfactuals is specified, the rows of the entire dataset become part of the reference grid,
     and the other reference levels are confined to those named in counterfactuals. In this type of
     analysis (called G-computation), we substitute (or impute) each combination of counterfactual lev-
     els into the entire dataset. Thus, predictions from this grid are those of each observation under each
     of the counterfactual levels. For this to make sense, we require an assumption of exchangeability of
     these levels.

<a id="p085-b005"></a>

<!-- p085-b005 -->
This grid is always converted to the response scale, as G-computation on the linear-predictor scale
     produces the same results as ordinary weighted EMMs. If we have counterfactual factors A, B,
     the reference grid also includes factors actual_A, actual_B which are used to track which obser-
     vations originally had the A, B levels before they were changed by the counterfactuals code. We
     average the response-scale predictions for each combination of actual levels and imputed levels
     (and multivariate levels, if any). See additional discussion of how emmeans handles counterfactuals
     under that documentation.

<a id="p085-b006"></a>

<!-- p085-b006 -->
Currently, counterfactuals are not supported when the reference grid requires post-processing (e.g.,
     ordinal models with mode = "prob"). Cases where we have nested factor levels can be complicated
     if mixed-in with counterfactuals, and we make no guarantees. Note that past implementations
     included arguments wt.counter and avg.counter, which are now deprecated and are just ignored
     if specified.

<a id="p085-b007"></a>

<!-- p085-b007 -->
Optional side effect

<a id="p085-b008"></a>

<!-- p085-b008 -->
If the save.ref_grid option is set to TRUE (see emm_options), The most recent result of ref_grid,
     whether called directly or indirectly via emmeans, emtrends, or some other function that calls one
     of these, is saved in the user’s environment as .Last.ref_grid. This facilitates checking what
     reference grid was used, or reusing the same reference grid for further calculations. This automatic
     saving is disabled by default, but may be enabled via ‘emm_options(save.ref_grid = TRUE)’.

<a id="p085-b009"></a>

<!-- p085-b009 -->
Note

<a id="p085-b010"></a>

<!-- p085-b010 -->
The system default for cov.keep causes models containing indicator variables to be handled differ-
     ently than in emmeans version 1.4.1 or earlier. To replicate older analyses, change the default via
     ‘emm_options(cov.keep = character(0))’.

<a id="p085-b011"></a>

<!-- p085-b011 -->
Some earlier versions of emmeans offer a covnest argument. This is now obsolete; if covnest is
     specified, it is harmlessly ignored. Cases where it was needed are now handled appropriately via
     the code associated with cov.keep.

<a id="p085-b012"></a>

<!-- p085-b012 -->
See Also

<a id="p085-b013"></a>

<!-- p085-b013 -->
Reference grids are of class emmGrid, and several methods exist for them – for example summary.emmGrid.
     Reference grids are fundamental to emmeans. Supported models are detailed in vignette("models",
     "emmeans"). See update.emmGrid for details of arguments that can be in options (or in ...).

<a id="page-086"></a>

## PDF page 86

<a id="p086-b001"></a>

<!-- p086-b001 -->
86                                                                             ref_grid

<a id="p086-b002"></a>

<!-- p086-b002 -->
Examples

<a id="p086-b003"></a>

<!-- p086-b003 -->
fiber.lm <- lm(strength ~ machine*diameter, data = fiber)
      ref_grid(fiber.lm)

<a id="p086-b004"></a>

<!-- p086-b004 -->
ref_grid(fiber.lm, at = list(diameter = c(15, 25)))

<a id="p086-b005"></a>

<!-- p086-b005 -->
## Not run:
      # We could substitute the sandwich estimator vcovHAC(fiber.lm)
      # as follows:
      summary(ref_grid(fiber.lm, vcov. = sandwich::vcovHAC))

<a id="p086-b006"></a>

<!-- p086-b006 -->
## End(Not run)

<a id="p086-b007"></a>

<!-- p086-b007 -->
# If we thought that the machines affect the diameters
      # (admittedly not plausible in this example), then we should use:
      ref_grid(fiber.lm, cov.reduce = diameter ~ machine)

<a id="p086-b008"></a>

<!-- p086-b008 -->
### Model with indicator variables as predictors:
      mtcars.lm <- lm(mpg ~ disp + wt + vs * am, data = mtcars)
      (rg.default <- ref_grid(mtcars.lm))
      (rg.nokeep <- ref_grid(mtcars.lm, cov.keep = character(0)))
      (rg.at <- ref_grid(mtcars.lm, at = list(vs = 0:1, am = 0:1)))

<a id="p086-b009"></a>

<!-- p086-b009 -->
# Two of these have the same grid but different weights:
      rg.default@grid
      rg.at@grid

<a id="p086-b010"></a>

<!-- p086-b010 -->
### Using cov.reduce formulas...
      # Above suggests we can vary disp indep. of other factors - unrealistic
      rg.alt <- ref_grid(mtcars.lm, at = list(wt = c(2.5, 3, 3.5)),

<a id="p086-b011"></a>

<!-- p086-b011 -->
cov.reduce = disp ~ vs * wt)
      rg.alt@grid

<a id="p086-b012"></a>

<!-- p086-b012 -->
# Alternative to above where we model sqrt(disp)
      disp.mod <- lm(sqrt(disp) ~ vs * wt, data = mtcars)
      disp.fun <- function(dat)

<a id="p086-b013"></a>

<!-- p086-b013 -->
list(disp = predict(disp.mod, newdata = dat)^2)
      rg.alt2 <- ref_grid(mtcars.lm, at = list(wt = c(2.5, 3, 3.5)),

<a id="p086-b014"></a>

<!-- p086-b014 -->
cov.reduce = external ~ disp.fun)
      rg.alt2@grid

<a id="p086-b015"></a>

<!-- p086-b015 -->
# Multivariate example
MOats.lm = lm(yield ~ Block + Variety, data = MOats)
ref_grid(MOats.lm, mult.names = "nitro")
# Silly illustration of how to use 'mult.levs' to make comb's of two factors
ref_grid(MOats.lm, mult.levs = list(T=LETTERS[1:2], U=letters[1:2]))

<a id="p086-b016"></a>

<!-- p086-b016 -->
# Comparing estimates with and without counterfactuals
neuralgia.glm <- glm(Pain ~ Treatment + Sex + Age + Duration,

<a id="p086-b017"></a>

<!-- p086-b017 -->
family = binomial(), data = neuralgia)
emmeans(neuralgia.glm, "Treatment", type = "response")

<a id="page-087"></a>

## PDF page 87

<a id="p087-b001"></a>

<!-- p087-b001 -->
regrid                                                                                    87

<a id="p087-b002"></a>

<!-- p087-b002 -->
emmeans(neuralgia.glm, "Treatment", counterfactuals = "Treatment")

<a id="p087-b003"></a>

<!-- p087-b003 -->
# Using 'params'
require("splines")
my.knots = c(2.5, 3, 3.5)
mod = lm(Sepal.Length ~ Species * ns(Sepal.Width, knots = my.knots), data = iris)
## my.knots is not a predictor, so need to name it in 'params'
ref_grid(mod, params = "my.knots")

<a id="p087-b004"></a>

<!-- p087-b004 -->
regrid             Reconstruct a reference grid with a new transformation or simulations

<a id="p087-b005"></a>

<!-- p087-b005 -->
Description

<a id="p087-b006"></a>

<!-- p087-b006 -->
The typical use of this function is to cause EMMs to be computed on a different scale, e.g., the
     back-transformed scale rather than the linear-predictor scale. In other words, if you want back-
     transformed results, do you want to average and then back-transform, or back-transform and then
     average?

<a id="p087-b007"></a>

<!-- p087-b007 -->
Usage

<a id="p087-b008"></a>

<!-- p087-b008 -->
regrid(object, transform = c("response", "mu", "unlink", "none", "pass",
        links), inv.link.lbl = "response", predict.type,
        bias.adjust = get_emm_option("back.bias.adj"), sigma, N.sim,
        sim = mvtnorm::rmvnorm, ...)

<a id="p087-b009"></a>

<!-- p087-b009 -->
Arguments          An object of class emmGrid
     object
     transform     Character, list, or logical value. If "response", "mu", or TRUE, the inverse
                   transformation is applied to the estimates in the grid (but if there is both a
     inv.link.lbl  link function and a response transformation, "mu" back-transforms only the link
                   part); if "none" or FALSE, object is re-gridded so that its bhat slot contains
                   predict(object) and its linfct slot is the identity. Any internal transfor-
                   mation information is preserved. If transform = "pass", the object is not re-
                   gridded in any way (this may be useful in conjunction with N.sim).

<a id="p087-b010"></a>

<!-- p087-b010 -->
If transform is a character value in links (which is the set of valid arguments
                   for the make.link function, excepting "identity"), or if transform is a list of
                   the same form as returned by make.links or make.tran, the results are formu-
                   lated as if the response had been transformed with that link function.

<a id="p087-b011"></a>

<!-- p087-b011 -->
Character value. This applies only when transform is in links, and is used to
                   label the predictions if subsequently summarized with type = "response".

<a id="page-088"></a>

## PDF page 88

<a id="p088-b001"></a>

<!-- p088-b001 -->
88                                                 regrid

<a id="p088-b002"></a>

<!-- p088-b002 -->
predict.type  Character value. If provided, the returned object is updated with the given type
    bias.adjust   to use by default by summary.emmGrid (see update.emmGrid). This may be
    sigma         useful if, for example, when one specifies transform = "log" but desires sum-
    N.sim         maries to be produced by default on the response scale.
    sim
    ...           Logical value for whether to adjust for bias in back-transforming (transform =
                  "response"). This requires a valid value of sigma to exist in the object or be
                  specified.

<a id="p088-b003"></a>

<!-- p088-b003 -->
Error SD assumed for bias correction (when transform = "response" and a
                  transformation is in effect). If not specified, object@misc$sigma is used, and a
                  warning is issued if it is not found.

<a id="p088-b004"></a>

<!-- p088-b004 -->
Integer value. If specified and object is based on a frequentist model (i.e., does
                  not have a posterior sample), then a fake posterior sample is generated using the
                  function sim.

<a id="p088-b005"></a>

<!-- p088-b005 -->
A function of three arguments (no names are assumed). If N.sim is supplied with
                  a frequentist model, this function is called with respective arguments N.sim,
                  object@bhat, and object@V. The default is the multivariate normal distribu-
                  tion.

<a id="p088-b006"></a>

<!-- p088-b006 -->
Ignored.

<a id="p088-b007"></a>

<!-- p088-b007 -->
Details

<a id="p088-b008"></a>

<!-- p088-b008 -->
The regrid function reparameterizes an existing ref.grid so that its linfct slot is the identity
     matrix and its bhat slot consists of the estimates at the grid points. If transform is TRUE, the
     inverse transform is applied to the estimates. Outwardly, when transform = "response", the result
     of summary.emmGrid after applying regrid is identical to the summary of the original object using
     ‘type="response"’. But subsequent EMMs or contrasts will be conducted on the new scale –
     which is the reason this function exists.

<a id="p088-b009"></a>

<!-- p088-b009 -->
This function may also be used to simulate a sample of regression coefficients for a frequentist
     model for subsequent use as though it were a Bayesian model. To do so, specify a value for N.sim
     and a sample is simulated using the function sim. The grid may be further processed in accordance
     with the other arguments; or if transform = "pass", it is simply returned with the only change
     being the addition of the simulated sample.

<a id="p088-b010"></a>

<!-- p088-b010 -->
Value
     An emmGrid object with the requested changes

<a id="p088-b011"></a>

<!-- p088-b011 -->
Degrees of freedom

<a id="p088-b012"></a>

<!-- p088-b012 -->
In cases where the degrees of freedom depended on the linear function being estimated (e.g., Sat-
     terthwaite method), the d.f. from the reference grid are saved, and a kind of “containment” method
     is substituted in the returned object, whereby the calculated d.f. for a new linear function will be
     the minimum d.f. among those having nonzero coefficients. This is kind of an ad hoc method,
     and it can over-estimate the degrees of freedom in some cases. An annotation is displayed below
     any subsequent summary results stating that the degrees-of-freedom method is inherited from the
     previous method at the time of re-gridding.

<a id="page-089"></a>

## PDF page 89

<a id="p089-b001"></a>

<!-- p089-b001 -->
str.emmGrid                                                             89

<a id="p089-b002"></a>

<!-- p089-b002 -->
Note

<a id="p089-b003"></a>

<!-- p089-b003 -->
Another way to use regrid is to supply a regrid argument to ref_grid (either directly of indirectly
     via emmeans), in which case its value is passed to regrid as transform. This is often a simpler
     approach if the reference grid has not already been constructed.

<a id="p089-b004"></a>

<!-- p089-b004 -->
Examples

<a id="p089-b005"></a>

<!-- p089-b005 -->
pigs.lm <- lm(log(conc) ~ source + factor(percent), data = pigs)
      rg <- ref_grid(pigs.lm)

<a id="p089-b006"></a>

<!-- p089-b006 -->
# This will yield EMMs as GEOMETRIC means of concentrations:
      (emm1 <- emmeans(rg, "source", type = "response"))
      pairs(emm1) ## We obtain RATIOS

<a id="p089-b007"></a>

<!-- p089-b007 -->
# This will yield EMMs as ARITHMETIC means of concentrations:
      (emm2 <- emmeans(regrid(rg, transform = "response"), "source"))
      pairs(emm2) ## We obtain DIFFERENCES
      # Same result, useful if we hadn't already created 'rg'
      # emm2 <- emmeans(pigs.lm, "source", regrid = "response")

<a id="p089-b008"></a>

<!-- p089-b008 -->
# Simulate a sample of regression coefficients
      set.seed(2.71828)
      rgb <- regrid(rg, N.sim = 200, transform = "pass")
      emmeans(rgb, "source", type = "response") ## similar to emm1

<a id="p089-b009"></a>

<!-- p089-b009 -->
str.emmGrid  Miscellaneous methods for emmGrid objects

<a id="p089-b010"></a>

<!-- p089-b010 -->
Description
     Miscellaneous methods for emmGrid objects

<a id="p089-b011"></a>

<!-- p089-b011 -->
Usage
     ## S3 method for class 'emmGrid'
     str(object, ...)

<a id="p089-b012"></a>

<!-- p089-b012 -->
## S3 method for class 'emmGrid'
     print(x, ..., export = FALSE)

<a id="p089-b013"></a>

<!-- p089-b013 -->
## S3 method for class 'emmGrid'
     vcov(object, ..., sep = get_emm_option("sep"))

<a id="p089-b014"></a>

<!-- p089-b014 -->
linfct(object, ...)

<a id="p089-b015"></a>

<!-- p089-b015 -->
## Default S3 method:
     linfct(object, ...)

<a id="page-090"></a>

## PDF page 90

<a id="p090-b001"></a>

<!-- p090-b001 -->
90                                                               summary.emmGrid

<a id="p090-b002"></a>

<!-- p090-b002 -->
Arguments            An emmGrid object
     object
     ...             (required but not used)
     x
     export          An emmGrid object

<a id="p090-b003"></a>

<!-- p090-b003 -->
sep             Logical value. If FALSE, the object is printed. If TRUE, a list is invisibly returned,
                     which contains character elements named summary and annotations that may
                     be saved or displayed as the user sees fit. summary is a character matrix (or list of
                     such matrices, if a by variable is in effect). annotations is a character vector of
                     the annotations that would have been printed below the summary or summaries.

<a id="p090-b004"></a>

<!-- p090-b004 -->
separator for pasting levels in creating row and column names for vcov() results

<a id="p090-b005"></a>

<!-- p090-b005 -->
Value

<a id="p090-b006"></a>

<!-- p090-b006 -->
The vcov method returns a symmetric matrix of variances and covariances for predict.emmGrid(object,
     type = "lp")
     The linfct function and method returns the linfct slot of object.

<a id="p090-b007"></a>

<!-- p090-b007 -->
Examples

<a id="p090-b008"></a>

<!-- p090-b008 -->
warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      warp.emm <- emmeans(warp.lm, ~ tension | wool)
      vcov(warp.emm) |> zapsmall()

<a id="p090-b009"></a>

<!-- p090-b009 -->
vcov(pairs(warp.emm), sep = "|") |> zapsmall()

<a id="p090-b010"></a>

<!-- p090-b010 -->
summary.emmGrid  Summaries, predictions, intervals, and tests for emmGrid objects

<a id="p090-b011"></a>

<!-- p090-b011 -->
Description

<a id="p090-b012"></a>

<!-- p090-b012 -->
These are the primary methods for obtaining numerical or tabular results from an emmGrid object.
     summary.emmGrid is the general function for summarizing emmGrid objects. It also serves as the
     print method for these objects; so for convenience, summary() arguments may be included in calls
     to functions such as emmeans and contrast that construct emmGrid objects. Note that by default,
     summaries for Bayesian models are diverted to hpd.summary.

<a id="p090-b013"></a>

<!-- p090-b013 -->
Usage

<a id="p090-b014"></a>

<!-- p090-b014 -->
## S3 method for class 'emmGrid'
     summary(object, infer, level, adjust, by,

<a id="p090-b015"></a>

<!-- p090-b015 -->
cross.adjust = "none", type, df, calc, null, delta, side, frequentist,
        bias.adjust = get_emm_option("back.bias.adj"), sigma, ...)

<a id="p090-b016"></a>

<!-- p090-b016 -->
## S3 method for class 'emmGrid'
     confint(object, parm, level = 0.95, ...)

<a id="page-091"></a>

## PDF page 91

<a id="p091-b001"></a>

<!-- p091-b001 -->
summary.emmGrid                                                91

<a id="p091-b002"></a>

<!-- p091-b002 -->
test(object, null, ...)

<a id="p091-b003"></a>

<!-- p091-b003 -->
## S3 method for class 'emmGrid'
test(object, null = 0, joint = FALSE, verbose = FALSE,

<a id="p091-b004"></a>

<!-- p091-b004 -->
rows, by, status = FALSE, ...)

<a id="p091-b005"></a>

<!-- p091-b005 -->
## S3 method for class 'emmGrid'
predict(object, type, interval = c("none", "confidence",

<a id="p091-b006"></a>

<!-- p091-b006 -->
"prediction"), level = 0.95,
   bias.adjust = get_emm_option("back.bias.adj"), sigma, ...)

<a id="p091-b007"></a>

<!-- p091-b007 -->
## S3 method for class 'emmGrid'
as.data.frame(x, row.names = NULL, optional,

<a id="p091-b008"></a>

<!-- p091-b008 -->
check.names = TRUE, destroy.annotations = FALSE, ...)

<a id="p091-b009"></a>

<!-- p091-b009 -->
## S3 method for class 'summary_emm'
x[..., as.df = FALSE]

<a id="p091-b010"></a>

<!-- p091-b010 -->
Arguments          An object of class "emmGrid" (see emmGrid-class)
     object
     infer         A vector of one or two logical values. The first determines whether confidence
     level         intervals are displayed, and the second determines whether t tests and P values
     adjust        are displayed. If only one value is provided, it is used for both.
     by
     cross.adjust  Numerical value between 0 and 1. Confidence level for confidence intervals, if
     type          infer[1] is TRUE.

<a id="p091-b011"></a>

<!-- p091-b011 -->
df            Character value naming the method used to adjust p values or confidence limits;
     calc          or to adjust comparison arrows in plot. See the P-value adjustments section
                   below.

<a id="p091-b012"></a>

<!-- p091-b012 -->
Character name(s) of variables to use for grouping into separate tables. This
                   affects the family of tests considered in adjusted P values.

<a id="p091-b013"></a>

<!-- p091-b013 -->
Character: p-value adjustment method to additionally apply across the by groups.
                   See the section on P-value adjustments for details.

<a id="p091-b014"></a>

<!-- p091-b014 -->
Character: type of prediction desired. This only has an effect if there is a
                   known transformation or link function. "response" specifies that the inverse
                   transformation be applied. "mu" (or equivalently, "unlink") is usually the
                   same as "response", but in the case where the model has both a link function
                   and a response transformation, only the link part is back-transformed. Other
                   valid values are "link", "lp", and "linear.predictor"; these are equiva-
                   lent, and request that results be shown for the linear predictor, with no back-
                   transformation. The default is "link", unless the "predict.type" option is
                   in force; see emm_options, and also the section below on transformations and
                   links.

<a id="p091-b015"></a>

<!-- p091-b015 -->
Numeric. If non-missing, a constant number of degrees of freedom to use in
                   constructing confidence intervals and P values (NA specifies asymptotic results).

<a id="p091-b016"></a>

<!-- p091-b016 -->
Named list of character value(s) or formula(s). The expressions in char are eval-
                   uated and appended to the summary, just after the df column. The expression

<a id="page-092"></a>

## PDF page 92

<a id="p092-b001"></a>

<!-- p092-b001 -->
92                                                                                        summary.emmGrid

<a id="p092-b002"></a>

<!-- p092-b002 -->
null         may include any names up through df in the summary, any additional names in
     delta        object@grid (such as .wgt. or .offset.), or any earlier elements of calc.

<a id="p092-b003"></a>

<!-- p092-b003 -->
side         Numeric. Null hypothesis value(s), on the linear-predictor scale, against which
     frequentist  estimates are tested. May be a single value used for all, or a numeric vector of
     bias.adjust  length equal to the number of tests in each family (i.e., by group in the displayed
     sigma        table).

<a id="p092-b004"></a>

<!-- p092-b004 -->
...          Numeric value (on the linear-predictor scale). If zero, ordinary tests of signif-
     parm         icance are performed. If positive, this specifies a threshold for testing equiva-
     joint        lence (using the TOST or two-one-sided-test method), non-inferiority, or non-
                  superiority, depending on side. See Details for how the test statistics are de-
     verbose      fined.
     rows
     status       Numeric or character value specifying whether the test is left-tailed (-1, "-",
     interval     "<", "left", or "nonsuperiority"); right-tailed (1, "+", ">", "right", or
                  "noninferiority"); or two-sided (0, 2, "!=", "two-sided", "both", "equivalence",
                  or "="). See the special section below for more details.

<a id="p092-b005"></a>

<!-- p092-b005 -->
Ignored except if a Bayesian model was fitted. If missing or FALSE, the object is
                  passed to hpd.summary. Otherwise, a logical value of TRUE will have it return a
                  frequentist summary.

<a id="p092-b006"></a>

<!-- p092-b006 -->
Logical value for whether to adjust for bias in back-transforming (type = "response").
                  This requires a valid value of sigma to exist in the object or be specified.

<a id="p092-b007"></a>

<!-- p092-b007 -->
Error SD assumed for bias correction (when type = "response" and a trans-
                  formation is in effect), or for constructing prediction intervals. If not specified,
                  object@misc$sigma is used, and a warning is issued if it is not found or not
                  valid. Note: sigma may be a vector, but be careful that it correctly corresponds
                  (perhaps after recycling) to the order of the reference grid.

<a id="p092-b008"></a>

<!-- p092-b008 -->
Optional arguments such as scheffe.rank (see “P-value adjustments”). In
                  confint.emmGrid, predict.emmGrid, and test.emmGrid, these arguments are
                  passed to summary.emmGrid. These arguments are also passed to mvregrid
                  when we have a multivariate transformation.

<a id="p092-b009"></a>

<!-- p092-b009 -->
(Required argument for confint methods, but not used)

<a id="p092-b010"></a>

<!-- p092-b010 -->
Logical value. If FALSE, the arguments are passed to summary.emmGrid with
                  infer=c(FALSE, TRUE). If joint = TRUE, a joint test of the hypothesis L beta
                  = null is performed, where L is linfct(object) and beta is the vector of fixed
                  effects estimated by object@betahat. This will be either an F test or a chi-
                  square (Wald) test depending on whether degrees of freedom are available. See
                  also joint_tests.

<a id="p092-b011"></a>

<!-- p092-b011 -->
Logical value. If TRUE and joint = TRUE, a table of the effects being tested is
                  printed.

<a id="p092-b012"></a>

<!-- p092-b012 -->
Integer values. The rows of L to be tested in the joint test. If missing, all rows
                  of L are used. If not missing, by variables are ignored.

<a id="p092-b013"></a>

<!-- p092-b013 -->
logical. If TRUE, a note column showing status flags (for rank deficiencies and
                  estimability issues) is displayed even when empty. If FALSE, the column is in-
                  cluded only if there are such issues.

<a id="p092-b014"></a>

<!-- p092-b014 -->
Type of interval desired (partial matching is allowed): "none" for no inter-
                  vals, otherwise confidence or prediction intervals with given arguments, via

<a id="page-093"></a>

## PDF page 93

<a id="p093-b001"></a>

<!-- p093-b001 -->
summary.emmGrid                                                           93

<a id="p093-b002"></a>

<!-- p093-b002 -->
confint.emmGrid. Note: prediction intervals are not available unless the model
                 family is "gaussian".

<a id="p093-b003"></a>

<!-- p093-b003 -->
x                object of the given class

<a id="p093-b004"></a>

<!-- p093-b004 -->
row.names        passed to as.data.frame

<a id="p093-b005"></a>

<!-- p093-b005 -->
optional         required argument, but ignored in as.data.frame.emmGrid

<a id="p093-b006"></a>

<!-- p093-b006 -->
check.names passed to data.frame
destroy.annotations

<a id="p093-b007"></a>

<!-- p093-b007 -->
Logical value. If FALSE, an object of class summary_emm is returned (which
                       inherits from data.frame), but if displayed, details like confidence levels, P-

<a id="p093-b008"></a>

<!-- p093-b008 -->
value adjustments, transformations, etc. are also shown. But unlike the result of
                 summary, the number of digits displayed is obtained from getOption("digits")

<a id="p093-b009"></a>

<!-- p093-b009 -->
rather than using the optimal digits algorithm we usually use. Thus, it is format-

<a id="p093-b010"></a>

<!-- p093-b010 -->
ted more like a regular data frame, but with any annotations and groupings still
                 intact. If TRUE (not recommended), a “plain vanilla” data frame is returned,
                 based on row.names and check.names.

<a id="p093-b011"></a>

<!-- p093-b011 -->
as.df            Logical value. With x[..., as.df = TRUE], the result is object is coerced to a
                 data.frame before the subscripting is applied. With as.df = FALSE, the result
                 is returned as a summary_emm object when possible.

<a id="p093-b012"></a>

<!-- p093-b012 -->
Details

<a id="p093-b013"></a>

<!-- p093-b013 -->
confint.emmGrid is equivalent to summary.emmGrid with infer = c(TRUE, FALSE). The func-
     tion test.emmGrid, when called with joint = FALSE, is equivalent to summary.emmGrid with
     infer = c(FALSE, TRUE).

<a id="p093-b014"></a>

<!-- p093-b014 -->
With joint = TRUE, test.emmGrid calculates the Wald test of the hypothesis linfct %*% bhat =
     null, where linfct and bhat refer to slots in object (possibly subsetted according to by or rows).
     An error is thrown if any row of linfct is non-estimable. It is permissible for the rows of linfct to
     be linearly dependent, as long as null == 0, in which case a reduced set of contrasts is tested. Linear
     dependence and nonzero null cause an error. The returned object has an additional "est.fcns"
     attribute, which is a list of the linear functions associated with the joint test.

<a id="p093-b015"></a>

<!-- p093-b015 -->
Value

<a id="p093-b016"></a>

<!-- p093-b016 -->
summary.emmGrid, confint.emmGrid, and test.emmGrid return an object of class "summary_emm",
     which is an extension of data.frame but with a special print method that displays it with custom
     formatting. For models fitted using MCMC methods, the call is diverted to hpd.summary (with
     prob set to level, if specified); one may alternatively use general MCMC summarization tools
     with the results of as.mcmc.

<a id="p093-b017"></a>

<!-- p093-b017 -->
predict returns a vector of predictions for each row of object@grid.

<a id="p093-b018"></a>

<!-- p093-b018 -->
The as.data.frame method returns an object that inherits from "data.frame".

<a id="p093-b019"></a>

<!-- p093-b019 -->
Defaults

<a id="p093-b020"></a>

<!-- p093-b020 -->
The misc slot in object may contain default values for by, calc, infer, level, adjust, type,
     null, side, and delta. These defaults vary depending on the code that created the object. The
     update method may be used to change these defaults. In addition, any options set using ‘emm_options(summary
     = ...)’ will trump those stored in the object’s misc slot.

<a id="page-094"></a>

## PDF page 94

<a id="p094-b001"></a>

<!-- p094-b001 -->
94  summary.emmGrid

<a id="p094-b002"></a>

<!-- p094-b002 -->
Transformations and links

<a id="p094-b003"></a>

<!-- p094-b003 -->
With type = "response", the transformation assumed can be found in ‘object@misc$tran’, and
     its label, for the summary is in ‘object@misc$inv.lbl’. Any t or z tests are still performed on
     the scale of the linear predictor, not the inverse-transformed one. Similarly, confidence intervals are
     computed on the linear-predictor scale, then inverse-transformed.

<a id="p094-b004"></a>

<!-- p094-b004 -->
Be aware that only univariate transformations and links are supported in this way. Some multivariate
     transformations are supported by mvregrid.

<a id="p094-b005"></a>

<!-- p094-b005 -->
Bias adjustment when back-transforming

<a id="p094-b006"></a>

<!-- p094-b006 -->
When bias.adjust is TRUE, then back-transformed estimates are adjusted by adding 0.5h′′(u)σ2,
     where h is the inverse transformation and u is the linear predictor. This is based on a second-order
     Taylor expansion. There are better or exact adjustments for certain specific cases, and these may be
     incorporated in future updates.

<a id="p094-b007"></a>

<!-- p094-b007 -->
Note: In certain models, e.g., those with non-gaussian families, sigma is initialized as NA, and so
     by default, bias adjustment is skipped and a warning is issued. You may override this by spec-
     ifying a value for sigma. However, with ordinary generalized linear models, bias adjustment is
     inappropriate and you should not try to do it. With GEEs and GLMMs, you probably should not
     use sigma(model), and instead you should create an appropriate value using the estimated random
     effects, e.g., from VarCorr(model). An example is provided in the “transformations” vignette.

<a id="p094-b008"></a>

<!-- p094-b008 -->
A word of caution: This bias-adjustment method is merely a one-term correction, and it multiplies
     sigma^2. When sigma is reasonably small relative to the scale of the response, this is fine; but
     when sigma is large, this bias adjustment can produce bizarre and out-of-range results. Consider
     for example a logit or probit model where the back-transformed response is constrained to the
     interval [0, 1]; if sigma is more than 1, the adjustment can easily pull the estimate outside of these
     constraints.

<a id="p094-b009"></a>

<!-- p094-b009 -->
P-value adjustments

<a id="p094-b010"></a>

<!-- p094-b010 -->
The adjust argument specifies a multiplicity adjustment for tests or confidence intervals. This
     adjustment always is applied separately to each table or sub-table that you see in the printed output
     (see rbind.emmGrid for how to combine tables). If there are non-estimable cases in a by group,
     those cases are excluded before determining the adjustment; that means there could be different
     adjustments in different groups.

<a id="p094-b011"></a>

<!-- p094-b011 -->
The valid values of adjust are as follows:

<a id="p094-b012"></a>

<!-- p094-b012 -->
"tukey" Uses the Studentized range distribution with the number of means in the family. (Avail-
            able for two-sided cases only.)

<a id="p094-b013"></a>

<!-- p094-b013 -->
"scheffe" Computes p values from the F distribution, according to the Scheffe critical value of
               rF (α; r, d), where d is the error degrees of freedom and r is the rank of the set of linear

<a id="p094-b014"></a>

<!-- p094-b014 -->
functions under consideration. By default, the value of r is computed from linfct(object)
            for each by group; however, if the user specifies an argument matching scheffe.rank, its
            value will be used instead. Ordinarily, if there are k means involved, then r = k − 1 for a
            full set of contrasts involving all k means, and r = k for the means themselves. (The Scheffe
            adjustment is available for two-sided cases only.)

<a id="p094-b015"></a>

<!-- p094-b015 -->
"sidak" Makes adjustments as if the estimates were independent (a conservative adjustment in
            many cases).

<a id="page-095"></a>

## PDF page 95

<a id="p095-b001"></a>

<!-- p095-b001 -->
summary.emmGrid  95

<a id="p095-b002"></a>

<!-- p095-b002 -->
"bonferroni" Multiplies p values, or divides significance levels by the number of estimates. This
      is a conservative adjustment.

<a id="p095-b003"></a>

<!-- p095-b003 -->
"dunnettx" Uses our ownad hoc approximation to the Dunnett distribution for a family of esti-
      mates having pairwise correlations of 0.5 (as is true when comparing treatments with a control
      with equal sample sizes). The accuracy of the approximation improves with the number of si-
      multaneous estimates, and is much faster than "mvt". (Available for two-sided cases only.)

<a id="p095-b004"></a>

<!-- p095-b004 -->
"mvt" Uses the multivariate t distribution to assess the probability or critical value for the max-
      imum of k estimates. This method produces the same p values and intervals as the default
      summary or confint methods to the results of as.glht. In the context of pairwise compar-
      isons or comparisons with a control, this produces “exact” Tukey or Dunnett adjustments,
      respectively. However, the algorithm (from the mvtnorm package) uses a Monte Carlo
      method, so results are not exactly repeatable unless the same random-number seed is used
      (see set.seed). As the family size increases, the required computation time will become
      noticeable or even intolerable, making the "tukey", "dunnettx", or others more attractive.

<a id="p095-b005"></a>

<!-- p095-b005 -->
"none" Makes no adjustments to the p values.

<a id="p095-b006"></a>

<!-- p095-b006 -->
For tests, not confidence intervals, the Bonferroni-inequality-based adjustment methods in p.adjust
are also available (currently, these include "holm", "hochberg", "hommel", "bonferroni", "BH",
"BY", "fdr", and "none"). If a p.adjust.methods method other than "bonferroni" or "none"
is specified for confidence limits, the straight Bonferroni adjustment is used instead. Also, if an
adjustment method is not appropriate (e.g., using "tukey" with one-sided tests, or with results that
are not pairwise comparisons), a more appropriate method (usually "sidak") is substituted.

<a id="p095-b007"></a>

<!-- p095-b007 -->
In some cases, confidence and p-value adjustments are only approximate – especially when the
degrees of freedom or standard errors vary greatly within the family of tests. The "mvt" method is
always the correct one-step adjustment, but it can be very slow. One may use as.glht with methods
in the multcomp package to obtain non-conservative multi-step adjustments to tests.

<a id="p095-b008"></a>

<!-- p095-b008 -->
Warning: Non-estimable cases are included in the family to which adjustments are applied. You
may wish to subset the object using the [] operator to work around this problem.

<a id="p095-b009"></a>

<!-- p095-b009 -->
The cross.adjust argument is a way of specifying a multiplicity adjustment across the by groups
(otherwise by default, each group is treated as a separate family in regards to multiplicity adjust-
ments). It applies only to p values. Valid options are one of the p.adjust.methods or "sidak".
This argument is ignored unless it is other than "none", there is more than one by group, and
they are all the same size. Under those conditions, we first use adjust to determine the within-
group adjusted p values. Imagine each group’s adjusted p values arranged in side-by-side columns,
thus forming a matrix with the number of columns equal to the number of by groups. Then we
use the cross.adjust method to further adjust the adjusted p values in each row of this matrix.
Note that an overall Bonferroni (or Sidak) adjustment is obtainable by specifying both adjust and
cross.adjust as "bonferroni" (or "sidak"). However, less conservative (but yet conservative)
overall adjustments are available when it is possible to use an “exact” within-group method (e.g.,
adjust = "tukey" for pairwise comparisons) and cross.adjust as a conservative adjustment.
[cross.adjust methods other than "none", "bonferroni", or "sidak" do not seem advisable,
but other p.adjust methods are available if you can make sense of them.]

<a id="p095-b010"></a>

<!-- p095-b010 -->
Tests of significance, nonsuperiority, noninferiority, or equivalence

<a id="p095-b011"></a>

<!-- p095-b011 -->
When delta = 0, test statistics are the usual tests of significance. They are of the form ‘(estimate
     - null)/SE’. Notationally:

<a id="page-096"></a>

## PDF page 96

<a id="p096-b001"></a>

<!-- p096-b001 -->
96  summary.emmGrid

<a id="p096-b002"></a>

<!-- p096-b002 -->
Significance H0 : θ = θ0 versus
          H1 : θ < θ0 (left-sided), or
          H1 : θ > θ0 (right-sided), or
          H1 : θ̸ = θ0 (two-sided)
          The test statistic is
          t = (Q − θ0)/SE
          where Q is our estimate of θ; then left, right, or two-sided p values are produced, depending
          on side.

<a id="p096-b003"></a>

<!-- p096-b003 -->
When delta is positive, the test statistic depends on side as follows.

<a id="p096-b004"></a>

<!-- p096-b004 -->
Left-sided (nonsuperiority) H0 : θ ≥ θ0 + δ versus H1 : θ < θ0 + δ
          t = (Q − θ0 − δ)/SE
          The p value is the lower-tail probability.

<a id="p096-b005"></a>

<!-- p096-b005 -->
Right-sided (noninferiority) H0 : θ ≤ θ0 − δ versus H1 : θ > θ0 − δ
          t = (Q − θ0 + δ)/SE
          The p value is the upper-tail probability.

<a id="p096-b006"></a>

<!-- p096-b006 -->
Two-sided (equivalence) H0 : |θ − θ0| ≥ δ versus H1 : |θ − θ0| < δ
          t = (|Q − θ0| − δ)/SE
          The p value is the lower-tail probability.
          Note that t is the maximum of tnonsup and −tnoninf . This is equivalent to choosing the less
          significant result in the two-one-sided-test (TOST) procedure.

<a id="p096-b007"></a>

<!-- p096-b007 -->
Non-estimable cases

<a id="p096-b008"></a>

<!-- p096-b008 -->
When the model is rank-deficient, each row x of object’s linfct slot is checked for estimability.
     If sum(x*bhat) is found to be non-estimable, then the string NonEst is displayed for the estimate,
     and associated statistics are set to NA. The estimability check is performed using the orthonormal
     basis N in the nbasis slot for the null space of the rows of the model matrix. Estimability fails
     when ||N x||2/||x||2 exceeds tol, which by default is 1e-8. You may change it via emm_options
     by setting estble.tol to the desired value.

<a id="p096-b009"></a>

<!-- p096-b009 -->
See the warning above that non-estimable cases are still included when determining the family size
     for P-value adjustments.

<a id="p096-b010"></a>

<!-- p096-b010 -->
Warning about potential misuse of P values

<a id="p096-b011"></a>

<!-- p096-b011 -->
Some in the statistical and scientific community argue that the term “statistical significance” should
     be completely abandoned, and that criteria such as “p < 0.05” never be used to assess the importance
     of an effect. These practices can be too misleading and are prone to abuse. See the “basics” vignette
     for more discussion.

<a id="p096-b012"></a>

<!-- p096-b012 -->
Note

<a id="p096-b013"></a>

<!-- p096-b013 -->
In doing testing and a transformation and/or link is in force, any null and/or delta values specified
     must always be on the scale of the linear predictor, regardless of the setting for ‘type‘. If type =
     "response", the null value displayed in the summary table will be back-transformed from the value
     supplied by the user. But the displayed delta will not be changed, because there (often) is not a
     natural way to back-transform it.

<a id="page-097"></a>

## PDF page 97

<a id="p097-b001"></a>

<!-- p097-b001 -->
summary.emmGrid                                                                       97

<a id="p097-b002"></a>

<!-- p097-b002 -->
When we have type = "response", and bias.adj = TRUE, the null value displayed in the output
is both back-transformed and bias-adjusted, leading to a rather non-intuitive-looking null value.
However, since the tests themselves are performed on the link scale, this is the response value at
which a *P* value of 1 would be obtained.

<a id="p097-b003"></a>

<!-- p097-b003 -->
The default show method for emmGrid objects (with the exception of newly created reference grids)
is print(summary()). Thus, with ordinary usage of emmeans and such, it is unnecessary to call
summary unless there is a need to specify other than its default options.

<a id="p097-b004"></a>

<!-- p097-b004 -->
If a data frame is needed, summary, confint, and test serve this need. as.data.frame routes to
summary by default; calling it with destroy.annotations = TRUE is not recommended for exactly
that reason. If you want to see more digits in the output, use print(summary(object), digits =
...); and if you always want to see more digits, use emm_options(opt.digits = FALSE).

<a id="p097-b005"></a>

<!-- p097-b005 -->
See Also
     hpd.summary

<a id="p097-b006"></a>

<!-- p097-b006 -->
Examples

<a id="p097-b007"></a>

<!-- p097-b007 -->
warp.lm <- lm(breaks ~ wool * tension, data = warpbreaks)
      warp.emm <- emmeans(warp.lm, ~ tension | wool)
      warp.emm # implicitly runs 'summary'

<a id="p097-b008"></a>

<!-- p097-b008 -->
confint(warp.emm, by = NULL, level = .90)

<a id="p097-b009"></a>

<!-- p097-b009 -->
# --------------------------------------------------------------
      pigs.lm <- lm(log(conc) ~ source + factor(percent), data = pigs)
      pigs.emm <- emmeans(pigs.lm, "percent", type = "response")
      summary(pigs.emm) # (inherits type = "response")
      summary(pigs.emm, calc = c(n = ".wgt.")) # Show sample size

<a id="p097-b010"></a>

<!-- p097-b010 -->
# For which percents is EMM non-inferior to 35, based on a 10% threshold?
      # Note the test is done on the log scale even though we have type = "response"
      test(pigs.emm, null = log(35), delta = log(1.10), side = ">")

<a id="p097-b011"></a>

<!-- p097-b011 -->
con <- contrast(pigs.emm, "consec")
      test(con)

<a id="p097-b012"></a>

<!-- p097-b012 -->
test(con, joint = TRUE)

<a id="p097-b013"></a>

<!-- p097-b013 -->
# default Scheffe adjustment - rank = 3
      summary(con, infer = c(TRUE, TRUE), adjust = "scheffe")

<a id="p097-b014"></a>

<!-- p097-b014 -->
# Consider as some of many possible contrasts among the six cell means
      summary(con, infer = c(TRUE, TRUE), adjust = "scheffe", scheffe.rank = 5)

<a id="p097-b015"></a>

<!-- p097-b015 -->
# Show estimates to more digits
      print(test(con), digits = 7)

<a id="p097-b016"></a>

<!-- p097-b016 -->
# --------------------------------------------------------------
      # Cross-adjusting P values
      prs <- pairs(warp.emm) # pairwise comparisons of tension, by wool

<a id="page-098"></a>

## PDF page 98

<a id="p098-b001"></a>

<!-- p098-b001 -->
98                                                                    ubds

<a id="p098-b002"></a>

<!-- p098-b002 -->
test(prs, adjust = "tukey", cross.adjust = "bonferroni")
      # Same comparisons taken as one big family (more conservative)
      test(prs, adjust = "bonferroni", by = NULL)

<a id="p098-b003"></a>

<!-- p098-b003 -->
ubds  Unbalanced dataset

<a id="p098-b004"></a>

<!-- p098-b004 -->
Description

<a id="p098-b005"></a>

<!-- p098-b005 -->
This is a simulated unbalanced dataset with three factors and two numeric variables. There are
     true relationships among these variables. This dataset can be useful in testing or illustrating messy-
     data situations. There are no missing data, and there is at least one observation for every factor
     combination; however, the "cells" attribute makes it simple to construct subsets that have empty
     cells.

<a id="p098-b006"></a>

<!-- p098-b006 -->
Usage
     ubds

<a id="p098-b007"></a>

<!-- p098-b007 -->
Format
     A data frame with 100 observations, 5 variables, and a special "cells" attribute:

<a id="p098-b008"></a>

<!-- p098-b008 -->
A Factor with levels 1, 2, and 3
     B Factor with levels 1, 2, and 3
     C Factor with levels 1, 2, and 3
     x A numeric variable
     y A numeric variable

<a id="p098-b009"></a>

<!-- p098-b009 -->
In addition, attr(ubds, "cells") consists of a named list of length 27 with the row numbers for
     each combination of A, B, C. For example, attr(ubds, "cells")[["213"]] has the row numbers
     corresponding to levels A == 2, B == 1, C == 3. The entries are ordered by length, so the first entry
     is the cell with the lowest frequency.

<a id="p098-b010"></a>

<!-- p098-b010 -->
Examples
       # Omit the three lowest-frequency cells
       low3 <- unlist(attr(ubds, "cells")[1:3])
       messy.lm <- lm(y ~ (x + A + B + C)^3, data = ubds, subset = -low3)

<a id="page-099"></a>

## PDF page 99

<a id="p099-b001"></a>

<!-- p099-b001 -->
untidy                                    99

<a id="p099-b002"></a>

<!-- p099-b002 -->
untidy          Dare to be un-"tidy"!

<a id="p099-b003"></a>

<!-- p099-b003 -->
Description

<a id="p099-b004"></a>

<!-- p099-b004 -->
Users who use emmeans functions as part of a pipeline – or post-process those results in some other
     way – are likely missing some important information.

<a id="p099-b005"></a>

<!-- p099-b005 -->
Details

<a id="p099-b006"></a>

<!-- p099-b006 -->
Your best bet is to display the actual results without any post-processing. That’s because emmeans
     and its relatives have their own summary and print methods that display annotations that may be
     helpful in explaining what you have. If you just pipe the results into the next step, those annotations
     are stripped away and you never see them. Statistical analysis is not just a workflow; it is a discipline
     that involves care in interpreting intermediate results, and thinking before moving on.

<a id="p099-b007"></a>

<!-- p099-b007 -->
Examples
      neur.glm <- glm(Pain ~ Treatment + Sex + Age, family = binomial(),
                        data = neuralgia)

<a id="p099-b008"></a>

<!-- p099-b008 -->
### The actual results with annotations (e.g. ests are on logit scale):
      emmeans(neur.glm, "Treatment")

<a id="p099-b009"></a>

<!-- p099-b009 -->
### Post-processed results lose the annotations
      if (requireNamespace("tibble")) {

<a id="p099-b010"></a>

<!-- p099-b010 -->
emmeans(neur.glm, "Treatment") |> tibble::as_tibble()
      }

<a id="p099-b011"></a>

<!-- p099-b011 -->
update.emmGrid  Update an emmGrid object

<a id="p099-b012"></a>

<!-- p099-b012 -->
Description
     Objects of class emmGrid contain several settings that affect such things as what arguments to pass
     to summary.emmGrid. The update method allows safer management of these settings than by direct
     modification of its slots.

<a id="p099-b013"></a>

<!-- p099-b013 -->
Usage
     ## S3 method for class 'emmGrid'
     update(object, ..., silent = FALSE)

<a id="p099-b014"></a>

<!-- p099-b014 -->
## S3 replacement method for class 'emmGrid'
     levels(x) <- value

<a id="page-100"></a>

## PDF page 100

<a id="p100-b001"></a>

<!-- p100-b001 -->
100                                        update.emmGrid

<a id="p100-b002"></a>

<!-- p100-b002 -->
## S3 method for class 'summary_emm'
     update(object, by.vars, mesg, ...)

<a id="p100-b003"></a>

<!-- p100-b003 -->
Arguments           An emmGrid object
     object
     ...            Options to be set. These must match a list of known options (see Details)
     silent         Logical value. If FALSE (the default), a message is displayed if any options are
                    not matched. If TRUE, no messages are shown.
     x              an emmGrid object
     value          list or replacement levels. See the documentation for update.emmGrid with
                    the levels argument, as well as the section below on “Replaciong levels”
     by.vars, mesg  Attributes that can be altered in update.summary_emm

<a id="p100-b004"></a>

<!-- p100-b004 -->
Value
     an updated emmGrid object.
     levels<- replaces the levels of the object in-place. See the section on replacing levels for details.

<a id="p100-b005"></a>

<!-- p100-b005 -->
Details

<a id="p100-b006"></a>

<!-- p100-b006 -->
The names in ... are partially matched against those that are valid, and if a match is found, it adds
     or replaces the current setting. The valid names are

<a id="p100-b007"></a>

<!-- p100-b007 -->
tran, tran2 (list or character) specifies the transformation which, when inverted, determines
            the results displayed by summary.emmGrid, predict.emmGrid, or emmip when type="response".
            The value may be the name of a standard transformation from make.link or additional ones
            supported by name, such as "log2"; or, for a custom transformation, a list containing at least
            the functions linkinv (the inverse of the transformation) and mu.eta (the derivative thereof).
            The make.tran function returns such lists for a number of popular transformations. See the
            help page of make.tran for details as well as information on the additional named transfor-
            mations that are supported. tran2 is just like tran except it is a second transformation (i.e., a
            response transformation in a generalized linear model).

<a id="p100-b008"></a>

<!-- p100-b008 -->
tran.mult Multiple for tran. For example, for the response transformation ‘2*sqrt(y)’ (or
            ‘sqrt(y) + sqrt(y + 1)’, for that matter), we should have tran = "sqrt" and tran.mult
            = 2. If absent, a multiple of 1 is assumed.

<a id="p100-b009"></a>

<!-- p100-b009 -->
tran.offset Additive constant before a transformation is applied. For example, a response trans-
            formation of log(y + pi) has tran.offset = pi. If no value is present, an offset of 0 is
            assumed.

<a id="p100-b010"></a>

<!-- p100-b010 -->
estName (character) is the column label used for displaying predictions or EMMs.

<a id="p100-b011"></a>

<!-- p100-b011 -->
inv.lbl (character)) is the column label to use for predictions or EMMs when type="response".

<a id="p100-b012"></a>

<!-- p100-b012 -->
by.vars (character) vector or NULL) the variables used for grouping in the summary, and also
            for defining subfamilies in a call to contrast.

<a id="p100-b013"></a>

<!-- p100-b013 -->
pri.vars (character vector) are the names of the grid variables that are not in by.vars. Thus, the
            combinations of their levels are used as columns in each table produced by summary.emmGrid.

<a id="page-101"></a>

## PDF page 101

<a id="p101-b001"></a>

<!-- p101-b001 -->
update.emmGrid  101

<a id="p101-b002"></a>

<!-- p101-b002 -->
alpha (numeric) is the default significance level for tests, in summary.emmGrid as well as plot.emmGrid
      when ‘CIs = TRUE’. Be cautious that methods that depend on specifying alpha are prone to
      abuse. See the discussion in vignette("basics", "emmeans").

<a id="p101-b003"></a>

<!-- p101-b003 -->
adjust (character)) is the default for the adjust argument in summary.emmGrid.

<a id="p101-b004"></a>

<!-- p101-b004 -->
cross.adjust (character)) is the default for the cross.adjust argument in summary.emmGrid
      (used for adjusting between groups).

<a id="p101-b005"></a>

<!-- p101-b005 -->
famSize (integer) is the number of means involved in a family of inferences; used in Tukey adjust-
      ment

<a id="p101-b006"></a>

<!-- p101-b006 -->
infer (logical vector of length 2) is the default value of infer in summary.emmGrid.

<a id="p101-b007"></a>

<!-- p101-b007 -->
level (numeric) is the default confidence level, level, in summary.emmGrid. Note: You must
      specify all five letters of ‘level’ to distinguish it from the slot name ‘levels’.

<a id="p101-b008"></a>

<!-- p101-b008 -->
df (numeric) overrides the default degrees of freedom with a specified single value.

<a id="p101-b009"></a>

<!-- p101-b009 -->
calc (list) additional calculated columns. See summary.emmGrid.

<a id="p101-b010"></a>

<!-- p101-b010 -->
null (numeric) null hypothesis for summary or test (taken to be zero if missing).

<a id="p101-b011"></a>

<!-- p101-b011 -->
side (numeric or character) side specification for for summary or test (taken to be zero if miss-
      ing).

<a id="p101-b012"></a>

<!-- p101-b012 -->
sigma (numeric) Error SD to use in predictions and for bias-adjusted back-transformations

<a id="p101-b013"></a>

<!-- p101-b013 -->
delta (numeric) delta specification for summary or test (taken to be zero if missing).

<a id="p101-b014"></a>

<!-- p101-b014 -->
predict.type or type (character) sets the default method of displaying predictions in summary.emmGrid,
      predict.emmGrid, and emmip. Valid values are "link" (with synonyms "lp" and "linear"),
      or "response".

<a id="p101-b015"></a>

<!-- p101-b015 -->
bias.adjust, frequentist (logical) These are used by summary if the value of these arguments
      are not specified.

<a id="p101-b016"></a>

<!-- p101-b016 -->
estType (character) is used internally to determine what adjust methods are appropriate. It
      should match one of ‘c("prediction", "contrast", "pairs")’. As an example of why
      this is needed, the Tukey adjustment should only be used for pairwise comparisons (estType
      = "pairs"); if estType is some other string, Tukey adjustments are not allowed.

<a id="p101-b017"></a>

<!-- p101-b017 -->
avgd.over (character) vector) are the names of the variables whose levels are averaged over
      in obtaining marginal averages of predictions, i.e., estimated marginal means. Changing this
      might produce a misleading printout, but setting it to character(0) will suppress the “aver-
      aged over” message in the summary.

<a id="p101-b018"></a>

<!-- p101-b018 -->
initMesg (character) is a string that is added to the beginning of any annotations that appear
      below the summary.emmGrid display.

<a id="p101-b019"></a>

<!-- p101-b019 -->
methDesc (character) is a string that may be used for creating names for a list of emmGrid objects.

<a id="p101-b020"></a>

<!-- p101-b020 -->
nesting (Character or named list) specifies the nesting structure. See “Recovering or overrid-
      ing model information” in the documentation for ref_grid. The current nesting structure is
      displayed by str.emmGrid.

<a id="p101-b021"></a>

<!-- p101-b021 -->
levels named list of new levels for the elements of the current emmGrid. The list name(s) are
      used as new variable names, and if needed, the list is expanded using expand.grid. These
      results replace current variable names and levels. This specification changes the levels,
      grid, roles, and misc slots in the updated emmGrid, and resets pri.vars, by.vars, adjust,
      famSize, and avgd.over. In addition, if there is nesting of factors, that may be altered; a
      warning is issued if it involves something other than mere name changes. Note: All six letters
      of levels is needed in order to distinguish it from level.

<a id="page-102"></a>

## PDF page 102

<a id="p102-b001"></a>

<!-- p102-b001 -->
102  update.emmGrid

<a id="p102-b002"></a>

<!-- p102-b002 -->
submodel formula or character value specifying a submodel (requires this feature being sup-
           ported by underlying methods for the model class). When specified, the linfct slot is re-
           placed by its aliases for the specified sub-model. Any factors in the sub-model that do not
           appear in the model matrix are ignored, as are any interactions that are not in the main model,
           and any factors associate with multivariate responses. The estimates displayed are then com-
           puted as if the sub-model had been fitted. (However, the standard errors will be based on the
           error variance(s) of the full model.) Note: The formula should refer only to predictor names,
           excluding any function calls (such as factor or poly) that appear in the original model for-
           mula. See the example.

<a id="p102-b003"></a>

<!-- p102-b003 -->
The character values allowed should partially match "minimal" or "type2". With "minimal",
           the sub-model is taken to be the one only involving the surviving factors in object (the
           ones averaged over being omitted). Specifying "type2" is the same as "minimal" except
           only the highest-order term in the submodel is retained, and all effects not containing it are
           orthogonalized-out. Thus, in a purely linear situation such as an lm model, the joint test of the
           modified object is in essence a type-2 test as in car::Anova.

<a id="p102-b004"></a>

<!-- p102-b004 -->
Please note that it is possible (or even likely) that there will be disparity between the grid and
           linfct slots when a submodel is used. This is because grid contains the claimed values of
           the predictors and linfct contains aliases of them computed from the submodel.

<a id="p102-b005"></a>

<!-- p102-b005 -->
For some objects such as generalized linear models, specifying submodel will typically not
           produce the same estimates or type-2 tests as would be obtained by actually fitting a sepa-
           rate model with those specifications. The reason is that those models are fitted by iterative-
           reweighting methods, whereas the submodel calculations preserve the final weights used in
           fitting the full model.

<a id="p102-b006"></a>

<!-- p102-b006 -->
(any other slot name) If the name matches an element of slotNames(object) other than levels,
           that slot is replaced by the supplied value, if it is of the required class (otherwise an error
           occurs).

<a id="p102-b007"></a>

<!-- p102-b007 -->
The user must be very careful in replacing slots because they are interrelated; for example, the
           lengths and dimensions of grid, linfct, bhat, and V must conform.

<a id="p102-b008"></a>

<!-- p102-b008 -->
Replacing levels

<a id="p102-b009"></a>

<!-- p102-b009 -->
The levels<- method uses update.emmGrid to replace the levels of one or more factors. This
     method allows selectively replacing the levels of just one factor (via subsetting operators), whereas
     update(x, levels = list(...)) requires a list of all factors and their levels. If any factors are
     to be renamed, we must replace all levels and include the new names in the replacements. See the
     examples.

<a id="p102-b010"></a>

<!-- p102-b010 -->
Method for summary_emm objects

<a id="p102-b011"></a>

<!-- p102-b011 -->
This method exists so that we can change the way a summary is displayed, by changing the by
     variables or the annotations.

<a id="p102-b012"></a>

<!-- p102-b012 -->
Note

<a id="p102-b013"></a>

<!-- p102-b013 -->
When it makes sense, an option set by update will persist into future results based on that object.
     But some options are disabled as well. For example, a calc option will be nulled-out if contrast
     is called, because it probably will not make sense to do the same calculations on the contrast results,
     and in fact the variable(s) needed may not even still exist. factor(percent).

<a id="page-103"></a>

## PDF page 103

<a id="p103-b001"></a>

<!-- p103-b001 -->
xtable.emmGrid                                                                    103

<a id="p103-b002"></a>

<!-- p103-b002 -->
See Also
     emm_options

<a id="p103-b003"></a>

<!-- p103-b003 -->
Examples

<a id="p103-b004"></a>

<!-- p103-b004 -->
# Using an already-transformed response:
      pigs.lm <- lm(log(conc) ~ source * factor(percent), data = pigs)

<a id="p103-b005"></a>

<!-- p103-b005 -->
# Reference grid that knows about the transformation
      # and asks to include the sample size in any summaries:
      pigs.rg <- update(ref_grid(pigs.lm), tran = "log",

<a id="p103-b006"></a>

<!-- p103-b006 -->
predict.type = "response",
                                    calc = c(n = ~.wgt.))
      emmeans(pigs.rg, "source")

<a id="p103-b007"></a>

<!-- p103-b007 -->
# Obtain estimates for the additive model
      # [Note that the submodel refers to 'percent', not 'factor(percent)']
      emmeans(pigs.rg, "source", submodel = ~ source + percent)

<a id="p103-b008"></a>

<!-- p103-b008 -->
# Type II ANOVA
      joint_tests(pigs.rg, submodel = "type2")

<a id="p103-b009"></a>

<!-- p103-b009 -->
## Changing levels of one factor
      newrg <- pigs.rg
      levels(newrg)$source <- 1:3
      newrg

<a id="p103-b010"></a>

<!-- p103-b010 -->
## Unraveling a previously standardized covariate
      zd = scale(fiber$diameter)
      fibz.lm <- lm(strength ~ machine * zd, data = fiber)
      (fibz.rg <- ref_grid(fibz.lm, at = list(zd = -2:2))) ### 2*SD range
      lev <- levels(fibz.rg)
      levels(fibz.rg) <- list (

<a id="p103-b011"></a>

<!-- p103-b011 -->
machine = lev$machine,
            diameter = with(attributes(zd),

<a id="p103-b012"></a>

<!-- p103-b012 -->
`scaled:center` + `scaled:scale` * lev$zd) )
      fibz.rg

<a id="p103-b013"></a>

<!-- p103-b013 -->
### Compactify results with a by variable
      update(joint_tests(pigs.rg, by = "source"), by = NULL)

<a id="p103-b014"></a>

<!-- p103-b014 -->
xtable.emmGrid    Using xtable for EMMs

<a id="p103-b015"></a>

<!-- p103-b015 -->
Description

<a id="p103-b016"></a>

<!-- p103-b016 -->
These methods provide support for the xtable package, enabling polished presentations of tabular
     output from emmeans and other functions.

<a id="page-104"></a>

## PDF page 104

<a id="p104-b001"></a>

<!-- p104-b001 -->
104                                                                           xtable.emmGrid

<a id="p104-b002"></a>

<!-- p104-b002 -->
Usage

<a id="p104-b003"></a>

<!-- p104-b003 -->
## S3 method for class 'emmGrid'
     xtable(x, caption = NULL, label = NULL, align = NULL,

<a id="p104-b004"></a>

<!-- p104-b004 -->
digits = 4, display = NULL, auto = FALSE, ...)

<a id="p104-b005"></a>

<!-- p104-b005 -->
## S3 method for class 'summary_emm'
     xtable(x, caption = NULL, label = NULL,

<a id="p104-b006"></a>

<!-- p104-b006 -->
align = NULL, digits = 4, display = NULL, auto = FALSE, ...)

<a id="p104-b007"></a>

<!-- p104-b007 -->
## S3 method for class 'xtable_emm'
     print(x, type = getOption("xtable.type", "latex"),

<a id="p104-b008"></a>

<!-- p104-b008 -->
include.rownames = FALSE, sanitize.message.function = footnotesize, ...)

<a id="p104-b009"></a>

<!-- p104-b009 -->
Arguments

<a id="p104-b010"></a>

<!-- p104-b010 -->
x        Object of class emmGrid

<a id="p104-b011"></a>

<!-- p104-b011 -->
caption  Passed to xtableList

<a id="p104-b012"></a>

<!-- p104-b012 -->
label    Passed to xtableList

<a id="p104-b013"></a>

<!-- p104-b013 -->
align    Passed to xtableList

<a id="p104-b014"></a>

<!-- p104-b014 -->
digits   Passed to xtableList

<a id="p104-b015"></a>

<!-- p104-b015 -->
display  Passed to xtableList

<a id="p104-b016"></a>

<!-- p104-b016 -->
auto     Passed to xtableList

<a id="p104-b017"></a>

<!-- p104-b017 -->
...      Arguments passed to summary.emmGrid

<a id="p104-b018"></a>

<!-- p104-b018 -->
type     Passed to print.xtable

<a id="p104-b019"></a>

<!-- p104-b019 -->
include.rownames

<a id="p104-b020"></a>

<!-- p104-b020 -->
Passed to print.xtable
     sanitize.message.function

<a id="p104-b021"></a>

<!-- p104-b021 -->
Passed to print.xtable

<a id="p104-b022"></a>

<!-- p104-b022 -->
Details

<a id="p104-b023"></a>

<!-- p104-b023 -->
The methods actually use xtableList, because of its ability to display messages such as those
     for P-value adjustments. These methods return an object of class "xtable_emm" – an extension
     of "xtableList". Unlike other xtable methods, the number of digits defaults to 4; and degrees
     of freedom and t ratios are always formatted independently of digits. The print method uses
     print.xtableList, and any ... arguments are passed there.

<a id="p104-b024"></a>

<!-- p104-b024 -->
Value

<a id="p104-b025"></a>

<!-- p104-b025 -->
The xtable methods return an xtable_emm object, for which its print method is print.xtable_emm
     .

<a id="p104-b026"></a>

<!-- p104-b026 -->
Examples

<a id="p104-b027"></a>

<!-- p104-b027 -->
if (requireNamespace("xtable"))
            emm_example("xtable")
            # Use emm_example("xtable", list = TRUE) # to just list the code

<a id="page-105"></a>

## PDF page 105

<a id="p105-b001"></a>

<!-- p105-b001 -->
Index

<a id="p105-b002"></a>

<!-- p105-b002 -->
∗ datasets                                     as.emm_list (as.list.emmGrid), 5
      auto.noise, 8                            as.emmGrid (as.list.emmGrid), 5
      feedlot, 51                              as.glht, 4, 95
      fiber, 52                                as.glht (emm), 24
      MOats, 62                                as.glht.emmGrid, 30
      neuralgia, 65                            as.list.emmGrid, 5
      nutrition, 66                            as.mcmc.emm_list (as.mcmc.emmGrid), 6
      oranges, 67                              as.mcmc.emmGrid, 6, 30
      pigs, 68                                 as.mcmc.list.emm_list
      ubds, 98
                                                           (as.mcmc.emmGrid), 6
+.emmGrid (rbind.emmGrid), 78                  as.mcmc.list.emmGrid, 30
.all.vars (extending-emmeans), 45              as.mcmc.list.emmGrid (as.mcmc.emmGrid),
.aovlist.dffun (extending-emmeans), 45
.cmpMM (extending-emmeans), 45                             6
.combine.terms (extending-emmeans), 45         auto.noise, 8
.diag (extending-emmeans), 45
.emm_register (extending-emmeans), 45          cld.emm_list (cld.emmGrid), 9
.emm_vignette (extending-emmeans), 45          cld.emmGrid, 9, 30
.get.excl (extending-emmeans), 45              coef.emm_list (emm_list), 37
.get.offset (extending-emmeans), 45            coef.emmGrid, 30
.hurdle.support (extending-emmeans), 45        coef.emmGrid (contrast), 14
.my.vcov (extending-emmeans), 45               comb_facs, 11
.num.key (extending-emmeans), 45               confint.emm_list (emm_list), 37
.std.link.labels (extending-emmeans), 45       confint.emmGrid, 4, 26, 30, 40, 93
.zi.support (extending-emmeans), 45            confint.emmGrid (summary.emmGrid), 90
[, 78                                          consec.emmc (contrast-methods), 18
[.emmGrid, 30                                  contr.poly, 20
[.emmGrid (rbind.emmGrid), 78                  contrast, 4, 9, 10, 14, 22, 23, 26, 28, 40, 54,
[.summary_emm (summary.emmGrid), 90
                                                           73, 90, 100
abbreviate, 32                                 contrast-methods, 18
add_grouping (comb_facs), 11                   contrast.emm_list, 27
add_submodels (comb_facs), 11                  contrast.emm_list (emm_list), 37
all.vars, 48                                   contrast.emmGrid, 26, 30, 40, 63, 72
as.data.frame, 93                              contrMat, 19, 20
as.data.frame.emm_list (emm_list), 37
as.data.frame.emmGrid, 38                      data.frame, 48, 93
as.data.frame.emmGrid                          del.eff.emmc (contrast-methods), 18
                                               delete.response, 47
            (summary.emmGrid), 90              diag, 48
as.data.frame.summary_eml (emm_list), 37       dotplot, 70
                                               drop, 38

<a id="p105-b003"></a>

<!-- p105-b003 -->
105

<a id="page-106"></a>

## PDF page 106

<a id="p106-b001"></a>

<!-- p106-b001 -->
106                                                                                                 INDEX

<a id="p106-b002"></a>

<!-- p106-b002 -->
dunnett.emmc (contrast-methods), 18                  joint_tests, 27, 54, 92

<a id="p106-b003"></a>

<!-- p106-b003 -->
eff.emmc (contrast-methods), 18                      levels<-.emmGrid (update.emmGrid), 99
eff_size, 22                                         linfct (str.emmGrid), 89
emm, 4, 24, 58                                       linfct.emm_list (emm_list), 37
emm_basis, 81                                        lm, 22, 82
emm_basis (extending-emmeans), 45                    lsm (lsmeans), 58
emm_defaults (emm_options), 39                       lsmeans, 58
emm_example, 36                                      lsmip (lsmeans), 58
emm_list, 16, 17, 26, 37                             lsmobj (lsmeans), 58
emm_options, 31, 39, 53, 58, 82, 84, 85, 91,         lstrends (lsmeans), 58

<a id="p106-b004"></a>

<!-- p106-b004 -->
96, 103                                  make.link, 59, 61, 87, 100
emmc-functions, 15                                   make.meanint (joint_tests), 54
emmc-functions (contrast-methods), 18                make.names, 71
emmeans, 4, 24, 25, 29, 31, 33, 37, 40, 43–45,       make.symmint (joint_tests), 54
                                                     make.tran, 59, 84, 87, 100
            58, 60, 81, 82, 84, 85, 89, 90, 97, 103  mcmc, 7
emmeans-package, 3                                   mcmc-support (as.mcmc.emmGrid), 6
emmGrid, 17, 22, 23, 37, 85                          mcmc.list, 6, 7
emmGrid-class, 29, 91                                mean_chg.emmc (contrast-methods), 18
emmip, 4, 30, 40, 58, 100, 101                       meanint (joint_tests), 54
emmip_ggplot (emmip), 30                             MOats, 62
emmip_lattice (emmip), 30                            modelparm.emmwrap (emm), 24
emmobj, 5, 6, 34, 35, 58, 77                         models, 63
emtrends, 4, 40, 43, 58, 85                          mvcontrast, 63
expand.grid, 12, 29, 35, 80                          mvregrid, 64, 94
extending-emmeans, 45, 83
                                                     neuralgia, 65
feedlot, 51                                          nonest.basis, 49
fiber, 52                                            nrmlz.emmc (contrast-methods), 18
force_regular (rbind.emmGrid), 78                    nutrition, 66

<a id="p106-b005"></a>

<!-- p106-b005 -->
get, 50                                              Oats, 62
get.lsm.option (lsmeans), 58                         offset, 29
get_emm_option, 58                                   opoly.emmc (contrast-methods), 18
get_emm_option (emm_options), 39                     oranges, 67
glht-support (emm), 24
glht.emmGrid (emm), 24                               p.adjust, 20, 95
glht.emmlf (emm), 24                                 pairs.emm_list (emm_list), 37
glmer.nb, 83                                         pairs.emmGrid, 26, 30, 40, 72
grep, 15                                             pairs.emmGrid (contrast), 14
                                                     pairwise.emmc (contrast-methods), 18
head.emmGrid (rbind.emmGrid), 78                     permute_levels (comb_facs), 11
helmert.emmc (contrast-methods), 18                  pigs, 68
hpd.summary, 53, 90, 92, 93, 97                      plot.emm_list (emm_list), 37
                                                     plot.emmGrid, 4, 30, 40, 69, 101
identity.emmc (contrast-methods), 18                 plot.summary_emm (plot.emmGrid), 69
interaction, 12                                      poly, 20
interaction.plot, 33
inverse (make.tran), 59

<a id="page-107"></a>

## PDF page 107

<a id="p107-b001"></a>

<!-- p107-b001 -->
INDEX                                                                                                107

<a id="p107-b002"></a>

<!-- p107-b002 -->
poly.emmc (contrast-methods), 18                 tukey.emmc (contrast-methods), 18
predict, 82
predict.emmGrid, 30, 31, 40, 70, 100, 101        ubds, 98
predict.emmGrid (summary.emmGrid), 90            untidy, 99
print.emm_list (emm_list), 37                    update, 93
print.emmGrid, 30, 39                            update.emmGrid, 5, 13, 15, 26, 30, 35, 42, 59,
print.emmGrid (str.emmGrid), 89
print.xtable, 104                                            60, 70, 71, 78, 79, 81, 84, 85, 88, 99
print.xtable_emm (xtable.emmGrid), 103           update.summary_emm (update.emmGrid), 99
print.xtableList, 104
pwpm, 10, 72, 75                                 vcov, 48, 83
pwpp, 10, 73, 73                                 vcov.emmGrid, 30
                                                 vcov.emmGrid (str.emmGrid), 89
qdrg, 4, 36, 46, 75, 77
qr, 48                                           weights.emmGrid (contrast), 14
                                                 with_emm_options (emm_options), 39
rbind, 78                                        wrappers, 27
rbind.emm_list, 38                               wrappers (lsmeans), 58
rbind.emm_list (rbind.emmGrid), 78               wtcon.emmc (contrast-methods), 18
rbind.emmGrid, 17, 30, 78, 94
rbind.summary_emm (rbind.emmGrid), 78            xtable.emmGrid, 30, 103
recover_data, 81, 82                             xtable.summary_emm (xtable.emmGrid), 103
recover_data (extending-emmeans), 45             xtableList, 104
ref_grid, 4, 26–29, 35, 40, 41, 44, 45, 60, 61,

<a id="p107-b003"></a>

<!-- p107-b003 -->
76, 80, 89, 101
regrid, 23, 64, 81, 84, 87
revpairwise.emmc (contrast-methods), 18

<a id="p107-b004"></a>

<!-- p107-b004 -->
set.seed, 95
split_fac (comb_facs), 11
str.emm_list (emm_list), 37
str.emmGrid, 30, 89, 101
subset.emmGrid (rbind.emmGrid), 78
summary.emm_list (emm_list), 37
summary.emmGrid, 4, 26, 28, 30, 40, 49, 53,

<a id="p107-b005"></a>

<!-- p107-b005 -->
55, 70, 72, 74, 81, 85, 88, 90, 92,
            99–101, 104
summary_emm, 10
symmint (joint_tests), 54

<a id="p107-b006"></a>

<!-- p107-b006 -->
tail.emmGrid (rbind.emmGrid), 78
terms, 47
test, 54, 56
test (summary.emmGrid), 90
test.emm_list (emm_list), 37
test.emmGrid, 4, 10, 26, 30, 40
trt.vs.ctrl.emmc (contrast-methods), 18
trt.vs.ctrl1.emmc (contrast-methods), 18
trt.vs.ctrlk.emmc (contrast-methods), 18
