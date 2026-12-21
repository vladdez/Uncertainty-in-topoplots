---
id: "christensen2026ordinal"
title: "ordinal: Regression Models for Ordinal Data"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/christensen2026ordinal.pdf"
source_sha256: "afdf1605d62cfa57bac1715f66fa6ef52222a884c87a135b1ae4246ac4775b85"
extraction_format: 1
---

# ordinal: Regression Models for Ordinal Data — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Package ‘ordinal’

<a id="p001-b002"></a>

<!-- p001-b002 -->
July 27, 2026

<a id="p001-b003"></a>

<!-- p001-b003 -->
Type Package
Title Regression Models for Ordinal Data
Version 2026.7-26
Date 2026-07-26
LazyData true
ByteCompile yes
Depends R (>= 2.13.0), stats, methods
Imports ucminf, MASS, Matrix, numDeriv, nlme
Suggests lme4, nnet, xtable, testthat (>= 0.8), tools
Description Implementation of cumulative link (mixed) models also known

<a id="p001-b004"></a>

<!-- p001-b004 -->
as ordered regression models, proportional odds models, proportional
       hazards models for grouped survival times and ordered logit/probit/...
       models. Estimation is via maximum likelihood and mixed models are fitted
       with the Laplace approximation and adaptive Gauss-Hermite quadrature.
       Multiple random effect terms are allowed and they may be nested, crossed or
       partially nested/crossed. Restrictions of symmetry and equidistance can be
       imposed on the thresholds (cut-points/intercepts). Standard model
       methods are available (summary, anova, drop-methods, step,
       confint, predict etc.) in addition to profile methods and slice
       methods for visualizing the likelihood function and checking
       convergence.
License GPL (>= 2)
NeedsCompilation yes

<a id="p001-b005"></a>

<!-- p001-b005 -->
URL https://github.com/runehaubo/ordinal

<a id="p001-b006"></a>

<!-- p001-b006 -->
BugReports https://github.com/runehaubo/ordinal/issues
Author Rune Haubo Bojesen Christensen [aut, cre] (ORCID:

<a id="p001-b007"></a>

<!-- p001-b007 -->
<https://orcid.org/0000-0002-4494-3399>)
Maintainer Rune Haubo Bojesen Christensen <rune.haubo@gmail.com>
Repository CRAN
Date/Publication 2026-07-27 09:30:02 UTC

<a id="p001-b008"></a>

<!-- p001-b008 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2                                          ordinal-package

<a id="p002-b002"></a>

<!-- p002-b002 -->
Contents

<a id="p002-b003"></a>

<!-- p002-b003 -->
ordinal-package . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
         anova.clm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
         clm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
         clm.control . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10
         clm.fit . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
         clm2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13
         clm2.control . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
         clmm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
         clmm.control . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
         clmm2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23
         clmm2.control . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26
         condVar . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
         confint . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
         convergence . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32
         drop.coef . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33
         gfun . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34
         gumbel . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35
         income . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
         lgamma . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38
         nominal_test . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40
         predict.clm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42
         profile.clmm2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44
         slice . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46
         soup . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47
         VarCorr . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49
         wine . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

<a id="p002-b004"></a>

<!-- p002-b004 -->
Index                                                                               52

<a id="p002-b005"></a>

<!-- p002-b005 -->
ordinal-package  Regression Models for Ordinal Data via Cumulative Link (Mixed)
                    Models

<a id="p002-b006"></a>

<!-- p002-b006 -->
Description

<a id="p002-b007"></a>

<!-- p002-b007 -->
This package facilitates analysis of ordinal (ordered categorical data) via cumulative link models
     (CLMs) and cumulative link mixed models (CLMMs). Robust and efficient computational methods
     gives speedy and accurate estimation. A wide range of methods for model fits aids the data analysis.

<a id="p002-b008"></a>

<!-- p002-b008 -->
Details

<a id="p002-b009"></a>

<!-- p002-b009 -->
Package:   ordinal
                    Type:      Package
                    License:   GPL (>= 2)
                    LazyLoad:  yes

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
ordinal-package  3

<a id="p003-b002"></a>

<!-- p003-b002 -->
This package implements cumualtive link models and cumulative link models with normally dis-
tributed random effects, denoted cumulative link mixed (effects) models. Cumulative link models
are also known as ordered regression models, proportional odds models, proportional hazards mod-
els for grouped survival times and ordered logit/probit/... models.
Cumulative link models are fitted with clm and the main features are:

<a id="p003-b003"></a>

<!-- p003-b003 -->
• A range of standard link functions are available.

<a id="p003-b004"></a>

<!-- p003-b004 -->
• In addition to the standard location (additive) effects, scale (multiplicative) effects are also
      allowed.

<a id="p003-b005"></a>

<!-- p003-b005 -->
• nominal effects are allowed for any subset of the predictors — these effects are also known as
      partial proportional odds effects when using the logit link.

<a id="p003-b006"></a>

<!-- p003-b006 -->
• Restrictions can be imposed on the thresholds/cut-points, e.g., symmetry or equidistance.

<a id="p003-b007"></a>

<!-- p003-b007 -->
• A (modified) Newton-Raphson algorithm provides the maximum likelihood estimates of the
      parameters. The estimation scheme is robust, fast and accurate.

<a id="p003-b008"></a>

<!-- p003-b008 -->
• Rank-deficient designs are identified and unidentified coefficients exposed in print and summary
      methods as with glm.

<a id="p003-b009"></a>

<!-- p003-b009 -->
• A suite of standard methods are available including anova, add/drop-methods, step, profile,
      confint.

<a id="p003-b010"></a>

<!-- p003-b010 -->
• A slice method facilitates illustration of the likelihood function and a convergence method
      summarizes the accuracy of the model estimation.

<a id="p003-b011"></a>

<!-- p003-b011 -->
• The predict method can predict probabilities, response class-predictions and cumulative
      probabilities, and it provides standard errors and confidence intervals for the predictions.

<a id="p003-b012"></a>

<!-- p003-b012 -->
Cumulative link mixed models are fitted with clmm and the main features are:

<a id="p003-b013"></a>

<!-- p003-b013 -->
• Any number of random effect terms can be included.
    • The syntax for the model formula resembles that of lmer from the lme4 package.

<a id="p003-b014"></a>

<!-- p003-b014 -->
• Nested random effects, crossed random effects and partially nested/crossed random effects are
      allowed.

<a id="p003-b015"></a>

<!-- p003-b015 -->
• Estimation is via maximum likelihood using the Laplace approximation or adaptive Gauss-
      Hermite quadrature (one random effect).

<a id="p003-b016"></a>

<!-- p003-b016 -->
• Vector-valued and correlated random effects such as random slopes (random coefficient mod-
      els) are fitted with the Laplace approximation.

<a id="p003-b017"></a>

<!-- p003-b017 -->
• Estimation employs sparse matrix methods from the Matrix package.

<a id="p003-b018"></a>

<!-- p003-b018 -->
• During model fitting a Newton-Raphson algorithm updates the conditional modes of the ran-
      dom effects a large number of times. The likelihood function is optimized with a general
      purpose optimizer.

<a id="p003-b019"></a>

<!-- p003-b019 -->
A major update of the package in August 2011 introduced new and improved implementations of
clm and clmm. The old implementations are available with clm2 and clmm2. At the time of writing
there is functionality in clm2 and clmm2 not yet available in clm and clmm. This includes flexible
link functions (log-gamma and Aranda-Ordaz links) and a profile method for random effect variance
parameters in CLMMs. The new implementations are expected to take over the old implementations
at some point, hence the latter will eventually be deprecated and defunct.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4                                                                   anova.clm

<a id="p004-b002"></a>

<!-- p004-b002 -->
Author(s)
     Rune Haubo B Christensen
     Maintainer: Rune Haubo B Christensen <rune.haubo@gmail.com>

<a id="p004-b003"></a>

<!-- p004-b003 -->
Examples
      ## A simple cumulative link model:
      fm1 <- clm(rating ~ contact + temp, data=wine)
      summary(fm1)

<a id="p004-b004"></a>

<!-- p004-b004 -->
## A simple cumulative link mixed model:
      fmm1 <- clmm(rating ~ contact + temp + (1|judge), data=wine)
      summary(fmm1)

<a id="p004-b005"></a>

<!-- p004-b005 -->
anova.clm    ANODE Tables and Likelihood ratio test of cumulative link models

<a id="p004-b006"></a>

<!-- p004-b006 -->
Description

<a id="p004-b007"></a>

<!-- p004-b007 -->
Type I, II, and III analysis of deviance (ANODE) tables for cumulative link models and comparison
     of cumulative link models with likelihood ratio tests. Models may differ by terms in location, scale
     and nominal formulae, in link, threshold function.

<a id="p004-b008"></a>

<!-- p004-b008 -->
Usage

<a id="p004-b009"></a>

<!-- p004-b009 -->
## S3 method for class 'clm'
     anova(object, ..., type = c("I", "II", "III", "1", "2", "3"))

<a id="p004-b010"></a>

<!-- p004-b010 -->
Arguments    a clm object.
     object  optionally one or more additional clm objects.
     ...     the type of hypothesis test if anova is called with a single model; ignored if
     type    more than one model is passed to the method.

<a id="p004-b011"></a>

<!-- p004-b011 -->
Details

<a id="p004-b012"></a>

<!-- p004-b012 -->
The ANODE table returned when anova is called with a single model apply only to terms in
     formula, that is, terms in nominal and scale are ignored.

<a id="p004-b013"></a>

<!-- p004-b013 -->
Value

<a id="p004-b014"></a>

<!-- p004-b014 -->
An analysis of deviance table based on Wald chi-square test if called with a single model and a
     comparison of models with likelihood ratio tests if called with more than one model.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
clm                                                                                5

<a id="p005-b002"></a>

<!-- p005-b002 -->
Author(s)
     Rune Haubo B Christensen

<a id="p005-b003"></a>

<!-- p005-b003 -->
See Also
     clm

<a id="p005-b004"></a>

<!-- p005-b004 -->
Examples

<a id="p005-b005"></a>

<!-- p005-b005 -->
## Analysis of deviance tables with Wald chi-square tests:
      fm <- clm(rating ~ temp * contact, scale=~contact, data=wine)
      anova(fm, type="I")
      anova(fm, type="II")
      anova(fm, type="III")

<a id="p005-b006"></a>

<!-- p005-b006 -->
options(contrasts = c("contr.treatment", "contr.poly"))
      m1 <- clm2(SURENESS ~ PROD, scale = ~PROD, data = soup,

<a id="p005-b007"></a>

<!-- p005-b007 -->
link = "logistic")

<a id="p005-b008"></a>

<!-- p005-b008 -->
## anova
      anova(m1, update(m1, scale = ~.-PROD))
      mN1 <- clm2(SURENESS ~ 1, nominal = ~PROD, data = soup,

<a id="p005-b009"></a>

<!-- p005-b009 -->
link = "logistic")
      anova(m1, mN1)
      anova(m1, update(m1, scale = ~.-PROD), mN1)

<a id="p005-b010"></a>

<!-- p005-b010 -->
## Fit model from polr example:
      if(require(MASS)) {

<a id="p005-b011"></a>

<!-- p005-b011 -->
fm1 <- clm2(Sat ~ Infl + Type + Cont, weights = Freq, data = housing)
            anova(fm1, update(fm1, scale =~ Cont))
      }

<a id="p005-b012"></a>

<!-- p005-b012 -->
clm       Cumulative Link Models

<a id="p005-b013"></a>

<!-- p005-b013 -->
Description

<a id="p005-b014"></a>

<!-- p005-b014 -->
Fits cumulative link models (CLMs) such as the propotional odds model. The model allows for
     various link functions and structured thresholds that restricts the thresholds or cut-points to be e.g.,
     equidistant or symmetrically arranged around the central threshold(s). Nominal effects (partial
     proportional odds with the logit link) are also allowed. A modified Newton algorithm is used to
     optimize the likelihood function.

<a id="p005-b015"></a>

<!-- p005-b015 -->
Usage

<a id="p005-b016"></a>

<!-- p005-b016 -->
clm(formula, scale, nominal, data, weights, start, subset, doFit = TRUE,
        na.action, contrasts, model = TRUE, control=list(),
        link = c("logit", "probit", "cloglog", "loglog", "cauchit",

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6                                                                             clm

<a id="p006-b002"></a>

<!-- p006-b002 -->
"Aranda-Ordaz", "log-gamma"),
   threshold = c("flexible", "symmetric", "symmetric2", "equidistant"), ...)

<a id="p006-b003"></a>

<!-- p006-b003 -->
Arguments       a formula expression as for regression models, of the form response ~ predictors.
     formula    The response should be a factor (preferably an ordered factor), which will be in-
                terpreted as an ordinal response with levels ordered as in the factor. The model
     scale      must have an intercept: attempts to remove one will lead to a warning and will
                be ignored. An offset may be used. See the documentation of formula for other
     nominal    details.

<a id="p006-b004"></a>

<!-- p006-b004 -->
data       an optional formula expression, of the form ~ predictors, i.e. with an empty
     weights    left hand side. An offset may be used. Variables included here will have multi-
     start      plicative effects and can be interpreted as effects on the scale (or dispersion) of
     subset     a latent distribution.
     doFit
     na.action  an optional formula of the form ~ predictors, i.e. with an empty left hand side.
     contrasts  The effects of the predictors in this formula are assumed to be nominal rather
     model      than ordinal - this corresponds to the so-called partial proportional odds (with
     control    the logit link).
     link
     threshold  an optional data frame in which to interpret the variables occurring in the for-
                mulas.
     ...
                optional case weights in fitting. Defaults to 1. Negative weights are not allowed.

<a id="p006-b005"></a>

<!-- p006-b005 -->
initial values for the parameters in the format c(alpha, beta, zeta), where
                alpha are the threshold parameters (adjusted for potential nominal effects),
                beta are the regression parameters and zeta are the scale parameters.

<a id="p006-b006"></a>

<!-- p006-b006 -->
expression saying which subset of the rows of the data should be used in the fit.
                All observations are included by default.

<a id="p006-b007"></a>

<!-- p006-b007 -->
logical for whether the model should be fitted or the model environment should
                be returned.

<a id="p006-b008"></a>

<!-- p006-b008 -->
a function to filter missing data. Applies to terms in all three formulae.

<a id="p006-b009"></a>

<!-- p006-b009 -->
a list of contrasts to be used for some or all of the factors appearing as variables
                in the model formula.

<a id="p006-b010"></a>

<!-- p006-b010 -->
logical for whether the model frame should be part of the returned object.

<a id="p006-b011"></a>

<!-- p006-b011 -->
a list of control parameters passed on to clm.control.

<a id="p006-b012"></a>

<!-- p006-b012 -->
link function, i.e., the type of location-scale distribution assumed for the latent
                distribution. The default "logit" link gives the proportional odds model.

<a id="p006-b013"></a>

<!-- p006-b013 -->
specifies a potential structure for the thresholds (cut-points). "flexible" pro-
                vides the standard unstructured thresholds, "symmetric" restricts the distance
                between the thresholds to be symmetric around the central one or two thresholds
                for odd or equal numbers or thresholds respectively, "symmetric2" restricts the
                latent mean in the reference group to zero; this means that the central threshold
                (even no. response levels) is zero or that the two central thresholds are equal
                apart from their sign (uneven no. response levels), and "equidistant" restricts
                the distance between consecutive thresholds to be of the same size.

<a id="p006-b014"></a>

<!-- p006-b014 -->
additional arguments are passed on to clm.control.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
clm                 7

<a id="p007-b002"></a>

<!-- p007-b002 -->
Details

<a id="p007-b003"></a>

<!-- p007-b003 -->
This is a new (as of August 2011) improved implementation of CLMs. The old implementation is
     available in clm2, but will probably be removed at some point.

<a id="p007-b004"></a>

<!-- p007-b004 -->
There are methods for the standard model-fitting functions, including summary, anova, model.frame,
     model.matrix, drop1, dropterm, step, stepAIC, extractAIC, AIC, coef, nobs, profile, confint,
     vcov and slice.

<a id="p007-b005"></a>

<!-- p007-b005 -->
Value

<a id="p007-b006"></a>

<!-- p007-b006 -->
If doFit = FALSE the result is an environment representing the model ready to be optimized. If
     doFit = TRUE the result is an object of class "clm" with the components listed below.
     Note that some components are only present if scale and nominal are used.

<a id="p007-b007"></a>

<!-- p007-b007 -->
aliased        list of length 3 or less with components alpha, beta and zeta each being logical
                    vectors containing alias information for the parameters of the same names.
     alpha
     alpha.mat      a vector of threshold parameters.
                    (where relevant) a table (data.frame) of threshold parameters where each row
     beta           corresponds to an effect in the nominal formula.
     call
     coefficients   (where relevant) a vector of regression parameters.
     cond.H
                    the mathed call.
     contrasts      a vector of coefficients of the form c(alpha, beta, zeta)
     control
     convergence    condition number of the Hessian matrix at the optimum (i.e. the ratio of the
                    largest to the smallest eigenvalue).
     edf            (where relevant) the contrasts used for the formula part of the model.
                    list of control parameters as generated by clm.control.
     fitted.values
     gradient       convergence code where 0 indicates successful convergence and negative values
     Hessian        indicate convergence failure; 1 indicates successful convergence to a non-unique
     info           optimum.
     link
     logLik         the estimated degrees of freedom, i.e., the number of parameters in the model
     maxGradient    fit.
     model
                    the fitted probabilities.
     n
     na.action      a vector of gradients for the coefficients at the estimated optimum.

<a id="p007-b008"></a>

<!-- p007-b008 -->
the Hessian matrix for the parameters at the estimated optimum.

<a id="p007-b009"></a>

<!-- p007-b009 -->
a table of basic model information for printing.

<a id="p007-b010"></a>

<!-- p007-b010 -->
character, the link function used.

<a id="p007-b011"></a>

<!-- p007-b011 -->
the value of the log-likelihood at the estimated optimum.
                    the maximum absolute gradient, i.e., max(abs(gradient)).
                    if requested (the default), the model.frame containing variables from formula,
                    scale and nominal parts.
                    the number of observations counted as nrow(X), where X is the design matrix.
                    (where relevant) information returned by model.frame on the special handling
                    of NAs.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8                                                       clm

<a id="p008-b002"></a>

<!-- p008-b002 -->
nobs           the number of observations counted as sum(weights).
   nom.contrasts  (where relevant) the contrasts used for the nominal part of the model.
   nom.terms      (where relevant) the terms object for the nominal part.
   nom.xlevels
                  (where relevant) a record of the levels of the factors used in fitting for the
   start          nominal part.
                  the parameter values at which the optimization has started. An attribute start.iter
   S.contrasts    gives the number of iterations to obtain starting values for models where scale
   S.terms        is specified or where the cauchit link is chosen.
   S.xlevels      (where relevant) the contrasts used for the scale part of the model.
                  (where relevant) the terms object for the scale part.
   terms          (where relevant) a record of the levels of the factors used in fitting for the scale
   Theta          part.
                  the terms object for the formula part.
   threshold      (where relevant) a table (data.frame) of thresholds for all combinations of lev-
   tJac           els of factors in the nominal formula.
   xlevels
                  character, the threshold structure used.
   y.levels
                  the transpose of the Jacobian for the threshold structure.
   zeta
                  (where relevant) a record of the levels of the factors used in fitting for the
                  formula part.

<a id="p008-b003"></a>

<!-- p008-b003 -->
the levels of the response variable after removing levels for which all weights
                  are zero.

<a id="p008-b004"></a>

<!-- p008-b004 -->
(where relevant) a vector of scale regression parameters.

<a id="p008-b005"></a>

<!-- p008-b005 -->
Author(s)
     Rune Haubo B Christensen

<a id="p008-b006"></a>

<!-- p008-b006 -->
Examples

<a id="p008-b007"></a>

<!-- p008-b007 -->
fm1 <- clm(rating ~ temp * contact, data = wine)
      fm1 ## print method
      summary(fm1)
      fm2 <- update(fm1, ~.-temp:contact)
      anova(fm1, fm2)

<a id="p008-b008"></a>

<!-- p008-b008 -->
drop1(fm1, test = "Chi")
      add1(fm1, ~.+judge, test = "Chi")

<a id="p008-b009"></a>

<!-- p008-b009 -->
fm2 <- step(fm1)
      summary(fm2)

<a id="p008-b010"></a>

<!-- p008-b010 -->
coef(fm1)
      vcov(fm1)
      AIC(fm1)
      extractAIC(fm1)
      logLik(fm1)

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
clm                                                                              9

<a id="p009-b002"></a>

<!-- p009-b002 -->
fitted(fm1)

<a id="p009-b003"></a>

<!-- p009-b003 -->
confint(fm1) ## type = "profile"
     confint(fm1, type = "Wald")
     pr1 <- profile(fm1)
     confint(pr1)

<a id="p009-b004"></a>

<!-- p009-b004 -->
## plotting the profiles:
     par(mfrow = c(2, 2))
     plot(pr1, root = TRUE) ## check for linearity
     par(mfrow = c(2, 2))
     plot(pr1)
     par(mfrow = c(2, 2))
     plot(pr1, approx = TRUE)
     par(mfrow = c(2, 2))
     plot(pr1, Log = TRUE)
     par(mfrow = c(2, 2))
     plot(pr1, Log = TRUE, relative = FALSE)

<a id="p009-b005"></a>

<!-- p009-b005 -->
## other link functions:
     fm4.lgt <- update(fm1, link = "logit") ## default
     fm4.prt <- update(fm1, link = "probit")
     fm4.ll <- update(fm1, link = "loglog")
     fm4.cll <- update(fm1, link = "cloglog")
     fm4.cct <- update(fm1, link = "cauchit")
     anova(fm4.lgt, fm4.prt, fm4.ll, fm4.cll, fm4.cct)

<a id="p009-b006"></a>

<!-- p009-b006 -->
## structured thresholds:
     fm5 <- update(fm1, threshold = "symmetric")
     fm6 <- update(fm1, threshold = "equidistant")
     anova(fm1, fm5, fm6)

<a id="p009-b007"></a>

<!-- p009-b007 -->
## the slice methods:
     slice.fm1 <- slice(fm1)
     par(mfrow = c(3, 3))
     plot(slice.fm1)
     ## see more at '?slice.clm'

<a id="p009-b008"></a>

<!-- p009-b008 -->
## Another example:
     fm.soup <- clm(SURENESS ~ PRODID, data = soup)
     summary(fm.soup)

<a id="p009-b009"></a>

<!-- p009-b009 -->
if(require(MASS)) { ## dropterm, addterm, stepAIC, housing
           fm1 <- clm(rating ~ temp * contact, data = wine)
           dropterm(fm1, test = "Chi")
           addterm(fm1, ~.+judge, test = "Chi")
           fm3 <- stepAIC(fm1)
           summary(fm3)

<a id="p009-b010"></a>

<!-- p009-b010 -->
## Example from MASS::polr:
           fm1 <- clm(Sat ~ Infl + Type + Cont, weights = Freq, data = housing)
           summary(fm1)
     }

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10                                                                     clm.control

<a id="p010-b002"></a>

<!-- p010-b002 -->
clm.control     Set control parameters for cumulative link models

<a id="p010-b003"></a>

<!-- p010-b003 -->
Description
     Set control parameters for cumulative link models

<a id="p010-b004"></a>

<!-- p010-b004 -->
Usage

<a id="p010-b005"></a>

<!-- p010-b005 -->
clm.control(method = c("Newton", "model.frame", "design", "ucminf", "nlminb",
          "optim"),
          sign.location = c("negative", "positive"),
          sign.nominal = c("positive", "negative"),
          ..., trace = 0L,
          maxIter = 100L, gradTol = 1e-06, maxLineIter = 15L, relTol = 1e-6,
          tol = sqrt(.Machine$double.eps), maxModIter = 5L,
          convergence = c("warn", "silent", "stop", "message"))

<a id="p010-b006"></a>

<!-- p010-b006 -->
Arguments           "Newton" fits the model by maximum likelihood and "model.frame" cause
     method         clm to return the model.frame, "design" causes clm to return a list of design
                    matrices etc. that can be used with clm.fit. ucminf, nlminb and optim refer
     sign.location  to general purpose optimizers.
     sign.nominal
     trace          change sign of the location part of the model.
     maxIter
     gradTol        change sign of the nominal part of the model.
     maxLineIter    numerical, if > 0 information is printed about and during the optimization pro-
     relTol         cess. Defaults to 0.
     tol            the maximum number of Newton-Raphson iterations. Defaults to 100.
                    the maximum absolute gradient; defaults to 1e-6.
     maxModIter
     convergence    the maximum number of step halfings allowed if a Newton(-Raphson) step over
     ...            shoots. Defaults to 15.

<a id="p010-b007"></a>

<!-- p010-b007 -->
relative convergence tolerence: relative change in the parameter estimates be-
                    tween Newton iterations. Defaults to 1e-6.

<a id="p010-b008"></a>

<!-- p010-b008 -->
numerical tolerence on eigenvalues to determine negative-definiteness of Hes-
                    sian. If the Hessian of a model fit is negative definite, the fitting algorithm did
                    not converge. If the Hessian is singular, the fitting algorithm did converge albeit
                    not to a unique optimum, so one or more parameters are not uniquely determined
                    even though the log-likelihood value is.

<a id="p010-b009"></a>

<!-- p010-b009 -->
the maximum allowable number of consecutive iterations where the Newton step
                    needs to be modified to be a decent direction. Defaults to 5.

<a id="p010-b010"></a>

<!-- p010-b010 -->
action to take if the fitting algorithm did not converge.
                    control arguments parsed on to ucminf, nlminb or optim.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
clm.fit                                                                            11

<a id="p011-b002"></a>

<!-- p011-b002 -->
Value
     a list of control parameters.

<a id="p011-b003"></a>

<!-- p011-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p011-b004"></a>

<!-- p011-b004 -->
See Also
     clm

<a id="p011-b005"></a>

<!-- p011-b005 -->
clm.fit        Fit Cumulative Link Models

<a id="p011-b006"></a>

<!-- p011-b006 -->
Description

<a id="p011-b007"></a>

<!-- p011-b007 -->
A direct fitter of cumulative link models.

<a id="p011-b008"></a>

<!-- p011-b008 -->
Usage

<a id="p011-b009"></a>

<!-- p011-b009 -->
clm.fit(y, ...)

<a id="p011-b010"></a>

<!-- p011-b010 -->
## Default S3 method:
     clm.fit(y, ...)

<a id="p011-b011"></a>

<!-- p011-b011 -->
## S3 method for class 'factor'
     clm.fit(y, X, S, N, weights = rep(1, nrow(X)),

<a id="p011-b012"></a>

<!-- p011-b012 -->
offset = rep(0, nrow(X)), S.offset = rep(0, nrow(X)),
             control = list(), start, doFit=TRUE,
             link = c("logit", "probit", "cloglog", "loglog", "cauchit",

<a id="p011-b013"></a>

<!-- p011-b013 -->
"Aranda-Ordaz", "log-gamma"),
             threshold = c("flexible", "symmetric", "symmetric2", "equidistant"),
             ...)

<a id="p011-b014"></a>

<!-- p011-b014 -->
Arguments      for the default method a list of model components. For the factor method the
     y         response variable; a factor, preferably and ordered factor.
               optional design matrices for the regression parameters, scale parameters and
     X, S, N   nominal parameters respectively.
               optional case weights.
     weights   an optional offset.
     offset    an optional offset for the scale part of the model.
     S.offset  a list of control parameters, optionally a call to clm.control.
     control

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12                                                               clm.fit

<a id="p012-b002"></a>

<!-- p012-b002 -->
start      an optional list of starting values of the form c(alpha, beta, zeta) for the
               thresholds and nominal effects (alpha), regression parameters (beta) and scale
    doFit      parameters (zeta).
    link
    threshold  logical for whether the model should be fit or the model environment should be
    ...        returned.

<a id="p012-b003"></a>

<!-- p012-b003 -->
the link function.
               the threshold structure, see further at clm.

<a id="p012-b004"></a>

<!-- p012-b004 -->
currently not used.

<a id="p012-b005"></a>

<!-- p012-b005 -->
Details

<a id="p012-b006"></a>

<!-- p012-b006 -->
This function does almost the same thing that clm does: it fits a cumulative link model. The main
     differences are that clm.fit does not setup design matrices from formulae and only does minimal
     post processing after parameter estimation.

<a id="p012-b007"></a>

<!-- p012-b007 -->
Compared to clm, clm.fit does little to warn the user of any problems with data or model. How-
     ever, clm.fit will attempt to identify column rank defecient designs. Any unidentified parameters
     are indicated in the aliased component of the fit.

<a id="p012-b008"></a>

<!-- p012-b008 -->
clm.fit.factor is not able to check if all thresholds are increasing when nominal effects are
     specified since it needs access to the terms object for the nominal model. If the terms object for the
     nominal model (nom.terms) is included in y, the default method is able to chech if all thresholds
     are increasing.

<a id="p012-b009"></a>

<!-- p012-b009 -->
Value

<a id="p012-b010"></a>

<!-- p012-b010 -->
A list with the following components: aliased, alpha, coefficients, cond.H, convergence,
     df.residual, edf, fitted.values, gradient, Hessian, logLik, maxGradient, message, n,
     niter, nobs, tJac, vcov and optionally beta, zeta These components are documented in clm.

<a id="p012-b011"></a>

<!-- p012-b011 -->
Author(s)
     Rune Haubo B Christensen

<a id="p012-b012"></a>

<!-- p012-b012 -->
See Also
     clm

<a id="p012-b013"></a>

<!-- p012-b013 -->
Examples

<a id="p012-b014"></a>

<!-- p012-b014 -->
## A simple example:                                 method
    fm1 <- clm(rating ~ contact + temp, data=wine)
    summary(fm1)
    ## get the model frame containing y and X:
    mf1 <- update(fm1, method="design")
    names(mf1)
    res <- clm.fit(mf1$y, mf1$X) ## invoking the factor
    stopifnot(all.equal(coef(res), coef(fm1)))
    names(res)

<a id="p012-b015"></a>

<!-- p012-b015 -->
## Fitting with the default method:

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
clm2                                                                    13

<a id="p013-b002"></a>

<!-- p013-b002 -->
mf1$control$method <- "Newton"
res2 <- clm.fit(mf1)
stopifnot(all.equal(coef(res2), coef(fm1)))

<a id="p013-b003"></a>

<!-- p013-b003 -->
clm2           Cumulative link models

<a id="p013-b004"></a>

<!-- p013-b004 -->
Description

<a id="p013-b005"></a>

<!-- p013-b005 -->
A new improved implementation of CLMs is available in clm.

<a id="p013-b006"></a>

<!-- p013-b006 -->
Fits cumulative link models with an additive model for the location and a multiplicative model for
     the scale. The function allows for structured thresholds. A popular special case of a CLM is the
     proportional odds model. In addition to the standard link functions, two flexible link functions,
     "Arandar-Ordaz" and "log-gamma" are available, where an extra link function parameter provides
     additional flexibility. A subset of the predictors can be allowed to have nominal rather than ordinal
     effects. This has been termed "partial proportional odds" when the link is the logistic.

<a id="p013-b007"></a>

<!-- p013-b007 -->
Usage

<a id="p013-b008"></a>

<!-- p013-b008 -->
clm2(location, scale, nominal, data, weights, start, subset,
           na.action, contrasts, Hess = TRUE, model,
           link = c("logistic", "probit", "cloglog", "loglog",
           "cauchit", "Aranda-Ordaz", "log-gamma"), lambda,
           doFit = TRUE, control,
           threshold = c("flexible", "symmetric", "equidistant"), ...)

<a id="p013-b009"></a>

<!-- p013-b009 -->
Arguments      a formula expression as for regression models, of the form response ~ predictors.
     location  The response should be a factor (preferably an ordered factor), which will be in-
               terpreted as an ordinal response with levels ordered as in the factor. The model
     scale     must have an intercept: attempts to remove one will lead to a warning and will
     nominal   be ignored. An offset may be used. See the documentation of formula for other
     data      details.
     weights
     start     a optional formula expression as for the location part, of the form ~ predictors,
               i.e. with an empty left hand side. An offset may be used. See the documentation
               of formula for other details.

<a id="p013-b010"></a>

<!-- p013-b010 -->
an optional formula of the form ~ predictors, i.e. with an empty left hand side.
               The effects of the predictors in this formula are assumed to nominal.

<a id="p013-b011"></a>

<!-- p013-b011 -->
an optional data frame in which to interpret the variables occurring in the for-
               mulas.

<a id="p013-b012"></a>

<!-- p013-b012 -->
optional case weights in fitting. Defaults to 1.

<a id="p013-b013"></a>

<!-- p013-b013 -->
initial values for the parameters in the format c(alpha, beta, log(zeta),
               lambda).

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14             clm2

<a id="p014-b002"></a>

<!-- p014-b002 -->
subset     expression saying which subset of the rows of the data should be used in the fit.
    na.action  All observations are included by default.
    contrasts
    Hess       a function to filter missing data. Applies to terms in all three formulae.

<a id="p014-b003"></a>

<!-- p014-b003 -->
model      a list of contrasts to be used for some or all of the factors appearing as variables
    link       in the model formula.

<a id="p014-b004"></a>

<!-- p014-b004 -->
lambda     logical for whether the Hessian (the inverse of the observed information matrix)
               should be computed. Use Hess = TRUE if you intend to call summary or vcov on
    doFit      the fit and Hess = FALSE in all other instances to save computing time. The ar-
    control    gument is ignored if method = "Newton" where the Hessian is always computed
    threshold  and returned. Defaults to TRUE.

<a id="p014-b005"></a>

<!-- p014-b005 -->
...        logical for whether the model frames should be part of the returned object.

<a id="p014-b006"></a>

<!-- p014-b006 -->
link function, i.e. the type of location-scale distribution assumed for the latent
               distribution. The Aranda-Ordaz and log-gamma links add additional flexibil-
               ity with a link function parameter, lambda. The Aranda-Ordaz link (Aranda-
               Ordaz, 1983) equals the logistic link, when lambda = 1 and approaches the
               loglog link when lambda approaches zero. The log-gamma link (Genter and
               Farewell, 1985) equals the loglog link when lambda = 1, the probit link when
               lambda = 0 and the cloglog link when lambda = -1.

<a id="p014-b007"></a>

<!-- p014-b007 -->
numerical scalar: the link function parameter. Used in combination with link
               Aranda-Ordaz or log-gamma and otherwise ignored. If lambda is specified,
               the model is estimated with lambda fixed at this value and otherwise lambda
               is estimated by ML. For Aranda-Ordaz lambda has to be positive; > 1e-5 for
               numerical reasons.

<a id="p014-b008"></a>

<!-- p014-b008 -->
logical for whether the model should be fit or the model environment should be
               returned.

<a id="p014-b009"></a>

<!-- p014-b009 -->
a call to clm2.control.

<a id="p014-b010"></a>

<!-- p014-b010 -->
specifies a potential structure for the thresholds (cut-points). "flexible" pro-
               vides the standard unstructured thresholds, "symmetric" restricts the distance
               between the thresholds to be symmetric around the central one or two thresh-
               olds for odd or equal numbers or thresholds respectively, and "equidistant"
               restricts the distance between consecutive thresholds to the same value.

<a id="p014-b011"></a>

<!-- p014-b011 -->
additional arguments are passed on to clm2.control and possibly further on
               to the optimizer, which can lead to surprising error or warning messages when
               mistyping arguments etc.

<a id="p014-b012"></a>

<!-- p014-b012 -->
Details

<a id="p014-b013"></a>

<!-- p014-b013 -->
There are methods for the standard model-fitting functions, including summary, vcov, predict,
     anova, logLik, profile, plot.profile, confint, update, dropterm, addterm, and an extractAIC
     method.

<a id="p014-b014"></a>

<!-- p014-b014 -->
The design of the implementation is inspired by an idea proposed by Douglas Bates in the talk
     "Exploiting sparsity in model matrices" presented at the DSC conference in Copenhagen, July 14
     2009. Basically an environment is set up with all the information needed to optimize the likeli-
     hood function. Extractor functions are then used to get the value of likelihood at current or given
     parameter values and to extract current values of the parameters. All computations are performed

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
clm2           15

<a id="p015-b002"></a>

<!-- p015-b002 -->
inside the environment and relevant variables are updated during the fitting process. After optimizer
termination relevant variables are extracted from the environment and the remaining are discarded.

<a id="p015-b003"></a>

<!-- p015-b003 -->
Some aspects of clm2, for instance, how starting values are obtained, and of the associated methods
are inspired by polr from package MASS.

<a id="p015-b004"></a>

<!-- p015-b004 -->
Value

<a id="p015-b005"></a>

<!-- p015-b005 -->
If doFit = FALSE the result is an environment representing the model ready to be optimized. If
     doFit = TRUE the result is an object of class "clm2" with the following components:

<a id="p015-b006"></a>

<!-- p015-b006 -->
beta           the parameter estimates of the location part.
zeta
               the parameter estimates of the scale part on the log scale; the scale parameter
Alpha          estimates on the original scale are given by exp(zeta).
Theta
xi             vector or matrix of the threshold parameters.

<a id="p015-b007"></a>

<!-- p015-b007 -->
lambda         vector or matrix of the thresholds.
coefficients   vector of threshold parameters, which, given a threshold function (e.g. "equidistant"),
               and possible nominal effects define the class boundaries, Theta.
df.residual
fitted.values  the value of lambda if lambda is supplied or estimated, otherwise missing.
               the coefficients of the intercepts (theta), the location (beta), the scale (zeta),
convergence    and the link function parameter (lambda).
gradient
optRes         the number of residual degrees of freedoms, calculated using the weights.

<a id="p015-b008"></a>

<!-- p015-b008 -->
logLik         vector of fitted values for each observation. An observation here is each of the
Hessian        scalar elements of the multinomial table and not a multinomial vector.
               TRUE if the gradient based convergence criterion is met and FALSE otherwise.
scale
location       vector of gradients for all the parameters at termination of the optimizer.
nominal
edf            list with results from the optimizer. The contents of the list depends on the
start          choice of optimizer.
convTol
               the log likelihood of the model at optimizer termination.
method         if the model was fitted with Hess = TRUE, this is the Hessian matrix of the pa-
y              rameters at the optimum.
lev            model.frame for the scale model.
nobs           model.frame for the location model.
               model.frame for the nominal model.

<a id="p015-b009"></a>

<!-- p015-b009 -->
the (effective) number of degrees of freedom used by the model.

<a id="p015-b010"></a>

<!-- p015-b010 -->
the starting values.

<a id="p015-b011"></a>

<!-- p015-b011 -->
convergence tolerance for the maximum absolute gradient of the parameters at
               termination of the optimizer.

<a id="p015-b012"></a>

<!-- p015-b012 -->
character, the optimizer.

<a id="p015-b013"></a>

<!-- p015-b013 -->
the response variable.

<a id="p015-b014"></a>

<!-- p015-b014 -->
the names of the levels of the response variable.

<a id="p015-b015"></a>

<!-- p015-b015 -->
the (effective) number of observations, calculated as the sum of the weights.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16                                                                                       clm2

<a id="p016-b002"></a>

<!-- p016-b002 -->
threshold    character, the threshold function used in the model.
    estimLambda  1 if lambda is estimated in one of the flexible link functions and 0 otherwise.
    link         character, the link function used in the model.
    call         the matched call.
    contrasts    contrasts applied to terms in location and scale models.
    na.action    the function used to filter missing data.

<a id="p016-b003"></a>

<!-- p016-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p016-b004"></a>

<!-- p016-b004 -->
References

<a id="p016-b005"></a>

<!-- p016-b005 -->
Agresti, A. (2002) Categorical Data Analysis. Second edition. Wiley.
     Aranda-Ordaz, F. J. (1983) An Extension of the Proportional-Hazards Model for Grouped Data.
     Biometrics, 39, 109-117.
     Genter, F. C. and Farewell, V. T. (1985) Goodness-of-link testing in ordinal regression models. The
     Canadian Journal of Statistics, 13(1), 37-44.
     Christensen, R. H. B., Cleaver, G. and Brockhoff, P. B. (2011) Statistical and Thurstonian models
     for the A-not A protocol with and without sureness. Food Quality and Preference, 22, pp. 542-549.

<a id="p016-b006"></a>

<!-- p016-b006 -->
Examples
      options(contrasts = c("contr.treatment", "contr.poly"))

<a id="p016-b007"></a>

<!-- p016-b007 -->
## A tabular data set:
    (tab26 <- with(soup, table("Product" = PROD, "Response" = SURENESS)))
    dimnames(tab26)[[2]] <- c("Sure", "Not Sure", "Guess", "Guess", "Not Sure", "Sure")
    dat26 <- expand.grid(sureness = as.factor(1:6), prod = c("Ref", "Test"))
    dat26$wghts <- c(t(tab26))

<a id="p016-b008"></a>

<!-- p016-b008 -->
m1 <- clm2(sureness ~ prod, scale = ~prod, data = dat26,
                   weights = wghts, link = "logistic")

<a id="p016-b009"></a>

<!-- p016-b009 -->
## print, summary,  vcov,  logLik,  AIC:
    m1
    summary(m1)
    vcov(m1)
    logLik(m1)
    AIC(m1)
    coef(m1)
    coef(summary(m1))

<a id="p016-b010"></a>

<!-- p016-b010 -->
## link functions:
    m2 <- update(m1, link = "probit")
    m3 <- update(m1, link = "cloglog")
    m4 <- update(m1, link = "loglog")
    m5 <- update(m1, link = "cauchit", start = coef(m1))
    m6 <- update(m1, link = "Aranda-Ordaz", lambda = 1)

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
clm2                                                                               17

<a id="p017-b002"></a>

<!-- p017-b002 -->
m7 <- update(m1, link = "Aranda-Ordaz")
m8 <- update(m1, link = "log-gamma", lambda = 1)
m9 <- update(m1, link = "log-gamma")

<a id="p017-b003"></a>

<!-- p017-b003 -->
## nominal effects:
mN1 <- clm2(sureness ~ 1, nominal = ~ prod, data = dat26,

<a id="p017-b004"></a>

<!-- p017-b004 -->
weights = wghts, link = "logistic")
anova(m1, mN1)

<a id="p017-b005"></a>

<!-- p017-b005 -->
## optimizer / method:
update(m1, scale = ~ 1, method = "Newton")
update(m1, scale = ~ 1, method = "nlminb")
update(m1, scale = ~ 1, method = "optim")

<a id="p017-b006"></a>

<!-- p017-b006 -->
## threshold functions
mT1 <- update(m1, threshold = "symmetric")
mT2 <- update(m1, threshold = "equidistant")
anova(m1, mT1, mT2)

<a id="p017-b007"></a>

<!-- p017-b007 -->
## Extend example from polr in package MASS:
## Fit model from polr example:
if(require(MASS)) {

<a id="p017-b008"></a>

<!-- p017-b008 -->
fm1 <- clm2(Sat ~ Infl + Type + Cont, weights = Freq, data = housing)
      fm1
      summary(fm1)
      ## With probit link:
      summary(update(fm1, link = "probit"))
      ## Allow scale to depend on Cont-variable
      summary(fm2 <- update(fm1, scale =~ Cont))
      anova(fm1, fm2)
      ## which seems to improve the fit
}

<a id="p017-b009"></a>

<!-- p017-b009 -->
#################################
## It is possible to fit multinomial models (i.e. with nominal
## effects) as the following example shows:
if(require(nnet)) {

<a id="p017-b010"></a>

<!-- p017-b010 -->
(hous1.mu <- multinom(Sat ~ 1, weights = Freq, data = housing))
      (hous1.clm <- clm2(Sat ~ 1, weights = Freq, data = housing))

<a id="p017-b011"></a>

<!-- p017-b011 -->
## It is the same likelihood:
      all.equal(logLik(hous1.mu), logLik(hous1.clm))

<a id="p017-b012"></a>

<!-- p017-b012 -->
## and the same fitted values:
      fitHous.mu <-

<a id="p017-b013"></a>

<!-- p017-b013 -->
t(fitted(hous1.mu))[t(col(fitted(hous1.mu)) == unclass(housing$Sat))]
      all.equal(fitted(hous1.clm), fitHous.mu)

<a id="p017-b014"></a>

<!-- p017-b014 -->
## The coefficients of multinom can be retrieved from the clm2-object
      ## by:
      Pi <- diff(c(0, plogis(hous1.clm$xi), 1))
      log(Pi[2:3]/Pi[1])

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18                                                                   clm2.control

<a id="p018-b002"></a>

<!-- p018-b002 -->
## A larger model with explanatory variables:
          (hous.mu <- multinom(Sat ~ Infl + Type + Cont, weights = Freq, data = housing))
          (hous.clm <- clm2(Sat ~ 1, nominal = ~ Infl + Type + Cont, weights = Freq,

<a id="p018-b003"></a>

<!-- p018-b003 -->
data = housing))

<a id="p018-b004"></a>

<!-- p018-b004 -->
## Almost the same likelihood:
          all.equal(logLik(hous.mu), logLik(hous.clm))

<a id="p018-b005"></a>

<!-- p018-b005 -->
## And almost the same fitted values:
          fitHous.mu <-

<a id="p018-b006"></a>

<!-- p018-b006 -->
t(fitted(hous.mu))[t(col(fitted(hous.mu)) == unclass(housing$Sat))]
          all.equal(fitted(hous.clm), fitHous.mu)
          all.equal(round(fitted(hous.clm), 5), round(fitHous.mu), 5)
    }

<a id="p018-b007"></a>

<!-- p018-b007 -->
clm2.control  Set control parameters for cumulative link models

<a id="p018-b008"></a>

<!-- p018-b008 -->
Description
     Set control parameters for cumulative link models

<a id="p018-b009"></a>

<!-- p018-b009 -->
Usage

<a id="p018-b010"></a>

<!-- p018-b010 -->
clm2.control(method = c("ucminf", "Newton", "nlminb", "optim",
                       "model.frame"), ..., convTol = 1e-4,
                       trace = 0, maxIter = 100, gradTol = 1e-5,
                       maxLineIter = 10)

<a id="p018-b011"></a>

<!-- p018-b011 -->
Arguments         the optimizer used to maximize the likelihood function. "Newton" only works
     method       for models without scale, structured thresholds and flexible link functions, but
                  is considerably faster than the other optimizers when applicable. model.frame
     ...          simply returns a list of model frames with the location, scale and nominal model
     convTol      frames. "optim" uses the "BFGS" method.
     trace
     maxIter      control arguments passed on to the chosen optimizer; see ucminf, optim, and
     gradTol      nlminb for details.
     maxLineIter
                  convergence criterion on the size of the maximum absolute gradient.

<a id="p018-b012"></a>

<!-- p018-b012 -->
numerical, if > 0 information is printed about and during the optimization pro-
                  cess. Defaults to 0.

<a id="p018-b013"></a>

<!-- p018-b013 -->
the maximum number of Newton-Raphson iterations. Defaults to 100.

<a id="p018-b014"></a>

<!-- p018-b014 -->
the maximum absolute gradient. This is the termination criterion and defaults to
                  1e-5.

<a id="p018-b015"></a>

<!-- p018-b015 -->
the maximum number of step halfings allowed if a Newton(-Raphson) step over
                  shoots. Defaults to 10.

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
clmm                                          19

<a id="p019-b002"></a>

<!-- p019-b002 -->
Value
     a list of control parameters.

<a id="p019-b003"></a>

<!-- p019-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p019-b004"></a>

<!-- p019-b004 -->
See Also
     clm2

<a id="p019-b005"></a>

<!-- p019-b005 -->
clmm            Cumulative Link Mixed Models

<a id="p019-b006"></a>

<!-- p019-b006 -->
Description

<a id="p019-b007"></a>

<!-- p019-b007 -->
Fits Cumulative Link Mixed Models with one or more random effects via the Laplace approximation
     or quadrature methods

<a id="p019-b008"></a>

<!-- p019-b008 -->
Usage

<a id="p019-b009"></a>

<!-- p019-b009 -->
clmm(formula, data, weights, start, subset, na.action, contrasts, Hess =
     TRUE, model = TRUE, link = c("logit", "probit", "cloglog", "loglog",
     "cauchit"), doFit = TRUE, control = list(), nAGQ = 1L,
     threshold = c("flexible", "symmetric", "symmetric2", "equidistant"), ...)

<a id="p019-b010"></a>

<!-- p019-b010 -->
Arguments       a two-sided linear formula object describing the fixed-effects part of the model,
     formula    with the response on the left of a ~ operator and the terms, separated by + op-
                erators, on the right. The vertical bar character "|" separates an expression for a
     data       model matrix and a grouping factor.
     weights
     start      an optional data frame in which to interpret the variables occurring in the for-
                mula.
     subset
     na.action  optional case weights in fitting. Defaults to 1.
     contrasts  optional initial values for the parameters in the format c(alpha, beta, tau),
                where alpha are the threshold parameters, beta are the fixed regression param-
                eters and tau are variance parameters for the random effects on the log scale.

<a id="p019-b011"></a>

<!-- p019-b011 -->
expression saying which subset of the rows of the data should be used in the fit.
                All observations are included by default.

<a id="p019-b012"></a>

<!-- p019-b012 -->
a function to filter missing data.

<a id="p019-b013"></a>

<!-- p019-b013 -->
a list of contrasts to be used for some or all of the factors appearing as variables
                in the model formula.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20                                                                                                 clmm

<a id="p020-b002"></a>

<!-- p020-b002 -->
Hess                logical for whether the Hessian (the inverse of the observed information matrix)
    model               should be computed. Use Hess = TRUE if you intend to call summary or vcov on
    link                the fit and Hess = FALSE in all other instances to save computing time.
    doFit
    control             logical for whether the model frames should be part of the returned object.
    nAGQ
                        link function, i.e. the type of location-scale distribution assumed for the latent
    threshold           distribution. The default "logit" link gives the proportional odds mixed model.

<a id="p020-b003"></a>

<!-- p020-b003 -->
...                 logical for whether the model should be fit or the model environment should be
                        returned.

<a id="p020-b004"></a>

<!-- p020-b004 -->
a call to clmm.control

<a id="p020-b005"></a>

<!-- p020-b005 -->
integer; the number of quadrature points to use in the adaptive Gauss-Hermite
                        quadrature approximation to the likelihood function. The default (1) gives the
                        Laplace approximation. Higher values generally provide higher precision at the
                        expense of longer computation times, and values between 5 and 10 generally
                        provide accurate maximum likelihood estimates. Negative values give the non-
                        adaptive Gauss-Hermite quadrature approximation, which is generally faster but
                        less accurate than the adaptive version. See the references for further details.
                        Quadrature methods are only available with a single random effects term; the
                        Laplace approximation is always available.

<a id="p020-b006"></a>

<!-- p020-b006 -->
specifies a potential structure for the thresholds (cut-points). "flexible" pro-
                        vides the standard unstructured thresholds, "symmetric" restricts the distance
                        between the thresholds to be symmetric around the central one or two thresholds
                        for odd or equal numbers or thresholds respectively, "symmetric2" restricts the
                        latent mean in the reference group to zero; this means that the central threshold
                        (even no. response levels) is zero or that the two central thresholds are equal
                        apart from their sign (uneven no. response levels), and "equidistant" restricts
                        the distance between consecutive thresholds to be of the same size.

<a id="p020-b007"></a>

<!-- p020-b007 -->
additional arguments are passed on to clm.control.

<a id="p020-b008"></a>

<!-- p020-b008 -->
Details

<a id="p020-b009"></a>

<!-- p020-b009 -->
This is a new (as of August 2011) improved implementation of CLMMs. The old implementation is
     available in clmm2. Some features are not yet available in clmm; for instance scale effects, nominal
     effects and flexible link functions are currently only available in clmm2. clmm is expected to take
     over clmm2 at some point.

<a id="p020-b010"></a>

<!-- p020-b010 -->
There are standard print, summary and anova methods implemented for "clmm" objects.

<a id="p020-b011"></a>

<!-- p020-b011 -->
Value                   threshold parameters.
                        fixed effect regression parameters.
     a list containing  standard deviation of the random effect terms.
                        log(stDev) - the scale at which the log-likelihood function is optimized.
     alpha              the estimated model parameters = c(alpha, beta, tau).
     beta
     stDev
     tau
     coefficients

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
clmm                                                                        21

<a id="p021-b002"></a>

<!-- p021-b002 -->
control        List of control parameters as generated by clm.control.
Hessian        Hessian of the model coefficients.
edf            the estimated degrees of freedom used by the model = length(coefficients).
nobs           sum(weights).
n              length(y).
fitted.values  fitted values evaluated with the random effects at their conditional modes.
df.residual    residual degrees of freedom; length(y) - sum(weights)
tJac           Jacobian of the threshold function corresponding to the mapping from standard
               flexible thresholds to those used in the model.
terms          the terms object for the fixed effects.
contrasts      contrasts applied to the fixed model terms.
na.action      the function used to filter missing data.
call           the matched call.
logLik         value of the log-likelihood function for the model at the optimum.
Niter          number of Newton iterations in the inner loop update of the conditional modes
               of the random effects.
optRes         list of results from the optimizer.
ranef          list of the conditional modes of the random effects.
condVar        list of the conditional variance of the random effects at their conditional modes.

<a id="p021-b003"></a>

<!-- p021-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p021-b004"></a>

<!-- p021-b004 -->
Examples

<a id="p021-b005"></a>

<!-- p021-b005 -->
## Cumulative link model with one random term:
      fmm1 <- clmm(rating ~ temp + contact + (1|judge), data = wine)
      summary(fmm1)

<a id="p021-b006"></a>

<!-- p021-b006 -->
## Not run:
      ## May take a couple of seconds to run this.

<a id="p021-b007"></a>

<!-- p021-b007 -->
## Cumulative link mixed model with two random terms:
      mm1 <- clmm(SURENESS ~ PROD + (1|RESP) + (1|RESP:PROD), data = soup,

<a id="p021-b008"></a>

<!-- p021-b008 -->
link = "probit", threshold = "equidistant")
      mm1
      summary(mm1)

<a id="p021-b009"></a>

<!-- p021-b009 -->
## test random effect:
      mm2 <- clmm(SURENESS ~ PROD + (1|RESP), data = soup,

<a id="p021-b010"></a>

<!-- p021-b010 -->
link = "probit", threshold = "equidistant")
      anova(mm1, mm2)

<a id="p021-b011"></a>

<!-- p021-b011 -->
## End(Not run)

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22                                                                         clmm.control

<a id="p022-b002"></a>

<!-- p022-b002 -->
clmm.control  Set control parameters for cumulative link mixed models

<a id="p022-b003"></a>

<!-- p022-b003 -->
Description
     Set control parameters for cumulative link mixed models

<a id="p022-b004"></a>

<!-- p022-b004 -->
Usage

<a id="p022-b005"></a>

<!-- p022-b005 -->
clmm.control(method = c("nlminb", "ucminf", "model.frame"), ..., trace = 0,
     maxIter = 50, gradTol = 1e-4, maxLineIter = 50, useMatrix = FALSE,
     innerCtrl = c("warnOnly", "noWarn", "giveError"),
     checkRanef = c("warn", "error", "message"))

<a id="p022-b006"></a>

<!-- p022-b006 -->
Arguments         the optimizer used to maximize the marginal likelihood function.
     method       control arguments passed on to the optimizer; see ucminf for details. ucminf
     ...          for details.
     trace
                  numerical, if > 0 information is printed about and during the outer optimization
     maxIter      process, if < 0 information is also printed about the inner optimization process.
     gradTol      Defaults to 0.
     maxLineIter  the maximum number of Newton updates of the inner optimization. 50.
     useMatrix
                  the maximum absolute gradient of the inner optimization.
     innerCtrl
     checkRanef   the maximum number of step halfings allowed if a Newton(-Raphson) step over
                  shoots during the inner optimization.
                  if TRUE, a general implementation of the Laplace approximation using the Matrix
                  package is used, while if FALSE (default), a C implementation of the Laplace
                  approximation valid only for models with a single random effects term is used
                  when possible. TRUE is not valid for models fitted with quadrature methods.

<a id="p022-b007"></a>

<!-- p022-b007 -->
the use of warnings/errors if the inner optimization fails to converge.

<a id="p022-b008"></a>

<!-- p022-b008 -->
the use of message/warning/error if there are more random effects than observa-
                  tions.

<a id="p022-b009"></a>

<!-- p022-b009 -->
Value
     a list of control parameters

<a id="p022-b010"></a>

<!-- p022-b010 -->
Author(s)
     Rune Haubo B Christensen

<a id="p022-b011"></a>

<!-- p022-b011 -->
See Also
     clmm

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
clmm2                                                                       23

<a id="p023-b002"></a>

<!-- p023-b002 -->
clmm2           Cumulative link mixed models

<a id="p023-b003"></a>

<!-- p023-b003 -->
Description

<a id="p023-b004"></a>

<!-- p023-b004 -->
Fits cumulative link mixed models, i.e. cumulative link models with random effects via the Laplace
     approximation or the standard and the adaptive Gauss-Hermite quadrature approximation. The
     functionality in clm2 is also implemented here. Currently only a single random term is allowed in
     the location-part of the model.
     A new implementation is available in clmm that allows for more than one random effect.

<a id="p023-b005"></a>

<!-- p023-b005 -->
Usage

<a id="p023-b006"></a>

<!-- p023-b006 -->
clmm2(location, scale, nominal, random, data, weights, start, subset,
             na.action, contrasts, Hess = FALSE, model = TRUE, sdFixed,
             link = c("logistic", "probit", "cloglog", "loglog",
             "cauchit", "Aranda-Ordaz", "log-gamma"), lambda,
             doFit = TRUE, control, nAGQ = 1,
             threshold = c("flexible", "symmetric", "equidistant"), ...)

<a id="p023-b007"></a>

<!-- p023-b007 -->
Arguments       as in clm2.
     location   as in clm2.
     scale      as in clm2.
     nominal
     random     a factor for the random effects in the location-part of the model.
     data       as in clm2.
     weights    as in clm2.
     start      initial values for the parameters in the format c(alpha, beta, log(zeta),
                lambda, log(stDev)) where stDev is the standard deviation of the random
     subset     effects.
     na.action  as in clm2.
     contrasts  as in clm2.
     Hess       as in clm2.

<a id="p023-b008"></a>

<!-- p023-b008 -->
model      logical for whether the Hessian (the inverse of the observed information matrix)
     sdFixed    should be computed. Use Hess = TRUE if you intend to call summary or vcov on
                the fit and Hess = FALSE in all other instances to save computing time.
     link       as in clm2.
                If sdFixed is specified (a positive scalar), a model is fitted where the standard
                deviation for the random term is fixed at the value of sdFixed. If sdFixed is left
                unspecified, the standard deviation of the random term is estimated from data.
                as in clm2.

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24             clmm2

<a id="p024-b002"></a>

<!-- p024-b002 -->
lambda     as in clm2.
    doFit
               as in clm2 although it can also be one of c("no", "R" "C"), where "R" use the
    control    R-implementation for fitting, "C" (default) use C-implementation for fitting and
    threshold  "no" behaves as FALSE and returns the environment.
    nAGQ
               a call to clmm2.control.
    ...
               as in clm2.

<a id="p024-b003"></a>

<!-- p024-b003 -->
the number of quadrature points to be used in the adaptive Gauss-Hermite quadra-
               ture approximation to the marginal likelihood. Defaults to 1 which leads to the
               Laplace approximation. An odd number of quadrature points is encouraged and
               3, 5 or 7 are usually enough to achive high precision. Negative values give the
               standard, i.e. non-adaptive Gauss-Hermite quadrature.

<a id="p024-b004"></a>

<!-- p024-b004 -->
additional arguments are passed on to clm2.control and possibly further on
               to the optimizer, which can lead to surprising error or warning messages when
               mistyping arguments etc.

<a id="p024-b005"></a>

<!-- p024-b005 -->
Details

<a id="p024-b006"></a>

<!-- p024-b006 -->
There are methods for the standard model-fitting functions, including summary, vcov, profile,
     plot.profile, confint, anova, logLik, predict and an extractAIC method.

<a id="p024-b007"></a>

<!-- p024-b007 -->
A Newton scheme is used to obtain the conditional modes of the random effects for Laplace and
     AGQ approximations, and a non-linear optimization is performed over the fixed parameter set to
     get the maximum likelihood estimates. The Newton scheme uses the observed Hessian rather than
     the expected as is done in e.g. glmer, so results from the Laplace approximation for binomial fits
     should in general be more precise - particularly for other links than the "logistic".

<a id="p024-b008"></a>

<!-- p024-b008 -->
Core parts of the function are implemented in C-code for speed.

<a id="p024-b009"></a>

<!-- p024-b009 -->
The function calls clm2 to up an environment and to get starting values.

<a id="p024-b010"></a>

<!-- p024-b010 -->
Value

<a id="p024-b011"></a>

<!-- p024-b011 -->
If doFit = FALSE the result is an environment representing the model ready to be optimized. If
     doFit = TRUE the result is an object of class "clmm2" with the following components:

<a id="p024-b012"></a>

<!-- p024-b012 -->
stDev      the standard deviation of the random effects.
    Niter
               the total number of iterations in the Newton updates of the conditional modes of
    grFac      the random effects.
    nAGQ
               the grouping factor defining the random effects.
    ranef
               the number of quadrature points used in the adaptive Gauss-Hermite Quadrature
    condVar    approximation to the marginal likelihood.
    beta
    zeta       the conditional modes of the random effects, sometimes referred to as "random
               effect estimates".

<a id="p024-b013"></a>

<!-- p024-b013 -->
the conditional variances of the random effects at their conditional modes.

<a id="p024-b014"></a>

<!-- p024-b014 -->
the parameter estimates of the location part.

<a id="p024-b015"></a>

<!-- p024-b015 -->
the parameter estimates of the scale part on the log scale; the scale parameter
               estimates on the original scale are given by exp(zeta).

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
clmm2                                                                      25

<a id="p025-b002"></a>

<!-- p025-b002 -->
Alpha          vector or matrix of the threshold parameters.
Theta          vector or matrix of the thresholds.
xi             vector of threshold parameters, which, given a threshold function (e.g. "equidistant"),
               and possible nominal effects define the class boundaries, Theta.
lambda         the value of lambda if lambda is supplied or estimated, otherwise missing.
coefficients   the coefficients of the intercepts (theta), the location (beta), the scale (zeta),
               and the link function parameter (lambda).
df.residual    the number of residual degrees of freedoms, calculated using the weights.
fitted.values  vector of fitted values conditional on the values of the random effects. Use
               predict to get the fitted values for a random effect of zero. An observation
convergence    here is taken to be each of the scalar elements of the multinomial table and not
gradient       a multinomial vector.
optRes         TRUE if the optimizer terminates wihtout error and FALSE otherwise.
               vector of gradients for the unit-variance random effects at their conditional modes.
logLik         list with results from the optimizer. The contents of the list depends on the
Hessian        choice of optimizer.
               the log likelihood of the model at optimizer termination.
scale          if the model was fitted with Hess = TRUE, this is the Hessian matrix of the pa-
location       rameters at the optimum.
nominal        model.frame for the scale model.
edf            model.frame for the location model.
start          model.frame for the nominal model.
method         the (effective) number of degrees of freedom used by the model.
y              the starting values.
lev            character, the optimizer.
nobs           the response variable.
threshold      the names of the levels of the response variable.
estimLambda    the (effective) number of observations, calculated as the sum of the weights.
link           character, the threshold function used in the model.
call           1 if lambda is estimated in one of the flexible link functions and 0 otherwise.
contrasts      character, the link function used in the model.
na.action      the matched call.
               contrasts applied to terms in location and scale models.
               the function used to filter missing data.

<a id="p025-b003"></a>

<!-- p025-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p025-b004"></a>

<!-- p025-b004 -->
References
     Agresti, A. (2002) Categorical Data Analysis. Second edition. Wiley.

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26                                                                            clmm2.control

<a id="p026-b002"></a>

<!-- p026-b002 -->
Examples

<a id="p026-b003"></a>

<!-- p026-b003 -->
options(contrasts = c("contr.treatment", "contr.poly"))

<a id="p026-b004"></a>

<!-- p026-b004 -->
## More manageable data set:
      dat <- subset(soup, as.numeric(as.character(RESP)) <= 24)
      dat$RESP <- dat$RESP[drop=TRUE]

<a id="p026-b005"></a>

<!-- p026-b005 -->
m1 <- clmm2(SURENESS ~ PROD, random = RESP, data = dat, link="probit",
                      Hess = TRUE, method="ucminf", threshold = "symmetric")

<a id="p026-b006"></a>

<!-- p026-b006 -->
m1
      summary(m1)
      logLik(m1)
      vcov(m1)
      extractAIC(m1)
      anova(m1, update(m1, location = SURENESS ~ 1, Hess = FALSE))
      anova(m1, update(m1, random = NULL))

<a id="p026-b007"></a>

<!-- p026-b007 -->
## Use adaptive Gauss-Hermite quadrature rather than the Laplace
      ## approximation:
      update(m1, Hess = FALSE, nAGQ = 3)

<a id="p026-b008"></a>

<!-- p026-b008 -->
## Use standard Gauss-Hermite quadrature:
      update(m1, Hess = FALSE, nAGQ = -7)

<a id="p026-b009"></a>

<!-- p026-b009 -->
##################################################################
      ## Binomial example with the cbpp data from the lme4-package:
      if(require(lme4)) {

<a id="p026-b010"></a>

<!-- p026-b010 -->
cbpp2 <- rbind(cbpp[,-(2:3)], cbpp[,-(2:3)])
            cbpp2 <- within(cbpp2, {

<a id="p026-b011"></a>

<!-- p026-b011 -->
incidence <- as.factor(rep(0:1, each=nrow(cbpp)))
                  freq <- with(cbpp, c(incidence, size - incidence))
            })

<a id="p026-b012"></a>

<!-- p026-b012 -->
## Fit with Laplace approximation:
            fm1 <- clmm2(incidence ~ period, random = herd, weights = freq,

<a id="p026-b013"></a>

<!-- p026-b013 -->
data = cbpp2, Hess = 1)
            summary(fm1)

<a id="p026-b014"></a>

<!-- p026-b014 -->
## Fit with the adaptive Gauss-Hermite quadrature approximation:
            fm2 <- clmm2(incidence ~ period, random = herd, weights = freq,

<a id="p026-b015"></a>

<!-- p026-b015 -->
data = cbpp2, Hess = 1, nAGQ = 7)
            summary(fm2)
      }

<a id="p026-b016"></a>

<!-- p026-b016 -->
clmm2.control  Set control parameters for cumulative link mixed models

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
clmm2.control                                                               27

<a id="p027-b002"></a>

<!-- p027-b002 -->
Description
     Set control parameters for cumulative link mixed models

<a id="p027-b003"></a>

<!-- p027-b003 -->
Usage

<a id="p027-b004"></a>

<!-- p027-b004 -->
clmm2.control(method = c("ucminf", "nlminb", "model.frame"), ...,
                         trace = 0, maxIter = 50, gradTol = 1e-4,
                         maxLineIter = 50,
                         innerCtrl = c("warnOnly", "noWarn", "giveError"))

<a id="p027-b005"></a>

<!-- p027-b005 -->
Arguments         the optimizer used to maximize the marginal likelihood function.
     method       control arguments passed on to the chosen optimizer; see ucminf, optim, and
     ...          nlminb for details.

<a id="p027-b006"></a>

<!-- p027-b006 -->
trace        numerical, if > 0 information is printed about and during the outer optimization
                  process, if < 0 information is also printed about the inner optimization process.
     maxIter      Defaults to 0.
     gradTol      the maximum number of Newton updates of the inner optimization. 50.
     maxLineIter
                  the maximum absolute gradient of the inner optimization.
     innerCtrl
                  the maximum number of step halfings allowed if a Newton(-Raphson) step over
                  shoots during the inner optimization.

<a id="p027-b007"></a>

<!-- p027-b007 -->
the use of warnings/errors if the inner optimization fails to converge.

<a id="p027-b008"></a>

<!-- p027-b008 -->
Details

<a id="p027-b009"></a>

<!-- p027-b009 -->
When the default optimizer, ucminf is used, the default values of that optimizers control options
     are changed to grtol = 1e-5 and grad = "central".

<a id="p027-b010"></a>

<!-- p027-b010 -->
Value
     a list of control parameters.

<a id="p027-b011"></a>

<!-- p027-b011 -->
Author(s)
     Rune Haubo B Christensen

<a id="p027-b012"></a>

<!-- p027-b012 -->
See Also
     clmm2

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28            condVar

<a id="p028-b002"></a>

<!-- p028-b002 -->
condVar   Extract conditional modes and conditional variances from clmm ob-
              jects

<a id="p028-b003"></a>

<!-- p028-b003 -->
Description

<a id="p028-b004"></a>

<!-- p028-b004 -->
The ranef function extracts the conditional modes of the random effects from a clmm object. That
     is, the modes of the distributions for the random effects given the observed data and estimated model
     parameters. In a Bayesian language they are posterior modes.
     The conditional variances are computed from the second order derivatives of the conditional distri-
     bution of the random effects. Note that these variances are computed at a fixed value of the model
     parameters and thus do not take the uncertainty of the latter into account.

<a id="p028-b005"></a>

<!-- p028-b005 -->
Usage
     condVar(object, ...)

<a id="p028-b006"></a>

<!-- p028-b006 -->
## S3 method for class 'clmm'
     ranef(object, condVar=FALSE, ...)

<a id="p028-b007"></a>

<!-- p028-b007 -->
## S3 method for class 'clmm'
     condVar(object, ...)

<a id="p028-b008"></a>

<!-- p028-b008 -->
Arguments     a clmm object.
     object
     condVar  an optional logical argument indicating of conditional variances should be added
              as attributes to the conditional modes.
     ...      currently not used by the clmm methods.

<a id="p028-b009"></a>

<!-- p028-b009 -->
Details

<a id="p028-b010"></a>

<!-- p028-b010 -->
The ranef method returns a list of data.frames; one for each distinct grouping factor. Each
     data.frame has as many rows as there are levels for that grouping factor and as many columns as
     there are random effects for each level. For example a model can contain a random intercept (one
     column) or a random intercept and a random slope (two columns) for the same grouping factor.

<a id="p028-b011"></a>

<!-- p028-b011 -->
If conditional variances are requested, they are returned in the same structure as the conditional
     modes (random effect estimates/predictions).

<a id="p028-b012"></a>

<!-- p028-b012 -->
Value

<a id="p028-b013"></a>

<!-- p028-b013 -->
The ranef method returns a list of data.frames with the random effects predictions/estimates
     computed as conditional modes. If condVar = TRUE a data.frame with the conditional variances is
     stored as an attribute on each data.frame with conditional modes.

<a id="page-029"></a>

## PDF page 29

<a id="p029-b001"></a>

<!-- p029-b001 -->
confint                                                                        29

<a id="p029-b002"></a>

<!-- p029-b002 -->
The condVar method returns a list of data.frames with the conditional variances. It is a conve-
nience function that simply computes the conditional modes and variances, then extracts and returns
only the latter.

<a id="p029-b003"></a>

<!-- p029-b003 -->
Author(s)
     Rune Haubo B Christensen

<a id="p029-b004"></a>

<!-- p029-b004 -->
Examples

<a id="p029-b005"></a>

<!-- p029-b005 -->
fm1 <- clmm(rating ~ contact + temp + (1|judge), data=wine)

<a id="p029-b006"></a>

<!-- p029-b006 -->
## Extract random effect estimates/conditional modes:
      re <- ranef(fm1, condVar=TRUE)

<a id="p029-b007"></a>

<!-- p029-b007 -->
## Get conditional variances:
      attr(re$judge, "condVar")
      ## Alternatively:
      condVar(fm1)

<a id="p029-b008"></a>

<!-- p029-b008 -->
confint  Confidence intervals and profile likelihoods for parameters in cumu-
         lative link models

<a id="p029-b009"></a>

<!-- p029-b009 -->
Description

<a id="p029-b010"></a>

<!-- p029-b010 -->
Computes confidence intervals from the profiled likelihood for one or more parameters in a cumu-
     lative link model, or plots the profile likelihood.

<a id="p029-b011"></a>

<!-- p029-b011 -->
Usage

<a id="p029-b012"></a>

<!-- p029-b012 -->
## S3 method for class 'clm'
     confint(object, parm, level = 0.95,

<a id="p029-b013"></a>

<!-- p029-b013 -->
type = c("profile", "Wald"), trace = FALSE, ...)

<a id="p029-b014"></a>

<!-- p029-b014 -->
## S3 method for class 'profile.clm'
     confint(object, parm = seq_len(nprofiles),

<a id="p029-b015"></a>

<!-- p029-b015 -->
level = 0.95, ...)

<a id="p029-b016"></a>

<!-- p029-b016 -->
## S3 method for class 'clm'
     profile(fitted, which.beta = seq_len(nbeta),

<a id="p029-b017"></a>

<!-- p029-b017 -->
which.zeta = seq_len(nzeta), alpha = 0.001,
                 max.steps = 50, nsteps = 8, trace = FALSE, step.warn = 5,
                 control = list(), ...)

<a id="p029-b018"></a>

<!-- p029-b018 -->
## S3 method for class 'profile.clm'
     plot(x, which.par = seq_len(nprofiles),

<a id="page-030"></a>

## PDF page 30

<a id="p030-b001"></a>

<!-- p030-b001 -->
30                                                                                         confint

<a id="p030-b002"></a>

<!-- p030-b002 -->
level = c(0.95, 0.99), Log = FALSE, relative = TRUE, root =
              FALSE, fig = TRUE, approx = root, n = 1e3,
              ask = prod(par("mfcol")) < length(which.par) && dev.interactive(),
              ..., ylim = NULL)

<a id="p030-b003"></a>

<!-- p030-b003 -->
Arguments

<a id="p030-b004"></a>

<!-- p030-b004 -->
object, fitted, x
                           a fitted clm object or a profile.clm object.

<a id="p030-b005"></a>

<!-- p030-b005 -->
parm, which.par, which.beta, which.zeta

<a id="p030-b006"></a>

<!-- p030-b006 -->
a numeric or character vector indicating which regression coefficients should
               be profiled. By default all coefficients are profiled. Ignored for confint.clm

<a id="p030-b007"></a>

<!-- p030-b007 -->
where all parameters are considered.

<a id="p030-b008"></a>

<!-- p030-b008 -->
level      the confidence level. For the plot method a vector of levels for which horizontal
               lines should be drawn.

<a id="p030-b009"></a>

<!-- p030-b009 -->
type       the type of confidence interval.

<a id="p030-b010"></a>

<!-- p030-b010 -->
trace      if trace is TRUE or positive, information about progress is printed.

<a id="p030-b011"></a>

<!-- p030-b011 -->
Log        should the profile likelihood be plotted on the log-scale?

<a id="p030-b012"></a>

<!-- p030-b012 -->
relative   should the relative or the absolute likelihood be plotted?

<a id="p030-b013"></a>

<!-- p030-b013 -->
root       should the (approximately linear) likelihood root statistic be plotted?

<a id="p030-b014"></a>

<!-- p030-b014 -->
approx     should the Gaussian or quadratic approximation to the (log) likelihood be in-
               cluded?

<a id="p030-b015"></a>

<!-- p030-b015 -->
fig        should the profile likelihood be plotted?

<a id="p030-b016"></a>

<!-- p030-b016 -->
ask        logical; if TRUE, the user is asked before each plot, see par(ask=.).

<a id="p030-b017"></a>

<!-- p030-b017 -->
n          the no. points used in the spline interpolation of the profile likelihood.

<a id="p030-b018"></a>

<!-- p030-b018 -->
ylim       overrules default y-limits on the plot of the profile likelihood.

<a id="p030-b019"></a>

<!-- p030-b019 -->
alpha      the likelihood is profiled in the 100*(1-alpha)% confidence region as determined
               by the profile likelihood.

<a id="p030-b020"></a>

<!-- p030-b020 -->
control    a list of control parameters for clm. Possibly use clm.control to set these.

<a id="p030-b021"></a>

<!-- p030-b021 -->
max.steps  the maximum number of profiling steps in each direction for each parameter.

<a id="p030-b022"></a>

<!-- p030-b022 -->
nsteps     the (approximate) number of steps to take in each direction of the profile for
               each parameter. The step length is determined accordingly assuming a quadratic
               approximation to the log-likelihood function. The actual number of steps will
               often be close to nsteps, but will deviate when the log-likelihood functions is
               irregular.

<a id="p030-b023"></a>

<!-- p030-b023 -->
step.warn  a warning is issued if the number of steps in each direction (up or down) for
               a parameter is less than step.warn. If few steps are taken, the profile will be

<a id="p030-b024"></a>

<!-- p030-b024 -->
unreliable and derived confidence intervals will be inaccurate.

<a id="p030-b025"></a>

<!-- p030-b025 -->
...        additional arguments to be parsed on to methods.

<a id="p030-b026"></a>

<!-- p030-b026 -->
Details

<a id="p030-b027"></a>

<!-- p030-b027 -->
These confint methods call the appropriate profile method, then finds the confidence intervals by
     interpolation of the profile traces. If the profile object is already available, this should be used as
     the main argument rather than the fitted model object itself.

<a id="page-031"></a>

## PDF page 31

<a id="p031-b001"></a>

<!-- p031-b001 -->
confint                                                                    31

<a id="p031-b002"></a>

<!-- p031-b002 -->
Value

<a id="p031-b003"></a>

<!-- p031-b003 -->
confint: A matrix with columns giving lower and upper confidence limits for each parameter.
     These will be labelled as (1-level)/2 and 1 - (1-level)/2 in % (by default 2.5% and 97.5%).
     plot.profile.clm invisibly returns the profile object, i.e., a list of data.frames with an lroot
     component for the likelihood root statistic and a matrix par.vals with values of the parameters.

<a id="p031-b004"></a>

<!-- p031-b004 -->
Author(s)
     Rune Haubo B Christensen

<a id="p031-b005"></a>

<!-- p031-b005 -->
See Also
     profile and confint

<a id="p031-b006"></a>

<!-- p031-b006 -->
Examples

<a id="p031-b007"></a>

<!-- p031-b007 -->
## Accurate profile likelihood confidence intervals compared to the
      ## conventional Wald intervals:
      fm1 <- clm(rating ~ temp * contact, data = wine)
      confint(fm1) ## type = "profile"
      confint(fm1, type = "Wald")
      pr1 <- profile(fm1)
      confint(pr1)

<a id="p031-b008"></a>

<!-- p031-b008 -->
## plotting the profiles:
      par(mfrow = c(2, 2))
      plot(pr1, root = TRUE) ## check for linearity
      par(mfrow = c(2, 2))
      plot(pr1)
      par(mfrow = c(2, 2))
      plot(pr1, approx = TRUE)
      par(mfrow = c(2, 2))
      plot(pr1, Log = TRUE)
      par(mfrow = c(2, 2))
      plot(pr1, Log = TRUE, relative = FALSE)
      ## Not likely to be useful but allowed for completeness:
      par(mfrow = c(2, 2))
      plot(pr1, Log = FALSE, relative = FALSE)

<a id="p031-b009"></a>

<!-- p031-b009 -->
## Example from polr in package MASS:
      ## Fit model from polr example:
      if(require(MASS)) {

<a id="p031-b010"></a>

<!-- p031-b010 -->
fm1 <- clm(Sat ~ Infl + Type + Cont, weights = Freq,
                            data = housing)

<a id="p031-b011"></a>

<!-- p031-b011 -->
pr1 <- profile(fm1)
            confint(pr1)
            par(mfrow=c(2,2))
            plot(pr1)
      }

<a id="page-032"></a>

## PDF page 32

<a id="p032-b001"></a>

<!-- p032-b001 -->
32                                                            convergence

<a id="p032-b002"></a>

<!-- p032-b002 -->
convergence  Check convergence of cumulative link models

<a id="p032-b003"></a>

<!-- p032-b003 -->
Description

<a id="p032-b004"></a>

<!-- p032-b004 -->
Check the accuracy of the parameter estimates of cumulative link models. The number of correct
     decimals and number of significant digits is given for the maximum likelihood estimates of the
     parameters in a cumulative link model fitted with clm.

<a id="p032-b005"></a>

<!-- p032-b005 -->
Usage
     convergence(object, ...)

<a id="p032-b006"></a>

<!-- p032-b006 -->
## S3 method for class 'clm'
     convergence(object, digits = max(3, getOption("digits") - 3),

<a id="p032-b007"></a>

<!-- p032-b007 -->
tol = sqrt(.Machine$double.eps), ...)

<a id="p032-b008"></a>

<!-- p032-b008 -->
Arguments        for the clm method an object of class "clm", i.e., the result of a call to clm.
     object
     digits      the number of digits in the printed table.
     tol
                 numerical tolerence to judge if the Hessian is positive definite from its smallest
     ...         eigenvalue.
                 arguments to a from methods. Not used by the clm method.

<a id="p032-b009"></a>

<!-- p032-b009 -->
Details

<a id="p032-b010"></a>

<!-- p032-b010 -->
The number of correct decimals is defined as...

<a id="p032-b011"></a>

<!-- p032-b011 -->
The number of significant digits is defined as ...

<a id="p032-b012"></a>

<!-- p032-b012 -->
The number of correct decimals and the number of significant digits are determined from the nu-
     merical errors in the parameter estimates. The numerical errors are determined from the Method
     Independent Error Theorem (Elden et al, 2004) and is based on the Newton step evaluated at con-
     vergence.

<a id="p032-b013"></a>

<!-- p032-b013 -->
Value

<a id="p032-b014"></a>

<!-- p032-b014 -->
Convergence information. In particular a table where the Error column gives the numerical error in
     the parameter estimates. These numbers express how far the parameter estimates in the fitted model
     are from the true maximum likelihood estimates for this model. The Cor.Dec gives the number of
     correct decimals with which the the parameters are determined and the Sig.Dig gives the number
     of significant digits with which the parameters are determined.

<a id="p032-b015"></a>

<!-- p032-b015 -->
The number denoted logLik.error is the error in the value of log-likelihood in the fitted model
     at the parameter values of that fit. An accurate determination of the log-likelihood is essential for
     accurate likelihood ratio tests in model comparison.

<a id="page-033"></a>

## PDF page 33

<a id="p033-b001"></a>

<!-- p033-b001 -->
drop.coef                                                                                      33

<a id="p033-b002"></a>

<!-- p033-b002 -->
Author(s)
     Rune Haubo B Christensen

<a id="p033-b003"></a>

<!-- p033-b003 -->
References

<a id="p033-b004"></a>

<!-- p033-b004 -->
Elden, L., Wittmeyer-Koch, L. and Nielsen, H. B. (2004) Introduction to Numerical Computation
     — analysis and Matlab illustrations. Studentliteratur.

<a id="p033-b005"></a>

<!-- p033-b005 -->
Examples

<a id="p033-b006"></a>

<!-- p033-b006 -->
## Simple model:
      fm1 <- clm(rating ~ contact + temp, data=wine)
      summary(fm1)
      convergence(fm1)

<a id="p033-b007"></a>

<!-- p033-b007 -->
drop.coef    Ensure Full Rank Design Matrix

<a id="p033-b008"></a>

<!-- p033-b008 -->
Description
     Coefficients (columns) are dropped from a design matrix to ensure that it has full rank.

<a id="p033-b009"></a>

<!-- p033-b009 -->
Usage
     drop.coef(X, silent = FALSE)

<a id="p033-b010"></a>

<!-- p033-b010 -->
Arguments    a design matrix, e.g., the result of model.matrix possibly of less than full
     X       column rank, i.e., with redundant parameters. Works for ncol(X) >= 0 and
             nrow(X) >= 0.
     silent
             should a message not be issued if X is column rank deficient?

<a id="p033-b011"></a>

<!-- p033-b011 -->
Details

<a id="p033-b012"></a>

<!-- p033-b012 -->
Redundant columns of the design matrix are identified with the LINPACK implementation of the
     qr decomposition and removed. The returned design matrix will have qr(X)$rank columns.

<a id="p033-b013"></a>

<!-- p033-b013 -->
Value
     The design matrix X without redundant columns.

<a id="p033-b014"></a>

<!-- p033-b014 -->
Author(s)
     Rune Haubo B Christensen

<a id="page-034"></a>

## PDF page 34

<a id="p034-b001"></a>

<!-- p034-b001 -->
34                                                                                               gfun

<a id="p034-b002"></a>

<!-- p034-b002 -->
See Also

<a id="p034-b003"></a>

<!-- p034-b003 -->
qr and lm

<a id="p034-b004"></a>

<!-- p034-b004 -->
Examples

<a id="p034-b005"></a>

<!-- p034-b005 -->
X <- model.matrix( ~ PRODID * DAY, data = soup)
      ncol(X)
      newX <- drop.coef(X)
      ncol(newX)

<a id="p034-b006"></a>

<!-- p034-b006 -->
## Essentially this is being computed:
      qr.X <- qr(X, tol = 1e-7, LAPACK = FALSE)
      newX <- X[, qr.X$pivot[1:qr.X$rank], drop = FALSE]
      ## is newX of full column rank?
      ncol(newX) == qr(newX)$rank
      ## the number of columns being dropped:
      ncol(X) - ncol(newX)

<a id="p034-b007"></a>

<!-- p034-b007 -->
gfun       Gradients of common densities

<a id="p034-b008"></a>

<!-- p034-b008 -->
Description
     Gradients of common density functions in their standard forms, i.e., with zero location (mean) and
     unit scale. These are implemented in C for speed and care is taken that the correct results are
     provided for the argument being NA, NaN, Inf, -Inf or just extremely small or large.

<a id="p034-b009"></a>

<!-- p034-b009 -->
Usage
     gnorm(x)

<a id="p034-b010"></a>

<!-- p034-b010 -->
glogis(x)

<a id="p034-b011"></a>

<!-- p034-b011 -->
gcauchy(x)

<a id="p034-b012"></a>

<!-- p034-b012 -->
Arguments  numeric vector of quantiles.
     x

<a id="p034-b013"></a>

<!-- p034-b013 -->
Details
     The gradients are given by:
         • gnorm: If f (x) is the normal density with mean 0 and spread 1, then the gradient is
                                                          f ′(x) = −xf (x)

<a id="page-035"></a>

## PDF page 35

<a id="p035-b001"></a>

<!-- p035-b001 -->
gumbel                                                                                            35

<a id="p035-b002"></a>

<!-- p035-b002 -->
• glogis: If f (x) is the logistic density with mean 0 and scale 1, then the gradient is
                         f ′(x) = 2 exp(−x)2(1 + exp(−x))−3 − exp(−x)(1 + exp(−x))−2

<a id="p035-b003"></a>

<!-- p035-b003 -->
• pcauchy: If f (x) = [π(1 + x2)2]−1 is the cauchy density with mean 0 and scale 1, then the
      gradient is
                                             f ′(x) = −2x[π(1 + x2)2]−1

<a id="p035-b004"></a>

<!-- p035-b004 -->
These gradients are used in the Newton-Raphson algorithms in fitting cumulative link models with
clm and cumulative link mixed models with clmm.

<a id="p035-b005"></a>

<!-- p035-b005 -->
Value
     a numeric vector of gradients.

<a id="p035-b006"></a>

<!-- p035-b006 -->
Author(s)
     Rune Haubo B Christensen

<a id="p035-b007"></a>

<!-- p035-b007 -->
See Also

<a id="p035-b008"></a>

<!-- p035-b008 -->
Gradients of densities are also implemented for the extreme value distribtion (gumbel) and the the
     log-gamma distribution (log-gamma).

<a id="p035-b009"></a>

<!-- p035-b009 -->
Examples

<a id="p035-b010"></a>

<!-- p035-b010 -->
x <- -5:5
      gnorm(x)
      glogis(x)
      gcauchy(x)

<a id="p035-b011"></a>

<!-- p035-b011 -->
gumbel            The Gumbel Distribution

<a id="p035-b012"></a>

<!-- p035-b012 -->
Description

<a id="p035-b013"></a>

<!-- p035-b013 -->
Density, distribution function, quantile function, random generation, and gradient of density of the
     extreme value (maximum and minimum) distributions. The Gumbel distribution is also known as
     the extreme value maximum distribution, the double-exponential distribution and the log-Weibull
     distribution.

<a id="page-036"></a>

## PDF page 36

<a id="p036-b001"></a>

<!-- p036-b001 -->
36                                                                       gumbel

<a id="p036-b002"></a>

<!-- p036-b002 -->
Usage
     dgumbel(x, location = 0, scale = 1, log = FALSE, max = TRUE)
     pgumbel(q, location = 0, scale = 1, lower.tail = TRUE, max = TRUE)
     qgumbel(p, location = 0, scale = 1, lower.tail = TRUE, max = TRUE)
     rgumbel(n, location = 0, scale = 1, max = TRUE)
     ggumbel(x, max = TRUE)

<a id="p036-b003"></a>

<!-- p036-b003 -->
Arguments        numeric vector of quantiles.
                 vector of probabilities.
     x, q        number of observations.
     p           numeric scalar.
     n           numeric scalar.
     location    logical; if TRUE (default), probabilities are P [X ≤ x] otherwise, P [X > x].
     scale       logical; if TRUE, probabilities p are given as log(p).
     lower.tail  distribution for extreme maxima (default) or minima? The default corresponds
     log         to the standard right-skew Gumbel distribution.
     max

<a id="p036-b004"></a>

<!-- p036-b004 -->
Details

<a id="p036-b005"></a>

<!-- p036-b005 -->
dgumbel, pgumbel and ggumbel are implemented in C for speed and care is taken that ’correct’
     results are provided for values of NA, NaN, Inf, -Inf or just extremely small or large.

<a id="p036-b006"></a>

<!-- p036-b006 -->
The distribution functions, densities and gradients are used in the Newton-Raphson algorithms in
     fitting cumulative link models with clm and cumulative link mixed models with clmm.

<a id="p036-b007"></a>

<!-- p036-b007 -->
Value

<a id="p036-b008"></a>

<!-- p036-b008 -->
pgumbel gives the distribution function, dgumbel gives the density, ggumbel gives the gradient of
     the density, qgumbel is the quantile function, and rgumbel generates random deviates.

<a id="p036-b009"></a>

<!-- p036-b009 -->
Author(s)
     Rune Haubo B Christensen

<a id="p036-b010"></a>

<!-- p036-b010 -->
References
     https://en.wikipedia.org/wiki/Gumbel_distribution

<a id="p036-b011"></a>

<!-- p036-b011 -->
See Also

<a id="p036-b012"></a>

<!-- p036-b012 -->
Gradients of densities are also implemented for the normal, logistic, cauchy, cf. gfun and the log-
     gamma distribution, cf. lgamma.

<a id="page-037"></a>

## PDF page 37

<a id="p037-b001"></a>

<!-- p037-b001 -->
income                                                                              37

<a id="p037-b002"></a>

<!-- p037-b002 -->
Examples

<a id="p037-b003"></a>

<!-- p037-b003 -->
## Illustrating the symmetry of the distribution functions:
      pgumbel(5) == 1 - pgumbel(-5, max=FALSE) ## TRUE
      dgumbel(5) == dgumbel(-5, max=FALSE) ## TRUE
      ggumbel(5) == -ggumbel(-5, max=FALSE) ## TRUE

<a id="p037-b004"></a>

<!-- p037-b004 -->
## More examples:
      x <- -5:5

<a id="p037-b005"></a>

<!-- p037-b005 -->
(pp <- pgumbel(x))
      qgumbel(pp)
      dgumbel(x)
      ggumbel(x)

<a id="p037-b006"></a>

<!-- p037-b006 -->
(ppp <- pgumbel(x, max=FALSE))
      ## Observe that probabilities close to 0 are more accurately determined than
      ## probabilities close to 1:
      qgumbel(ppp, max=FALSE)
      dgumbel(x, max=FALSE)
      ggumbel(x, max=FALSE)

<a id="p037-b007"></a>

<!-- p037-b007 -->
## random deviates:
      set.seed(1)
      (r1 <- rgumbel(10))
      set.seed(1)
      r2 <- -rgumbel(10, max = FALSE)
      all(r1 == r2) ## TRUE

<a id="p037-b008"></a>

<!-- p037-b008 -->
income  Income distribution (percentages) in the Northeast US

<a id="p037-b009"></a>

<!-- p037-b009 -->
Description
     Income distribution (percentages) in the Northeast US in 1960 and 1970 adopted from McCullagh
     (1980).

<a id="p037-b010"></a>

<!-- p037-b010 -->
Usage
     income

<a id="p037-b011"></a>

<!-- p037-b011 -->
Format
     year year.
     pct percentage of population in income class per year.
     income income groups. The unit is thousands of constant (1973) US dollars.

<a id="page-038"></a>

## PDF page 38

<a id="p038-b001"></a>

<!-- p038-b001 -->
38                                                                           lgamma

<a id="p038-b002"></a>

<!-- p038-b002 -->
Source
     Data are adopted from McCullagh (1980).

<a id="p038-b003"></a>

<!-- p038-b003 -->
References

<a id="p038-b004"></a>

<!-- p038-b004 -->
McCullagh, P. (1980) Regression Models for Ordinal Data. Journal of the Royal Statistical Society.
     Series B (Methodological), Vol. 42, No. 2., pp. 109-142.

<a id="p038-b005"></a>

<!-- p038-b005 -->
Examples

<a id="p038-b006"></a>

<!-- p038-b006 -->
print(income)

<a id="p038-b007"></a>

<!-- p038-b007 -->
## Convenient table:
      (tab <- xtabs(pct ~ year + income, income))

<a id="p038-b008"></a>

<!-- p038-b008 -->
## small rounding error in 1970:
      rowSums(tab)

<a id="p038-b009"></a>

<!-- p038-b009 -->
## compare link functions via the log-likelihood:
      links <- c("logit", "probit", "cloglog", "loglog", "cauchit")
      sapply(links, function(link) {

<a id="p038-b010"></a>

<!-- p038-b010 -->
clm(income ~ year, data=income, weights=pct, link=link)$logLik })
      ## a heavy tailed (cauchy) or left skew (cloglog) latent distribution
      ## is fitting best.

<a id="p038-b011"></a>

<!-- p038-b011 -->
## The data are defined as:
      income.levels <- c(0, 3, 5, 7, 10, 12, 15)
      income <- paste(income.levels, c(rep("-", 6), "+"),

<a id="p038-b012"></a>

<!-- p038-b012 -->
c(income.levels[-1], ""), sep = "")
      income <-

<a id="p038-b013"></a>

<!-- p038-b013 -->
data.frame(year=factor(rep(c("1960", "1970"), each = 7)),
                         pct = c(6.5, 8.2, 11.3, 23.5, 15.6, 12.7, 22.2,
                            4.3, 6, 7.7, 13.2, 10.5, 16.3, 42.1),
                         income=factor(rep(income, 2), ordered=TRUE,
                            levels=income))

<a id="p038-b014"></a>

<!-- p038-b014 -->
lgamma  The log-gamma distribution

<a id="p038-b015"></a>

<!-- p038-b015 -->
Description

<a id="p038-b016"></a>

<!-- p038-b016 -->
Density, distribution function and gradient of density for the log-gamma distribution. These are
     implemented in C for speed and care is taken that the correct results are provided for values of NA,
     NaN, Inf, -Inf or just extremely small or large values.

<a id="p038-b017"></a>

<!-- p038-b017 -->
The log-gamma is a flexible location-scale distribution on the real line with an extra parameter, λ.
     For λ = 0 the distribution equals the normal or Gaussian distribution, and for λ equal to 1 and -1,
     the Gumbel minimum and maximum distributions are obtained.

<a id="page-039"></a>

## PDF page 39

<a id="p039-b001"></a>

<!-- p039-b001 -->
lgamma                                                                                          39

<a id="p039-b002"></a>

<!-- p039-b002 -->
Usage
     plgamma(q, lambda, lower.tail = TRUE)
     dlgamma(x, lambda, log = FALSE)
     glgamma(x, lambda)

<a id="p039-b003"></a>

<!-- p039-b003 -->
Arguments        numeric vector of quantiles.
                 numerical scalar
     x, q        logical; if TRUE (default), probabilities are P [X ≤ x] otherwise, P [X > x].
     lambda      logical; if TRUE, probabilities p are given as log(p).
     lower.tail
     log

<a id="p039-b004"></a>

<!-- p039-b004 -->
Details

<a id="p039-b005"></a>

<!-- p039-b005 -->
If λ < 0 the distribution is right skew, if λ = 0 the distribution is symmetric (and equals the normal
     distribution), and if λ > 0 the distribution is left skew.

<a id="p039-b006"></a>

<!-- p039-b006 -->
These distribution functions, densities and gradients are used in the Newton-Raphson algorithms in
     fitting cumulative link models with clm2 and cumulative link mixed models with clmm2 using the
     log-gamma link.

<a id="p039-b007"></a>

<!-- p039-b007 -->
Value

<a id="p039-b008"></a>

<!-- p039-b008 -->
plgamma gives the distribution function, dlgamma gives the density and glgamma gives the gradient
     of the density.

<a id="p039-b009"></a>

<!-- p039-b009 -->
Author(s)
     Rune Haubo B Christensen

<a id="p039-b010"></a>

<!-- p039-b010 -->
References

<a id="p039-b011"></a>

<!-- p039-b011 -->
Genter, F. C. and Farewell, V. T. (1985) Goodness-of-link testing in ordinal regression models. The
     Canadian Journal of Statistics, 13(1), 37-44.

<a id="p039-b012"></a>

<!-- p039-b012 -->
See Also

<a id="p039-b013"></a>

<!-- p039-b013 -->
Gradients of densities are also implemented for the normal, logistic, cauchy, cf. gfun and the
     Gumbel distribution, cf. gumbel.

<a id="p039-b014"></a>

<!-- p039-b014 -->
Examples

<a id="p039-b015"></a>

<!-- p039-b015 -->
## Illustrating the link to other distribution functions:
      x <- -5:5
      plgamma(x, lambda = 0) == pnorm(x)
      all.equal(plgamma(x, lambda = -1), pgumbel(x)) ## TRUE, but:
      plgamma(x, lambda = -1) == pgumbel(x)

<a id="page-040"></a>

## PDF page 40

<a id="p040-b001"></a>

<!-- p040-b001 -->
40                                                                             nominal_test

<a id="p040-b002"></a>

<!-- p040-b002 -->
plgamma(x, lambda = 1) == pgumbel(x, max = FALSE)

<a id="p040-b003"></a>

<!-- p040-b003 -->
dlgamma(x, lambda = 0) == dnorm(x)
    dlgamma(x, lambda = -1) == dgumbel(x)
    dlgamma(x, lambda = 1) == dgumbel(x, max = FALSE)

<a id="p040-b004"></a>

<!-- p040-b004 -->
glgamma(x, lambda = 0) == gnorm(x)                                   but:
    all.equal(glgamma(x, lambda = -1), ggumbel(x)) ## TRUE, but:
    glgamma(x, lambda = -1) == ggumbel(x)
    all.equal(glgamma(x, lambda = 1), ggumbel(x, max = FALSE)) ## TRUE,
    glgamma(x, lambda = 1) == ggumbel(x, max = FALSE)
    ## There is a loss of accuracy, but the difference is very small:
    glgamma(x, lambda = 1) - ggumbel(x, max = FALSE)

<a id="p040-b005"></a>

<!-- p040-b005 -->
## More examples:
    x <- -5:5
    plgamma(x, lambda = .5)
    dlgamma(x, lambda = .5)
    glgamma(x, lambda = .5)

<a id="p040-b006"></a>

<!-- p040-b006 -->
nominal_test             Likelihood ratio tests of model terms in scale and nominal formulae

<a id="p040-b007"></a>

<!-- p040-b007 -->
Description

<a id="p040-b008"></a>

<!-- p040-b008 -->
Add all model terms to scale and nominal formulae and perform likelihood ratio tests. These tests
     can be viewed as goodness-of-fit tests. With the logit link, nominal_test provides likelihood ratio
     tests of the proportional odds assumption. The scale_test tests can be given a similar interpreta-
     tion.

<a id="p040-b009"></a>

<!-- p040-b009 -->
Usage
     nominal_test(object, ...)

<a id="p040-b010"></a>

<!-- p040-b010 -->
## S3 method for class 'clm'
     nominal_test(object, scope, trace=FALSE, ...)

<a id="p040-b011"></a>

<!-- p040-b011 -->
scale_test(object, ...)

<a id="p040-b012"></a>

<!-- p040-b012 -->
## S3 method for class 'clm'
     scale_test(object, scope, trace=FALSE, ...)

<a id="p040-b013"></a>

<!-- p040-b013 -->
Arguments         for the clm method an object of class "clm", i.e., the result of a call to clm.
     object

<a id="page-041"></a>

## PDF page 41

<a id="p041-b001"></a>

<!-- p041-b001 -->
nominal_test                                                                                               41
     scope
              a formula or character vector specifying the terms to add to scale or nominal. In
     trace    nominal_test terms in scope already in nominal are ignored. In scale_test
     ...      terms in scope already in scale are ignored.
              In nominal_test the default is to add all terms from formula (location part)
              and scale that are not also in nominal.
              In scale_test the default is to add all terms from formula (location part) that
              are not also in scale.

<a id="p041-b002"></a>

<!-- p041-b002 -->
if TRUE additional information may be given on the fits as they are tried.

<a id="p041-b003"></a>

<!-- p041-b003 -->
arguments passed to or from other methods.

<a id="p041-b004"></a>

<!-- p041-b004 -->
Details

<a id="p041-b005"></a>

<!-- p041-b005 -->
The definition of AIC is only up to an additive constant because the likelihood function is only
     defined up to an additive constant.

<a id="p041-b006"></a>

<!-- p041-b006 -->
Value

<a id="p041-b007"></a>

<!-- p041-b007 -->
A table of class "anova" containing columns for the change in degrees of freedom, AIC, the like-
     lihood ratio statistic and a p-value based on the asymptotic chi-square distribtion of the likelihood
     ratio statistic under the null hypothesis.

<a id="p041-b008"></a>

<!-- p041-b008 -->
Author(s)
     Rune Haubo B Christensen

<a id="p041-b009"></a>

<!-- p041-b009 -->
Examples

<a id="p041-b010"></a>

<!-- p041-b010 -->
## Fit cumulative link model:
      fm <- clm(rating ~ temp + contact, data=wine)
      summary(fm)
      ## test partial proportional odds assumption for temp and contact:
      nominal_test(fm)
      ## no evidence of non-proportional odds.
      ## test if there are signs of scale effects:
      scale_test(fm)
      ## no evidence of scale effects.

<a id="p041-b011"></a>

<!-- p041-b011 -->
## tests of scale and nominal effects for the housing data from MASS:
      if(require(MASS)) {

<a id="p041-b012"></a>

<!-- p041-b012 -->
fm1 <- clm(Sat ~ Infl + Type + Cont, weights = Freq, data = housing)
            scale_test(fm1)
            nominal_test(fm1)
            ## Evidence of multiplicative/scale effect of 'Cont'. This is a breach
            ## of the proportional odds assumption.
      }

<a id="page-042"></a>

## PDF page 42

<a id="p042-b001"></a>

<!-- p042-b001 -->
42                                                                                predict.clm

<a id="p042-b002"></a>

<!-- p042-b002 -->
predict.clm  Predict Method for CLM fits

<a id="p042-b003"></a>

<!-- p042-b003 -->
Description

<a id="p042-b004"></a>

<!-- p042-b004 -->
Obtains predictions from a cumulative link model.

<a id="p042-b005"></a>

<!-- p042-b005 -->
Usage

<a id="p042-b006"></a>

<!-- p042-b006 -->
## S3 method for class 'clm'
     predict(object, newdata, se.fit = FALSE, interval = FALSE,

<a id="p042-b007"></a>

<!-- p042-b007 -->
level = 0.95,
                      type = c("prob", "class", "cum.prob", "linear.predictor"),
                      na.action = na.pass, ...)

<a id="p042-b008"></a>

<!-- p042-b008 -->
Arguments        a fitted object of class inheriting from clm.
     object
     newdata     optionally, a data frame in which to look for variables with which to predict.
                 Note that all predictor variables should be present having the same names as the
     se.fit      variables used to fit the model. If the response variable is present in newdata
     interval    predictions are obtained for the levels of the response as given by newdata. If
     level       the response variable is omitted from newdata predictions are obtained for all
     type        levels of the response variable for each of the rows of newdata.

<a id="p042-b009"></a>

<!-- p042-b009 -->
na.action   should standard errors of the predictions be provided? Not applicable and ig-
     ...         nored when type = "class".

<a id="p042-b010"></a>

<!-- p042-b010 -->
should confidence intervals for the predictions be provided? Not applicable and
                 ignored when type = "class".

<a id="p042-b011"></a>

<!-- p042-b011 -->
the confidence level.

<a id="p042-b012"></a>

<!-- p042-b012 -->
the type of predictions. "prob" gives probabilities, "class" gives predicted re-
                 sponse class membership defined as highest probability prediction, "cum.prob"
                 gives cumulative probabilities (see details) and "linear.predictor" gives pre-
                 dictions on the scale of the linear predictor including the boundary categories.

<a id="p042-b013"></a>

<!-- p042-b013 -->
function determining what should be done with missing values in newdata. The
                 default is to predict NA.

<a id="p042-b014"></a>

<!-- p042-b014 -->
further arguments passed to or from other methods.

<a id="p042-b015"></a>

<!-- p042-b015 -->
Details

<a id="p042-b016"></a>

<!-- p042-b016 -->
If newdata is omitted and type = "prob" a vector of fitted probabilities are returned identical to the
     result from fitted.

<a id="p042-b017"></a>

<!-- p042-b017 -->
If newdata is supplied and the response variable is omitted, then predictions, standard errors and
     intervals are matrices rather than vectors with the same number of rows as newdata and with one
     column for each response class. If type = "class" predictions are always a vector.

<a id="page-043"></a>

## PDF page 43

<a id="p043-b001"></a>

<!-- p043-b001 -->
predict.clm                                                                         43

<a id="p043-b002"></a>

<!-- p043-b002 -->
If newdata is omitted, the way missing values in the original fit are handled is determined by
the na.action argument of that fit. If na.action = na.omit omitted cases will not appear in the
residuals, whereas if na.action = na.exclude they will appear (in predictions, standard errors or
interval limits), with residual value NA. See also napredict.

<a id="p043-b003"></a>

<!-- p043-b003 -->
If type = "cum.prob" or type = "linear.predictor" there will be two sets of predictions, stan-
dard errors and intervals; one for j and one for j-1 (in the usual notation) where j = 1, ..., J index the
response classes.

<a id="p043-b004"></a>

<!-- p043-b004 -->
If newdata is supplied and the response variable is omitted, then predict.clm returns much the
same thing as predict.polr (matrices of predictions). Similarly, if type = "class".

<a id="p043-b005"></a>

<!-- p043-b005 -->
If the fit is rank-deficient, some of the columns of the design matrix will have been dropped. Predic-
tion from such a fit only makes sense if newdata is contained in the same subspace as the original
data. That cannot be checked accurately, so a warning is issued (cf. predict.lm).

<a id="p043-b006"></a>

<!-- p043-b006 -->
If a flexible link function is used (Aranda-Ordaz or log-gamma) standard errors and confidence
intervals of predictions do not take the uncertainty in the link-parameter into account.

<a id="p043-b007"></a>

<!-- p043-b007 -->
Value

<a id="p043-b008"></a>

<!-- p043-b008 -->
A list containing the following components

<a id="p043-b009"></a>

<!-- p043-b009 -->
fit              predictions or fitted values if newdata is not supplied.
se.fit           if se.fit=TRUE standard errors of the predictions otherwise NULL.
upr, lwr         if interval=TRUE lower and upper confidence limits.

<a id="p043-b010"></a>

<!-- p043-b010 -->
Author(s)
     Rune Haubo B Christensen

<a id="p043-b011"></a>

<!-- p043-b011 -->
See Also
     clm, clmm.

<a id="p043-b012"></a>

<!-- p043-b012 -->
Examples

<a id="p043-b013"></a>

<!-- p043-b013 -->
## simple model:
      fm1 <- clm(rating ~ contact + temp, data=wine)
      summary(fm1)

<a id="p043-b014"></a>

<!-- p043-b014 -->
## Fitted values with standard errors and confidence intervals:
      predict(fm1, se.fit=TRUE, interval=TRUE) # type="prob"
      ## class predictions for the observations:
      predict(fm1, type="class")

<a id="p043-b015"></a>

<!-- p043-b015 -->
newData <- expand.grid(temp = c("cold", "warm"),
                                        contact = c("no", "yes"))

<a id="p043-b016"></a>

<!-- p043-b016 -->
## Predicted probabilities in all five response categories for each of
      ## the four cases in newData:
      predict(fm1, newdata=newData, type="prob")
      ## now include standard errors and intervals:

<a id="page-044"></a>

## PDF page 44

<a id="p044-b001"></a>

<!-- p044-b001 -->
44                                                                            profile.clmm2
      predict(fm1, newdata=newData, se.fit=TRUE, interval=TRUE, type="prob")

<a id="p044-b002"></a>

<!-- p044-b002 -->
profile.clmm2  Confidence intervals and profile likelihoods for the standard deviation
               for the random term in cumulative link mixed models

<a id="p044-b003"></a>

<!-- p044-b003 -->
Description

<a id="p044-b004"></a>

<!-- p044-b004 -->
Computes confidence intervals from the profiled likelihood for the standard devation for the random
     term in a fitted cumulative link mixed model, or plots the associated profile likelihood function.

<a id="p044-b005"></a>

<!-- p044-b005 -->
Usage

<a id="p044-b006"></a>

<!-- p044-b006 -->
## S3 method for class 'profile.clmm2'
     confint(object, parm = seq_along(Pnames), level = 0.95, ...)

<a id="p044-b007"></a>

<!-- p044-b007 -->
## S3 method for class 'clmm2'
     profile(fitted, alpha = 0.01, range, nSteps = 20, trace = 1, ...)

<a id="p044-b008"></a>

<!-- p044-b008 -->
## S3 method for class 'profile.clmm2'
     plot(x, parm = seq_along(Pnames), level = c(0.95, 0.99),

<a id="p044-b009"></a>

<!-- p044-b009 -->
Log = FALSE, relative = TRUE, fig = TRUE, n = 1e3, ..., ylim = NULL)

<a id="p044-b010"></a>

<!-- p044-b010 -->
Arguments      a fitted profile.clmm2 object.
     object
     fitted    a fitted clmm2 object.
     x
     parm      a profile.clmm2 object.

<a id="p044-b011"></a>

<!-- p044-b011 -->
level     For confint.profile.clmm2: a specification of which parameters are to be
     trace     given confidence intervals, either a vector of numbers or a vector of names. If
     alpha     missing, all parameters are considered. Currently only "stDev" or 1 are sup-
               ported.
               For plot.profile.clmm2: a specification of which parameters the profile like-
               lihood are to be plotted for, either a vector of numbers or a vector of names. If
               missing, all parameters are considered. Currently only "stDev" or 1 are sup-
               ported.

<a id="p044-b012"></a>

<!-- p044-b012 -->
the confidence level required. Observe that the model has to be profiled in the
               appropriate region; otherwise the limits are NA.

<a id="p044-b013"></a>

<!-- p044-b013 -->
logical. Should profiling be traced? Defaults to TRUE due to the time consuming
               nature of the computation.

<a id="p044-b014"></a>

<!-- p044-b014 -->
Determines the range of profiling. By default the likelihood is profiled approx-
               imately in the 99% confidence interval region as determined by the Wald ap-
               proximation. This is usually sufficient for 95% profile likelihood confidence
               limits.

<a id="page-045"></a>

## PDF page 45

<a id="p045-b001"></a>

<!-- p045-b001 -->
profile.clmm2                                                                45

<a id="p045-b002"></a>

<!-- p045-b002 -->
range          if range is specified, this overrules the range computation based on alpha. range
               should be all positive and stDev is profiled in range(range).
nSteps
               the number of points at which to profile the likelihood function. This determines
Log            the resolution and accuracy of the profile likelihood function; higher values gives
relative       a higher resolution, but also longer computation times.
fig
n              should the profile likelihood be plotted on the log-scale?

<a id="p045-b003"></a>

<!-- p045-b003 -->
ylim           should the relative or the absolute likelihood be plotted?
...
               should the profile likelihood be plotted?

<a id="p045-b004"></a>

<!-- p045-b004 -->
the no. points used in the spline interpolation of the profile likelihood for plot-
               ting.

<a id="p045-b005"></a>

<!-- p045-b005 -->
overrules default y-limits on the plot of the profile likelihood.
               additional argument(s), e.g. graphical parameters for the plot method.

<a id="p045-b006"></a>

<!-- p045-b006 -->
Details

<a id="p045-b007"></a>

<!-- p045-b007 -->
A confint.clmm2 method deliberately does not exist due to the time consuming nature of the
     computations. The user is required to compute the profile object first and then call confint on the
     profile object to obtain profile likelihood confidence intervals.
     In plot.profile.clm2: at least one of Log and relative arguments have to be TRUE.

<a id="p045-b008"></a>

<!-- p045-b008 -->
Value

<a id="p045-b009"></a>

<!-- p045-b009 -->
confint: A matrix with columns giving lower and upper confidence limits. These will be labelled
     as (1-level)/2 and 1 - (1-level)/2 in % (by default 2.5% and 97.5%).
     plot.profile.clm2 invisibly returns the profile object.

<a id="p045-b010"></a>

<!-- p045-b010 -->
Author(s)
     Rune Haubo B Christensen

<a id="p045-b011"></a>

<!-- p045-b011 -->
See Also
     profile and confint

<a id="p045-b012"></a>

<!-- p045-b012 -->
Examples

<a id="p045-b013"></a>

<!-- p045-b013 -->
options(contrasts = c("contr.treatment", "contr.poly"))

<a id="p045-b014"></a>

<!-- p045-b014 -->
if(require(lme4)) { ## access cbpp data
            cbpp2 <- rbind(cbpp[,-(2:3)], cbpp[,-(2:3)])
            cbpp2 <- within(cbpp2, {
                  incidence <- as.factor(rep(0:1, each=nrow(cbpp)))
                  freq <- with(cbpp, c(incidence, size - incidence))
            })

<a id="p045-b015"></a>

<!-- p045-b015 -->
## Fit with Laplace approximation:
            fm1 <- clmm2(incidence ~ period, random = herd, weights = freq,

<a id="p045-b016"></a>

<!-- p045-b016 -->
data = cbpp2, Hess = 1)

<a id="page-046"></a>

## PDF page 46

<a id="p046-b001"></a>

<!-- p046-b001 -->
46                                                    slice

<a id="p046-b002"></a>

<!-- p046-b002 -->
pr.fm1 <- profile(fm1)
            confint(pr.fm1)

<a id="p046-b003"></a>

<!-- p046-b003 -->
par(mfrow = c(2,2))
            plot(pr.fm1)
            plot(pr.fm1, Log=TRUE, relative = TRUE)
            plot(pr.fm1, Log=TRUE, relative = FALSE)
      }

<a id="p046-b004"></a>

<!-- p046-b004 -->
slice             Slice the likelihood of a clm

<a id="p046-b005"></a>

<!-- p046-b005 -->
Description

<a id="p046-b006"></a>

<!-- p046-b006 -->
Slice likelihood and plot the slice. This is usefull for illustrating the likelihood surface around the
     MLE (maximum likelihood estimate) and provides graphics to substantiate (non-)convergence of a
     model fit. Also, the closeness of a quadratic approximation to the log-likelihood function can be
     inspected for relevant parameters. A slice is considerably less computationally demanding than a
     profile.

<a id="p046-b007"></a>

<!-- p046-b007 -->
Usage

<a id="p046-b008"></a>

<!-- p046-b008 -->
slice(object, ...)

<a id="p046-b009"></a>

<!-- p046-b009 -->
## S3 method for class 'clm'
     slice(object, parm = seq_along(par), lambda = 3,

<a id="p046-b010"></a>

<!-- p046-b010 -->
grid = 100, quad.approx = TRUE, ...)

<a id="p046-b011"></a>

<!-- p046-b011 -->
## S3 method for class 'slice.clm'
     plot(x, parm = seq_along(x),

<a id="p046-b012"></a>

<!-- p046-b012 -->
type = c("quadratic", "linear"), plot.mle = TRUE,
           ask = prod(par("mfcol")) < length(parm) && dev.interactive(), ...)

<a id="p046-b013"></a>

<!-- p046-b013 -->
Arguments         for the clm method an object of class "clm", i.e., the result of a call to clm.
     object       a slice.clm object, i.e., the result of slice(clm.object).
     x            for slice.clm a numeric or character vector indexing parameters, for plot.slice.clm
     parm         only a numeric vector is accepted. By default all parameters are selected.
                  the number of curvature units on each side of the MLE the slice should cover.
     lambda       the number of values at which to compute the log-likelihood for each parameter.
     grid         compute and include the quadratic approximation to the log-likelihood function?
     quad.approx

<a id="page-047"></a>

## PDF page 47

<a id="p047-b001"></a>

<!-- p047-b001 -->
soup                                                                                                        47
     type
               "quadratic" plots the log-likelihood function which is approximately quadratic,
     plot.mle  and "linear" plots the signed square root of the log-likelihood function which
     ask       is approximately linear.
     ...       include a vertical line at the MLE (maximum likelihood estimate) when type =
               "quadratic"? Ignored for type = "linear".
               logical; if TRUE, the user is asked before each plot, see par(ask=.).
               further arguments to plot.default for the plot method. Not used in the slice
               method.

<a id="p047-b002"></a>

<!-- p047-b002 -->
Value

<a id="p047-b003"></a>

<!-- p047-b003 -->
The slice method returns a list of data.frames with one data.frame for each parameter slice.
     Each data.frame contains in the first column the values of the parameter and in the second column
     the values of the (positive) log-likelihood "logLik". A third column is present if quad.approx =
     TRUE and contains the corresponding quadratic approximation to the log-likelihood. The original
     model fit is included as the attribute "original.fit".

<a id="p047-b004"></a>

<!-- p047-b004 -->
The plot method produces a plot of the likelihood slice for each parameter.

<a id="p047-b005"></a>

<!-- p047-b005 -->
Author(s)
     Rune Haubo B Christensen

<a id="p047-b006"></a>

<!-- p047-b006 -->
Examples

<a id="p047-b007"></a>

<!-- p047-b007 -->
## fit model:
      fm1 <- clm(rating ~ contact + temp, data = wine)
      ## slice the likelihood:
      sl1 <- slice(fm1)

<a id="p047-b008"></a>

<!-- p047-b008 -->
## three different ways to plot the slices:
      par(mfrow = c(2,3))
      plot(sl1)
      plot(sl1, type = "quadratic", plot.mle = FALSE)
      plot(sl1, type = "linear")

<a id="p047-b009"></a>

<!-- p047-b009 -->
## Verify convergence to the optimum:
      sl2 <- slice(fm1, lambda = 1e-5, quad.approx = FALSE)
      plot(sl2)

<a id="p047-b010"></a>

<!-- p047-b010 -->
soup           Discrimination study of packet soup

<a id="page-048"></a>

## PDF page 48

<a id="p048-b001"></a>

<!-- p048-b001 -->
48                                                                                       soup

<a id="p048-b002"></a>

<!-- p048-b002 -->
Description

<a id="p048-b003"></a>

<!-- p048-b003 -->
The soup data frame has 1847 rows and 13 variables. 185 respondents participated in an A-not A
     discrimination test with sureness. Before experimentation the respondents were familiarized with
     the reference product and during experimentation, the respondents were asked to rate samples on
     an ordered scale with six categories given by combinations of (reference, not reference) and (sure,
     not sure, guess) from ’referene, sure’ = 1 to ’not reference, sure’ = 6.

<a id="p048-b004"></a>

<!-- p048-b004 -->
Usage
     soup

<a id="p048-b005"></a>

<!-- p048-b005 -->
Format

<a id="p048-b006"></a>

<!-- p048-b006 -->
RESP factor with 185 levels: the respondents in the study.
     PROD factor with 2 levels: index reference and test products.
     PRODID factor with 6 levels: index reference and the five test product variants.
     SURENESS ordered factor with 6 levels: the respondents ratings of soup samples.
     DAY factor with two levels: experimentation was split over two days.
     SOUPTYPE factor with three levels: the type of soup regularly consumed by the respondent.
     SOUPFREQ factor with 3 levels: the frequency with which the respondent consumes soup.
     COLD factor with two levels: does the respondent have a cold?
     EASY factor with ten levels: How easy did the respondent find the discrimation test? 1 = difficult,

<a id="p048-b007"></a>

<!-- p048-b007 -->
10 = easy.
     GENDER factor with two levels: gender of the respondent.
     AGEGROUP factor with four levels: the age of the respondent.
     LOCATION factor with three levels: three different locations where experimentation took place.

<a id="p048-b008"></a>

<!-- p048-b008 -->
Source
     Data are produced by Unilever Research. Permission to publish the data is granted.

<a id="p048-b009"></a>

<!-- p048-b009 -->
References

<a id="p048-b010"></a>

<!-- p048-b010 -->
Christensen, R. H. B., Cleaver, G. and Brockhoff, P. B.(2011) Statistical and Thurstonian models
     for the A-not A protocol with and without sureness. Food Quality and Preference, 22, pp. 542-549.

<a id="page-049"></a>

## PDF page 49

<a id="p049-b001"></a>

<!-- p049-b001 -->
VarCorr                                                            49

<a id="p049-b002"></a>

<!-- p049-b002 -->
VarCorr    Extract variance and correlation parameters

<a id="p049-b003"></a>

<!-- p049-b003 -->
Description

<a id="p049-b004"></a>

<!-- p049-b004 -->
The VarCorr function extracts the variance and (if present) correlation parameters for random effect
     terms in a cumulative link mixed model (CLMM) fitted with clmm.

<a id="p049-b005"></a>

<!-- p049-b005 -->
Usage
     ## S3 method for class 'clmm'
     VarCorr(x, ...)

<a id="p049-b006"></a>

<!-- p049-b006 -->
Arguments  a clmm object.
     x     currently not used by the clmm method.
     ...

<a id="p049-b007"></a>

<!-- p049-b007 -->
Details

<a id="p049-b008"></a>

<!-- p049-b008 -->
The VarCorr method returns a list of data.frames; one for each distinct grouping factor. Each
     data.frame has as many rows as there are levels for that grouping factor and as many columns as
     there are random effects for each level. For example a model can contain a random intercept (one
     column) or a random intercept and a random slope (two columns) for the same grouping factor.

<a id="p049-b009"></a>

<!-- p049-b009 -->
If conditional variances are requested, they are returned in the same structure as the conditional
     modes (random effect estimates/predictions).

<a id="p049-b010"></a>

<!-- p049-b010 -->
Value

<a id="p049-b011"></a>

<!-- p049-b011 -->
A list of matrices with variances in the diagonal and correlation parameters in the off-diagonal —
     one matrix for each random effects term in the model. Standard deviations are provided as attributes
     to the matrices.

<a id="p049-b012"></a>

<!-- p049-b012 -->
Author(s)
     Rune Haubo B Christensen

<a id="p049-b013"></a>

<!-- p049-b013 -->
Examples

<a id="p049-b014"></a>

<!-- p049-b014 -->
fm1 <- clmm(rating ~ contact + temp + (1|judge), data=wine)
      VarCorr(fm1)

<a id="page-050"></a>

## PDF page 50

<a id="p050-b001"></a>

<!-- p050-b001 -->
50                            wine

<a id="p050-b002"></a>

<!-- p050-b002 -->
wine  Bitterness of wine

<a id="p050-b003"></a>

<!-- p050-b003 -->
Description
     The wine data set is adopted from Randall(1989) and from a factorial experiment on factors de-
     termining the bitterness of wine. Two treatment factors (temperature and contact) each have two
     levels. Temperature and contact between juice and skins can be controlled when cruching grapes
     during wine production. Nine judges each assessed wine from two bottles from each of the four
     treatment conditions, hence there are 72 observations in all.

<a id="p050-b004"></a>

<!-- p050-b004 -->
Usage
     wine

<a id="p050-b005"></a>

<!-- p050-b005 -->
Format
     response scorings of wine bitterness on a 0—100 continuous scale.
     rating ordered factor with 5 levels; a grouped version of response.
     temp temperature: factor with two levels.
     contact factor with two levels ("no" and "yes").
     bottle factor with eight levels.
     judge factor with nine levels.

<a id="p050-b006"></a>

<!-- p050-b006 -->
Source

<a id="p050-b007"></a>

<!-- p050-b007 -->
Data are adopted from Randall (1989).

<a id="p050-b008"></a>

<!-- p050-b008 -->
References

<a id="p050-b009"></a>

<!-- p050-b009 -->
Randall, J (1989). The analysis of sensory data by generalised linear model. Biometrical journal 7,
     pp. 781–793.
     Tutz, G. and W. Hennevogl (1996). Random effects in ordinal regression models. Computational
     Statistics & Data Analysis 22, pp. 537–557.

<a id="p050-b010"></a>

<!-- p050-b010 -->
Examples
      head(wine)
      str(wine)

<a id="p050-b011"></a>

<!-- p050-b011 -->
## Variables 'rating' and 'response' are related in the following way:
      (intervals <- seq(0,100, by = 20))
      all(wine$rating == findInterval(wine$response, intervals)) ## ok

<a id="p050-b012"></a>

<!-- p050-b012 -->
## A few illustrative tabulations:
      ## Table matching Table 5 in Randall (1989):

<a id="page-051"></a>

## PDF page 51

<a id="p051-b001"></a>

<!-- p051-b001 -->
wine                                                                51

<a id="p051-b002"></a>

<!-- p051-b002 -->
temp.contact.bottle <- with(wine, temp:contact:bottle)[drop=TRUE]
xtabs(response ~ temp.contact.bottle + judge, data = wine)

<a id="p051-b003"></a>

<!-- p051-b003 -->
## Table matching Table 6 in Randall (1989):
with(wine, {

<a id="p051-b004"></a>

<!-- p051-b004 -->
tcb <- temp:contact:bottle
   tcb <- tcb[drop=TRUE]
   table(tcb, rating)
})
## or simply: with(wine, table(bottle, rating))

<a id="p051-b005"></a>

<!-- p051-b005 -->
## Table matching Table 1 in Tutz & Hennevogl (1996):
tab <- xtabs(as.numeric(rating) ~ judge + temp.contact.bottle,

<a id="p051-b006"></a>

<!-- p051-b006 -->
data = wine)
colnames(tab) <-

<a id="p051-b007"></a>

<!-- p051-b007 -->
paste(rep(c("c","w"), each = 4), rep(c("n", "n", "y", "y"), 2),
            1:8, sep=".")

<a id="p051-b008"></a>

<!-- p051-b008 -->
tab

<a id="p051-b009"></a>

<!-- p051-b009 -->
## A simple model:
m1 <- clm(rating ~ temp * contact, data = wine)
summary(m1)

<a id="page-052"></a>

## PDF page 52

<a id="p052-b001"></a>

<!-- p052-b001 -->
Index                                         clm2.control, 14, 18, 24
                                              clmm, 3, 19, 22, 23, 28, 35, 36, 43, 49
∗ datasets                                    clmm.control, 20, 22
      income, 37                              clmm2, 3, 20, 23, 27, 39, 44
      soup, 47                                clmm2.control, 24, 26
      wine, 50                                coef, 7
                                              condVar, 28
∗ distribution                                confint, 7, 14, 24, 29, 31, 45
      gfun, 34                                confint.clmm2 (profile.clmm2), 44
      gumbel, 35                              confint.profile.clmm2 (profile.clmm2),
      lgamma, 38
                                                          44
∗ models                                      convergence, 32
      anova.clm, 4
      clm, 5                                  data.frame, 31
      clm.control, 10                         defunct, 3
      clm.fit, 11                             deprecated, 3
      clm2, 13                                dgumbel (gumbel), 35
      clm2.control, 18                        dlgamma (lgamma), 38
      clmm, 19                                drop.coef, 33
      clmm.control, 22                        drop1, 7
      clmm2, 23                               dropterm, 7, 14
      clmm2.control, 26
      condVar, 28                             extractAIC, 7
      confint, 29
      convergence, 32                         formula, 6, 13
      drop.coef, 33
      nominal_test, 40                        gcauchy (gfun), 34
      predict.clm, 42                         gfun, 34, 36, 39
      profile.clmm2, 44                       ggumbel (gumbel), 35
      slice, 46                               glgamma (lgamma), 38
      VarCorr, 49                             glm, 3
                                              glmer, 24
∗ package                                     glogis (gfun), 34
      ordinal-package, 2                      gnorm (gfun), 34
                                              gumbel, 35, 35, 39
addterm, 14
AIC, 7                                        income, 37
anova, 7, 14, 24
anova.clm, 4                                  lgamma, 36, 38
                                              lm, 34
clm, 3–5, 5, 10–13, 30, 32, 35, 36, 43        lmer, 3
clm.control, 6, 7, 10, 11, 20, 21, 30
clm.fit, 10, 11                         52
clm2, 3, 7, 13, 19, 23, 24, 39

<a id="page-053"></a>

## PDF page 53

<a id="p053-b001"></a>

<!-- p053-b001 -->
INDEX                                    53

<a id="p053-b002"></a>

<!-- p053-b002 -->
logLik, 14, 24

<a id="p053-b003"></a>

<!-- p053-b003 -->
Matrix, 3
model.frame, 7
model.matrix, 7, 33

<a id="p053-b004"></a>

<!-- p053-b004 -->
napredict, 43
nlminb, 10, 18, 27
nobs, 7
nominal_test, 40

<a id="p053-b005"></a>

<!-- p053-b005 -->
optim, 10, 18, 27
ordinal (ordinal-package), 2
ordinal-package, 2

<a id="p053-b006"></a>

<!-- p053-b006 -->
par, 30, 47
pgumbel (gumbel), 35
plgamma (lgamma), 38
plot.profile, 14, 24
plot.profile.clm (confint), 29
plot.profile.clmm2 (profile.clmm2), 44
plot.slice.clm (slice), 46
polr, 15
predict, 14, 24, 25
predict.clm, 42
predict.lm, 43
print.convergence.clm (convergence), 32
profile, 7, 14, 24, 31, 45
profile.clm (confint), 29
profile.clmm2, 44

<a id="p053-b007"></a>

<!-- p053-b007 -->
qgumbel (gumbel), 35
qr, 33, 34

<a id="p053-b008"></a>

<!-- p053-b008 -->
ranef (condVar), 28
rgumbel (gumbel), 35

<a id="p053-b009"></a>

<!-- p053-b009 -->
scale_test (nominal_test), 40
slice, 7, 46
soup, 47
step, 7
stepAIC, 7
summary, 7, 14, 24

<a id="p053-b010"></a>

<!-- p053-b010 -->
ucminf, 10, 18, 22, 27
update, 14

<a id="p053-b011"></a>

<!-- p053-b011 -->
VarCorr, 49
vcov, 7, 14, 24

<a id="p053-b012"></a>

<!-- p053-b012 -->
wine, 50
