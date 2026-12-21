---
id: "kay2024tidybayes"
title: "tidybayes: Tidy Data and Geoms for Bayesian Models"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/kay2024tidybayes.pdf"
source_sha256: "5c8a4bfccfe83663786336daed8649784fb1b0fe78b4955d768290a7315c706b"
extraction_format: 1
---

# tidybayes: Tidy Data and Geoms for Bayesian Models — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Package ‘tidybayes’

<a id="p001-b002"></a>

<!-- p001-b002 -->
May 8, 2026

<a id="p001-b003"></a>

<!-- p001-b003 -->
Title Tidy Data and 'Geoms' for Bayesian Models
Version 3.0.7
Maintainer Matthew Kay <mjskay@northwestern.edu>
Description

<a id="p001-b004"></a>

<!-- p001-b004 -->
Compose data for and extract, manipulate, and visualize posterior draws from Bayesian models
       ('JAGS', 'Stan', 'rstanarm', 'brms', 'MCMCglmm', 'coda', ...) in a tidy data format. Func-
       tions are provided
       to help extract tidy data frames of draws from Bayesian models and that generate point
       summaries and intervals in a tidy format. In addition, 'ggplot2' 'geoms' and 'stats' are provided for
       common visualization primitives like points with multiple uncertainty intervals, eye plots (inter-
       vals plus
       densities), and fit curves with multiple, arbitrary uncertainty bands.
Depends R (>= 4.0.0)
Imports methods, ggdist (>= 3.0.0), dplyr (>= 1.1.0), tidyr (>=
       1.0.0), ggplot2 (>= 3.3.5), coda, rlang (>= 0.3.0),
       arrayhelpers, tidyselect, tibble, magrittr, posterior (>=
       1.0.1), withr, cli, vctrs
Suggests knitr, testthat, purrr (>= 0.2.3), forcats, vdiffr (>=
       1.0.0), svglite, rstan (>= 2.17.0), rstantools (>= 2.1.0),
       runjags, rjags, jagsUI, rstanarm (>= 2.19.2), emmeans, broom
       (>= 0.4.3), MCMCglmm, bayesplot, modelr, brms (>= 2.16.0),
       cowplot, covr, rmarkdown, ggrepel, bindrcpp, RColorBrewer,
       gganimate, gifski, png, ragg, pkgdown, distributional,
       transformr
License GPL (>= 3)
Language en-US

<a id="p001-b005"></a>

<!-- p001-b005 -->
BugReports https://github.com/mjskay/tidybayes/issues

<a id="p001-b006"></a>

<!-- p001-b006 -->
URL https://mjskay.github.io/tidybayes/,
       https://github.com/mjskay/tidybayes/

<a id="p001-b007"></a>

<!-- p001-b007 -->
VignetteBuilder knitr
RoxygenNote 7.3.2

<a id="p001-b008"></a>

<!-- p001-b008 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2                                                                               Contents

<a id="p002-b002"></a>

<!-- p002-b002 -->
Encoding UTF-8
Collate ``ggdist-curve_interval.R'' ``ggdist-cut_cdf_qi.R''

<a id="p002-b003"></a>

<!-- p002-b003 -->
``ggdist-geom_slabinterval.R'' ``ggdist-geom_dotsinterval.R''
       ``ggdist-geom_interval.R'' ``ggdist-geom_lineribbon.R''
       ``ggdist-geom_pointinterval.R'' ``ggdist-lkjcorr_marginal.R''
       ``ggdist-parse_dist.R'' ``ggdist-scales.R''
       ``ggdist-stat_slabinterval.R'' ``ggdist-stat_dist_slabinterval.R''
       ``ggdist-stat_sample_slabinterval.R''
       ``ggdist-stat_dotsinterval.R'' ``ggdist-stat_pointinterval.R''
       ``ggdist-stat_interval.R'' ``ggdist-stat_lineribbon.R''
       ``ggdist-student_t.R'' ``ggdist-theme_ggdist.R''
       ``ggdist-tidy_format_translators.R'' ``tidybayes-package.R''
       ``add_draws.R'' ``combine_chains.R'' ``compare_levels.R''
       ``compose_data.R'' ``density_bins.R'' ``emmeans_comparison.R''
       ``epred_draws.R'' ``epred_rvars.R'' ``flip_aes.R'' ``gather_draws.R''
       ``gather_emmeans_draws.R'' ``gather_pairs.R'' ``gather_rvars.R''
       ``gather_variables.R'' ``get_variables.R'' ``global_variables.R''
       ``linpred_draws.R'' ``linpred_rvars.R'' ``nest_rvars.R'' ``onAttach.R''
       ``point_interval.R'' ``predict_curve.R'' ``predicted_draws.R''
       ``predicted_rvars.R'' ``recover_types.R'' ``residual_draws.R''
       ``sample_draws.R'' ``spread_draws.R'' ``spread_rvars.R''
       ``summarise_draws.R'' ``testthat.R'' ``tidy_draws.R''
       ``tidybayes-models.R'' ``ungather_draws.R'' ``unspread_draws.R''
       ``util.R'' ``x_at_y.R'' ``deprecated.R''
NeedsCompilation no
Author Matthew Kay [aut, cre],
       Timothy Mastny [ctb]
Repository CRAN
Date/Publication 2024-09-15 06:20:02 UTC

<a id="p002-b004"></a>

<!-- p002-b004 -->
Contents

<a id="p002-b005"></a>

<!-- p002-b005 -->
tidybayes-package . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
           add_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
           add_epred_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
           add_epred_rvars . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
           combine_chains . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21
           compare_levels . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
           compose_data . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25
           data_list . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
           density_bins . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
           emmeans_comparison . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30
           gather_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32
           gather_emmeans_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
           gather_pairs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39
           gather_rvars . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
tidybayes-package                                             3

<a id="p003-b002"></a>

<!-- p003-b002 -->
gather_variables . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44
       get_variables . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46
       nest_rvars . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47
       n_prefix . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48
       predict_curve . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49
       recover_types . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51
       sample_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54
       summarise_draws.grouped_df . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55
       tidybayes-deprecated . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57
       tidybayes-models . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60
       tidy_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61
       ungather_draws . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
       x_at_y . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

<a id="p003-b003"></a>

<!-- p003-b003 -->
Index                                                         67

<a id="p003-b004"></a>

<!-- p003-b004 -->
tidybayes-package  Tidy Data and ’Geoms’ for Bayesian Models

<a id="p003-b005"></a>

<!-- p003-b005 -->
Description

<a id="p003-b006"></a>

<!-- p003-b006 -->
tidybayes is an R package that aims to make it easy to integrate popular Bayesian modeling meth-
     ods into a tidy data + ggplot workflow.

<a id="p003-b007"></a>

<!-- p003-b007 -->
Details

<a id="p003-b008"></a>

<!-- p003-b008 -->
Tidy data frames (one observation per row) are particularly convenient for use in a variety of R
     data manipulation and visualization packages (Wickham 2014). However, when using Bayesian
     modeling functions like JAGS or Stan in R, we often have to translate this data into a form the
     model understands, and then after running the model, translate the resulting sample (or predictions)
     into a more tidy format for use with other R functions. tidybayes aims to simplify these two
     common (often tedious) operations. It also provides a variety of ggplot geometries aimed at making
     the visualization of model output easier.
     For a comprehensive overview of the package, see vignette("tidybayes"). For overviews aimed
     at the rstanarm and brms packages, see vignette("tidy-rstanarm") and vignette("tidy-brms").
     For an overview of the majority of geoms in the ggdist/tidybayes family, see vignette("slabinterval",
     package = "ggdist").
     For a list of supported models, see tidybayes-models.

<a id="p003-b009"></a>

<!-- p003-b009 -->
Author(s)

<a id="p003-b010"></a>

<!-- p003-b010 -->
Maintainer: Matthew Kay <mjskay@northwestern.edu>
     Other contributors:

<a id="p003-b011"></a>

<!-- p003-b011 -->
• Timothy Mastny <tim.mastny@gmail.com> [contributor]

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4                                                                     add_draws

<a id="p004-b002"></a>

<!-- p004-b002 -->
References

<a id="p004-b003"></a>

<!-- p004-b003 -->
Wickham, Hadley. (2014). Tidy data. Journal of Statistical Software, 59(10), 1-23. doi:10.18637/
     jss.v059.i10.

<a id="p004-b004"></a>

<!-- p004-b004 -->
See Also

<a id="p004-b005"></a>

<!-- p004-b005 -->
Useful links:

<a id="p004-b006"></a>

<!-- p004-b006 -->
• https://mjskay.github.io/tidybayes/
         • https://github.com/mjskay/tidybayes/
         • Report bugs at https://github.com/mjskay/tidybayes/issues

<a id="p004-b007"></a>

<!-- p004-b007 -->
add_draws  Add draws to a data frame in tidy format

<a id="p004-b008"></a>

<!-- p004-b008 -->
Description

<a id="p004-b009"></a>

<!-- p004-b009 -->
Add draws from a matrix of draws (usually draws from a predictive distribution) to a data frame
     in tidy format. This is a generic version of add_predicted_draws() that can be used with model
     types that have their own prediction functions that are not yet supported by tidybayes.

<a id="p004-b010"></a>

<!-- p004-b010 -->
Usage
     add_draws(data, draws, value = ".value")

<a id="p004-b011"></a>

<!-- p004-b011 -->
Arguments     Data frame to add draws to, with M rows.
     data     N by M matrix of draws, with M columns corresponding to the M rows in data,
     draws    and N draws in each column.
              The name of the output column; default ".value".
     value

<a id="p004-b012"></a>

<!-- p004-b012 -->
Details

<a id="p004-b013"></a>

<!-- p004-b013 -->
Given a data frame with M rows and an N by M matrix of N draws, adds a .row, .draw, and .value
     column (or another name if value is set) to data, and expands data into a long-format dataframe
     of draws.

<a id="p004-b014"></a>

<!-- p004-b014 -->
add_epred_draws(df, m) is roughly equivalent to add_draws(df, posterior_epred(m, newdata
     = df)), except that add_epred_draws standardizes argument names and values across packages
     and has additional features for some model types (like handling ordinal responses and distributional
     parameters in brms).

<a id="p004-b015"></a>

<!-- p004-b015 -->
add_predicted_draws(df, m) is roughly equivalent to add_draws(df, posterior_predict(m,
     newdata = df)), except that add_predicted_draws standardizes argument names and values across
     packages.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
add_epred_draws                                                                            5

<a id="p005-b002"></a>

<!-- p005-b002 -->
Value

<a id="p005-b003"></a>

<!-- p005-b003 -->
A data frame (actually, a tibble) with a .row column (a factor grouping rows from the input data),
     a .draw column (a unique index corresponding to each draw from the distribution), and a column
     with its name specified by the value argument (default is .value) containing the values of draws
     from draws. The data frame is grouped by all rows in data plus the .row column.

<a id="p005-b004"></a>

<!-- p005-b004 -->
Author(s)
     Matthew Kay

<a id="p005-b005"></a>

<!-- p005-b005 -->
See Also
     add_predicted_draws(), add_draws()

<a id="p005-b006"></a>

<!-- p005-b006 -->
Examples
      ## Not run:

<a id="p005-b007"></a>

<!-- p005-b007 -->
library(ggplot2)
library(dplyr)
library(brms)
library(modelr)

<a id="p005-b008"></a>

<!-- p005-b008 -->
theme_set(theme_light())

<a id="p005-b009"></a>

<!-- p005-b009 -->
m_mpg = brm(mpg ~ hp * cyl, data = mtcars,
   # 1 chain / few iterations just so example runs quickly
   # do not use in practice
   chains = 1, iter = 500)

<a id="p005-b010"></a>

<!-- p005-b010 -->
# plot posterior predictive intervals                                 except
mtcars %>%

<a id="p005-b011"></a>

<!-- p005-b011 -->
group_by(cyl) %>%
   data_grid(hp = seq_range(hp, n = 101)) %>%
   # the line below is roughly equivalent to add_epred_draws(m_mpg),
   # that it does not standardize arguments across model types.
   add_draws(posterior_epred(m_mpg, newdata = .)) %>%
   ggplot(aes(x = hp, y = mpg, color = ordered(cyl))) +
   stat_lineribbon(aes(y = .value), alpha = 0.25) +
   geom_point(data = mtcars) +
   scale_fill_brewer(palette = "Greys")

<a id="p005-b012"></a>

<!-- p005-b012 -->
## End(Not run)

<a id="p005-b013"></a>

<!-- p005-b013 -->
add_epred_draws    Add draws from the posterior fit, predictions, or residuals of a model
                   to a data frame

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6                                     add_epred_draws

<a id="p006-b002"></a>

<!-- p006-b002 -->
Description

<a id="p006-b003"></a>

<!-- p006-b003 -->
Given a data frame and a model, adds draws from the linear/link-level predictor, the expectation of
     the posterior predictive, the posterior predictive, or the residuals of a model to the data frame in a
     long format.

<a id="p006-b004"></a>

<!-- p006-b004 -->
Usage

<a id="p006-b005"></a>

<!-- p006-b005 -->
add_epred_draws(
        newdata,
        object,
        ...,
        value = ".epred",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        dpar = NULL

<a id="p006-b006"></a>

<!-- p006-b006 -->
)

<a id="p006-b007"></a>

<!-- p006-b007 -->
epred_draws(
      object,
      newdata,
      ...,
      value = ".epred",
      ndraws = NULL,
      seed = NULL,
      re_formula = NULL,
      category = ".category",
      dpar = NULL

<a id="p006-b008"></a>

<!-- p006-b008 -->
)

<a id="p006-b009"></a>

<!-- p006-b009 -->
## Default S3 method:
   epred_draws(

<a id="p006-b010"></a>

<!-- p006-b010 -->
object,
      newdata,
      ...,
      value = ".epred",
      seed = NULL,
      category = NULL
   )

<a id="p006-b011"></a>

<!-- p006-b011 -->
## S3 method for class  'stanreg'
   epred_draws(

<a id="p006-b012"></a>

<!-- p006-b012 -->
object,
      newdata,
      ...,
      value = ".epred",
      ndraws = NULL,

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
add_epred_draws                   7

<a id="p007-b002"></a>

<!-- p007-b002 -->
seed = NULL,
   re_formula = NULL,
   category = ".category",
   dpar = NULL
)

<a id="p007-b003"></a>

<!-- p007-b003 -->
## S3 method for class 'brmsfit'
epred_draws(

<a id="p007-b004"></a>

<!-- p007-b004 -->
object,
   newdata,
   ...,
   value = ".epred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category",
   dpar = NULL
)

<a id="p007-b005"></a>

<!-- p007-b005 -->
add_linpred_draws(
   newdata,
   object,
   ...,
   value = ".linpred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category",
   dpar = NULL,
   n

<a id="p007-b006"></a>

<!-- p007-b006 -->
)

<a id="p007-b007"></a>

<!-- p007-b007 -->
linpred_draws(
   object,
   newdata,
   ...,
   value = ".linpred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category",
   dpar = NULL,
   n,
   scale

<a id="p007-b008"></a>

<!-- p007-b008 -->
)

<a id="p007-b009"></a>

<!-- p007-b009 -->
## Default S3 method:
linpred_draws(

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8                                      add_epred_draws

<a id="p008-b002"></a>

<!-- p008-b002 -->
object,
        newdata,
        ...,
        value = ".linpred",
        seed = NULL,
        category = NULL
     )

<a id="p008-b003"></a>

<!-- p008-b003 -->
## S3 method for class 'stanreg'
     linpred_draws(

<a id="p008-b004"></a>

<!-- p008-b004 -->
object,
        newdata,
        ...,
        value = ".linpred",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        dpar = NULL
     )

<a id="p008-b005"></a>

<!-- p008-b005 -->
## S3 method for class 'brmsfit'
     linpred_draws(

<a id="p008-b006"></a>

<!-- p008-b006 -->
object,
        newdata,
        ...,
        value = ".linpred",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        dpar = NULL
     )

<a id="p008-b007"></a>

<!-- p008-b007 -->
add_predicted_draws(
        newdata,
        object,
        ...,
        value = ".prediction",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        n

<a id="p008-b008"></a>

<!-- p008-b008 -->
)

<a id="p008-b009"></a>

<!-- p008-b009 -->
predicted_draws(
        object,

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
add_epred_draws                   9

<a id="p009-b002"></a>

<!-- p009-b002 -->
newdata,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category",
   n,
   prediction
)

<a id="p009-b003"></a>

<!-- p009-b003 -->
## Default S3 method:
predicted_draws(

<a id="p009-b004"></a>

<!-- p009-b004 -->
object,
   newdata,
   ...,
   value = ".prediction",
   seed = NULL,
   category = ".category"
)

<a id="p009-b005"></a>

<!-- p009-b005 -->
## S3 method for class 'stanreg'
predicted_draws(

<a id="p009-b006"></a>

<!-- p009-b006 -->
object,
   newdata,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category"
)

<a id="p009-b007"></a>

<!-- p009-b007 -->
## S3 method for class 'brmsfit'
predicted_draws(

<a id="p009-b008"></a>

<!-- p009-b008 -->
object,
   newdata,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   category = ".category"
)

<a id="p009-b009"></a>

<!-- p009-b009 -->
add_residual_draws(
   newdata,
   object,

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10                                         add_epred_draws

<a id="p010-b002"></a>

<!-- p010-b002 -->
...,
        value = ".residual",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        n
     )

<a id="p010-b003"></a>

<!-- p010-b003 -->
residual_draws(
        object,
        newdata,
        ...,
        value = ".residual",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category",
        n,
        residual

<a id="p010-b004"></a>

<!-- p010-b004 -->
)

<a id="p010-b005"></a>

<!-- p010-b005 -->
## Default S3 method:
     residual_draws(object, newdata, ...)

<a id="p010-b006"></a>

<!-- p010-b006 -->
## S3 method for class 'brmsfit'
     residual_draws(

<a id="p010-b007"></a>

<!-- p010-b007 -->
object,
        newdata,
        ...,
        value = ".residual",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        category = ".category"
     )

<a id="p010-b008"></a>

<!-- p010-b008 -->
Arguments     Data frame to generate predictions from.
     newdata
     object   A supported Bayesian model fit that can provide fits and predictions. Supported
              models are listed in the second section of tidybayes-models: Models Supporting
              Prediction. While other functions in this package (like spread_draws()) sup-
              port a wider range of models, to work with add_epred_draws(), add_predicted_draws(),
              etc. a model must provide an interface for generating predictions, thus more
              generic Bayesian modeling interfaces like runjags and rstan are not directly
              supported for these functions (only wrappers around those languages that pro-
              vide predictions, like rstanarm and brm, are supported here).

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
add_epred_draws                                                                        11

<a id="p011-b002"></a>

<!-- p011-b002 -->
...              Additional arguments passed to the underlying prediction method for the type

<a id="p011-b003"></a>

<!-- p011-b003 -->
of model given.

<a id="p011-b004"></a>

<!-- p011-b004 -->
value            The name of the output column:

<a id="p011-b005"></a>

<!-- p011-b005 -->
• for [add_]epred_draws(), defaults to ".epred".

<a id="p011-b006"></a>

<!-- p011-b006 -->
• for [add_]predicted_draws(), defaults to ".prediction".

<a id="p011-b007"></a>

<!-- p011-b007 -->
• for [add_]linpred_draws(), defaults to ".linpred".

<a id="p011-b008"></a>

<!-- p011-b008 -->
• for [add_]residual_draws(), defaults to ".residual"

<a id="p011-b009"></a>

<!-- p011-b009 -->
ndraws           The number of draws to return, or NULL to return all draws.

<a id="p011-b010"></a>

<!-- p011-b010 -->
seed             A seed to use when subsampling draws (i.e. when ndraws is not NULL).

<a id="p011-b011"></a>

<!-- p011-b011 -->
re_formula       formula containing group-level effects to be considered in the prediction. If
                 NULL (default), include all group-level effects; if NA, include no group-level ef-

<a id="p011-b012"></a>

<!-- p011-b012 -->
fects. Some model types (such as brms::brmsfit and rstanarm::stanreg-objects)

<a id="p011-b013"></a>

<!-- p011-b013 -->
allow marginalizing over grouping factors by specifying new levels of a factor in
                 newdata. In the case of brms::brm(), you must also pass allow_new_levels
                 = TRUE here to include new levels (see brms::posterior_predict()).

<a id="p011-b014"></a>

<!-- p011-b014 -->
category         For some ordinal, multinomial, and multivariate models (notably, brms::brm()
                 models but not rstanarm::stan_polr() models), multiple sets of rows will be
                 returned per input row for epred_draws() or predicted_draws(), depending

<a id="p011-b015"></a>

<!-- p011-b015 -->
on the model type. For ordinal/multinomial models, these rows correspond to

<a id="p011-b016"></a>

<!-- p011-b016 -->
different categories of the response variable. For multivariate models, these cor-
                 respond to different response variables. The category argument specifies the

<a id="p011-b017"></a>

<!-- p011-b017 -->
name of the column to put the category names (or variable names) into in the re-
                 sulting data frame. The default name of this column (".category") reflects the

<a id="p011-b018"></a>

<!-- p011-b018 -->
fact that this functionality was originally used only for ordinal models and has

<a id="p011-b019"></a>

<!-- p011-b019 -->
been re-used for multivariate models. The fact that multiple rows per response

<a id="p011-b020"></a>

<!-- p011-b020 -->
are returned only for some model types reflects the fact that tidybayes takes the

<a id="p011-b021"></a>

<!-- p011-b021 -->
approach of tidying whatever output is given to us, and the output from dif-
                 ferent modeling functions differs on this point. See vignette("tidy-brms")
                 and vignette("tidy-rstanarm") for examples of dealing with output from

<a id="p011-b022"></a>

<!-- p011-b022 -->
ordinal models using both approaches.

<a id="p011-b023"></a>

<!-- p011-b023 -->
dpar             For add_epred_draws() and add_linpred_draws(): Should distributional re-

<a id="p011-b024"></a>

<!-- p011-b024 -->
gression parameters be included in the output? Valid only for models that sup-

<a id="p011-b025"></a>

<!-- p011-b025 -->
port distributional regression parameters, such as submodels for variance pa-
                 rameters (as in brms::brm()). If TRUE, distributional regression parameters are

<a id="p011-b026"></a>

<!-- p011-b026 -->
included in the output as additional columns named after each parameter (alter-
                 native names can be provided using a list or named vector, e.g. c(sigma.hat
                 = "sigma") would output the "sigma" parameter from a model as a column
                 named "sigma.hat"). If NULL or FALSE (the default), distributional regression

<a id="p011-b027"></a>

<!-- p011-b027 -->
parameters are not included.

<a id="p011-b028"></a>

<!-- p011-b028 -->
n                (Deprecated). Use ndraws.

<a id="p011-b029"></a>

<!-- p011-b029 -->
scale            (Deprecated). Use the appropriate function (epred_draws() or linpred_draws())

<a id="p011-b030"></a>

<!-- p011-b030 -->
depending on what type of distribution you want. For linpred_draws(), you

<a id="p011-b031"></a>

<!-- p011-b031 -->
may want the transform argument. See rstanarm::posterior_linpred() or

<a id="p011-b032"></a>

<!-- p011-b032 -->
brms::posterior_linpred().

<a id="p011-b033"></a>

<!-- p011-b033 -->
prediction, residual

<a id="p011-b034"></a>

<!-- p011-b034 -->
(Deprecated). Use value.

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12  add_epred_draws

<a id="p012-b002"></a>

<!-- p012-b002 -->
Details

<a id="p012-b003"></a>

<!-- p012-b003 -->
Consider a model like:

<a id="p012-b004"></a>

<!-- p012-b004 -->
y ∼ SomeDist(θ1, θ2)
                                              f1(θ1) = α1 + β1x
                                              f2(θ2) = α2 + β2x

<a id="p012-b005"></a>

<!-- p012-b005 -->
This model has:

<a id="p012-b006"></a>

<!-- p012-b006 -->
• an outcome variable, y

<a id="p012-b007"></a>

<!-- p012-b007 -->
• a response distribution, SomeDist, having parameters θ1 (with link function f1) and θ2 (with
            link function f2)

<a id="p012-b008"></a>

<!-- p012-b008 -->
• a single predictor, x

<a id="p012-b009"></a>

<!-- p012-b009 -->
• coefficients α1, β1, α2, and β2

<a id="p012-b010"></a>

<!-- p012-b010 -->
We fit this model to some observed data, yobs, and predictors, xobs. Given new values of predictors,
     xnew, supplied in the data frame newdata, the functions for posterior draws are defined as follows:

<a id="p012-b011"></a>

<!-- p012-b011 -->
• add_predicted_draws() adds draws from the posterior predictive distribution, p(ynew|xnew, yobs),
            to the data. It corresponds to rstanarm::posterior_predict() or brms::posterior_predict().

<a id="p012-b012"></a>

<!-- p012-b012 -->
• add_epred_draws() adds draws from the expectation of the posterior predictive distri-
            bution, aka the conditional expectation, E(ynew|xnew, yobs), to the data. It corresponds to
            rstanarm::posterior_epred() or brms::posterior_epred(). Not all models support
            this function.

<a id="p012-b013"></a>

<!-- p012-b013 -->
• add_linpred_draws() adds draws from the posterior linear predictors to the data. It corre-
            sponds to rstanarm::posterior_linpred() or brms::posterior_linpred(). Depending
            on the model type and additional parameters passed, this may be:

<a id="p012-b014"></a>

<!-- p012-b014 -->
– The untransformed linear predictor, e.g. p(f1(θ1)|xnew, yobs) = p(α1 + β1xnew|xnew, yobs).
                 This is returned by add_linpred_draws(transform = FALSE) for brms and rstanarm
                 models. It is analogous to type = "link" in predict.glm().

<a id="p012-b015"></a>

<!-- p012-b015 -->
– The inverse-link transformed linear predictor, e.g. p(θ1|xnew, yobs) = p(f1−1(α1+β1xnew)|xnew, yobs).
                 This is returned by add_linpred_draws(transform = TRUE) for brms and rstanarm
                 models. It is analogous to type = "response" in predict.glm().

<a id="p012-b016"></a>

<!-- p012-b016 -->
NOTE: add_linpred_draws(transform = TRUE) and add_epred_draws() may be equiva-
            lent but are not guaranteed to be. They are equivalent when the expectation of the response
            distribution is equal to its first parameter, i.e. when E(y) = θ1. Many distributions have
            this property (e.g. Normal distributions, Bernoulli distributions), but not all. If you want the
            expectation of the posterior predictive, it is best to use add_epred_draws() if available, and
            if not available, verify this property holds prior to using add_linpred_draws().
         • add_residual_draws() adds draws from residuals, p(yobs − ynew|xnew, yobs), to the data. It
            corresponds to brms::residuals.brmsfit().

<a id="p012-b017"></a>

<!-- p012-b017 -->
The corresponding functions without add_ as a prefix are alternate spellings with the opposite order
     of the first two arguments: e.g. add_predicted_draws(newdata, object) versus predicted_draws(object,
     newdata). This facilitates use in data processing pipelines that start either with a data frame or a
     model.
     Given equal choice between the two, the spellings prefixed with add_ are preferred.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
add_epred_draws                                                            13

<a id="p013-b002"></a>

<!-- p013-b002 -->
Value

<a id="p013-b003"></a>

<!-- p013-b003 -->
A data frame (actually, a tibble) with a .row column (a factor grouping rows from the input
     newdata), .chain column (the chain each draw came from, or NA if the model does not provide
     chain information), .iteration column (the iteration the draw came from, or NA if the model does
     not provide iteration information), and a .draw column (a unique index corresponding to each draw
     from the distribution). In addition, epred_draws includes a column with its name specified by the
     epred argument (default ".epred"); linpred_draws includes a column with its name specified
     by the linpred argument (default ".linpred"), and predicted_draws contains a column with
     its name specified by the .prediction argument (default ".prediction"). For convenience, the

<a id="p013-b004"></a>

<!-- p013-b004 -->
resulting data frame comes grouped by the original input rows.

<a id="p013-b005"></a>

<!-- p013-b005 -->
Author(s)
     Matthew Kay

<a id="p013-b006"></a>

<!-- p013-b006 -->
See Also

<a id="p013-b007"></a>

<!-- p013-b007 -->
add_draws() for the variant of these functions for use with packages that do not have explicit
     support for these functions yet. See spread_draws() for manipulating posteriors directly.

<a id="p013-b008"></a>

<!-- p013-b008 -->
Examples
      ## Not run:

<a id="p013-b009"></a>

<!-- p013-b009 -->
library(ggplot2)
library(dplyr)
library(brms)
library(modelr)

<a id="p013-b010"></a>

<!-- p013-b010 -->
theme_set(theme_light())

<a id="p013-b011"></a>

<!-- p013-b011 -->
m_mpg = brm(mpg ~ hp * cyl, data = mtcars,
   # 1 chain / few iterations just so example runs quickly
   # do not use in practice
   chains = 1, iter = 500)

<a id="p013-b012"></a>

<!-- p013-b012 -->
# draw 100 lines from the posterior means and overplot them       ndraws)
mtcars %>%                                                        0.25) +

<a id="p013-b013"></a>

<!-- p013-b013 -->
group_by(cyl) %>%
   data_grid(hp = seq_range(hp, n = 101)) %>%
   # NOTE: only use ndraws here when making spaghetti plots; for
   # plotting intervals it is always best to use all draws (omit
   add_epred_draws(m_mpg, ndraws = 100) %>%
   ggplot(aes(x = hp, y = mpg, color = ordered(cyl))) +
   geom_line(aes(y = .epred, group = paste(cyl, .draw)), alpha =
   geom_point(data = mtcars)

<a id="p013-b014"></a>

<!-- p013-b014 -->
# plot posterior predictive intervals
mtcars %>%

<a id="p013-b015"></a>

<!-- p013-b015 -->
group_by(cyl) %>%
   data_grid(hp = seq_range(hp, n = 101)) %>%

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14                   add_epred_rvars

<a id="p014-b002"></a>

<!-- p014-b002 -->
add_predicted_draws(m_mpg) %>%
    ggplot(aes(x = hp, y = mpg, color = ordered(cyl))) +
    stat_lineribbon(aes(y = .prediction), .width = c(.99, .95, .8, .5), alpha = 0.25) +
    geom_point(data = mtcars) +
    scale_fill_brewer(palette = "Greys")

<a id="p014-b003"></a>

<!-- p014-b003 -->
## End(Not run)

<a id="p014-b004"></a>

<!-- p014-b004 -->
add_epred_rvars  Add rvars for the linear predictor, posterior expectation, posterior
                     predictive, or residuals of a model to a data frame

<a id="p014-b005"></a>

<!-- p014-b005 -->
Description

<a id="p014-b006"></a>

<!-- p014-b006 -->
Given a data frame and a model, adds rvars of draws from the linear/link-level predictor, the
     expectation of the posterior predictive, or the posterior predictive to the data frame.

<a id="p014-b007"></a>

<!-- p014-b007 -->
Usage

<a id="p014-b008"></a>

<!-- p014-b008 -->
add_epred_rvars(
        newdata,
        object,
        ...,
        value = ".epred",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        dpar = NULL,
        columns_to = NULL

<a id="p014-b009"></a>

<!-- p014-b009 -->
)

<a id="p014-b010"></a>

<!-- p014-b010 -->
epred_rvars(
        object,
        newdata,
        ...,
        value = ".epred",
        ndraws = NULL,
        seed = NULL,
        re_formula = NULL,
        dpar = NULL,
        columns_to = NULL

<a id="p014-b011"></a>

<!-- p014-b011 -->
)

<a id="p014-b012"></a>

<!-- p014-b012 -->
## Default S3 method:
     epred_rvars(

<a id="p014-b013"></a>

<!-- p014-b013 -->
object,
        newdata,

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
add_epred_rvars                    15

<a id="p015-b002"></a>

<!-- p015-b002 -->
...,
   value = ".epred",
   seed = NULL,
   dpar = NULL,
   columns_to = NULL
)

<a id="p015-b003"></a>

<!-- p015-b003 -->
## S3 method for class  'stanreg'
epred_rvars(

<a id="p015-b004"></a>

<!-- p015-b004 -->
object,
   newdata,
   ...,
   value = ".epred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   dpar = NULL,
   columns_to = NULL
)

<a id="p015-b005"></a>

<!-- p015-b005 -->
## S3 method for class  'brmsfit'
epred_rvars(

<a id="p015-b006"></a>

<!-- p015-b006 -->
object,
   newdata,
   ...,
   value = ".epred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   dpar = NULL,
   columns_to = NULL
)

<a id="p015-b007"></a>

<!-- p015-b007 -->
add_linpred_rvars(
   newdata,
   object,
   ...,
   value = ".linpred",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   dpar = NULL,
   columns_to = NULL

<a id="p015-b008"></a>

<!-- p015-b008 -->
)

<a id="p015-b009"></a>

<!-- p015-b009 -->
linpred_rvars(
   object,
   newdata,

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16                                     add_epred_rvars

<a id="p016-b002"></a>

<!-- p016-b002 -->
...,
       value = ".linpred",
       ndraws = NULL,
       seed = NULL,
       re_formula = NULL,
       dpar = NULL,
       columns_to = NULL
    )

<a id="p016-b003"></a>

<!-- p016-b003 -->
## Default S3 method:
    linpred_rvars(

<a id="p016-b004"></a>

<!-- p016-b004 -->
object,
       newdata,
       ...,
       value = ".linpred",
       seed = NULL,
       dpar = NULL,
       columns_to = NULL
    )

<a id="p016-b005"></a>

<!-- p016-b005 -->
## S3 method for class  'stanreg'
    linpred_rvars(

<a id="p016-b006"></a>

<!-- p016-b006 -->
object,
       newdata,
       ...,
       value = ".linpred",
       ndraws = NULL,
       seed = NULL,
       re_formula = NULL,
       dpar = NULL,
       columns_to = NULL
    )

<a id="p016-b007"></a>

<!-- p016-b007 -->
## S3 method for class  'brmsfit'
    linpred_rvars(

<a id="p016-b008"></a>

<!-- p016-b008 -->
object,
       newdata,
       ...,
       value = ".linpred",
       ndraws = NULL,
       seed = NULL,
       re_formula = NULL,
       dpar = NULL,
       columns_to = NULL
    )

<a id="p016-b009"></a>

<!-- p016-b009 -->
add_predicted_rvars(
       newdata,

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
add_epred_rvars                   17

<a id="p017-b002"></a>

<!-- p017-b002 -->
object,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   columns_to = NULL
)

<a id="p017-b003"></a>

<!-- p017-b003 -->
predicted_rvars(
   object,
   newdata,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   columns_to = NULL

<a id="p017-b004"></a>

<!-- p017-b004 -->
)

<a id="p017-b005"></a>

<!-- p017-b005 -->
## Default S3 method:
predicted_rvars(

<a id="p017-b006"></a>

<!-- p017-b006 -->
object,
   newdata,
   ...,
   value = ".prediction",
   seed = NULL,
   columns_to = NULL
)

<a id="p017-b007"></a>

<!-- p017-b007 -->
## S3 method for class 'stanreg'
predicted_rvars(

<a id="p017-b008"></a>

<!-- p017-b008 -->
object,
   newdata,
   ...,
   value = ".prediction",
   ndraws = NULL,
   seed = NULL,
   re_formula = NULL,
   columns_to = NULL
)

<a id="p017-b009"></a>

<!-- p017-b009 -->
## S3 method for class 'brmsfit'
predicted_rvars(

<a id="p017-b010"></a>

<!-- p017-b010 -->
object,
   newdata,
   ...,
   value = ".prediction",

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18                         add_epred_rvars

<a id="p018-b002"></a>

<!-- p018-b002 -->
ndraws = NULL,
       seed = NULL,
       re_formula = NULL,
       columns_to = NULL
    )

<a id="p018-b003"></a>

<!-- p018-b003 -->
Arguments        Data frame to generate predictions from.
     newdata
     object      A supported Bayesian model fit that can provide fits and predictions. Supported
                 models are listed in the second section of tidybayes-models: Models Supporting
     ...         Prediction. While other functions in this package (like spread_rvars()) sup-
     value       port a wider range of models, to work with add_epred_rvars(), add_predicted_rvars(),
                 etc. a model must provide an interface for generating predictions, thus more
     ndraws      generic Bayesian modeling interfaces like runjags and rstan are not directly
     seed        supported for these functions (only wrappers around those languages that pro-
     re_formula  vide predictions, like rstanarm and brm, are supported here).

<a id="p018-b004"></a>

<!-- p018-b004 -->
dpar        Additional arguments passed to the underlying prediction method for the type
                 of model given.
     columns_to
                 The name of the output column:

<a id="p018-b005"></a>

<!-- p018-b005 -->
• for [add_]epred_rvars(), defaults to ".epred".
                    • for [add_]predicted_rvars(), defaults to ".prediction".
                    • for [add_]linpred_rvars(), defaults to ".linpred".

<a id="p018-b006"></a>

<!-- p018-b006 -->
The number of draws to return, or NULL to return all draws.

<a id="p018-b007"></a>

<!-- p018-b007 -->
A seed to use when subsampling draws (i.e. when ndraws is not NULL).

<a id="p018-b008"></a>

<!-- p018-b008 -->
formula containing group-level effects to be considered in the prediction. If
                 NULL (default), include all group-level effects; if NA, include no group-level ef-
                 fects. Some model types (such as brms::brmsfit and rstanarm::stanreg-objects)
                 allow marginalizing over grouping factors by specifying new levels of a factor in
                 newdata. In the case of brms::brm(), you must also pass allow_new_levels
                 = TRUE here to include new levels (see brms::posterior_predict()).

<a id="p018-b009"></a>

<!-- p018-b009 -->
For add_epred_rvars() and add_linpred_rvars(): Should distributional re-
                 gression parameters be included in the output? Valid only for models that sup-
                 port distributional regression parameters, such as submodels for variance pa-
                 rameters (as in brms::brm()). If TRUE, distributional regression parameters are
                 included in the output as additional columns named after each parameter (alter-
                 native names can be provided using a list or named vector, e.g. c(sigma.hat
                 = "sigma") would output the "sigma" parameter from a model as a column
                 named "sigma.hat"). If NULL or FALSE (the default), distributional regression
                 parameters are not included.

<a id="p018-b010"></a>

<!-- p018-b010 -->
For some models, such as ordinal, multinomial, and multivariate models (no-
                 tably, brms::brm() models but not rstanarm::stan_polr() models), the col-
                 umn of predictions in the resulting data frame may include nested columns. For
                 example, for ordinal/multinomial models, these columns correspond to different
                 categories of the response variable. It may be more convenient to turn these
                 nested columns into rows in the output; if this is desired, set columns_to to

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
add_epred_rvars  19

<a id="p019-b002"></a>

<!-- p019-b002 -->
a string representing the name of a column you would like the column names
                 to be placed in. In this case, a .row column will also be added to the result
                 indicating which rows of the output correspond to the same row in newdata.
                 See vignette("tidy-posterior") for examples of dealing with output ordi-

<a id="p019-b003"></a>

<!-- p019-b003 -->
nal models.

<a id="p019-b004"></a>

<!-- p019-b004 -->
Details

<a id="p019-b005"></a>

<!-- p019-b005 -->
Consider a model like:

<a id="p019-b006"></a>

<!-- p019-b006 -->
y ∼ SomeDist(θ1, θ2)
                                              f1(θ1) = α1 + β1x
                                              f2(θ2) = α2 + β2x

<a id="p019-b007"></a>

<!-- p019-b007 -->
This model has:

<a id="p019-b008"></a>

<!-- p019-b008 -->
• an outcome variable, y

<a id="p019-b009"></a>

<!-- p019-b009 -->
• a response distribution, SomeDist, having parameters θ1 (with link function f1) and θ2 (with
            link function f2)

<a id="p019-b010"></a>

<!-- p019-b010 -->
• a single predictor, x

<a id="p019-b011"></a>

<!-- p019-b011 -->
• coefficients α1, β1, α2, and β2

<a id="p019-b012"></a>

<!-- p019-b012 -->
We fit this model to some observed data, yobs, and predictors, xobs. Given new values of predictors,
     xnew, supplied in the data frame newdata, the functions for posterior draws are defined as follows:

<a id="p019-b013"></a>

<!-- p019-b013 -->
• add_predicted_rvars() adds rvars containing draws from the posterior predictive distri-
            bution, p(ynew|xnew, yobs), to the data. It corresponds to rstanarm::posterior_predict()
            or brms::posterior_predict().

<a id="p019-b014"></a>

<!-- p019-b014 -->
• add_epred_rvars() adds rvars containing draws from the expectation of the posterior pre-
            dictive distribution, aka the conditional expectation, E(ynew|xnew, yobs), to the data. It corre-
            sponds to rstanarm::posterior_epred() or brms::posterior_epred(). Not all models
            support this function.

<a id="p019-b015"></a>

<!-- p019-b015 -->
• add_linpred_rvars() adds rvars containing draws from the posterior linear predictors to
            the data. It corresponds to rstanarm::posterior_linpred() or brms::posterior_linpred().
            Depending on the model type and additional parameters passed, this may be:

<a id="p019-b016"></a>

<!-- p019-b016 -->
– The untransformed linear predictor, e.g. p(f1(θ1)|xnew, yobs) = p(α1 + β1xnew|xnew, yobs).
                 This is returned by add_linpred_rvars(transform = FALSE) for brms and rstanarm
                 models. It is analogous to type = "link" in predict.glm().

<a id="p019-b017"></a>

<!-- p019-b017 -->
– The inverse-link transformed linear predictor, e.g. p(θ1|xnew, yobs) = p(f1−1(α1+β1xnew)|xnew, yobs).
                 This is returned by add_linpred_rvars(transform = TRUE) for brms and rstanarm
                 models. It is analogous to type = "response" in predict.glm().

<a id="p019-b018"></a>

<!-- p019-b018 -->
NOTE: add_linpred_rvars(transform = TRUE) and add_epred_rvars() may be equiva-
            lent but are not guaranteed to be. They are equivalent when the expectation of the response
            distribution is equal to its first parameter, i.e. when E(y) = θ1. Many distributions have
            this property (e.g. Normal distributions, Bernoulli distributions), but not all. If you want the
            expectation of the posterior predictive, it is best to use add_epred_rvars() if available, and
            if not available, verify this property holds prior to using add_linpred_rvars().

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20                                                                              add_epred_rvars

<a id="p020-b002"></a>

<!-- p020-b002 -->
The corresponding functions without add_ as a prefix are alternate spellings with the opposite order
    of the first two arguments: e.g. add_predicted_rvars(newdata, object) versus predicted_rvars(object,
    newdata). This facilitates use in data processing pipelines that start either with a data frame or a
    model.

<a id="p020-b003"></a>

<!-- p020-b003 -->
Given equal choice between the two, the spellings prefixed with add_ are preferred.

<a id="p020-b004"></a>

<!-- p020-b004 -->
Value

<a id="p020-b005"></a>

<!-- p020-b005 -->
A data frame (actually, a tibble) equal to the input newdata with additional columns added contain-
     ing rvars representing the requested predictions or fits.

<a id="p020-b006"></a>

<!-- p020-b006 -->
Author(s)
     Matthew Kay

<a id="p020-b007"></a>

<!-- p020-b007 -->
See Also

<a id="p020-b008"></a>

<!-- p020-b008 -->
add_predicted_draws() for the analogous functions that use a long-data-frame-of-draws format
     instead of a data-frame-of-rvars format. See spread_rvars() for manipulating posteriors directly.

<a id="p020-b009"></a>

<!-- p020-b009 -->
Examples

<a id="p020-b010"></a>

<!-- p020-b010 -->
## Not run:

<a id="p020-b011"></a>

<!-- p020-b011 -->
library(ggplot2)
      library(dplyr)
      library(posterior)
      library(brms)
      library(modelr)

<a id="p020-b012"></a>

<!-- p020-b012 -->
theme_set(theme_light())

<a id="p020-b013"></a>

<!-- p020-b013 -->
m_mpg = brm(mpg ~ hp * cyl, data = mtcars, family = lognormal(),
         # 1 chain / few iterations just so example runs quickly
         # do not use in practice
         chains = 1, iter = 500)

<a id="p020-b014"></a>

<!-- p020-b014 -->
# Look at mean predictions for some cars (epred) and compare to
      # the exponeniated mu parameter of the lognormal distribution (linpred).
      # Notice how they are NOT the same. This is because exp(mu) for a
      # lognormal distribution is equal to its median, not its mean.
      mtcars %>%

<a id="p020-b015"></a>

<!-- p020-b015 -->
select(hp, cyl, mpg) %>%
         add_epred_rvars(m_mpg) %>%
         add_linpred_rvars(m_mpg, value = "mu") %>%
         mutate(expmu = exp(mu), .epred - expmu)

<a id="p020-b016"></a>

<!-- p020-b016 -->
# plot intervals around conditional means (epred_rvars)
      mtcars %>%

<a id="p020-b017"></a>

<!-- p020-b017 -->
group_by(cyl) %>%
         data_grid(hp = seq_range(hp, n = 101)) %>%
         add_epred_rvars(m_mpg) %>%

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
combine_chains                                                                         21

<a id="p021-b002"></a>

<!-- p021-b002 -->
ggplot(aes(x = hp, color = ordered(cyl), fill = ordered(cyl))) +
   stat_lineribbon(aes(dist = .epred), .width = c(.95, .8, .5), alpha = 1/3) +
   geom_point(aes(y = mpg), data = mtcars) +
   scale_color_brewer(palette = "Dark2") +
   scale_fill_brewer(palette = "Set2")

<a id="p021-b003"></a>

<!-- p021-b003 -->
# plot posterior predictive intervals (predicted_rvars)
mtcars %>%

<a id="p021-b004"></a>

<!-- p021-b004 -->
group_by(cyl) %>%
   data_grid(hp = seq_range(hp, n = 101)) %>%
   add_predicted_rvars(m_mpg) %>%
   ggplot(aes(x = hp, color = ordered(cyl), fill = ordered(cyl))) +
   stat_lineribbon(aes(dist = .prediction), .width = c(.95, .8, .5), alpha = 1/3) +
   geom_point(aes(y = mpg), data = mtcars) +
   scale_color_brewer(palette = "Dark2") +
   scale_fill_brewer(palette = "Set2")

<a id="p021-b005"></a>

<!-- p021-b005 -->
## End(Not run)

<a id="p021-b006"></a>

<!-- p021-b006 -->
combine_chains   Combine the chain and iteration columns of tidy data frames of draws

<a id="p021-b007"></a>

<!-- p021-b007 -->
Description

<a id="p021-b008"></a>

<!-- p021-b008 -->
Combines the chain and iteration columns of a tidy data frame of draws from a Bayesian model
     fit into a new column that can uniquely identify each draw. Generally speaking not needed for
     pure tidybayes code, as tidybayes functions now automatically include a .draw column, but can
     be useful when interacting with packages that do not provide such a column.

<a id="p021-b009"></a>

<!-- p021-b009 -->
Usage
     combine_chains(data, chain = .chain, iteration = .iteration, into = ".draw")

<a id="p021-b010"></a>

<!-- p021-b010 -->
Arguments        Tidy data frame of draws with columns representing the chain and iteration of
     data        each draw.
     chain
     iteration   Bare name of column in data indicating the chain of each row. The default
     into        (.chain) is the same as used by other functions in tidybayes.

<a id="p021-b011"></a>

<!-- p021-b011 -->
Bare name of column in data indicating the iteration of each row. The default
                 (.iteration) is the same as used by other functions in tidybayes.

<a id="p021-b012"></a>

<!-- p021-b012 -->
Name (as a character vector) of the column to combine chains into. The default,
                 NULL, replaces the chain column with NAs and writes the combined chain iter-
                 ation numbers into iteration. If provided, chain and iteration will not be
                 modified, and the combined iteration number will be written into a new column
                 named into.

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22                                                                compare_levels

<a id="p022-b002"></a>

<!-- p022-b002 -->
Value
     A data frame of tidy draws with a combined iteration column

<a id="p022-b003"></a>

<!-- p022-b003 -->
Author(s)
     Matthew Kay

<a id="p022-b004"></a>

<!-- p022-b004 -->
See Also
     emmeans::emmeans()

<a id="p022-b005"></a>

<!-- p022-b005 -->
Examples

<a id="p022-b006"></a>

<!-- p022-b006 -->
library(magrittr)
      library(coda)

<a id="p022-b007"></a>

<!-- p022-b007 -->
data(line, package = "coda")

<a id="p022-b008"></a>

<!-- p022-b008 -->
# The `line` posterior has two chains with 200 iterations each:
      line %>%

<a id="p022-b009"></a>

<!-- p022-b009 -->
tidy_draws() %>%
         summary()

<a id="p022-b010"></a>

<!-- p022-b010 -->
# combine_chains combines the chain and iteration column into the .draw column.
      line %>%

<a id="p022-b011"></a>

<!-- p022-b011 -->
tidy_draws() %>%
         combine_chains() %>%
         summary()

<a id="p022-b012"></a>

<!-- p022-b012 -->
compare_levels       Compare the value of draws of some variable from a Bayesian model
                         for different levels of a factor

<a id="p022-b013"></a>

<!-- p022-b013 -->
Description

<a id="p022-b014"></a>

<!-- p022-b014 -->
Given posterior draws from a Bayesian model in long format (e.g. as returned by spread_draws()),
     compare the value of a variable in those draws across different paired combinations of levels of a
     factor.

<a id="p022-b015"></a>

<!-- p022-b015 -->
Usage

<a id="p022-b016"></a>

<!-- p022-b016 -->
compare_levels(
        data,
        variable,
        by,
        fun = `-`,
        comparison = "default",

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
compare_levels                                         23

<a id="p023-b002"></a>

<!-- p023-b002 -->
draw_indices = c(".chain", ".iteration", ".draw"),
   ignore_groups = ".row"
)

<a id="p023-b003"></a>

<!-- p023-b003 -->
Arguments           Long-format data.frame of draws such as returned by spread_draws() or
     data           gather_draws(). If data is a grouped data frame, comparisons will be made
     variable       within groups (if one of the groups in the data frame is the by column, that spe-
     by             cific group will be ignored, as it is not possible to make comparisons both within
     fun            some variable and across it simultaneously).
     comparison
                    Bare (unquoted) name of a column in data representing the variable to compare
     draw_indices   across levels. Can be a numeric variable (as in long-data-frame-of-draws format)
     ignore_groups  or a posterior::rvar.

<a id="p023-b004"></a>

<!-- p023-b004 -->
Bare (unquoted) name of a column in data that is a factor or ordered. The
                    value of variable will be compared across pairs of levels of this factor.

<a id="p023-b005"></a>

<!-- p023-b005 -->
Binary function to use for comparison. For each pair of levels of by we are
                    comparing (as determined by comparison), compute the result of this function.

<a id="p023-b006"></a>

<!-- p023-b006 -->
One of (a) the comparison types ordered, control, pairwise, or default
                    (may also be given as strings, e.g. "ordered"), see Details; (b) a user-specified
                    function that takes a factor and returns a list of pairs of names of levels to
                    compare (as strings) and/or unevaluated expressions containing representing the
                    comparisons to make; or (c) a list of pairs of names of levels to compare (as
                    strings) and/or unevaluated expressions representing the comparisons to make,
                    e.g.: list(c("a", "b"), c("b", "c")) or exprs(a - b, b - c), both of which
                    would compare level "a" against "b" and level "b" against "c". Note that the
                    unevaluated expression syntax ignores the fun argument, can include any other
                    functions desired (e.g. variable transformations), and can even include more
                    than two levels or other columns in data. Types (b) and (c) may use named
                    lists, in which case the provided names are used in the output variable col-
                    umn instead converting the unevaluated expression to a string. You can also use
                    emmeans_comparison() to generate a comparison function based on contrast
                    methods from the emmeans package.

<a id="p023-b007"></a>

<!-- p023-b007 -->
Character vector of column names that should be treated as indices of draws.
                    Operations are done within combinations of these values. The default is c(".chain",
                    ".iteration", ".draw"), which is the same names used for chain, iteration,
                    and draw indices returned by tidy_draws(). Names in draw_indices that are
                    not found in the data are ignored.

<a id="p023-b008"></a>

<!-- p023-b008 -->
character vector of names of groups to ignore by default in the input grouping.
                    This is primarily provided to make it easier to pipe output of add_epred_draws()
                    into this function, as that function provides a ".row" output column that is
                    grouped, but which is virtually never desired to group by when using compare_levels.

<a id="p023-b009"></a>

<!-- p023-b009 -->
Details

<a id="p023-b010"></a>

<!-- p023-b010 -->
This function simplifies conducting comparisons across levels of some variable in a tidy data frame
     of draws. It applies fun to all values of variable for each pair of levels of by as selected by

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24                                                                         compare_levels

<a id="p024-b002"></a>

<!-- p024-b002 -->
comparison. By default, all pairwise comparisons are generated if by is an unordered factor and
    ordered comparisons are made if by is ordered.
    The included comparison types are:

<a id="p024-b003"></a>

<!-- p024-b003 -->
• ordered: compare each level i with level i - 1; e.g. fun(i, i - 1)
        • pairwise: compare each level of by with every other level.
        • control: compare each level of by with the first level of by. If you wish to compare with a

<a id="p024-b004"></a>

<!-- p024-b004 -->
different level, you can first apply relevel() to by to set the control (reference) level.
        • default: use ordered if is.ordered(by) and pairwise otherwise.

<a id="p024-b005"></a>

<!-- p024-b005 -->
Value

<a id="p024-b006"></a>

<!-- p024-b006 -->
A data.frame with the same columns as data, except that the by column contains a symbolic
     representation of the comparison of pairs of levels of by in data, and variable contains the result
     of that comparison.

<a id="p024-b007"></a>

<!-- p024-b007 -->
Author(s)
     Matthew Kay

<a id="p024-b008"></a>

<!-- p024-b008 -->
See Also
     emmeans_comparison() to use emmeans-style contrast methods with compare_levels().

<a id="p024-b009"></a>

<!-- p024-b009 -->
Examples

<a id="p024-b010"></a>

<!-- p024-b010 -->
library(dplyr)
      library(ggplot2)

<a id="p024-b011"></a>

<!-- p024-b011 -->
data(RankCorr, package = "ggdist")

<a id="p024-b012"></a>

<!-- p024-b012 -->
# Let's do all pairwise comparisons of b[i,1]:
    RankCorr %>%

<a id="p024-b013"></a>

<!-- p024-b013 -->
spread_draws(b[i,j]) %>%
       filter(j == 1) %>%
       compare_levels(b, by = i) %>%
       median_qi()

<a id="p024-b014"></a>

<!-- p024-b014 -->
# Or let's plot all comparisons against the first   level  (control):
    RankCorr %>%                                        %>%

<a id="p024-b015"></a>

<!-- p024-b015 -->
spread_draws(b[i,j]) %>%
       filter(j == 1) %>%
       compare_levels(b, by = i, comparison = control)
       ggplot(aes(x = b, y = i)) +
       stat_halfeye()

<a id="p024-b016"></a>

<!-- p024-b016 -->
# Or let's plot comparisons of all levels of j within
    # all levels of i
    RankCorr %>%

<a id="p024-b017"></a>

<!-- p024-b017 -->
spread_draws(b[i,j]) %>%
       group_by(i) %>%

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
compose_data                                                                                        25

<a id="p025-b002"></a>

<!-- p025-b002 -->
compare_levels(b, by = j) %>%
ggplot(aes(x = b, y = j)) +
stat_halfeye() +
facet_grid(cols = vars(i))

<a id="p025-b003"></a>

<!-- p025-b003 -->
compose_data  Compose data for input into a Bayesian model

<a id="p025-b004"></a>

<!-- p025-b004 -->
Description
     Compose data into a list suitable to be passed into a Bayesian model (JAGS, BUGS, Stan, etc).

<a id="p025-b005"></a>

<!-- p025-b005 -->
Usage
     compose_data(..., .n_name = n_prefix("n"))

<a id="p025-b006"></a>

<!-- p025-b006 -->
Arguments     Data to be composed into a list suitable for being passed into Stan, JAGS,
     ...      etc. Named arguments will have their name used as the name argument to
              as_data_list when translated; unnamed arguments that are not lists or data
     .n_name  frames will have their bare value (passed through make.names) used as the name
              argument to as_data_list. Each argument is evaluated using eval_tidy in an

<a id="p025-b007"></a>

<!-- p025-b007 -->
environment that includes all list items composed so far.

<a id="p025-b008"></a>

<!-- p025-b008 -->
A function that is used to form dimension index variables (a variable whose
              value is number of levels in a factor or the length of a data frame in ...). For
              example, if a data frame with 20 rows and a factor "foo" (having 3 levels) is
              passed to compose_data, the list returned by compose_data will include an el-
              ement named .n_name("foo"), which by default would be "n_foo", containing
              the value 3, and a column named "n" containing the value 20. See n_prefix().

<a id="p025-b009"></a>

<!-- p025-b009 -->
Details

<a id="p025-b010"></a>

<!-- p025-b010 -->
This function recursively translates each argument into list elements using as_data_list(), merg-
     ing all resulting lists together. By default this means that:

<a id="p025-b011"></a>

<!-- p025-b011 -->
• numerics are included as-is.
         • logicals are translated into numeric using as.numeric().
         • factors are translated into numeric using as.numeric(), and an additional element named

<a id="p025-b012"></a>

<!-- p025-b012 -->
.n_name(argument_name) is added with the number of levels in the factor. The default
            .n_name function prefixes "n_" before the factor name; e.g. a factor named foo will have
            an element named n_foo added containing the number of levels in foo.

<a id="p025-b013"></a>

<!-- p025-b013 -->
• character vectors are converted into factors then translated into numeric in the same manner
            as factors are.

<a id="p025-b014"></a>

<!-- p025-b014 -->
• lists are translated by translating all elements of the list (recursively) and adding them to the
            result.

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26                                                                           compose_data

<a id="p026-b002"></a>

<!-- p026-b002 -->
• data.frames are translated by translating every column of the data.frame and adding them to
          the result. A variable named "n" (or .n_name(argument_name) if the data.frame is passed as
          a named argument argument_name) is also added containing the number of rows in the data
          frame.

<a id="p026-b003"></a>

<!-- p026-b003 -->
• NULL values are dropped. Setting a named argument to NULL can be used to drop that item
          from the resulting list (if an unwanted element was added to the list by a previous argument,
          such as a column from a data frame that is not needed in the model).

<a id="p026-b004"></a>

<!-- p026-b004 -->
• all other types are dropped (and a warning given)

<a id="p026-b005"></a>

<!-- p026-b005 -->
As in functions like dplyr::mutate(), each expression is evaluated in an environment containing
    the data list built up so far.

<a id="p026-b006"></a>

<!-- p026-b006 -->
For example, this means that if the first argument to compose_data is a data frame, subsequent
    arguments can include direct references to columns from that data frame. This allows you, for
    example, to easily use x_at_y() to generate indices for nested models.

<a id="p026-b007"></a>

<!-- p026-b007 -->
If you wish to add support for additional types not described above, provide an implementation of
    as_data_list() for the type. See the implementations of as_data_list.numeric, as_data_list.logical,
    etc for examples.

<a id="p026-b008"></a>

<!-- p026-b008 -->
Value
     A list where each element is a translated variable as described above.

<a id="p026-b009"></a>

<!-- p026-b009 -->
Author(s)
     Matthew Kay

<a id="p026-b010"></a>

<!-- p026-b010 -->
See Also
     x_at_y(), spread_draws(), gather_draws().

<a id="p026-b011"></a>

<!-- p026-b011 -->
Examples

<a id="p026-b012"></a>

<!-- p026-b012 -->
library(magrittr)

<a id="p026-b013"></a>

<!-- p026-b013 -->
df = data.frame(
         plot = factor(paste0("p", rep(1:8, times = 2))),
         site = factor(paste0("s", rep(1:4, each = 2, times = 2)))

<a id="p026-b014"></a>

<!-- p026-b014 -->
)

<a id="p026-b015"></a>

<!-- p026-b015 -->
# without changing `.n_name`, compose_data() will prefix indices
      # with "n" by default
      df %>%

<a id="p026-b016"></a>

<!-- p026-b016 -->
compose_data()

<a id="p026-b017"></a>

<!-- p026-b017 -->
# you can use n_prefix() to define a different prefix (e.g. "N"):
      df %>%

<a id="p026-b018"></a>

<!-- p026-b018 -->
compose_data(.n_name = n_prefix("N"))

<a id="p026-b019"></a>

<!-- p026-b019 -->
# If you have nesting, you may want a nested index, which can be generated using x_at_y()
      # Here, site[p] will give the site for plot p

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
data_list                                                           27

<a id="p027-b002"></a>

<!-- p027-b002 -->
df %>%
   compose_data(site = x_at_y(site, plot))

<a id="p027-b003"></a>

<!-- p027-b003 -->
data_list  Data lists for input into Bayesian models

<a id="p027-b004"></a>

<!-- p027-b004 -->
Description

<a id="p027-b005"></a>

<!-- p027-b005 -->
Functions used by compose_data() to create lists of data suitable for input into a Bayesian model-
     ing function. These functions typically should not be called directly (instead use compose_data()),
     but are exposed for the rare cases in which you may need to provide your own conversion routines
     for a data type not already supported (see Details).

<a id="p027-b006"></a>

<!-- p027-b006 -->
Usage
     data_list(...)

<a id="p027-b007"></a>

<!-- p027-b007 -->
as_data_list(object, name = "", ...)

<a id="p027-b008"></a>

<!-- p027-b008 -->
## Default S3 method:
     as_data_list(object, name = "", ...)

<a id="p027-b009"></a>

<!-- p027-b009 -->
## S3 method for class 'numeric'
     as_data_list(object, name = "", scalar_as_array = FALSE, ...)

<a id="p027-b010"></a>

<!-- p027-b010 -->
## S3 method for class 'logical'
     as_data_list(object, name = "", ...)

<a id="p027-b011"></a>

<!-- p027-b011 -->
## S3 method for class 'factor'
     as_data_list(object, name = "", .n_name = n_prefix("n"), ...)

<a id="p027-b012"></a>

<!-- p027-b012 -->
## S3 method for class 'character'
     as_data_list(object, name = "", ...)

<a id="p027-b013"></a>

<!-- p027-b013 -->
## S3 method for class 'list'
     as_data_list(object, name = "", ...)

<a id="p027-b014"></a>

<!-- p027-b014 -->
## S3 method for class 'data.frame'
     as_data_list(object, name = "", .n_name = n_prefix("n"), ...)

<a id="p027-b015"></a>

<!-- p027-b015 -->
## S3 method for class 'data_list'
     as_data_list(object, name = "", ...)

<a id="p027-b016"></a>

<!-- p027-b016 -->
Arguments  Additional arguments passed to other implementations of as_data_list, or for
     ...   data_list, passed to list().

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28                                                                                        data_list

<a id="p028-b002"></a>

<!-- p028-b002 -->
object            The object to convert (see Details).

<a id="p028-b003"></a>

<!-- p028-b003 -->
name              The name of the element in the returned list corresponding to this object.

<a id="p028-b004"></a>

<!-- p028-b004 -->
scalar_as_array

<a id="p028-b005"></a>

<!-- p028-b005 -->
If TRUE, returns single scalars as an 1-dimensional array with one element. This
                      is used by as_data_list.data.frame to ensure that columns from a data frame

<a id="p028-b006"></a>

<!-- p028-b006 -->
with only one row are still returned as arrays instead of scalars.

<a id="p028-b007"></a>

<!-- p028-b007 -->
.n_name           A function that is used to form variables storing the number of rows in data
                      frames or the number of levels in factors in ...). For example, if a factor with
                      name = "foo" (having three levels) is passed in, the list returned will include an
                      element named .n_name("foo"), which by default would be "n_foo", contain-

<a id="p028-b008"></a>

<!-- p028-b008 -->
ing the value 3.

<a id="p028-b009"></a>

<!-- p028-b009 -->
Details

<a id="p028-b010"></a>

<!-- p028-b010 -->
data_list creates a list with class c("data_list", "list") instead of c("list"), but largely
     otherwise acts like the list() function.
     as_data_list recursively translates its first argument into list elements, concatenating all resulting
     lists together. By default this means that:

<a id="p028-b011"></a>

<!-- p028-b011 -->
• numerics are included as-is.
         • logicals are translated into numeric using as.numeric().
         • factors are translated into numeric using as.numeric(), and an additional element named

<a id="p028-b012"></a>

<!-- p028-b012 -->
.n_name(name) is added with the number of levels in the factor.

<a id="p028-b013"></a>

<!-- p028-b013 -->
• character vectors are converted into factors then translated into numeric in the same manner
            as factors are.

<a id="p028-b014"></a>

<!-- p028-b014 -->
• lists are translated by translating all elements of the list (recursively) and adding them to the
            result.

<a id="p028-b015"></a>

<!-- p028-b015 -->
• data.frames are translated by translating every column of the data.frame and adding them to the
            result. A variable named "n" (or .n_name(name) if name is not "") is also added containing
            the number of rows in the data frame.

<a id="p028-b016"></a>

<!-- p028-b016 -->
• all other types are dropped (and a warning given)

<a id="p028-b017"></a>

<!-- p028-b017 -->
If you wish to add support for additional types not described above, provide an implementation of
     as_data_list() for the type. See the implementations of as_data_list.numeric, as_data_list.logical,
     etc for examples.

<a id="p028-b018"></a>

<!-- p028-b018 -->
Value

<a id="p028-b019"></a>

<!-- p028-b019 -->
An object of class c("data_list", "list"), where each element is a translated variable as de-
     scribed above.

<a id="p028-b020"></a>

<!-- p028-b020 -->
Author(s)
     Matthew Kay

<a id="p028-b021"></a>

<!-- p028-b021 -->
See Also
     compose_data().

<a id="page-029"></a>

## PDF page 29

<a id="p029-b001"></a>

<!-- p029-b001 -->
density_bins                                                                    29

<a id="p029-b002"></a>

<!-- p029-b002 -->
Examples

<a id="p029-b003"></a>

<!-- p029-b003 -->
# Typically these functions should not be used directly.
      # See the compose_data function for examples of how to translate
      # data in lists for input to Bayesian modeling functions.

<a id="p029-b004"></a>

<!-- p029-b004 -->
density_bins  Density bins and histogram bins as data frames

<a id="p029-b005"></a>

<!-- p029-b005 -->
Description

<a id="p029-b006"></a>

<!-- p029-b006 -->
Generates a data frame of bins representing the kernel density (or histogram) of a vector, suitable
     for use in generating predictive distributions for visualization. These functions were originally
     designed for use with the now-deprecated predict_curve(), and may be deprecated in the future.

<a id="p029-b007"></a>

<!-- p029-b007 -->
Usage
     density_bins(x, n = 101, ...)

<a id="p029-b008"></a>

<!-- p029-b008 -->
histogram_bins(x, n = 30, breaks = n, ...)

<a id="p029-b009"></a>

<!-- p029-b009 -->
Arguments     A numeric vector

<a id="p029-b010"></a>

<!-- p029-b010 -->
x        Number of bins
     n
     ...      Additional arguments passed to density() or hist().
     breaks
              Used to set bins for histogram_bins. Can be number of bins (by default it is
              set to the value of n) or a method for setting bins. See the breaks argument of
              hist().

<a id="p029-b011"></a>

<!-- p029-b011 -->
Details

<a id="p029-b012"></a>

<!-- p029-b012 -->
These functions are simple wrappers to density() and hist() that compute density estimates
     and return their results in a consistent format: a data frame of bins suitable for use with the now-
     deprecated predict_curve().
     density_bins computes a kernel density estimate using density().
     histogram_bins computes a density histogram using hist().

<a id="p029-b013"></a>

<!-- p029-b013 -->
Value

<a id="p029-b014"></a>

<!-- p029-b014 -->
A data frame representing bins and their densities with the following columns:

<a id="p029-b015"></a>

<!-- p029-b015 -->
mid           Bin midpoint
lower         Lower endpoint of each bin
upper         Upper endpoint of each bin
density       Density estimate of the bin

<a id="page-030"></a>

## PDF page 30

<a id="p030-b001"></a>

<!-- p030-b001 -->
30                   emmeans_comparison

<a id="p030-b002"></a>

<!-- p030-b002 -->
Author(s)
     Matthew Kay

<a id="p030-b003"></a>

<!-- p030-b003 -->
See Also

<a id="p030-b004"></a>

<!-- p030-b004 -->
See add_predicted_draws() and stat_lineribbon() for a better approach. These functions
     may be deprecated in the future.

<a id="p030-b005"></a>

<!-- p030-b005 -->
Examples

<a id="p030-b006"></a>

<!-- p030-b006 -->
## Not run:

<a id="p030-b007"></a>

<!-- p030-b007 -->
library(ggplot2)
      library(dplyr)
      library(brms)
      library(modelr)

<a id="p030-b008"></a>

<!-- p030-b008 -->
theme_set(theme_light())

<a id="p030-b009"></a>

<!-- p030-b009 -->
m_mpg = brm(mpg ~ hp * cyl, data = mtcars)

<a id="p030-b010"></a>

<!-- p030-b010 -->
step = 1
      mtcars %>%

<a id="p030-b011"></a>

<!-- p030-b011 -->
group_by(cyl) %>%
         data_grid(hp = seq_range(hp, by = step)) %>%
         add_predicted_draws(m_mpg) %>%
         summarise(density_bins(.prediction), .groups = "drop") %>%
         ggplot() +
         geom_rect(aes(

<a id="p030-b012"></a>

<!-- p030-b012 -->
xmin = hp - step/2, ymin = lower, ymax = upper, xmax = hp + step/2,
            fill = ordered(cyl), alpha = density
         )) +
         geom_point(aes(x = hp, y = mpg, fill = ordered(cyl)), shape = 21, data = mtcars) +
         scale_alpha_continuous(range = c(0, 1)) +
         scale_fill_brewer(palette = "Set2")

<a id="p030-b013"></a>

<!-- p030-b013 -->
## End(Not run)

<a id="p030-b014"></a>

<!-- p030-b014 -->
emmeans_comparison Use emmeans contrast methods with compare_levels

<a id="p030-b015"></a>

<!-- p030-b015 -->
Description
     Convert emmeans contrast methods into comparison functions suitable for use with compare_levels().

<a id="p030-b016"></a>

<!-- p030-b016 -->
Usage
     emmeans_comparison(method, ...)

<a id="page-031"></a>

## PDF page 31

<a id="p031-b001"></a>

<!-- p031-b001 -->
emmeans_comparison                                                          31

<a id="p031-b002"></a>

<!-- p031-b002 -->
Arguments           An emmeans-style contrast method. One of: (1) a string specifying the name
     method         of an emmeans contrast method, like "pairwise", "trt.vs.ctrl", "eff"; or
                    (2) an emmeans-style contrast function itself, like emmeans::pairwise.emmc,
     ...            emmeans::trt.vs.ctrl.emmc, etc, or a custom function that takes a vector of factor
                    levels and returns a contrast matrix.

<a id="p031-b003"></a>

<!-- p031-b003 -->
Arguments passed on to the contrast method.

<a id="p031-b004"></a>

<!-- p031-b004 -->
Details

<a id="p031-b005"></a>

<!-- p031-b005 -->
Given an emmeans contrast method name as a string (e.g., "pairwise", "trt.vs.ctrl", etc) or an
     emmeans-style contrast function (e.g., emmeans::pairwise.emmc, emmeans::trt.vs.ctrl.emmc, etc),
     emmeans_comparison() returns a new function that can be used in the comparison argument to
     compare_levels() to compute those contrasts.

<a id="p031-b006"></a>

<!-- p031-b006 -->
Value

<a id="p031-b007"></a>

<!-- p031-b007 -->
A function that takes a single argument, var, containing a variable to generate contrasts for (e.g.,
     a factor or a character vector) and returns a function that generates a list of named unevaluated
     expressions representing different contrasts of that variable. This function is suitable to be used as
     the comparison argument in compare_levels().

<a id="p031-b008"></a>

<!-- p031-b008 -->
Author(s)
     Matthew Kay

<a id="p031-b009"></a>

<!-- p031-b009 -->
See Also

<a id="p031-b010"></a>

<!-- p031-b010 -->
compare_levels(), emmeans::contrast-methods. See gather_emmeans_draws() for a different
     approach to using emmeans with tidybayes.

<a id="p031-b011"></a>

<!-- p031-b011 -->
Examples

<a id="p031-b012"></a>

<!-- p031-b012 -->
library(dplyr)
library(ggplot2)

<a id="p031-b013"></a>

<!-- p031-b013 -->
data(RankCorr, package = "ggdist")

<a id="p031-b014"></a>

<!-- p031-b014 -->
# emmeans contrast methods return matrices. E.g. the "eff" comparison
# compares each level to the average of all levels:
emmeans:::eff.emmc(c("a","b","c","d"))

<a id="p031-b015"></a>

<!-- p031-b015 -->
# tidybayes::compare_levels() can't use a contrast matrix like this
# directly; it takes arbitrary expressions of factor levels. But
# we can use `emmeans_comparison` to generate the equivalent expressions:
emmeans_comparison("eff")(c("a","b","c","d"))

<a id="p031-b016"></a>

<!-- p031-b016 -->
# We can use the "eff" comparison type with `compare_levels()` as follows:
RankCorr %>%

<a id="page-032"></a>

## PDF page 32

<a id="p032-b001"></a>

<!-- p032-b001 -->
32                                                                              gather_draws

<a id="p032-b002"></a>

<!-- p032-b002 -->
spread_draws(b[i,j]) %>%
         filter(j == 1) %>%
         compare_levels(b, by = i, comparison = emmeans_comparison("eff")) %>%
         median_qi()

<a id="p032-b003"></a>

<!-- p032-b003 -->
gather_draws       Extract draws of variables in a Bayesian model fit into a tidy data
                   format

<a id="p032-b004"></a>

<!-- p032-b004 -->
Description

<a id="p032-b005"></a>

<!-- p032-b005 -->
Extract draws from a Bayesian model for one or more variables (possibly with named dimensions)
     into one of two types of long-format data frames.

<a id="p032-b006"></a>

<!-- p032-b006 -->
Usage

<a id="p032-b007"></a>

<!-- p032-b007 -->
gather_draws(      c(".chain",  ".iteration",  ".draw"),
   model,
   ...,
   regex = FALSE,
   sep = "[, ]",
   ndraws = NULL,
   seed = NULL,
   draw_indices =
   n

<a id="p032-b008"></a>

<!-- p032-b008 -->
)

<a id="p032-b009"></a>

<!-- p032-b009 -->
spread_draws(      c(".chain",  ".iteration",  ".draw"),
   model,
   ...,
   regex = FALSE,
   sep = "[, ]",
   ndraws = NULL,
   seed = NULL,
   draw_indices =
   n

<a id="p032-b010"></a>

<!-- p032-b010 -->
)

<a id="p032-b011"></a>

<!-- p032-b011 -->
Arguments     A supported Bayesian model fit. Tidybayes supports a variety of model objects;
     model    for a full list of supported models, see tidybayes-models.
     ...
     regex    Expressions in the form of variable_name[dimension_1, dimension_2, ...]
              | wide_dimension. See Details.

<a id="p032-b012"></a>

<!-- p032-b012 -->
If TRUE, variable names are treated as regular expressions and all column match-
              ing the regular expression and number of dimensions are included in the output.
              Default FALSE.

<a id="page-033"></a>

## PDF page 33

<a id="p033-b001"></a>

<!-- p033-b001 -->
gather_draws  33

<a id="p033-b002"></a>

<!-- p033-b002 -->
sep           Separator used to separate dimensions in variable names, as a regular expression.
ndraws
seed          The number of draws to return, or NULL to return all draws.
draw_indices
              A seed to use when subsampling draws (i.e. when ndraws is not NULL).
n
              Character vector of column names that should be treated as indices of draws.
              Operations are done within combinations of these values. The default is c(".chain",
              ".iteration", ".draw"), which is the same names used for chain, iteration,
              and draw indices returned by tidy_draws(). Names in draw_indices that are
              not found in the data are ignored.

<a id="p033-b003"></a>

<!-- p033-b003 -->
(Deprecated). Use ndraws.

<a id="p033-b004"></a>

<!-- p033-b004 -->
Details

<a id="p033-b005"></a>

<!-- p033-b005 -->
Imagine a JAGS or Stan fit named model. The model may contain a variable named b[i,v] (in the
     JAGS or Stan language) with dimension i in 1:100 and dimension v in 1:3. However, the default
     format for draws returned from JAGS or Stan in R will not reflect this indexing structure, instead
     they will have multiple columns with names like "b[1,1]", "b[2,1]", etc.
     spread_draws and gather_draws provide a straightforward syntax to translate these columns back
     into properly-indexed variables in two different tidy data frame formats, optionally recovering di-
     mension types (e.g. factor levels) as it does so.
     spread_draws and gather_draws return data frames already grouped by all dimensions used on
     the variables you specify.
     The difference between spread_draws is that names of variables in the model will be spread across
     the data frame as column names, whereas gather_draws will gather variables into a single column
     named ".variable" and place values of variables into a column named ".value". To use nam-
     ing schemes from other packages (such as broom), consider passing results through functions like
     to_broom_names() or to_ggmcmc_names().
     For example, spread_draws(model, a[i], b[i,v]) might return a grouped data frame (grouped
     by i and v), with:

<a id="p033-b006"></a>

<!-- p033-b006 -->
• column ".chain": the chain number. NA if not applicable to the model type; this is typically
            only applicable to MCMC algorithms.

<a id="p033-b007"></a>

<!-- p033-b007 -->
• column ".iteration": the iteration number. Guaranteed to be unique within-chain only. NA
            if not applicable to the model type; this is typically only applicable to MCMC algorithms.

<a id="p033-b008"></a>

<!-- p033-b008 -->
• column ".draw": a unique number for each draw from the posterior. Order is not guaranteed
            to be meaningful.

<a id="p033-b009"></a>

<!-- p033-b009 -->
• column "i": value in 1:5
         • column "v": value in 1:10
         • column "a": value of "a[i]" for draw ".draw"
         • column "b": value of "b[i,v]" for draw ".draw"

<a id="p033-b010"></a>

<!-- p033-b010 -->
gather_draws(model, a[i], b[i,v]) on the same model would return a grouped data frame
     (grouped by i and v), with:

<a id="p033-b011"></a>

<!-- p033-b011 -->
• column ".chain": the chain number
         • column ".iteration": the iteration number

<a id="page-034"></a>

## PDF page 34

<a id="p034-b001"></a>

<!-- p034-b001 -->
34                                                gather_draws

<a id="p034-b002"></a>

<!-- p034-b002 -->
• column ".draw": the draw number
        • column "i": value in 1:5
        • column "v": value in 1:10, or NA if ".variable" is "a".
        • column ".variable": value in c("a", "b").
        • column ".value": value of "a[i]" (when ".variable" is "a") or "b[i,v]" (when ".variable"

<a id="p034-b003"></a>

<!-- p034-b003 -->
is "b") for draw ".draw"

<a id="p034-b004"></a>

<!-- p034-b004 -->
spread_draws and gather_draws can use type information applied to the model object by recover_types()
    to convert columns back into their original types. This is particularly helpful if some of the dimen-
    sions in your model were originally factors. For example, if the v dimension in the original data
    frame data was a factor with levels c("a","b","c"), then we could use recover_types before
    spread_draws:

<a id="p034-b005"></a>

<!-- p034-b005 -->
model %>%
     recover_types(data)
     spread_draws(model, b[i,v])

<a id="p034-b006"></a>

<!-- p034-b006 -->
Which would return the same data frame as above, except the "v" column would be a value in
    c("a","b","c") instead of 1:3.

<a id="p034-b007"></a>

<!-- p034-b007 -->
For variables that do not share the same subscripts (or share some but not all subscripts), we can
    supply their specifications separately. For example, if we have a variable d[i] with the same i
    subscript as b[i,v], and a variable x with no subscripts, we could do this:

<a id="p034-b008"></a>

<!-- p034-b008 -->
spread_draws(model, x, d[i], b[i,v])

<a id="p034-b009"></a>

<!-- p034-b009 -->
Which is roughly equivalent to this:

<a id="p034-b010"></a>

<!-- p034-b010 -->
spread_draws(model, x) %>%
     inner_join(spread_draws(model, d[i])) %>%
     inner_join(spread_draws(model, b[i,v])) %>%
     group_by(i,v)

<a id="p034-b011"></a>

<!-- p034-b011 -->
Similarly, this:
    gather_draws(model, x, d[i], b[i,v])

<a id="p034-b012"></a>

<!-- p034-b012 -->
Is roughly equivalent to this:

<a id="p034-b013"></a>

<!-- p034-b013 -->
bind_rows(
     gather_draws(model, x),
     gather_draws(model, d[i]),
     gather_draws(model, b[i,v])

<a id="p034-b014"></a>

<!-- p034-b014 -->
)

<a id="p034-b015"></a>

<!-- p034-b015 -->
The c and cbind functions can be used to combine multiple variable names that have the same
    dimensions. For example, if we have several variables with the same subscripts i and v, we could
    do either of these:

<a id="page-035"></a>

## PDF page 35

<a id="p035-b001"></a>

<!-- p035-b001 -->
gather_draws                                              35

<a id="p035-b002"></a>

<!-- p035-b002 -->
spread_draws(model, c(w, x, y, z)[i,v])
spread_draws(model, cbind(w, x, y, z)[i,v]) # equivalent

<a id="p035-b003"></a>

<!-- p035-b003 -->
Each of which is roughly equivalent to this:

<a id="p035-b004"></a>

<!-- p035-b004 -->
spread_draws(model, w[i,v], x[i,v], y[i,v], z[i,v])

<a id="p035-b005"></a>

<!-- p035-b005 -->
Besides being more compact, the c()-style syntax is currently also faster (though that may change).
Dimensions can be omitted from the resulting data frame by leaving their names blank; e.g. spread_draws(model,
b[,v]) will omit the first dimension of b from the output. This is useful if a dimension is known to
contain all the same value in a given model.
The shorthand .. can be used to specify one column that should be put into a wide format and
whose names will be the base variable name, plus a dot ("."), plus the value of the dimension at ...
For example:
spread_draws(model, b[i,..]) would return a grouped data frame (grouped by i), with:

<a id="p035-b006"></a>

<!-- p035-b006 -->
• column ".chain": the chain number
    • column ".iteration": the iteration number
    • column ".draw": the draw number
    • column "i": value in 1:20
    • column "b.1": value of "b[i,1]" for draw ".draw"
    • column "b.2": value of "b[i,2]" for draw ".draw"
    • column "b.3": value of "b[i,3]" for draw ".draw"

<a id="p035-b007"></a>

<!-- p035-b007 -->
An optional clause in the form | wide_dimension can also be used to put the data frame into a
wide format based on wide_dimension. For example, this:

<a id="p035-b008"></a>

<!-- p035-b008 -->
spread_draws(model, b[i,v] | v)

<a id="p035-b009"></a>

<!-- p035-b009 -->
is roughly equivalent to this:

<a id="p035-b010"></a>

<!-- p035-b010 -->
spread_draws(model, b[i,v]) %>% spread(v,b)

<a id="p035-b011"></a>

<!-- p035-b011 -->
The main difference between using the | syntax instead of the .. syntax is that the | syntax respects
prototypes applied to dimensions with recover_types(), and thus can be used to get columns with
nicer names. For example:

<a id="p035-b012"></a>

<!-- p035-b012 -->
model %>% recover_types(data) %>% spread_draws(b[i,v] | v)

<a id="p035-b013"></a>

<!-- p035-b013 -->
would return a grouped data frame (grouped by i), with:
    • column ".chain": the chain number
    • column ".iteration": the iteration number
    • column ".draw": the draw number

<a id="page-036"></a>

## PDF page 36

<a id="p036-b001"></a>

<!-- p036-b001 -->
36                                                     gather_draws

<a id="p036-b002"></a>

<!-- p036-b002 -->
• column "i": value in 1:20
        • column "a": value of "b[i,1]" for draw ".draw"
        • column "b": value of "b[i,2]" for draw ".draw"
        • column "c": value of "b[i,3]" for draw ".draw"

<a id="p036-b003"></a>

<!-- p036-b003 -->
The shorthand . can be used to specify columns that should be nested into vectors, matrices, or
    n-dimensional arrays (depending on how many dimensions are specified with .).
    For example, spread_draws(model, a[.], b[.,.]) might return a data frame, with:

<a id="p036-b004"></a>

<!-- p036-b004 -->
• column ".chain": the chain number.
        • column ".iteration": the iteration number.
        • column ".draw": a unique number for each draw from the posterior.
        • column "a": a list column of vectors.
        • column "b": a list column of matrices.

<a id="p036-b005"></a>

<!-- p036-b005 -->
Ragged arrays are turned into non-ragged arrays with missing entries given the value NA.
    Finally, variable names can be regular expressions by setting regex = TRUE; e.g.:

<a id="p036-b006"></a>

<!-- p036-b006 -->
spread_draws(model, `b_.*`[i], regex = TRUE)

<a id="p036-b007"></a>

<!-- p036-b007 -->
Would return a tidy data frame with variables starting with b_ and having one dimension.

<a id="p036-b008"></a>

<!-- p036-b008 -->
Value
     A data frame.

<a id="p036-b009"></a>

<!-- p036-b009 -->
Author(s)
     Matthew Kay

<a id="p036-b010"></a>

<!-- p036-b010 -->
See Also
     spread_rvars(), recover_types(), compose_data().

<a id="p036-b011"></a>

<!-- p036-b011 -->
Examples
      library(dplyr)
      library(ggplot2)

<a id="p036-b012"></a>

<!-- p036-b012 -->
data(RankCorr, package = "ggdist")

<a id="p036-b013"></a>

<!-- p036-b013 -->
RankCorr %>%
         spread_draws(b[i, j])

<a id="p036-b014"></a>

<!-- p036-b014 -->
RankCorr %>%
         spread_draws(b[i, j], tau[i], u_tau[i])

<a id="p036-b015"></a>

<!-- p036-b015 -->
RankCorr %>%

<a id="page-037"></a>

## PDF page 37

<a id="p037-b001"></a>

<!-- p037-b001 -->
gather_emmeans_draws                                                                         37

<a id="p037-b002"></a>

<!-- p037-b002 -->
gather_draws(b[i, j], tau[i], u_tau[i])

<a id="p037-b003"></a>

<!-- p037-b003 -->
RankCorr %>%
   gather_draws(tau[i], typical_r) %>%
   median_qi()

<a id="p037-b004"></a>

<!-- p037-b004 -->
gather_emmeans_draws  Extract a tidy data frame of draws of posterior distributions of "es-
                      timated marginal means" (emmeans/lsmeans) from a Bayesian model
                      fit.

<a id="p037-b005"></a>

<!-- p037-b005 -->
Description

<a id="p037-b006"></a>

<!-- p037-b006 -->
Extract draws from the result of a call to emmeans::emmeans() (formerly lsmeans) or emmeans::ref_grid()
     applied to a Bayesian model.

<a id="p037-b007"></a>

<!-- p037-b007 -->
Usage
     gather_emmeans_draws(object, value = ".value", ...)

<a id="p037-b008"></a>

<!-- p037-b008 -->
## Default S3 method:
     gather_emmeans_draws(object, value = ".value", ...)

<a id="p037-b009"></a>

<!-- p037-b009 -->
## S3 method for class 'emm_list'
     gather_emmeans_draws(object, value = ".value", grid = ".grid", ...)

<a id="p037-b010"></a>

<!-- p037-b010 -->
Arguments    An emmGrid object such as returned by emmeans::ref_grid() or emmeans::emmeans().
     object
     value   The name of the output column to use to contain the values of draws. Defaults
             to ".value".
     ...
             Additional arguments passed to the underlying method for the type of object
     grid    given.

<a id="p037-b011"></a>

<!-- p037-b011 -->
If object is an emmeans::emm_list(), the name of the output column to use to
             contain the name of the reference grid that a given row corresponds to. Defaults
             to ".grid".

<a id="p037-b012"></a>

<!-- p037-b012 -->
Details

<a id="p037-b013"></a>

<!-- p037-b013 -->
emmeans::emmeans() provides a convenient syntax for generating draws from "estimated marginal
     means" from a model, and can be applied to various Bayesian models, like rstanarm::stanreg-objects
     and MCMCglmm::MCMCglmm(). Given a emmeans::ref_grid() object as returned by functions like
     emmeans::ref_grid() or emmeans::emmeans() applied to a Bayesian model, gather_emmeans_draws
     returns a tidy format data frame of draws from the marginal posterior distributions generated by
     emmeans::emmeans().

<a id="page-038"></a>

## PDF page 38

<a id="p038-b001"></a>

<!-- p038-b001 -->
38                       gather_emmeans_draws

<a id="p038-b002"></a>

<!-- p038-b002 -->
Value

<a id="p038-b003"></a>

<!-- p038-b003 -->
A tidy data frame of draws. The columns of the reference grid are returned as-is, with an additional
     column called .value (by default) containing marginal draws. The resulting data frame is grouped
     by the columns from the reference grid to make use of summary functions like point_interval()
     straightforward.

<a id="p038-b004"></a>

<!-- p038-b004 -->
If object is an emmeans::emm_list(), which contains estimates from different reference grids, an
     additional column with the default name of ".grid" is added to indicate the reference grid for each
     row in the output. The name of this column is controlled by the grid argument.

<a id="p038-b005"></a>

<!-- p038-b005 -->
Author(s)
     Matthew Kay

<a id="p038-b006"></a>

<!-- p038-b006 -->
See Also
     emmeans::emmeans()

<a id="p038-b007"></a>

<!-- p038-b007 -->
Examples

<a id="p038-b008"></a>

<!-- p038-b008 -->
## Not run:

<a id="p038-b009"></a>

<!-- p038-b009 -->
library(dplyr)
      library(magrittr)
      library(brms)
      library(emmeans)

<a id="p038-b010"></a>

<!-- p038-b010 -->
# Here's an example dataset with a categorical predictor (`condition`) with several levels:
      set.seed(5)
      n = 10
      n_condition = 5
      ABC = tibble(

<a id="p038-b011"></a>

<!-- p038-b011 -->
condition = rep(c("A","B","C","D","E"), n),
         response = rnorm(n * 5, c(0,1,2,1,-1), 0.5)
      )

<a id="p038-b012"></a>

<!-- p038-b012 -->
m = brm(response ~ condition, data = ABC,
         # 1 chain / few iterations just so example runs quickly
         # do not use in practice
         chains = 1, iter = 500)

<a id="p038-b013"></a>

<!-- p038-b013 -->
# Once we've fit the model, we can use emmeans() (and functions
      # from that package) to get whatever marginal distributions we want.
      # For example, we can get marginal means by condition:
      m %>%

<a id="p038-b014"></a>

<!-- p038-b014 -->
emmeans(~ condition) %>%
         gather_emmeans_draws() %>%
         median_qi()

<a id="p038-b015"></a>

<!-- p038-b015 -->
# or we could get pairwise differences:
      m %>%

<a id="p038-b016"></a>

<!-- p038-b016 -->
emmeans(~ condition) %>%

<a id="page-039"></a>

## PDF page 39

<a id="p039-b001"></a>

<!-- p039-b001 -->
gather_pairs                                                                               39

<a id="p039-b002"></a>

<!-- p039-b002 -->
contrast(method = "pairwise") %>%
   gather_emmeans_draws() %>%
   median_qi()

<a id="p039-b003"></a>

<!-- p039-b003 -->
# see the documentation of emmeans() for more examples of types of
# contrasts supported by that packge.

<a id="p039-b004"></a>

<!-- p039-b004 -->
## End(Not run)

<a id="p039-b005"></a>

<!-- p039-b005 -->
gather_pairs           Gather pairwise combinations of values from key/value columns in a
                       long-format data frame

<a id="p039-b006"></a>

<!-- p039-b006 -->
Description

<a id="p039-b007"></a>

<!-- p039-b007 -->
Fast method for producing combinations of values in a value column for different levels of a key
     column, assuming long-format (tidy) data with an equal number of values per key. Among other
     things, this is useful for producing scatter-plot matrices.

<a id="p039-b008"></a>

<!-- p039-b008 -->
Usage

<a id="p039-b009"></a>

<!-- p039-b009 -->
gather_pairs(          only",  "upper  only",  "lower",  "upper",  "both  only",  "both")
   data,
   key,
   value,
   row = ".row",
   col = ".col",
   x = ".x",
   y = ".y",
  triangle = c("lower

<a id="p039-b010"></a>

<!-- p039-b010 -->
)

<a id="p039-b011"></a>

<!-- p039-b011 -->
Arguments        Tidy data frame.
     data        Bare name of column in data containing the key .
     key         Bare name of column in data containing the value.
     value
     row         Character vector giving the name of the output column identifying rows in the
                 matrix of pairs (takes values of key).
     col
                 Character vector giving the name of the output column identifying columns in
     x           the matrix of pairs (takes values of key).

<a id="p039-b012"></a>

<!-- p039-b012 -->
y           Character vector giving the name of the output column with x values in the
                 matrix of pairs (takes values of value).

<a id="p039-b013"></a>

<!-- p039-b013 -->
Character vector giving the name of the output column with y values in the
                 matrix of pairs (takes values of value).

<a id="page-040"></a>

## PDF page 40

<a id="p040-b001"></a>

<!-- p040-b001 -->
40                                                                                 gather_pairs

<a id="p040-b002"></a>

<!-- p040-b002 -->
triangle      Should the upper or lower triangle of the matrix of all possible combinations
                  be returned? The default, "lower only", returns the lower triangle without
                  the diagonal; "lower" returns the lower triangle with the diagonal ("upper"
                  and "upper only" operate analogously), "both" returns the full set of possible
                  combinations, and "both only" returns all combinations except the diagonal.

<a id="p040-b003"></a>

<!-- p040-b003 -->
This method is particularly useful for constructing scatterplot matrices. See

<a id="p040-b004"></a>

<!-- p040-b004 -->
examples below.

<a id="p040-b005"></a>

<!-- p040-b005 -->
Value

<a id="p040-b006"></a>

<!-- p040-b006 -->
A tidy data frame of combinations of values in key and value, with columns row and col (default
     names ".row" and ".col") containing values from key, and columns y and x (default names ".y"
     and ".x") containing values from value.

<a id="p040-b007"></a>

<!-- p040-b007 -->
Author(s)
     Matthew Kay

<a id="p040-b008"></a>

<!-- p040-b008 -->
See Also
     emmeans::emmeans()

<a id="p040-b009"></a>

<!-- p040-b009 -->
Examples

<a id="p040-b010"></a>

<!-- p040-b010 -->
library(ggplot2)
    library(dplyr)

<a id="p040-b011"></a>

<!-- p040-b011 -->
t_a = rnorm(100)
    t_b = rnorm(100, t_a * 2)
    t_c = rnorm(100)

<a id="p040-b012"></a>

<!-- p040-b012 -->
df = rbind(
       data.frame(g = "a", t = t_a),
       data.frame(g = "b", t = t_b),
       data.frame(g = "c", t = t_c)

<a id="p040-b013"></a>

<!-- p040-b013 -->
)

<a id="p040-b014"></a>

<!-- p040-b014 -->
df %>%
       gather_pairs(g, t, row = "g_row", col = "g_col", x = "t_x", y = "t_y") %>%
       ggplot(aes(t_x, t_y)) +
       geom_point() +
       facet_grid(vars(g_row), vars(g_col))

<a id="p040-b015"></a>

<!-- p040-b015 -->
df %>%
       gather_pairs(g, t, triangle = "upper") %>%
       ggplot(aes(.x, .y)) +
       geom_point() +
       facet_grid(vars(.row), vars(.col))

<a id="p040-b016"></a>

<!-- p040-b016 -->
df %>%
       gather_pairs(g, t, triangle = "both") %>%

<a id="page-041"></a>

## PDF page 41

<a id="p041-b001"></a>

<!-- p041-b001 -->
gather_rvars                                                                       41

<a id="p041-b002"></a>

<!-- p041-b002 -->
ggplot(aes(.x, .y)) +
   geom_point() +
   facet_grid(vars(.row), vars(.col))

<a id="p041-b003"></a>

<!-- p041-b003 -->
data(line, package = "coda")

<a id="p041-b004"></a>

<!-- p041-b004 -->
line %>%
   tidy_draws() %>%
   gather_variables() %>%
   gather_pairs(.variable, .value) %>%
   ggplot(aes(.x, .y)) +
   geom_point(alpha = .25) +
   facet_grid(vars(.row), vars(.col))

<a id="p041-b005"></a>

<!-- p041-b005 -->
line %>%
   tidy_draws() %>%
   gather_variables() %>%
   gather_pairs(.variable, .value) %>%
   ggplot(aes(.x, .y, color = factor(.chain))) +
   geom_density_2d(alpha = .5) +
   facet_grid(vars(.row), vars(.col))

<a id="p041-b006"></a>

<!-- p041-b006 -->
gather_rvars  Extract draws from a Bayesian model into tidy data frames of random
              variables

<a id="p041-b007"></a>

<!-- p041-b007 -->
Description

<a id="p041-b008"></a>

<!-- p041-b008 -->
Extract draws from a Bayesian model for one or more variables (possibly with named dimensions)
     into one of two types of long-format data frames of posterior::rvar objects.

<a id="p041-b009"></a>

<!-- p041-b009 -->
Usage
     gather_rvars(model, ..., ndraws = NULL, seed = NULL)
     spread_rvars(model, ..., ndraws = NULL, seed = NULL)

<a id="p041-b010"></a>

<!-- p041-b010 -->
Arguments     A supported Bayesian model fit. Tidybayes supports a variety of model objects;
     model    for a full list of supported models, see tidybayes-models.
              Expressions in the form of variable_name[dimension_1, dimension_2, ...].
     ...      See Details.
              The number of draws to return, or NULL to return all draws.
     ndraws   A seed to use when subsampling draws (i.e. when ndraws is not NULL).
     seed

<a id="page-042"></a>

## PDF page 42

<a id="p042-b001"></a>

<!-- p042-b001 -->
42  gather_rvars

<a id="p042-b002"></a>

<!-- p042-b002 -->
Details

<a id="p042-b003"></a>

<!-- p042-b003 -->
Imagine a JAGS or Stan fit named model. The model may contain a variable named b[i,v] (in the
     JAGS or Stan language) with dimension i in 1:100 and dimension v in 1:3. However, the default
     format for draws returned from JAGS or Stan in R will not reflect this indexing structure, instead
     they will have multiple columns with names like "b[1,1]", "b[2,1]", etc.
     spread_rvars and gather_rvars provide a straightforward syntax to translate these columns back
     into properly-indexed rvars in two different tidy data frame formats, optionally recovering dimen-
     sion types (e.g. factor levels) as it does so.
     spread_rvars will spread names of variables in the model across the data frame as column names,
     whereas gather_rvars will gather variable names into a single column named ".variable" and
     place values of variables into a column named ".value". To use naming schemes from other
     packages (such as broom), consider passing results through functions like to_broom_names() or
     to_ggmcmc_names().
     For example, spread_rvars(model, a[i], b[i,v]) might return a data frame with:

<a id="p042-b004"></a>

<!-- p042-b004 -->
• column "i": value in 1:5
         • column "v": value in 1:10
         • column "a": rvar containing draws from "a[i]"
         • column "b": rvar containing draws from "b[i,v]"

<a id="p042-b005"></a>

<!-- p042-b005 -->
gather_rvars(model, a[i], b[i,v]) on the same model would return a data frame with:

<a id="p042-b006"></a>

<!-- p042-b006 -->
• column "i": value in 1:5
         • column "v": value in 1:10, or NA on rows where ".variable" is "a".
         • column ".variable": value in c("a", "b").
         • column ".value": rvar containing draws from "a[i]" (when ".variable" is "a") or "b[i,v]"

<a id="p042-b007"></a>

<!-- p042-b007 -->
(when ".variable" is "b")

<a id="p042-b008"></a>

<!-- p042-b008 -->
spread_rvars and gather_rvars can use type information applied to the model object by recover_types()
     to convert columns back into their original types. This is particularly helpful if some of the dimen-
     sions in your model were originally factors. For example, if the v dimension in the original data
     frame data was a factor with levels c("a","b","c"), then we could use recover_types before
     spread_rvars:

<a id="p042-b009"></a>

<!-- p042-b009 -->
model %>%
      recover_types(data)
      spread_rvars(model, b[i,v])

<a id="p042-b010"></a>

<!-- p042-b010 -->
Which would return the same data frame as above, except the "v" column would be a value in
     c("a","b","c") instead of 1:3.

<a id="p042-b011"></a>

<!-- p042-b011 -->
For variables that do not share the same subscripts (or share some but not all subscripts), we can
     supply their specifications separately. For example, if we have a variable d[i] with the same i
     subscript as b[i,v], and a variable x with no subscripts, we could do this:

<a id="p042-b012"></a>

<!-- p042-b012 -->
spread_rvars(model, x, d[i], b[i,v])

<a id="page-043"></a>

## PDF page 43

<a id="p043-b001"></a>

<!-- p043-b001 -->
gather_rvars        43

<a id="p043-b002"></a>

<!-- p043-b002 -->
Which is roughly equivalent to this:

<a id="p043-b003"></a>

<!-- p043-b003 -->
spread_rvars(model, x) %>%
 inner_join(spread_rvars(model, d[i])) %>%
 inner_join(spread_rvars(model, b[i,v]))

<a id="p043-b004"></a>

<!-- p043-b004 -->
Similarly, this:

<a id="p043-b005"></a>

<!-- p043-b005 -->
gather_rvars(model, x, d[i], b[i,v])

<a id="p043-b006"></a>

<!-- p043-b006 -->
Is roughly equivalent to this:

<a id="p043-b007"></a>

<!-- p043-b007 -->
bind_rows(
 gather_rvars(model, x),
 gather_rvars(model, d[i]),
 gather_rvars(model, b[i,v])

<a id="p043-b008"></a>

<!-- p043-b008 -->
)

<a id="p043-b009"></a>

<!-- p043-b009 -->
The c and cbind functions can be used to combine multiple variable names that have the same
dimensions. For example, if we have several variables with the same subscripts i and v, we could
do either of these:

<a id="p043-b010"></a>

<!-- p043-b010 -->
spread_rvars(model, c(w, x, y, z)[i,v])

<a id="p043-b011"></a>

<!-- p043-b011 -->
spread_rvars(model, cbind(w, x, y, z)[i,v]) # equivalent

<a id="p043-b012"></a>

<!-- p043-b012 -->
Each of which is roughly equivalent to this:

<a id="p043-b013"></a>

<!-- p043-b013 -->
spread_rvars(model, w[i,v], x[i,v], y[i,v], z[i,v])

<a id="p043-b014"></a>

<!-- p043-b014 -->
Besides being more compact, the c()-style syntax is currently also slightly faster (though that may
change).
Dimensions can be left nested in the resulting rvar objects by leaving their names blank; e.g.
spread_rvars(model, b[i,]) will place the first index (i) into rows of the data frame but leave
the second index nested in the b column (see Examples below).

<a id="p043-b015"></a>

<!-- p043-b015 -->
Value
     A data frame.

<a id="p043-b016"></a>

<!-- p043-b016 -->
Author(s)
     Matthew Kay

<a id="p043-b017"></a>

<!-- p043-b017 -->
See Also

<a id="p043-b018"></a>

<!-- p043-b018 -->
spread_draws(), recover_types(), compose_data(). See also posterior::rvar() and posterior::as_draws_rvars(
     the functions that power spread_rvars and gather_rvars.

<a id="page-044"></a>

## PDF page 44

<a id="p044-b001"></a>

<!-- p044-b001 -->
44                                                                              gather_variables

<a id="p044-b002"></a>

<!-- p044-b002 -->
Examples
      library(dplyr)

<a id="p044-b003"></a>

<!-- p044-b003 -->
data(RankCorr, package = "ggdist")

<a id="p044-b004"></a>

<!-- p044-b004 -->
RankCorr %>%
         spread_rvars(b[i, j])

<a id="p044-b005"></a>

<!-- p044-b005 -->
# leaving an index out nests the index in the column containing the rvar
      RankCorr %>%

<a id="p044-b006"></a>

<!-- p044-b006 -->
spread_rvars(b[i, ])

<a id="p044-b007"></a>

<!-- p044-b007 -->
RankCorr %>%
         spread_rvars(b[i, j], tau[i], u_tau[i])

<a id="p044-b008"></a>

<!-- p044-b008 -->
# gather_rvars places variables and values in a longer format data frame
      RankCorr %>%

<a id="p044-b009"></a>

<!-- p044-b009 -->
gather_rvars(b[i, j], tau[i], typical_r)

<a id="p044-b010"></a>

<!-- p044-b010 -->
gather_variables  Gather variables from a tidy data frame of draws from variables into
                      a single column

<a id="p044-b011"></a>

<!-- p044-b011 -->
Description

<a id="p044-b012"></a>

<!-- p044-b012 -->
Given a data frame such as might be returned by tidy_draws() or spread_draws(), gather vari-
     ables and their values from that data frame into a ".variable" and ".value" column.

<a id="p044-b013"></a>

<!-- p044-b013 -->
Usage
     gather_variables(data, exclude = c(".chain", ".iteration", ".draw", ".row"))

<a id="p044-b014"></a>

<!-- p044-b014 -->
Arguments             A data frame with variable names spread across columns, such as one returned
     data             by tidy_draws() or spread_draws().

<a id="p044-b015"></a>

<!-- p044-b015 -->
exclude          A character vector of names of columns to be excluded from the gather. Default
                      ignores several meta-data column names used in tidybayes.

<a id="p044-b016"></a>

<!-- p044-b016 -->
Details

<a id="p044-b017"></a>

<!-- p044-b017 -->
This function gathers every column except grouping columns and those matching the expression
     exclude into key/value columns ".variable" and ".value".
     Imagine a data frame data as returned by spread_draws(fit, a[i], b[i,v]), like this:

<a id="p044-b018"></a>

<!-- p044-b018 -->
• column ".chain": the chain number
         • column ".iteration": the iteration number

<a id="page-045"></a>

## PDF page 45

<a id="p045-b001"></a>

<!-- p045-b001 -->
gather_variables                                                       45

<a id="p045-b002"></a>

<!-- p045-b002 -->
• column ".draw": the draw number
    • column "i": value in 1:5
    • column "v": value in 1:10
    • column "a": value of "a[i]" for draw number ".draw"
    • column "b": value of "b[i,v]" for draw number ".draw"

<a id="p045-b003"></a>

<!-- p045-b003 -->
gather_variables(data) on that data frame would return a grouped data frame (grouped by i
and v), with:

<a id="p045-b004"></a>

<!-- p045-b004 -->
• column ".chain": the chain number
    • column ".iteration": the iteration number
    • column ".draw": the draw number
    • column "i": value in 1:5
    • column "v": value in 1:10
    • column ".variable": value in c("a", "b").
    • column ".value": value of "a[i]" (when ".variable" is "a"; repeated for every value of

<a id="p045-b005"></a>

<!-- p045-b005 -->
"v") or "b[i,v]" (when ".variable" is "b") for draw number ".draw"

<a id="p045-b006"></a>

<!-- p045-b006 -->
In this example, this call:

<a id="p045-b007"></a>

<!-- p045-b007 -->
gather_variables(data)

<a id="p045-b008"></a>

<!-- p045-b008 -->
Is roughly equivalent to:

<a id="p045-b009"></a>

<!-- p045-b009 -->
data %>%
   gather(.variable, .value, -c(.chain, .iteration, .draw, i, v)) %>%
   group_by(.variable, .add = TRUE)

<a id="p045-b010"></a>

<!-- p045-b010 -->
Value
     A data frame.

<a id="p045-b011"></a>

<!-- p045-b011 -->
Author(s)
     Matthew Kay

<a id="p045-b012"></a>

<!-- p045-b012 -->
See Also
     spread_draws(), tidy_draws().

<a id="page-046"></a>

## PDF page 46

<a id="p046-b001"></a>

<!-- p046-b001 -->
46                                                                            get_variables

<a id="p046-b002"></a>

<!-- p046-b002 -->
Examples

<a id="p046-b003"></a>

<!-- p046-b003 -->
library(dplyr)

<a id="p046-b004"></a>

<!-- p046-b004 -->
data(RankCorr, package = "ggdist")

<a id="p046-b005"></a>

<!-- p046-b005 -->
RankCorr %>%
       spread_draws(b[i,v], tau[i]) %>%
       gather_variables() %>%
       median_qi()

<a id="p046-b006"></a>

<!-- p046-b006 -->
# the first three lines below are roughly equivalent to ggmcmc::ggs(RankCorr)
    RankCorr %>%

<a id="p046-b007"></a>

<!-- p046-b007 -->
tidy_draws() %>%
       gather_variables() %>%
       median_qi()

<a id="p046-b008"></a>

<!-- p046-b008 -->
get_variables  Get the names of the variables in a fitted Bayesian model

<a id="p046-b009"></a>

<!-- p046-b009 -->
Description

<a id="p046-b010"></a>

<!-- p046-b010 -->
Get a character vector of the names of the variables in a variety of fitted Bayesian model types. All
     models supported by tidy_draws() are supported.

<a id="p046-b011"></a>

<!-- p046-b011 -->
Usage
     get_variables(model)

<a id="p046-b012"></a>

<!-- p046-b012 -->
## Default S3 method:
     get_variables(model)

<a id="p046-b013"></a>

<!-- p046-b013 -->
## S3 method for class 'mcmc'
     get_variables(model)

<a id="p046-b014"></a>

<!-- p046-b014 -->
## S3 method for class 'mcmc.list'
     get_variables(model)

<a id="p046-b015"></a>

<!-- p046-b015 -->
Arguments          A supported Bayesian model fit. Tidybayes supports a variety of model objects;
     model         for a full list of supported models, see tidybayes-models.

<a id="p046-b016"></a>

<!-- p046-b016 -->
Details

<a id="p046-b017"></a>

<!-- p046-b017 -->
This function is often useful for inspecting a model interactively in order to construct calls to
     spread_draws() or gather_draws() in order to extract draws from models in a tidy format.

<a id="page-047"></a>

## PDF page 47

<a id="p047-b001"></a>

<!-- p047-b001 -->
nest_rvars                                                            47

<a id="p047-b002"></a>

<!-- p047-b002 -->
Value
     A character vector of variable names in the fitted model.

<a id="p047-b003"></a>

<!-- p047-b003 -->
Author(s)
     Matthew Kay

<a id="p047-b004"></a>

<!-- p047-b004 -->
See Also
     spread_draws(), gather_draws().

<a id="p047-b005"></a>

<!-- p047-b005 -->
Examples

<a id="p047-b006"></a>

<!-- p047-b006 -->
data(line, package = "coda")
      get_variables(line)

<a id="p047-b007"></a>

<!-- p047-b007 -->
data(RankCorr, package = "ggdist")
      get_variables(RankCorr)

<a id="p047-b008"></a>

<!-- p047-b008 -->
nest_rvars               Nest and unnest rvar columns in data frames

<a id="p047-b009"></a>

<!-- p047-b009 -->
Description

<a id="p047-b010"></a>

<!-- p047-b010 -->
Converts between data-frame-of-rvars format and long-data-frame-of-draws formats by nesting or
     unnesting all columns containing posterior::rvar objects.

<a id="p047-b011"></a>

<!-- p047-b011 -->
Usage
     nest_rvars(data)
     unnest_rvars(data)

<a id="p047-b012"></a>

<!-- p047-b012 -->
Arguments         A data frame to nest or unnest.
     data
                     • For nest_rvars(), the data frame should be in long-data-frame-of-draws
                       format; i.e. it should contain a .draw column (and optionally .chain and
                       .iteration columns) indexing draws. It should be a grouped by any
                       columns that are not intended to be nested.

<a id="p047-b013"></a>

<!-- p047-b013 -->
• For unnest_rvars(), the data frame should have at least one column that
                       is an rvar; all rvar columns will be unnested.

<a id="page-048"></a>

## PDF page 48

<a id="p048-b001"></a>

<!-- p048-b001 -->
48                                                                     n_prefix

<a id="p048-b002"></a>

<!-- p048-b002 -->
Value

<a id="p048-b003"></a>

<!-- p048-b003 -->
For nest_rvars(), returns a data frame without .chain, .iteration, and .draw columns, where
     all non-grouped columns have been converted to rvars.

<a id="p048-b004"></a>

<!-- p048-b004 -->
For unnest_rvars(), returns a data frame with .chain, .iteration, and .draw columns added,
     where every rvar column in the input has been converted to (one or more) columns containing
     draws from those rvars in long format. The result is grouped by all non-rvar columns in the input;
     this ensures that nest_rvars(unnest_rvars(x)) returns x.

<a id="p048-b005"></a>

<!-- p048-b005 -->
Examples

<a id="p048-b006"></a>

<!-- p048-b006 -->
library(dplyr)

<a id="p048-b007"></a>

<!-- p048-b007 -->
data(RankCorr, package = "ggdist")

<a id="p048-b008"></a>

<!-- p048-b008 -->
# here's a data frame with some rvars
      rvar_df = RankCorr %>%

<a id="p048-b009"></a>

<!-- p048-b009 -->
spread_rvars(b[i,], tau[i])
      rvar_df

<a id="p048-b010"></a>

<!-- p048-b010 -->
# we can unnest it into long format.
      # note how the result is grouped by all non-rvar input columns,
      # and nested indices in `b` are converted into columns.
      draws_df = rvar_df %>%

<a id="p048-b011"></a>

<!-- p048-b011 -->
unnest_rvars()
      draws_df

<a id="p048-b012"></a>

<!-- p048-b012 -->
# calling nest_rvars() again on the result of unnest_rvars()
      # recovers the original data frame
      nest_rvars(draws_df)

<a id="p048-b013"></a>

<!-- p048-b013 -->
n_prefix           Prefix function generator for composing dimension index columns

<a id="p048-b014"></a>

<!-- p048-b014 -->
Description

<a id="p048-b015"></a>

<!-- p048-b015 -->
Generates a function for generating names of index columns for factors in compose_data() by
     prefixing a character vector to the original column name.

<a id="p048-b016"></a>

<!-- p048-b016 -->
Usage
     n_prefix(prefix)

<a id="p048-b017"></a>

<!-- p048-b017 -->
Arguments     Character vector to be prepended to column names by compose_data() to cre-
     prefix   ate index columns. Typically something like "n" (that is the default used in the
              .n_name argument of compose_data()).

<a id="page-049"></a>

## PDF page 49

<a id="p049-b001"></a>

<!-- p049-b001 -->
predict_curve                                                                                     49

<a id="p049-b002"></a>

<!-- p049-b002 -->
Returns a function. The function returned takes a character vector, name and
               returns paste0(prefix, "_", name), unless name is empty, in which case it
               will return prefix.

<a id="p049-b003"></a>

<!-- p049-b003 -->
n_prefix("n") is the default method that compose_data() uses to generate

<a id="p049-b004"></a>

<!-- p049-b004 -->
column names for variables storing the number of levels in a factor. Under
               this method, given a data frame df with a factor column "foo" containing 5
               levels, the results of compose_data(df) will include an element named "n"
               (the result of n_prefix("n")("")) equal to the number of rows in df and an
               element named "n_foo" (the result of n_prefix("n")("foo")) equal to the
               number of levels in df$foo.

<a id="p049-b005"></a>

<!-- p049-b005 -->
See Also
     The .n_name argument of compose_data().

<a id="p049-b006"></a>

<!-- p049-b006 -->
Examples

<a id="p049-b007"></a>

<!-- p049-b007 -->
library(magrittr)

<a id="p049-b008"></a>

<!-- p049-b008 -->
df = data.frame(
         plot = factor(paste0("p", rep(1:8, times = 2))),
         site = factor(paste0("s", rep(1:4, each = 2, times = 2)))

<a id="p049-b009"></a>

<!-- p049-b009 -->
)

<a id="p049-b010"></a>

<!-- p049-b010 -->
# without changing `.n_name`, compose_data() will prefix indices
      # with "n" by default
      df %>%

<a id="p049-b011"></a>

<!-- p049-b011 -->
compose_data()

<a id="p049-b012"></a>

<!-- p049-b012 -->
# you can use n_prefix() to define a different prefix (e.g. "N"):
      df %>%

<a id="p049-b013"></a>

<!-- p049-b013 -->
compose_data(.n_name = n_prefix("N"))

<a id="p049-b014"></a>

<!-- p049-b014 -->
predict_curve  Deprecated: Prediction curves for arbitrary functions of posteriors

<a id="p049-b015"></a>

<!-- p049-b015 -->
Description
     Deprecated function for generating prediction curves (or a density for a prediction curve).

<a id="p049-b016"></a>

<!-- p049-b016 -->
Usage
     predict_curve(data, formula, summary = median, ...)

<a id="p049-b017"></a>

<!-- p049-b017 -->
predict_curve_density(
        data,
        formula,

<a id="page-050"></a>

## PDF page 50

<a id="p050-b001"></a>

<!-- p050-b001 -->
50                                                         predict_curve

<a id="p050-b002"></a>

<!-- p050-b002 -->
summary = function(...) density_bins(..., n = n),
        n = 50,
        ...
     )

<a id="p050-b003"></a>

<!-- p050-b003 -->
Arguments     A data.frame, tibble, or grouped_df representing posteriors from a Bayesian
     data     model as might be obtained through spread_draws(). Grouped data frames as
     formula  returned by group_by() are supported.

<a id="p050-b004"></a>

<!-- p050-b004 -->
summary  A formula specifying the prediction curve. The left-hand side of the formula
              should be a name representing the name of the column that will hold the pre-
     ...      dicted response in the returned data frame. The right-hand side is an expression
     n        that may include numeric columns from data and variables passed into this
              function in ....

<a id="p050-b005"></a>

<!-- p050-b005 -->
The function to apply to summarize each predicted response. Useful functions
              (if you just want a curve) might be median(), mean(), or Mode(). If you
              want predictive distribution at each point on the curve, try density_bins()
              or histogram_bins().

<a id="p050-b006"></a>

<!-- p050-b006 -->
Variables defining the curve. The right-hand side of formula is evaluated for
              every combination of values of variables in ....

<a id="p050-b007"></a>

<!-- p050-b007 -->
For predict_curve_density, the number of bins to use to represent the distri-
              bution at each point on the curve.

<a id="p050-b008"></a>

<!-- p050-b008 -->
Details

<a id="p050-b009"></a>

<!-- p050-b009 -->
This function is deprecated. Use modelr::data_grid() combined with point_interval() or
     dplyr::do() and density_bins() instead.

<a id="p050-b010"></a>

<!-- p050-b010 -->
The function generates a predictive curve given posterior draws (data), an expression (formula),
     and a set of variables defining the curve (...). For every group in data (if it is a grouped data
     frame—see group_by(); otherwise the entire data frame is taken at once), and for each combination
     of values in ..., the right-hand side of formula is evaluated and its results passed to the summary
     function. This allows a predictive curve to be generated, given (e.g.) some samples of coefficients
     in data and a set of predictors defining the space of the curve in ....

<a id="p050-b011"></a>

<!-- p050-b011 -->
Given a summary function like median() or mean(), this function will produce the median (resp.
     mean) prediction at each point on the curve.

<a id="p050-b012"></a>

<!-- p050-b012 -->
Given a summary function like density_bins(), this function will produce a predictive distribu-
     tion for each point on the curve. predict_curve_density is a shorthand for such a call, with a
     convenient argument for adjusting the number of bins per point on the curve.

<a id="p050-b013"></a>

<!-- p050-b013 -->
Value

<a id="p050-b014"></a>

<!-- p050-b014 -->
If formula is in the form lhs ~ rhs and summary is a function that returns a single value, such as
     median or mode, then predict_curve returns a data.frame with a column for each group in data
     (if it was grouped), a column for each variable in ..., and a column named lhs with the value of
     summary(rhs) evaluated for every group in data and combination of variables in ....

<a id="page-051"></a>

## PDF page 51

<a id="p051-b001"></a>

<!-- p051-b001 -->
recover_types                                                                                51

<a id="p051-b002"></a>

<!-- p051-b002 -->
If summary is a function that returns a data.frame, such as density_bins(), predict_curve
has the same set of columns as above, except that in place of the lhs column is a set of columns
named lhs.x for every column named x returned by summary. For example, density_bins()
returns a data frame with the columns mid, lower, upper, and density, so the data frame re-
turned by predict_curve with summary = density_bins will have columns lhs.mid, lhs.lower,
lhs.upper, and lhs.density in place of lhs.

<a id="p051-b003"></a>

<!-- p051-b003 -->
Author(s)
     Matthew Kay

<a id="p051-b004"></a>

<!-- p051-b004 -->
See Also
     See density_bins().

<a id="p051-b005"></a>

<!-- p051-b005 -->
Examples
      # Deprecated; see examples for density_bins

<a id="p051-b006"></a>

<!-- p051-b006 -->
recover_types             Decorate a model fit or sample with data types recovered from the
                          input data

<a id="p051-b007"></a>

<!-- p051-b007 -->
Description

<a id="p051-b008"></a>

<!-- p051-b008 -->
Decorate a Bayesian model fit or a sample from it with types for variable and dimension data types.
     Meant to be used before calling spread_draws() or gather_draws() so that the values returned
     by those functions are translated back into useful data types.

<a id="p051-b009"></a>

<!-- p051-b009 -->
Usage
     recover_types(model, ...)

<a id="p051-b010"></a>

<!-- p051-b010 -->
Arguments         A supported Bayesian model fit. Tidybayes supports a variety of model objects;
     model        for a full list of supported models, see tidybayes-models.

<a id="p051-b011"></a>

<!-- p051-b011 -->
...          Lists (or data frames) providing data prototypes used to convert columns re-
                  turned by spread_draws() and gather_draws() back into useful data types.
                  See Details.

<a id="page-052"></a>

## PDF page 52

<a id="p052-b001"></a>

<!-- p052-b001 -->
52                                                    recover_types

<a id="p052-b002"></a>

<!-- p052-b002 -->
Details

<a id="p052-b003"></a>

<!-- p052-b003 -->
Each argument in ... specifies a list or data.frame. The model is decorated with a list of construc-
     tors that can convert a numeric column into the data types in the lists in ....
     Then, when spread_draws() or gather_draws() is called on the decorated model, each list entry
     with the same name as the variable or a dimension in variable_spec is a used as a prototype
     for that variable or dimension — i.e., its type is taken to be the expected type of that variable or
     dimension. Those types are used to translate numeric values of variables back into useful values
     (for example, levels of a factor).
     The most common use of recover_types is to automatically translate dimensions of a variable that
     correspond to levels of a factor in the original data back into levels of that factor. The simplest way
     to do this is to pass in the data frame from which the original data came.

<a id="p052-b004"></a>

<!-- p052-b004 -->
Supported types of prototypes are factor, ordered, and logical. For example:

<a id="p052-b005"></a>

<!-- p052-b005 -->
• if prototypes$v is a factor, the v column in the returned draws is translated into a factor using
            factor(v, labels=levels(prototypes$v), ordered=is.ordered(prototypes$v)).

<a id="p052-b006"></a>

<!-- p052-b006 -->
• if prototypes$v is a logical, the v column is translated into a logical using as.logical(v).

<a id="p052-b007"></a>

<!-- p052-b007 -->
Additional data types can be supported by providing a custom implementation of the generic func-
     tion as_constructor.

<a id="p052-b008"></a>

<!-- p052-b008 -->
Value
     A decorated version of model.

<a id="p052-b009"></a>

<!-- p052-b009 -->
Author(s)
     Matthew Kay

<a id="p052-b010"></a>

<!-- p052-b010 -->
See Also
     spread_draws(), gather_draws(), compose_data().

<a id="p052-b011"></a>

<!-- p052-b011 -->
Examples

<a id="p052-b012"></a>

<!-- p052-b012 -->
## Not run:

<a id="p052-b013"></a>

<!-- p052-b013 -->
library(dplyr)
      library(magrittr)
      library(rstan)

<a id="p052-b014"></a>

<!-- p052-b014 -->
# Here's an example dataset with a categorical predictor (`condition`) with several levels:
      set.seed(5)
      n = 10
      n_condition = 5
      ABC = tibble(

<a id="p052-b015"></a>

<!-- p052-b015 -->
condition = factor(rep(c("A","B","C","D","E"), n)),
         response = rnorm(n * 5, c(0,1,2,1,-1), 0.5)
      )

<a id="page-053"></a>

## PDF page 53

<a id="p053-b001"></a>

<!-- p053-b001 -->
recover_types                                                                       53

<a id="p053-b002"></a>

<!-- p053-b002 -->
# We'll fit the following model to it:

<a id="p053-b003"></a>

<!-- p053-b003 -->
stan_code = "

<a id="p053-b004"></a>

<!-- p053-b004 -->
data {

<a id="p053-b005"></a>

<!-- p053-b005 -->
int<lower=1> n;

<a id="p053-b006"></a>

<!-- p053-b006 -->
int<lower=1> n_condition;

<a id="p053-b007"></a>

<!-- p053-b007 -->
int<lower=1, upper=n_condition> condition[n];

<a id="p053-b008"></a>

<!-- p053-b008 -->
real response[n];

<a id="p053-b009"></a>

<!-- p053-b009 -->
}

<a id="p053-b010"></a>

<!-- p053-b010 -->
parameters {

<a id="p053-b011"></a>

<!-- p053-b011 -->
real overall_mean;

<a id="p053-b012"></a>

<!-- p053-b012 -->
vector[n_condition] condition_zoffset;

<a id="p053-b013"></a>

<!-- p053-b013 -->
real<lower=0> response_sd;

<a id="p053-b014"></a>

<!-- p053-b014 -->
real<lower=0> condition_mean_sd;

<a id="p053-b015"></a>

<!-- p053-b015 -->
}

<a id="p053-b016"></a>

<!-- p053-b016 -->
transformed parameters {

<a id="p053-b017"></a>

<!-- p053-b017 -->
vector[n_condition] condition_mean;

<a id="p053-b018"></a>

<!-- p053-b018 -->
condition_mean = overall_mean + condition_zoffset * condition_mean_sd;

<a id="p053-b019"></a>

<!-- p053-b019 -->
}

<a id="p053-b020"></a>

<!-- p053-b020 -->
model {

<a id="p053-b021"></a>

<!-- p053-b021 -->
response_sd ~ cauchy(0, 1);          // => half-cauchy(0, 1)

<a id="p053-b022"></a>

<!-- p053-b022 -->
condition_mean_sd ~ cauchy(0, 1); // => half-cauchy(0, 1)

<a id="p053-b023"></a>

<!-- p053-b023 -->
overall_mean ~ normal(0, 5);

<a id="p053-b024"></a>

<!-- p053-b024 -->
//=> condition_mean ~ normal(overall_mean, condition_mean_sd)
   condition_zoffset ~ normal(0, 1);

<a id="p053-b025"></a>

<!-- p053-b025 -->
for (i in 1:n) {
         response[i] ~ normal(condition_mean[condition[i]], response_sd);

<a id="p053-b026"></a>

<!-- p053-b026 -->
}
   }
"

<a id="p053-b027"></a>

<!-- p053-b027 -->
m = stan(model_code = stan_code, data = compose_data(ABC), control = list(adapt_delta=0.99),
   # 1 chain / few iterations just so example runs quickly
   # do not use in practice
   chains = 1, iter = 500)

<a id="p053-b028"></a>

<!-- p053-b028 -->
# without using recover_types(), the `condition` column returned by spread_draws()
# will be an integer:

<a id="p053-b029"></a>

<!-- p053-b029 -->
m %>%

<a id="p053-b030"></a>

<!-- p053-b030 -->
spread_draws(condition_mean[condition]) %>%

<a id="p053-b031"></a>

<!-- p053-b031 -->
median_qi()

<a id="p053-b032"></a>

<!-- p053-b032 -->
# If we apply recover_types() first, subsequent calls to other tidybayes functions will
# automatically back-convert factors so that they are labeled with their original levels
# (assuming the same name is used)
m %<>% recover_types(ABC)

<a id="p053-b033"></a>

<!-- p053-b033 -->
# now the `condition` column with be a factor with levels "A", "B", "C", ...
m %>%

<a id="p053-b034"></a>

<!-- p053-b034 -->
spread_draws(condition_mean[condition]) %>%

<a id="p053-b035"></a>

<!-- p053-b035 -->
median_qi()

<a id="page-054"></a>

## PDF page 54

<a id="p054-b001"></a>

<!-- p054-b001 -->
54                                                                          sample_draws
      ## End(Not run)

<a id="p054-b002"></a>

<!-- p054-b002 -->
sample_draws           Sample draws from a tidy-format data frame of draws

<a id="p054-b003"></a>

<!-- p054-b003 -->
Description

<a id="p054-b004"></a>

<!-- p054-b004 -->
Given a tidy-format data frame of draws with a column indexing each draw, subsample the data
     frame to a given size based on a column indexing draws, ensuring that rows in sub-groups of a
     grouped data frame are sampled from the same draws.

<a id="p054-b005"></a>

<!-- p054-b005 -->
Usage
     sample_draws(data, ndraws, draw = ".draw", seed = NULL)

<a id="p054-b006"></a>

<!-- p054-b006 -->
Arguments              Data frame to sample from
                       The number of draws to return, or NULL to return all draws.
     data              The name of the column indexing the draws; default ".draw".
     ndraws            A seed to use when subsampling draws (i.e. when ndraws is not NULL).
     draw
     seed

<a id="p054-b007"></a>

<!-- p054-b007 -->
Details

<a id="p054-b008"></a>

<!-- p054-b008 -->
sample_draws() makes it easier to sub-sample a grouped, tidy-format data frame of draws. On a
     grouped data frame, the naive approach of using filter with the .draw column will give incorrect
     results as it will select a different sample within each group. sample_draws() ensures the same
     sample is selected within each group.

<a id="p054-b009"></a>

<!-- p054-b009 -->
Author(s)
     Matthew Kay

<a id="p054-b010"></a>

<!-- p054-b010 -->
Examples

<a id="p054-b011"></a>

<!-- p054-b011 -->
## Not run:

<a id="p054-b012"></a>

<!-- p054-b012 -->
library(ggplot2)
      library(dplyr)
      library(brms)
      library(modelr)

<a id="p054-b013"></a>

<!-- p054-b013 -->
theme_set(theme_light())

<a id="p054-b014"></a>

<!-- p054-b014 -->
m_mpg = brm(mpg ~ hp * cyl, data = mtcars,
         # 1 chain / few iterations just so example runs quickly
         # do not use in practice

<a id="page-055"></a>

## PDF page 55

<a id="p055-b001"></a>

<!-- p055-b001 -->
summarise_draws.grouped_df                                                  55

<a id="p055-b002"></a>

<!-- p055-b002 -->
chains = 1, iter = 500)

<a id="p055-b003"></a>

<!-- p055-b003 -->
# draw 100 fit lines from the posterior and overplot them
mtcars %>%

<a id="p055-b004"></a>

<!-- p055-b004 -->
group_by(cyl) %>%
   data_grid(hp = seq_range(hp, n = 101)) %>%
   add_epred_draws(m_mpg) %>%
   # NOTE: only use sample_draws here when making spaghetti plots; for
   # plotting intervals it is always best to use all draws
   sample_draws(100) %>%
   ggplot(aes(x = hp, y = mpg, color = ordered(cyl))) +
   geom_line(aes(y = .epred, group = paste(cyl, .draw)), alpha = 0.25) +
   geom_point(data = mtcars)

<a id="p055-b005"></a>

<!-- p055-b005 -->
## End(Not run)

<a id="p055-b006"></a>

<!-- p055-b006 -->
summarise_draws.grouped_df
                                  Summaries of draws in grouped_df objects

<a id="p055-b007"></a>

<!-- p055-b007 -->
Description

<a id="p055-b008"></a>

<!-- p055-b008 -->
An implementation of posterior::summarise_draws() for grouped data frames (dplyr::grouped_df
     objects) such as returned by dplyr::group_by() and the various grouped-data-aware functions in
     tidybayes, such as spread_draws(), gather_draws(), add_epred_draws(), and add_predicted_draws().
     This function provides a quick way to get a variety of summary statistics and diagnostics on draws.

<a id="p055-b009"></a>

<!-- p055-b009 -->
Usage

<a id="p055-b010"></a>

<!-- p055-b010 -->
## S3 method for class 'grouped_df'
     summarise_draws(.x, ...)

<a id="p055-b011"></a>

<!-- p055-b011 -->
Arguments        A grouped data frame (dplyr::grouped_df object) such as returned by dplyr::group_by()
     .x          where the data frame in each group (ignoring grouping columns) has the struc-
                 ture of a posterior::draws_df() object: ".chain", ".iteration", and ".draw"
     ...         columns, with the remaining (non-grouping) columns being draws from vari-
                 ables.

<a id="p055-b012"></a>

<!-- p055-b012 -->
Name-value pairs of summary or diagnostic functions. The provided names will
                 be used as the names of the columns in the result unless the function returns a
                 named vector, in which case the latter names are used. The functions can be
                 specified in any format supported by as_function(). See Examples.

<a id="page-056"></a>

## PDF page 56

<a id="p056-b001"></a>

<!-- p056-b001 -->
56                                                   summarise_draws.grouped_df

<a id="p056-b002"></a>

<!-- p056-b002 -->
Details

<a id="p056-b003"></a>

<!-- p056-b003 -->
While posterior::summarise_draws() can operate on tidy data frames of draws in the posterior::draws_df()
     format, that format does not support grouping columns. This provides an implementation of summarise_draws()
     that does support grouped data tables, essentially applying posterior::summarise_draws() to
     every sub-table of .x implied by the groups defined on the data frame.

<a id="p056-b004"></a>

<!-- p056-b004 -->
See posterior::summarise_draws() for more details on the summary statistics and diagnostics
     you can use with this function. If you just want point summaries and intervals (not diagnostics), par-
     ticularly for plotting, see point_interval(), which returns long-format data tables more suitable
     for that purpose (especially if you want to plot multiple uncertainty levels).

<a id="p056-b005"></a>

<!-- p056-b005 -->
Value

<a id="p056-b006"></a>

<!-- p056-b006 -->
A data frame (actually, a tibble) with all grouping columns from .x, a "variable" column con-
     taining variable names from .x, and the remaining columns containing summary statistics and di-
     agnostics.

<a id="p056-b007"></a>

<!-- p056-b007 -->
Author(s)
     Matthew Kay

<a id="p056-b008"></a>

<!-- p056-b008 -->
See Also
     posterior::summarise_draws(), point_interval()

<a id="p056-b009"></a>

<!-- p056-b009 -->
Examples

<a id="p056-b010"></a>

<!-- p056-b010 -->
library(posterior)
      library(dplyr)

<a id="p056-b011"></a>

<!-- p056-b011 -->
d = posterior::example_draws()

<a id="p056-b012"></a>

<!-- p056-b012 -->
# The default posterior::summarise_draws() summarises all variables without
      # splitting out indices:
      summarise_draws(d)

<a id="p056-b013"></a>

<!-- p056-b013 -->
# The grouped_df implementation of summarise_draws() in tidybayes can handle
      # output from spread_draws(), which is a grouped data table with the indices
      # (here, `i`) left as columns:
      d %>%

<a id="p056-b014"></a>

<!-- p056-b014 -->
spread_draws(theta[i]) %>%
         summarise_draws()

<a id="p056-b015"></a>

<!-- p056-b015 -->
# Summary functions can also be provided, as in posterior::summarise_draws():
      d %>%

<a id="p056-b016"></a>

<!-- p056-b016 -->
spread_draws(theta[i]) %>%
         summarise_draws(median, mad, rhat, ess_tail)

<a id="page-057"></a>

## PDF page 57

<a id="p057-b001"></a>

<!-- p057-b001 -->
tidybayes-deprecated  57

<a id="p057-b002"></a>

<!-- p057-b002 -->
tidybayes-deprecated Deprecated functions, arguments, and column names in tidybayes

<a id="p057-b003"></a>

<!-- p057-b003 -->
Description

<a id="p057-b004"></a>

<!-- p057-b004 -->
Deprecated functions, arguments, and column names and their alternatives are listed below. Many
     of the deprecations are due to a naming scheme overhaul in tidybayes version 1.0 (see Deprecated
     Functions and Deprecated Arguments and Column Names below) or due to the deprecation of hor-
     izontal shortcut geoms and stats in tidybayes 2.1 (see Deprecated Horizontal Shortcut Geoms and
     Stats).

<a id="p057-b005"></a>

<!-- p057-b005 -->
Deprecated Functions

<a id="p057-b006"></a>

<!-- p057-b006 -->
Several deprecated versions of functions use slightly different output formats (e.g., they use names
     like term and estimate where new functions use .variable and .value; or they set .iteration
     even when iteration information is not available — new functions always set .draw but may not set
     .iteration), so be careful when upgrading to new function names. See Deprecated Arguments
     and Column Names, below, for more information.

<a id="p057-b007"></a>

<!-- p057-b007 -->
Functions deprecated in tidybayes 3.0:

<a id="p057-b008"></a>

<!-- p057-b008 -->
• fitted_draws and add_fitted_draws are deprecated because their names were confusing:
            it was unclear to many users if these functions returned draws from the posterior predictive,
            the mean of the posterior predictive, or the linear predictor (and depending on model type it
            might have been either of the latter). Use epred_draws()/add_epred_draws() if you want
            the expectation of the posterior predictive and use linpred_draws()/add_linpred_draws()
            if you want the linear predictor.

<a id="p057-b009"></a>

<!-- p057-b009 -->
Functions deprecated in tidybayes 1.0:

<a id="p057-b010"></a>

<!-- p057-b010 -->
• spread_samples, extract_samples, and tidy_samples are deprecated names for spread_draws().
            The spread/gather terminology better distinguishes the resulting data frame format, and draws
            is more correct terminology than samples for describing multiple realizations from a posterior
            distribution.

<a id="p057-b011"></a>

<!-- p057-b011 -->
• gather_samples is a deprecated name for gather_draws(), reflecting a package-wide move
            to using draws instead of samples for describing multiple realizations from a distribution.

<a id="p057-b012"></a>

<!-- p057-b012 -->
• unspread_samples is a deprecated name for unspread_draws(), reflecting a package-wide
            move to using draws instead of samples for describing multiple realizations from a distribu-
            tion.

<a id="p057-b013"></a>

<!-- p057-b013 -->
• ungather_samples is a deprecated name for ungather_draws(), reflecting a package-wide
            move to using draws instead of samples for describing multiple realizations from a distribu-
            tion.

<a id="p057-b014"></a>

<!-- p057-b014 -->
• fitted_samples / add_fitted_samples are deprecated names for fitted_draws / add_fitted_draws,
            reflecting a package-wide move to using draws instead of samples for describing multiple real-
            izations from a distribution. (though see the note above about the deprecation of fitted_draws
            in favor of epred_draws() and linpred_draws()).

<a id="page-058"></a>

## PDF page 58

<a id="p058-b001"></a>

<!-- p058-b001 -->
58  tidybayes-deprecated

<a id="p058-b002"></a>

<!-- p058-b002 -->
• predicted_samples / add_predicted_samples are deprecated names for predicted_draws()
      / add_predicted_draws(), reflecting a package-wide move to using draws instead of sam-
      ples for describing multiple realizations from a distribution.

<a id="p058-b003"></a>

<!-- p058-b003 -->
• gather_lsmeans_samples and gather_emmeans_samples are deprecated aliases for gather_emmeans_draws().
      The new name (estimated marginal means) is more appropriate for Bayesian models than the
      old name (least-squares means), and reflects the naming of the newer emmeans package. It
      also reflects a package-wide move to using draws instead of samples for describing multiple
      realizations from a distribution.

<a id="p058-b004"></a>

<!-- p058-b004 -->
• as_sample_tibble and as_sample_data_frame are deprecated aliases for tidy_draws().
      The original intent of as_sample_tibble was to be used primarily internally (hence its less
      user-friendly name); however, increasingly I have come across use cases of tidy_draws that
      warrant a more user-friendly name. It also reflects a package-wide move to using draws
      instead of samples for describing multiple realizations from a distribution.

<a id="p058-b005"></a>

<!-- p058-b005 -->
• ggeye is deprecated: for a package whose goal is flexible and customizable visualization,
      monolithic functions are inflexible and do not sufficiently capitalize on users’ existing knowl-
      edge of ggplot; instead, I think it is more flexible to design geoms and stats that can used
      within a complete ggplot workflow. stat_eye() offers a horizontal eye plot geom that can be
      used instead of ggeye.

<a id="p058-b006"></a>

<!-- p058-b006 -->
• See the sections below for additional deprecated functions, including horizontal geoms, stats,
      and point_intervals

<a id="p058-b007"></a>

<!-- p058-b007 -->
Deprecated Eye Geom Spellings

<a id="p058-b008"></a>

<!-- p058-b008 -->
geom_eye, geom_eyeh, and geom_halfeyeh are deprecated spellings of stat_eye() and stat_halfeye()
     from before name standardization of stats and geoms. Use those functions instead.

<a id="p058-b009"></a>

<!-- p058-b009 -->
Deprecated Horizontal Shortcut Geoms and Stats

<a id="p058-b010"></a>

<!-- p058-b010 -->
Due to the introduction of automatic orientation detection in tidybayes 2.1, shortcut geoms and
     stats (which end in h) are no longer necessary, and are deprecated. In most cases, these can sim-
     ply be replaced with the same geom without the h suffix and they will remain horizontal; e.g.
     stat_halfeyeh(...) can simply be replaced with stat_halfeye(...). If automatic orientation
     detection fails, override it with the orientation parameter; e.g. stat_halfeye(orientation =
     "horizontal").

<a id="p058-b011"></a>

<!-- p058-b011 -->
These deprecated stats and geoms include:

<a id="p058-b012"></a>

<!-- p058-b012 -->
• stat_eyeh / stat_dist_eyeh
         • stat_halfeyeh / stat_dist_halfeyeh
         • geom_slabh / stat_slabh / stat_dist_slabh
         • geom_intervalh / stat_intervalh / stat_dist_intervalh
         • geom_pointintervalh / stat_pointintervalh / stat_dist_pointintervalh
         • stat_gradientintervalh / stat_dist_gradientintervalh
         • stat_cdfintervalh / stat_dist_cdfintervalh
         • stat_ccdfintervalh / stat_dist_ccdfintervalh
         • geom_dotsh / stat_dotsh / stat_dist_dotsh
         • geom_dotsintervalh / stat_intervalh / stat_dist_intervalh
         • stat_histintervalh

<a id="page-059"></a>

## PDF page 59

<a id="p059-b001"></a>

<!-- p059-b001 -->
tidybayes-deprecated  59

<a id="p059-b002"></a>

<!-- p059-b002 -->
Deprecated Horizontal Point/Interval Functions

<a id="p059-b003"></a>

<!-- p059-b003 -->
These functions ending in h (e.g., point_intervalh, median_qih) used to be needed for use with
     ggstance::stat_summaryh, but are no longer necessary because ggplot2::stat_summary() sup-
     ports automatic orientation detection, so they have been deprecated. They behave identically to the
     corresponding function without the h, except that when passed a vector, they return a data frame
     with x/xmin/xmax instead of y/ymin/ymax.

<a id="p059-b004"></a>

<!-- p059-b004 -->
• point_intervalh
         • mean_qih / median_qih / mode_qih
         • mean_hdih / median_hdih / mode_hdih
         • mean_hdcih / median_hdcih / mode_hdcih

<a id="p059-b005"></a>

<!-- p059-b005 -->
Deprecated Arguments and Column Names

<a id="p059-b006"></a>

<!-- p059-b006 -->
Arguments deprecated in tidybayes 3.0 are:

<a id="p059-b007"></a>

<!-- p059-b007 -->
• The n argument is now called ndraws in predicted_draws(), linpred_draws(), etc. This
            prevents some bugs due to partial matching of argument names where n might be mistaken for
            newdata.

<a id="p059-b008"></a>

<!-- p059-b008 -->
• The value argument in linpred_draws() is now spelled linpred and defaults to ".linpred"
            in the same way that the predicted_draws() and epred_draws() functions work.

<a id="p059-b009"></a>

<!-- p059-b009 -->
• The scale argument in linpred_draws() is no longer allowed (use transform instead) as
            this naming scheme only made sense when linpred_draws() was an alias for fitted_draws(),
            which it no longer is (see note above about the deprecation of fitted_draws()).

<a id="p059-b010"></a>

<!-- p059-b010 -->
Versions of tidybayes before version 1.0 used a different naming scheme for several arguments and
     output columns.

<a id="p059-b011"></a>

<!-- p059-b011 -->
Arguments and column names deprecated in tidybayes 1.0 are:

<a id="p059-b012"></a>

<!-- p059-b012 -->
• term is now .variable
         • estimate is now .value
         • pred is now .prediction
         • conf.low is now .lower
         • conf.high is now .upper
         • .prob is now .width
         • The .draw column was added, and should be used instead of .chain and .iteration to

<a id="p059-b013"></a>

<!-- p059-b013 -->
uniquely identify draws when you do not care about chains. (.chain and .iteration are still
            provided for identifying draws within chains, if desired).

<a id="p059-b014"></a>

<!-- p059-b014 -->
To translate to/from the old naming scheme in output, use to_broom_names() and from_broom_names().

<a id="p059-b015"></a>

<!-- p059-b015 -->
Many of these names were updated in version 1.0 in order to make terminology more consistent
     and in order to satisfy these criteria:

<a id="p059-b016"></a>

<!-- p059-b016 -->
• Ignore compatibility with broom names on the assumption an adapter function can be created.
         • Use names that could be compatible with frequentist approaches (hence .width instead of

<a id="p059-b017"></a>

<!-- p059-b017 -->
.prob).

<a id="page-060"></a>

## PDF page 60

<a id="p060-b001"></a>

<!-- p060-b001 -->
60                                                   tidybayes-models

<a id="p060-b002"></a>

<!-- p060-b002 -->
• Always precede with "." to avoid collisions with variable names in models.
    • No abbreviations (remembering if something is abbreviated or not can be a pain).
    • No two-word names (multi-word names can always be standardized on and used in documen-

<a id="p060-b003"></a>

<!-- p060-b003 -->
tation, but I think data frame output should be succinct).
    • Names should be nouns (I made an exception for lower/upper because they are common).

<a id="p060-b004"></a>

<!-- p060-b004 -->
Author(s)
     Matthew Kay

<a id="p060-b005"></a>

<!-- p060-b005 -->
tidybayes-models  Models supported by tidybayes

<a id="p060-b006"></a>

<!-- p060-b006 -->
Description

<a id="p060-b007"></a>

<!-- p060-b007 -->
Tidybayes supports two classes of models and sample formats: Models/formats that provide pre-
     diction functions, and those that do not.

<a id="p060-b008"></a>

<!-- p060-b008 -->
All Supported Models/Sample Formats

<a id="p060-b009"></a>

<!-- p060-b009 -->
All supported models/formats support the base tidybayes sample extraction functions, such as
     tidy_draws(), spread_draws(), gather_draws(), spread_rvars(), and gather_rvars(). These
     models/formats include:

<a id="p060-b010"></a>

<!-- p060-b010 -->
• rstan models
         • cmdstanr models
         • brms::brm() models
         • rstanarm models
         • runjags::runjags() models
         • rjags::jags.model() models, if sampled using rjags::coda.samples()
         • jagsUI::jags() models
         • MCMCglmm::MCMCglmm() models
         • coda::mcmc() and coda::mcmc.list() objects, which are output by several model types.
         • posterior::draws objects
         • Any object with an implementation of posterior::as_draws_df() or posterior::as_draws().

<a id="p060-b011"></a>

<!-- p060-b011 -->
For a list of those available in your environment, run methods(as_draws_df) or methods(as_draws)
         • Any object with an implementation of coda::as.mcmc.list(). For a list of those available

<a id="p060-b012"></a>

<!-- p060-b012 -->
in your environment, run methods(as.mcmc.list)

<a id="p060-b013"></a>

<!-- p060-b013 -->
If you install the tidybayes.rethinking package, models from the rethinking package are also sup-
     ported.

<a id="page-061"></a>

## PDF page 61

<a id="p061-b001"></a>

<!-- p061-b001 -->
tidy_draws                                                            61

<a id="p061-b002"></a>

<!-- p061-b002 -->
Models Supporting Prediction

<a id="p061-b003"></a>

<!-- p061-b003 -->
In addition, the following models support fit and prediction extraction functions, such as add_epred_draws(),
     add_predicted_draws(), add_linpred_draws(), add_epred_rvars(), add_predicted_rvars(),
     and add_linpred_rvars():

<a id="p061-b004"></a>

<!-- p061-b004 -->
• brms::brm() models

<a id="p061-b005"></a>

<!-- p061-b005 -->
• rstanarm models
         • any package with implementations of rstantools::posterior_epred(), rstantools::posterior_predict(),

<a id="p061-b006"></a>

<!-- p061-b006 -->
or rstantools::posterior_linpred() that include an argument called newdata which
            takes a data frame of predictors.

<a id="p061-b007"></a>

<!-- p061-b007 -->
If your model type is not in the above list, you may still be able to use the add_draws() function
     to turn matrices of predictive draws (or fit draws) into tidy data frames. Or, you can wrap output
     from a prediction function in posterior::rvar() and add it to a data frame so long as that output
     is a matrix with draws as rows.

<a id="p061-b008"></a>

<!-- p061-b008 -->
If you install the tidybayes.rethinking package, models from the rethinking package are also sup-
     ported.

<a id="p061-b009"></a>

<!-- p061-b009 -->
Extending tidybayes

<a id="p061-b010"></a>

<!-- p061-b010 -->
To include basic support for new models, one need only implement the tidy_draws() generic func-
     tion for that model. Alternatively, objects that support posterior::as_draws() or coda::as.mcmc.list()
     will automatically be supported by tidy_draws().

<a id="p061-b011"></a>

<!-- p061-b011 -->
To include support for estimation and prediction, one must either implement the epred_draws(),
     predicted_draws(), and linpred_draws() functions or their correspond functions from rstan-
     tools: rstantools::posterior_epred(), rstantools::posterior_predict(), and rstantools::posterior_linpred
     If you take the latter approach, you should include newdata and ndraws arguments that work as
     documented in predicted_draws().

<a id="p061-b012"></a>

<!-- p061-b012 -->
tidy_draws  Get a sample of posterior draws from a model as a tibble

<a id="p061-b013"></a>

<!-- p061-b013 -->
Description
     Extract draws from a Bayesian fit into a wide-format data frame with a .chain, .iteration, and
     .draw column, as well as all variables as columns. This function does not parse indices from
     variable names (e.g. for variable names like "x[1]"); see spread_draws() or gather_draws()
     for functions that parse variable indices.

<a id="p061-b014"></a>

<!-- p061-b014 -->
Usage
     tidy_draws(model, ...)

<a id="p061-b015"></a>

<!-- p061-b015 -->
## Default S3 method:
     tidy_draws(model, ...)

<a id="page-062"></a>

## PDF page 62

<a id="p062-b001"></a>

<!-- p062-b001 -->
62                                         tidy_draws

<a id="p062-b002"></a>

<!-- p062-b002 -->
## S3 method for class 'draws'
     tidy_draws(model, ...)

<a id="p062-b003"></a>

<!-- p062-b003 -->
## S3 method for class 'data.frame'
     tidy_draws(model, ...)

<a id="p062-b004"></a>

<!-- p062-b004 -->
## S3 method for class 'mcmc.list'
     tidy_draws(model, ...)

<a id="p062-b005"></a>

<!-- p062-b005 -->
## S3 method for class 'stanfit'
     tidy_draws(model, ...)

<a id="p062-b006"></a>

<!-- p062-b006 -->
## S3 method for class 'stanreg'
     tidy_draws(model, ...)

<a id="p062-b007"></a>

<!-- p062-b007 -->
## S3 method for class 'runjags'
     tidy_draws(model, ...)

<a id="p062-b008"></a>

<!-- p062-b008 -->
## S3 method for class 'jagsUI'
     tidy_draws(model, ...)

<a id="p062-b009"></a>

<!-- p062-b009 -->
## S3 method for class 'brmsfit'
     tidy_draws(model, ...)

<a id="p062-b010"></a>

<!-- p062-b010 -->
## S3 method for class 'CmdStanFit'
     tidy_draws(model, ...)

<a id="p062-b011"></a>

<!-- p062-b011 -->
## S3 method for class 'CmdStanMCMC'
     tidy_draws(model, ...)

<a id="p062-b012"></a>

<!-- p062-b012 -->
## S3 method for class 'matrix'
     tidy_draws(model, ...)

<a id="p062-b013"></a>

<!-- p062-b013 -->
## S3 method for class 'MCMCglmm'
     tidy_draws(model, ...)

<a id="p062-b014"></a>

<!-- p062-b014 -->
Arguments   A supported Bayesian model fit. Tidybayes supports a variety of model objects;
     model  for a full list of supported models, see tidybayes-models.

<a id="p062-b015"></a>

<!-- p062-b015 -->
...    Further arguments passed to other methods (mostly unused).

<a id="p062-b016"></a>

<!-- p062-b016 -->
Details

<a id="p062-b017"></a>

<!-- p062-b017 -->
This function can be useful for quick glances at models (especially combined with gather_variables()
     and median_qi()), and for models with parameters without indices in their names (like "x[1]").
     spread_draws() and gather_draws(), which do parse variable name indices, call this function
     internally if their input is not already a tidy data frame.

<a id="page-063"></a>

## PDF page 63

<a id="p063-b001"></a>

<!-- p063-b001 -->
ungather_draws                                                                        63

<a id="p063-b002"></a>

<!-- p063-b002 -->
To provide support for new models in tidybayes, you must provide an implementation of this func-
tion or an implementation of coda::as.mcmc.list() (tidy_draws should work on any model
with an implementation of coda::as.mcmc.list())

<a id="p063-b003"></a>

<!-- p063-b003 -->
tidy_draws() can be applied to a data frame that is already a tidy-format data frame of draws,
provided it has one row per draw. In other words, it can be applied to data frames that have the same
format it returns, and it will return the same data frame back, while checking to ensure the .chain,
.iteration, and .draw columns are all integers (converting if possible) and that the .draw column
is unique. This allows you to pass already-tidy-format data frames into other tidybayes functions,
like spread_draws() or gather_draws(). This functionality can be useful if the tidying step is
expensive: you can tidy once, possibly subsetting to some particular variables of interest, then call
spread_draws() or gather_draws() repeatedly to extract variables and indices from the already-
tidied data frame.

<a id="p063-b004"></a>

<!-- p063-b004 -->
Value

<a id="p063-b005"></a>

<!-- p063-b005 -->
A data frame (actually, a tibble) with a .chain column, .iteration column, .draw column, and
     one column for every variable in model.

<a id="p063-b006"></a>

<!-- p063-b006 -->
Author(s)
     Matthew Kay

<a id="p063-b007"></a>

<!-- p063-b007 -->
See Also

<a id="p063-b008"></a>

<!-- p063-b008 -->
spread_draws() or gather_draws(), which use this function internally and provides a friendly
     interface for extracting tidy data frames from model fits.

<a id="p063-b009"></a>

<!-- p063-b009 -->
Examples
      library(magrittr)

<a id="p063-b010"></a>

<!-- p063-b010 -->
data(line, package = "coda")

<a id="p063-b011"></a>

<!-- p063-b011 -->
line %>%
         tidy_draws()

<a id="p063-b012"></a>

<!-- p063-b012 -->
ungather_draws    Turn tidy data frames of variables from a Bayesian model back into
                  untidy data

<a id="p063-b013"></a>

<!-- p063-b013 -->
Description
     Inverse operations of spread_draws() and gather_draws(), giving results that look like tidy_draws().

<a id="page-064"></a>

## PDF page 64

<a id="p064-b001"></a>

<!-- p064-b001 -->
64                                                            ungather_draws

<a id="p064-b002"></a>

<!-- p064-b002 -->
Usage

<a id="p064-b003"></a>

<!-- p064-b003 -->
ungather_draws(                 ".iteration",  ".draw"),
       data,
       ...,
       variable = ".variable",
       value = ".value",
       draw_indices = c(".chain",
       drop_indices = FALSE

<a id="p064-b004"></a>

<!-- p064-b004 -->
)

<a id="p064-b005"></a>

<!-- p064-b005 -->
unspread_draws(    c(".chain",  ".iteration",  ".draw"),
       data,           FALSE
       ...,
       draw_indices =
       drop_indices =

<a id="p064-b006"></a>

<!-- p064-b006 -->
)

<a id="p064-b007"></a>

<!-- p064-b007 -->
Arguments           A tidy data frame of draws, such as one output by spread_draws or gather_draws.
     data
     ...            Expressions in the form of variable_name[dimension_1, dimension_2, ...].
     variable       See spread_draws().
     value
     draw_indices   The name of the column in data that contains the names of variables from the
                    model.
     drop_indices
                    The name of the column in data that contains draws from the variables.

<a id="p064-b008"></a>

<!-- p064-b008 -->
Character vector of column names that should be treated as indices of draws.
                    Operations are done within combinations of these values. The default is c(".chain",
                    ".iteration", ".draw"), which is the same names used for chain, iteration,
                    and draw indices returned by tidy_draws(). Names in draw_indices that are
                    not found in the data are ignored.

<a id="p064-b009"></a>

<!-- p064-b009 -->
Drop the columns specified by draw_indices from the resulting data frame.
                    Default FALSE.

<a id="p064-b010"></a>

<!-- p064-b010 -->
Details

<a id="p064-b011"></a>

<!-- p064-b011 -->
These functions take symbolic specifications of variable names and dimensions in the same format
     as spread_draws() and gather_draws() and invert the tidy data frame back into a data frame
     whose column names are variables with dimensions in them.

<a id="p064-b012"></a>

<!-- p064-b012 -->
Value
     A data frame.

<a id="p064-b013"></a>

<!-- p064-b013 -->
Author(s)
     Matthew Kay

<a id="page-065"></a>

## PDF page 65

<a id="p065-b001"></a>

<!-- p065-b001 -->
x_at_y                                                              65

<a id="p065-b002"></a>

<!-- p065-b002 -->
See Also
     spread_draws(), gather_draws(), tidy_draws().

<a id="p065-b003"></a>

<!-- p065-b003 -->
Examples

<a id="p065-b004"></a>

<!-- p065-b004 -->
library(dplyr)

<a id="p065-b005"></a>

<!-- p065-b005 -->
data(RankCorr, package = "ggdist")

<a id="p065-b006"></a>

<!-- p065-b006 -->
# We can use unspread_draws to allow us to manipulate draws with tidybayes
      # and then transform the draws into a form we can use with packages like bayesplot.
      # Here we subset b[i,j] to just values of i in 1:2 and j == 1, then plot with bayesplot
      RankCorr %>%

<a id="p065-b007"></a>

<!-- p065-b007 -->
spread_draws(b[i,j]) %>%
         filter(i %in% 1:2, j == 1) %>%
         unspread_draws(b[i,j], drop_indices = TRUE) %>%
         bayesplot::mcmc_areas()

<a id="p065-b008"></a>

<!-- p065-b008 -->
# As another example, we could use compare_levels to plot all pairwise comparisons
      # of b[1,j] for j in 1:3
      RankCorr %>%

<a id="p065-b009"></a>

<!-- p065-b009 -->
spread_draws(b[i,j]) %>%
         filter(i == 1, j %in% 1:3) %>%
         compare_levels(b, by = j) %>%
         unspread_draws(b[j], drop_indices = TRUE) %>%
         bayesplot::mcmc_areas()

<a id="p065-b010"></a>

<!-- p065-b010 -->
x_at_y        Generate lookup vectors for composing nested indices

<a id="p065-b011"></a>

<!-- p065-b011 -->
Description

<a id="p065-b012"></a>

<!-- p065-b012 -->
Generates a lookup vector such that x_at_y(x, y)[y] == x. Particularly useful for generating
     lookup tables for nested indices in conjunction with compose_data().

<a id="p065-b013"></a>

<!-- p065-b013 -->
Usage
     x_at_y(x, y, missing = NA)

<a id="p065-b014"></a>

<!-- p065-b014 -->
Arguments     Values in the resulting lookup vector. There should be only one unique value of
     x        x for every corresponding value of y.

<a id="p065-b015"></a>

<!-- p065-b015 -->
y        Keys in the resulting lookup vector. Should be factors or integers.
     missing
              Missing levels from y will be filled in with this value in the resulting lookup
              vector. Default NA.

<a id="page-066"></a>

## PDF page 66

<a id="p066-b001"></a>

<!-- p066-b001 -->
66                                                                         x_at_y

<a id="p066-b002"></a>

<!-- p066-b002 -->
Details

<a id="p066-b003"></a>

<!-- p066-b003 -->
x_at_y(x, y) returns a vector k such that k[y] == x. It also fills in missing values in y: if y is an
     integer, k will contain entries for all values from 1 to max(y); if y is a factor, k will contain entries
     for all values from 1 to nlevels(y). Missing values are replaced with missing (default NA).

<a id="p066-b004"></a>

<!-- p066-b004 -->
Author(s)
     Matthew Kay

<a id="p066-b005"></a>

<!-- p066-b005 -->
See Also
     compose_data().

<a id="p066-b006"></a>

<!-- p066-b006 -->
Examples

<a id="p066-b007"></a>

<!-- p066-b007 -->
library(magrittr)

<a id="p066-b008"></a>

<!-- p066-b008 -->
df = data.frame(
         plot = factor(paste0("p", rep(1:8, times = 2))),
         site = factor(paste0("s", rep(1:4, each = 2, times = 2)))

<a id="p066-b009"></a>

<!-- p066-b009 -->
)

<a id="p066-b010"></a>

<!-- p066-b010 -->
# turns site into a nested index: site[p] gives the site for plot p
      df %>%

<a id="p066-b011"></a>

<!-- p066-b011 -->
compose_data(site = x_at_y(site, plot))

<a id="page-067"></a>

## PDF page 67

<a id="p067-b001"></a>

<!-- p067-b001 -->
Index

<a id="p067-b002"></a>

<!-- p067-b002 -->
∗ datasets                                       add_predicted_rvars (add_epred_rvars),
      tidybayes-deprecated, 57
                                                             14
∗ manip                                          add_predicted_rvars(), 61
      add_draws, 4                               add_predicted_samples
      add_epred_draws, 5
      add_epred_rvars, 14                                    (tidybayes-deprecated), 57
      combine_chains, 21                         add_residual_draws (add_epred_draws), 5
      compare_levels, 22                         apply_prototypes (recover_types), 51
      compose_data, 25                           as.numeric(), 25, 28
      data_list, 27                              as_data_list (data_list), 27
      density_bins, 29                           as_data_list(), 25, 26, 28
      gather_draws, 32                           as_function(), 55
      gather_emmeans_draws, 37                   as_sample_data_frame
      gather_pairs, 39
      gather_rvars, 41                                       (tidybayes-deprecated), 57
      gather_variables, 44                       as_sample_tibble
      get_variables, 46
      predict_curve, 49                                      (tidybayes-deprecated), 57
      recover_types, 51
      sample_draws, 54                           brms::brm(), 11, 18, 60, 61
      summarise_draws.grouped_df, 55             brms::brmsfit, 11, 18
      tidy_draws, 61                             brms::posterior_epred(), 12, 19
      ungather_draws, 63                         brms::posterior_linpred(), 12, 19
                                                 brms::posterior_predict(), 11, 12, 18, 19
add_draws, 4                                     brms::residuals.brmsfit(), 12
add_draws(), 5, 13, 61
add_epred_draws, 5                               coda::as.mcmc.list(), 60, 61, 63
add_epred_draws(), 23, 57, 61                    coda::mcmc(), 60
add_epred_rvars, 14                              coda::mcmc.list(), 60
add_epred_rvars(), 61                            combine_chains, 21
add_fitted_draws                                 compare_levels, 22
                                                 compare_levels(), 24, 30, 31
            (tidybayes-deprecated), 57           compose_data, 25
add_fitted_samples                               compose_data(), 27, 28, 36, 43, 48, 49, 52,

<a id="p067-b003"></a>

<!-- p067-b003 -->
(tidybayes-deprecated), 57                       65, 66
add_linpred_draws (add_epred_draws), 5
add_linpred_draws(), 57, 61                      data.frame, 50
add_linpred_rvars (add_epred_rvars), 14          data_list, 27
add_linpred_rvars(), 61                          density(), 29
add_predicted_draws (add_epred_draws), 5         density_bins, 29
add_predicted_draws(), 4, 5, 20, 30, 58, 61      density_bins(), 50, 51
                                                 diagnostic, 55
                                                 dplyr::do(), 50

<a id="p067-b004"></a>

<!-- p067-b004 -->
67

<a id="page-068"></a>

## PDF page 68

<a id="p068-b001"></a>

<!-- p068-b001 -->
68                                                                                          INDEX

<a id="p068-b002"></a>

<!-- p068-b002 -->
dplyr::mutate(), 26                          geom_pointintervalh
                                                         (tidybayes-deprecated), 57
emmeans contrast method, 31
emmeans contrast methods, 30                 geom_slabh (tidybayes-deprecated), 57
emmeans::contrast-methods, 31                GeomIntervalh (tidybayes-deprecated), 57
emmeans::emm_list(), 37, 38                  GeomPointintervalh
emmeans::emmeans(), 22, 37, 38, 40
emmeans::pairwise.emmc, 31                               (tidybayes-deprecated), 57
emmeans::ref_grid(), 37                      get_variables, 46
emmeans::trt.vs.ctrl.emmc, 31                ggeye (tidybayes-deprecated), 57
emmeans_comparison, 30                       group_by(), 50
emmeans_comparison(), 23, 24                 grouped_df, 50
epred_draws (add_epred_draws), 5
epred_draws(), 57, 61                        hist(), 29
epred_rvars (add_epred_rvars), 14            histogram_bins (density_bins), 29
extract_samples (tidybayes-deprecated),      histogram_bins(), 50

<a id="p068-b003"></a>

<!-- p068-b003 -->
57                               jagsUI::jags(), 60

<a id="p068-b004"></a>

<!-- p068-b004 -->
fitted_draws (tidybayes-deprecated), 57      linpred_draws (add_epred_draws), 5
fitted_samples (tidybayes-deprecated),       linpred_draws(), 57, 61
                                             linpred_rvars (add_epred_rvars), 14
            57                               list(), 27, 28
from_broom_names(), 59
                                             MCMCglmm::MCMCglmm(), 37, 60
gather_draws, 32                             mean(), 50
gather_draws(), 23, 26, 46, 47, 51, 52, 57,  mean_hdcih (tidybayes-deprecated), 57
                                             mean_hdih (tidybayes-deprecated), 57
            60–65                            mean_qih (tidybayes-deprecated), 57
gather_emmeans_draws, 37                     median(), 50
gather_emmeans_draws(), 31, 58               median_hdcih (tidybayes-deprecated), 57
gather_emmeans_samples                       median_hdih (tidybayes-deprecated), 57
                                             median_qi(), 62
            (tidybayes-deprecated), 57       median_qih (tidybayes-deprecated), 57
gather_lsmeans_samples                       Mode(), 50
                                             mode_hdcih (tidybayes-deprecated), 57
            (tidybayes-deprecated), 57       mode_hdih (tidybayes-deprecated), 57
gather_pairs, 39                             mode_qih (tidybayes-deprecated), 57
gather_rvars, 41                             modelr::data_grid(), 50
gather_rvars(), 60
gather_samples (tidybayes-deprecated),       n_prefix, 48
                                             n_prefix(), 25
            57                               nest_rvars, 47
gather_terms (tidybayes-deprecated), 57
gather_variables, 44                         parameters (tidybayes-deprecated), 57
gather_variables(), 62                       point_interval(), 38, 50, 56
geom_dotsh (tidybayes-deprecated), 57        point_intervalh (tidybayes-deprecated),
geom_dotsintervalh
                                                         57
            (tidybayes-deprecated), 57       posterior::as_draws(), 60, 61
geom_eye (tidybayes-deprecated), 57          posterior::as_draws_df(), 60
geom_eyeh (tidybayes-deprecated), 57         posterior::as_draws_rvars(), 43
geom_halfeyeh (tidybayes-deprecated), 57     posterior::draws, 60
geom_intervalh (tidybayes-deprecated),

<a id="p068-b005"></a>

<!-- p068-b005 -->
57

<a id="page-069"></a>

## PDF page 69

<a id="p069-b001"></a>

<!-- p069-b001 -->
INDEX                                                                                             69

<a id="p069-b002"></a>

<!-- p069-b002 -->
posterior::rvar, 23, 41, 47                 stat_dist_dotsh (tidybayes-deprecated),
posterior::rvar(), 43
posterior::summarise_draws(), 56                        57
predict.glm(), 12, 19                       stat_dist_dotsintervalh
predict_curve, 49
predict_curve(), 29                                     (tidybayes-deprecated), 57
predict_curve_density (predict_curve),      stat_dist_eyeh (tidybayes-deprecated),

<a id="p069-b003"></a>

<!-- p069-b003 -->
49                                          57
predicted_draws (add_epred_draws), 5        stat_dist_gradientintervalh
predicted_draws(), 58, 61
predicted_rvars (add_epred_rvars), 14                   (tidybayes-deprecated), 57
predicted_samples                           stat_dist_halfeyeh

<a id="p069-b004"></a>

<!-- p069-b004 -->
(tidybayes-deprecated), 57                  (tidybayes-deprecated), 57
                                            stat_dist_intervalh
recover_types, 51
recover_types(), 34–36, 42, 43                          (tidybayes-deprecated), 57
relevel(), 24                               stat_dist_pointintervalh
residual_draws (add_epred_draws), 5
rjags::coda.samples(), 60                               (tidybayes-deprecated), 57
rjags::jags.model(), 60                     stat_dist_slabh (tidybayes-deprecated),
rstan, 60
rstanarm, 60, 61                                        57
rstanarm::posterior_epred(), 12, 19         stat_dotsh (tidybayes-deprecated), 57
rstanarm::posterior_linpred(), 12, 19       stat_dotsintervalh
rstanarm::posterior_predict(), 12, 19
rstanarm::stan_polr(), 11, 18                           (tidybayes-deprecated), 57
rstanarm::stanreg-objects, 11, 18, 37       stat_eye(), 58
rstantools::posterior_epred(), 61           stat_eyeh (tidybayes-deprecated), 57
rstantools::posterior_linpred(), 61         stat_gradientintervalh
rstantools::posterior_predict(), 61
runjags::runjags(), 60                                  (tidybayes-deprecated), 57
rvar, 14, 19, 20, 42, 43, 47, 48            stat_halfeye(), 58
                                            stat_halfeyeh (tidybayes-deprecated), 57
sample_draws, 54                            stat_histintervalh
spread_draws (gather_draws), 32
spread_draws(), 10, 13, 22, 23, 26, 43–47,              (tidybayes-deprecated), 57
                                            stat_intervalh (tidybayes-deprecated),
            50–52, 57, 60–65
spread_rvars (gather_rvars), 41                         57
spread_rvars(), 18, 20, 36, 60              stat_lineribbon(), 30
spread_samples (tidybayes-deprecated),      stat_pointintervalh

<a id="p069-b005"></a>

<!-- p069-b005 -->
57                                          (tidybayes-deprecated), 57
stat_ccdfintervalh                          stat_slabh (tidybayes-deprecated), 57
                                            summarise_draws.grouped_df, 55
            (tidybayes-deprecated), 57
stat_cdfintervalh                           tibble, 5, 13, 20, 50, 56, 63
                                            tidy_draws, 61
            (tidybayes-deprecated), 57      tidy_draws(), 23, 33, 44–46, 58, 60, 61,
stat_dist_ccdfintervalh
                                                        63–65
            (tidybayes-deprecated), 57      tidy_samples (tidybayes-deprecated), 57
stat_dist_cdfintervalh                      tidybayes (tidybayes-package), 3
                                            tidybayes-deprecated, 57
            (tidybayes-deprecated), 57      tidybayes-models, 3, 10, 18, 32, 41, 46, 51,

<a id="p069-b006"></a>

<!-- p069-b006 -->
60, 62
                                            tidybayes-package, 3
                                            to_broom_names(), 33, 42, 59
                                            to_ggmcmc_names(), 33, 42

<a id="p069-b007"></a>

<!-- p069-b007 -->
ungather_draws, 63

<a id="page-070"></a>

## PDF page 70

<a id="p070-b001"></a>

<!-- p070-b001 -->
70                                      INDEX

<a id="p070-b002"></a>

<!-- p070-b002 -->
ungather_draws(), 57
ungather_samples

<a id="p070-b003"></a>

<!-- p070-b003 -->
(tidybayes-deprecated), 57
unnest_rvars (nest_rvars), 47
unspread_draws (ungather_draws), 63
unspread_draws(), 57
unspread_samples

<a id="p070-b004"></a>

<!-- p070-b004 -->
(tidybayes-deprecated), 57

<a id="p070-b005"></a>

<!-- p070-b005 -->
x_at_y, 65
x_at_y(), 26
