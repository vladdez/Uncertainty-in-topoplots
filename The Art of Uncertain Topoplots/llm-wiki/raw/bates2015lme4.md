---
id: "bates2015lme4"
title: "Fitting Linear Mixed-Effects Models Using lme4"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/bates2015lme4.pdf"
source_sha256: "a9ae8934fbe46ac4c3a6d333a75c2c815f9d2ed7725d7613ddce1d5a5244bbff"
extraction_format: 1
---

# Fitting Linear Mixed-Effects Models Using lme4 — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
JSS  Journal of Statistical Software

<a id="p001-b002"></a>

<!-- p001-b002 -->
October 2015, Volume 67, Issue 1.  doi: 10.18637/jss.v067.i01

<a id="p001-b003"></a>

<!-- p001-b003 -->
Fitting Linear Mixed-Eﬀects Models Using lme4

<a id="p001-b004"></a>

<!-- p001-b004 -->
Douglas Bates              Martin Mächler

<a id="p001-b005"></a>

<!-- p001-b005 -->
University of Wisconsin-Madison          ETH Zurich

<a id="p001-b006"></a>

<!-- p001-b006 -->
Benjamin M. Bolker             Steven C. Walker

<a id="p001-b007"></a>

<!-- p001-b007 -->
McMaster University         McMaster University

<a id="p001-b008"></a>

<!-- p001-b008 -->
Abstract

<a id="p001-b009"></a>

<!-- p001-b009 -->
Maximum likelihood or restricted maximum likelihood (REML) estimates of the pa-
        rameters in linear mixed-eﬀects models can be determined using the lmer function in the
        lme4 package for R. As for most model-ﬁtting functions in R, the model is described in
        an lmer call by a formula, in this case including both ﬁxed- and random-eﬀects terms.
        The formula and data together determine a numerical representation of the model from
        which the proﬁled deviance or the proﬁled REML criterion can be evaluated as a function
        of some of the model parameters. The appropriate criterion is optimized, using one of
        the constrained optimization functions in R, to provide the parameter estimates. We de-
        scribe the structure of the model, the steps in evaluating the proﬁled deviance or REML
        criterion, and the structure of classes or types that represents such a model. Suﬃcient
        detail is included to allow specialization of these structures by users who wish to write
        functions to ﬁt specialized linear mixed models, such as models incorporating pedigrees or
        smoothing splines, that are not easily expressible in the formula language used by lmer.

<a id="p001-b010"></a>

<!-- p001-b010 -->
Keywords: sparse matrix methods, linear mixed models, penalized least squares, Cholesky
decomposition.

<a id="p001-b011"></a>

<!-- p001-b011 -->
1. Introduction

<a id="p001-b012"></a>

<!-- p001-b012 -->
The lme4 package (Bates, Maechler, Bolker, and Walker 2015) for R (R Core Team 2015)
provides functions to ﬁt and analyze linear mixed models, generalized linear mixed models
and nonlinear mixed models. In each of these names, the term “mixed” or, more fully, “mixed
eﬀects”, denotes a model that incorporates both ﬁxed- and random-eﬀects terms in a linear
predictor expression from which the conditional mean of the response can be evaluated. In this
paper we describe the formulation and representation of linear mixed models. The techniques

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2  Linear Mixed Models with lme4

<a id="p002-b002"></a>

<!-- p002-b002 -->
used for generalized linear and nonlinear mixed models will be described separately, in a
future paper.

<a id="p002-b003"></a>

<!-- p002-b003 -->
At present, the main alternative to lme4 for mixed modeling in R is the nlme package (Pin-
heiro, Bates, DebRoy, Sarkar, and R Core Team 2015). The main features distinguishing
lme4 from nlme are (1) more eﬃcient linear algebra tools, giving improved performance on
large problems; (2) simpler syntax and more eﬃcient implementation for ﬁtting models with
crossed random eﬀects; (3) the implementation of proﬁle likelihood conﬁdence intervals on
random-eﬀects parameters; and (4) the ability to ﬁt generalized linear mixed models (al-
though in this paper we restrict ourselves to linear mixed models). The main advantage of
nlme relative to lme4 is a user interface for ﬁtting models with structure in the residuals (var-
ious forms of heteroscedasticity and autocorrelation) and in the random-eﬀects covariance
matrices (e.g., compound symmetric models). With some extra eﬀort, the computational
machinery of lme4 can be used to ﬁt structured models that the basic lmer function cannot
handle (see Appendix A).

<a id="p002-b004"></a>

<!-- p002-b004 -->
The development of general software for ﬁtting mixed models remains an active area of re-
search with many open problems. Consequently, the lme4 package has evolved since it was
ﬁrst released, and continues to improve as we learn more about mixed models. However,
we recognize the need to maintain stability and backward compatibility of lme4 so that it
continues to be broadly useful. In order to maintain stability while continuing to advance
mixed-model computation, we have developed several additional frameworks that draw on
the basic ideas of lme4 but modify its structure or implementation in various ways. These
descendants include the MixedModels package (Bates 2015) in Julia (Bezanson, Karpinski,
Shah, and Edelman 2012), the lme4pureR package (Bates and Walker 2013) in R, and the
ﬂexLambda development branch of lme4. The current article is largely restricted to describing
the current stable version of the lme4 package (1.1-10), with Appendix A describing hooks
into the computational machinery that are designed for extension development. The gamm4
(Wood and Scheipl 2014) and blme (Dorie 2015; Chung, Rabe-Hesketh, Dorie, Gelman, and
Liu 2013) packages currently make use of these hooks.

<a id="p002-b005"></a>

<!-- p002-b005 -->
Another goal of this article is to contrast the approach used by lme4 with previous formu-
lations of mixed models. The expressions for the proﬁled log-likelihood and proﬁled REML
(restricted maximum likelihood) criteria derived in Section 3.4 are similar to those presented
in Bates and DebRoy (2004) and, indeed, are closely related to “Henderson’s mixed-model
equations” (Henderson Jr. 1982). Nonetheless there are subtle but important changes in
the formulation of the model and in the structure of the resulting penalized least squares
(PLS) problem to be solved (Section 3.6). We derive the current version of the PLS problem
(Section 3.2) and contrast this result with earlier formulations (Section 3.5).

<a id="p002-b006"></a>

<!-- p002-b006 -->
This article is organized into four main sections (Sections 2, 3, 4 and 5), each of which
corresponds to one of the four largely separate modules that comprise lme4. Before describing
the details of each module, we describe the general form of the linear mixed model underlying
lme4 (Section 1.1); introduce the sleepstudy data that will be used as an example throughout
(Section 1.2); and broadly outline lme4’s modular structure (Section 1.3).

<a id="p002-b007"></a>

<!-- p002-b007 -->
1.1. Linear mixed models

<a id="p002-b008"></a>

<!-- p002-b008 -->
Just as a linear model is described by the distribution of a vector-valued random response
variable, Y, whose observed value is yobs, a linear mixed model is described by the distribution

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Journal of Statistical Software                                       3

<a id="p003-b002"></a>

<!-- p003-b002 -->
of two vector-valued random variables: Y, the response, and B, the vector of random eﬀects.
In a linear model the distribution of Y is multivariate normal,

<a id="p003-b003"></a>

<!-- p003-b003 -->
Y ∼ N (Xβ + o, σ2W −1),                          (1)

<a id="p003-b004"></a>

<!-- p003-b004 -->
where n is the dimension of the response vector, W is a diagonal matrix of known prior
weights, β is a p-dimensional coeﬃcient vector, X is an n × p model matrix, and o is a vector
of known prior oﬀset terms. The parameters of the model are the coeﬃcients β and the scale
parameter σ.

<a id="p003-b005"></a>

<!-- p003-b005 -->
In a linear mixed model it is the conditional distribution of Y given B = b that has such a

<a id="p003-b006"></a>

<!-- p003-b006 -->
form,

<a id="p003-b007"></a>

<!-- p003-b007 -->
(Y|B = b) ∼ N (Xβ + Zb + o, σ2W −1),             (2)

<a id="p003-b008"></a>

<!-- p003-b008 -->
where Z is the n×q model matrix for the q-dimensional vector-valued random-eﬀects variable,
B, whose value we are ﬁxing at b. The unconditional distribution of B is also multivariate
normal with mean zero and a parameterized q × q variance-covariance matrix, Σ,

<a id="p003-b009"></a>

<!-- p003-b009 -->
B ∼ N (0, Σ).                                    (3)

<a id="p003-b010"></a>

<!-- p003-b010 -->
As a variance-covariance matrix, Σ must be positive semideﬁnite. It is convenient to express

<a id="p003-b011"></a>

<!-- p003-b011 -->
the model in terms of a relative covariance factor, Λθ, which is a q × q matrix, depending on

<a id="p003-b012"></a>

<!-- p003-b012 -->
the variance-component parameter, θ, and generating the symmetric q ×q variance-covariance

<a id="p003-b013"></a>

<!-- p003-b013 -->
matrix, Σ, according to

<a id="p003-b014"></a>

<!-- p003-b014 -->
Σθ = σ2ΛθΛθ ,                                    (4)

<a id="p003-b015"></a>

<!-- p003-b015 -->
where σ is the same scale factor as in the conditional distribution (2).

<a id="p003-b016"></a>

<!-- p003-b016 -->
Although Equations 2, 3, and 4 fully describe the class of linear mixed models that lme4 can
ﬁt, this terse description hides many important details. Before moving on to these details,
we make a few observations:

<a id="p003-b017"></a>

<!-- p003-b017 -->
• This formulation of linear mixed models allows for a relatively compact expression for
   the proﬁled log-likelihood of θ (Section 3.4, Equation 34).

<a id="p003-b018"></a>

<!-- p003-b018 -->
• The matrices associated with random eﬀects, Z and Λθ, typically have a sparse structure
   with a sparsity pattern that encodes various model assumptions. Sections 2.3 and 3.7
   provide details on these structures, and how to represent them eﬃciently.

<a id="p003-b019"></a>

<!-- p003-b019 -->
• The interface provided by lme4’s lmer function is slightly less general than the model
   described by Equations 2, 3, and 4. To take advantage of the entire range of possibili-
   ties, one may use the modular functions (Sections 1.3 and Appendix A) or explore the
   experimental ﬂexLambda branch of lme4 on Github.

<a id="p003-b020"></a>

<!-- p003-b020 -->
1.2. Example

<a id="p003-b021"></a>

<!-- p003-b021 -->
Throughout our discussion of lme4, we will work with a data set on the average reaction time
per day for subjects in a sleep deprivation study (Belenky et al. 2003). On day 0 the subjects
had their normal amount of sleep. Starting that night they were restricted to 3 hours of sleep
per night. The response variable, Reaction, represents average reaction times in milliseconds
(ms) on a series of tests given each Day to each Subject (Figure 1),

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4                                                                                                 Linear Mixed Models with lme4

<a id="p004-b002"></a>

<!-- p004-b002 -->
02468                                                 02468                                               02468                                               02468

<a id="p004-b003"></a>

<!-- p004-b003 -->
335                      309                              330                          331                310                            351                333                        371                        332

<a id="p004-b004"></a>

<!-- p004-b004 -->
450                                                                                                                                                                                                                                 q
                            400
                            350                                                                                                   q                                                                                  q                          q
                            300                                                                                                                                                                           qqqq                               q
Average reaction time (ms)  250                                                                      q                                                                                  q    qqqqq                                                                 q
                            200                                                                                                                                                                                                           q                          q
                                                                                     q            q                     qq   q                                                       q                                  qqqqqq                                          q

<a id="p004-b005"></a>

<!-- p004-b005 -->
q  qq                        q      qq q                                       q  q                                                             q                  qqq
                                                                                                                qq                                                        q q q q q                                                                     q
                                   qq                                                      qqq q                                                                                                                                                   qq
                                 q q q q q q q q
                                                                                  q                                                                          qqq    q
                                                          q q q q q q q q q                                                                     qqqqq
                                                                                                                                           qq

<a id="p004-b006"></a>

<!-- p004-b006 -->
372                      369                              334                          349                352                            370                337                        350                        308

<a id="p004-b007"></a>

<!-- p004-b007 -->
qq                                                     q  450
                                                                                                                                                                                                                                                                           400
                                                      qq                          q                          q                          q                       qq                       qq                  qq                  q qq                           q          350
                                                                            qq                                                       q             qqqqq                         qq                       q                         q                   q                  300
                                              qqq                                                      qq                         q             q                                                      q                                                                   250
                                         q                          qq                               q                       qq              q                                      q                q                         q                           q               200
                                      qq                                  q          qq qq                              qq                                                    q                                                                      q
                                 qq                                                       qq                    qqq                        q                        qqqq                     qq
                                                          qq q                                                                                                                                    q                                                q
                                                               q
                                                                                                                                                                                                                        q qqq                                        q
                                                                                                                                                                                                                          q                        qqq

<a id="p004-b008"></a>

<!-- p004-b008 -->
02468                                               02468                                         02468                                                     02468                                                 02468

<a id="p004-b009"></a>

<!-- p004-b009 -->
Days of sleep deprivation

<a id="p004-b010"></a>

<!-- p004-b010 -->
Figure 1: Average reaction time versus days of sleep deprivation by subject. Subjects ordered
(from left to right starting on the top row) by increasing slope of subject-speciﬁc linear
regressions.

<a id="p004-b011"></a>

<!-- p004-b011 -->
R> str(sleepstudy)

<a id="p004-b012"></a>

<!-- p004-b012 -->
data.frame :                                                                      180 obs. of 3 variables:

<a id="p004-b013"></a>

<!-- p004-b013 -->
$ Reaction: num 250 259 251 321 357 ...

<a id="p004-b014"></a>

<!-- p004-b014 -->
$ Days : num 0 1 2 3 4 5 6 7 8 9 ...

<a id="p004-b015"></a>

<!-- p004-b015 -->
$ Subject : Factor w/ 18 levels "308","309","310",..: 1 1 1 1 1 1 1..

<a id="p004-b016"></a>

<!-- p004-b016 -->
Each subject’s reaction time increases approximately linearly with the number of sleep-
deprived days. However, subjects also appear to vary in the slopes and intercepts of these
relationships, which suggests a model with random slopes and intercepts. As we shall see,
such a model may be ﬁtted by minimizing the REML criterion (Equation 39) using

<a id="p004-b017"></a>

<!-- p004-b017 -->
R> fm1 <- lmer(Reaction ~ Days + (Days | Subject), sleepstudy)

<a id="p004-b018"></a>

<!-- p004-b018 -->
The estimates of the standard deviations of the random eﬀects for the intercept and the slope
are 24.74 ms and 5.92 ms/day. The ﬁxed-eﬀects coeﬃcients, β, are 251.4 ms and 10.47 ms/day
for the intercept and slope. In this model, one interpretation of these ﬁxed eﬀects is that they
are the estimated population mean values of the random intercept and slope (Section 2.2).
We have chosen the sleepstudy example because it is a relatively small and simple example
to illustrate the theory and practice underlying lmer. However, lmer is capable of ﬁtting
more complex mixed models to larger data sets. For example, we direct the interested reader
to RShowDoc("lmerperf", package = "lme4") for examples that more thoroughly exercise
the performance capabilities of lmer.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Journal of Statistical Software                                 5

<a id="p005-b002"></a>

<!-- p005-b002 -->
Module     (Section 2)    R function    Description
Formula                   lFormula      Accepts a mixed-model formula, data, and
module                    mkLmerDevfun  other user inputs, and returns a list of objects
                                        required to ﬁt a linear mixed model.
Objective  (Section 3)    optimizeLmer  Accepts the results of lFormula and returns a
function                  mkMerMod      function to calculate the deviance (or
module                                  restricted deviance) as a function of the
                                        covariance parameters, θ.
Optimization (Section 4)                Accepts a deviance function returned by
module                                  mkLmerDevfun and returns the results of the
                                        optimization of that deviance function.
Output     (Section 5)                  Accepts an optimized deviance function and
module                                  packages the results into a useful object.

<a id="p005-b003"></a>

<!-- p005-b003 -->
Table 1: The high-level modular structure of lmer.

<a id="p005-b004"></a>

<!-- p005-b004 -->
1.3. High-level modular structure

<a id="p005-b005"></a>

<!-- p005-b005 -->
The lmer function is composed of four largely independent modules. In the ﬁrst module, a
mixed-model formula is parsed and converted into the inputs required to specify a linear mixed
model (Section 2). The second module uses these inputs to construct an R function which
takes the covariance parameters, θ, as arguments and returns negative twice the log proﬁled
likelihood or the REML criterion (Section 3). The third module optimizes this objective
function to produce maximum likelihood (ML) or REML estimates of θ (Section 4). Finally,
the fourth module provides utilities for interpreting the optimized model (Section 5).
To illustrate this modularity, we recreate the fm1 object by a series of four modular steps;
the formula module,

<a id="p005-b006"></a>

<!-- p005-b006 -->
R> parsedFormula <- lFormula(formula = Reaction ~ Days + (Days | Subject),
+ data = sleepstudy)

<a id="p005-b007"></a>

<!-- p005-b007 -->
the objective function module,

<a id="p005-b008"></a>

<!-- p005-b008 -->
R> devianceFunction <- do.call(mkLmerDevfun, parsedFormula)

<a id="p005-b009"></a>

<!-- p005-b009 -->
the optimization module,

<a id="p005-b010"></a>

<!-- p005-b010 -->
R> optimizerOutput <- optimizeLmer(devianceFunction)

<a id="p005-b011"></a>

<!-- p005-b011 -->
and the output module,

<a id="p005-b012"></a>

<!-- p005-b012 -->
R> mkMerMod(rho = environment(devianceFunction), opt = optimizerOutput,
+ reTrms = parsedFormula$reTrms, fr = parsedFormula$fr)

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6  Linear Mixed Models with lme4

<a id="p006-b002"></a>

<!-- p006-b002 -->
2. Formula module

<a id="p006-b003"></a>

<!-- p006-b003 -->
2.1. Mixed-model formulas

<a id="p006-b004"></a>

<!-- p006-b004 -->
Like most model-ﬁtting functions in R, lmer takes as its ﬁrst two arguments a formula spec-
ifying the model and the data with which to evaluate the formula. This second argument,
data, is optional but recommended and is usually the name of an R data frame. In the R
lm function for ﬁtting linear models, formulas take the form resp ~ expr, where resp deter-
mines the response variable and expr is an expression that speciﬁes the columns of the model
matrix. Formulas for the lmer function contain special random-eﬀects terms,

<a id="p006-b005"></a>

<!-- p006-b005 -->
R> resp ~ FEexpr + (REexpr1 | factor1) + (REexpr2 | factor2) + ...

<a id="p006-b006"></a>

<!-- p006-b006 -->
where FEexpr is an expression determining the columns of the ﬁxed-eﬀects model matrix, X,
and the random-eﬀects terms, (REexpr1 | factor1) and (REexpr2 | factor2), determine
both the random-eﬀects model matrix, Z (Section 2.3), and the structure of the relative co-
variance factor, Λθ (Section 2.3). In principle, a mixed-model formula may contain arbitrarily
many random-eﬀects terms, but in practice the number of such terms is typically low.

<a id="p006-b007"></a>

<!-- p006-b007 -->
2.2. Understanding mixed-model formulas

<a id="p006-b008"></a>

<!-- p006-b008 -->
Before describing the details of how lme4 parses mixed-model formulas (Section 2.3), we
provide an informal explanation and then some examples. Our discussion assumes familiarity
with the standard R modeling paradigm (Chambers 1993).

<a id="p006-b009"></a>

<!-- p006-b009 -->
Each random-eﬀects term is of the form (expr | factor). The expression expr is evaluated
as a linear model formula, producing a model matrix following the same rules used in standard
R modeling functions (e.g., lm or glm). The expression factor is evaluated as an R factor.
One way to think about the vertical bar operator is as a special kind of interaction between
the model matrix and the grouping factor. This interaction ensures that the columns of the
model matrix have diﬀerent eﬀects for each level of the grouping factor. What makes this a
special kind of interaction is that these eﬀects are modeled as unobserved random variables,
rather than unknown ﬁxed parameters. Much has been written about important practical
and philosophical diﬀerences between these two types of interactions (e.g., Henderson Jr.
1982; Gelman 2005). For example, the random-eﬀects implementation of such interactions
can be used to obtain shrinkage estimates of regression coeﬃcients (e.g., Efron and Morris
1977), or account for lack of independence in the residuals due to block structure or repeated
measurements (e.g., Laird and Ware 1982).

<a id="p006-b010"></a>

<!-- p006-b010 -->
Table 2 provides several examples of the right-hand-sides of mixed-model formulas. The
ﬁrst example, (1 | g), is the simplest possible mixed-model formula, where each level of
the grouping factor, g, has its own random intercept. The mean and standard deviation of
these intercepts are parameters to be estimated. Our description of this model incorporates
any nonzero mean of the random eﬀects as ﬁxed-eﬀects parameters. If one wishes to specify
that a random intercept has a priori known means, one may use the offset function as in
the second model in Table 2. This model contains no ﬁxed eﬀects, or more accurately the
ﬁxed-eﬀects model matrix, X, has zero columns and β has length zero.

<a id="p006-b011"></a>

<!-- p006-b011 -->
We may also construct models with multiple grouping factors. For example, if the observations
are grouped by g2, which is nested within g1, then the third formula in Table 2 can be used

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Journal of Statistical Software                           7

<a id="p007-b002"></a>

<!-- p007-b002 -->
Formula                  Alternative                      Meaning
(1 | g)                  1 + (1 | g)                      Random intercept with
0 + offset(o) + (1 | g)  -1 + offset(o) + (1 | g)         ﬁxed mean.
(1 | g1/g2)              (1 | g1) + (1 | g1:g2)           Random intercept with
(1 | g1) + (1 | g2)      1 + (1 | g1) + (1 | g2)          a priori means.
x + (x | g)              1 + x + (1 + x | g)              Intercept varying among
x + (x || g)             1 + x + (1 | g) + (0 + x | g)    g1 and g2 within g1.
                                                          Intercept varying among
                                                          g1 and g2.
                                                          Correlated random
                                                          intercept and slope.
                                                          Uncorrelated random
                                                          intercept and slope.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Table 2: Examples of the right-hand-sides of mixed-eﬀects model formulas. The names of
grouping factors are denoted g, g1, and g2, and covariates and a priori known oﬀsets as x
and o.

<a id="p007-b004"></a>

<!-- p007-b004 -->
to model variation in the intercept. A common objective in mixed modeling is to account
for such nested (or hierarchical) structure. However, one of the most useful aspects of lme4
is that it can be used to ﬁt random eﬀects associated with non-nested grouping factors. For
example, suppose the data are grouped by fully crossing two factors, g1 and g2, then the
fourth formula in Table 2 may be used. Such models are common in item response theory,
where subject and item factors are fully crossed (Doran, Bates, Bliese, and Dowling 2007).
In addition to varying intercepts, we may also have varying slopes (e.g., the sleepstudy data,
Section 1.2). The ﬁfth example in Table 2 gives a model where both the intercept and slope
vary among the levels of the grouping factor.

<a id="p007-b005"></a>

<!-- p007-b005 -->
Specifying uncorrelated random eﬀects

<a id="p007-b006"></a>

<!-- p007-b006 -->
By default, lme4 assumes that all coeﬃcients associated with the same random-eﬀects term
are correlated. To specify an uncorrelated slope and intercept (for example), one may either
use double-bar notation, (x || g), or equivalently use multiple random-eﬀects terms, x + (1
| g) + (0 + x | g), as in the ﬁnal example of Table 2. For example, if one examined the
results of model fm1 of the sleepstudy data (Section 1.2) using summary(fm1), one would see
that the estimated correlation between the slope for Days and the intercept is fairly low (0.066)
(See Section 5.2 below for more on how to extract the random-eﬀects covariance matrix.) We
may use double-bar notation to ﬁt a model that excludes a correlation parameter:

<a id="p007-b007"></a>

<!-- p007-b007 -->
R> fm2 <- lmer(Reaction ~ Days + (Days || Subject), sleepstudy)

<a id="p007-b008"></a>

<!-- p007-b008 -->
Although mixed models where the random slopes and intercepts are assumed independent
are commonly used to reduce the complexity of random-slopes models, they do have one
subtle drawback. Models in which the slopes and intercepts are allowed to have a nonzero
correlation (e.g., fm1) are invariant to additive shifts of the continuous predictor (Days in
this case). This invariance breaks down when the correlation is constrained to zero; any shift
in the predictor will necessarily lead to a change in the estimated correlation, and in the
likelihood and predictions of the model. For example, we can eliminate the correlation in

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8               Linear Mixed Models with lme4

<a id="p008-b002"></a>

<!-- p008-b002 -->
Symbol       Size
   n            Length of the response vector, Y.
                Number of columns of the ﬁxed-eﬀects model matrix, X.
   p            Number of columns of the random-eﬀects model matrix, Z.
   q = ik qi    Number of columns of the raw model matrix, Xi.
   pi           Number of levels of the grouping factor indices, ii.
                Number of columns of the term-wise model matrix, Zi.
    i           Number of random-eﬀects terms.
                Number of covariance parameters for term i.
   qi = pi i    Total number of covariance parameters.
   k
   mi = 2 pi+1
   m = ik mi

<a id="p008-b003"></a>

<!-- p008-b003 -->
Table 3: Dimensions of linear mixed models. The subscript i = 1, . . . , k denotes a speciﬁc
random-eﬀects term.

<a id="p008-b004"></a>

<!-- p008-b004 -->
Symbol       Size     Description
   Xi           n × pi   Raw random-eﬀects model matrix.
   Ji           n× i     Indicator matrix of grouping factor indices.
   Xij          pi × 1   Column vector containing jth row of Xi.
   Jij           i×1     Column vector containing jth row of Ji.
   ii           n        Vector of grouping factor indices.
   Zi                    Term-wise random-eﬀects model matrix.
   θ            n × qi   Covariance parameters.
                m        Lower triangular template matrix.
   Ti                    Term-wise relative covariance factor.
   Λi           pi × pi
                qi × qi

<a id="p008-b005"></a>

<!-- p008-b005 -->
Table 4: Symbols used to describe the structure of the random-eﬀects model matrix and the
relative covariance factor. The subscript i = 1, . . . , k denotes a speciﬁc random-eﬀects term.

<a id="p008-b006"></a>

<!-- p008-b006 -->
fm1 simply by adding an amount equal to the ratio of the estimated among-subject standard
deviations multiplied by the estimated correlation (i.e., σslope/σintercept · ρslope:intercept) to
the Days variable. The use of models such as fm2 should ideally be restricted to cases where
the predictor is measured on a ratio scale (i.e., the zero point on the scale is meaningful, not
just a location deﬁned by convenience or convention), as is the case here.

<a id="p008-b007"></a>

<!-- p008-b007 -->
2.3. Algebraic and computational account of mixed-model formulas

<a id="p008-b008"></a>

<!-- p008-b008 -->
The ﬁxed-eﬀects terms of a mixed-model formula are parsed to produce the ﬁxed-eﬀects model
matrix, X, in the same way that the R lm function generates model matrices. However, a
mixed-model formula incorporates k ≥ 1 random-eﬀects terms of the form (r | f) as well.
These k terms are used to produce the random-eﬀects model matrix, Z (Equation 2), and
the structure of the relative covariance factor, Λθ (Equation 4), which are matrices that
typically have a sparse structure. We now describe how one might construct these matrices
from the random-eﬀects terms, considering ﬁrst a single term, (r | f), and then generalizing
to multiple terms. Tables 3 and 4 summarize the matrices and vectors that determine the
structure of Z and Λθ.

<a id="p008-b009"></a>

<!-- p008-b009 -->
The expression, r, is a linear model formula that evaluates to an R model matrix, Xi, of
size n × pi, called the raw random-eﬀects model matrix for term i. A term is said to be a

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Journal of Statistical Software       9

<a id="p009-b002"></a>

<!-- p009-b002 -->
scalar random-eﬀects term when pi = 1, otherwise it is vector-valued. For a simple, scalar
random-eﬀects term of the form (1 | f), Xi is the n × 1 matrix of ones, which implies a
random intercept model.

<a id="p009-b003"></a>

<!-- p009-b003 -->
The expression f evaluates to an R factor, called the grouping factor, for the term. For the
ith term, we represent this factor mathematically with a vector ii of factor indices, which is
an n-vector of values from 1, . . . , i.1 Let Ji be the n × i matrix of indicator columns for ii.
Using the Matrix package (Bates and Maechler 2015) in R, we may construct the transpose
of Ji from a factor vector, f, by coercing f to a ‘sparseMatrix’ object. For example,

<a id="p009-b004"></a>

<!-- p009-b004 -->
R> (f <- gl(3, 2))

<a id="p009-b005"></a>

<!-- p009-b005 -->
[1] 1 1 2 2 3 3
Levels: 1 2 3

<a id="p009-b006"></a>

<!-- p009-b006 -->
R> (Ji <- t(as(f, Class = "sparseMatrix")))

<a id="p009-b007"></a>

<!-- p009-b007 -->
6 x 3 sparse Matrix of class "dgCMatrix"
       123

<a id="p009-b008"></a>

<!-- p009-b008 -->
[1,] 1 . .
[2,] 1 . .
[3,] . 1 .
[4,] . 1 .
[5,] . . 1
[6,] . . 1

<a id="p009-b009"></a>

<!-- p009-b009 -->
When k > 1 we order the random-eﬀects terms so that 1 ≥ 2 ≥ · · · ≥ k; in general, this
ordering reduces “ﬁll-in” (i.e., the proportion of elements that are zero in the lower triangle
of Λθ Z W ZΛθ + I but not in the lower triangle of its left Cholesky factor, Lθ, described
below in Equation 18). This reduction in ﬁll-in provides more eﬃcient matrix operations
within the penalized least squares algorithm (Section 3.2).

<a id="p009-b010"></a>

<!-- p009-b010 -->
Constructing the random-eﬀects model matrix

<a id="p009-b011"></a>

<!-- p009-b011 -->
The ith random-eﬀects term contributes qi = ipi columns to the model matrix Z. We group
these columns into a matrix, Zi, which we refer to as the term-wise model matrix for the ith
term. Thus q, the number of columns in Z and the dimension of the random variable, B, is

<a id="p009-b012"></a>

<!-- p009-b012 -->
k                           k

<a id="p009-b013"></a>

<!-- p009-b013 -->
q = qi = i pi.                   (5)

<a id="p009-b014"></a>

<!-- p009-b014 -->
i=1                      i=1

<a id="p009-b015"></a>

<!-- p009-b015 -->
Creating the matrix Zi from Xi and Ji is a straightforward concept that is, nonetheless,
somewhat awkward to describe. Consider Zi as being further decomposed into i blocks of
pi columns. The rows in the ﬁrst block are the rows of Xi multiplied by the 0/1 values in

<a id="p009-b016"></a>

<!-- p009-b016 -->
1In practice, ﬁxed-eﬀects model matrices and random-eﬀects terms are evaluated with respect to a model
frame, ensuring that any expressions for grouping factors have been coerced to factors and any unused levels
of these factors have been dropped. That is, i, the number of levels in the grouping factor for the ith
random-eﬀects term, is well-deﬁned.

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10                   Linear Mixed Models with lme4

<a id="p010-b002"></a>

<!-- p010-b002 -->
the ﬁrst column of Ji and similarly for the subsequent blocks. With these deﬁnitions we

<a id="p010-b003"></a>

<!-- p010-b003 -->
may deﬁne the term-wise random-eﬀects model matrix, Zi, for the ith term as a transposed

<a id="p010-b004"></a>

<!-- p010-b004 -->
Khatri-Rao product,                                    

<a id="p010-b005"></a>

<!-- p010-b005 -->
  Ji1 ⊗ Xi1  

<a id="p010-b006"></a>

<!-- p010-b006 -->
Ji2 ⊗ Xi2 
                     Zi = (Ji ∗ Xi )   =          ..    ,  (6)
                                          
                                          .

<a id="p010-b007"></a>

<!-- p010-b007 -->
Jin ⊗ Xin

<a id="p010-b008"></a>

<!-- p010-b008 -->
where ∗ and ⊗ are the Khatri-Rao2 (Khatri and Rao 1968) and Kronecker products, and Jij

<a id="p010-b009"></a>

<!-- p010-b009 -->
and Xij are row vectors of the jth rows of Ji and Xi. These rows correspond to the jth
sample in the response vector, Y, and thus j runs from 1, . . . , n. The Matrix package for R
contains a KhatriRao function, which can be used to form Zi. For example, if we begin with
a raw model matrix,

<a id="p010-b010"></a>

<!-- p010-b010 -->
R> (Xi <- cbind(1, rep.int(c(-1, 1), 3L)))

<a id="p010-b011"></a>

<!-- p010-b011 -->
[1,]  [,1]   [,2]
[2,]      1     -1
[3,]      1      1
[4,]      1     -1
[5,]      1      1
[6,]      1     -1
          1      1

<a id="p010-b012"></a>

<!-- p010-b012 -->
then the term-wise random-eﬀects model matrix is,

<a id="p010-b013"></a>

<!-- p010-b013 -->
R> (Zi <- t(KhatriRao(t(Ji), t(Xi))))

<a id="p010-b014"></a>

<!-- p010-b014 -->
6 x 6 sparse Matrix of class "dgCMatrix"

<a id="p010-b015"></a>

<!-- p010-b015 -->
[1,] 1 -1 . . . .
[2,] 1 1 . . . .
[3,] . . 1 -1 . .
[4,] . . 1 1 . .
[5,] . . . . 1 -1
[6,] . . . . 1 1

<a id="p010-b016"></a>

<!-- p010-b016 -->
In particular, for a simple, scalar term, Zi is exactly Ji, the matrix of indicator columns. For
other scalar terms, Zi is formed by element-wise multiplication of the single column of Xi by
each of the columns of Ji.

<a id="p010-b017"></a>

<!-- p010-b017 -->
Because each Zi is generated from indicator columns, its cross-product, Zi Zi is block-
diagonal consisting of i diagonal blocks each of size pi.3 Note that this means that when

<a id="p010-b018"></a>

<!-- p010-b018 -->
2Note that the original deﬁnition of the Khatri-Rao product is more general than the deﬁnition used in the
Matrix package, which is the deﬁnition we use here.

<a id="p010-b019"></a>

<!-- p010-b019 -->
3To see this, note that by the properties of Kronecker products we may write the cross-product matrix

<a id="p010-b020"></a>

<!-- p010-b020 -->
n

<a id="p010-b021"></a>

<!-- p010-b021 -->
Zi Zi as j=1 Jij Jij ⊗ Xij Xij . Because Jij is a unit vector along a coordinate axis, the cross-product Jij Jij
is a pi × pi matrix of all zeros except for a single 1 along the diagonal. Therefore, the cross-products, XijXij ,
will be added to one of the i blocks of size pi × pi along the diagonal of Zi Zi.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Journal of Statistical Software                                                             11

<a id="p011-b002"></a>

<!-- p011-b002 -->
k = 1 (i.e., there is only one random-eﬀects term, and Zi = Z), Z Z will be block diag-
onal. These block-diagonal properties allow for more eﬃcient sparse matrix computations
(Section 3.7).

<a id="p011-b003"></a>

<!-- p011-b003 -->
The full random-eﬀects model matrix, Z, is constructed from k ≥ 1 blocks,

<a id="p011-b004"></a>

<!-- p011-b004 -->
Z = Z1 Z2 . . . Zk .                                                          (7)

<a id="p011-b005"></a>

<!-- p011-b005 -->
By transposing Equation 7 and substituting in Equation 6, we may represent the structure
of the transposed random-eﬀects model matrix as follows,

<a id="p011-b006"></a>

<!-- p011-b006 -->
 sample 1 sample 2 . . . sample n 
                 J11 ⊗ X11 J12 ⊗ X12 . . . J1n ⊗ X1n term 1
Z = J21 ⊗ X21 J22 ⊗ X22 . . . J2n ⊗ X2n term 2 .
                 ..                         ..      ...                ..           ..              (8)

<a id="p011-b007"></a>

<!-- p011-b007 -->
.                       .                             .         .

<a id="p011-b008"></a>

<!-- p011-b008 -->
Note that the proportion of elements of Z that are structural zeros is

<a id="p011-b009"></a>

<!-- p011-b009 -->
ki=1 pi( i − 1) . (9)
                                                          i=1 k pi

<a id="p011-b010"></a>

<!-- p011-b010 -->
Therefore, the sparsity of Z increases with the number of grouping factor levels. As the
number of levels is often large in practice, it is essential for speed and eﬃciency to take
account of this sparsity, for example by using sparse matrix methods, when ﬁtting mixed
models (Section 3.7).

<a id="p011-b011"></a>

<!-- p011-b011 -->
Constructing the relative covariance factor

<a id="p011-b012"></a>

<!-- p011-b012 -->
The q × q covariance factor, Λθ, is a block diagonal matrix whose ith diagonal block, Λi, is of

<a id="p011-b013"></a>

<!-- p011-b013 -->
size qi, i = 1, . . . , k. We refer to Λi as the term-wise relative covariance factor. Furthermore,

<a id="p011-b014"></a>

<!-- p011-b014 -->
Λi is a homogeneous block diagonal matrix with each of the i lower-triangular blocks on

<a id="p011-b015"></a>

<!-- p011-b015 -->
the diagonal being a copy of a pi × pi lower-triangular template matrix, Ti. The covariance

<a id="p011-b016"></a>

<!-- p011-b016 -->
parameter vector, θ, of length mi =        pi+1  ,  consists  of  the    elements  in   the  lower  triangle  of
                                             2

<a id="p011-b017"></a>

<!-- p011-b017 -->
Ti, i = 1, . . . , k. To provide a unique representation we require that the diagonal elements of

<a id="p011-b018"></a>

<!-- p011-b018 -->
the Ti, i = 1, . . . , k be non-negative.

<a id="p011-b019"></a>

<!-- p011-b019 -->
The template, Ti, can be constructed from the number pi alone. In R code we denote pi as
nc. For example, if we set nc <- 3, we could create the template for term i as

<a id="p011-b020"></a>

<!-- p011-b020 -->
R> (rowIndices <- rep(1:nc, 1:nc))

<a id="p011-b021"></a>

<!-- p011-b021 -->
[1] 1 2 2 3 3 3

<a id="p011-b022"></a>

<!-- p011-b022 -->
R> (colIndices <- sequence(1:nc))

<a id="p011-b023"></a>

<!-- p011-b023 -->
[1] 1 1 2 1 2 3

<a id="p011-b024"></a>

<!-- p011-b024 -->
R> (template <- sparseMatrix(rowIndices, colIndices,
+ x = 1 * (rowIndices == colIndices)))

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12  Linear Mixed Models with lme4

<a id="p012-b002"></a>

<!-- p012-b002 -->
3 x 3 sparse Matrix of class "dgCMatrix"

<a id="p012-b003"></a>

<!-- p012-b003 -->
[1,] 1 . .
[2,] 0 1 .
[3,] 0 0 1

<a id="p012-b004"></a>

<!-- p012-b004 -->
Note that the rowIndices and colIndices ﬁll the entire lower triangle, which contains the
initial values of the covariance parameter vector, θ,

<a id="p012-b005"></a>

<!-- p012-b005 -->
R> (theta <- template@x)

<a id="p012-b006"></a>

<!-- p012-b006 -->
[1] 1 0 0 1 0 1

<a id="p012-b007"></a>

<!-- p012-b007 -->
(because the @x slot of the sparse matrix template is a numeric vector containing the nonzero
elements). This template contains three types of elements: structural zeros (denoted by .), oﬀ-
diagonal covariance parameters (initialized at 0), and diagonal variance parameters (initialized
at 1). The next step in the construction of the relative covariance factor is to repeat the
template once for each level of the grouping factor to construct a sparse block diagonal
matrix. For example, if we set the number of levels, i, to two, nl <- 2, we could create the
transposed term-wise relative covariance factor, Λi , using the .bdiag function in the Matrix
package,

<a id="p012-b008"></a>

<!-- p012-b008 -->
R> (Lambdati <- .bdiag(rep(list(t(template)), nl)))

<a id="p012-b009"></a>

<!-- p012-b009 -->
6 x 6 sparse Matrix of class "dgTMatrix"

<a id="p012-b010"></a>

<!-- p012-b010 -->
[1,] 1 0 0 . . .
[2,] . 1 0 . . .
[3,] . . 1 . . .
[4,] . . . 1 0 0
[5,] . . . . 1 0
[6,] . . . . . 1

<a id="p012-b011"></a>

<!-- p012-b011 -->
For a model with a single random-eﬀects term, Λ would be the initial transposed relative
covariance factor Λθ itself.
The transposed relative covariance factor, Λθ , that arises from parsing the formula and data
is set at the initial value of the covariance parameters, θ. However, during model ﬁtting, it
needs to be updated to a new θ value at each iteration. This is achieved by constructing
a vector of indices, Lind, that identiﬁes which elements of theta should be placed in which
elements of Lambdat,

<a id="p012-b012"></a>

<!-- p012-b012 -->
R> LindTemplate <- rowIndices + nc * (colIndices - 1) - choose(colIndices, 2)
R> (Lind <- rep(LindTemplate, nl))

<a id="p012-b013"></a>

<!-- p012-b013 -->
[1] 1 2 4 3 5 6 1 2 4 3 5 6

<a id="p012-b014"></a>

<!-- p012-b014 -->
For example, if we randomly generate a new value for theta,

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Journal of Statistical Software                                                                 13

<a id="p013-b002"></a>

<!-- p013-b002 -->
R> thetanew <- round(runif(length(theta)), 1)
we may update Lambdat as follows,
R> Lambdati@x <- thetanew[Lind]
Section 3.6 describes the process of updating the relative covariance factor in more detail.

<a id="p013-b003"></a>

<!-- p013-b003 -->
3. Objective function module

<a id="p013-b004"></a>

<!-- p013-b004 -->
3.1. Model reformulation for improved computational stability

<a id="p013-b005"></a>

<!-- p013-b005 -->
In our initial formulation of the linear mixed model (Equations 2, 3, and 4), the covari-

<a id="p013-b006"></a>

<!-- p013-b006 -->
ance parameter vector, θ, appears only in the marginal distribution of the random eﬀects

<a id="p013-b007"></a>

<!-- p013-b007 -->
(Equation 3). However, from the perspective of computational stability and eﬃciency, it is

<a id="p013-b008"></a>

<!-- p013-b008 -->
advantageous to reformulate the model such that θ appears only in the conditional distribu-

<a id="p013-b009"></a>

<!-- p013-b009 -->
tion for the response vector given the random eﬀects. Such a reformulation allows us to work

<a id="p013-b010"></a>

<!-- p013-b010 -->
with singular covariance matrices, which regularly arise in practice (e.g., during intermediate

<a id="p013-b011"></a>

<!-- p013-b011 -->
steps of the nonlinear optimizer, Section 4).

<a id="p013-b012"></a>

<!-- p013-b012 -->
The reformulation is made by deﬁning a spherical4 random-eﬀects variable, U, with distribu-

<a id="p013-b013"></a>

<!-- p013-b013 -->
tion

<a id="p013-b014"></a>

<!-- p013-b014 -->
U ∼ N (0, σ2Iq).                 (10)

<a id="p013-b015"></a>

<!-- p013-b015 -->
If we set

<a id="p013-b016"></a>

<!-- p013-b016 -->
B = ΛθU ,                        (11)

<a id="p013-b017"></a>

<!-- p013-b017 -->
then B will have the desired N (0, Σθ) distribution (Equation 3). Although it may seem more
natural to deﬁne U in terms of B we must write the relationship as in Equation 11 to allow
for singular Λθ. The conditional distribution (Equation 2) of the response vector given the
random eﬀects may now be reformulated as

<a id="p013-b018"></a>

<!-- p013-b018 -->
(Y|U = u) ∼ N (µY|U=u, σ2W −1),                     (12)

<a id="p013-b019"></a>

<!-- p013-b019 -->
where

<a id="p013-b020"></a>

<!-- p013-b020 -->
µY|U=u = Xβ + ZΛθu + o                              (13)

<a id="p013-b021"></a>

<!-- p013-b021 -->
is a vector of linear predictors, which can be interpreted as a conditional mean (or mode).

<a id="p013-b022"></a>

<!-- p013-b022 -->
Similarly, we also deﬁne µU|Y=yobs as the conditional mean (or mode) of the spherical random
eﬀects given the observed value of the response vector. Note also that we use the u symbol

<a id="p013-b023"></a>

<!-- p013-b023 -->
throughout to represent a speciﬁc value of the random variable, U.

<a id="p013-b024"></a>

<!-- p013-b024 -->
3.2. Penalized least squares

<a id="p013-b025"></a>

<!-- p013-b025 -->
Our computational methods for maximum likelihood ﬁtting of the linear mixed model involve
repeated applications of the PLS method. In particular, the PLS problem is to minimize the
penalized weighted residual sum-of-squares,

<a id="p013-b026"></a>

<!-- p013-b026 -->
r2(θ, β, u) = ρ2(θ, β, u) + u 2 ,                   (14)

<a id="p013-b027"></a>

<!-- p013-b027 -->
4N (µ, σ2I) distributions are called “spherical” because contours of the probability density are spheres.

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14                       Linear Mixed Models with lme4

<a id="p014-b002"></a>

<!-- p014-b002 -->
over u , where
        β

<a id="p014-b003"></a>

<!-- p014-b003 -->
ρ2(θ, β, u) = W 1/2 yobs − µY|U=u 2            (15)

<a id="p014-b004"></a>

<!-- p014-b004 -->
is the weighted residual sum-of-squares. This notation makes explicit the fact that r2 and ρ2
both depend on θ, β, and u. The reason for the word “penalized” is that the term, u 2, in
Equation 14 penalizes models with larger magnitude values of u.

<a id="p014-b005"></a>

<!-- p014-b005 -->
In the so-called “pseudo-data” approach we write the penalized weighted residual sum-of-
squares as the squared length of a block matrix equation,

<a id="p014-b006"></a>

<!-- p014-b006 -->
r2(θ, β, u) = W 1/2(yobs − o) − W 1/2ZΛθ W 1/2X u 2 . (16)
                         0           Iq                 0  β

<a id="p014-b007"></a>

<!-- p014-b007 -->
This pseudo-data approach shows that the PLS problem may also be thought of as a standard
least squares problem for an extended response vector, which implies that the minimizing
value, µU|Y=yobs , satisﬁes the normal equations,

<a id="p014-b008"></a>

<!-- p014-b008 -->
βθ

<a id="p014-b009"></a>

<!-- p014-b009 -->
Λθ Z W (yobs − o) = Λθ Z W ZΛθ + I Λθ Z W X µU|Y=yobs ,    (17)
    X W (yobs − o)          X W ZΛθ      X WX              βθ

<a id="p014-b010"></a>

<!-- p014-b010 -->
where µU|Y=yobs is the conditional mean of U given that Y = yobs. Note that this conditional
mean depends on θ, although we do not make this dependency explicit in order to reduce
notational clutter.

<a id="p014-b011"></a>

<!-- p014-b011 -->
The cross-product matrix in Equation 17 can be Cholesky decomposed,

<a id="p014-b012"></a>

<!-- p014-b012 -->
Λθ Z W ZΛθ + I Λθ Z W X = Lθ 0 Lθ RZX . (18)
                X W ZΛθ  X WX        RZX RX 0 RX

<a id="p014-b013"></a>

<!-- p014-b013 -->
We may use this decomposition to rewrite the penalized weighted residual sum-of-squares as
    r2(θ, β, u) = r2(θ) + Lθ (u − µU|Y=yobs ) + RZX (β − βθ) 2 + RX (β − βθ) 2 , (19)

<a id="p014-b014"></a>

<!-- p014-b014 -->
where we have simpliﬁed notation by writing r2(θ, βθ, µU|Y=yobs) as r2(θ). This is an im-
portant expression in the theory underlying lme4. It relates the penalized weighted residual
sum-of-squares, r2(θ, β, u), with its minimum value, r2(θ). This relationship is useful in

<a id="p014-b015"></a>

<!-- p014-b015 -->
the next section where we integrate over the random eﬀects, which is required for maximum

<a id="p014-b016"></a>

<!-- p014-b016 -->
likelihood estimation.

<a id="p014-b017"></a>

<!-- p014-b017 -->
3.3. Probability densities

<a id="p014-b018"></a>

<!-- p014-b018 -->
The residual sums-of-squares discussed in the previous section can be used to express various
probability densities, which are required for maximum likelihood estimation of the linear

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
Journal of Statistical Software                                       15

<a id="p015-b002"></a>

<!-- p015-b002 -->
mixed model5,

<a id="p015-b003"></a>

<!-- p015-b003 -->
|W |1/2        −ρ2(θ, β, u)
               fY|U (yobs|u) =         2 n/2 exp                          ,                       (20)
                                      (2πσ )              2σ  2

<a id="p015-b004"></a>

<!-- p015-b004 -->
fU (u) =   12 q/2 exp  − u2                                           (21)
                                                          2,
                                      (2πσ )          2σ

<a id="p015-b005"></a>

<!-- p015-b005 -->
fY,U (yobs, u) =        |W |1/2         −r2(θ, β, u)
                                       2 (n+q)/2 exp                             ,                (22)
                                      (2πσ )                     2σ    2

<a id="p015-b006"></a>

<!-- p015-b006 -->
fU|Y (u|yobs) = fY,U (yobs, u) ,                                                   (23)
                                      fY (yobs)

<a id="p015-b007"></a>

<!-- p015-b007 -->
where

<a id="p015-b008"></a>

<!-- p015-b008 -->
fY (yobs) = fY,U (yobs, u)du.                                         (24)

<a id="p015-b009"></a>

<!-- p015-b009 -->
The log-likelihood to be maximized can therefore be expressed as

<a id="p015-b010"></a>

<!-- p015-b010 -->
L(θ, β, σ2|yobs) = log fY (yobs).                                     (25)

<a id="p015-b011"></a>

<!-- p015-b011 -->
The integral in Equation 24 may be more explicitly written as

<a id="p015-b012"></a>

<!-- p015-b012 -->
                                      2
                                                RX (β − βθ) 
               |W |1/2       −r2(θ) −          2σ2 
fY (yobs) =    2 (n+q)/2 exp 
               (2πσ )

<a id="p015-b013"></a>

<!-- p015-b013 -->
                                                   2        (26)

<a id="p015-b014"></a>

<!-- p015-b014 -->
 − Lθ (u − µU|Y=yobs ) + RZX (β − βθ)              
                            exp                                                         du,
                                                          2σ  2

<a id="p015-b015"></a>

<!-- p015-b015 -->
which can be evaluated with the change of variables,

<a id="p015-b016"></a>

<!-- p015-b016 -->
v = Lθ (u − µU|Y=yobs ) + RZX (β − βθ).                                   (27)

<a id="p015-b017"></a>

<!-- p015-b017 -->
The Jacobian determinant of the transformation from u to v is |Lθ|. Therefore we are able
to write the integral as

<a id="p015-b018"></a>

<!-- p015-b018 -->
                                   2

<a id="p015-b019"></a>

<!-- p015-b019 -->
|W |1/2              −r2(θ) − RX (β − βθ) 
               fY (yobs) =  2 (n+q)/2 exp                                          
                            (2πσ )                            2σ  2

<a id="p015-b020"></a>

<!-- p015-b020 -->
(28)

<a id="p015-b021"></a>

<!-- p015-b021 -->
exp  − v −1 2
                                                       2 |Lθ| dv,
                                                   2σ

<a id="p015-b022"></a>

<!-- p015-b022 -->
which by the properties of exponential integrands becomes,

<a id="p015-b023"></a>

<!-- p015-b023 -->
                                    2

<a id="p015-b024"></a>

<!-- p015-b024 -->
2 |W |1/2|Lθ|−1  −r2(θ) − RX (β − βθ) 
exp L(θ, β, σ |yobs) = fY (yobs) =        2 n/2 exp                                         . (29)
                                       (2πσ )                                2σ  2

<a id="p015-b025"></a>

<!-- p015-b025 -->
5These expressions only technically hold at the observed value, yobs, of the response vector, Y.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16                          Linear Mixed Models with lme4

<a id="p016-b002"></a>

<!-- p016-b002 -->
3.4. Evaluating and proﬁling the deviance and the REML criterion

<a id="p016-b003"></a>

<!-- p016-b003 -->
We are now in a position to understand why the formulation in Equations 2 and 3 is particu-
larly useful. We are able to explicitly proﬁle β and σ out of the log-likelihood (Equation 25), to
ﬁnd a compact expression for the proﬁled deviance (negative twice the proﬁled log-likelihood)
and the proﬁled REML criterion as a function of the relative covariance parameters, θ, only.
Furthermore these criteria can be evaluated quickly and accurately.

<a id="p016-b004"></a>

<!-- p016-b004 -->
To estimate the parameters, θ, β, and σ2, we minimize negative twice the log-likelihood,
which can be written as

<a id="p016-b005"></a>

<!-- p016-b005 -->
2 r2(θ) RX (β − βθ)              2

<a id="p016-b006"></a>

<!-- p016-b006 -->
−2L(θ, β, σ |yobs) = log2 |Lθ |2  + n log(2πσ ) + 2 +                                .  (30)

<a id="p016-b007"></a>

<!-- p016-b007 -->
|W |                          σ               σ  2

<a id="p016-b008"></a>

<!-- p016-b008 -->
It is very easy to proﬁle out β, because it enters into the ML criterion only through the
ﬁnal term, which is zero if β = βθ, where βθ is found by solving the penalized least-squares
problem in Equation 16. Therefore we can write a partially proﬁled ML criterion as

<a id="p016-b009"></a>

<!-- p016-b009 -->
−2L(θ, σ |yobs) = log2 |Lθ |2                   2 r2(θ)                      (31)
                                               + n log(2πσ ) + 2 .
                                      |W |                        σ

<a id="p016-b010"></a>

<!-- p016-b010 -->
This criterion is only partially proﬁled because it still depends on σ2. Diﬀerentiating this
criterion with respect to σ2 and setting the result equal to zero yields,

<a id="p016-b011"></a>

<!-- p016-b011 -->
n r2(θ)                                               (32)
                                   0= 2 − 4 ,
                                      σθ σθ

<a id="p016-b012"></a>

<!-- p016-b012 -->
which leads to a maximum proﬁled likelihood estimate,

<a id="p016-b013"></a>

<!-- p016-b013 -->
2 r2(θ)                                               (33)
                                      σθ =        .
                                               n

<a id="p016-b014"></a>

<!-- p016-b014 -->
This estimate can be substituted into the partially proﬁled criterion to yield the fully proﬁled

<a id="p016-b015"></a>

<!-- p016-b015 -->
ML criterion,

<a id="p016-b016"></a>

<!-- p016-b016 -->
−2L(θ|yobs) = log    |Lθ |2  + n 1 + log     2πr2(θ)      .                  (34)

<a id="p016-b017"></a>

<!-- p016-b017 -->
|W |                     n

<a id="p016-b018"></a>

<!-- p016-b018 -->
This expression for the proﬁled deviance depends only on θ. Although q, the number of
columns in Z and the size of Σθ, can be very large indeed, the dimension of θ is small,
frequently less than 10. The lme4 package uses generic nonlinear optimizers (Section 4) to
optimize this expression over θ to ﬁnd its maximum likelihood estimate.

<a id="p016-b019"></a>

<!-- p016-b019 -->
The REML criterion

<a id="p016-b020"></a>

<!-- p016-b020 -->
The REML criterion can be obtained by integrating the marginal density for Y with respect
to the ﬁxed eﬀects (Laird and Ware 1982),

<a id="p016-b021"></a>

<!-- p016-b021 -->
                          2

<a id="p016-b022"></a>

<!-- p016-b022 -->
|W |1/2|Lθ|−1     −r2(θ)            − RX (β − βθ) 
    fY (yobs)dβ =   2 n/2 exp                        exp                          dβ,     (35)
                    (2πσ )            2σ    2                     2σ  2

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
Journal of Statistical Software                                     17

<a id="p017-b002"></a>

<!-- p017-b002 -->
which can be evaluated with the change of variables,

<a id="p017-b003"></a>

<!-- p017-b003 -->
v = RX (β − βθ).                             (36)

<a id="p017-b004"></a>

<!-- p017-b004 -->
The Jacobian determinant of the transformation from β to v is |RX |. Therefore we are able
to write the integral as

<a id="p017-b005"></a>

<!-- p017-b005 -->
|W |1/2|Lθ|−1        −r2(θ)       exp  − v −1 2          (37)
fY (yobs)dβ =           2 n/2 exp                                   2 |RX | dv,
                        (2πσ )               2σ  2              2σ

<a id="p017-b006"></a>

<!-- p017-b006 -->
which simpliﬁes to,

<a id="p017-b007"></a>

<!-- p017-b007 -->
|W |1/2|Lθ|−1|RX |−1       −r2(θ)
                     fY (yobs)dβ =          2 (n−p)/2 exp           2.           (38)
                                    (2πσ )                      2σ

<a id="p017-b008"></a>

<!-- p017-b008 -->
Minus twice the log of this integral is the (unproﬁled) REML criterion,

<a id="p017-b009"></a>

<!-- p017-b009 -->
2              |Lθ|2|RX |2                     2 r2(θ)
−2LR(θ, σ |yobs) = log                           + (n − p) log(2πσ ) + 2 .       (39)
                                       |W |                              σ

<a id="p017-b010"></a>

<!-- p017-b010 -->
Note that because β gets integrated out, the REML criterion cannot be used to ﬁnd a point

<a id="p017-b011"></a>

<!-- p017-b011 -->
estimate of β. However, we follow others in using the maximum likelihood estimate, βθ, at
the optimum value of θ = θ. The REML estimate of σ2 is,

<a id="p017-b012"></a>

<!-- p017-b012 -->
2 r2(θ)                                   (40)
                                    σθ =          ,
                                             n−p

<a id="p017-b013"></a>

<!-- p017-b013 -->
which leads to the proﬁled REML criterion,

<a id="p017-b014"></a>

<!-- p017-b014 -->
−2LR(θ|yobs) = log      |Lθ|2|RX |2          + (n − p) 1 + log  2πr2(θ)      .   (41)

<a id="p017-b015"></a>

<!-- p017-b015 -->
|W |                            n−p

<a id="p017-b016"></a>

<!-- p017-b016 -->
3.5. Changes relative to previous formulations

<a id="p017-b017"></a>

<!-- p017-b017 -->
We compare the PLS problem as formulated in Section 3.2 with earlier versions and describe
why we use this version. What have become known as “Henderson’s mixed-model equations”
are given as Equation 6 of Henderson Jr. (1982) and would be expressed as

<a id="p017-b018"></a>

<!-- p017-b018 -->
X X/σ2                  X Z/σ2                   βθ       =    X yobs/σ2         (42)
                                                                         2,
Z X/σ2 Z Z/σ2 + Σ−1                          µB|Y =yobs        Z yobs/σ

<a id="p017-b019"></a>

<!-- p017-b019 -->
in our notation (ignoring weights and oﬀsets, without loss of generality). The matrix written
as R in Henderson Jr. (1982) is σ2In in our formulation of the model.

<a id="p017-b020"></a>

<!-- p017-b020 -->
Bates and DebRoy (2004) modiﬁed the PLS equations to

<a id="p017-b021"></a>

<!-- p017-b021 -->
Z Z+Ω Z X              µB|Y=yobs = X yobs ,                 (43)
                       XZ XX                 βθ           Z yobs

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18            Linear Mixed Models with lme4

<a id="p018-b002"></a>

<!-- p018-b002 -->
where Ωθ = Λθ Λθ −1 = σ2Σ−1 is the relative precision matrix for a given value of θ. They
also showed that the proﬁled log-likelihood can be expressed (on the deviance scale) as

<a id="p018-b003"></a>

<!-- p018-b003 -->
−2L(θ) = log |Z Z + Ω| + n 1 + log 2πr2(θ) . (44)
                 |Ω|                            n

<a id="p018-b004"></a>

<!-- p018-b004 -->
The primary diﬀerence between Equation 42 and Equation 43 is the order of the blocks in the
system matrix. The PLS problem can be solved using a Cholesky factor of the system matrix
with the blocks in either order. The advantage of using the arrangement in Equation 43
is to allow for evaluation of the proﬁled log-likelihood. To evaluate |Z Z + Ω| from the
Cholesky factor that block must be in the upper-left corner, not the lower right. Also, Z is
sparse whereas X is usually dense. It is straightforward to exploit the sparsity of Z Z in the
Cholesky factorization when the block containing this matrix is the ﬁrst block to be factored.
If X X is the ﬁrst block to be factored, it is much more diﬃcult to preserve sparsity.

<a id="p018-b005"></a>

<!-- p018-b005 -->
The main change from the formulation in Bates and DebRoy (2004) to the current formulation
is the use of a relative covariance factor, Λθ, instead of a relative precision matrix, Ωθ, and
solving for the mean of U |Y = yobs instead of the mean of B|Y = yobs. This change improves
stability, because the solution to the PLS problem in Section 3.2 is well-deﬁned when Λθ is
singular whereas the formulation in Equation 43 cannot be used in these cases because Ωθ
does not exist.

<a id="p018-b006"></a>

<!-- p018-b006 -->
It is important to allow for Λθ to be singular because situations where the parameter esti-
mates, θ, produce a singular Λθ do occur in practice. And even if the parameter estimates
do not correspond to a singular Λθ, it may be desirable to evaluate the estimation criterion
at such values during the course of the numerical optimization of the criterion.

<a id="p018-b007"></a>

<!-- p018-b007 -->
Bates and DebRoy (2004) also provided expressions for the gradient of the proﬁled log-
likelihood expressed as Equation 44. These expressions can be translated into the current
formulation. From Equation 34 we can see that (again ignoring weights),

<a id="p018-b008"></a>

<!-- p018-b008 -->
∇ (−2L(θ)) = ∇ log(|Lθ|2) + ∇ n log(r2(θ))

<a id="p018-b009"></a>

<!-- p018-b009 -->
= ∇ log(|Λθ Z ZΛθ + I|) + n ∇r2(θ) /r2(θ)                        (45)

<a id="p018-b010"></a>

<!-- p018-b010 -->
= ∇ log(|Λθ Z ZΛθ + I|) + ∇r2(θ) /(σ2).

<a id="p018-b011"></a>

<!-- p018-b011 -->
The ﬁrst gradient is easy to express but diﬃcult to evaluate for the general model. The
individual elements of this gradient are

<a id="p018-b012"></a>

<!-- p018-b012 -->
                                    
    ∂ log(|Λθ Z ZΛθ + I|) = tr  ∂ Λθ Z ZΛθ
    ∂θi               ∂θi                                                  −1

<a id="p018-b013"></a>

<!-- p018-b013 -->
Λθ Z ZΛθ + I 

<a id="p018-b014"></a>

<!-- p018-b014 -->
(46)

<a id="p018-b015"></a>

<!-- p018-b015 -->
= tr LθLθ −1 Λθ Z Z ∂Λθ + ∂Λθ Z ZΛθ .
                                                   ∂θi ∂θi

<a id="p018-b016"></a>

<!-- p018-b016 -->
The second gradient term can be expressed as a linear function of the residual, with individual
elements of the form

<a id="p018-b017"></a>

<!-- p018-b017 -->
∂r2(θ) = −2u ∂Λθ Z y − ZΛθu − Xβθ , (47)
         ∂θi     ∂θi

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
Journal of Statistical Software                        19

<a id="p019-b002"></a>

<!-- p019-b002 -->
Name/description            Pseudocode Math                  Type
Mapping from covariance     mapping                          function
parameters to relative
covariance factor           y       yobs (Section 1.1)       double vector
Response vector             X       X (Equation 2)           double densea matrix
Fixed-eﬀects model matrix   Zt      Z (Equation 2)
Transposed random-eﬀects                                     double sparse matrix
model matrix                sqrtW
Square-root weights matrix  offset  W 1/2 (Equation 2) double diagonal matrix
Oﬀset
                                    o (Equation 2)           double vector

<a id="p019-b003"></a>

<!-- p019-b003 -->
aIn previous versions of lme4 a sparse X matrix, useful for models with categorical ﬁxed-eﬀect predictors
with many levels, could be speciﬁed; this feature is not currently available.

<a id="p019-b004"></a>

<!-- p019-b004 -->
Table 5: Inputs into a linear mixed model.

<a id="p019-b005"></a>

<!-- p019-b005 -->
using the results of Golub and Pereyra (1973). Although we do not use these results in lme4,
they are used for certain model types in the MixedModels package for Julia and do provide
improved performance.

<a id="p019-b006"></a>

<!-- p019-b006 -->
3.6. Penalized least squares algorithm

<a id="p019-b007"></a>

<!-- p019-b007 -->
For eﬃciency, in lme4 itself, PLS is implemented in compiled C++ code using the Eigen
(Guennebaud, Jacob, and and others 2015) templated C++ package for numerical linear
algebra. Here however, in order to improve readability we describe a version in pure R.
Section 3.7 provides greater detail on the techniques and concepts for computational eﬃciency,
which is important in cases where the nonlinear optimizer (Section 4) requires many iterations.
The PLS algorithm takes a vector of covariance parameters, θ, as inputs and returns the
proﬁled deviance (Equation 34) or the REML criterion (Equation 41). This PLS algorithm
consists of four main steps:

<a id="p019-b008"></a>

<!-- p019-b008 -->
1. Update the relative covariance factor.

<a id="p019-b009"></a>

<!-- p019-b009 -->
2. Solve the normal equations.

<a id="p019-b010"></a>

<!-- p019-b010 -->
3. Update the linear predictor and residuals.

<a id="p019-b011"></a>

<!-- p019-b011 -->
4. Compute and return the proﬁled deviance.

<a id="p019-b012"></a>

<!-- p019-b012 -->
PLS also requires the objects described in Table 5, which deﬁne the structure of the model.
These objects do not get updated during the PLS iterations, and so it is useful to store various
matrix products involving them (Table 6). Table 7 lists the objects that do get updated over
the PLS iterations. The symbols in this table correspond to a version of lme4 that is imple-
mented entirely in R (i.e., no compiled code as in lme4 itself). This implementation is called
lme4pureR and is currently available on Github (https://github.com/lme4/lme4pureR/).

<a id="p019-b013"></a>

<!-- p019-b013 -->
PLS step I: Update relative covariance factor

<a id="p019-b014"></a>

<!-- p019-b014 -->
The ﬁrst step of PLS is to update the relative covariance factor, Λθ, from the current value
of the covariance parameter vector, θ. The updated Λθ is then used to update the random-

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20                           Linear Mixed Models with lme4

<a id="p020-b002"></a>

<!-- p020-b002 -->
Pseudocode  Math
                                         Z W 1/2
                             ZtW         Z W yobs
                             ZtWy        Z WX
                             ZtWX        X WX
                             XtWX        X W yobs
                             XtWy

<a id="p020-b003"></a>

<!-- p020-b003 -->
Table 6: Constant symbols involved in penalized least squares.

<a id="p020-b004"></a>

<!-- p020-b004 -->
Name/description             Pseudocode  Math                  Type
Relative covariance factor   lambda      Λθ (Equation 4)       double sparse lower-
                                                               triangular matrix
Random-eﬀects Cholesky       L           Lθ (Equation 18)      double sparse triangu-
factor                                                         lar matrix
Intermediate vector in the   cu          cu (Equation 48)      double vector
solution of the normal
equations                    RZX         RZX (Equation 18)     double dense matrix
Block in the full Cholesky
factor                       RXtRX       RX RX (Equation 50)   double dense matrix
Cross-product of the
ﬁxed-eﬀects Cholesky factor  beta        β (Equation 2)        double vector
Fixed-eﬀects coeﬃcients      u           u (Section 3.1)       double vector
Spherical conditional modes  b           b (Equation 2)        double vector
Non-spherical conditional
modes                        mu          µY|U=u (Equation 13)  double vector
Linear predictor             wtres       W 1/2(yobs − µ)       double vector
Weighted residuals           pwrss       r2(θ) (Equation 19)   double
Penalized weighted residual
sum-of-squares               logDet      log |Lθ|2             double
Twice the log determinant
random-eﬀects Cholesky
factor

<a id="p020-b005"></a>

<!-- p020-b005 -->
Table 7: Quantities updated during an evaluation of the linear mixed model objective function.

<a id="p020-b006"></a>

<!-- p020-b006 -->
eﬀects Cholesky factor, Lθ (Equation 18). The mapping from the covariance parameters to
the relative covariance factor can take many forms, but in general involves a function that
takes θ into the values of the nonzero elements of Λθ.
If Λθ is stored as an object of class ‘dgCMatrix’ from the Matrix package for R, then we may
update Λθ from θ by,

<a id="p020-b007"></a>

<!-- p020-b007 -->
R> Lambdat@x[] <- mapping(theta)

<a id="p020-b008"></a>

<!-- p020-b008 -->
where mapping is an R function that both accepts and returns a numeric vector. The nonzero
elements of sparse matrix classes in Matrix are stored in a slot called x.
In the current version of lme4 (1.1-10) the mapping from θ to Λθ is represented as an R
integer vector, Lind, of indices, so that

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
Journal of Statistical Software  21

<a id="p021-b002"></a>

<!-- p021-b002 -->
R> mapping <- function(theta) theta[Lind]

<a id="p021-b003"></a>

<!-- p021-b003 -->
The index vector Lind is computed during the model setup and stored in the function’s
environment. Continuing the example from Section 2.3, consider a new value for theta,

<a id="p021-b004"></a>

<!-- p021-b004 -->
R> thetanew <- c(1, -0.1, 2, 0.1, -0.2, 3)

<a id="p021-b005"></a>

<!-- p021-b005 -->
To put these values in the appropriate elements in Lambdati, we use mapping,

<a id="p021-b006"></a>

<!-- p021-b006 -->
R> Lambdati@x[] <- mapping(thetanew)
R> Lambdati

<a id="p021-b007"></a>

<!-- p021-b007 -->
6 x 6 sparse Matrix of class "dgTMatrix"

<a id="p021-b008"></a>

<!-- p021-b008 -->
[1,] 1 -0.1 2.0 . . .
[2,] . 0.1 -0.2 . . .
[3,] . . 3.0 . . .
[4,] . . . 1 -0.1 2.0
[5,] . . . . 0.1 -0.2
[6,] . . . . . 3.0

<a id="p021-b009"></a>

<!-- p021-b009 -->
This Lind approach can be useful for extending the capabilities of lme4 by using the modular
approach to ﬁtting mixed models. For example, Appendix A.1 shows how to use Lind to ﬁt
a model where two random slopes are uncorrelated, but both slopes are correlated with an
intercept.
The mapping from the covariance parameters to the relative covariance factor is treated
diﬀerently in other implementations of the lme4 approach to linear mixed models. At the other
extreme, the ﬂexLambda branch of lme4 and the lme4pureR package provide the capabilities
for a completely general mapping. This added ﬂexibility has the advantage of allowing a
much wider variety of models (e.g., compound symmetry, auto-regression). However, the
disadvantage of this approach is that it becomes possible to ﬁt a much wider variety of ill-
posed models. Finally, if one would like such added ﬂexibility with the current stable version
of lme4, it is always possible to use the modular approach to wrap the Lind-based deviance
function in a general mapping function taking a parameter to be optimized, say φ, into θ.
However, this approach is likely to be ineﬃcient in many cases.
The update method from the Matrix package eﬃciently updates the random-eﬀects Cholesky
factor, Lθ, from a new value of θ and the updated Λθ.

<a id="p021-b010"></a>

<!-- p021-b010 -->
R> L <- update(L, Lambdat %*% ZtW, mult = 1)

<a id="p021-b011"></a>

<!-- p021-b011 -->
The mult = 1 argument corresponds to the addition of the identity matrix to the upper-left
block on the left-hand-side of Equation 18.

<a id="p021-b012"></a>

<!-- p021-b012 -->
PLS step II: Solve normal equations

<a id="p021-b013"></a>

<!-- p021-b013 -->
With the new covariance parameters installed in Λθ, the next step is to solve the normal
equations (Equation 17) for the current estimate of the ﬁxed-eﬀects coeﬃcients, βθ, and the

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22  Linear Mixed Models with lme4

<a id="p022-b002"></a>

<!-- p022-b002 -->
conditional mode, µU|Y=yobs. We solve these equations using a sparse Cholesky factorization
(Equation 18). In a complex model ﬁt to a large data set, the dominant calculation in the
evaluation of the proﬁled deviance (Equation 34) or REML criterion (Equation 41) is this
sparse Cholesky factorization (Equation 18). The factorization is performed in two phases: a
symbolic phase and a numeric phase. The symbolic phase, in which the ﬁll-reducing permu-
tation P is determined along with the positions of the nonzeros in Lθ, does not depend on
the value of θ. It only depends on the positions of the nonzeros in ZΛθ. The numeric phase
uses θ to determine the numeric values of the nonzeros in Lθ. Using this factorization, the
solution proceeds by the following steps,

<a id="p022-b003"></a>

<!-- p022-b003 -->
Lθcu = P Λθ Z W y                                                     (48)

<a id="p022-b004"></a>

<!-- p022-b004 -->
LθRZX = P Λθ Z W X                                                    (49)

<a id="p022-b005"></a>

<!-- p022-b005 -->
RX RX = X W X − RZX RZX                                               (50)

<a id="p022-b006"></a>

<!-- p022-b006 -->
RX RX βθ = X W y − RZX cu                                             (51)

<a id="p022-b007"></a>

<!-- p022-b007 -->
Lθ P u = cu − RZX βθ                                                  (52)

<a id="p022-b008"></a>

<!-- p022-b008 -->
which can be solved using the Matrix package with,

<a id="p022-b009"></a>

<!-- p022-b009 -->
R> cu[] <- as.vector(solve(L, solve(L, Lambdat %*% ZtWy, system = "P"),
+ system = "L"))
R> RZX[] <- as.vector(solve(L, solve(L, Lambdat %*% ZtWX, system = "P"),
+ system = "L"))
R> RXtRX <- as(XtWX - crossprod(RZX), "dpoMatrix")
R> beta[] <- as.vector(solve(RXtRX, XtWy - crossprod(RZX, cu)))
R> u[] <- as.vector(solve(L, solve(L, cu - RZX %*% beta,
+ system = "Lt"), system = "Pt"))

<a id="p022-b010"></a>

<!-- p022-b010 -->
Notice the nested calls to solve. The inner calls of the ﬁrst two assignments determine
and apply the permutation matrix (system = "P"), whereas the outer calls actually solve
the equation (system = "L"). In the assignment to u[], the nesting is reversed in order to
return to the original permutation.

<a id="p022-b011"></a>

<!-- p022-b011 -->
PLS step III: Update linear predictor and residuals

<a id="p022-b012"></a>

<!-- p022-b012 -->
The next step is to compute the linear predictor, µY|U (Equation 13), and the weighted resid-
uals with new values for βθ and µB|Y=yobs. In lme4pureR these quantities can be computed
as

<a id="p022-b013"></a>

<!-- p022-b013 -->
R> b[] <- as.vector(crossprod(Lambdat, u))
R> mu[] <- as.vector(crossprod(Zt, b) + X %*% beta + offset)
R> wtres <- sqrtW * (y - mu)

<a id="p022-b014"></a>

<!-- p022-b014 -->
where b represents the current estimate of µB|Y=yobs.

<a id="p022-b015"></a>

<!-- p022-b015 -->
PLS step IV: Compute proﬁled deviance

<a id="p022-b016"></a>

<!-- p022-b016 -->
Finally, the updated linear predictor and weighted residuals can be used to compute the
proﬁled deviance (or REML criterion), which in lme4pureR proceeds as

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
Journal of Statistical Software  23

<a id="p023-b002"></a>

<!-- p023-b002 -->
R> pwrss <- sum(wtres^2) + sum(u^2)

<a id="p023-b003"></a>

<!-- p023-b003 -->
R> logDet <- 2 * determinant(L, logarithm = TRUE)$modulus

<a id="p023-b004"></a>

<!-- p023-b004 -->
R> if (REML) logDet <- logDet + determinant(RXtRX, logarithm = TRUE)$modulus

<a id="p023-b005"></a>

<!-- p023-b005 -->
R> attributes(logDet) <- NULL

<a id="p023-b006"></a>

<!-- p023-b006 -->
R> profDev <- logDet + degFree * (1 + log(2 * pi * pwrss) - log(degFree))

<a id="p023-b007"></a>

<!-- p023-b007 -->
The proﬁled deviance consists of three components: (1) log-determinant(s) of Cholesky factor-
ization (logDet), (2) the degrees of freedom (degFree), and the penalized weighted residual
sum-of-squares (pwrss).

<a id="p023-b008"></a>

<!-- p023-b008 -->
3.7. Sparse matrix methods

<a id="p023-b009"></a>

<!-- p023-b009 -->
In ﬁtting linear mixed models, an instance of the PLS problem (17) must be solved at each
evaluation of the objective function during the optimization (Section 4) with respect to θ.
Because this operation must be performed many times it is worthwhile considering how to
provide eﬀective evaluation methods for objects and calculations involving the sparse matrices
associated with random-eﬀects terms (Sections 2.3).

<a id="p023-b010"></a>

<!-- p023-b010 -->
The CHOLMOD library of C functions (Chen, Davis, Hager, and Rajamanickam 2008), on
which the sparse matrix capabilities of the Matrix package for R and the sparse Cholesky
factorization in Julia are based, allows for separation of the symbolic and numeric phases.
Thus we perform the symbolic phase as part of establishing the structure representing the
model (Section 2). Furthermore, because CHOLMOD functions allow for updating Lθ directly
from the matrix Λθ Z without actually forming Λθ Z ZΛθ + I we generate and store Z
instead of Z (note that we have ignored the weights matrix, W , for simplicity). We can
update Λθ Z directly from θ without forming Λθ and multiplying two sparse matrices.
Although such a direct approach is used in the MixedModels package for Julia, in lme4 we
ﬁrst update Λθ then form the sparse product Λθ Z . A third alternative, which we employ
in lme4pureR, is to compute and save the cross-products of the model matrices, X and Z,
and the response, y, before starting the iterations. To allow for case weights, we save the
products X W X, X W y, Z W X, Z W y and Z W Z (see Table 6).

<a id="p023-b011"></a>

<!-- p023-b011 -->
We wish to use structures and algorithms that allow us to take a new value of θ and evaluate
the Lθ (Equation 18) eﬃciently. The key to doing so is the special structure of Λθ Z W 1/2.
To understand why this matrix, and not its transpose, is of interest we describe the sparse
matrix structures used in Julia and in the Matrix package for R.

<a id="p023-b012"></a>

<!-- p023-b012 -->
Dense matrices are stored in R and in Julia as a one-dimensional array of contiguous storage
locations addressed in column-major order. This means that elements in the same column
are in adjacent storage locations whereas elements in the same row can be widely separated
in memory. For this reason, algorithms that work column-wise are preferred to those that
work row-wise.

<a id="p023-b013"></a>

<!-- p023-b013 -->
Although a sparse matrix can be stored in a triplet format, where the row position, column
position and element value of the nonzeros are recorded as triplets, the preferred storage
forms for actual computation with sparse matrices are compressed sparse column (CSC) or
compressed sparse row (CSR, Davis 2006, Chapter 2). The CHOLMOD (and, more generally,
the SuiteSparse package of C libraries; Davis et al. 2015) uses the CSC storage format. In
this format the nonzero elements in a column are in adjacent storage locations and access to
all the elements in a column is much easier than access to those in a row (similar to dense

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24  Linear Mixed Models with lme4

<a id="p024-b002"></a>

<!-- p024-b002 -->
matrices stored in column-major order).

<a id="p024-b003"></a>

<!-- p024-b003 -->
The matrices Z and ZΛθ have the property that the number of nonzeros in each row, i=1 k pi,
is constant. For CSC matrices we want consistency in the columns rather than the rows, which
is why we work with Z and Λθ Z rather than their transposes.

<a id="p024-b004"></a>

<!-- p024-b004 -->
An arbitrary m×n sparse matrix in CSC format is expressed as two vectors of indices, the row
indices and the column pointers, and a numeric vector of the nonzero values. The elements
of the row indices and the nonzeros are aligned and are ordered ﬁrst by increasing column
number then by increasing row number within column. The column pointers are a vector of
size n + 1 giving the location of the start of each column in the vectors of row indices and
nonzeros.

<a id="p024-b005"></a>

<!-- p024-b005 -->
4. Nonlinear optimization module

<a id="p024-b006"></a>

<!-- p024-b006 -->
The objective function module produces a function which implements the penalized least
squares algorithm for a particular mixed model. The next step is to optimize this function
over the covariance parameters, θ, which is a nonlinear optimization problem. The lme4
package separates the eﬃcient computational linear algebra required to compute proﬁled
likelihoods and deviances for a given value of θ from the nonlinear optimization algorithms,
which use general-purpose nonlinear optimizers.

<a id="p024-b007"></a>

<!-- p024-b007 -->
One beneﬁt of this separation is that it allows for experimentation with diﬀerent nonlinear
optimizers. Throughout the development of lme4, the default optimizers and control param-
eters have changed in response to feedback from users about both eﬃciency and convergence
properties. lme4 incorporates two built-in optimization choices, an implementation of the
Nelder-Mead simplex algorithm adapted from Steven Johnson’s NLopt C library (Johnson
2014) and a wrapper for Powell’s BOBYQA algorithm, implemented in the minqa package
(Bates, Mullen, Nash, and Varadhan 2014) as a wrapper around Powell’s original Fortran
code (Powell 2009). More generally, lme4 allows any user-speciﬁed optimizer that (1) can
work with an objective function (i.e., does not require a gradient function to be speciﬁed),
(2) allows box constraints on the parameters, and (3) conforms to some simple rules about
argument names and structure of the output. An internal wrapper allows the use of the op-
timx package (Nash and Varadhan 2011), although the only optimizers provided via optimx
that satisfy the constraints above are the nlminb and L-BFGS-B algorithms that are them-
selves wrappers around the versions provided in base R. Several other algorithms from Steven
Johnson’s NLopt package are also available via the nloptr wrapper package (e.g., alternate
implementations of Nelder-Mead and BOBYQA, and Powell’s COBYLA algorithm).

<a id="p024-b008"></a>

<!-- p024-b008 -->
This ﬂexibility assists with diagnosing convergence problems – it is easy to switch among
several algorithms to determine whether the problem lies in a failure of the nonlinear opti-
mization stage, as opposed to a case of model misspeciﬁcation or unidentiﬁability or a problem
with the underlying PLS algorithm. To date we have only observed PLS failures, which arise
if X W X − RZX RZX becomes singular during an evaluation of the objective function, with
badly scaled problems (i.e., problems with continuous predictors that take a very large or
very small numerical range of values).

<a id="p024-b009"></a>

<!-- p024-b009 -->
The requirement for optimizers that can handle box constraints stems from our decision to
parameterize the variance-covariance matrix in a constrained space, in order to allow for
singular ﬁts. In contrast to the approach taken in the nlme package (Pinheiro et al. 2015),

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
Journal of Statistical Software                        25

<a id="p025-b002"></a>

<!-- p025-b002 -->
which goes to some lengths to use an unconstrained variance-covariance parameterization
(the log-Cholesky parameterization; Pinheiro and Bates 1996), we instead use the Cholesky
parameterization but require the elements of θ corresponding to the diagonal elements of the
Cholesky factor to be non-negative. With these constraints, the variance-covariance matrix is
singular if and only if any of the diagonal elements is exactly zero. Singular ﬁts are common
in practical data-analysis situations, especially with small- to medium-sized data sets and
complex variance-covariance models, so being able to ﬁt a singular model is an advantage:
when the best ﬁtting model lies on the boundary of a constrained space, approaches that try
to remove the constraints by ﬁtting parameters on a transformed scale will often give rise
to convergence warnings as the algorithm tries to ﬁnd a maximum on an asymptotically ﬂat
surface (Bolker et al. 2013).

<a id="p025-b003"></a>

<!-- p025-b003 -->
In principle the likelihood surfaces we are trying to optimize over are smooth, but in practice
using gradient information in optimization may or may not be worth the eﬀort. In special
cases, we have a closed-form solution for the gradients (Equations 45–47), but in general
we will have to approximate them by ﬁnite diﬀerences, which is expensive and has limited
accuracy. (We have considered using automatic diﬀerentiation approaches to compute the
gradients more eﬃciently, but this strategy requires a great deal of additional machinery, and
would have drawbacks in terms of memory requirements for large problems.) This is the
primary reason for our switching to derivative-free optimizers such as BOBYQA and Nelder-
Mead in the current version of lme4, although as discussed above derivative-based optimizers
based on ﬁnite diﬀerencing are available as an alternative.

<a id="p025-b004"></a>

<!-- p025-b004 -->
There is most likely further room for improvement in the nonlinear optimization module; for
example, some speed-up could be gained by using parallel implementations of derivative-free
optimizers that evaluated several trial points at once (Klein and Neira 2013). In practice
users most often have optimization diﬃculties with poorly scaled or centered data – we are
working to implement appropriate diagnostic tests and warnings to detect these situations.

<a id="p025-b005"></a>

<!-- p025-b005 -->
5. Output module

<a id="p025-b006"></a>

<!-- p025-b006 -->
Here we describe some of the methods in lme4 for exploring ﬁtted linear mixed models (Ta-
ble 8), which are represented as objects of the S4 class ‘lmerMod’. We begin by describing the
theory underlying these methods (Section 5.1) and then continue the sleepstudy example
introduced in Section 1.2 to illustrate these ideas in practice.

<a id="p025-b007"></a>

<!-- p025-b007 -->
5.1. Theory underlying the output module

<a id="p025-b008"></a>

<!-- p025-b008 -->
Covariance matrix of the ﬁxed-eﬀect coeﬃcients

<a id="p025-b009"></a>

<!-- p025-b009 -->
In the lm function, the variance-covariance matrix of the coeﬃcients is the inverse of the
cross-product of the model matrix, times the residual variance (Chambers 1993). The inverse
cross-product matrix is computed by ﬁrst inverting the upper triangular matrix resulting from
the QR decomposition of the model matrix, and then taking its cross-product,

<a id="p025-b010"></a>

<!-- p025-b010 -->
µU |Y=yobs  = σ2 Lθ     RZX       −1  Lθ           −1
             βˆ              0
Varθ,σ                          RX            RZX   0.         (53)
                                                   RX

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26                           Linear Mixed Models with lme4

<a id="p026-b002"></a>

<!-- p026-b002 -->
Because of normality, the marginal covariance matrix of βˆ is just the lower-right p-by-p block

<a id="p026-b003"></a>

<!-- p026-b003 -->
of Varθ,σ  µU |Y=yobs  . This lower-right block is
                βˆ

<a id="p026-b004"></a>

<!-- p026-b004 -->
Varθ,σ(βˆ) = σ2R−1 X (RX )−1,  (54)

<a id="p026-b005"></a>

<!-- p026-b005 -->
which follows from the Schur complement identity (Horn and Zhang 2005, Theorem 1.2).
This matrix can be extracted from a ﬁtted ‘merMod’ object as

<a id="p026-b006"></a>

<!-- p026-b006 -->
R> RX <- getME(fm1, "RX")
R> sigma2 <- sigma(fm1)^2
R> sigma2 * chol2inv(RX)

<a id="p026-b007"></a>

<!-- p026-b007 -->
[,1]        [,2]

<a id="p026-b008"></a>

<!-- p026-b008 -->
[1,] 46.574573 -1.451097

<a id="p026-b009"></a>

<!-- p026-b009 -->
[2,] -1.451097 2.389463

<a id="p026-b010"></a>

<!-- p026-b010 -->
which could be computed with lme4 as vcov(fm1).

<a id="p026-b011"></a>

<!-- p026-b011 -->
The square-root diagonal of this covariance matrix contains the estimates of the standard
errors of ﬁxed-eﬀects coeﬃcients. These standard errors are used to construct Wald conﬁdence
intervals with confint(., method = "Wald"). Such conﬁdence intervals are approximate,
and depend on the assumption that the likelihood proﬁle of the ﬁxed eﬀects is linear on the
ζ scale.

<a id="p026-b012"></a>

<!-- p026-b012 -->
Proﬁling

<a id="p026-b013"></a>

<!-- p026-b013 -->
The theory of likelihood proﬁles is straightforward: the deviance (or likelihood) proﬁle,
−2Lp(), for a focal model parameter P is the minimum value of the deviance conditioned
on a particular value of P . For each parameter of interest, our goal is to evaluate the de-
viance proﬁle for many points – optimizing over all of the non-focal parameters each time –
over a wide enough range and with high enough resolution to evaluate the shape of the proﬁle
(in particular, whether it is quadratic, which would allow use of Wald conﬁdence intervals and
tests) and to ﬁnd the values of P such that −2Lp(P ) = −2L(P ) + χ2(1 − α), which represent
the proﬁle conﬁdence intervals. While proﬁle conﬁdence intervals rely on the asymptotic dis-
tribution of the minimum deviance, this is a much weaker assumption than the log-quadratic
likelihood surface required by Wald tests.

<a id="p026-b014"></a>

<!-- p026-b014 -->
An additional challenge in proﬁling arises when we want to compute proﬁles for quantities
of interest that are not parameters of our PLS function. We have two problems in using the
deviance function deﬁned above to proﬁle linear mixed models. First, a parameterization of
the random-eﬀects variance-covariance matrix in terms of standard deviations and correla-
tions, or variances and covariances, is much more familiar to users, and much more relevant
as output of a statistical model, than the parameters, θ, of the relative covariance factor –
users are interested in inferences on variances or standard deviations, not on θ. Second, the
ﬁxed-eﬀects coeﬃcients and the residual standard deviation, both of which are also of interest
to users, are proﬁled out (in the sense used above) of the deviance function (Section 3.4), so
we have to ﬁnd a strategy for estimating the deviance for values of β and σ2 other than the
proﬁled values.

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
Journal of Statistical Software  27

<a id="p027-b002"></a>

<!-- p027-b002 -->
To handle the ﬁrst problem we create a new version of the deviance function that ﬁrst takes
a vector of standard deviations (and correlations), and a value of the residual standard devi-
ation, maps them to a θ vector, and then computes the PLS as before; it uses the speciﬁed
residual standard deviation rather than the PLS estimate of the standard deviation (Equa-
tion 33) in the deviance calculation. We compute a proﬁle likelihood for the ﬁxed-eﬀects
parameters, which are proﬁled out of the deviance calculation, by adding an oﬀset to the
linear predictor for the focal element of β. The resulting function is not useful for general
nonlinear optimization – one can easily wander into parameter regimes corresponding to in-
feasible (non-positive semideﬁnite) variance-covariance matrices – but it serves for likelihood
proﬁling, where one focal parameter is varied at a time and the optimization over the other
parameters is likely to start close to an optimum.

<a id="p027-b003"></a>

<!-- p027-b003 -->
In practice, the profile method systematically varies the parameters in a model, assessing
the best possible ﬁt that can be obtained with one parameter ﬁxed at a speciﬁc value and
comparing this ﬁt to the globally optimal ﬁt, which is the original model ﬁt that allowed all
the parameters to vary. The models are compared according to the change in the deviance,
which is the likelihood ratio test statistic. We apply a signed square root transformation
to this statistic and plot the resulting function, which we call the proﬁle zeta function or
ζ, versus the parameter value. The signed aspect of this transformation means that ζ is
positive where the deviation from the parameter estimate is positive and negative otherwise,
leading to a monotonically increasing function which is zero at the global optimum. A ζ
value can be compared to the quantiles of the standard normal distribution. For example,
a 95% proﬁle deviance conﬁdence interval on the parameter consists of the values for which
−1.96 < ζ < 1.96. Because the process of proﬁling a ﬁtted model can be computationally
intensive – it involves reﬁtting the model many times – one should exercise caution with
complex models ﬁt to large data sets.

<a id="p027-b004"></a>

<!-- p027-b004 -->
The standard approach to this computational challenge is to compute ζ at a limited number
of parameter values, and to ﬁll in the gaps by ﬁtting an interpolation spline. Often one is able
to invert the spline to obtain a function from ζ to the focal parameter, which is necessary
in order to construct proﬁle conﬁdence intervals. However, even if the points themselves are
monotonic, it is possible to obtain non-monotonic interpolation curves. In such a case, lme4
falls back to linear interpolation, with a warning.

<a id="p027-b005"></a>

<!-- p027-b005 -->
The last part of the technical speciﬁcation for computing proﬁles is deciding on a strategy
for choosing points to sample. In one way or another one wants to start at the estimated
value for each parameter and work outward either until a constraint is reached (i.e., a value
of 0 for a standard deviation parameter or a value of ±1 for a correlation parameter), or
until a suﬃciently large deviation from the minimum deviance is attained. lme4’s proﬁler
chooses a cutoﬀ φ based on the 1 − αmax critical value of the χ2 distribution with a number
of degrees of freedom equal to the total number of parameters in the model, where αmax is
set to 0.05 by default. The proﬁle computation initially adjusts the focal parameter pi by
an amount = 1.01pˆi from its ML or REML estimate pˆi (or by = 0.001 if pˆi is zero, as
in the case of a singular variance-covariance model). The local slope of the likelihood proﬁle
(ζ(pˆi + ) − ζ(pˆi))/ is used to pick the next point to evaluate, extrapolating the local slope
to ﬁnd a new that would be expected to correspond to the desired step size ∆ζ (equal to
φ/8 by default, so that 16 points would be used to cover the proﬁle in both directions if the
log-likelihood surface were exactly quadratic). Some fail-safe testing is done to ensure that
the step chosen is always positive, and less than a maximum; if a deviance is ever detected

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28  Linear Mixed Models with lme4

<a id="p028-b002"></a>

<!-- p028-b002 -->
that is lower than that of the ML deviance, which can occur if the initial ﬁt was wrong due
to numerical problems, the proﬁler issues an error and stops.

<a id="p028-b003"></a>

<!-- p028-b003 -->
Parametric bootstrapping

<a id="p028-b004"></a>

<!-- p028-b004 -->
To avoid the asymptotic assumptions of the likelihood ratio test, at the cost of greatly in-
creased computation time, one can estimate conﬁdence intervals by parametric bootstrapping
– that is, by simulating data from the ﬁtted model, reﬁtting the model, and extracting the
new estimated parameters (or any other quantities of interest). This task is quite straightfor-
ward, since there is already a simulate method, and a refit function which re-estimates the
(RE)ML parameters for new data, starting from the previous (RE)ML estimates and re-using
the previously computed model structures (including the ﬁll-reducing permutation) for eﬃ-
ciency. The bootMer function is thus a fairly thin wrapper around a simulate/refit loop,
with a small amount of additional logic for parallel computation and error-catching. (Some
of the ideas of bootMer are adapted from merBoot (Sánchez-Espigares and Ocaña 2009), a
more ambitious framework for bootstrapping lme4 model ﬁts which unfortunately seems to
be unavailable at present.)

<a id="p028-b005"></a>

<!-- p028-b005 -->
Conditional variances of random eﬀects

<a id="p028-b006"></a>

<!-- p028-b006 -->
It is useful to clarify that the conditional covariance concept in lme4 is based on a simpliﬁ-
cation of the linear mixed model. In particular, we simplify the model by assuming that the
quantities, β, Λθ, and σ, are known (i.e., set at their estimated values). In fact, the only
way to deﬁne the conditional covariance is at ﬁxed parameter values. Our approximation
here is using the estimated parameter values for the unknown “true” parameter values. In
this simpliﬁed case, U is the only quantity in the statistical model that is both random and
unknown.

<a id="p028-b007"></a>

<!-- p028-b007 -->
Given this simpliﬁed linear mixed model, a standard result in Bayesian linear regression mod-
eling (Gelman et al. 2013) implies that the conditional distribution of the spherical random
eﬀects given the observed response vector is Gaussian,

<a id="p028-b008"></a>

<!-- p028-b008 -->
(U |Y = yobs) ∼ N (µU|Y=yobs , σ2V ),  (55)

<a id="p028-b009"></a>

<!-- p028-b009 -->
where
                             V = Λθ Z W ZΛθ + Iq −1 = L−1 θ L−1 θ (56)

<a id="p028-b010"></a>

<!-- p028-b010 -->
is the unscaled conditional variance and

<a id="p028-b011"></a>

<!-- p028-b011 -->
µU|Y=yobs = V Λθ Z W yobs − o − Xβ     (57)

<a id="p028-b012"></a>

<!-- p028-b012 -->
is the conditional mean/mode. Note that in practice the inverse in Equation 56 does not get
computed directly, but rather an eﬃcient method is used that exploits the sparse structures.

<a id="p028-b013"></a>

<!-- p028-b013 -->
The random-eﬀects coeﬃcient vector, b, is often of greater interest. The conditional covari-
ance matrix of B may be expressed as

<a id="p028-b014"></a>

<!-- p028-b014 -->
σ2ΛθV Λθ . (58)

<a id="p028-b015"></a>

<!-- p028-b015 -->
The hat matrix

<a id="p028-b016"></a>

<!-- p028-b016 -->
The hat matrix, H, is a useful object in linear model diagnostics (Cook and Weisberg 1982).
In general, H relates the observed and ﬁtted response vectors, but we speciﬁcally deﬁne it as

<a id="page-029"></a>

## PDF page 29

<a id="p029-b001"></a>

<!-- p029-b001 -->
Journal of Statistical Software                               29

<a id="p029-b002"></a>

<!-- p029-b002 -->
µY|U=u − o = H (yobs − o) .                            (59)

<a id="p029-b003"></a>

<!-- p029-b003 -->
To ﬁnd H we note that

<a id="p029-b004"></a>

<!-- p029-b004 -->
µY|U=u − o = ZΛ X            µU |Y=yobs .                 (60)
                                                        βθ

<a id="p029-b005"></a>

<!-- p029-b005 -->
Next we get an expression for µU|Y=yobs by solving the normal equations (Equation 17),
                                              βθ

<a id="p029-b006"></a>

<!-- p029-b006 -->
µU|Y=yobs = Lθ     RZX  −1          Lθ   0   −1  Λθ Z

<a id="p029-b007"></a>

<!-- p029-b007 -->
βθ              0  RX               RZX  RX       X        W (yobs − o).  (61)

<a id="p029-b008"></a>

<!-- p029-b008 -->
By the Schur complement identity (Horn and Zhang 2005),

<a id="p029-b009"></a>

<!-- p029-b009 -->
                                  
           Lθ RZX =  −1 Lθ −1 − Lθ −1 RZX RX−1 .
           0 RX                            0            RX−1                     (62)

<a id="p029-b010"></a>

<!-- p029-b010 -->
Therefore, we may write the hat matrix as

<a id="p029-b011"></a>

<!-- p029-b011 -->
H = (CL CL + CR CR),                                   (63)

<a id="p029-b012"></a>

<!-- p029-b012 -->
where

<a id="p029-b013"></a>

<!-- p029-b013 -->
LθCL = Λθ Z W 1/2                                      (64)

<a id="p029-b014"></a>

<!-- p029-b014 -->
and

<a id="p029-b015"></a>

<!-- p029-b015 -->
RX CR = X W 1/2 − RZX CL.                              (65)

<a id="p029-b016"></a>

<!-- p029-b016 -->
The trace of the hat matrix is often used as a measure of the eﬀective degrees of freedom
(e.g., Vaida and Blanchard 2005). Using a relationship between the trace and vec operators,
the trace of H may be expressed as

<a id="p029-b017"></a>

<!-- p029-b017 -->
tr(H) = vec(CL) 2 + vec(CR) 2 .                           (66)

<a id="p029-b018"></a>

<!-- p029-b018 -->
5.2. Using the output module

<a id="p029-b019"></a>

<!-- p029-b019 -->
The user interface for the output module largely consists of a set of methods (Table 8) for
objects of class ‘merMod’, which is the class of objects returned by lmer. In addition to these
methods, the getME function can be used to extract various objects from a ﬁtted mixed model
in lme4. Here we illustrate the use of several of these methods.

<a id="p029-b020"></a>

<!-- p029-b020 -->
Updating ﬁtted mixed models

<a id="p029-b021"></a>

<!-- p029-b021 -->
To illustrate the update method for ‘merMod’ objects we construct a random intercept only
model. This task could be done in several ways, but we choose to ﬁrst remove the random-
eﬀects term (Days | Subject) and add a new term with a random intercept,

<a id="p029-b022"></a>

<!-- p029-b022 -->
R> fm3 <- update(fm1, . ~ . - (Days | Subject) + (1 | Subject))
R> formula(fm3)

<a id="page-030"></a>

## PDF page 30

<a id="p030-b001"></a>

<!-- p030-b001 -->
30            Linear Mixed Models with lme4

<a id="p030-b002"></a>

<!-- p030-b002 -->
Generic       Brief description of return value
anova         Decomposition of ﬁxed-eﬀects contributions
              or model comparison.
as.function   Function returning proﬁled deviance or REML criterion.
coef          Sum of the random and ﬁxed eﬀects for each level.
confint       Conﬁdence intervals on linear mixed-model parameters.
deviance      Minus twice maximum log-likelihood.
              (Use REMLcrit for the REML criterion.)
df.residual   Residual degrees of freedom.
drop1         Drop allowable single terms from the model.
extractAIC    Generalized Akaike information criterion
fitted        Fitted values given conditional modes (Equation 13).
fixef
formula       Estimates of the ﬁxed-eﬀects coeﬃcients, β
logLik        Mixed-model formula of ﬁtted model.
model.frame   Maximum log-likelihood.
model.matrix  Data required to ﬁt the model.
ngrps         Fixed-eﬀects model matrix, X.
nobs          Number of levels in each grouping factor.
plot          Number of observations.
predict       Diagnostic plots for mixed-model ﬁts.
print         Various types of predicted values.
profile       Basic printout of mixed-model objects.
ranef         Proﬁled likelihood over various model parameters.
refit         Conditional modes of the random eﬀects.
refitML       A model (re)ﬁtted to a new set of observations of the response variable.
residuals     A model (re)ﬁtted by maximum likelihood.
sigma         Various types of residual values.
simulate      Residual standard deviation.
summary       Simulated data from a ﬁtted mixed model.
terms         Summary of a mixed model.
update        Terms representation of a mixed model.
VarCorr       An updated model using a revised formula or other arguments.
vcov          Estimated random-eﬀects variances, standard deviations, and correlations.
weights       Covariance matrix of the ﬁxed-eﬀects estimates.
              Prior weights used in model ﬁtting.

<a id="p030-b003"></a>

<!-- p030-b003 -->
Table 8: List of currently available methods for objects of the class ‘merMod’.

<a id="p030-b004"></a>

<!-- p030-b004 -->
Reaction ~ Days + (1 | Subject)

<a id="p030-b005"></a>

<!-- p030-b005 -->
Model summary and associated accessors

<a id="p030-b006"></a>

<!-- p030-b006 -->
The summary method for ‘merMod’ objects provides information about the model ﬁt. Here
we consider the output of summary(fm1) in four steps. The ﬁrst few lines of output indicate
that the model was ﬁtted by REML as well as the value of the REML criterion (Equation 39)
at convergence (which may also be extracted using REMLcrit(fm1)). The beginning of the

<a id="page-031"></a>

## PDF page 31

<a id="p031-b001"></a>

<!-- p031-b001 -->
Journal of Statistical Software                      31

<a id="p031-b002"></a>

<!-- p031-b002 -->
summary also reproduces the model formula and the scaled Pearson residuals,

<a id="p031-b003"></a>

<!-- p031-b003 -->
Linear mixed model fit by REML [ lmerMod ]
Formula: Reaction ~ Days + (Days | Subject)

<a id="p031-b004"></a>

<!-- p031-b004 -->
Data: sleepstudy

<a id="p031-b005"></a>

<!-- p031-b005 -->
REML criterion at convergence: 1743.6

<a id="p031-b006"></a>

<!-- p031-b006 -->
Scaled residuals:

<a id="p031-b007"></a>

<!-- p031-b007 -->
Min         1Q Median         3Q       Max
                        0.4634     5.1793
-3.9536 -0.4634 0.0231

<a id="p031-b008"></a>

<!-- p031-b008 -->
This information may also be obtained using standard accessor functions,

<a id="p031-b009"></a>

<!-- p031-b009 -->
R> formula(fm1)
R> REMLcrit(fm1)
R> quantile(residuals(fm1, "pearson", scaled = TRUE))

<a id="p031-b010"></a>

<!-- p031-b010 -->
The second piece of the summary output provides information regarding the random eﬀects
and residual variation,

<a id="p031-b011"></a>

<!-- p031-b011 -->
Random effects:

<a id="p031-b012"></a>

<!-- p031-b012 -->
Groups Name        Variance Std.Dev. Corr

<a id="p031-b013"></a>

<!-- p031-b013 -->
Subject (Intercept) 612.09 24.740

<a id="p031-b014"></a>

<!-- p031-b014 -->
Days        35.07 5.922 0.07

<a id="p031-b015"></a>

<!-- p031-b015 -->
Residual           654.94 25.592

<a id="p031-b016"></a>

<!-- p031-b016 -->
Number of obs: 180, groups: Subject, 18

<a id="p031-b017"></a>

<!-- p031-b017 -->
which can also be accessed using,

<a id="p031-b018"></a>

<!-- p031-b018 -->
R> print(vc <- VarCorr(fm1), comp = c("Variance", "Std.Dev."))
R> nobs(fm1)
R> ngrps(fm1)
R> sigma(fm1)

<a id="p031-b019"></a>

<!-- p031-b019 -->
The print method for objects returned by VarCorr hides the internal structure of these
‘VarCorr.merMod’ objects. The internal structure of an object of this class is a list of
matrices, one for each random-eﬀects term. The standard deviations and correlation ma-
trices for each term are stored as attributes, stddev and correlation, respectively, of the
variance-covariance matrix, and the residual standard deviation is stored as attribute sc. For
programming use, these objects can be summarized diﬀerently using their as.data.frame
method,

<a id="p031-b020"></a>

<!-- p031-b020 -->
R> as.data.frame(VarCorr(fm1))

<a id="p031-b021"></a>

<!-- p031-b021 -->
grp           var1 var2       vcov     sdcor

<a id="p031-b022"></a>

<!-- p031-b022 -->
1 Subject (Intercept) <NA> 612.089963 24.74045195

<a id="p031-b023"></a>

<!-- p031-b023 -->
2 Subject          Days <NA> 35.071661 5.92213312

<a id="p031-b024"></a>

<!-- p031-b024 -->
3 Subject (Intercept) Days 9.604306 0.06555113

<a id="p031-b025"></a>

<!-- p031-b025 -->
4 Residual         <NA> <NA> 654.941028 25.59181564

<a id="page-032"></a>

## PDF page 32

<a id="p032-b001"></a>

<!-- p032-b001 -->
32                   Linear Mixed Models with lme4

<a id="p032-b002"></a>

<!-- p032-b002 -->
which contains one row for each variance or covariance parameter. The grp column gives
the grouping factor associated with this parameter. The var1 and var2 columns give the
names of the variables associated with the parameter (var2 is <NA> unless it is a covariance
parameter). The vcov column gives the variances and covariances, and the sdcor column
gives these numbers on the standard deviation and correlation scales.

<a id="p032-b003"></a>

<!-- p032-b003 -->
The next chunk of output gives the ﬁxed-eﬀects estimates,

<a id="p032-b004"></a>

<!-- p032-b004 -->
Fixed effects:

<a id="p032-b005"></a>

<!-- p032-b005 -->
Estimate Std. Error t value

<a id="p032-b006"></a>

<!-- p032-b006 -->
(Intercept) 251.405  6.825 36.84

<a id="p032-b007"></a>

<!-- p032-b007 -->
Days  10.467         1.546 6.77

<a id="p032-b008"></a>

<!-- p032-b008 -->
Note that there are no p values. The ﬁxed-eﬀects point estimates may be obtained separately
via fixef(fm1). Conditional modes of the random-eﬀects coeﬃcients can be obtained with
ranef (see Section 5.1 for information on the theory). Finally, we have the correlations
between the ﬁxed-eﬀects estimates

<a id="p032-b009"></a>

<!-- p032-b009 -->
Correlation of Fixed Effects:
       (Intr)

<a id="p032-b010"></a>

<!-- p032-b010 -->
Days -0.138

<a id="p032-b011"></a>

<!-- p032-b011 -->
The full variance-covariance matrix of the ﬁxed-eﬀects estimates can be obtained in the usual
R way with the vcov method (Section 5.1). Alternatively, coef(summary(fm1)) will return
the full ﬁxed-eﬀects parameter table as shown in the summary.

<a id="p032-b012"></a>

<!-- p032-b012 -->
Diagnostic plots

<a id="p032-b013"></a>

<!-- p032-b013 -->
lme4 provides tools for generating most of the standard graphical diagnostic plots (with the
exception of those incorporating inﬂuence measures, e.g., Cook’s distance and leverage plots),
in a way modeled on the diagnostic graphics of nlme (Pinheiro and Bates 2000). In particular,
the familiar plot method in base R for linear models (objects of class ‘lm’) can be used to
create the standard ﬁtted vs. residual plots,

<a id="p032-b014"></a>

<!-- p032-b014 -->
R> plot(fm1, type = c("p", "smooth"))
scale-location plots,

<a id="p032-b015"></a>

<!-- p032-b015 -->
R> plot(fm1, sqrt(abs(resid(.))) ~ fitted(.), type = c("p", "smooth"))
and quantile-quantile plots (from lattice),

<a id="p032-b016"></a>

<!-- p032-b016 -->
R> qqmath(fm1, id = 0.05)

<a id="p032-b017"></a>

<!-- p032-b017 -->
In contrast to the plot method for ‘lm’ objects, these scale-location and Q-Q plots are based
on raw rather than standardized residuals.
In addition to these standard diagnostic plots, which examine the validity of various assump-
tions (linearity, homoscedasticity, normality) at the level of the residuals, one can also use
the dotplot and qqmath methods for the conditional modes (i.e., ‘ranef.mer’ objects gen-
erated by ranef(fit)) to check for interesting patterns and normality in the conditional

<a id="page-033"></a>

## PDF page 33

<a id="p033-b001"></a>

<!-- p033-b001 -->
Journal of Statistical Software                  33

<a id="p033-b002"></a>

<!-- p033-b002 -->
modes. lme4 does not provide inﬂuence diagnostics, but these (and other useful diagnostic
procedures) are available in the dependent packages HLMdiag and inﬂuence.ME (Loy and
Hofmann 2014; Nieuwenhuis, Te Grotenhuis, and Pelzer 2012).

<a id="p033-b003"></a>

<!-- p033-b003 -->
Finally, posterior predictive simulation (Gelman and Hill 2006) is a generally useful diagnostic
tool, adapted from Bayesian methods, for exploring model ﬁt. Users pick some summary
statistic of interest. They then compute the summary statistic for an ensemble of simulations,
and see where the observed data falls within the simulated distribution; if the observed data is
extreme, we might conclude that the model is a poor representation of reality. For example,
using the sleep study ﬁt and choosing the interquartile range of the reaction times as the
summary statistic:

<a id="p033-b004"></a>

<!-- p033-b004 -->
R> iqrvec <- sapply(simulate(fm1, 1000), IQR)
R> obsval <- IQR(sleepstudy$Reaction)
R> post.pred.p <- mean(obsval >= c(obsval, iqrvec))

<a id="p033-b005"></a>

<!-- p033-b005 -->
The (one-tailed) posterior predictive p value of 0.78 indicates that the model represents the
data adequately, at least for this summary statistic. In contrast to the full Bayesian case,
the procedure described here does not allow for the uncertainty in the estimated parameters.
However, it should be a reasonable approximation when the residual variation is large.

<a id="p033-b006"></a>

<!-- p033-b006 -->
Sequential decomposition and model comparison

<a id="p033-b007"></a>

<!-- p033-b007 -->
Objects of class ‘merMod’ have an anova method which returns F statistics corresponding to
the sequential decomposition of the contributions of ﬁxed-eﬀects terms. In order to illustrate
this sequential ANOVA decomposition, we ﬁt a model with orthogonal linear and quadratic
Days terms,

<a id="p033-b008"></a>

<!-- p033-b008 -->
R> fm4 <- lmer(Reaction ~ polyDays[ , 1] + polyDays[ , 2] +
+ (polyDays[ , 1] + polyDays[ , 2] | Subject),
+ within(sleepstudy, polyDays <- poly(Days, 2)))
R> anova(fm4)

<a id="p033-b009"></a>

<!-- p033-b009 -->
Analysis of Variance Table
                      Df Sum Sq Mean Sq F value

<a id="p033-b010"></a>

<!-- p033-b010 -->
polyDays[, 1] 1 23874.5 23874.5 46.0757
polyDays[, 2] 1 340.3 340.3 0.6567

<a id="p033-b011"></a>

<!-- p033-b011 -->
The relative magnitudes of the two sums of squares indicate that the quadratic term explains
much less variation than the linear term. Furthermore, the magnitudes of the two F statistics
strongly suggest signiﬁcance of the linear term, but not the quadratic term. Notice that this
is only an informal assessment of signiﬁcance as there are no p values associated with these
F statistics, an issue discussed in more detail in the next subsection (“Computing p values”,
p. 29).

<a id="p033-b012"></a>

<!-- p033-b012 -->
To understand how these quantities are computed, let Ri contain the rows of RX (Equa-
tion 18) associated with the ith ﬁxed-eﬀects term. Then the sum of squares for term i is

<a id="p033-b013"></a>

<!-- p033-b013 -->
SS i = β Ri Riβ.                                 (67)

<a id="page-034"></a>

## PDF page 34

<a id="p034-b001"></a>

<!-- p034-b001 -->
34                    Linear Mixed Models with lme4

<a id="p034-b002"></a>

<!-- p034-b002 -->
If DF i is the number of columns in Ri, then the F statistic for term i is
                                                    Fi = σ2SS i DF . (68) i

<a id="p034-b003"></a>

<!-- p034-b003 -->
For multiple arguments, the anova method returns model comparison statistics.
R> anova(fm1, fm2, fm3)

<a id="p034-b004"></a>

<!-- p034-b004 -->
refitting model(s) with ML (instead of REML)

<a id="p034-b005"></a>

<!-- p034-b005 -->
Data: sleepstudy      + (1 | Subject)               | Subject))
Models:               + ((1 | Subject) + (0 + Days
fm3: Reaction ~ Days  + (Days | Subject)            Df Pr(>Chisq)
fm2: Reaction ~ Days
fm1: Reaction ~ Days   logLik deviance Chisq Chi    1 8.782e-11
                      -897.04 1794.1
      Df AIC BIC      -876.00 1752.0 42.0754        1  0.8004
fm3 4 1802.1 1814.8   -875.97 1751.9 0.0639
fm2 5 1762.0 1778.0
fm1 6 1763.9 1783.1

<a id="p034-b006"></a>

<!-- p034-b006 -->
The output shows χ2 statistics representing the diﬀerence in deviance between successive
models, as well as p values based on likelihood ratio test comparisons. In this case, the
sequential comparison shows that adding a linear eﬀect of time uncorrelated with the intercept
leads to an enormous and signiﬁcant drop in deviance (∆deviance ≈ 42, p ≈ 10−10), while
the further addition of correlation between the slope and intercept leads to a trivial and non-
signiﬁcant change in deviance (∆deviance ≈ 0.06). For objects of class ‘lmerMod’ the default
behavior is to reﬁt the models with ML if ﬁtted with REML = TRUE, which is necessary in
order to get sensible answers when comparing models that diﬀer in their ﬁxed eﬀects; this
can be controlled via the refit argument.

<a id="p034-b007"></a>

<!-- p034-b007 -->
Computing p values

<a id="p034-b008"></a>

<!-- p034-b008 -->
One of the more controversial design decisions of lme4 has been to omit the output of p values
associated with sequential ANOVA decompositions of ﬁxed eﬀects. The absence of analytical
results for null distributions of parameter estimates in complex situations (e.g., unbalanced
or partially crossed designs) is a long-standing problem in mixed-model inference. While the
null distributions (and the sampling distributions of non-null estimates) are asymptotically
normal, these distributions are not t distributed for ﬁnite size samples – nor are the corre-
sponding null distributions of diﬀerences in scaled deviances F distributed. Thus approximate
methods for computing the approximate degrees of freedom for t distributions, or the denom-
inator degrees of freedom for F statistics (Satterthwaite 1946; Kenward and Roger 1997), are
at best ad hoc solutions.

<a id="p034-b009"></a>

<!-- p034-b009 -->
However, computing ﬁnite-size-corrected p values is sometimes necessary. Therefore, although
the package does not provide them (except via parametric bootstrapping, Section 5.1), we
have provided a help page to guide users in ﬁnding appropriate methods:

<a id="p034-b010"></a>

<!-- p034-b010 -->
R> help("pvalues")

<a id="page-035"></a>

## PDF page 35

<a id="p035-b001"></a>

<!-- p035-b001 -->
Journal of Statistical Software  35

<a id="p035-b002"></a>

<!-- p035-b002 -->
This help page provides pointers to other packages that provide machinery for calculating
p values associated with ‘merMod’ objects. It also suggests framing the inference problem as
a likelihood ratio test, achieved by supplying multiple ‘merMod’ objects to the anova method,
as well as alternatives to p values such as conﬁdence intervals.

<a id="p035-b003"></a>

<!-- p035-b003 -->
Previous versions of lme4 provided the mcmcsamp function, which generated a Markov chain
Monte Carlo sample from the posterior distribution of the parameters (assuming ﬂat priors).
Due to diﬃculty in constructing a version of mcmcsamp that was reliable even in cases where
the estimated random-eﬀects variances were near zero, mcmcsamp has been withdrawn.

<a id="p035-b004"></a>

<!-- p035-b004 -->
Computing conﬁdence intervals

<a id="p035-b005"></a>

<!-- p035-b005 -->
As described above (Section 5.1), lme4 provides conﬁdence intervals (using confint) via
Wald approximations (for ﬁxed-eﬀects parameters only), likelihood proﬁling, or parametric
bootstrapping (the boot.type argument selects the bootstrap conﬁdence interval type).
As is typical for computationally intensive proﬁle conﬁdence intervals in R, the intervals can
be computed either directly from ﬁtted ‘merMod’ objects (in which case proﬁling is done
as an interim step), or from a previously computed likelihood proﬁle (of class ‘thpr’, for
“theta proﬁle”). Parametric bootstrapping conﬁdence intervals use a thin wrapper around
the bootMer function that passes the results to boot.ci from the boot package (Canty and
Ripley 2015; Davison and Hinkley 1997) for conﬁdence interval calculation.

<a id="p035-b006"></a>

<!-- p035-b006 -->
In the running sleep study example, the 95% conﬁdence intervals estimated by all three
methods are quite similar. The largest change is a 26% diﬀerence in conﬁdence interval
widths between proﬁle and parametric bootstrap methods for the correlation between the
intercept and slope random eﬀects ({−0.54,0.98} vs. {−0.48,0.68}).

<a id="p035-b007"></a>

<!-- p035-b007 -->
General proﬁle zeta and related plots

<a id="p035-b008"></a>

<!-- p035-b008 -->
lme4 provides several functions (built on lattice graphics, Sarkar 2008) for plotting the proﬁle
zeta functions (Section 5.1) and other related quantities.

<a id="p035-b009"></a>

<!-- p035-b009 -->
• The proﬁle zeta plot (Figure 2; xyplot) is simply a plot of the proﬁle zeta function
       for each model parameter; linearity of this plot for a given parameter implies that the
       likelihood proﬁle is quadratic (and thus that Wald approximations would be reasonably
       accurate).

<a id="p035-b010"></a>

<!-- p035-b010 -->
• The proﬁle density plot (Figure 3; densityplot) displays an approximation of the
       probability density function of the sampling distribution for each parameter. These
       densities are derived by setting the cumulative distribution function (c.d.f) to be Φ(ζ)
       where Φ is the c.d.f. of the standard normal distribution. This is not quite the same as
       evaluating the distribution of the estimator of the parameter, which for mixed models
       can be very diﬃcult, but it gives a reasonable approximation. If the proﬁle zeta plot is
       linear, then the proﬁle density plot will be Gaussian.

<a id="p035-b011"></a>

<!-- p035-b011 -->
• The proﬁle pairs plot (Figure 4; splom) gives an approximation of the two-dimensional
       proﬁles of pairs of parameters, interpolated from the univariate proﬁles as described in
       Bates and Watts (1988, Chapter 6). The proﬁle pairs plot shows two-dimensional 50%,
       80%, 90%, 95% and 99% marginal conﬁdence regions based on the likelihood ratio, as
       well as the proﬁle traces, which indicate the conditional estimates of each parameter

<a id="page-036"></a>

## PDF page 36

<a id="p036-b001"></a>

<!-- p036-b001 -->
36                              Linear Mixed Models with lme4

<a id="p036-b002"></a>

<!-- p036-b002 -->
σ                              (Intercept)                       Days

<a id="p036-b003"></a>

<!-- p036-b003 -->
2
                                                                                               1
                                                                                               0
                                                                                               −1
                                                                                               −2

<a id="p036-b004"></a>

<!-- p036-b004 -->
ζ       22  24  26      28      30        240  250          260  270 6     8  10       12  14

<a id="p036-b005"></a>

<!-- p036-b005 -->
σ1                                  σ2                           σ3

<a id="p036-b006"></a>

<!-- p036-b006 -->
2
     1
     0
    −1
    −2

<a id="p036-b007"></a>

<!-- p036-b007 -->
20      30      40      −0.5       0.0          0.5         4     6        8   10

<a id="p036-b008"></a>

<!-- p036-b008 -->
Figure 2: Proﬁle zeta plot: xyplot(prof.obj)

<a id="p036-b009"></a>

<!-- p036-b009 -->
for ﬁxed values of the other parameters. While panels above the diagonal show proﬁles
       with respect to the original parameters (with random-eﬀects parameters on the standard
       deviation/correlation scale, as for all proﬁle plots), the panels below the diagonal show
       plots on the (ζi, ζj) scale. The below-diagonal panels allow us to see distortions from an
       elliptical shape due to nonlinearity of the traces, separately from the one-dimensional
       distortions caused by a poor choice of scale for the parameters. The ζ scales provide, in
       some sense, the best possible set of single-parameter transformations for assessing the
       contours. On the ζ scales the extent of a contour on the horizontal axis is exactly the
       same as the extent on the vertical axis and both are centered about zero.

<a id="p036-b010"></a>

<!-- p036-b010 -->
For users who want to build their own graphical displays of the proﬁle, there is a method for
as.data.frame that converts proﬁle (‘thpr’) objects to a more convenient format.

<a id="p036-b011"></a>

<!-- p036-b011 -->
Computing ﬁtted and predicted values; simulating

<a id="p036-b012"></a>

<!-- p036-b012 -->
Because mixed models involve random coeﬃcients, one must always clarify whether predic-
tions should be based on the marginal distribution of the response variable or on the distri-
bution that is conditional on the modes of the random eﬀects (Equation 12). The fitted
method retrieves ﬁtted values that are conditional on all of the modes of the random eﬀects;
the predict method returns the same values by default, but also allows for predictions to be
made conditional on diﬀerent sets of random eﬀects. For example, if the re.form argument
is set to NULL (the default), then the predictions are conditional on all random eﬀects in the
model; if re.form is ~ 0 or NA, then the predictions are made at the population level (all
random-eﬀects values set to zero). In models with multiple random eﬀects, the user can give
re.form as a formula that speciﬁes which random eﬀects are conditioned on.

<a id="p036-b013"></a>

<!-- p036-b013 -->
lme4 also provides a simulate method, which allows similar ﬂexibility in conditioning on

<a id="page-037"></a>

## PDF page 37

<a id="p037-b001"></a>

<!-- p037-b001 -->
Journal of Statistical Software                                                                                              37

<a id="p037-b002"></a>

<!-- p037-b002 -->
σ                                                           (Intercept)                                               Days

<a id="p037-b003"></a>

<!-- p037-b003 -->
density                                                        0.00 0.01 0.02 0.03 0.04 0.05 0.06                             0.00 0.05 0.10 0.15 0.20 0.25

<a id="p037-b004"></a>

<!-- p037-b004 -->
0.00 0.05 0.10 0.15 0.20 0.25  22 24 26 28 30                                                230 240 250 260 270                                       6 8 10 12 14 16

<a id="p037-b005"></a>

<!-- p037-b005 -->
σ1                                                            σ2                                                      σ3

<a id="p037-b006"></a>

<!-- p037-b006 -->
0.00 0.02 0.04 0.06                                            0.0 0.2 0.4 0.6 0.8 1.0 1.2                                    0.0 0.1 0.2 0.3

<a id="p037-b007"></a>

<!-- p037-b007 -->
10  20  30  40        50                                      −0.5  0.0  0.5        1.0                                 4  6  8  10

<a id="p037-b008"></a>

<!-- p037-b008 -->
Figure 3: Proﬁle density plot: densityplot(prof.obj).

<a id="p037-b009"></a>

<!-- p037-b009 -->
random eﬀects; in addition it allows the user to choose (via the use.u argument) between
conditioning on the ﬁtted conditional modes or choosing a new set of simulated condi-
tional modes (zero-mean Normal deviates chosen according to the estimated random-eﬀects
variance-covariance matrices). Finally, the simulate method has a method for ‘formula’
objects, which allows for de novo simulation in the absence of a ﬁtted model. In this case,
the user must specify the random eﬀects (θ), ﬁxed eﬀects (β), and residual standard devia-
tion (σ) parameters via the newparams argument. The standard simulation method (based
on a ‘merMod’ object) is the basis of parametric bootstrapping (Section 5.1) and posterior
predictive simulation (Section 5.2); de novo simulation based on a formula provides a ﬂexible
framework for power analysis.

<a id="p037-b010"></a>

<!-- p037-b010 -->
6. Conclusion

<a id="p037-b011"></a>

<!-- p037-b011 -->
Mixed modeling is an extremely useful but computationally intensive technique. Computa-
tional limitations are especially important because mixed models are commonly applied to
moderately large data sets (104–106 observations). By developing an eﬃcient, general, and
(now) well-documented platform for ﬁtted mixed models in R, we hope to provide both a
practical tool for end users interested in analyzing data and a reusable, modular framework
for downstream developers interested in extending the class of models that can be easily and
eﬃciently analyzed in R.

<a id="p037-b012"></a>

<!-- p037-b012 -->
We have learned much about linear mixed models in the process of developing lme4, both from
our own attempts to develop robust and reliable procedures and from the broad community
of lme4 users; we have attempted to describe many of these lessons here. In moving forward,
our main priorities are (1) to maintain the reference implementation of lme4 on the Compre-

<a id="page-038"></a>

## PDF page 38

<a id="p038-b001"></a>

<!-- p038-b001 -->
38                                        Linear Mixed Models with lme4

<a id="p038-b002"></a>

<!-- p038-b002 -->
16

<a id="p038-b003"></a>

<!-- p038-b003 -->
14

<a id="p038-b004"></a>

<!-- p038-b004 -->
12

<a id="p038-b005"></a>

<!-- p038-b005 -->
10 Days

<a id="p038-b006"></a>

<!-- p038-b006 -->
8

<a id="p038-b007"></a>

<!-- p038-b007 -->
6   0123

<a id="p038-b008"></a>

<!-- p038-b008 -->
270 250260270
                                                                   260

<a id="p038-b009"></a>

<!-- p038-b009 -->
25(I0ntercept)

<a id="p038-b010"></a>

<!-- p038-b010 -->
240
                                                                   230 0 1 2 3

<a id="p038-b011"></a>

<!-- p038-b011 -->
30 26 28 30

<a id="p038-b012"></a>

<!-- p038-b012 -->
28

<a id="p038-b013"></a>

<!-- p038-b013 -->
26 .sigma

<a id="p038-b014"></a>

<!-- p038-b014 -->
24
                                                      22 0 1 2 3

<a id="p038-b015"></a>

<!-- p038-b015 -->
10  8 10

<a id="p038-b016"></a>

<!-- p038-b016 -->
8

<a id="p038-b017"></a>

<!-- p038-b017 -->
.sig03

<a id="p038-b018"></a>

<!-- p038-b018 -->
6

<a id="p038-b019"></a>

<!-- p038-b019 -->
4   0123

<a id="p038-b020"></a>

<!-- p038-b020 -->
1.0
                                 0.5 1.0

<a id="p038-b021"></a>

<!-- p038-b021 -->
0.5

<a id="p038-b022"></a>

<!-- p038-b022 -->
0.0 .sig02

<a id="p038-b023"></a>

<!-- p038-b023 -->
−0.5 0 1 2 3

<a id="p038-b024"></a>

<!-- p038-b024 -->
10 20 30 40 50

<a id="p038-b025"></a>

<!-- p038-b025 -->
.sig01 0

<a id="p038-b026"></a>

<!-- p038-b026 -->
−1
                −2
                −3

<a id="p038-b027"></a>

<!-- p038-b027 -->
Scatter Plot Matrix

<a id="p038-b028"></a>

<!-- p038-b028 -->
Figure 4: Proﬁle pairs plot: splom(prof.obj).

<a id="p038-b029"></a>

<!-- p038-b029 -->
hensive R Archive Network (CRAN), developing relatively few new features; (2) to improve
the ﬂexibility, eﬃciency and scalability of mixed-model analysis across multiple compatible
implementations, including both the MixedModels package for Julia and the experimental
ﬂexLambda branch of lme4.

<a id="p038-b030"></a>

<!-- p038-b030 -->
Acknowledgments

<a id="p038-b031"></a>

<!-- p038-b031 -->
Rune Haubo Christensen, Henrik Singmann, Fabian Scheipl, Vincent Dorie, and Bin Dai
contributed ideas and code to the current version of lme4; the large community of lme4
users has exercised the software, discovered bugs, and made many useful suggestions. Søren
Højsgaard participated in useful discussions and Xi Xia and Christian Zingg exercised the code
and reported problems. We would like to thank the Banﬀ International Research Station for
hosting a working group on lme4, and an NSERC Discovery grant and NSERC postdoctoral
fellowship for funding.

<a id="page-039"></a>

## PDF page 39

<a id="p039-b001"></a>

<!-- p039-b001 -->
Journal of Statistical Software  39

<a id="p039-b002"></a>

<!-- p039-b002 -->
References

<a id="p039-b003"></a>

<!-- p039-b003 -->
Bates D (2015). MixedModels: A Julia Package for Fitting (Statistical) Mixed-Eﬀects Models.
   Julia package version 0.3-22, URL https://github.com/dmbates/MixedModels.jl.

<a id="p039-b004"></a>

<!-- p039-b004 -->
Bates D, Maechler M (2015). Matrix: Sparse and Dense Matrix Classes and Methods. R
   package version 1.2-2, URL http://CRAN.R-project.org/package=Matrix.

<a id="p039-b005"></a>

<!-- p039-b005 -->
Bates D, Maechler M, Bolker B, Walker S (2015). lme4: Linear Mixed-Eﬀects Models Using
   Eigen and S4. R package version 1.1-10, URL http://CRAN.R-project.org/package=
   lme4.

<a id="p039-b006"></a>

<!-- p039-b006 -->
Bates D, Mullen KM, Nash JC, Varadhan R (2014). minqa: Derivative-Free Optimization
   Algorithms by Quadratic Approximation. R package version 1.2.4, URL http://CRAN.
   R-project.org/package=minqa.

<a id="p039-b007"></a>

<!-- p039-b007 -->
Bates D, Walker S (2013). lme4pureR: lme4 in Pure R. R package version 0.1-0, URL
   https://github.com/lme4/lme4pureR.

<a id="p039-b008"></a>

<!-- p039-b008 -->
Bates DM, DebRoy S (2004). “Linear Mixed Models and Penalized Least Squares.” Journal
   of Multivariate Analysis, 91(1), 1–17. doi:10.1016/j.jmva.2004.04.013.

<a id="p039-b009"></a>

<!-- p039-b009 -->
Bates DM, Watts DG (1988). Nonlinear Regression Analysis and Its Applications. John Wiley
   & Sons, Hoboken, NJ. doi:10.1002/9780470316757.

<a id="p039-b010"></a>

<!-- p039-b010 -->
Belenky G, Wesensten NJ, Thorne DR, Thomas ML, Sing HC, Redmond DP, Russo MB,
   Balkin TJ (2003). “Patterns of Performance Degradation and Restoration During Sleep
   Restriction and Subsequent Recovery: A Sleep Dose-Response Study.” Journal of Sleep
   Research, 12(1), 1–12. doi:10.1046/j.1365-2869.2003.00337.x.

<a id="p039-b011"></a>

<!-- p039-b011 -->
Bezanson J, Karpinski S, Shah VB, Edelman A (2012). “Julia: A Fast Dynamic Language for
   Technical Computing.” arXiv:1209.5145 [cs.PL], URL http://arxiv.org/abs/1209.5145.

<a id="p039-b012"></a>

<!-- p039-b012 -->
Bolker BM, Gardner B, Maunder M, Berg CW, Brooks M, Comita L, Crone E, Cubaynes S,
   Davies T, de Valpine P, Ford J, Gimenez O, Kéry M, Kim EJ, Lennert-Cody C, Magnusson
   A, Martell S, Nash J, Nielsen A, Regetz J, Skaug H, Zipkin E (2013). “Strategies for Fitting
   Nonlinear Ecological Models in R, AD Model Builder, and BUGS.” Methods in Ecology and
   Evolution, 4(6), 501–512. doi:10.1111/2041-210x.12044.

<a id="p039-b013"></a>

<!-- p039-b013 -->
Canty A, Ripley B (2015). boot: Bootstrap R (S-PLUS) Functions. R package version 1.3-17,
   URL http://CRAN.R-project.org/package=boot.

<a id="p039-b014"></a>

<!-- p039-b014 -->
Chambers JM (1993). “Linear Models.” In JM Chambers, TJ Hastie (eds.), Statistical Models
   in S, chapter 4, pp. 95–144. Chapman & Hall.

<a id="p039-b015"></a>

<!-- p039-b015 -->
Chen Y, Davis TA, Hager WW, Rajamanickam S (2008). “Algorithm 887: CHOLMOD,
   Supernodal Sparse Cholesky Factorization and Update/Downdate.” ACM Transactions on
   Mathematical Software, 35(3), 22:1–22:14. doi:10.1145/1391989.1391995.

<a id="p039-b016"></a>

<!-- p039-b016 -->
Chung Y, Rabe-Hesketh S, Dorie V, Gelman A, Liu J (2013). “A Nondegenerate Penalized
   Likelihood Estimator for Variance Parameters in Multilevel Models.” Psychometrika, 78(4),
   685–709.

<a id="page-040"></a>

## PDF page 40

<a id="p040-b001"></a>

<!-- p040-b001 -->
40  Linear Mixed Models with lme4

<a id="p040-b002"></a>

<!-- p040-b002 -->
Cook RD, Weisberg S (1982). Residuals and Inﬂuence in Regression. Chapman and Hall,
   New York.

<a id="p040-b003"></a>

<!-- p040-b003 -->
Davis T (2006). Direct Methods for Sparse Linear Systems. SIAM, Philadelphia, PA. doi:
   10.1137/1.9780898718881.

<a id="p040-b004"></a>

<!-- p040-b004 -->
Davis TA, et al. (2015). SuiteSparse: A Suite of Sparse Matrix Software. Version 4.4-5, URL
   http://www.suitesparse.com/.

<a id="p040-b005"></a>

<!-- p040-b005 -->
Davison AC, Hinkley DV (1997). Bootstrap Methods and Their Applications. Cambridge
   University Press, Cambridge, England.

<a id="p040-b006"></a>

<!-- p040-b006 -->
Doran H, Bates D, Bliese P, Dowling M (2007). “Estimating the Multilevel Rasch Model:
   With the lme4 Package.” Journal of Statistical Software, 20(2), 1–18. doi:10.18637/jss.
   v020.i02.

<a id="p040-b007"></a>

<!-- p040-b007 -->
Dorie V (2015). blme: Bayesian Linear Mixed-Eﬀects Models. R package version 1.0-4, URL
   http://CRAN.R-project.org/package=blme.

<a id="p040-b008"></a>

<!-- p040-b008 -->
Efron B, Morris C (1977). “Stein’s Paradox in Statistics.” Scientiﬁc American, 236, 119–127.
   doi:10.1038/scientificamerican0577-119.

<a id="p040-b009"></a>

<!-- p040-b009 -->
Gelman A (2005). “Analysis of Variance – Why It Is More Important than Ever.” The Annals
   of Statistics, 33(1), 1–53. doi:10.1214/009053604000001048.

<a id="p040-b010"></a>

<!-- p040-b010 -->
Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB (2013). Bayesian Data
   Analysis. CRC Press.

<a id="p040-b011"></a>

<!-- p040-b011 -->
Gelman A, Hill J (2006). Data Analysis Using Regression and Multilevel/Hierarchical Models.
   Cambridge University Press, Cambridge, England.

<a id="p040-b012"></a>

<!-- p040-b012 -->
Golub GH, Pereyra V (1973). “The Diﬀerentiation of Pseudo-Inverses and Nonlinear Least
   Squares Problems Whose Variables Separate.” SIAM Journal on Numerical Analysis, 10(2),
   413–432. doi:10.1137/0710036.

<a id="p040-b013"></a>

<!-- p040-b013 -->
Guennebaud G, Jacob B, and others (2015). Eigen3. URL http://eigen.tuxfamily.org/.

<a id="p040-b014"></a>

<!-- p040-b014 -->
Henderson Jr CR (1982). “Analysis of Covariance in the Mixed Model: Higher-Level, Nonho-
   mogeneous, and Random Regressions.” Biometrics, 38(3), 623–640. doi:10.2307/2530044.

<a id="p040-b015"></a>

<!-- p040-b015 -->
Horn RA, Zhang F (2005). “Basic Properties of the Schur Complement.” In F Zhang (ed.), The
   Schur Complement and Its Applications, volume 4 of Numerical Methods and Algorithms,
   pp. 17–46. Springer-Verlag. doi:10.1007/0-387-24273-2_2.

<a id="p040-b016"></a>

<!-- p040-b016 -->
Johnson SG (2014). “The NLopt Nonlinear-Optimization Package.”  URL http://
   ab-initio.mit.edu/nlopt.

<a id="p040-b017"></a>

<!-- p040-b017 -->
Kenward MG, Roger JH (1997). “Small Sample Inference for Fixed Eﬀects from Restricted
   Maximum Likelihood.” Biometrics, 53(3), 983–997. doi:10.2307/2533558.

<a id="p040-b018"></a>

<!-- p040-b018 -->
Khatri CG, Rao CR (1968). “Solutions to Some Functional Equations and Their Applications
   to Characterization of Probability Distributions.” Sankhy¯a: The Indian Journal of Statistics
   A, 30(2), 167–180.

<a id="page-041"></a>

## PDF page 41

<a id="p041-b001"></a>

<!-- p041-b001 -->
Journal of Statistical Software  41

<a id="p041-b002"></a>

<!-- p041-b002 -->
Klein K, Neira J (2013). “Nelder-Mead Simplex Optimization Routine for Large-Scale Prob-
   lems: A Distributed Memory Implementation.” Computational Economics, 43(4), 447–461.
   doi:10.1007/s10614-013-9377-8.

<a id="p041-b003"></a>

<!-- p041-b003 -->
Laird NM, Ware JH (1982). “Random-Eﬀects Models for Longitudinal Data.” Biometrics,
   38(4), 963–974. doi:10.2307/2529876.

<a id="p041-b004"></a>

<!-- p041-b004 -->
Loy A, Hofmann H (2014). “HLMdiag: A Suite of Diagnostics for Hierarchical Linear Models
   in R.” Journal of Statistical Software, 56(5), 1–28. doi:10.18637/jss.v056.i05.

<a id="p041-b005"></a>

<!-- p041-b005 -->
Nash JC, Varadhan R (2011). “Unifying Optimization Algorithms to Aid Software System
   Users: optimx for R.” Journal of Statistical Software, 43(9), 1–14. doi:10.18637/jss.
   v043.i09.

<a id="p041-b006"></a>

<!-- p041-b006 -->
Nieuwenhuis R, Te Grotenhuis M, Pelzer B (2012). “Inﬂuence.ME: Tools for Detecting Inﬂu-
   ential Data in Mixed Eﬀects Models.” The R Journal, 4(2), 38–47.

<a id="p041-b007"></a>

<!-- p041-b007 -->
Pinheiro J, Bates D, DebRoy S, Sarkar D, R Core Team (2015). nlme: Linear and Nonlinear
   Mixed Eﬀects Models. R package version 3.1-122, URL http://CRAN.R-project.org/
   package=nlme.

<a id="p041-b008"></a>

<!-- p041-b008 -->
Pinheiro JC, Bates DM (1996). “Unconstrained Parametrizations for Variance-Covariance
   Matrices.” Statistics and Computing, 6(3), 289–296. doi:10.1007/bf00140873.

<a id="p041-b009"></a>

<!-- p041-b009 -->
Pinheiro JC, Bates DM (2000). Mixed-Eﬀects Models in S and S-PLUS. Springer-Verlag.

<a id="p041-b010"></a>

<!-- p041-b010 -->
Powell MJD (2009). “The BOBYQA Algorithm for Bound Constrained Optimization With-
   out Derivatives.” Technical Report DAMTP 2009/NA06, Centre for Mathematical Sci-
   ences, University of Cambridge, Cambridge, England. URL http://www.damtp.cam.ac.
   uk/user/na/NA_papers/NA2009_06.pdf.

<a id="p041-b011"></a>

<!-- p041-b011 -->
R Core Team (2015). R: A Language and Environment for Statistical Computing. R Founda-
   tion for Statistical Computing, Vienna, Austria. URL http://www.R-project.org/.

<a id="p041-b012"></a>

<!-- p041-b012 -->
Sánchez-Espigares JA, Ocaña J (2009). “An R Implementation of Bootstrap Procedures for
   Mixed Models.” Conference presentation, useR! Accessed 2014-05-25, URL http://www.
   R-project.org/conferences/useR-2009/slides/SanchezEspigares+Ocana.pdf.

<a id="p041-b013"></a>

<!-- p041-b013 -->
Sarkar D (2008). lattice: Multivariate Data Visualization with R. Springer-Verlag, New York.
   URL http://lmdvr.R-Forge.R-project.org.

<a id="p041-b014"></a>

<!-- p041-b014 -->
Satterthwaite FE (1946). “An Approximate Distribution of Estimates of Variance Compo-
   nents.” Biometrics Bulletin, 2(6), 110–114. doi:10.2307/3002019.

<a id="p041-b015"></a>

<!-- p041-b015 -->
Vaida F, Blanchard S (2005). “Conditional Akaike Information for Mixed-Eﬀects Models.”
   Biometrika, 92(2), 351–370. doi:10.1093/biomet/92.2.351.

<a id="p041-b016"></a>

<!-- p041-b016 -->
Wood S, Scheipl F (2014). gamm4: Generalized Additive Mixed Models Using mgcv and lme4.
   R package version 0.2-3, URL http://CRAN.R-project.org/package=gamm4.

<a id="page-042"></a>

## PDF page 42

<a id="p042-b001"></a>

<!-- p042-b001 -->
42  Linear Mixed Models with lme4

<a id="p042-b002"></a>

<!-- p042-b002 -->
A. Modularization examples

<a id="p042-b003"></a>

<!-- p042-b003 -->
The modularized functions in lme4 allow for ﬁner control of the various steps in ﬁtting mixed
models (Table 1). The main advantage of these functions is the ability to extend the class of
models that lmer is capable of ﬁtting. In general there are three steps to this process.

<a id="p042-b004"></a>

<!-- p042-b004 -->
• Construct a mixed-model formula that is similar to the intended model.

<a id="p042-b005"></a>

<!-- p042-b005 -->
• Using the modular functions, hook into and modify the ﬁtting process so that the desired
       model is estimated.

<a id="p042-b006"></a>

<!-- p042-b006 -->
• Use the estimated parameter values to make inferences.

<a id="p042-b007"></a>

<!-- p042-b007 -->
Note that the many tools of the output module become unavailable for suﬃciently extensive
departures from the class of models ﬁtted by lmer. Therefore, this last inference step may
be more involved in the modular approach than with inference from models ﬁtted by lmer.
Here we provide two examples that illustrate this process.

<a id="p042-b008"></a>

<!-- p042-b008 -->
A.1. Zero slope-slope covariance models

<a id="p042-b009"></a>

<!-- p042-b009 -->
Consider the following mixed-model formula,

<a id="p042-b010"></a>

<!-- p042-b010 -->
R> form <- respVar ~ 1 + (explVar1 + explVar2 | groupFac)

<a id="p042-b011"></a>

<!-- p042-b011 -->
in which we have a ﬁxed intercept and two random-eﬀects terms, each with a random slope
and intercept. The lmer function would ﬁt this formula to data by estimating an unstructured
3 × 3 covariance matrix giving the variances and covariances among the intercept and the two
slopes. It is not possible to use the current version of lmer to ﬁt a model with the following
two properties: (1) the slopes are uncorrelated and (2) the intercept is correlated with both
of the slopes. We illustrate the use of the modular functions in lme4 to ﬁt such a model.

<a id="p042-b012"></a>

<!-- p042-b012 -->
Simulate from a zero slope-slope covariance model

<a id="p042-b013"></a>

<!-- p042-b013 -->
We simulate data from such a model using a balanced design with a single grouping factor.
We use lme4’s utilities for constructing a template from the model formula, with which to
conduct these simulations. We simulate a balanced design with 500 levels to the grouping
factor and 20 observations per group,

<a id="p042-b014"></a>

<!-- p042-b014 -->
R> set.seed(1)
R> dat <- mkDataTemplate(form, nGrps = 500, nPerGrp = 20, rfunc = rnorm)
R> head(dat)

<a id="p042-b015"></a>

<!-- p042-b015 -->
groupFac respVar explVar1 explVar2

<a id="p042-b016"></a>

<!-- p042-b016 -->
1   1 -0.6264538 -0.8043316 0.2353485

<a id="p042-b017"></a>

<!-- p042-b017 -->
2   1 0.1836433 -1.0565257 0.2448250

<a id="p042-b018"></a>

<!-- p042-b018 -->
3   1 -0.8356286 -1.0353958 -0.6421869

<a id="p042-b019"></a>

<!-- p042-b019 -->
4   1 1.5952808 -1.1855604 -1.9348085

<a id="p042-b020"></a>

<!-- p042-b020 -->
5   1 0.3295078 -0.5004395 1.0386957

<a id="p042-b021"></a>

<!-- p042-b021 -->
6   1 -0.8204684 -0.5249887 -0.2835501

<a id="page-043"></a>

## PDF page 43

<a id="p043-b001"></a>

<!-- p043-b001 -->
Journal of Statistical Software                                             43

<a id="p043-b002"></a>

<!-- p043-b002 -->
The initial parameters for this model may be obtained using mkParsTemplate.
R> (pars <- mkParsTemplate(form, dat))

<a id="p043-b003"></a>

<!-- p043-b003 -->
$beta
(Intercept)

<a id="p043-b004"></a>

<!-- p043-b004 -->
0

<a id="p043-b005"></a>

<!-- p043-b005 -->
$theta                                         groupFac.explVar1.(Intercept)
              groupFac.(Intercept)                                                         0
                                            1
                                                                  groupFac.explVar1
groupFac.explVar2.(Intercept)                                                              1
                                            0
                                                                  groupFac.explVar2
    groupFac.explVar2.explVar1                                                             1
                                            0

<a id="p043-b006"></a>

<!-- p043-b006 -->
$sigma
[1] 1

<a id="p043-b007"></a>

<!-- p043-b007 -->
We wish to simulate random eﬀects from the following covariance matrix,

<a id="p043-b008"></a>

<!-- p043-b008 -->
R> vc <- matrix(c(1.0, 0.5, 0.5, 0.5, 1.0, 0.0, 0.5, 0.0, 1.0), 3, 3)

<a id="p043-b009"></a>

<!-- p043-b009 -->
Here the intercept is correlated with each of the two slopes, but the slopes are uncorre-
lated. The theta vector that corresponds to this covariance matrix can be computed using
lme4’s facilities for converting between various representations of (co-)variance structures (see
?vcconv).

<a id="p043-b010"></a>

<!-- p043-b010 -->
R> pars$theta[] <- Vv_to_Cv(mlist2vec(vc))

<a id="p043-b011"></a>

<!-- p043-b011 -->
With these new parameters installed, we simulate a response variable.

<a id="p043-b012"></a>

<!-- p043-b012 -->
R> dat$respVar <- simulate(form, newdata = dat, newparams = pars,
+ family = "gaussian")[[1]]

<a id="p043-b013"></a>

<!-- p043-b013 -->
Indeed this data set appears to contain intercept-slope correlations, but not slope-slope cor-
relations, as we see using the lmList function.

<a id="p043-b014"></a>

<!-- p043-b014 -->
R> formLm <- form
R> formLm[[3]] <- findbars(form)[[1]]
R> print(formLm)

<a id="p043-b015"></a>

<!-- p043-b015 -->
respVar ~ explVar1 + explVar2 | groupFac

<a id="p043-b016"></a>

<!-- p043-b016 -->
R> cor(t(sapply(lmList(formLm, dat), coef)))

<a id="p043-b017"></a>

<!-- p043-b017 -->
(Intercept) explVar1 explVar2

<a id="p043-b018"></a>

<!-- p043-b018 -->
(Intercept) 1.0000000 0.52889639 0.42648559

<a id="p043-b019"></a>

<!-- p043-b019 -->
explVar1          0.5288964 1.00000000 0.06094783

<a id="p043-b020"></a>

<!-- p043-b020 -->
explVar2          0.4264856 0.06094783 1.00000000

<a id="page-044"></a>

## PDF page 44

<a id="p044-b001"></a>

<!-- p044-b001 -->
44          Linear Mixed Models with lme4

<a id="p044-b002"></a>

<!-- p044-b002 -->
This lmList function computes ordinary linear models for each level of the grouping factor.
Next we show how to ﬁt a proper mixed model to these data.

<a id="p044-b003"></a>

<!-- p044-b003 -->
Fitting a zero slope-slope covariance model

<a id="p044-b004"></a>

<!-- p044-b004 -->
The main challenge with ﬁtting a zero slope-slope model is the need to ﬁgure out which

<a id="p044-b005"></a>

<!-- p044-b005 -->
Cholesky decompositions correspond to variance-covariance matrices with structural zeros

<a id="p044-b006"></a>

<!-- p044-b006 -->
between the slopes. There are two general approaches to solving this problem. The ﬁrst is to

<a id="p044-b007"></a>

<!-- p044-b007 -->
reorder the rows and columns of the covariance matrix so that the intercept column comes

<a id="p044-b008"></a>

<!-- p044-b008 -->
last. In this case, setting the second component of the covariance parameter vector, θ, to

<a id="p044-b009"></a>

<!-- p044-b009 -->
zero will achieve the desired covariance structure. However, we consider a second approach,

<a id="p044-b010"></a>

<!-- p044-b010 -->
which retains the ordering produced by the lFormula function: (1) intercept, (2) ﬁrst slope,

<a id="p044-b011"></a>

<!-- p044-b011 -->
and (3) second slope. The covariance structure for the random eﬀects in this model is given

<a id="p044-b012"></a>

<!-- p044-b012 -->
by the following covariance matrix and its associated Cholesky decomposition.

<a id="p044-b013"></a>

<!-- p044-b013 -->
                                                     
     σ12 σ12 σ13 θ1 0 0 θ1 θ2 θ3 2     
    σ21 σ2 0  = θ2 θ4 0   0 θ4 θ5                                        (69)

<a id="p044-b014"></a>

<!-- p044-b014 -->
σ31  0  σ2                               θ3 θ5 θ6 0 0 θ6

<a id="p044-b015"></a>

<!-- p044-b015 -->
3

<a id="p044-b016"></a>

<!-- p044-b016 -->
where the σ parameters give the standard deviations and covariances, and the θ parameters
are the elements of the Cholesky decomposition. The key feature of this covariance matrix is
the structural zero indicating no covariance between the two slopes. Therefore, in order to
ensure the structural zero, we must have

<a id="p044-b017"></a>

<!-- p044-b017 -->
θ5 = − θ2θ3 . (70)
                           θ4

<a id="p044-b018"></a>

<!-- p044-b018 -->
To represent this restriction in R we introduce a length ﬁve vector, phi, which we convert
into an appropriate theta vector using the following function.

<a id="p044-b019"></a>

<!-- p044-b019 -->
R> phiToTheta <- function(phi) {
+ theta5 <- -(phi[2] * phi[3])/phi[4]
+ c(phi[1:4], theta5, phi[5])
+}

<a id="p044-b020"></a>

<!-- p044-b020 -->
We may therefore optimize the structured model by optimizing over phi instead of theta.
We begin to construct an appropriate objective function for such an optimization by taking
the ﬁrst two modular steps, resulting in a deviance function of theta.

<a id="p044-b021"></a>

<!-- p044-b021 -->
R> lf <- lFormula(formula = form, data = dat, REML = TRUE)
R> devf <- do.call(mkLmerDevfun, lf)

<a id="p044-b022"></a>

<!-- p044-b022 -->
This deviance function is a function of the unconstrained theta vector, but we require a
deviance function of the constrained phi vector. We therefore construct a wrapper around
the deviance function as follows.

<a id="p044-b023"></a>

<!-- p044-b023 -->
R> devfWrap <- function(phi) devf(phiToTheta(phi))

<a id="p044-b024"></a>

<!-- p044-b024 -->
Finally, we optimize the deviance function,

<a id="page-045"></a>

## PDF page 45

<a id="p045-b001"></a>

<!-- p045-b001 -->
Journal of Statistical Software                              45

<a id="p045-b002"></a>

<!-- p045-b002 -->
R> opt <- bobyqa(par = lf$reTrms$theta[-5], fn = devfWrap,
+ lower = lf$reTrms$lower[-5])

<a id="p045-b003"></a>

<!-- p045-b003 -->
To extract and label the estimated covariance matrix of the random eﬀects, we may use the
conversion functions (?vcconv) and the column names of the random-eﬀects model matrix
(cnms). We construct this estimated matrix and compare it with the true matrix used to
simulate the data.

<a id="p045-b004"></a>

<!-- p045-b004 -->
R> vcEst <- vec2mlist(Cv_to_Vv(phiToTheta(opt$par)))[[1]]
R> dimnames(vcEst) <- rep(lf$reTrms$cnms, 2)
R> round(vcEst, 2)

<a id="p045-b005"></a>

<!-- p045-b005 -->
groupFac

<a id="p045-b006"></a>

<!-- p045-b006 -->
groupFac     (Intercept)     explVar1    explVar2
                                   0.57        0.42
(Intercept)            1.00        1.11        0.00
                                   0.00        0.99
explVar1               0.57

<a id="p045-b007"></a>

<!-- p045-b007 -->
explVar2               0.42

<a id="p045-b008"></a>

<!-- p045-b008 -->
R> vc

<a id="p045-b009"></a>

<!-- p045-b009 -->
[,1] [,2] [,3]
[1,] 1.0 0.5 0.5
[2,] 0.5 1.0 0.0
[3,] 0.5 0.0 1.0

<a id="p045-b010"></a>

<!-- p045-b010 -->
We see that the estimated covariance matrix provides a good estimate of the true matrix.

<a id="p045-b011"></a>

<!-- p045-b011 -->
A.2. Additive models

<a id="p045-b012"></a>

<!-- p045-b012 -->
It is possible to interpret additive models as a particular class of mixed models (Wood and
Scheipl 2014). The main beneﬁt of this approach is that it bypasses the need to select
a smoothness parameter using cross-validation or generalized cross-validation. However, it
is inconvenient to specify additive models using the lme4 formula interface. The gamm4
package wraps the modularized functions of lme4 within a more convenient interface (Wood
and Scheipl 2014). In particular, the strategy involves the following steps:

<a id="p045-b013"></a>

<!-- p045-b013 -->
1. Convert a gamm4 formula into an lme4 formula that approximates the intended model.

<a id="p045-b014"></a>

<!-- p045-b014 -->
2. Parse this formula using lFormula.

<a id="p045-b015"></a>

<!-- p045-b015 -->
3. Modify the resulting transposed random-eﬀects model matrix, Z , so that the intended
       additive model results.

<a id="p045-b016"></a>

<!-- p045-b016 -->
4. Fit the resulting model using the remaining modularized functions (Table 1).

<a id="p045-b017"></a>

<!-- p045-b017 -->
Here we illustrate this general strategy using a simple simulated data set,

<a id="page-046"></a>

## PDF page 46

<a id="p046-b001"></a>

<!-- p046-b001 -->
46                         Linear Mixed Models with lme4

<a id="p046-b002"></a>

<!-- p046-b002 -->
1.0                      q      q                                                        fitted
        0.5                                                                                      generating
        0.0                      q                 q
       −0.5                                                                                                        q
       −1.0                                     q                                                           q
                                                                                                       q
                           q qq
                                    qq q
                                                      q
                                                                     qq
                                    qq q              qq
                                            qq
                                           q                         q

<a id="p046-b003"></a>

<!-- p046-b003 -->
qq       qq    q

<a id="p046-b004"></a>

<!-- p046-b004 -->
q               qq q                q            q              q
                                                                                              q
                        q        q              q     q
                   q                             q
             q                q                       qq q                     q
                                                      q qq     qq

<a id="p046-b005"></a>

<!-- p046-b005 -->
y                                      q          qq q           q               q

<a id="p046-b006"></a>

<!-- p046-b006 -->
q qq q              qqqq         q

<a id="p046-b007"></a>

<!-- p046-b007 -->
qq              q
                                                                        qq
                                                                        qq
                                                               qq
                                                      q                 qq        q

<a id="p046-b008"></a>

<!-- p046-b008 -->
qq           qq q qq

<a id="p046-b009"></a>

<!-- p046-b009 -->
q q qq
                                                                            q qq

<a id="p046-b010"></a>

<!-- p046-b010 -->
q

<a id="p046-b011"></a>

<!-- p046-b011 -->
−2                     −1                   0                        1              2

<a id="p046-b012"></a>

<!-- p046-b012 -->
x

<a id="p046-b013"></a>

<!-- p046-b013 -->
Figure 5: Data and predictions from the generating and ﬁtted model.

<a id="p046-b014"></a>

<!-- p046-b014 -->
R> library("gamm4")
R> library("splines")
R> set.seed(1)
R> n <- 100
R> pSimulation <- 3
R> pStatistical <- 8
R> x <- rnorm(n)
R> Bsimulation <- ns(x, pSimulation)
R> Bstatistical <- ns(x, pStatistical)
R> beta <- rnorm(pSimulation)
R> y <- as.numeric(Bsimulation %*% beta + rnorm(n, sd = 0.3))

<a id="p046-b015"></a>

<!-- p046-b015 -->
where pSimulation is the number of columns in the simulation model matrix and pStatistical
is the number of columns in the statistical model matrix.
We plot the resulting data along with the predictions from the generating model (see Figure 6),

<a id="p046-b016"></a>

<!-- p046-b016 -->
R> par(mar = c(4, 4, 1, 1), las = 1, bty = "l")
R> plot(x, y, las = 1)
R> lines(x[order(x)], (Bsimulation %*% beta)[order(x)])

<a id="p046-b017"></a>

<!-- p046-b017 -->
We now set up an approximate lme4 model formula, and parse it using lFormula,

<a id="p046-b018"></a>

<!-- p046-b018 -->
R> pseudoGroups <- as.factor(rep(1:pStatistical, length = n))
R> parsedFormula <- lFormula(y ~ x + (1 | pseudoGroups))

<a id="p046-b019"></a>

<!-- p046-b019 -->
We now insert a spline basis into the parsedFormula object,

<a id="p046-b020"></a>

<!-- p046-b020 -->
R> parsedFormula$reTrms <- within(parsedFormula$reTrms, {
+ Bt <- t(as.matrix(Bstatistical))[]

<a id="page-047"></a>

## PDF page 47

<a id="p047-b001"></a>

<!-- p047-b001 -->
Journal of Statistical Software                                                      47

<a id="p047-b002"></a>

<!-- p047-b002 -->
1.0                      q      q
                 0.5
                 0.0                      q                 q
                −0.5
                −1.0                                     q

<a id="p047-b003"></a>

<!-- p047-b003 -->
q qq
                                             qq q
                                                               q
                                                                              qq
                                             qq q              qq
                                                     qq
                                                    q                         q

<a id="p047-b004"></a>

<!-- p047-b004 -->
qq       qq    q

<a id="p047-b005"></a>

<!-- p047-b005 -->
q               qq q                q            q              q
                                                                                                       q
                                 q        q              q     q
                            q                             q
                      q                q                       qq q                     q
                                                               q qq     qq

<a id="p047-b006"></a>

<!-- p047-b006 -->
y                                      q          qq q           q               q

<a id="p047-b007"></a>

<!-- p047-b007 -->
q qq q              qqqq         q

<a id="p047-b008"></a>

<!-- p047-b008 -->
qq              q
                                                                                 qq
                                                                                 qq
                                                                        qq                                            q
                                                               q                 qq        q                   q

<a id="p047-b009"></a>

<!-- p047-b009 -->
qq           qq q qq              q

<a id="p047-b010"></a>

<!-- p047-b010 -->
q q qq
                                                                                     q qq

<a id="p047-b011"></a>

<!-- p047-b011 -->
q

<a id="p047-b012"></a>

<!-- p047-b012 -->
−2                     −1                   0                        1              2

<a id="p047-b013"></a>

<!-- p047-b013 -->
x

<a id="p047-b014"></a>

<!-- p047-b014 -->
Figure 6: Data and predictions from the generating model.

<a id="p047-b015"></a>

<!-- p047-b015 -->
+ cnms$pseudoGroups <- "spline"
+ Zt <- as(Bt, class(Zt))
+ })

<a id="p047-b016"></a>

<!-- p047-b016 -->
Finally we continue with the remaining modular steps,

<a id="p047-b017"></a>

<!-- p047-b017 -->
R> devianceFunction <- do.call(mkLmerDevfun, parsedFormula)
R> optimizerOutput <- optimizeLmer(devianceFunction)
R> mSpline <- mkMerMod(rho = environment(devianceFunction),
+ opt = optimizerOutput, reTrms = parsedFormula$reTrms,
+ fr = parsedFormula$fr)
R> mSpline

<a id="p047-b018"></a>

<!-- p047-b018 -->
Linear mixed model fit by REML [ lmerMod ]

<a id="p047-b019"></a>

<!-- p047-b019 -->
REML criterion at convergence: 60.734

<a id="p047-b020"></a>

<!-- p047-b020 -->
Random effects:

<a id="p047-b021"></a>

<!-- p047-b021 -->
Groups          Name Std.Dev.

<a id="p047-b022"></a>

<!-- p047-b022 -->
pseudoGroups spline 0.2930

<a id="p047-b023"></a>

<!-- p047-b023 -->
Residual              0.3001

<a id="p047-b024"></a>

<!-- p047-b024 -->
Number of obs: 100, groups: pseudoGroups, 8

<a id="p047-b025"></a>

<!-- p047-b025 -->
Fixed Effects:

<a id="p047-b026"></a>

<!-- p047-b026 -->
(Intercept)           x

<a id="p047-b027"></a>

<!-- p047-b027 -->
-0.03712         -0.17137

<a id="p047-b028"></a>

<!-- p047-b028 -->
Computing the ﬁtted values of this additive model requires some custom code, and illustrates
the general principle that methods for ‘merMod’ objects constructed from modular ﬁts should
only be used if the user knows what she is doing,

<a id="page-048"></a>

## PDF page 48

<a id="p048-b001"></a>

<!-- p048-b001 -->
48  Linear Mixed Models with lme4

<a id="p048-b002"></a>

<!-- p048-b002 -->
R> xNew <- seq(min(x), max(x), length = 100)
R> newBstatistical <- predict(Bstatistical, xNew)
R> yHat <- cbind(1, xNew) %*% getME(mSpline, "fixef") +
+ newBstatistical %*% getME(mSpline, "u")
R> par(mar = c(4, 4, 1, 1), las = 1, bty = "l")
R> plot(x, y); lines(xNew, yHat)
R> lines(x[order(x)], (Bsimulation %*% beta)[order(x)], lty = 2)
R> legend("topright", bty = "n", c("fitted", "generating"), lty = 1:2,
+ col = 1)

<a id="p048-b003"></a>

<!-- p048-b003 -->
For the resulting plot see Figure 5.

<a id="p048-b004"></a>

<!-- p048-b004 -->
Aﬃliation:                                              http://www.jstatsoft.org/
                                                           http://www.foastat.org/
Douglas Bates
Department of Statistics, University of Wisconsin                 Submitted: 2014-06-30
1300 University Ave.                                               Accepted: 2015-01-23
Madison, WI 53706, United States of America
E-mail: bates@stat.wisc.edu

<a id="p048-b005"></a>

<!-- p048-b005 -->
Martin Mächler
Seminar für Statistik, HG G 16
ETH Zurich
8092 Zurich, Switzerland
E-mail: maechler@stat.math.ethz.ch

<a id="p048-b006"></a>

<!-- p048-b006 -->
Benjamin M. Bolker
Departments of Mathematics & Statistics and Biology
McMaster University
1280 Main Street W
Hamilton, ON L8S 4K1, Canada
E-mail: bolker@mcmaster.ca

<a id="p048-b007"></a>

<!-- p048-b007 -->
Steven C. Walker
Department of Mathematics & Statistics
McMaster University
1280 Main Street W
Hamilton, ON L8S 4K1, Canada
E-mail: scwalker@math.mcmaster.ca

<a id="p048-b008"></a>

<!-- p048-b008 -->
Journal of Statistical Software

<a id="p048-b009"></a>

<!-- p048-b009 -->
published by the Foundation for Open Access Statistics
October 2015, Volume 67, Issue 1
doi:10.18637/jss.v067.i01
