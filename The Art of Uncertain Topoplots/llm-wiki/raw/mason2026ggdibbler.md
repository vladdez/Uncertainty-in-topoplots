---
id: "mason2026ggdibbler"
title: "ggdibbler: Add Uncertainty to Data Visualisations"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/mason2026ggdibbler.pdf"
source_sha256: "38a2c5840873de8784a1a24bfc9d7d2d8c1ea31232f9415489701cceec8e8adf"
extraction_format: 1
---

# ggdibbler: Add Uncertainty to Data Visualisations — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Package ‘ggdibbler’

<a id="p001-b002"></a>

<!-- p001-b002 -->
May 13, 2026

<a id="p001-b003"></a>

<!-- p001-b003 -->
Type Package
Title Add Uncertainty to Data Visualisations
Version 0.6.5
Maintainer Harriet Mason <harriet.m.mason@gmail.com>
Description A 'ggplot2' extension for visualising uncertainty with the goal

<a id="p001-b004"></a>

<!-- p001-b004 -->
of signal suppression. Usually, uncertainty visualisation focuses on
       expressing uncertainty as a distribution or probability, whereas
       'ggdibbler' differentiates itself by viewing an uncertainty
       visualisation as an adjustment to an existing graphic that
       incorporates the inherent uncertainty in the estimates. You provide
       the code for an existing plot, but replace any of the variables with a
       vector of distributions, and it will convert the visualisation into
       it's signal suppression counterpart.
License GPL-3

<a id="p001-b005"></a>

<!-- p001-b005 -->
URL https://harriet-mason.github.io/ggdibbler/,
       https://github.com/harriet-mason/ggdibbler

<a id="p001-b006"></a>

<!-- p001-b006 -->
Depends R (>= 4.1.0)
Imports distributional, dplyr, ggplot2, rlang, lifecycle, scales,

<a id="p001-b007"></a>

<!-- p001-b007 -->
tidyr, tibble, cli, sf
Suggests knitr, rmarkdown, testthat (>= 3.0.0), vdiffr, mgcv, fable,

<a id="p001-b008"></a>

<!-- p001-b008 -->
urca, gganimate, tidyverse, tidygraph, ggthemes, gifski,
       ggridges, quantreg, ggdist, ggraph, feasts, patchwork
VignetteBuilder knitr
Config/testthat/edition 3
Encoding UTF-8
LazyData true
RoxygenNote 7.3.2

<a id="p001-b009"></a>

<!-- p001-b009 -->
BugReports https://github.com/harriet-mason/ggdibbler/issues
NeedsCompilation no

<a id="p001-b010"></a>

<!-- p001-b010 -->
1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2                                                                                Contents

<a id="p002-b002"></a>

<!-- p002-b002 -->
Author Harriet Mason [aut, cre] (ORCID:
         <https://orcid.org/0009-0007-4568-8215>),
       Dianne Cook [aut, ths] (ORCID: <https://orcid.org/0000-0002-3813-7155>),
       Sarah Goodwin [aut, ths] (ORCID:
         <https://orcid.org/0000-0001-8894-8282>),
       Susan VanderPlas [aut, ths] (ORCID:
         <https://orcid.org/0000-0002-3803-0972>)

<a id="p002-b003"></a>

<!-- p002-b003 -->
Repository CRAN

<a id="p002-b004"></a>

<!-- p002-b004 -->
Date/Publication 2026-05-13 14:50:02 UTC

<a id="p002-b005"></a>

<!-- p002-b005 -->
Contents

<a id="p002-b006"></a>

<!-- p002-b006 -->
geom_abline_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
           geom_bar_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
           geom_bin_2d_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10
           geom_boxplot_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13
           geom_contour_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17
           geom_count_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
           geom_crossbar_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25
           geom_curve_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
           geom_density_2d_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33
           geom_density_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36
           geom_dotplot_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40
           geom_freqpoly_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43
           geom_hex_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47
           geom_jitter_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50
           geom_label_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53
           geom_path_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56
           geom_point_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60
           geom_polygon_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
           geom_quantile_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66
           geom_raster_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69
           geom_ribbon_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74
           geom_rug_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78
           geom_sf_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81
           geom_smooth_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83
           geom_spoke_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87
           geom_violin_sample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90
           position_dodge_nested . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94
           position_identity_identity . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96
           position_nest . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96
           position_stack_nested . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97
           position_subdivide . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98
           sample_expand . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99
           scale_continuous_distribution . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100
           scale_discrete_distribution . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102
           scale_type.distribution . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
geom_abline_sample                                                                       3

<a id="p003-b002"></a>

<!-- p003-b002 -->
Index  smaller_uncertain_diamonds . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106
       StatConnectSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107
       StatEcdfSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109
       StatEllipseSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112
       StatIdentitySample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115
       StatManualSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118
       StatQqLineSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121
       StatSummary2dSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125
       StatSummaryBinSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129
       StatUniqueSample . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132
       toy_temp . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135
       toy_temp_dist . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135
       uncertain_economics . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136
       uncertain_faithful . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136
       uncertain_faithfuld . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137
       uncertain_mpg . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137
       uncertain_mtcars . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138
       walktober . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138

<a id="p003-b003"></a>

<!-- p003-b003 -->
139

<a id="p003-b004"></a>

<!-- p003-b004 -->
geom_abline_sample Reference lines with uncertainty: horizontal, vertical, and diagonal

<a id="p003-b005"></a>

<!-- p003-b005 -->
Description

<a id="p003-b006"></a>

<!-- p003-b006 -->
Identical to geom_vline, geom_hline and geom_abline, except that it will accept a distribution in
     place of any of the usual aesthetics.

<a id="p003-b007"></a>

<!-- p003-b007 -->
Usage

<a id="p003-b008"></a>

<!-- p003-b008 -->
geom_abline_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        times = 10,
        seed = NULL,
        ...,
        slope,
        intercept,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = FALSE

<a id="p003-b009"></a>

<!-- p003-b009 -->
)

<a id="p003-b010"></a>

<!-- p003-b010 -->
geom_hline_sample(
        mapping = NULL,
        data = NULL,

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4                                geom_abline_sample

<a id="p004-b002"></a>

<!-- p004-b002 -->
stat = "identity_sample",
      position = "identity",
      ...,
      seed = NULL,
      times = 10,
      yintercept,
      na.rm = FALSE,
      show.legend = NA,
      inherit.aes = FALSE
   )

<a id="p004-b003"></a>

<!-- p004-b003 -->
geom_vline_sample(
      mapping = NULL,
      data = NULL,
      stat = "identity_sample",
      position = "identity",
      ...,
      times = 10,
      seed = NULL,
      xintercept,
      na.rm = FALSE,
      show.legend = NA,
      inherit.aes = FALSE

<a id="p004-b004"></a>

<!-- p004-b004 -->
)

<a id="p004-b005"></a>

<!-- p004-b005 -->
Arguments     Set of aesthetic mappings created by aes().
     mapping
     data     The data to be displayed in this layer. There are three options:
              If NULL, the default, the data is inherited from the plot data as specified in the
     stat     call to ggplot().
              A data.frame, or other object, will override the plot data. All objects will be
              fortified to produce a data frame. See fortify() for which variables will be
              created.
              A function will be called with a single argument, the plot data. The return
              value must be a data.frame, and will be used as the layer data. A function
              can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p004-b006"></a>

<!-- p004-b006 -->
The statistical transformation to use on the data for this layer. When using a
              geom_*() function to construct a layer, the stat argument can be used to over-
              ride the default coupling between geoms and stats. The stat argument accepts
              the following:

<a id="p004-b007"></a>

<!-- p004-b007 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p004-b008"></a>

<!-- p004-b008 -->
• A string naming the stat. To give the stat as a string, strip the function name
                   of the stat_ prefix. For example, to use stat_count(), give the stat as
                   "count".

<a id="p004-b009"></a>

<!-- p004-b009 -->
• For more information and other ways to specify the stat, see the layer stat
                   documentation.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
geom_abline_sample  5

<a id="p005-b002"></a>

<!-- p005-b002 -->
times               A parameter used to control the number of values sampled from each distribu-
seed                tion.
...
                    Set the seed for the layers random draw, allows you to plot the same draw across
na.rm               multiple layers.
show.legend
inherit.aes         Other arguments passed on to layer()’s params argument. These arguments
position            broadly fall into one of 4 categories below. Notably, further arguments to the
                    position argument, or aesthetics that are required can not be passed through
                    .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p005-b003"></a>

<!-- p005-b003 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                         apply to the layer as a whole. For example, colour = "red" or linewidth
                         = 3. The geom’s documentation has an Aesthetics section that lists the
                         available options. The ’required’ aesthetics cannot be passed on to the
                         params. Please note that while passing unmapped aesthetics as vectors is
                         technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.

<a id="p005-b004"></a>

<!-- p005-b004 -->
• When constructing a layer using a stat_*() function, the ... argument
                         can be used to pass on parameters to the geom part of the layer. An example
                         of this is stat_density(geom = "area", outline.type = "both"). The
                         geom’s documentation lists which parameters it can accept.

<a id="p005-b005"></a>

<!-- p005-b005 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                         argument can be used to pass on parameters to the stat part of the layer.
                         An example of this is geom_area(stat = "density", adjust = 0.5). The
                         stat’s documentation lists which parameters it can accept.

<a id="p005-b006"></a>

<!-- p005-b006 -->
• The key_glyph argument of layer() may also be passed on through ....
                         This can be one of the functions described as key glyphs, to change the
                         display of the layer in the legend.

<a id="p005-b007"></a>

<!-- p005-b007 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                    missing values are silently removed.

<a id="p005-b008"></a>

<!-- p005-b008 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                    any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                    can also be a named logical vector to finely select the aesthetics to display. To
                    include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                    levels are shown in legend, but unobserved levels are omitted.

<a id="p005-b009"></a>

<!-- p005-b009 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                    This is most useful for helper functions that define both data and aesthetics and
                    shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p005-b010"></a>

<!-- p005-b010 -->
A position adjustment to use on the data for this layer. This can be used in
                    various ways, including to prevent overplotting and improving the display. The
                    position argument accepts the following:

<a id="p005-b011"></a>

<!-- p005-b011 -->
• The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.

<a id="p005-b012"></a>

<!-- p005-b012 -->
• A string naming the position adjustment. To give the position as a string,
                         strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p005-b013"></a>

<!-- p005-b013 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6                                           geom_bar_sample

<a id="p006-b002"></a>

<!-- p006-b002 -->
xintercept, yintercept, slope, intercept

<a id="p006-b003"></a>

<!-- p006-b003 -->
Parameters that control the position of the line. If these are set, data, mapping
                          and show.legend are overridden.

<a id="p006-b004"></a>

<!-- p006-b004 -->
Value
     A ggplot2 layer

<a id="p006-b005"></a>

<!-- p006-b005 -->
Examples

<a id="p006-b006"></a>

<!-- p006-b006 -->
# load libraries
      library(ggplot2)
      library(distributional)

<a id="p006-b007"></a>

<!-- p006-b007 -->
# ggplot
      p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
      # ggdibbler
      q <- ggplot(uncertain_mtcars, aes(wt, mpg)) + geom_point_sample(alpha=0.3)

<a id="p006-b008"></a>

<!-- p006-b008 -->
# ggplot
      p + geom_abline(intercept = 20) # ggplot
      q + geom_abline_sample(intercept = dist_normal(20, 1), alpha=0.3) # ggdibbler
      p + geom_vline(xintercept = 5) # ggplot
      q + geom_vline_sample(xintercept = dist_normal(5, 0.1), alpha=0.3) # ggdibbler
      p + geom_hline(yintercept = 20) # ggplot
      q + geom_hline_sample(yintercept = dist_normal(20, 1), alpha=0.3) # ggdibbler

<a id="p006-b009"></a>

<!-- p006-b009 -->
# Calculate slope and intercept of line of best fit
      # get coef and standard error
      summary(lm(mpg ~ wt, data = mtcars))
      # ggplot for coef
      p + geom_abline(intercept = 37, slope = -5) # ggplot
      # ggdibbler for coef AND standard error
      p + geom_abline_sample(intercept = dist_normal(37, 1.8),

<a id="p006-b010"></a>

<!-- p006-b010 -->
slope = dist_normal(-5, 0.56),
         times=30, alpha=0.3) # ggplot

<a id="p006-b011"></a>

<!-- p006-b011 -->
geom_bar_sample    Uncertain Bar Charts

<a id="p006-b012"></a>

<!-- p006-b012 -->
Description

<a id="p006-b013"></a>

<!-- p006-b013 -->
Identical to geom_bar, except that it will accept a distribution in place of any of the usual aesthetics.

<a id="p006-b014"></a>

<!-- p006-b014 -->
Usage
     geom_bar_sample(
        mapping = NULL,
        data = NULL,
        stat = "count_sample",

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
geom_bar_sample                  7

<a id="p007-b002"></a>

<!-- p007-b002 -->
position = "stack_dodge",
   ...,
   just = 0.5,
   times = 10,
   seed = NULL,
   lineend = "butt",
   linejoin = "mitre",
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p007-b003"></a>

<!-- p007-b003 -->
geom_col_sample(
   mapping = NULL,
   data = NULL,
   stat = "identity_sample",
   position = "stack_dodge",
   ...,
   just = 0.5,
   times = 10,
   seed = NULL,
   lineend = "butt",
   linejoin = "mitre",
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE

<a id="p007-b004"></a>

<!-- p007-b004 -->
)

<a id="p007-b005"></a>

<!-- p007-b005 -->
stat_count_sample(
   mapping = NULL,
   data = NULL,
   geom = "bar",
   position = "stack_identity",
   ...,
   orientation = NA,
   times = 10,
   seed = NULL,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE

<a id="p007-b006"></a>

<!-- p007-b006 -->
)

<a id="p007-b007"></a>

<!-- p007-b007 -->
Arguments        Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping     TRUE (the default), it is combined with the default mapping at the top level of
                 the plot. You must supply mapping if there is no plot mapping.
     data
                 The data to be displayed in this layer. There are three options:

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8                                                                                        geom_bar_sample
     position
     ...       If NULL, the default, the data is inherited from the plot data as specified in the
               call to ggplot().
     just      A data.frame, or other object, will override the plot data. All objects will be
     times     fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p008-b002"></a>

<!-- p008-b002 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p008-b003"></a>

<!-- p008-b003 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p008-b004"></a>

<!-- p008-b004 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p008-b005"></a>

<!-- p008-b005 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p008-b006"></a>

<!-- p008-b006 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the
               position argument, or aesthetics that are required can not be passed through
               .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p008-b007"></a>

<!-- p008-b007 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                    apply to the layer as a whole. For example, colour = "red" or linewidth
                    = 3. The geom’s documentation has an Aesthetics section that lists the
                    available options. The ’required’ aesthetics cannot be passed on to the
                    params. Please note that while passing unmapped aesthetics as vectors is
                    technically possible, the order and required length is not guaranteed to be
                    parallel to the input data.

<a id="p008-b008"></a>

<!-- p008-b008 -->
• When constructing a layer using a stat_*() function, the ... argument
                    can be used to pass on parameters to the geom part of the layer. An example
                    of this is stat_density(geom = "area", outline.type = "both"). The
                    geom’s documentation lists which parameters it can accept.

<a id="p008-b009"></a>

<!-- p008-b009 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                    argument can be used to pass on parameters to the stat part of the layer.
                    An example of this is geom_area(stat = "density", adjust = 0.5). The
                    stat’s documentation lists which parameters it can accept.

<a id="p008-b010"></a>

<!-- p008-b010 -->
• The key_glyph argument of layer() may also be passed on through ....
                    This can be one of the functions described as key glyphs, to change the
                    display of the layer in the legend.

<a id="p008-b011"></a>

<!-- p008-b011 -->
Adjustment for column placement. Set to 0.5 by default, meaning that columns
               will be centered about axis breaks. Set to 0 or 1 to place columns to the left/right
               of axis breaks. Note that this argument may have unintended behaviour when
               used with alternative positions, e.g. position_dodge().

<a id="p008-b012"></a>

<!-- p008-b012 -->
A parameter used to control the number of values sampled from each distribu-
               tion.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
geom_bar_sample                                                                                           9

<a id="p009-b002"></a>

<!-- p009-b002 -->
seed                  Set the seed for the layers random draw, allows you to plot the same draw across
lineend               multiple layers.
linejoin
na.rm                 Line end style (round, butt, square).
show.legend
                      Line join style (round, mitre, bevel).
inherit.aes
                      If FALSE, the default, missing values are removed with a warning. If TRUE,
geom, stat            missing values are silently removed.

<a id="p009-b003"></a>

<!-- p009-b003 -->
orientation           logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p009-b004"></a>

<!-- p009-b004 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p009-b005"></a>

<!-- p009-b005 -->
Override the default connection between geom_bar() and stat_count(). For
                      more information about overriding these connections, see how the stat and geom
                      arguments work.

<a id="p009-b006"></a>

<!-- p009-b006 -->
The orientation of the layer. The default (NA) automatically determines the ori-
                      entation from the aesthetic mapping. In the rare event that this fails it can be
                      given explicitly by setting orientation to either "x" or "y". See the Orienta-
                      tion section for more detail.

<a id="p009-b007"></a>

<!-- p009-b007 -->
Value
     A ggplot2 layer

<a id="p009-b008"></a>

<!-- p009-b008 -->
Examples

<a id="p009-b009"></a>

<!-- p009-b009 -->
library(distributional)
      library(ggplot2)

<a id="p009-b010"></a>

<!-- p009-b010 -->
# Set up data
      g <- ggplot(mpg, aes(class)) #ggplot
      q <- ggplot(uncertain_mpg, aes(class)) #ggdibbler

<a id="p009-b011"></a>

<!-- p009-b011 -->
# Number of cars in each class:
      g + geom_bar() #ggplot
      q + geom_bar_sample() #ggdibbler - a
      q + geom_bar_sample(position = "identity_identity", alpha=0.1) #ggdibbler - b

<a id="p009-b012"></a>

<!-- p009-b012 -->
# make dataframe
      df <- data.frame(trt = c("a", "b", "c"), outcome = c(2.3, 1.9, 3.2))
      uncertain_df <- data.frame(trt = c("a", "b", "c"),

<a id="p009-b013"></a>

<!-- p009-b013 -->
outcome = dist_normal(mean = c(2.3, 1.9, 3.2),
                                                                                 sd = c(0.5, 0.8, 0.7)))

<a id="p009-b014"></a>

<!-- p009-b014 -->
# geom_col also has a sample counterpart
      # ggplot
      ggplot(df, aes(trt, outcome)) + geom_col()
      # ggdibbler

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10  geom_bin_2d_sample

<a id="p010-b002"></a>

<!-- p010-b002 -->
ggplot(uncertain_df, aes(x=trt, y=outcome)) + geom_col_sample()

<a id="p010-b003"></a>

<!-- p010-b003 -->
# ggplot
    ggplot(mpg, aes(y = class)) +

<a id="p010-b004"></a>

<!-- p010-b004 -->
geom_bar(aes(fill = drv), position = position_stack(reverse = TRUE)) +
       theme(legend.position = "top")
    # ggdibbler
    ggplot(uncertain_mpg, aes(y = class)) +
       geom_bar_sample(aes(fill = drv), alpha=1,

<a id="p010-b005"></a>

<!-- p010-b005 -->
position = position_stack_dodge(reverse = TRUE)) +
       theme(legend.position = "top")

<a id="p010-b006"></a>

<!-- p010-b006 -->
geom_bin_2d_sample Uncertain heatmap of 2d bin counts

<a id="p010-b007"></a>

<!-- p010-b007 -->
Description

<a id="p010-b008"></a>

<!-- p010-b008 -->
Identical to geom_bin_2d, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p010-b009"></a>

<!-- p010-b009 -->
Usage

<a id="p010-b010"></a>

<!-- p010-b010 -->
geom_bin_2d_sample(
        mapping = NULL,
        data = NULL,
        stat = "bin2d_sample",
        position = "identity_dodge",
        ...,
        times = 10,
        seed = NULL,
        lineend = "butt",
        linejoin = "mitre",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p010-b011"></a>

<!-- p010-b011 -->
)

<a id="p010-b012"></a>

<!-- p010-b012 -->
stat_bin_2d_sample(
        mapping = NULL,
        data = NULL,
        geom = "tile",
        position = "identity_dodge",
        ...,
        times = 10,
        seed = NULL,
        binwidth = NULL,
        bins = 30,
        breaks = NULL,

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
geom_bin_2d_sample     11

<a id="p011-b002"></a>

<!-- p011-b002 -->
drop = TRUE,
   boundary = NULL,
   closed = NULL,
   center = NULL,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p011-b003"></a>

<!-- p011-b003 -->
Arguments           Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping        TRUE (the default), it is combined with the default mapping at the top level of
     data           the plot. You must supply mapping if there is no plot mapping.

<a id="p011-b004"></a>

<!-- p011-b004 -->
position       The data to be displayed in this layer. There are three options:
                    If NULL, the default, the data is inherited from the plot data as specified in the
     ...            call to ggplot().
                    A data.frame, or other object, will override the plot data. All objects will be
                    fortified to produce a data frame. See fortify() for which variables will be
                    created.
                    A function will be called with a single argument, the plot data. The return
                    value must be a data.frame, and will be used as the layer data. A function
                    can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p011-b005"></a>

<!-- p011-b005 -->
A position adjustment to use on the data for this layer. This can be used in
                    various ways, including to prevent overplotting and improving the display. The
                    position argument accepts the following:

<a id="p011-b006"></a>

<!-- p011-b006 -->
• The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.

<a id="p011-b007"></a>

<!-- p011-b007 -->
• A string naming the position adjustment. To give the position as a string,
                         strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p011-b008"></a>

<!-- p011-b008 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="p011-b009"></a>

<!-- p011-b009 -->
Other arguments passed on to layer()’s params argument. These arguments
                    broadly fall into one of 4 categories below. Notably, further arguments to the
                    position argument, or aesthetics that are required can not be passed through
                    .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p011-b010"></a>

<!-- p011-b010 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                         apply to the layer as a whole. For example, colour = "red" or linewidth
                         = 3. The geom’s documentation has an Aesthetics section that lists the
                         available options. The ’required’ aesthetics cannot be passed on to the
                         params. Please note that while passing unmapped aesthetics as vectors is
                         technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.

<a id="p011-b011"></a>

<!-- p011-b011 -->
• When constructing a layer using a stat_*() function, the ... argument
                         can be used to pass on parameters to the geom part of the layer. An example

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12                                                                                     geom_bin_2d_sample

<a id="p012-b002"></a>

<!-- p012-b002 -->
times             of this is stat_density(geom = "area", outline.type = "both"). The
     seed              geom’s documentation lists which parameters it can accept.
     lineend         • Inversely, when constructing a layer using a geom_*() function, the ...
     linejoin          argument can be used to pass on parameters to the stat part of the layer.
     na.rm             An example of this is geom_area(stat = "density", adjust = 0.5). The
     show.legend       stat’s documentation lists which parameters it can accept.
                     • The key_glyph argument of layer() may also be passed on through ....
     inherit.aes       This can be one of the functions described as key glyphs, to change the
     geom, stat        display of the layer in the legend.
     binwidth
                  A parameter used to control the number of values sampled from each distribu-
     bins         tion.
     breaks
     drop         Set the seed for the layers random draw, allows you to plot the same draw across
     closed       multiple layers.

<a id="p012-b003"></a>

<!-- p012-b003 -->
Line end style (round, butt, square).

<a id="p012-b004"></a>

<!-- p012-b004 -->
Line join style (round, mitre, bevel).

<a id="p012-b005"></a>

<!-- p012-b005 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="p012-b006"></a>

<!-- p012-b006 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="p012-b007"></a>

<!-- p012-b007 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p012-b008"></a>

<!-- p012-b008 -->
Use to override the default connection between geom_bin_2d() and stat_bin_2d().
                  For more information about overriding these connections, see how the stat and
                  geom arguments work.

<a id="p012-b009"></a>

<!-- p012-b009 -->
The width of the bins. Can be specified as a numeric value or as a function that
                  takes x after scale transformation as input and returns a single numeric value.
                  When specifying a function along with a grouping structure, the function will
                  be called once per group. The default is to use the number of bins in bins,
                  covering the range of the data. You should always override this value, exploring
                  multiple widths to find the best to illustrate the stories in your data.
                  The bin width of a date variable is the number of days in each time; the bin
                  width of a time variable is the number of seconds.

<a id="p012-b010"></a>

<!-- p012-b010 -->
Number of bins. Overridden by binwidth. Defaults to 30.

<a id="p012-b011"></a>

<!-- p012-b011 -->
Alternatively, you can supply a numeric vector giving the bin boundaries. Over-
                  rides binwidth, bins, center, and boundary. Can also be a function that takes
                  group-wise values as input and returns bin boundaries.

<a id="p012-b012"></a>

<!-- p012-b012 -->
if TRUE removes all cells with 0 counts.

<a id="p012-b013"></a>

<!-- p012-b013 -->
One of "right" or "left" indicating whether right or left edges of bins are
                  included in the bin.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
geom_boxplot_sample                                           13

<a id="p013-b002"></a>

<!-- p013-b002 -->
center, boundary
                       bin position specifiers. Only one, center or boundary, may be specified for a
                       single plot. center specifies the center of one of the bins. boundary specifies

<a id="p013-b003"></a>

<!-- p013-b003 -->
the boundary between two bins. Note that if either is above or below the range of
                       the data, things will be shifted by the appropriate integer multiple of binwidth.
                       For example, to center on integers use binwidth = 1 and center = 0, even if 0 is

<a id="p013-b004"></a>

<!-- p013-b004 -->
outside the range of the data. Alternatively, this same alignment can be specified
                       with binwidth = 1 and boundary = 0.5, even if 0.5 is outside the range of the

<a id="p013-b005"></a>

<!-- p013-b005 -->
data.

<a id="p013-b006"></a>

<!-- p013-b006 -->
Value
     A ggplot2 layer

<a id="p013-b007"></a>

<!-- p013-b007 -->
Examples

<a id="p013-b008"></a>

<!-- p013-b008 -->
# ggplot
      library(ggplot2)
      d <- ggplot(smaller_diamonds, aes(x, y))
      d + geom_bin_2d()
      # ggdibbler
      b <- ggplot(smaller_uncertain_diamonds, aes(x, y))
      # the ggdibbler default position adjustment is dodging
      b + geom_bin_2d_sample(times=100)
      # but it can change it to be transparency
      b + geom_bin_2d_sample(position="identity", alpha=0.1)
      # Still have the same options
      d + geom_bin_2d(bins = 10) #ggplot
      b + geom_bin_2d_sample(bins = 10) #ggdibbler

<a id="p013-b009"></a>

<!-- p013-b009 -->
geom_boxplot_sample An uncertain box and whiskers plot (in the style of Tukey)

<a id="p013-b010"></a>

<!-- p013-b010 -->
Description

<a id="p013-b011"></a>

<!-- p013-b011 -->
Identical to geom_boxplot, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p013-b012"></a>

<!-- p013-b012 -->
Usage
     geom_boxplot_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        stat = "boxplot_sample",
        position = "identity",
        ...,
        outliers = TRUE,

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14                                 geom_boxplot_sample

<a id="p014-b002"></a>

<!-- p014-b002 -->
outlier.colour = NULL,
        outlier.color = NULL,
        outlier.fill = NULL,
        outlier.shape = NULL,
        outlier.size = NULL,
        outlier.stroke = 0.5,
        outlier.alpha = NULL,
        whisker.colour = NULL,
        whisker.color = NULL,
        whisker.linetype = NULL,
        whisker.linewidth = NULL,
        staple.colour = NULL,
        staple.color = NULL,
        staple.linetype = NULL,
        staple.linewidth = NULL,
        median.colour = NULL,
        median.color = NULL,
        median.linetype = NULL,
        median.linewidth = NULL,
        box.colour = NULL,
        box.color = NULL,
        box.linetype = NULL,
        box.linewidth = NULL,
        notch = FALSE,
        notchwidth = 0.5,
        staplewidth = 0,
        varwidth = FALSE,
        na.rm = FALSE,
        orientation = NA,
        show.legend = NA,
        inherit.aes = TRUE
     )

<a id="p014-b003"></a>

<!-- p014-b003 -->
stat_boxplot_sample(
        mapping = NULL,
        data = NULL,
        geom = "boxplot",
        position = "identity",
        ...,
        times = 10,
        orientation = NA,
        seed = NULL,
        coef = 1.5,
        quantile.type = 7,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p014-b004"></a>

<!-- p014-b004 -->
)

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
geom_boxplot_sample  15

<a id="p015-b002"></a>

<!-- p015-b002 -->
Arguments            Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping         TRUE (the default), it is combined with the default mapping at the top level of
     data            the plot. You must supply mapping if there is no plot mapping.

<a id="p015-b003"></a>

<!-- p015-b003 -->
times           The data to be displayed in this layer. There are three options:
     seed            If NULL, the default, the data is inherited from the plot data as specified in the
     position        call to ggplot().
                     A data.frame, or other object, will override the plot data. All objects will be
     ...             fortified to produce a data frame. See fortify() for which variables will be
                     created.
                     A function will be called with a single argument, the plot data. The return
                     value must be a data.frame, and will be used as the layer data. A function
                     can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p015-b004"></a>

<!-- p015-b004 -->
A parameter used to control the number of values sampled from each distribu-
                     tion.

<a id="p015-b005"></a>

<!-- p015-b005 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                     multiple layers.

<a id="p015-b006"></a>

<!-- p015-b006 -->
A position adjustment to use on the data for this layer. This can be used in
                     various ways, including to prevent overplotting and improving the display. The
                     position argument accepts the following:

<a id="p015-b007"></a>

<!-- p015-b007 -->
• The result of calling a position function, such as position_jitter(). This
                          method allows for passing extra arguments to the position.

<a id="p015-b008"></a>

<!-- p015-b008 -->
• A string naming the position adjustment. To give the position as a string,
                          strip the function name of the position_ prefix. For example, to use
                          position_jitter(), give the position as "jitter".

<a id="p015-b009"></a>

<!-- p015-b009 -->
• For more information and other ways to specify the position, see the layer
                          position documentation.

<a id="p015-b010"></a>

<!-- p015-b010 -->
Other arguments passed on to layer()’s params argument. These arguments
                     broadly fall into one of 4 categories below. Notably, further arguments to the
                     position argument, or aesthetics that are required can not be passed through
                     .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p015-b011"></a>

<!-- p015-b011 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                          apply to the layer as a whole. For example, colour = "red" or linewidth
                          = 3. The geom’s documentation has an Aesthetics section that lists the
                          available options. The ’required’ aesthetics cannot be passed on to the
                          params. Please note that while passing unmapped aesthetics as vectors is
                          technically possible, the order and required length is not guaranteed to be
                          parallel to the input data.

<a id="p015-b012"></a>

<!-- p015-b012 -->
• When constructing a layer using a stat_*() function, the ... argument
                          can be used to pass on parameters to the geom part of the layer. An example
                          of this is stat_density(geom = "area", outline.type = "both"). The
                          geom’s documentation lists which parameters it can accept.

<a id="p015-b013"></a>

<!-- p015-b013 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                          argument can be used to pass on parameters to the stat part of the layer.
                          An example of this is geom_area(stat = "density", adjust = 0.5). The
                          stat’s documentation lists which parameters it can accept.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16                                                                  geom_boxplot_sample

<a id="p016-b002"></a>

<!-- p016-b002 -->
• The key_glyph argument of layer() may also be passed on through ....
                   This can be one of the functions described as key glyphs, to change the
                   display of the layer in the legend.

<a id="p016-b003"></a>

<!-- p016-b003 -->
outliers     Whether to display (TRUE) or discard (FALSE) outliers from the plot. Hiding or

<a id="p016-b004"></a>

<!-- p016-b004 -->
discarding outliers can be useful when, for example, raw data points need to be

<a id="p016-b005"></a>

<!-- p016-b005 -->
displayed on top of the boxplot. By discarding outliers, the axis limits will adapt

<a id="p016-b006"></a>

<!-- p016-b006 -->
to the box and whiskers only, not the full data range. If outliers need to be hidden

<a id="p016-b007"></a>

<!-- p016-b007 -->
and the axes needs to show the full data range, please use outlier.shape = NA

<a id="p016-b008"></a>

<!-- p016-b008 -->
instead.

<a id="p016-b009"></a>

<!-- p016-b009 -->
outlier.colour, outlier.color, outlier.fill, outlier.shape,

<a id="p016-b010"></a>

<!-- p016-b010 -->
outlier.size, outlier.stroke, outlier.alpha

<a id="p016-b011"></a>

<!-- p016-b011 -->
Default aesthetics for outliers. Set to NULL to inherit from the data’s aesthetics.

<a id="p016-b012"></a>

<!-- p016-b012 -->
whisker.colour, whisker.color, whisker.linetype, whisker.linewidth

<a id="p016-b013"></a>

<!-- p016-b013 -->
Default aesthetics for the whiskers. Set to NULL to inherit from the data’s aes-

<a id="p016-b014"></a>

<!-- p016-b014 -->
thetics.

<a id="p016-b015"></a>

<!-- p016-b015 -->
staple.colour, staple.color, staple.linetype, staple.linewidth

<a id="p016-b016"></a>

<!-- p016-b016 -->
Default aesthetics for the staples. Set to NULL to inherit from the data’s aesthet-

<a id="p016-b017"></a>

<!-- p016-b017 -->
ics. Note that staples don’t appear unless the staplewidth argument is set to a

<a id="p016-b018"></a>

<!-- p016-b018 -->
non-zero size.

<a id="p016-b019"></a>

<!-- p016-b019 -->
median.colour, median.color, median.linetype, median.linewidth

<a id="p016-b020"></a>

<!-- p016-b020 -->
Default aesthetics for the median line. Set to NULL to inherit from the data’s

<a id="p016-b021"></a>

<!-- p016-b021 -->
aesthetics.

<a id="p016-b022"></a>

<!-- p016-b022 -->
box.colour, box.color, box.linetype, box.linewidth

<a id="p016-b023"></a>

<!-- p016-b023 -->
Default aesthetics for the boxes. Set to NULL to inherit from the data’s aesthetics.

<a id="p016-b024"></a>

<!-- p016-b024 -->
notch        If FALSE (default) make a standard box plot. If TRUE, make a notched box plot.
                 Notches are used to compare groups; if the notches of two boxes do not overlap,
                 this suggests that the medians are significantly different.

<a id="p016-b025"></a>

<!-- p016-b025 -->
notchwidth   For a notched box plot, width of the notch relative to the body (defaults to
                 notchwidth = 0.5).

<a id="p016-b026"></a>

<!-- p016-b026 -->
staplewidth  The relative width of staples to the width of the box. Staples mark the ends of
                 the whiskers with a line.

<a id="p016-b027"></a>

<!-- p016-b027 -->
varwidth     If FALSE (default) make a standard box plot. If TRUE, boxes are drawn with

<a id="p016-b028"></a>

<!-- p016-b028 -->
widths proportional to the square-roots of the number of observations in the
                 groups (possibly weighted, using the weight aesthetic).

<a id="p016-b029"></a>

<!-- p016-b029 -->
na.rm        If FALSE, the default, missing values are removed with a warning. If TRUE,
                 missing values are silently removed.

<a id="p016-b030"></a>

<!-- p016-b030 -->
orientation  The orientation of the layer. The default (NA) automatically determines the ori-

<a id="p016-b031"></a>

<!-- p016-b031 -->
entation from the aesthetic mapping. In the rare event that this fails it can be
                 given explicitly by setting orientation to either "x" or "y". See the Orienta-
                 tion section for more detail.

<a id="p016-b032"></a>

<!-- p016-b032 -->
show.legend  logical. Should this layer be included in the legends? NA, the default, includes if
                 any aesthetics are mapped. FALSE never includes, and TRUE always includes. It

<a id="p016-b033"></a>

<!-- p016-b033 -->
can also be a named logical vector to finely select the aesthetics to display. To
                 include legend keys for all levels, even when no data exists, use TRUE. If NA, all

<a id="p016-b034"></a>

<!-- p016-b034 -->
levels are shown in legend, but unobserved levels are omitted.

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
geom_contour_sample                                                                        17

<a id="p017-b002"></a>

<!-- p017-b002 -->
inherit.aes           If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
geom, stat            shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p017-b003"></a>

<!-- p017-b003 -->
coef                  Use to override the default connection between geom_boxplot() and stat_boxplot().
quantile.type         For more information about overriding these connections, see how the stat and
                      geom arguments work.

<a id="p017-b004"></a>

<!-- p017-b004 -->
Length of the whiskers as multiple of IQR. Defaults to 1.5.

<a id="p017-b005"></a>

<!-- p017-b005 -->
An integer between 1 and 9 setting the quantile algorithm per stats::quantile(type).
                      Defaults to 7

<a id="p017-b006"></a>

<!-- p017-b006 -->
Value
     A ggplot2 layer

<a id="p017-b007"></a>

<!-- p017-b007 -->
Examples

<a id="p017-b008"></a>

<!-- p017-b008 -->
library(ggplot2)
      # ggplot
      p <- ggplot(mpg, aes(class, hwy))
      p + geom_boxplot(alpha=0.5)

<a id="p017-b009"></a>

<!-- p017-b009 -->
# using alpha to manage overplotting
      q <- ggplot(uncertain_mpg, aes(class, hwy))
      q + geom_boxplot_sample(alpha=0.1)

<a id="p017-b010"></a>

<!-- p017-b010 -->
# ggplot
      p + geom_boxplot(varwidth = TRUE)
      # ggdibbler
      q + geom_boxplot_sample(alpha=0.1, varwidth = TRUE)

<a id="p017-b011"></a>

<!-- p017-b011 -->
# ggplot
      p + geom_boxplot(aes(colour = drv), position = position_dodge(preserve = "single"))
      # ggdibbler
      q + geom_boxplot_sample(aes(colour = drv), alpha=0.05, position = "dodge_identity")

<a id="p017-b012"></a>

<!-- p017-b012 -->
geom_contour_sample Uncertain 2D contours of a 3D surface

<a id="p017-b013"></a>

<!-- p017-b013 -->
Description
     Identical to geom_contour and geom_contour_filled, except that it will accept a distribution in place
     of any of the usual aesthetics.

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18                                       geom_contour_sample

<a id="p018-b002"></a>

<!-- p018-b002 -->
Usage

<a id="p018-b003"></a>

<!-- p018-b003 -->
geom_contour_sample(
        mapping = NULL,
        data = NULL,
        stat = "contour_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        bins = NULL,
        binwidth = NULL,
        breaks = NULL,
        arrow = NULL,
        arrow.fill = NULL,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p018-b004"></a>

<!-- p018-b004 -->
)

<a id="p018-b005"></a>

<!-- p018-b005 -->
geom_contour_filled_sample(
        mapping = NULL,
        data = NULL,
        stat = "contour_filled_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        bins = NULL,
        binwidth = NULL,
        breaks = NULL,
        rule = "evenodd",
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p018-b006"></a>

<!-- p018-b006 -->
)

<a id="p018-b007"></a>

<!-- p018-b007 -->
stat_contour_sample(
        mapping = NULL,
        data = NULL,
        geom = "contour",
        position = "identity",
        ...,

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
geom_contour_sample          19

<a id="p019-b002"></a>

<!-- p019-b002 -->
times = 10,
   seed = NULL,
   bins = NULL,
   binwidth = NULL,
   breaks = NULL,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p019-b003"></a>

<!-- p019-b003 -->
stat_contour_filled_sample(
   mapping = NULL,
   data = NULL,
   geom = "contour_filled",
   position = "identity",
   ...,
   times = 10,
   seed = NULL,
   bins = NULL,
   binwidth = NULL,
   breaks = NULL,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE

<a id="p019-b004"></a>

<!-- p019-b004 -->
)

<a id="p019-b005"></a>

<!-- p019-b005 -->
Arguments            Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping         TRUE (the default), it is combined with the default mapping at the top level of
     data            the plot. You must supply mapping if there is no plot mapping.

<a id="p019-b006"></a>

<!-- p019-b006 -->
stat            The data to be displayed in this layer. There are three options:
                     If NULL, the default, the data is inherited from the plot data as specified in the
                     call to ggplot().
                     A data.frame, or other object, will override the plot data. All objects will be
                     fortified to produce a data frame. See fortify() for which variables will be
                     created.
                     A function will be called with a single argument, the plot data. The return
                     value must be a data.frame, and will be used as the layer data. A function
                     can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p019-b007"></a>

<!-- p019-b007 -->
The statistical transformation to use on the data for this layer. When using a
                     geom_*() function to construct a layer, the stat argument can be used to over-
                     ride the default coupling between geoms and stats. The stat argument accepts
                     the following:

<a id="p019-b008"></a>

<!-- p019-b008 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p019-b009"></a>

<!-- p019-b009 -->
• A string naming the stat. To give the stat as a string, strip the function name
                          of the stat_ prefix. For example, to use stat_count(), give the stat as
                          "count".

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20                                                                                 geom_contour_sample
     position
                  • For more information and other ways to specify the stat, see the layer stat
     ...            documentation.

<a id="p020-b002"></a>

<!-- p020-b002 -->
times     A position adjustment to use on the data for this layer. This can be used in
     seed      various ways, including to prevent overplotting and improving the display. The
     bins      position argument accepts the following:
     binwidth
     breaks       • The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p020-b003"></a>

<!-- p020-b003 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p020-b004"></a>

<!-- p020-b004 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p020-b005"></a>

<!-- p020-b005 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the
               position argument, or aesthetics that are required can not be passed through
               .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p020-b006"></a>

<!-- p020-b006 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                    apply to the layer as a whole. For example, colour = "red" or linewidth
                    = 3. The geom’s documentation has an Aesthetics section that lists the
                    available options. The ’required’ aesthetics cannot be passed on to the
                    params. Please note that while passing unmapped aesthetics as vectors is
                    technically possible, the order and required length is not guaranteed to be
                    parallel to the input data.

<a id="p020-b007"></a>

<!-- p020-b007 -->
• When constructing a layer using a stat_*() function, the ... argument
                    can be used to pass on parameters to the geom part of the layer. An example
                    of this is stat_density(geom = "area", outline.type = "both"). The
                    geom’s documentation lists which parameters it can accept.

<a id="p020-b008"></a>

<!-- p020-b008 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                    argument can be used to pass on parameters to the stat part of the layer.
                    An example of this is geom_area(stat = "density", adjust = 0.5). The
                    stat’s documentation lists which parameters it can accept.

<a id="p020-b009"></a>

<!-- p020-b009 -->
• The key_glyph argument of layer() may also be passed on through ....
                    This can be one of the functions described as key glyphs, to change the
                    display of the layer in the legend.

<a id="p020-b010"></a>

<!-- p020-b010 -->
A parameter used to control the number of values sampled from each distribu-
               tion.

<a id="p020-b011"></a>

<!-- p020-b011 -->
Set the seed for the layers random draw, allows you to plot the same draw across
               multiple layers.

<a id="p020-b012"></a>

<!-- p020-b012 -->
Number of contour bins. Overridden by breaks.

<a id="p020-b013"></a>

<!-- p020-b013 -->
The width of the contour bins. Overridden by bins.

<a id="p020-b014"></a>

<!-- p020-b014 -->
One of:

<a id="p020-b015"></a>

<!-- p020-b015 -->
• Numeric vector to set the contour breaks

<a id="p020-b016"></a>

<!-- p020-b016 -->
• A function that takes the range of the data and binwidth as input and re-
                    turns breaks as output. A function can be created from a formula (e.g. ~
                    fullseq(.x, .y)).

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
geom_contour_sample                             21

<a id="p021-b002"></a>

<!-- p021-b002 -->
arrow                 Overrides binwidth and bins. By default, this is a vector of length ten with
arrow.fill            pretty() breaks.
lineend
linejoin              Arrow specification, as created by grid::arrow().
linemitre
na.rm                 fill colour to use for the arrow head (if closed). NULL means use colour aes-
show.legend           thetic.

<a id="p021-b003"></a>

<!-- p021-b003 -->
inherit.aes           Line end style (round, butt, square).

<a id="p021-b004"></a>

<!-- p021-b004 -->
rule                  Line join style (round, mitre, bevel).

<a id="p021-b005"></a>

<!-- p021-b005 -->
geom                  Line mitre limit (number greater than 1).

<a id="p021-b006"></a>

<!-- p021-b006 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p021-b007"></a>

<!-- p021-b007 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p021-b008"></a>

<!-- p021-b008 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p021-b009"></a>

<!-- p021-b009 -->
Either "evenodd" or "winding". If polygons with holes are being drawn (us-
                      ing the subgroup aesthetic) this argument defines how the hole coordinates are
                      interpreted. See the examples in grid::pathGrob() for an explanation.

<a id="p021-b010"></a>

<!-- p021-b010 -->
The geometric object to use to display the data for this layer. When using a
                      stat_*() function to construct a layer, the geom argument can be used to over-
                      ride the default coupling between stats and geoms. The geom argument accepts
                      the following:

<a id="p021-b011"></a>

<!-- p021-b011 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p021-b012"></a>

<!-- p021-b012 -->
• A string naming the geom. To give the geom as a string, strip the function
                           name of the geom_ prefix. For example, to use geom_point(), give the
                           geom as "point".

<a id="p021-b013"></a>

<!-- p021-b013 -->
• For more information and other ways to specify the geom, see the layer
                           geom documentation.

<a id="p021-b014"></a>

<!-- p021-b014 -->
Value
     A ggplot2 layer

<a id="p021-b015"></a>

<!-- p021-b015 -->
Examples

<a id="p021-b016"></a>

<!-- p021-b016 -->
library(ggplot2)
      library(dplyr)
      faithfuld
      # ggplot2
      v <- ggplot(faithfuld |>

<a id="p021-b017"></a>

<!-- p021-b017 -->
filter(waiting>80) |>
         filter(eruptions >3),
         aes(waiting, eruptions, z = density))

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22                                                             geom_count_sample

<a id="p022-b002"></a>

<!-- p022-b002 -->
v + geom_contour()
      # ggdibbler
      u <- ggplot(uncertain_faithfuld |>

<a id="p022-b003"></a>

<!-- p022-b003 -->
filter(waiting>80) |>
         filter(eruptions >3),
         aes(waiting, eruptions, z = density))
      u + geom_contour_sample()

<a id="p022-b004"></a>

<!-- p022-b004 -->
# use geom_contour_filled() for filled contours
      # ggplot2
      v + geom_contour_filled() # no error (point prediction)
      # ggdibbler
      u + geom_contour_filled_sample()

<a id="p022-b005"></a>

<!-- p022-b005 -->
geom_count_sample  Uncertain Count overlapping points

<a id="p022-b006"></a>

<!-- p022-b006 -->
Description

<a id="p022-b007"></a>

<!-- p022-b007 -->
Identical to geom_count, except that it will accept a distribution in place of any of the usual aesthet-
     ics.

<a id="p022-b008"></a>

<!-- p022-b008 -->
Usage

<a id="p022-b009"></a>

<!-- p022-b009 -->
geom_count_sample(
        mapping = NULL,
        data = NULL,
        stat = "sum_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p022-b010"></a>

<!-- p022-b010 -->
)

<a id="p022-b011"></a>

<!-- p022-b011 -->
stat_sum_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        na.rm = FALSE,
        show.legend = NA,

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
geom_count_sample      23

<a id="p023-b002"></a>

<!-- p023-b002 -->
inherit.aes = TRUE
)

<a id="p023-b003"></a>

<!-- p023-b003 -->
Arguments          Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping       TRUE (the default), it is combined with the default mapping at the top level of
     data          the plot. You must supply mapping if there is no plot mapping.

<a id="p023-b004"></a>

<!-- p023-b004 -->
position      The data to be displayed in this layer. There are three options:
                   If NULL, the default, the data is inherited from the plot data as specified in the
     ...           call to ggplot().
                   A data.frame, or other object, will override the plot data. All objects will be
                   fortified to produce a data frame. See fortify() for which variables will be
                   created.
                   A function will be called with a single argument, the plot data. The return
                   value must be a data.frame, and will be used as the layer data. A function
                   can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p023-b005"></a>

<!-- p023-b005 -->
A position adjustment to use on the data for this layer. This can be used in
                   various ways, including to prevent overplotting and improving the display. The
                   position argument accepts the following:

<a id="p023-b006"></a>

<!-- p023-b006 -->
• The result of calling a position function, such as position_jitter(). This
                        method allows for passing extra arguments to the position.

<a id="p023-b007"></a>

<!-- p023-b007 -->
• A string naming the position adjustment. To give the position as a string,
                        strip the function name of the position_ prefix. For example, to use
                        position_jitter(), give the position as "jitter".

<a id="p023-b008"></a>

<!-- p023-b008 -->
• For more information and other ways to specify the position, see the layer
                        position documentation.

<a id="p023-b009"></a>

<!-- p023-b009 -->
Other arguments passed on to layer()’s params argument. These arguments
                   broadly fall into one of 4 categories below. Notably, further arguments to the
                   position argument, or aesthetics that are required can not be passed through
                   .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p023-b010"></a>

<!-- p023-b010 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                        apply to the layer as a whole. For example, colour = "red" or linewidth
                        = 3. The geom’s documentation has an Aesthetics section that lists the
                        available options. The ’required’ aesthetics cannot be passed on to the
                        params. Please note that while passing unmapped aesthetics as vectors is
                        technically possible, the order and required length is not guaranteed to be
                        parallel to the input data.

<a id="p023-b011"></a>

<!-- p023-b011 -->
• When constructing a layer using a stat_*() function, the ... argument
                        can be used to pass on parameters to the geom part of the layer. An example
                        of this is stat_density(geom = "area", outline.type = "both"). The
                        geom’s documentation lists which parameters it can accept.

<a id="p023-b012"></a>

<!-- p023-b012 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                        argument can be used to pass on parameters to the stat part of the layer.
                        An example of this is geom_area(stat = "density", adjust = 0.5). The
                        stat’s documentation lists which parameters it can accept.

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24                                                     geom_count_sample

<a id="p024-b002"></a>

<!-- p024-b002 -->
times                • The key_glyph argument of layer() may also be passed on through ....
    seed                   This can be one of the functions described as key glyphs, to change the
    na.rm                  display of the layer in the legend.
    show.legend
                      A parameter used to control the number of values sampled from each distribu-
    inherit.aes       tion.
    geom, stat
                      Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p024-b003"></a>

<!-- p024-b003 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p024-b004"></a>

<!-- p024-b004 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p024-b005"></a>

<!-- p024-b005 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p024-b006"></a>

<!-- p024-b006 -->
Use to override the default connection between geom_count() and stat_sum().
                      For more information about overriding these connections, see how the stat and
                      geom arguments work.

<a id="p024-b007"></a>

<!-- p024-b007 -->
Value
     A ggplot2 layer

<a id="p024-b008"></a>

<!-- p024-b008 -->
Examples

<a id="p024-b009"></a>

<!-- p024-b009 -->
library(ggplot2)

<a id="p024-b010"></a>

<!-- p024-b010 -->
# Discrete values have overplotting
      # ggplot
      ggplot(mpg, aes(cty, hwy)) +

<a id="p024-b011"></a>

<!-- p024-b011 -->
geom_point()
      # ggdibbler
      ggplot(uncertain_mpg, aes(cty, hwy)) +

<a id="p024-b012"></a>

<!-- p024-b012 -->
geom_point_sample()

<a id="p024-b013"></a>

<!-- p024-b013 -->
# Can use geom_count to fix it
      # ggplot
      ggplot(mpg, aes(cty, hwy)) +

<a id="p024-b014"></a>

<!-- p024-b014 -->
geom_count()
      # ggdibbler (alpha for resample overlap)
      ggplot(uncertain_mpg, aes(cty, hwy)) +

<a id="p024-b015"></a>

<!-- p024-b015 -->
geom_count_sample(alpha=0.15)

<a id="p024-b016"></a>

<!-- p024-b016 -->
# Best used in conjunction with scale_size_area
      # ggplot
      ggplot(mpg, aes(cty, hwy)) +

<a id="p024-b017"></a>

<!-- p024-b017 -->
geom_count() +

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
geom_crossbar_sample                    25

<a id="p025-b002"></a>

<!-- p025-b002 -->
scale_size_area()
# ggdibbler
ggplot(uncertain_mpg, aes(cty, hwy)) +

<a id="p025-b003"></a>

<!-- p025-b003 -->
geom_count_sample(alpha=0.15) +
   scale_size_area()

<a id="p025-b004"></a>

<!-- p025-b004 -->
geom_crossbar_sample Vertical intervals: lines, crossbars & errorbars with uncertainty

<a id="p025-b005"></a>

<!-- p025-b005 -->
Description

<a id="p025-b006"></a>

<!-- p025-b006 -->
Identical to geom_linerange, geom_errorbar, geom_crossbar, and geom_pointrange except that they
     will accept a distribution in place of any of the usual aesthetics.

<a id="p025-b007"></a>

<!-- p025-b007 -->
Usage

<a id="p025-b008"></a>

<!-- p025-b008 -->
geom_crossbar_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        middle.colour = NULL,
        middle.color = NULL,
        middle.linetype = NULL,
        middle.linewidth = NULL,
        box.colour = NULL,
        box.color = NULL,
        box.linetype = NULL,
        box.linewidth = NULL,
        fatten = deprecated(),
        na.rm = FALSE,
        orientation = NA,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p025-b009"></a>

<!-- p025-b009 -->
)

<a id="p025-b010"></a>

<!-- p025-b010 -->
geom_errorbar_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        orientation = NA,

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26                                 geom_crossbar_sample

<a id="p026-b002"></a>

<!-- p026-b002 -->
seed = NULL,
        lineend = "butt",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE
     )

<a id="p026-b003"></a>

<!-- p026-b003 -->
geom_linerange_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        orientation = NA,
        seed = NULL,
        lineend = "butt",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p026-b004"></a>

<!-- p026-b004 -->
)

<a id="p026-b005"></a>

<!-- p026-b005 -->
geom_pointrange_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        orientation = NA,
        seed = NULL,
        lineend = "butt",
        fatten = 4,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p026-b006"></a>

<!-- p026-b006 -->
)

<a id="p026-b007"></a>

<!-- p026-b007 -->
Arguments     Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping  TRUE (the default), it is combined with the default mapping at the top level of
              the plot. You must supply mapping if there is no plot mapping.
     data
              The data to be displayed in this layer. There are three options:
              If NULL, the default, the data is inherited from the plot data as specified in the
              call to ggplot().
              A data.frame, or other object, will override the plot data. All objects will be
              fortified to produce a data frame. See fortify() for which variables will be

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
geom_crossbar_sample  27

<a id="p027-b002"></a>

<!-- p027-b002 -->
times                 created.
seed                  A function will be called with a single argument, the plot data. The return
stat                  value must be a data.frame, and will be used as the layer data. A function
                      can be created from a formula (e.g. ~ head(.x, 10)).
position
                      A parameter used to control the number of values sampled from each distribu-
...                   tion.

<a id="p027-b003"></a>

<!-- p027-b003 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p027-b004"></a>

<!-- p027-b004 -->
The statistical transformation to use on the data for this layer. When using a
                      geom_*() function to construct a layer, the stat argument can be used to over-
                      ride the default coupling between geoms and stats. The stat argument accepts
                      the following:

<a id="p027-b005"></a>

<!-- p027-b005 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p027-b006"></a>

<!-- p027-b006 -->
• A string naming the stat. To give the stat as a string, strip the function name
                           of the stat_ prefix. For example, to use stat_count(), give the stat as
                           "count".

<a id="p027-b007"></a>

<!-- p027-b007 -->
• For more information and other ways to specify the stat, see the layer stat
                           documentation.

<a id="p027-b008"></a>

<!-- p027-b008 -->
A position adjustment to use on the data for this layer. This can be used in
                      various ways, including to prevent overplotting and improving the display. The
                      position argument accepts the following:

<a id="p027-b009"></a>

<!-- p027-b009 -->
• The result of calling a position function, such as position_jitter(). This
                           method allows for passing extra arguments to the position.

<a id="p027-b010"></a>

<!-- p027-b010 -->
• A string naming the position adjustment. To give the position as a string,
                           strip the function name of the position_ prefix. For example, to use
                           position_jitter(), give the position as "jitter".

<a id="p027-b011"></a>

<!-- p027-b011 -->
• For more information and other ways to specify the position, see the layer
                           position documentation.

<a id="p027-b012"></a>

<!-- p027-b012 -->
Other arguments passed on to layer()’s params argument. These arguments
                      broadly fall into one of 4 categories below. Notably, further arguments to the
                      position argument, or aesthetics that are required can not be passed through
                      .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p027-b013"></a>

<!-- p027-b013 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                           apply to the layer as a whole. For example, colour = "red" or linewidth
                           = 3. The geom’s documentation has an Aesthetics section that lists the
                           available options. The ’required’ aesthetics cannot be passed on to the
                           params. Please note that while passing unmapped aesthetics as vectors is
                           technically possible, the order and required length is not guaranteed to be
                           parallel to the input data.

<a id="p027-b014"></a>

<!-- p027-b014 -->
• When constructing a layer using a stat_*() function, the ... argument
                           can be used to pass on parameters to the geom part of the layer. An example
                           of this is stat_density(geom = "area", outline.type = "both"). The
                           geom’s documentation lists which parameters it can accept.

<a id="p027-b015"></a>

<!-- p027-b015 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                           argument can be used to pass on parameters to the stat part of the layer.

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28                                                           geom_crossbar_sample

<a id="p028-b002"></a>

<!-- p028-b002 -->
An example of this is geom_area(stat = "density", adjust = 0.5). The
                      stat’s documentation lists which parameters it can accept.

<a id="p028-b003"></a>

<!-- p028-b003 -->
• The key_glyph argument of layer() may also be passed on through ....
                                 This can be one of the functions described as key glyphs, to change the
                                 display of the layer in the legend.

<a id="p028-b004"></a>

<!-- p028-b004 -->
middle.colour, middle.color, middle.linetype, middle.linewidth
                           Default aesthetics for the middle line. Set to NULL to inherit from the data’s
                           aesthetics.

<a id="p028-b005"></a>

<!-- p028-b005 -->
box.colour, box.color, box.linetype, box.linewidth
                           Default aesthetics for the boxes. Set to NULL to inherit from the data’s aesthetics.

<a id="p028-b006"></a>

<!-- p028-b006 -->
fatten            [Deprecated] A multiplicative factor used to increase the size of the middle bar
                      in geom_crossbar() and the middle point in geom_pointrange().

<a id="p028-b007"></a>

<!-- p028-b007 -->
na.rm             If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p028-b008"></a>

<!-- p028-b008 -->
orientation       The orientation of the layer. The default (NA) automatically determines the ori-

<a id="p028-b009"></a>

<!-- p028-b009 -->
entation from the aesthetic mapping. In the rare event that this fails it can be
                      given explicitly by setting orientation to either "x" or "y". See the Orienta-
                      tion section for more detail.

<a id="p028-b010"></a>

<!-- p028-b010 -->
show.legend       logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It

<a id="p028-b011"></a>

<!-- p028-b011 -->
can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all

<a id="p028-b012"></a>

<!-- p028-b012 -->
levels are shown in legend, but unobserved levels are omitted.

<a id="p028-b013"></a>

<!-- p028-b013 -->
inherit.aes       If FALSE, overrides the default aesthetics, rather than combining with them.

<a id="p028-b014"></a>

<!-- p028-b014 -->
This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p028-b015"></a>

<!-- p028-b015 -->
lineend           Line end style (round, butt, square).

<a id="p028-b016"></a>

<!-- p028-b016 -->
Value
     A ggplot2 layer

<a id="p028-b017"></a>

<!-- p028-b017 -->
Examples

<a id="p028-b018"></a>

<!-- p028-b018 -->
library(ggplot2)
      library(dplyr)
      library(distributional)
      # Create a simple example dataset

<a id="p028-b019"></a>

<!-- p028-b019 -->
df <- data.frame(
         trt = factor(c(1, 1, 2, 2)),
         resp = c(1, 5, 3, 4),
         group = factor(c(1, 2, 1, 2)),
         upper = c(1.1, 5.3, 3.3, 4.2),
         lower = c(0.8, 4.6, 2.4, 3.6)

<a id="p028-b020"></a>

<!-- p028-b020 -->
)

<a id="p028-b021"></a>

<!-- p028-b021 -->
uncertain_df <- df |>

<a id="page-029"></a>

## PDF page 29

<a id="p029-b001"></a>

<!-- p029-b001 -->
geom_curve_sample                                                        29

<a id="p029-b002"></a>

<!-- p029-b002 -->
group_by(trt, group) |>
   mutate(resp = dist_normal(resp, runif(1,0,0.2)),

<a id="p029-b003"></a>

<!-- p029-b003 -->
upper = dist_normal(upper, runif(1,0,0.2)),
             lower = dist_normal(lower, runif(1,0,0.2))
   )

<a id="p029-b004"></a>

<!-- p029-b004 -->
p <- ggplot(df, aes(trt, resp, colour = group))
q <- ggplot(uncertain_df, aes(trt, resp, colour = group))

<a id="p029-b005"></a>

<!-- p029-b005 -->
# ggplot
p + geom_linerange(aes(ymin = lower, ymax = upper), linewidth=4)
#ggdibbler
q + geom_linerange_sample(aes(ymin = lower, ymax = upper), linewidth=4)

<a id="p029-b006"></a>

<!-- p029-b006 -->
# ggplot
p + geom_pointrange(aes(ymin = lower, ymax = upper))
# ggdibbler
q + geom_pointrange_sample(aes(ymin = lower, ymax = upper))

<a id="p029-b007"></a>

<!-- p029-b007 -->
# ggplot
p + geom_crossbar(aes(ymin = lower, ymax = upper), width = 0.2)
# ggdibbler
q + geom_crossbar_sample(aes(ymin = lower, ymax = upper), width = 0.2)

<a id="p029-b008"></a>

<!-- p029-b008 -->
# ggplot
p + geom_errorbar(aes(ymin = lower, ymax = upper), width = 0.2)
# ggdibbler
q + geom_errorbar_sample(aes(ymin = lower, ymax = upper), width = 0.2)

<a id="p029-b009"></a>

<!-- p029-b009 -->
geom_curve_sample  Line segments and curves with uncertainty

<a id="p029-b010"></a>

<!-- p029-b010 -->
Description

<a id="p029-b011"></a>

<!-- p029-b011 -->
Identical to geom_segment, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p029-b012"></a>

<!-- p029-b012 -->
Usage

<a id="p029-b013"></a>

<!-- p029-b013 -->
geom_curve_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        curvature = 0.5,
        angle = 90,

<a id="page-030"></a>

## PDF page 30

<a id="p030-b001"></a>

<!-- p030-b001 -->
30                                geom_curve_sample

<a id="p030-b002"></a>

<!-- p030-b002 -->
ncp = 5,
       arrow = NULL,
       arrow.fill = NULL,
       lineend = "butt",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p030-b003"></a>

<!-- p030-b003 -->
geom_segment_sample(
       mapping = NULL,
       data = NULL,
       stat = "identity_sample",
       position = "identity",
       ...,
       times = 10,
       seed = NULL,
       arrow = NULL,
       arrow.fill = NULL,
       lineend = "butt",
       linejoin = "round",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p030-b004"></a>

<!-- p030-b004 -->
)

<a id="p030-b005"></a>

<!-- p030-b005 -->
Arguments     Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping  TRUE (the default), it is combined with the default mapping at the top level of
     data     the plot. You must supply mapping if there is no plot mapping.

<a id="p030-b006"></a>

<!-- p030-b006 -->
stat     The data to be displayed in this layer. There are three options:
              If NULL, the default, the data is inherited from the plot data as specified in the
              call to ggplot().
              A data.frame, or other object, will override the plot data. All objects will be
              fortified to produce a data frame. See fortify() for which variables will be
              created.
              A function will be called with a single argument, the plot data. The return
              value must be a data.frame, and will be used as the layer data. A function
              can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p030-b007"></a>

<!-- p030-b007 -->
The statistical transformation to use on the data for this layer. When using a
              geom_*() function to construct a layer, the stat argument can be used to over-
              ride the default coupling between geoms and stats. The stat argument accepts
              the following:

<a id="p030-b008"></a>

<!-- p030-b008 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p030-b009"></a>

<!-- p030-b009 -->
• A string naming the stat. To give the stat as a string, strip the function name
                   of the stat_ prefix. For example, to use stat_count(), give the stat as
                   "count".

<a id="page-031"></a>

## PDF page 31

<a id="p031-b001"></a>

<!-- p031-b001 -->
geom_curve_sample  31

<a id="p031-b002"></a>

<!-- p031-b002 -->
position              • For more information and other ways to specify the stat, see the layer stat
                        documentation.
...
                   A position adjustment to use on the data for this layer. This can be used in
times              various ways, including to prevent overplotting and improving the display. The
seed               position argument accepts the following:
curvature
angle                 • The result of calling a position function, such as position_jitter(). This
ncp                     method allows for passing extra arguments to the position.

<a id="p031-b003"></a>

<!-- p031-b003 -->
• A string naming the position adjustment. To give the position as a string,
                        strip the function name of the position_ prefix. For example, to use
                        position_jitter(), give the position as "jitter".

<a id="p031-b004"></a>

<!-- p031-b004 -->
• For more information and other ways to specify the position, see the layer
                        position documentation.

<a id="p031-b005"></a>

<!-- p031-b005 -->
Other arguments passed on to layer()’s params argument. These arguments
                   broadly fall into one of 4 categories below. Notably, further arguments to the
                   position argument, or aesthetics that are required can not be passed through
                   .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p031-b006"></a>

<!-- p031-b006 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                        apply to the layer as a whole. For example, colour = "red" or linewidth
                        = 3. The geom’s documentation has an Aesthetics section that lists the
                        available options. The ’required’ aesthetics cannot be passed on to the
                        params. Please note that while passing unmapped aesthetics as vectors is
                        technically possible, the order and required length is not guaranteed to be
                        parallel to the input data.

<a id="p031-b007"></a>

<!-- p031-b007 -->
• When constructing a layer using a stat_*() function, the ... argument
                        can be used to pass on parameters to the geom part of the layer. An example
                        of this is stat_density(geom = "area", outline.type = "both"). The
                        geom’s documentation lists which parameters it can accept.

<a id="p031-b008"></a>

<!-- p031-b008 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                        argument can be used to pass on parameters to the stat part of the layer.
                        An example of this is geom_area(stat = "density", adjust = 0.5). The
                        stat’s documentation lists which parameters it can accept.

<a id="p031-b009"></a>

<!-- p031-b009 -->
• The key_glyph argument of layer() may also be passed on through ....
                        This can be one of the functions described as key glyphs, to change the
                        display of the layer in the legend.

<a id="p031-b010"></a>

<!-- p031-b010 -->
A parameter used to control the number of values sampled from each distribu-
                   tion.

<a id="p031-b011"></a>

<!-- p031-b011 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                   multiple layers.

<a id="p031-b012"></a>

<!-- p031-b012 -->
A numeric value giving the amount of curvature. Negative values produce left-
                   hand curves, positive values produce right-hand curves, and zero produces a
                   straight line.

<a id="p031-b013"></a>

<!-- p031-b013 -->
A numeric value between 0 and 180, giving an amount to skew the control points
                   of the curve. Values less than 90 skew the curve towards the start point and
                   values greater than 90 skew the curve towards the end point.

<a id="p031-b014"></a>

<!-- p031-b014 -->
The number of control points used to draw the curve. More control points creates
                   a smoother curve.

<a id="page-032"></a>

## PDF page 32

<a id="p032-b001"></a>

<!-- p032-b001 -->
32                                                   geom_curve_sample

<a id="p032-b002"></a>

<!-- p032-b002 -->
arrow             specification for arrow heads, as created by grid::arrow().
    arrow.fill        fill colour to use for the arrow head (if closed). NULL means use colour aes-
    lineend           thetic.
    na.rm
    show.legend       Line end style (round, butt, square).
                      If FALSE, the default, missing values are removed with a warning. If TRUE,
    inherit.aes       missing values are silently removed.
                      logical. Should this layer be included in the legends? NA, the default, includes if
    linejoin          any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.
                      If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p032-b003"></a>

<!-- p032-b003 -->
Line join style (round, mitre, bevel).

<a id="p032-b004"></a>

<!-- p032-b004 -->
Value
     A ggplot2 layer

<a id="p032-b005"></a>

<!-- p032-b005 -->
Examples

<a id="p032-b006"></a>

<!-- p032-b006 -->
library(ggplot2)
      library(distributional)
      # ggplot
      b <- ggplot(mtcars, aes(wt, mpg)) +

<a id="p032-b007"></a>

<!-- p032-b007 -->
geom_point()
      # ggdibbler
      a <- ggplot(uncertain_mtcars, aes(wt, mpg)) +

<a id="p032-b008"></a>

<!-- p032-b008 -->
geom_point_sample(seed=77, alpha=0.5)

<a id="p032-b009"></a>

<!-- p032-b009 -->
df <- data.frame(x1 = 2.62, x2 = 3.57,
                             y1 = 21.0, y2 = 15.0)

<a id="p032-b010"></a>

<!-- p032-b010 -->
uncertain_df <- data.frame(x1 = dist_normal(2.62, 0.1),
                                            x2 = dist_normal(3.57,0.1),
                                            y1 = dist_normal(21.0, 0.1),
                                            y2 = dist_normal(15.0,0.1))

<a id="p032-b011"></a>

<!-- p032-b011 -->
# ggplot
    b+

<a id="p032-b012"></a>

<!-- p032-b012 -->
geom_curve(aes(x = x1, y = y1, xend = x2, yend = y2, colour = "curve"), data = df) +
       geom_segment(aes(x = x1, y = y1, xend = x2, yend = y2, colour = "segment"), data = df)

<a id="p032-b013"></a>

<!-- p032-b013 -->
# ggdibbler
    a+

<a id="p032-b014"></a>

<!-- p032-b014 -->
geom_curve_sample(aes(x = x1, y = y1, xend = x2, yend = y2, colour = "curve"),
                                  data = uncertain_df, seed=77, alpha=0.5) +

<a id="p032-b015"></a>

<!-- p032-b015 -->
geom_segment_sample(aes(x = x1, y = y1, xend = x2, yend = y2, colour = "segment"),
                                     data = uncertain_df, seed=77, alpha=0.5)

<a id="page-033"></a>

## PDF page 33

<a id="p033-b001"></a>

<!-- p033-b001 -->
geom_density_2d_sample  33

<a id="p033-b002"></a>

<!-- p033-b002 -->
geom_density_2d_sample
                                     Uncertain contours of a 2D density estimate

<a id="p033-b003"></a>

<!-- p033-b003 -->
Description

<a id="p033-b004"></a>

<!-- p033-b004 -->
Identical to geom_density_2d() and geom_density_2d_filled, except that it will accept a distribution
     in place of any of the usual aesthetics.

<a id="p033-b005"></a>

<!-- p033-b005 -->
Usage

<a id="p033-b006"></a>

<!-- p033-b006 -->
geom_density_2d_sample(
        mapping = NULL,
        data = NULL,
        stat = "density_2d_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        arrow = NULL,
        arrow.fill = NULL,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p033-b007"></a>

<!-- p033-b007 -->
)

<a id="p033-b008"></a>

<!-- p033-b008 -->
geom_density_2d_filled_sample(
        mapping = NULL,
        data = NULL,
        stat = "density_2d_filled_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        rule = "evenodd",
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p033-b009"></a>

<!-- p033-b009 -->
)

<a id="p033-b010"></a>

<!-- p033-b010 -->
stat_density_2d_sample(

<a id="page-034"></a>

## PDF page 34

<a id="p034-b001"></a>

<!-- p034-b001 -->
34                                  geom_density_2d_sample

<a id="p034-b002"></a>

<!-- p034-b002 -->
mapping = NULL,
       data = NULL,
       geom = "density_2d",
       position = "identity",
       ...,
       contour = TRUE,
       contour_var = "density",
       times = 10,
       seed = NULL,
       h = NULL,
       adjust = c(1, 1),
       n = 100,
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p034-b003"></a>

<!-- p034-b003 -->
stat_density_2d_filled_sample(
       mapping = NULL,
       data = NULL,
       geom = "density_2d_filled",
       position = "identity",
       ...,
       contour = TRUE,
       contour_var = "density",
       times = 10,
       seed = NULL,
       h = NULL,
       adjust = c(1, 1),
       n = 100,
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p034-b004"></a>

<!-- p034-b004 -->
)

<a id="p034-b005"></a>

<!-- p034-b005 -->
Arguments     Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping  TRUE (the default), it is combined with the default mapping at the top level of
              the plot. You must supply mapping if there is no plot mapping.
     data
              The data to be displayed in this layer. There are three options:

<a id="p034-b006"></a>

<!-- p034-b006 -->
If NULL, the default, the data is inherited from the plot data as specified in the
              call to ggplot().

<a id="p034-b007"></a>

<!-- p034-b007 -->
A data.frame, or other object, will override the plot data. All objects will be
              fortified to produce a data frame. See fortify() for which variables will be
              created.

<a id="p034-b008"></a>

<!-- p034-b008 -->
A function will be called with a single argument, the plot data. The return
              value must be a data.frame, and will be used as the layer data. A function

<a id="page-035"></a>

## PDF page 35

<a id="p035-b001"></a>

<!-- p035-b001 -->
geom_density_2d_sample  35

<a id="p035-b002"></a>

<!-- p035-b002 -->
position     can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p035-b003"></a>

<!-- p035-b003 -->
...          A position adjustment to use on the data for this layer. This can be used in
             various ways, including to prevent overplotting and improving the display. The
times        position argument accepts the following:
seed
arrow           • The result of calling a position function, such as position_jitter(). This
arrow.fill        method allows for passing extra arguments to the position.
lineend
linejoin        • A string naming the position adjustment. To give the position as a string,
linemitre         strip the function name of the position_ prefix. For example, to use
na.rm             position_jitter(), give the position as "jitter".
show.legend
                • For more information and other ways to specify the position, see the layer
inherit.aes       position documentation.
rule
             Arguments passed on to geom_contour
             binwidth The width of the contour bins. Overridden by bins.
             bins Number of contour bins. Overridden by breaks.
             breaks One of:

<a id="p035-b004"></a>

<!-- p035-b004 -->
• Numeric vector to set the contour breaks

<a id="p035-b005"></a>

<!-- p035-b005 -->
• A function that takes the range of the data and binwidth as input and
                       returns breaks as output. A function can be created from a formula (e.g.
                       ~ fullseq(.x, .y)).

<a id="p035-b006"></a>

<!-- p035-b006 -->
Overrides binwidth and bins. By default, this is a vector of length ten
                  with pretty() breaks.

<a id="p035-b007"></a>

<!-- p035-b007 -->
A parameter used to control the number of values sampled from each distribu-
             tion.

<a id="p035-b008"></a>

<!-- p035-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
             multiple layers.
             specification for arrow heads, as created by grid::arrow().
             fill colour to use for the arrow head (if closed). NULL means use colour aes-
             thetic.

<a id="p035-b009"></a>

<!-- p035-b009 -->
Line end style (round, butt, square).

<a id="p035-b010"></a>

<!-- p035-b010 -->
Line join style (round, mitre, bevel).

<a id="p035-b011"></a>

<!-- p035-b011 -->
Line mitre limit (number greater than 1).
             If FALSE, the default, missing values are removed with a warning. If TRUE,
             missing values are silently removed.
             logical. Should this layer be included in the legends? NA, the default, includes if
             any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
             can also be a named logical vector to finely select the aesthetics to display. To
             include legend keys for all levels, even when no data exists, use TRUE. If NA, all
             levels are shown in legend, but unobserved levels are omitted.
             If FALSE, overrides the default aesthetics, rather than combining with them.
             This is most useful for helper functions that define both data and aesthetics and
             shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().
             Either "evenodd" or "winding". If polygons with holes are being drawn (us-
             ing the subgroup aesthetic) this argument defines how the hole coordinates are
             interpreted. See the examples in grid::pathGrob() for an explanation.

<a id="page-036"></a>

## PDF page 36

<a id="p036-b001"></a>

<!-- p036-b001 -->
36                                                                        geom_density_sample

<a id="p036-b002"></a>

<!-- p036-b002 -->
geom, stat        Use to override the default connection between geom_density_2d() and stat_density_2d().
                      For more information at overriding these connections, see how the stat and geom
    contour           arguments work.
    contour_var       If TRUE, contour the results of the 2d density estimation.
    h                 Character string identifying the variable to contour by. Can be one of "density",
    adjust            "ndensity", or "count". See the section on computed variables for details.
                      Bandwidth (vector of length two). If NULL, estimated using MASS::bandwidth.nrd().
    n
                      A multiplicative bandwidth adjustment to be used if ’h’ is ’NULL’. This makes
                      it possible to adjust the bandwidth while still using the a bandwidth estimator.
                      For example, adjust = 1/2 means use half of the default bandwidth.

<a id="p036-b003"></a>

<!-- p036-b003 -->
Number of grid points in each direction.

<a id="p036-b004"></a>

<!-- p036-b004 -->
Value
     A ggplot2 layer

<a id="p036-b005"></a>

<!-- p036-b005 -->
Examples

<a id="p036-b006"></a>

<!-- p036-b006 -->
library(ggplot2)
      # ggplot
      m <- ggplot(faithful, aes(x = eruptions, y = waiting)) +

<a id="p036-b007"></a>

<!-- p036-b007 -->
geom_point() +
         xlim(0.5, 6) +
         ylim(40, 110)
      # contour lines
      m + geom_density_2d()

<a id="p036-b008"></a>

<!-- p036-b008 -->
# ggdibbler
      n <- ggplot(uncertain_faithful, aes(x = eruptions, y = waiting)) +

<a id="p036-b009"></a>

<!-- p036-b009 -->
geom_point_sample(size=2/10) +
         scale_x_continuous_distribution(limits = c(0.5, 6)) +
         scale_y_continuous_distribution(limits = c(40, 110))
      n + geom_density_2d_sample(linewidth=2/10, alpha=0.5)

<a id="p036-b010"></a>

<!-- p036-b010 -->
# contour bands
      # ggplot
      m + geom_density_2d_filled(alpha = 0.5)
      # ggdibbler
      n + geom_density_2d_filled_sample(alpha = 0.1)

<a id="p036-b011"></a>

<!-- p036-b011 -->
geom_density_sample Visualise densities with Uncertainty

<a id="p036-b012"></a>

<!-- p036-b012 -->
Description
     Identical to geom_density, except that the fill for each density will be represented by a sample from
     each distribution.

<a id="page-037"></a>

## PDF page 37

<a id="p037-b001"></a>

<!-- p037-b001 -->
geom_density_sample                   37

<a id="p037-b002"></a>

<!-- p037-b002 -->
Usage

<a id="p037-b003"></a>

<!-- p037-b003 -->
geom_density_sample(
        mapping = NULL,
        data = NULL,
        stat = "density_sample",
        position = "identity",
        ...,
        outline.type = "upper",
        seed = NULL,
        times = 10,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p037-b004"></a>

<!-- p037-b004 -->
)

<a id="p037-b005"></a>

<!-- p037-b005 -->
stat_density_sample(
        mapping = NULL,
        data = NULL,
        geom = "area",
        position = "stack_identity",
        ...,
        orientation = NA,
        seed = NULL,
        times = 10,
        bw = "nrd0",
        adjust = 1,
        kernel = "gaussian",
        n = 512,
        trim = FALSE,
        bounds = c(-Inf, Inf),
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p037-b006"></a>

<!-- p037-b006 -->
)

<a id="p037-b007"></a>

<!-- p037-b007 -->
Arguments            Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping         TRUE (the default), it is combined with the default mapping at the top level of
                     the plot. You must supply mapping if there is no plot mapping.
     data
                     The data to be displayed in this layer. There are three options:
                     If NULL, the default, the data is inherited from the plot data as specified in the
                     call to ggplot().
                     A data.frame, or other object, will override the plot data. All objects will be
                     fortified to produce a data frame. See fortify() for which variables will be

<a id="page-038"></a>

## PDF page 38

<a id="p038-b001"></a>

<!-- p038-b001 -->
38                geom_density_sample

<a id="p038-b002"></a>

<!-- p038-b002 -->
position      created.
                  A function will be called with a single argument, the plot data. The return
    ...           value must be a data.frame, and will be used as the layer data. A function
                  can be created from a formula (e.g. ~ head(.x, 10)).
    outline.type
    seed          A position adjustment to use on the data for this layer. This can be used in
    times         various ways, including to prevent overplotting and improving the display. The
    lineend       position argument accepts the following:
    linejoin
                     • The result of calling a position function, such as position_jitter(). This
                       method allows for passing extra arguments to the position.

<a id="p038-b003"></a>

<!-- p038-b003 -->
• A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
                       position_jitter(), give the position as "jitter".

<a id="p038-b004"></a>

<!-- p038-b004 -->
• For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p038-b005"></a>

<!-- p038-b005 -->
Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p038-b006"></a>

<!-- p038-b006 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p038-b007"></a>

<!-- p038-b007 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p038-b008"></a>

<!-- p038-b008 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p038-b009"></a>

<!-- p038-b009 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p038-b010"></a>

<!-- p038-b010 -->
Type of the outline of the area; "both" draws both the upper and lower lines,
                  "upper"/"lower" draws the respective lines only. "full" draws a closed poly-
                  gon around the area.

<a id="p038-b011"></a>

<!-- p038-b011 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p038-b012"></a>

<!-- p038-b012 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p038-b013"></a>

<!-- p038-b013 -->
Line end style (round, butt, square).

<a id="p038-b014"></a>

<!-- p038-b014 -->
Line join style (round, mitre, bevel).

<a id="page-039"></a>

## PDF page 39

<a id="p039-b001"></a>

<!-- p039-b001 -->
geom_density_sample   39

<a id="p039-b002"></a>

<!-- p039-b002 -->
linemitre             Line mitre limit (number greater than 1).
na.rm
show.legend           If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.
inherit.aes
geom, stat            logical. Should this layer be included in the legends? NA, the default, includes if
orientation           any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
bw                    include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.
adjust
kernel                If FALSE, overrides the default aesthetics, rather than combining with them.
n                     This is most useful for helper functions that define both data and aesthetics and
trim                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p039-b003"></a>

<!-- p039-b003 -->
bounds                Use to override the default connection between geom_density() and stat_density().
                      For more information about overriding these connections, see how the stat and
                      geom arguments work.

<a id="p039-b004"></a>

<!-- p039-b004 -->
The orientation of the layer. The default (NA) automatically determines the ori-
                      entation from the aesthetic mapping. In the rare event that this fails it can be
                      given explicitly by setting orientation to either "x" or "y". See the Orienta-
                      tion section for more detail.

<a id="p039-b005"></a>

<!-- p039-b005 -->
The smoothing bandwidth to be used. If numeric, the standard deviation of
                      the smoothing kernel. If character, a rule to choose the bandwidth, as listed in
                      stats::bw.nrd(). Note that automatic calculation of the bandwidth does not
                      take weights into account.

<a id="p039-b006"></a>

<!-- p039-b006 -->
A multiplicate bandwidth adjustment. This makes it possible to adjust the band-
                      width while still using the a bandwidth estimator. For example, adjust = 1/2
                      means use half of the default bandwidth.

<a id="p039-b007"></a>

<!-- p039-b007 -->
Kernel. See list of available kernels in density().

<a id="p039-b008"></a>

<!-- p039-b008 -->
number of equally spaced points at which the density is to be estimated, should
                      be a power of two, see density() for details

<a id="p039-b009"></a>

<!-- p039-b009 -->
If FALSE, the default, each density is computed on the full range of the data.
                      If TRUE, each density is computed over the range of that group: this typically
                      means the estimated x values will not line-up, and hence you won’t be able to
                      stack density values. This parameter only matters if you are displaying multiple
                      densities in one plot or if you are manually adjusting the scale limits.

<a id="p039-b010"></a>

<!-- p039-b010 -->
Known lower and upper bounds for estimated data. Default c(-Inf, Inf)
                      means that there are no (finite) bounds. If any bound is finite, boundary ef-
                      fect of default density estimation will be corrected by reflecting tails outside
                      bounds around their closest edge. Data points outside of bounds are removed
                      with a warning.

<a id="p039-b011"></a>

<!-- p039-b011 -->
Value
     A ggplot2 layer

<a id="page-040"></a>

## PDF page 40

<a id="p040-b001"></a>

<!-- p040-b001 -->
40  geom_dotplot_sample

<a id="p040-b002"></a>

<!-- p040-b002 -->
Examples

<a id="p040-b003"></a>

<!-- p040-b003 -->
library(ggplot2)

<a id="p040-b004"></a>

<!-- p040-b004 -->
# Basic density plot
      # GGPLOT
      ggplot(smaller_diamonds, aes(carat)) +

<a id="p040-b005"></a>

<!-- p040-b005 -->
geom_density()
      # GGDIBBLER
      ggplot(smaller_uncertain_diamonds, aes(carat)) +

<a id="p040-b006"></a>

<!-- p040-b006 -->
geom_density_sample(alpha=0.5)

<a id="p040-b007"></a>

<!-- p040-b007 -->
# ggplot
      ggplot(smaller_diamonds, aes(depth, fill = cut, colour = cut)) +

<a id="p040-b008"></a>

<!-- p040-b008 -->
geom_density(alpha = 0.7) +
         xlim(55, 70)
      # ggdibbler
      ggplot(smaller_uncertain_diamonds, aes(depth, fill = cut)) +
         geom_density_sample(aes(colour = after_stat(fill)), alpha = 0.1) +
        scale_x_continuous_distribution(limits=c(55, 70)) + #' ggdibbler does not have an xlim (yet)
         theme(palette.colour.discrete = "viridis",

<a id="p040-b009"></a>

<!-- p040-b009 -->
palette.fill.discrete = "viridis") #' bug: random variables have different colour

<a id="p040-b010"></a>

<!-- p040-b010 -->
geom_dotplot_sample Dot plot with uncertainty

<a id="p040-b011"></a>

<!-- p040-b011 -->
Description

<a id="p040-b012"></a>

<!-- p040-b012 -->
Identical to geom_dotplot, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p040-b013"></a>

<!-- p040-b013 -->
Usage

<a id="p040-b014"></a>

<!-- p040-b014 -->
geom_dotplot_sample(
        mapping = NULL,
        data = NULL,
        position = "identity",
        seed = NULL,
        ...,
        times = 10,
        binwidth = NULL,
        binaxis = "x",
        method = "dotdensity",
        binpositions = "bygroup",
        stackdir = "up",
        stackratio = 1,
        dotsize = 1,

<a id="page-041"></a>

## PDF page 41

<a id="p041-b001"></a>

<!-- p041-b001 -->
geom_dotplot_sample      41

<a id="p041-b002"></a>

<!-- p041-b002 -->
stackgroups = FALSE,
   origin = NULL,
   right = TRUE,
   width = 0.9,
   drop = FALSE,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p041-b003"></a>

<!-- p041-b003 -->
Arguments            Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping         TRUE (the default), it is combined with the default mapping at the top level of
     data            the plot. You must supply mapping if there is no plot mapping.

<a id="p041-b004"></a>

<!-- p041-b004 -->
position        The data to be displayed in this layer. There are three options:
                     If NULL, the default, the data is inherited from the plot data as specified in the
     seed            call to ggplot().
     ...             A data.frame, or other object, will override the plot data. All objects will be
                     fortified to produce a data frame. See fortify() for which variables will be
                     created.
                     A function will be called with a single argument, the plot data. The return
                     value must be a data.frame, and will be used as the layer data. A function
                     can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p041-b005"></a>

<!-- p041-b005 -->
A position adjustment to use on the data for this layer. This can be used in
                     various ways, including to prevent overplotting and improving the display. The
                     position argument accepts the following:

<a id="p041-b006"></a>

<!-- p041-b006 -->
• The result of calling a position function, such as position_jitter(). This
                          method allows for passing extra arguments to the position.

<a id="p041-b007"></a>

<!-- p041-b007 -->
• A string naming the position adjustment. To give the position as a string,
                          strip the function name of the position_ prefix. For example, to use
                          position_jitter(), give the position as "jitter".

<a id="p041-b008"></a>

<!-- p041-b008 -->
• For more information and other ways to specify the position, see the layer
                          position documentation.

<a id="p041-b009"></a>

<!-- p041-b009 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                     multiple layers.

<a id="p041-b010"></a>

<!-- p041-b010 -->
Other arguments passed on to layer()’s params argument. These arguments
                     broadly fall into one of 4 categories below. Notably, further arguments to the
                     position argument, or aesthetics that are required can not be passed through
                     .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p041-b011"></a>

<!-- p041-b011 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                          apply to the layer as a whole. For example, colour = "red" or linewidth
                          = 3. The geom’s documentation has an Aesthetics section that lists the
                          available options. The ’required’ aesthetics cannot be passed on to the
                          params. Please note that while passing unmapped aesthetics as vectors is
                          technically possible, the order and required length is not guaranteed to be
                          parallel to the input data.

<a id="page-042"></a>

## PDF page 42

<a id="p042-b001"></a>

<!-- p042-b001 -->
42                geom_dotplot_sample

<a id="p042-b002"></a>

<!-- p042-b002 -->
times            • When constructing a layer using a stat_*() function, the ... argument
    binwidth           can be used to pass on parameters to the geom part of the layer. An example
    binaxis            of this is stat_density(geom = "area", outline.type = "both"). The
    method             geom’s documentation lists which parameters it can accept.
    binpositions
                     • Inversely, when constructing a layer using a geom_*() function, the ...
    stackdir           argument can be used to pass on parameters to the stat part of the layer.
    stackratio         An example of this is geom_area(stat = "density", adjust = 0.5). The
    dotsize            stat’s documentation lists which parameters it can accept.
    stackgroups
    origin           • The key_glyph argument of layer() may also be passed on through ....
    right              This can be one of the functions described as key glyphs, to change the
    width              display of the layer in the legend.
    drop
    na.rm         A parameter used to control the number of values sampled from each distribu-
    show.legend   tion.

<a id="p042-b003"></a>

<!-- p042-b003 -->
inherit.aes   When method is "dotdensity", this specifies maximum bin width. When method
                  is "histodot", this specifies bin width. Defaults to 1/30 of the range of the data

<a id="p042-b004"></a>

<!-- p042-b004 -->
The axis to bin along, "x" (default) or "y"

<a id="p042-b005"></a>

<!-- p042-b005 -->
"dotdensity" (default) for dot-density binning, or "histodot" for fixed bin widths
                  (like stat_bin)

<a id="p042-b006"></a>

<!-- p042-b006 -->
When method is "dotdensity", "bygroup" (default) determines positions of the
                  bins for each group separately. "all" determines positions of the bins with all the
                  data taken together; this is used for aligning dot stacks across multiple groups.

<a id="p042-b007"></a>

<!-- p042-b007 -->
which direction to stack the dots. "up" (default), "down", "center", "centerw-
                  hole" (centered, but with dots aligned)

<a id="p042-b008"></a>

<!-- p042-b008 -->
how close to stack the dots. Default is 1, where dots just touch. Use smaller
                  values for closer, overlapping dots.

<a id="p042-b009"></a>

<!-- p042-b009 -->
The diameter of the dots relative to binwidth, default 1.

<a id="p042-b010"></a>

<!-- p042-b010 -->
should dots be stacked across groups? This has the effect that position =
                  "stack" should have, but can’t (because this geom has some odd properties).

<a id="p042-b011"></a>

<!-- p042-b011 -->
When method is "histodot", origin of first bin

<a id="p042-b012"></a>

<!-- p042-b012 -->
When method is "histodot", should intervals be closed on the right (a, b], or not
                  [a, b)

<a id="p042-b013"></a>

<!-- p042-b013 -->
When binaxis is "y", the spacing of the dot stacks for dodging.

<a id="p042-b014"></a>

<!-- p042-b014 -->
If TRUE, remove all bins with zero counts

<a id="p042-b015"></a>

<!-- p042-b015 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="p042-b016"></a>

<!-- p042-b016 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="p042-b017"></a>

<!-- p042-b017 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="page-043"></a>

## PDF page 43

<a id="p043-b001"></a>

<!-- p043-b001 -->
geom_freqpoly_sample                                             43

<a id="p043-b002"></a>

<!-- p043-b002 -->
Value
     A ggplot2 layer

<a id="p043-b003"></a>

<!-- p043-b003 -->
Examples

<a id="p043-b004"></a>

<!-- p043-b004 -->
library(ggplot2)
      # ggplot
      ggplot(mtcars, aes(x = mpg)) +

<a id="p043-b005"></a>

<!-- p043-b005 -->
geom_dotplot()
      # ggdibbler
      ggplot(uncertain_mtcars, aes(x = mpg)) +

<a id="p043-b006"></a>

<!-- p043-b006 -->
geom_dotplot_sample(alpha=0.2)

<a id="p043-b007"></a>

<!-- p043-b007 -->
# ggplot
      ggplot(mtcars, aes(x = mpg)) +

<a id="p043-b008"></a>

<!-- p043-b008 -->
geom_dotplot(binwidth = 1.5)
      # ggdibbler
      ggplot(uncertain_mtcars, aes(x = mpg)) +

<a id="p043-b009"></a>

<!-- p043-b009 -->
geom_dotplot_sample(binwidth = 1.5, alpha=0.2)

<a id="p043-b010"></a>

<!-- p043-b010 -->
# Use fixed-width bins
      #ggplot
      ggplot(mtcars, aes(x = mpg)) +

<a id="p043-b011"></a>

<!-- p043-b011 -->
geom_dotplot(method="histodot", binwidth = 1.5)
      # ggdibbler
      ggplot(uncertain_mtcars, aes(x = mpg)) +

<a id="p043-b012"></a>

<!-- p043-b012 -->
geom_dotplot_sample(method="histodot", binwidth = 1.5,
                                       alpha=0.2)

<a id="p043-b013"></a>

<!-- p043-b013 -->
geom_freqpoly_sample Histograms and frequency polygons with uncertainty

<a id="p043-b014"></a>

<!-- p043-b014 -->
Description

<a id="p043-b015"></a>

<!-- p043-b015 -->
Identical to geom_histogram, geom_freqpoly, and stat-bin except that it will accept a distribution in
     place of any of the usual aesthetics.

<a id="p043-b016"></a>

<!-- p043-b016 -->
Usage
     geom_freqpoly_sample(
        mapping = NULL,
        data = NULL,
        stat = "bin_sample",
        position = "identity",
        ...,
        na.rm = FALSE,
        times = 10,
        seed = NULL,

<a id="page-044"></a>

## PDF page 44

<a id="p044-b001"></a>

<!-- p044-b001 -->
44                                   geom_freqpoly_sample

<a id="p044-b002"></a>

<!-- p044-b002 -->
show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p044-b003"></a>

<!-- p044-b003 -->
geom_histogram_sample(
       mapping = NULL,
       data = NULL,
       stat = "bin_sample",
       position = "stack_dodge",
       ...,
       times = 10,
       seed = NULL,
       binwidth = NULL,
       bins = NULL,
       orientation = NA,
       lineend = "butt",
       linejoin = "mitre",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p044-b004"></a>

<!-- p044-b004 -->
)

<a id="p044-b005"></a>

<!-- p044-b005 -->
stat_bin_sample(
       mapping = NULL,
       data = NULL,
       geom = "bar",
       position = "stack_dodge",
       ...,
       times = 10,
       orientation = NA,
       seed = NULL,
       binwidth = NULL,
       bins = NULL,
       center = NULL,
       boundary = NULL,
       closed = c("right", "left"),
       pad = FALSE,
       breaks = NULL,
       drop = "none",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p044-b006"></a>

<!-- p044-b006 -->
)

<a id="p044-b007"></a>

<!-- p044-b007 -->
Arguments     Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping  TRUE (the default), it is combined with the default mapping at the top level of
              the plot. You must supply mapping if there is no plot mapping.

<a id="page-045"></a>

## PDF page 45

<a id="p045-b001"></a>

<!-- p045-b001 -->
geom_freqpoly_sample  45

<a id="p045-b002"></a>

<!-- p045-b002 -->
data                  The data to be displayed in this layer. There are three options:
position              If NULL, the default, the data is inherited from the plot data as specified in the
...                   call to ggplot().
                      A data.frame, or other object, will override the plot data. All objects will be
na.rm                 fortified to produce a data frame. See fortify() for which variables will be
times                 created.
                      A function will be called with a single argument, the plot data. The return
                      value must be a data.frame, and will be used as the layer data. A function
                      can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p045-b003"></a>

<!-- p045-b003 -->
A position adjustment to use on the data for this layer. This can be used in
                      various ways, including to prevent overplotting and improving the display. The
                      position argument accepts the following:

<a id="p045-b004"></a>

<!-- p045-b004 -->
• The result of calling a position function, such as position_jitter(). This
                           method allows for passing extra arguments to the position.

<a id="p045-b005"></a>

<!-- p045-b005 -->
• A string naming the position adjustment. To give the position as a string,
                           strip the function name of the position_ prefix. For example, to use
                           position_jitter(), give the position as "jitter".

<a id="p045-b006"></a>

<!-- p045-b006 -->
• For more information and other ways to specify the position, see the layer
                           position documentation.

<a id="p045-b007"></a>

<!-- p045-b007 -->
Other arguments passed on to layer()’s params argument. These arguments
                      broadly fall into one of 4 categories below. Notably, further arguments to the
                      position argument, or aesthetics that are required can not be passed through
                      .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p045-b008"></a>

<!-- p045-b008 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                           apply to the layer as a whole. For example, colour = "red" or linewidth
                           = 3. The geom’s documentation has an Aesthetics section that lists the
                           available options. The ’required’ aesthetics cannot be passed on to the
                           params. Please note that while passing unmapped aesthetics as vectors is
                           technically possible, the order and required length is not guaranteed to be
                           parallel to the input data.

<a id="p045-b009"></a>

<!-- p045-b009 -->
• When constructing a layer using a stat_*() function, the ... argument
                           can be used to pass on parameters to the geom part of the layer. An example
                           of this is stat_density(geom = "area", outline.type = "both"). The
                           geom’s documentation lists which parameters it can accept.

<a id="p045-b010"></a>

<!-- p045-b010 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                           argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
                           stat’s documentation lists which parameters it can accept.

<a id="p045-b011"></a>

<!-- p045-b011 -->
• The key_glyph argument of layer() may also be passed on through ....
                           This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p045-b012"></a>

<!-- p045-b012 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p045-b013"></a>

<!-- p045-b013 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="page-046"></a>

## PDF page 46

<a id="p046-b001"></a>

<!-- p046-b001 -->
46                                                            geom_freqpoly_sample

<a id="p046-b002"></a>

<!-- p046-b002 -->
seed              Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p046-b003"></a>

<!-- p046-b003 -->
show.legend       logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It

<a id="p046-b004"></a>

<!-- p046-b004 -->
can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all

<a id="p046-b005"></a>

<!-- p046-b005 -->
levels are shown in legend, but unobserved levels are omitted.

<a id="p046-b006"></a>

<!-- p046-b006 -->
inherit.aes       If FALSE, overrides the default aesthetics, rather than combining with them.

<a id="p046-b007"></a>

<!-- p046-b007 -->
This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p046-b008"></a>

<!-- p046-b008 -->
binwidth          The width of the bins. Can be specified as a numeric value or as a function that
                      takes x after scale transformation as input and returns a single numeric value.
                      When specifying a function along with a grouping structure, the function will
                      be called once per group. The default is to use the number of bins in bins,
                      covering the range of the data. You should always override this value, exploring
                      multiple widths to find the best to illustrate the stories in your data.

<a id="p046-b009"></a>

<!-- p046-b009 -->
The bin width of a date variable is the number of days in each time; the bin
                      width of a time variable is the number of seconds.

<a id="p046-b010"></a>

<!-- p046-b010 -->
bins              Number of bins. Overridden by binwidth. Defaults to 30.

<a id="p046-b011"></a>

<!-- p046-b011 -->
orientation       The orientation of the layer. The default (NA) automatically determines the ori-

<a id="p046-b012"></a>

<!-- p046-b012 -->
entation from the aesthetic mapping. In the rare event that this fails it can be
                      given explicitly by setting orientation to either "x" or "y". See the Orienta-
                      tion section for more detail.

<a id="p046-b013"></a>

<!-- p046-b013 -->
lineend           Line end style (round, butt, square).

<a id="p046-b014"></a>

<!-- p046-b014 -->
linejoin          Line join style (round, mitre, bevel).

<a id="p046-b015"></a>

<!-- p046-b015 -->
geom, stat        Use to override the default connection between geom_histogram()/geom_freqpoly()
                      and stat_bin(). For more information at overriding these connections, see how

<a id="p046-b016"></a>

<!-- p046-b016 -->
the stat and geom arguments work.

<a id="p046-b017"></a>

<!-- p046-b017 -->
center, boundary

<a id="p046-b018"></a>

<!-- p046-b018 -->
bin position specifiers. Only one, center or boundary, may be specified for a
                      single plot. center specifies the center of one of the bins. boundary specifies

<a id="p046-b019"></a>

<!-- p046-b019 -->
the boundary between two bins. Note that if either is above or below the range of
                      the data, things will be shifted by the appropriate integer multiple of binwidth.
                      For example, to center on integers use binwidth = 1 and center = 0, even if 0 is

<a id="p046-b020"></a>

<!-- p046-b020 -->
outside the range of the data. Alternatively, this same alignment can be specified
                      with binwidth = 1 and boundary = 0.5, even if 0.5 is outside the range of the

<a id="p046-b021"></a>

<!-- p046-b021 -->
data.

<a id="p046-b022"></a>

<!-- p046-b022 -->
closed            One of "right" or "left" indicating whether right or left edges of bins are
                      included in the bin.

<a id="p046-b023"></a>

<!-- p046-b023 -->
pad               If TRUE, adds empty bins at either end of x. This ensures frequency polygons

<a id="p046-b024"></a>

<!-- p046-b024 -->
touch 0. Defaults to FALSE.

<a id="p046-b025"></a>

<!-- p046-b025 -->
breaks            Alternatively, you can supply a numeric vector giving the bin boundaries. Over-
                      rides binwidth, bins, center, and boundary. Can also be a function that takes

<a id="p046-b026"></a>

<!-- p046-b026 -->
group-wise values as input and returns bin boundaries.

<a id="page-047"></a>

## PDF page 47

<a id="p047-b001"></a>

<!-- p047-b001 -->
geom_hex_sample                                                      47

<a id="p047-b002"></a>

<!-- p047-b002 -->
drop                  Treatment of zero count bins. If "none" (default), such bins are kept as-is. If
                      "all", all zero count bins are filtered out. If "extremes" only zero count bins
                      at the flanks are filtered out, but not in the middle. TRUE is shorthand for "all"
                      and FALSE is shorthand for "none".

<a id="p047-b003"></a>

<!-- p047-b003 -->
Value
     A ggplot2 layer

<a id="p047-b004"></a>

<!-- p047-b004 -->
Examples

<a id="p047-b005"></a>

<!-- p047-b005 -->
# load ggplot                                           alpha=0.15)
library(ggplot2)
# ggplot
ggplot(smaller_diamonds, aes(carat)) +

<a id="p047-b006"></a>

<!-- p047-b006 -->
geom_histogram()
# ggdibbler
ggplot(smaller_uncertain_diamonds, aes(carat)) +

<a id="p047-b007"></a>

<!-- p047-b007 -->
geom_histogram_sample() #' alpha
ggplot(smaller_uncertain_diamonds, aes(carat)) +

<a id="p047-b008"></a>

<!-- p047-b008 -->
geom_histogram_sample(position="identity_identity",

<a id="p047-b009"></a>

<!-- p047-b009 -->
# ggplot
ggplot(smaller_diamonds, aes(price, colour = cut)) +

<a id="p047-b010"></a>

<!-- p047-b010 -->
geom_freqpoly(binwidth = 500)
# ggdibbler
ggplot(smaller_uncertain_diamonds, aes(price, colour = cut)) +

<a id="p047-b011"></a>

<!-- p047-b011 -->
geom_freqpoly_sample(binwidth = 500)

<a id="p047-b012"></a>

<!-- p047-b012 -->
# ggplot2
ggplot(smaller_diamonds, aes(price, fill = cut)) +

<a id="p047-b013"></a>

<!-- p047-b013 -->
geom_histogram(binwidth = 500)
# ggdibbler
ggplot(smaller_uncertain_diamonds, aes(price, fill = cut)) +

<a id="p047-b014"></a>

<!-- p047-b014 -->
geom_histogram_sample(binwidth = 500)

<a id="p047-b015"></a>

<!-- p047-b015 -->
geom_hex_sample       Uncertain hexagonal heatmap of 2d bin counts

<a id="p047-b016"></a>

<!-- p047-b016 -->
Description
     Identical to geom_hex, except that it will accept a distribution in place of any of the usual aesthetics.

<a id="p047-b017"></a>

<!-- p047-b017 -->
Usage
     geom_hex_sample(
        mapping = NULL,

<a id="page-048"></a>

## PDF page 48

<a id="p048-b001"></a>

<!-- p048-b001 -->
48                               geom_hex_sample

<a id="p048-b002"></a>

<!-- p048-b002 -->
data = NULL,
       stat = "bin_hex_sample",
       position = "identity",
       ...,
       times = 10,
       seed = NULL,
       lineend = "butt",
       linejoin = "mitre",
       linemitre = 10,
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p048-b003"></a>

<!-- p048-b003 -->
stat_bin_hex_sample(
       mapping = NULL,
       data = NULL,
       geom = "hex",
       position = "identity",
       ...,
       times = 10,
       seed = NULL,
       binwidth = NULL,
       bins = 30,
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p048-b004"></a>

<!-- p048-b004 -->
)

<a id="p048-b005"></a>

<!-- p048-b005 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p048-b006"></a>

<!-- p048-b006 -->
position  The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
               call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
               fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p048-b007"></a>

<!-- p048-b007 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p048-b008"></a>

<!-- p048-b008 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="page-049"></a>

## PDF page 49

<a id="p049-b001"></a>

<!-- p049-b001 -->
geom_hex_sample                                                                                                49

<a id="p049-b002"></a>

<!-- p049-b002 -->
...             • A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
     times             position_jitter(), give the position as "jitter".
     seed
     lineend         • For more information and other ways to specify the position, see the layer
     linejoin          position documentation.
     linemitre
     na.rm        Other arguments passed on to layer()’s params argument. These arguments
     show.legend  broadly fall into one of 4 categories below. Notably, further arguments to the
     inherit.aes  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p049-b003"></a>

<!-- p049-b003 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p049-b004"></a>

<!-- p049-b004 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p049-b005"></a>

<!-- p049-b005 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p049-b006"></a>

<!-- p049-b006 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p049-b007"></a>

<!-- p049-b007 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p049-b008"></a>

<!-- p049-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p049-b009"></a>

<!-- p049-b009 -->
Line end style (round, butt, square).

<a id="p049-b010"></a>

<!-- p049-b010 -->
Line join style (round, mitre, bevel).

<a id="p049-b011"></a>

<!-- p049-b011 -->
Line mitre limit (number greater than 1).

<a id="p049-b012"></a>

<!-- p049-b012 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="p049-b013"></a>

<!-- p049-b013 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="p049-b014"></a>

<!-- p049-b014 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="page-050"></a>

## PDF page 50

<a id="p050-b001"></a>

<!-- p050-b001 -->
50                                                                geom_jitter_sample

<a id="p050-b002"></a>

<!-- p050-b002 -->
geom, stat        Override the default connection between geom_hex() and stat_bin_hex().
    binwidth          For more information about overriding these connections, see how the stat and
                      geom arguments work.
    bins
                      The width of the bins. Can be specified as a numeric value or as a function that
                      takes x after scale transformation as input and returns a single numeric value.
                      When specifying a function along with a grouping structure, the function will
                      be called once per group. The default is to use the number of bins in bins,
                      covering the range of the data. You should always override this value, exploring
                      multiple widths to find the best to illustrate the stories in your data.

<a id="p050-b003"></a>

<!-- p050-b003 -->
The bin width of a date variable is the number of days in each time; the bin
                      width of a time variable is the number of seconds.

<a id="p050-b004"></a>

<!-- p050-b004 -->
Number of bins. Overridden by binwidth. Defaults to 30.

<a id="p050-b005"></a>

<!-- p050-b005 -->
Value
     A ggplot2 layer

<a id="p050-b006"></a>

<!-- p050-b006 -->
Examples

<a id="p050-b007"></a>

<!-- p050-b007 -->
library(ggplot2)
      d <- ggplot(smaller_diamonds, aes(carat, price))
      d + geom_hex()

<a id="p050-b008"></a>

<!-- p050-b008 -->
b <- ggplot(smaller_uncertain_diamonds, aes(carat, price))
      b + geom_hex_sample(alpha=0.15)

<a id="p050-b009"></a>

<!-- p050-b009 -->
# You still have access to all the same parameters
      d + geom_hex(bins = 10)
      b + geom_hex_sample(bins = 10, alpha=0.15)

<a id="p050-b010"></a>

<!-- p050-b010 -->
geom_jitter_sample Uncertain Jittered Points

<a id="p050-b011"></a>

<!-- p050-b011 -->
Description

<a id="p050-b012"></a>

<!-- p050-b012 -->
Identical to geom_jitter, except that it will accept a distribution in place of any of the usual aesthet-
     ics.

<a id="p050-b013"></a>

<!-- p050-b013 -->
Usage
     geom_jitter_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "jitter",
        ...,
        width = NULL,

<a id="page-051"></a>

## PDF page 51

<a id="p051-b001"></a>

<!-- p051-b001 -->
geom_jitter_sample     51

<a id="p051-b002"></a>

<!-- p051-b002 -->
height = NULL,
   na.rm = FALSE,
   times = 10,
   seed = NULL,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p051-b003"></a>

<!-- p051-b003 -->
Arguments           Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping        TRUE (the default), it is combined with the default mapping at the top level of
     data           the plot. You must supply mapping if there is no plot mapping.

<a id="p051-b004"></a>

<!-- p051-b004 -->
stat           The data to be displayed in this layer. There are three options:
                    If NULL, the default, the data is inherited from the plot data as specified in the
     position       call to ggplot().
                    A data.frame, or other object, will override the plot data. All objects will be
     ...            fortified to produce a data frame. See fortify() for which variables will be
                    created.
                    A function will be called with a single argument, the plot data. The return
                    value must be a data.frame, and will be used as the layer data. A function
                    can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p051-b005"></a>

<!-- p051-b005 -->
The statistical transformation to use on the data for this layer. When using a
                    geom_*() function to construct a layer, the stat argument can be used to over-
                    ride the default coupling between geoms and stats. The stat argument accepts
                    the following:

<a id="p051-b006"></a>

<!-- p051-b006 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p051-b007"></a>

<!-- p051-b007 -->
• A string naming the stat. To give the stat as a string, strip the function name
                         of the stat_ prefix. For example, to use stat_count(), give the stat as
                         "count".

<a id="p051-b008"></a>

<!-- p051-b008 -->
• For more information and other ways to specify the stat, see the layer stat
                         documentation.

<a id="p051-b009"></a>

<!-- p051-b009 -->
A position adjustment to use on the data for this layer. This can be used in
                    various ways, including to prevent overplotting and improving the display. The
                    position argument accepts the following:

<a id="p051-b010"></a>

<!-- p051-b010 -->
• The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.

<a id="p051-b011"></a>

<!-- p051-b011 -->
• A string naming the position adjustment. To give the position as a string,
                         strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p051-b012"></a>

<!-- p051-b012 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="p051-b013"></a>

<!-- p051-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
                    broadly fall into one of 4 categories below. Notably, further arguments to the
                    position argument, or aesthetics that are required can not be passed through
                    .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="page-052"></a>

## PDF page 52

<a id="p052-b001"></a>

<!-- p052-b001 -->
52                      geom_jitter_sample

<a id="p052-b002"></a>

<!-- p052-b002 -->
width, height          • Static aesthetics that are not mapped to a scale, but are at a fixed value and
                             apply to the layer as a whole. For example, colour = "red" or linewidth
    na.rm                    = 3. The geom’s documentation has an Aesthetics section that lists the
    times                    available options. The ’required’ aesthetics cannot be passed on to the
    seed                     params. Please note that while passing unmapped aesthetics as vectors is
    show.legend              technically possible, the order and required length is not guaranteed to be
                             parallel to the input data.
    inherit.aes
                           • When constructing a layer using a stat_*() function, the ... argument
                             can be used to pass on parameters to the geom part of the layer. An example
                             of this is stat_density(geom = "area", outline.type = "both"). The
                             geom’s documentation lists which parameters it can accept.

<a id="p052-b003"></a>

<!-- p052-b003 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                             argument can be used to pass on parameters to the stat part of the layer.
                             An example of this is geom_area(stat = "density", adjust = 0.5). The
                             stat’s documentation lists which parameters it can accept.

<a id="p052-b004"></a>

<!-- p052-b004 -->
• The key_glyph argument of layer() may also be passed on through ....
                             This can be one of the functions described as key glyphs, to change the
                             display of the layer in the legend.

<a id="p052-b005"></a>

<!-- p052-b005 -->
Amount of vertical and horizontal jitter. The jitter is added in both positive and
                        negative directions, so the total spread is twice the value specified here.

<a id="p052-b006"></a>

<!-- p052-b006 -->
If omitted, defaults to 40% of the resolution of the data: this means the jitter
                        values will occupy 80% of the implied bins. Categorical data is aligned on the
                        integers, so a width or height of 0.5 will spread the data so it’s not possible to
                        see the distinction between the categories.

<a id="p052-b007"></a>

<!-- p052-b007 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                        missing values are silently removed.

<a id="p052-b008"></a>

<!-- p052-b008 -->
A parameter used to control the number of values sampled from each distribu-
                        tion.

<a id="p052-b009"></a>

<!-- p052-b009 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                        multiple layers.

<a id="p052-b010"></a>

<!-- p052-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                        any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                        can also be a named logical vector to finely select the aesthetics to display. To
                        include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                        levels are shown in legend, but unobserved levels are omitted.

<a id="p052-b011"></a>

<!-- p052-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                        This is most useful for helper functions that define both data and aesthetics and
                        shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p052-b012"></a>

<!-- p052-b012 -->
Value
     A ggplot2 layer

<a id="p052-b013"></a>

<!-- p052-b013 -->
Examples
      library(ggplot2)

<a id="page-053"></a>

## PDF page 53

<a id="p053-b001"></a>

<!-- p053-b001 -->
geom_label_sample                                      53

<a id="p053-b002"></a>

<!-- p053-b002 -->
# ggplot
p <- ggplot(mpg, aes(cyl, hwy)) #ggplot
q <- ggplot(uncertain_mpg, aes(cyl, hwy)) #ggdibbler
p + geom_point()
q + geom_point_sample(times=10)

<a id="p053-b003"></a>

<!-- p053-b003 -->
# ggplot
p + geom_jitter()
# ggdibbler
q + geom_jitter_sample(times=10)

<a id="p053-b004"></a>

<!-- p053-b004 -->
# Add aesthetic mappings
p + geom_jitter(aes(colour = class)) #ggplot
p + geom_jitter_sample(aes(colour = class)) #ggdibler

<a id="p053-b005"></a>

<!-- p053-b005 -->
geom_label_sample  Uncertain Text

<a id="p053-b006"></a>

<!-- p053-b006 -->
Description

<a id="p053-b007"></a>

<!-- p053-b007 -->
Identical to geom_text and geom_label except that it will accept a distribution in place of any of the
     usual aesthetics.

<a id="p053-b008"></a>

<!-- p053-b008 -->
Usage

<a id="p053-b009"></a>

<!-- p053-b009 -->
geom_label_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        stat = "identity_sample",
        position = "nudge",
        ...,
        parse = FALSE,
        label.padding = unit(0.25, "lines"),
        label.r = unit(0.15, "lines"),
        label.size = deprecated(),
        border.colour = NULL,
        border.color = NULL,
        text.colour = NULL,
        text.color = NULL,
        size.unit = "mm",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p053-b010"></a>

<!-- p053-b010 -->
)

<a id="page-054"></a>

## PDF page 54

<a id="p054-b001"></a>

<!-- p054-b001 -->
54                                geom_label_sample

<a id="p054-b002"></a>

<!-- p054-b002 -->
geom_text_sample(
       mapping = NULL,
       data = NULL,
       stat = "identity_sample",
       position = "nudge",
       ...,
       times = 10,
       seed = NULL,
       parse = FALSE,
       check_overlap = FALSE,
       size.unit = "mm",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p054-b003"></a>

<!-- p054-b003 -->
)

<a id="p054-b004"></a>

<!-- p054-b004 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p054-b005"></a>

<!-- p054-b005 -->
times     The data to be displayed in this layer. There are three options:
     seed      If NULL, the default, the data is inherited from the plot data as specified in the
     stat      call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     position  fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p054-b006"></a>

<!-- p054-b006 -->
A parameter used to control the number of values sampled from each distribu-
               tion.

<a id="p054-b007"></a>

<!-- p054-b007 -->
Set the seed for the layers random draw, allows you to plot the same draw across
               multiple layers.

<a id="p054-b008"></a>

<!-- p054-b008 -->
The statistical transformation to use on the data for this layer. When using a
               geom_*() function to construct a layer, the stat argument can be used to over-
               ride the default coupling between geoms and stats. The stat argument accepts
               the following:

<a id="p054-b009"></a>

<!-- p054-b009 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p054-b010"></a>

<!-- p054-b010 -->
• A string naming the stat. To give the stat as a string, strip the function name
                    of the stat_ prefix. For example, to use stat_count(), give the stat as
                    "count".

<a id="p054-b011"></a>

<!-- p054-b011 -->
• For more information and other ways to specify the stat, see the layer stat
                    documentation.

<a id="p054-b012"></a>

<!-- p054-b012 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="page-055"></a>

## PDF page 55

<a id="p055-b001"></a>

<!-- p055-b001 -->
geom_label_sample                                                                               55

<a id="p055-b002"></a>

<!-- p055-b002 -->
• The result of calling a position function, such as position_jitter(). This
                     method allows for passing extra arguments to the position.

<a id="p055-b003"></a>

<!-- p055-b003 -->
• A string naming the position adjustment. To give the position as a string,
                     strip the function name of the position_ prefix. For example, to use
                     position_jitter(), give the position as "jitter".

<a id="p055-b004"></a>

<!-- p055-b004 -->
• For more information and other ways to specify the position, see the layer
                     position documentation.

<a id="p055-b005"></a>

<!-- p055-b005 -->
...                Other arguments passed on to layer()’s params argument. These arguments

<a id="p055-b006"></a>

<!-- p055-b006 -->
broadly fall into one of 4 categories below. Notably, further arguments to the

<a id="p055-b007"></a>

<!-- p055-b007 -->
position argument, or aesthetics that are required can not be passed through

<a id="p055-b008"></a>

<!-- p055-b008 -->
.... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p055-b009"></a>

<!-- p055-b009 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                     apply to the layer as a whole. For example, colour = "red" or linewidth
                     = 3. The geom’s documentation has an Aesthetics section that lists the

<a id="p055-b010"></a>

<!-- p055-b010 -->
available options. The ’required’ aesthetics cannot be passed on to the
                     params. Please note that while passing unmapped aesthetics as vectors is

<a id="p055-b011"></a>

<!-- p055-b011 -->
technically possible, the order and required length is not guaranteed to be

<a id="p055-b012"></a>

<!-- p055-b012 -->
parallel to the input data.

<a id="p055-b013"></a>

<!-- p055-b013 -->
• When constructing a layer using a stat_*() function, the ... argument
                     can be used to pass on parameters to the geom part of the layer. An example
                     of this is stat_density(geom = "area", outline.type = "both"). The

<a id="p055-b014"></a>

<!-- p055-b014 -->
geom’s documentation lists which parameters it can accept.

<a id="p055-b015"></a>

<!-- p055-b015 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                     argument can be used to pass on parameters to the stat part of the layer.
                     An example of this is geom_area(stat = "density", adjust = 0.5). The

<a id="p055-b016"></a>

<!-- p055-b016 -->
stat’s documentation lists which parameters it can accept.

<a id="p055-b017"></a>

<!-- p055-b017 -->
• The key_glyph argument of layer() may also be passed on through ....

<a id="p055-b018"></a>

<!-- p055-b018 -->
This can be one of the functions described as key glyphs, to change the

<a id="p055-b019"></a>

<!-- p055-b019 -->
display of the layer in the legend.

<a id="p055-b020"></a>

<!-- p055-b020 -->
parse              If TRUE, the labels will be parsed into expressions and displayed as described in
                   ?plotmath.

<a id="p055-b021"></a>

<!-- p055-b021 -->
label.padding Amount of padding around label. Defaults to 0.25 lines.

<a id="p055-b022"></a>

<!-- p055-b022 -->
label.r            Radius of rounded corners. Defaults to 0.15 lines.

<a id="p055-b023"></a>

<!-- p055-b023 -->
label.size         [Deprecated] Replaced by the linewidth aesthetic. Size of label border, in

<a id="p055-b024"></a>

<!-- p055-b024 -->
mm.

<a id="p055-b025"></a>

<!-- p055-b025 -->
border.colour, border.color

<a id="p055-b026"></a>

<!-- p055-b026 -->
Colour of label border. When NULL (default), the colour aesthetic determines

<a id="p055-b027"></a>

<!-- p055-b027 -->
the colour of the label border. border.color is an alias for border.colour.

<a id="p055-b028"></a>

<!-- p055-b028 -->
text.colour, text.color

<a id="p055-b029"></a>

<!-- p055-b029 -->
Colour of the text. When NULL (default), the colour aesthetic determines the

<a id="p055-b030"></a>

<!-- p055-b030 -->
colour of the text. text.color is an alias for text.colour.

<a id="p055-b031"></a>

<!-- p055-b031 -->
size.unit          How the size aesthetic is interpreted: as millimetres ("mm", default), points
                   ("pt"), centimetres ("cm"), inches ("in"), or picas ("pc").

<a id="p055-b032"></a>

<!-- p055-b032 -->
na.rm              If FALSE, the default, missing values are removed with a warning. If TRUE,
                   missing values are silently removed.

<a id="page-056"></a>

## PDF page 56

<a id="p056-b001"></a>

<!-- p056-b001 -->
56                                                      geom_path_sample

<a id="p056-b002"></a>

<!-- p056-b002 -->
show.legend       logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
    inherit.aes       can also be a named logical vector to finely select the aesthetics to display. To
    check_overlap     include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p056-b003"></a>

<!-- p056-b003 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p056-b004"></a>

<!-- p056-b004 -->
If TRUE, text that overlaps previous text in the same layer will not be plotted.
                      check_overlap happens at draw time and in the order of the data. Therefore
                      data should be arranged by the label column before calling geom_text(). Note
                      that this argument is not supported by geom_label().

<a id="p056-b005"></a>

<!-- p056-b005 -->
Value
     A ggplot2 geom representing a point_sample which can be added to a ggplot object
     A ggplot2 layer

<a id="p056-b006"></a>

<!-- p056-b006 -->
Examples

<a id="p056-b007"></a>

<!-- p056-b007 -->
library(ggplot2)

<a id="p056-b008"></a>

<!-- p056-b008 -->
p <- ggplot(mtcars, aes(wt, mpg, label = rownames(mtcars)))
      q <- ggplot(uncertain_mtcars, aes(wt, mpg, label = rownames(uncertain_mtcars)))

<a id="p056-b009"></a>

<!-- p056-b009 -->
# Text example
      p + geom_text() # ggplot
      q + geom_text_sample(times=3, alpha=0.5) #ggdibbler
      # Labels with background
      p + geom_label() #ggplot
      q + geom_label_sample(times=3, alpha=0.5) #ggdibbler

<a id="p056-b010"></a>

<!-- p056-b010 -->
# Random text with constant position (harder to read signal supression)
      # ggplot
      ggplot(mtcars, aes(wt, mpg, label = cyl)) +
       geom_text(size=6)
      # ggdibbler
      ggplot(uncertain_mtcars, aes(mean(wt), mean(mpg), lab = cyl)) +
       geom_text_sample(aes(label = after_stat(lab)), size=6, alpha=0.3)

<a id="p056-b011"></a>

<!-- p056-b011 -->
geom_path_sample  Uncertain Connected observations

<a id="p056-b012"></a>

<!-- p056-b012 -->
Description

<a id="p056-b013"></a>

<!-- p056-b013 -->
Identical to geom_path, geom_line, and geom_step, except that it will accept a distribution in place
     of any of the usual aesthetics.

<a id="page-057"></a>

## PDF page 57

<a id="p057-b001"></a>

<!-- p057-b001 -->
geom_path_sample                   57

<a id="p057-b002"></a>

<!-- p057-b002 -->
Usage

<a id="p057-b003"></a>

<!-- p057-b003 -->
geom_path_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        arrow = NULL,
        arrow.fill = NULL,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p057-b004"></a>

<!-- p057-b004 -->
)

<a id="p057-b005"></a>

<!-- p057-b005 -->
geom_line_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        orientation = NA,
        arrow = NULL,
        arrow.fill = NULL,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p057-b006"></a>

<!-- p057-b006 -->
)

<a id="p057-b007"></a>

<!-- p057-b007 -->
geom_step_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        orientation = NA,
        lineend = "butt",

<a id="page-058"></a>

## PDF page 58

<a id="p058-b001"></a>

<!-- p058-b001 -->
58                          geom_path_sample

<a id="p058-b002"></a>

<!-- p058-b002 -->
linejoin = "round",
       linemitre = 10,
       arrow = NULL,
       arrow.fill = NULL,
       direction = "hv",
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p058-b003"></a>

<!-- p058-b003 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p058-b004"></a>

<!-- p058-b004 -->
stat      The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     ...       fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p058-b005"></a>

<!-- p058-b005 -->
The statistical transformation to use on the data for this layer. When using a
               geom_*() function to construct a layer, the stat argument can be used to over-
               ride the default coupling between geoms and stats. The stat argument accepts
               the following:

<a id="p058-b006"></a>

<!-- p058-b006 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p058-b007"></a>

<!-- p058-b007 -->
• A string naming the stat. To give the stat as a string, strip the function name
                    of the stat_ prefix. For example, to use stat_count(), give the stat as
                    "count".

<a id="p058-b008"></a>

<!-- p058-b008 -->
• For more information and other ways to specify the stat, see the layer stat
                    documentation.

<a id="p058-b009"></a>

<!-- p058-b009 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p058-b010"></a>

<!-- p058-b010 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p058-b011"></a>

<!-- p058-b011 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p058-b012"></a>

<!-- p058-b012 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p058-b013"></a>

<!-- p058-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the

<a id="page-059"></a>

## PDF page 59

<a id="p059-b001"></a>

<!-- p059-b001 -->
geom_path_sample                                                                                               59

<a id="p059-b002"></a>

<!-- p059-b002 -->
times        position argument, or aesthetics that are required can not be passed through
     seed         .... Unknown arguments that are not part of the 4 categories below are ignored.
     arrow
     arrow.fill      • Static aesthetics that are not mapped to a scale, but are at a fixed value and
     lineend           apply to the layer as a whole. For example, colour = "red" or linewidth
     linejoin          = 3. The geom’s documentation has an Aesthetics section that lists the
     linemitre         available options. The ’required’ aesthetics cannot be passed on to the
     na.rm             params. Please note that while passing unmapped aesthetics as vectors is
     show.legend       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.
     inherit.aes
     orientation     • When constructing a layer using a stat_*() function, the ... argument
     direction         can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p059-b003"></a>

<!-- p059-b003 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p059-b004"></a>

<!-- p059-b004 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p059-b005"></a>

<!-- p059-b005 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p059-b006"></a>

<!-- p059-b006 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.
                  Arrow specification, as created by grid::arrow().
                  fill colour to use for the arrow head (if closed). NULL means use colour aes-
                  thetic.

<a id="p059-b007"></a>

<!-- p059-b007 -->
Line end style (round, butt, square).

<a id="p059-b008"></a>

<!-- p059-b008 -->
Line join style (round, mitre, bevel).

<a id="p059-b009"></a>

<!-- p059-b009 -->
Line mitre limit (number greater than 1).
                  If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.
                  logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.
                  If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().
                  The orientation of the layer. The default (NA) automatically determines the ori-
                  entation from the aesthetic mapping. In the rare event that this fails it can be
                  given explicitly by setting orientation to either "x" or "y". See the Orienta-
                  tion section for more detail.

<a id="p059-b010"></a>

<!-- p059-b010 -->
direction of stairs: ’vh’ for vertical then horizontal, ’hv’ for horizontal then
                  vertical, or ’mid’ for step half-way between adjacent x-values.

<a id="page-060"></a>

## PDF page 60

<a id="p060-b001"></a>

<!-- p060-b001 -->
60                                                 geom_point_sample

<a id="p060-b002"></a>

<!-- p060-b002 -->
Value
     A ggplot2 layer

<a id="p060-b003"></a>

<!-- p060-b003 -->
Examples

<a id="p060-b004"></a>

<!-- p060-b004 -->
library(ggplot2)
      library(dplyr)
      library(distributional)

<a id="p060-b005"></a>

<!-- p060-b005 -->
#ggplot
      ggplot(economics, aes(date, unemploy)) + geom_line()
      #ggdibbler
      ggplot(uncertain_economics, aes(date, unemploy)) +

<a id="p060-b006"></a>

<!-- p060-b006 -->
geom_line_sample(alpha=0.1)

<a id="p060-b007"></a>

<!-- p060-b007 -->
# geom_step() is useful when you want to highlight exactly when
      # the y value changes
      recent <- economics[economics$date > as.Date("2013-01-01"), ]
      uncertain_recent <- uncertain_economics[uncertain_economics$date > as.Date("2013-01-01"), ]
      # geom line
      ggplot(recent, aes(date, unemploy)) + geom_step()#ggplot
      ggplot(uncertain_recent, aes(date, unemploy)) + geom_step_sample(alpha=0.5)#ggdibbler

<a id="p060-b008"></a>

<!-- p060-b008 -->
# geom_path lets you explore how two variables are related over time,
      # ggplot
      m <- ggplot(economics, aes(unemploy, psavert))
      m + geom_path(aes(colour = as.numeric(date)))
      # ggdibbler
      n <- ggplot(uncertain_economics, aes(unemploy, psavert))
      n + geom_path_sample(aes(colour = as.numeric(date)), alpha=0.15)

<a id="p060-b009"></a>

<!-- p060-b009 -->
# You can use NAs to break the line.
      df <- data.frame(x = 1:5, y = c(1, 2, NA, 4, 5))
      uncertain_df <- df |> mutate(y=dist_normal(y, 0.3))
      # ggplot
      ggplot(df, aes(x, y)) + geom_point() + geom_line()
      # ggdibbler
      ggplot(uncertain_df, aes(x, y)) +

<a id="p060-b010"></a>

<!-- p060-b010 -->
geom_point_sample(seed=33) +
         geom_line_sample(seed=33)

<a id="p060-b011"></a>

<!-- p060-b011 -->
geom_point_sample  Visualise Uncertain Points

<a id="p060-b012"></a>

<!-- p060-b012 -->
Description

<a id="p060-b013"></a>

<!-- p060-b013 -->
Identical to geom_point, except that it will accept a distribution in place of any of the usual aesthet-
     ics.

<a id="page-061"></a>

## PDF page 61

<a id="p061-b001"></a>

<!-- p061-b001 -->
geom_point_sample                  61

<a id="p061-b002"></a>

<!-- p061-b002 -->
Usage

<a id="p061-b003"></a>

<!-- p061-b003 -->
geom_point_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p061-b004"></a>

<!-- p061-b004 -->
)

<a id="p061-b005"></a>

<!-- p061-b005 -->
Arguments          Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping       TRUE (the default), it is combined with the default mapping at the top level of
     data          the plot. You must supply mapping if there is no plot mapping.

<a id="p061-b006"></a>

<!-- p061-b006 -->
stat          The data to be displayed in this layer. There are three options:
                   If NULL, the default, the data is inherited from the plot data as specified in the
     position      call to ggplot().
                   A data.frame, or other object, will override the plot data. All objects will be
                   fortified to produce a data frame. See fortify() for which variables will be
                   created.
                   A function will be called with a single argument, the plot data. The return
                   value must be a data.frame, and will be used as the layer data. A function
                   can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p061-b007"></a>

<!-- p061-b007 -->
The statistical transformation to use on the data for this layer. When using a
                   geom_*() function to construct a layer, the stat argument can be used to over-
                   ride the default coupling between geoms and stats. The stat argument accepts
                   the following:

<a id="p061-b008"></a>

<!-- p061-b008 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p061-b009"></a>

<!-- p061-b009 -->
• A string naming the stat. To give the stat as a string, strip the function name
                        of the stat_ prefix. For example, to use stat_count(), give the stat as
                        "count".

<a id="p061-b010"></a>

<!-- p061-b010 -->
• For more information and other ways to specify the stat, see the layer stat
                        documentation.

<a id="p061-b011"></a>

<!-- p061-b011 -->
A position adjustment to use on the data for this layer. This can be used in
                   various ways, including to prevent overplotting and improving the display. The
                   position argument accepts the following:

<a id="p061-b012"></a>

<!-- p061-b012 -->
• The result of calling a position function, such as position_jitter(). This
                        method allows for passing extra arguments to the position.

<a id="p061-b013"></a>

<!-- p061-b013 -->
• A string naming the position adjustment. To give the position as a string,
                        strip the function name of the position_ prefix. For example, to use
                        position_jitter(), give the position as "jitter".

<a id="page-062"></a>

## PDF page 62

<a id="p062-b001"></a>

<!-- p062-b001 -->
62                             geom_point_sample

<a id="p062-b002"></a>

<!-- p062-b002 -->
...                  • For more information and other ways to specify the position, see the layer
                           position documentation.
    times
    seed              Other arguments passed on to layer()’s params argument. These arguments
    na.rm             broadly fall into one of 4 categories below. Notably, further arguments to the
    show.legend       position argument, or aesthetics that are required can not be passed through
    inherit.aes       .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p062-b003"></a>

<!-- p062-b003 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                           apply to the layer as a whole. For example, colour = "red" or linewidth
                           = 3. The geom’s documentation has an Aesthetics section that lists the
                           available options. The ’required’ aesthetics cannot be passed on to the
                           params. Please note that while passing unmapped aesthetics as vectors is
                           technically possible, the order and required length is not guaranteed to be
                           parallel to the input data.

<a id="p062-b004"></a>

<!-- p062-b004 -->
• When constructing a layer using a stat_*() function, the ... argument
                           can be used to pass on parameters to the geom part of the layer. An example
                           of this is stat_density(geom = "area", outline.type = "both"). The
                           geom’s documentation lists which parameters it can accept.

<a id="p062-b005"></a>

<!-- p062-b005 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                           argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
                           stat’s documentation lists which parameters it can accept.

<a id="p062-b006"></a>

<!-- p062-b006 -->
• The key_glyph argument of layer() may also be passed on through ....
                           This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p062-b007"></a>

<!-- p062-b007 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="p062-b008"></a>

<!-- p062-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p062-b009"></a>

<!-- p062-b009 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p062-b010"></a>

<!-- p062-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p062-b011"></a>

<!-- p062-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p062-b012"></a>

<!-- p062-b012 -->
Value
     A ggplot2 layer

<a id="p062-b013"></a>

<!-- p062-b013 -->
Examples

<a id="p062-b014"></a>

<!-- p062-b014 -->
library(ggplot2)
      library(distributional)

<a id="page-063"></a>

## PDF page 63

<a id="p063-b001"></a>

<!-- p063-b001 -->
geom_polygon_sample                                                               63

<a id="p063-b002"></a>

<!-- p063-b002 -->
# ggplot
p <- ggplot(mtcars, aes(wt, mpg))
p + geom_point()

<a id="p063-b003"></a>

<!-- p063-b003 -->
# ggdibbler - set the sample size with times
q <- ggplot(uncertain_mtcars, aes(wt, mpg))
q + geom_point_sample(times=50, alpha=0.5)

<a id="p063-b004"></a>

<!-- p063-b004 -->
# Add aesthetic mappings

<a id="p063-b005"></a>

<!-- p063-b005 -->
# ggplot
p + geom_point(aes(colour = factor(cyl)))

<a id="p063-b006"></a>

<!-- p063-b006 -->
# ggdibbler - a
q + geom_point_sample(aes(colour = dist_transformed(cyl, factor, as.numeric))) +
labs(colour = "factor(cyl)")

<a id="p063-b007"></a>

<!-- p063-b007 -->
# ggplot
p + geom_point(aes(shape = factor(cyl)))

<a id="p063-b008"></a>

<!-- p063-b008 -->
# ggdibbler
q + geom_point_sample(aes(shape = dist_transformed(cyl, factor, as.numeric))) +
labs(shape = "factor(cyl)")

<a id="p063-b009"></a>

<!-- p063-b009 -->
# A "bubblechart":
# ggplot2
p + geom_point(aes(size = qsec))
# ggdibbler
q + geom_point_sample(aes(size = qsec), alpha=0.15)

<a id="p063-b010"></a>

<!-- p063-b010 -->
geom_polygon_sample Uncertain Polygons

<a id="p063-b011"></a>

<!-- p063-b011 -->
Description

<a id="p063-b012"></a>

<!-- p063-b012 -->
Identical to geom_polygon, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p063-b013"></a>

<!-- p063-b013 -->
Usage

<a id="p063-b014"></a>

<!-- p063-b014 -->
geom_polygon_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        rule = "evenodd",
        lineend = "butt",
        linejoin = "round",

<a id="page-064"></a>

## PDF page 64

<a id="p064-b001"></a>

<!-- p064-b001 -->
64                         geom_polygon_sample

<a id="p064-b002"></a>

<!-- p064-b002 -->
linemitre = 10,
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p064-b003"></a>

<!-- p064-b003 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p064-b004"></a>

<!-- p064-b004 -->
stat      The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     ...       fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p064-b005"></a>

<!-- p064-b005 -->
The statistical transformation to use on the data for this layer. When using a
               geom_*() function to construct a layer, the stat argument can be used to over-
               ride the default coupling between geoms and stats. The stat argument accepts
               the following:

<a id="p064-b006"></a>

<!-- p064-b006 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p064-b007"></a>

<!-- p064-b007 -->
• A string naming the stat. To give the stat as a string, strip the function name
                    of the stat_ prefix. For example, to use stat_count(), give the stat as
                    "count".

<a id="p064-b008"></a>

<!-- p064-b008 -->
• For more information and other ways to specify the stat, see the layer stat
                    documentation.

<a id="p064-b009"></a>

<!-- p064-b009 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p064-b010"></a>

<!-- p064-b010 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p064-b011"></a>

<!-- p064-b011 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p064-b012"></a>

<!-- p064-b012 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p064-b013"></a>

<!-- p064-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the
               position argument, or aesthetics that are required can not be passed through
               .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p064-b014"></a>

<!-- p064-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                    apply to the layer as a whole. For example, colour = "red" or linewidth

<a id="page-065"></a>

## PDF page 65

<a id="p065-b001"></a>

<!-- p065-b001 -->
geom_polygon_sample            65

<a id="p065-b002"></a>

<!-- p065-b002 -->
times                      = 3. The geom’s documentation has an Aesthetics section that lists the
seed                       available options. The ’required’ aesthetics cannot be passed on to the
rule                       params. Please note that while passing unmapped aesthetics as vectors is
                           technically possible, the order and required length is not guaranteed to be
lineend                    parallel to the input data.
linejoin                 • When constructing a layer using a stat_*() function, the ... argument
linemitre                  can be used to pass on parameters to the geom part of the layer. An example
na.rm                      of this is stat_density(geom = "area", outline.type = "both"). The
show.legend                geom’s documentation lists which parameters it can accept.
                         • Inversely, when constructing a layer using a geom_*() function, the ...
inherit.aes                argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
                           stat’s documentation lists which parameters it can accept.
                         • The key_glyph argument of layer() may also be passed on through ....
                           This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p065-b003"></a>

<!-- p065-b003 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="p065-b004"></a>

<!-- p065-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p065-b005"></a>

<!-- p065-b005 -->
Either "evenodd" or "winding". If polygons with holes are being drawn (us-
                      ing the subgroup aesthetic) this argument defines how the hole coordinates are
                      interpreted. See the examples in grid::pathGrob() for an explanation.

<a id="p065-b006"></a>

<!-- p065-b006 -->
Line end style (round, butt, square).

<a id="p065-b007"></a>

<!-- p065-b007 -->
Line join style (round, mitre, bevel).

<a id="p065-b008"></a>

<!-- p065-b008 -->
Line mitre limit (number greater than 1).

<a id="p065-b009"></a>

<!-- p065-b009 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p065-b010"></a>

<!-- p065-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p065-b011"></a>

<!-- p065-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p065-b012"></a>

<!-- p065-b012 -->
Value
     A ggplot2 layer

<a id="p065-b013"></a>

<!-- p065-b013 -->
Examples

<a id="p065-b014"></a>

<!-- p065-b014 -->
library(ggplot2)
      library(distributional)
      library(dplyr)

<a id="page-066"></a>

## PDF page 66

<a id="p066-b001"></a>

<!-- p066-b001 -->
66                                                                     geom_quantile_sample

<a id="p066-b002"></a>

<!-- p066-b002 -->
ids <- factor(c("1.1", "2.1", "1.2", "2.2", "1.3", "2.3"))

<a id="p066-b003"></a>

<!-- p066-b003 -->
values <- data.frame(
       id = ids,
       value = c(3, 3.1, 3.1, 3.2, 3.15, 3.5)

<a id="p066-b004"></a>

<!-- p066-b004 -->
)
    positions <- data.frame(

<a id="p066-b005"></a>

<!-- p066-b005 -->
id = rep(ids, each = 4),
       x = c(2, 1, 1.1, 2.2, 1, 0, 0.3, 1.1, 2.2, 1.1, 1.2, 2.5, 1.1, 0.3,

<a id="p066-b006"></a>

<!-- p066-b006 -->
0.5, 1.2, 2.5, 1.2, 1.3, 2.7, 1.2, 0.5, 0.6, 1.3),
       y = c(-0.5, 0, 1, 0.5, 0, 0.5, 1.5, 1, 0.5, 1, 2.1, 1.7, 1, 1.5,

<a id="p066-b007"></a>

<!-- p066-b007 -->
2.2, 2.1, 1.7, 2.1, 3.2, 2.8, 2.1, 2.2, 3.3, 3.2)
    )
    #' Currently we need to manually merge the two together
    datapoly <- merge(values, positions, by = c("id"))

<a id="p066-b008"></a>

<!-- p066-b008 -->
#' Make uncertain version of datapoly
    uncertain_datapoly <- datapoly |>

<a id="p066-b009"></a>

<!-- p066-b009 -->
mutate(x = dist_uniform(x-0.1, x + 0.1),
                 y = dist_uniform(y-0.1, y + 0.1),
                 value = dist_uniform(value-0.5, value + 0.5))

<a id="p066-b010"></a>

<!-- p066-b010 -->
p <- ggplot(datapoly, aes(x = x, y = y)) +
       geom_polygon(aes(fill = value, group = id))

<a id="p066-b011"></a>

<!-- p066-b011 -->
p

<a id="p066-b012"></a>

<!-- p066-b012 -->
q <- ggplot(uncertain_datapoly, aes(x = x, y = y)) +
       geom_polygon_sample(aes(fill = value, group = id), alpha=0.15)

<a id="p066-b013"></a>

<!-- p066-b013 -->
q

<a id="p066-b014"></a>

<!-- p066-b014 -->
geom_quantile_sample Quantile regression with uncertainty

<a id="p066-b015"></a>

<!-- p066-b015 -->
Description

<a id="p066-b016"></a>

<!-- p066-b016 -->
Identical to geom_quantile, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p066-b017"></a>

<!-- p066-b017 -->
Usage
     geom_quantile_sample(
        mapping = NULL,
        data = NULL,
        stat = "quantile_sample",
        position = "identity",
        ...,
        times = 10,

<a id="page-067"></a>

## PDF page 67

<a id="p067-b001"></a>

<!-- p067-b001 -->
geom_quantile_sample                 67

<a id="p067-b002"></a>

<!-- p067-b002 -->
seed = NULL,
   arrow = NULL,
   arrow.fill = NULL,
   lineend = "butt",
   linejoin = "round",
   linemitre = 10,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p067-b003"></a>

<!-- p067-b003 -->
stat_quantile_sample(        0.75),
   mapping = NULL,
   data = NULL,
   geom = "quantile",
   position = "identity",
   ...,
   seed = NULL,
   times = 10,
   quantiles = c(0.25, 0.5,
   formula = NULL,
   method = "rq",
   method.args = list(),
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE

<a id="p067-b004"></a>

<!-- p067-b004 -->
)

<a id="p067-b005"></a>

<!-- p067-b005 -->
Arguments             Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping          TRUE (the default), it is combined with the default mapping at the top level of
     data             the plot. You must supply mapping if there is no plot mapping.

<a id="p067-b006"></a>

<!-- p067-b006 -->
position         The data to be displayed in this layer. There are three options:
                      If NULL, the default, the data is inherited from the plot data as specified in the
                      call to ggplot().
                      A data.frame, or other object, will override the plot data. All objects will be
                      fortified to produce a data frame. See fortify() for which variables will be
                      created.
                      A function will be called with a single argument, the plot data. The return
                      value must be a data.frame, and will be used as the layer data. A function
                      can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p067-b007"></a>

<!-- p067-b007 -->
A position adjustment to use on the data for this layer. This can be used in
                      various ways, including to prevent overplotting and improving the display. The
                      position argument accepts the following:

<a id="p067-b008"></a>

<!-- p067-b008 -->
• The result of calling a position function, such as position_jitter(). This
                           method allows for passing extra arguments to the position.

<a id="page-068"></a>

## PDF page 68

<a id="p068-b001"></a>

<!-- p068-b001 -->
68                                                                                    geom_quantile_sample

<a id="p068-b002"></a>

<!-- p068-b002 -->
...             • A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
     times             position_jitter(), give the position as "jitter".
     seed
     arrow           • For more information and other ways to specify the position, see the layer
     arrow.fill        position documentation.
     lineend
     linejoin     Other arguments passed on to layer()’s params argument. These arguments
     linemitre    broadly fall into one of 4 categories below. Notably, further arguments to the
     na.rm        position argument, or aesthetics that are required can not be passed through
     show.legend  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p068-b003"></a>

<!-- p068-b003 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p068-b004"></a>

<!-- p068-b004 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p068-b005"></a>

<!-- p068-b005 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p068-b006"></a>

<!-- p068-b006 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p068-b007"></a>

<!-- p068-b007 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p068-b008"></a>

<!-- p068-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p068-b009"></a>

<!-- p068-b009 -->
Arrow specification, as created by grid::arrow().

<a id="p068-b010"></a>

<!-- p068-b010 -->
fill colour to use for the arrow head (if closed). NULL means use colour aes-
                  thetic.

<a id="p068-b011"></a>

<!-- p068-b011 -->
Line end style (round, butt, square).

<a id="p068-b012"></a>

<!-- p068-b012 -->
Line join style (round, mitre, bevel).

<a id="p068-b013"></a>

<!-- p068-b013 -->
Line mitre limit (number greater than 1).

<a id="p068-b014"></a>

<!-- p068-b014 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="p068-b015"></a>

<!-- p068-b015 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="page-069"></a>

## PDF page 69

<a id="p069-b001"></a>

<!-- p069-b001 -->
geom_raster_sample                                          69

<a id="p069-b002"></a>

<!-- p069-b002 -->
inherit.aes           If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
geom, stat            shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p069-b003"></a>

<!-- p069-b003 -->
quantiles             Use to override the default connection between geom_quantile() and stat_quantile().
formula               For more information about overriding these connections, see how the stat and
method                geom arguments work.
method.args
                      conditional quantiles of y to calculate and display

<a id="p069-b004"></a>

<!-- p069-b004 -->
formula relating y variables to x variables

<a id="p069-b005"></a>

<!-- p069-b005 -->
Quantile regression method to use. Available options are "rq" (for quantreg::rq())
                      and "rqss" (for quantreg::rqss()).

<a id="p069-b006"></a>

<!-- p069-b006 -->
List of additional arguments passed on to the modelling function defined by
                      method.

<a id="p069-b007"></a>

<!-- p069-b007 -->
Value
     A ggplot2 layer

<a id="p069-b008"></a>

<!-- p069-b008 -->
Examples

<a id="p069-b009"></a>

<!-- p069-b009 -->
library(ggplot2)
      # ggplot
      m <- ggplot(mpg, aes(displ, hwy)) +

<a id="p069-b010"></a>

<!-- p069-b010 -->
geom_point()
      # ggdibbler
      n <- ggplot(uncertain_mpg, aes(displ, hwy)) +

<a id="p069-b011"></a>

<!-- p069-b011 -->
geom_point_sample(alpha=0.3)
      # ggplot
      m + geom_quantile()
      # ggdibbler
      n + geom_quantile_sample(alpha=0.3)

<a id="p069-b012"></a>

<!-- p069-b012 -->
# ggplot
      m + geom_quantile(quantiles = 0.5)
      # ggdibbler
      n + geom_quantile_sample(quantiles = 0.5, alpha=0.3)

<a id="p069-b013"></a>

<!-- p069-b013 -->
geom_raster_sample Plot rectangles with uncertainty

<a id="p069-b014"></a>

<!-- p069-b014 -->
Description
     Identical to geom_tile and geom_rect, except that they will accept a distribution in place of any of
     the usual aesthetics.

<a id="page-070"></a>

## PDF page 70

<a id="p070-b001"></a>

<!-- p070-b001 -->
70                                    geom_raster_sample

<a id="p070-b002"></a>

<!-- p070-b002 -->
Usage

<a id="p070-b003"></a>

<!-- p070-b003 -->
geom_raster_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity_dodge",
        ...,
        times = 10,
        seed = NULL,
        interpolate = FALSE,
        hjust = 0.5,
        vjust = 0.5,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p070-b004"></a>

<!-- p070-b004 -->
)

<a id="p070-b005"></a>

<!-- p070-b005 -->
geom_rect_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        lineend = "butt",
        linejoin = "mitre",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p070-b006"></a>

<!-- p070-b006 -->
)

<a id="p070-b007"></a>

<!-- p070-b007 -->
geom_tile_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity_dodge",
        ...,
        times = 10,
        seed = NULL,
        lineend = "butt",
        linejoin = "mitre",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p070-b008"></a>

<!-- p070-b008 -->
)

<a id="page-071"></a>

## PDF page 71

<a id="p071-b001"></a>

<!-- p071-b001 -->
geom_raster_sample  71

<a id="p071-b002"></a>

<!-- p071-b002 -->
Arguments           Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping        TRUE (the default), it is combined with the default mapping at the top level of
     data           the plot. You must supply mapping if there is no plot mapping.

<a id="p071-b003"></a>

<!-- p071-b003 -->
stat           The data to be displayed in this layer. There are three options:
                    If NULL, the default, the data is inherited from the plot data as specified in the
     position       call to ggplot().
                    A data.frame, or other object, will override the plot data. All objects will be
     ...            fortified to produce a data frame. See fortify() for which variables will be
                    created.
                    A function will be called with a single argument, the plot data. The return
                    value must be a data.frame, and will be used as the layer data. A function
                    can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p071-b004"></a>

<!-- p071-b004 -->
The statistical transformation to use on the data for this layer. When using a
                    geom_*() function to construct a layer, the stat argument can be used to over-
                    ride the default coupling between geoms and stats. The stat argument accepts
                    the following:

<a id="p071-b005"></a>

<!-- p071-b005 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p071-b006"></a>

<!-- p071-b006 -->
• A string naming the stat. To give the stat as a string, strip the function name
                         of the stat_ prefix. For example, to use stat_count(), give the stat as
                         "count".

<a id="p071-b007"></a>

<!-- p071-b007 -->
• For more information and other ways to specify the stat, see the layer stat
                         documentation.

<a id="p071-b008"></a>

<!-- p071-b008 -->
A position adjustment to use on the data for this layer. This can be used in
                    various ways, including to prevent overplotting and improving the display. The
                    position argument accepts the following:

<a id="p071-b009"></a>

<!-- p071-b009 -->
• The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.

<a id="p071-b010"></a>

<!-- p071-b010 -->
• A string naming the position adjustment. To give the position as a string,
                         strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p071-b011"></a>

<!-- p071-b011 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="p071-b012"></a>

<!-- p071-b012 -->
Other arguments passed on to layer()’s params argument. These arguments
                    broadly fall into one of 4 categories below. Notably, further arguments to the
                    position argument, or aesthetics that are required can not be passed through
                    .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p071-b013"></a>

<!-- p071-b013 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                         apply to the layer as a whole. For example, colour = "red" or linewidth
                         = 3. The geom’s documentation has an Aesthetics section that lists the
                         available options. The ’required’ aesthetics cannot be passed on to the
                         params. Please note that while passing unmapped aesthetics as vectors is
                         technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.

<a id="page-072"></a>

## PDF page 72

<a id="p072-b001"></a>

<!-- p072-b001 -->
72                                                  geom_raster_sample

<a id="p072-b002"></a>

<!-- p072-b002 -->
times                • When constructing a layer using a stat_*() function, the ... argument
    seed                   can be used to pass on parameters to the geom part of the layer. An example
    interpolate            of this is stat_density(geom = "area", outline.type = "both"). The
    hjust, vjust           geom’s documentation lists which parameters it can accept.

<a id="p072-b003"></a>

<!-- p072-b003 -->
na.rm                • Inversely, when constructing a layer using a geom_*() function, the ...
    show.legend            argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
    inherit.aes            stat’s documentation lists which parameters it can accept.

<a id="p072-b004"></a>

<!-- p072-b004 -->
lineend              • The key_glyph argument of layer() may also be passed on through ....
    linejoin               This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p072-b005"></a>

<!-- p072-b005 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="p072-b006"></a>

<!-- p072-b006 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p072-b007"></a>

<!-- p072-b007 -->
If TRUE interpolate linearly, if FALSE (the default) don’t interpolate.

<a id="p072-b008"></a>

<!-- p072-b008 -->
horizontal and vertical justification of the grob. Each justification value should
                      be a number between 0 and 1. Defaults to 0.5 for both, centering each pixel over
                      its data location.

<a id="p072-b009"></a>

<!-- p072-b009 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p072-b010"></a>

<!-- p072-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p072-b011"></a>

<!-- p072-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p072-b012"></a>

<!-- p072-b012 -->
Line end style (round, butt, square).

<a id="p072-b013"></a>

<!-- p072-b013 -->
Line join style (round, mitre, bevel).

<a id="p072-b014"></a>

<!-- p072-b014 -->
Value
     A ggplot2 layer

<a id="p072-b015"></a>

<!-- p072-b015 -->
Examples

<a id="p072-b016"></a>

<!-- p072-b016 -->
library(ggplot2)
      library(distributional)
      library(dplyr)

<a id="p072-b017"></a>

<!-- p072-b017 -->
# Rasters
      #ggplot
      ggplot(faithfuld, aes(waiting, eruptions)) +

<a id="p072-b018"></a>

<!-- p072-b018 -->
geom_raster(aes(fill = density))
      #ggdibbler

<a id="page-073"></a>

## PDF page 73

<a id="p073-b001"></a>

<!-- p073-b001 -->
geom_raster_sample                                                   73

<a id="p073-b002"></a>

<!-- p073-b002 -->
ggplot(uncertain_faithfuld, aes(waiting, eruptions)) +
   geom_raster_sample(aes(fill = density))

<a id="p073-b003"></a>

<!-- p073-b003 -->
# Justification controls where the cells are anchored
df <- expand.grid(x = 0:5, y = 0:5)
set.seed(1)
df$z <- runif(nrow(df))
uncertain_df <- df |>

<a id="p073-b004"></a>

<!-- p073-b004 -->
group_by(x,y) |>
   mutate(z = dist_normal(z, runif(1, 0, 0.1))) |>
   ungroup()

<a id="p073-b005"></a>

<!-- p073-b005 -->
# default is compatible with geom_tile()
# ggplot
ggplot(df, aes(x, y, fill = z)) +

<a id="p073-b006"></a>

<!-- p073-b006 -->
geom_raster()
#ggdibbler
ggplot(uncertain_df, aes(x, y, fill = z)) +

<a id="p073-b007"></a>

<!-- p073-b007 -->
geom_raster_sample()

<a id="p073-b008"></a>

<!-- p073-b008 -->
# If you want to draw arbitrary rectangles,
# use geom_tile_sample() or geom_rect_sample()
tile_df <- data.frame(

<a id="p073-b009"></a>

<!-- p073-b009 -->
x = rep(c(2, 5, 7, 9, 12), 2),
   y = rep(c(1, 2), each = 5),
   z = factor(rep(1:5, each = 2)),
   w = rep(diff(c(0, 4, 6, 8, 10, 14)), 2)
)
# most likely case that only colour is random
uncertain_tile_df <- tile_df
uncertain_tile_df$z <- dist_transformed((1 + dist_binomial(rep(1:5,
   each = 2), 0.5)), factor, as.numeric)

<a id="p073-b010"></a>

<!-- p073-b010 -->
# ggplot
ggplot(tile_df, aes(x, y)) +

<a id="p073-b011"></a>

<!-- p073-b011 -->
geom_tile(aes(fill = z), colour = "grey50")
# ggdibbler
ggplot(uncertain_tile_df, aes(x, y)) +

<a id="p073-b012"></a>

<!-- p073-b012 -->
geom_tile_sample(aes(fill = z), position="identity_dodge") +
   geom_tile(fill = NA, colour = "grey50", linewidth=1) +
   labs(fill = "z")

<a id="p073-b013"></a>

<!-- p073-b013 -->
# Rectangles
rect_df <- tile_df |>

<a id="p073-b014"></a>

<!-- p073-b014 -->
mutate(xmin = x - w / 2,
             xmax = x + w / 2,
             ymin = y,
             ymax = y + 1)

<a id="p073-b015"></a>

<!-- p073-b015 -->
uncertain_rect <- rect_df|>
   mutate(xmin = dist_normal(xmin, 0.5),
             xmax = dist_normal(xmax, 0.5),
             ymin = dist_normal(ymin, 0.5),

<a id="page-074"></a>

## PDF page 74

<a id="p074-b001"></a>

<!-- p074-b001 -->
74  geom_ribbon_sample

<a id="p074-b002"></a>

<!-- p074-b002 -->
ymax = dist_normal(ymax, 0.5))

<a id="p074-b003"></a>

<!-- p074-b003 -->
# ggplot
    ggplot(data = rect_df,

<a id="p074-b004"></a>

<!-- p074-b004 -->
aes(xmin= xmin, xmax = xmax, ymin = ymin, ymax = ymax)) +
       geom_rect(aes(fill = z), colour = "grey50")
    # ggdibbler
    ggplot(data = uncertain_rect,

<a id="p074-b005"></a>

<!-- p074-b005 -->
aes(xmin= xmin, xmax = xmax, ymin = ymin, ymax = ymax, f = z)) +
       geom_rect_sample(aes(fill = as.factor(after_stat(f))),

<a id="p074-b006"></a>

<!-- p074-b006 -->
colour = "grey50", alpha=0.2) +
       labs(fill = "z")

<a id="p074-b007"></a>

<!-- p074-b007 -->
geom_ribbon_sample Ribbons and area plots with uncertainty

<a id="p074-b008"></a>

<!-- p074-b008 -->
Description

<a id="p074-b009"></a>

<!-- p074-b009 -->
Identical to geom_ribbon and geom_area, except that it will accept a distribution in place of any of
     the usual aesthetics.

<a id="p074-b010"></a>

<!-- p074-b010 -->
Usage

<a id="p074-b011"></a>

<!-- p074-b011 -->
geom_ribbon_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        seed = NULL,
        times = 10,
        lineend = "butt",
        linejoin = "round",
        linemitre = 10,
        outline.type = "both",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p074-b012"></a>

<!-- p074-b012 -->
)

<a id="p074-b013"></a>

<!-- p074-b013 -->
geom_area_sample(
        mapping = NULL,
        data = NULL,
        stat = "align_sample",
        position = "stack_identity",
        ...,
        times = 10,
        seed = NULL,

<a id="page-075"></a>

## PDF page 75

<a id="p075-b001"></a>

<!-- p075-b001 -->
geom_ribbon_sample          75

<a id="p075-b002"></a>

<!-- p075-b002 -->
orientation = NA,
   outline.type = "upper",
   lineend = "butt",
   linejoin = "round",
   linemitre = 10,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p075-b003"></a>

<!-- p075-b003 -->
stat_align_sample(
   mapping = NULL,
   data = NULL,
   geom = "area",
   position = "identity",
   ...,
   times = 10,
   seed = NULL,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE

<a id="p075-b004"></a>

<!-- p075-b004 -->
)

<a id="p075-b005"></a>

<!-- p075-b005 -->
Arguments           Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping        TRUE (the default), it is combined with the default mapping at the top level of
     data           the plot. You must supply mapping if there is no plot mapping.

<a id="p075-b006"></a>

<!-- p075-b006 -->
stat           The data to be displayed in this layer. There are three options:
                    If NULL, the default, the data is inherited from the plot data as specified in the
                    call to ggplot().
                    A data.frame, or other object, will override the plot data. All objects will be
                    fortified to produce a data frame. See fortify() for which variables will be
                    created.
                    A function will be called with a single argument, the plot data. The return
                    value must be a data.frame, and will be used as the layer data. A function
                    can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p075-b007"></a>

<!-- p075-b007 -->
The statistical transformation to use on the data for this layer. When using a
                    geom_*() function to construct a layer, the stat argument can be used to over-
                    ride the default coupling between geoms and stats. The stat argument accepts
                    the following:

<a id="p075-b008"></a>

<!-- p075-b008 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p075-b009"></a>

<!-- p075-b009 -->
• A string naming the stat. To give the stat as a string, strip the function name
                         of the stat_ prefix. For example, to use stat_count(), give the stat as
                         "count".

<a id="p075-b010"></a>

<!-- p075-b010 -->
• For more information and other ways to specify the stat, see the layer stat
                         documentation.

<a id="page-076"></a>

## PDF page 76

<a id="p076-b001"></a>

<!-- p076-b001 -->
76                geom_ribbon_sample

<a id="p076-b002"></a>

<!-- p076-b002 -->
position      A position adjustment to use on the data for this layer. This can be used in
                  various ways, including to prevent overplotting and improving the display. The
    ...           position argument accepts the following:

<a id="p076-b003"></a>

<!-- p076-b003 -->
seed             • The result of calling a position function, such as position_jitter(). This
    times              method allows for passing extra arguments to the position.
    lineend
    linejoin         • A string naming the position adjustment. To give the position as a string,
    linemitre          strip the function name of the position_ prefix. For example, to use
    outline.type       position_jitter(), give the position as "jitter".
    na.rm
                     • For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p076-b004"></a>

<!-- p076-b004 -->
Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p076-b005"></a>

<!-- p076-b005 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p076-b006"></a>

<!-- p076-b006 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p076-b007"></a>

<!-- p076-b007 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p076-b008"></a>

<!-- p076-b008 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p076-b009"></a>

<!-- p076-b009 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p076-b010"></a>

<!-- p076-b010 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p076-b011"></a>

<!-- p076-b011 -->
Line end style (round, butt, square).

<a id="p076-b012"></a>

<!-- p076-b012 -->
Line join style (round, mitre, bevel).

<a id="p076-b013"></a>

<!-- p076-b013 -->
Line mitre limit (number greater than 1).

<a id="p076-b014"></a>

<!-- p076-b014 -->
Type of the outline of the area; "both" draws both the upper and lower lines,
                  "upper"/"lower" draws the respective lines only. "full" draws a closed poly-
                  gon around the area.

<a id="p076-b015"></a>

<!-- p076-b015 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="page-077"></a>

## PDF page 77

<a id="p077-b001"></a>

<!-- p077-b001 -->
geom_ribbon_sample                                                         77

<a id="p077-b002"></a>

<!-- p077-b002 -->
show.legend           logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
inherit.aes           can also be a named logical vector to finely select the aesthetics to display. To
orientation           include legend keys for all levels, even when no data exists, use TRUE. If NA, all
geom                  levels are shown in legend, but unobserved levels are omitted.

<a id="p077-b003"></a>

<!-- p077-b003 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p077-b004"></a>

<!-- p077-b004 -->
The orientation of the layer. The default (NA) automatically determines the ori-
                      entation from the aesthetic mapping. In the rare event that this fails it can be
                      given explicitly by setting orientation to either "x" or "y". See the Orienta-
                      tion section for more detail.

<a id="p077-b005"></a>

<!-- p077-b005 -->
The geometric object to use to display the data for this layer. When using a
                      stat_*() function to construct a layer, the geom argument can be used to over-
                      ride the default coupling between stats and geoms. The geom argument accepts
                      the following:

<a id="p077-b006"></a>

<!-- p077-b006 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p077-b007"></a>

<!-- p077-b007 -->
• A string naming the geom. To give the geom as a string, strip the function
                           name of the geom_ prefix. For example, to use geom_point(), give the
                           geom as "point".

<a id="p077-b008"></a>

<!-- p077-b008 -->
• For more information and other ways to specify the geom, see the layer
                           geom documentation.

<a id="p077-b009"></a>

<!-- p077-b009 -->
Value
     A ggplot2 layer

<a id="p077-b010"></a>

<!-- p077-b010 -->
Examples

<a id="p077-b011"></a>

<!-- p077-b011 -->
library(distributional)
      library(dplyr)
      library(ggplot2)

<a id="p077-b012"></a>

<!-- p077-b012 -->
# Generate data
      huron <- data.frame(year = 1875:1972, level = as.vector(LakeHuron))
      uncertain_huron <- huron |>

<a id="p077-b013"></a>

<!-- p077-b013 -->
group_by(year) |>
         mutate(level = dist_normal(level, runif(1,0,2)))

<a id="p077-b014"></a>

<!-- p077-b014 -->
# ggplot
      h <- ggplot(huron, aes(year))
      # ggdibbler
      q <- ggplot(uncertain_huron, aes(year))

<a id="p077-b015"></a>

<!-- p077-b015 -->
# ggplot
      h + geom_ribbon(aes(ymin=0, ymax=level))
      # ggdibbler
      q + geom_ribbon_sample(aes(ymin=0, ymax=level), alpha=0.15)

<a id="page-078"></a>

## PDF page 78

<a id="p078-b001"></a>

<!-- p078-b001 -->
78                                                       geom_rug_sample

<a id="p078-b002"></a>

<!-- p078-b002 -->
# Add aesthetic mappings
    h + # ggplot

<a id="p078-b003"></a>

<!-- p078-b003 -->
geom_ribbon(aes(ymin = level - 1, ymax = level + 1), fill = "grey70") +
       geom_line(aes(y = level))
    q + # ggdibbler
       geom_ribbon_sample(aes(ymin = level - 1, ymax = level + 1),

<a id="p078-b004"></a>

<!-- p078-b004 -->
fill = "grey70", seed=4, alpha=0.15) +
       geom_line_sample(aes(y = level), seed=4, alpha=0.15)

<a id="p078-b005"></a>

<!-- p078-b005 -->
df <- data.frame(
       g = c("a", "a", "a", "b", "b", "b"),
       x = c(1, 3, 5, 2, 4, 6),
       y = c(2, 5, 1, 3, 6, 7)

<a id="p078-b006"></a>

<!-- p078-b006 -->
)

<a id="p078-b007"></a>

<!-- p078-b007 -->
uncertain_df <- df |>
       mutate(x = dist_normal(x, 0.8),
                 y = dist_normal(y, 0.8))

<a id="p078-b008"></a>

<!-- p078-b008 -->
# ggplot
    ggplot(df, aes(x, y, fill = g)) +

<a id="p078-b009"></a>

<!-- p078-b009 -->
geom_area() +
       facet_grid(g ~ .)
    # ggdibbler
    ggplot(uncertain_df, aes(x, y, fill = g)) +
       geom_area_sample(seed=100, alpha=0.15) +
       geom_point_sample(seed=100) +
       facet_grid(g ~ .)

<a id="p078-b010"></a>

<!-- p078-b010 -->
geom_rug_sample  Uncertain Rug plots in the margins

<a id="p078-b011"></a>

<!-- p078-b011 -->
Description

<a id="p078-b012"></a>

<!-- p078-b012 -->
Identical to geom_rug, except that it will accept a distribution in place of any of the usual aesthetics.

<a id="p078-b013"></a>

<!-- p078-b013 -->
Usage

<a id="p078-b014"></a>

<!-- p078-b014 -->
geom_rug_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        lineend = "butt",
        sides = "bl",
        outside = FALSE,

<a id="page-079"></a>

## PDF page 79

<a id="p079-b001"></a>

<!-- p079-b001 -->
geom_rug_sample                 79

<a id="p079-b002"></a>

<!-- p079-b002 -->
length = unit(0.03, "npc"),
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p079-b003"></a>

<!-- p079-b003 -->
Arguments        Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping     TRUE (the default), it is combined with the default mapping at the top level of
     data        the plot. You must supply mapping if there is no plot mapping.

<a id="p079-b004"></a>

<!-- p079-b004 -->
stat        The data to be displayed in this layer. There are three options:
                 If NULL, the default, the data is inherited from the plot data as specified in the
     position    call to ggplot().
                 A data.frame, or other object, will override the plot data. All objects will be
     ...         fortified to produce a data frame. See fortify() for which variables will be
                 created.
                 A function will be called with a single argument, the plot data. The return
                 value must be a data.frame, and will be used as the layer data. A function
                 can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p079-b005"></a>

<!-- p079-b005 -->
The statistical transformation to use on the data for this layer. When using a
                 geom_*() function to construct a layer, the stat argument can be used to over-
                 ride the default coupling between geoms and stats. The stat argument accepts
                 the following:

<a id="p079-b006"></a>

<!-- p079-b006 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p079-b007"></a>

<!-- p079-b007 -->
• A string naming the stat. To give the stat as a string, strip the function name
                      of the stat_ prefix. For example, to use stat_count(), give the stat as
                      "count".

<a id="p079-b008"></a>

<!-- p079-b008 -->
• For more information and other ways to specify the stat, see the layer stat
                      documentation.

<a id="p079-b009"></a>

<!-- p079-b009 -->
A position adjustment to use on the data for this layer. This can be used in
                 various ways, including to prevent overplotting and improving the display. The
                 position argument accepts the following:

<a id="p079-b010"></a>

<!-- p079-b010 -->
• The result of calling a position function, such as position_jitter(). This
                      method allows for passing extra arguments to the position.

<a id="p079-b011"></a>

<!-- p079-b011 -->
• A string naming the position adjustment. To give the position as a string,
                      strip the function name of the position_ prefix. For example, to use
                      position_jitter(), give the position as "jitter".

<a id="p079-b012"></a>

<!-- p079-b012 -->
• For more information and other ways to specify the position, see the layer
                      position documentation.

<a id="p079-b013"></a>

<!-- p079-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
                 broadly fall into one of 4 categories below. Notably, further arguments to the
                 position argument, or aesthetics that are required can not be passed through
                 .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p079-b014"></a>

<!-- p079-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                      apply to the layer as a whole. For example, colour = "red" or linewidth

<a id="page-080"></a>

## PDF page 80

<a id="p080-b001"></a>

<!-- p080-b001 -->
80                                                                                             geom_rug_sample

<a id="p080-b002"></a>

<!-- p080-b002 -->
times                 = 3. The geom’s documentation has an Aesthetics section that lists the
     seed                  available options. The ’required’ aesthetics cannot be passed on to the
     lineend               params. Please note that while passing unmapped aesthetics as vectors is
     sides                 technically possible, the order and required length is not guaranteed to be
     outside               parallel to the input data.
     length              • When constructing a layer using a stat_*() function, the ... argument
     na.rm                 can be used to pass on parameters to the geom part of the layer. An example
     show.legend           of this is stat_density(geom = "area", outline.type = "both"). The
     inherit.aes           geom’s documentation lists which parameters it can accept.
                         • Inversely, when constructing a layer using a geom_*() function, the ...
                           argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
                           stat’s documentation lists which parameters it can accept.
                         • The key_glyph argument of layer() may also be passed on through ....
                           This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p080-b003"></a>

<!-- p080-b003 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="p080-b004"></a>

<!-- p080-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p080-b005"></a>

<!-- p080-b005 -->
Line end style (round, butt, square).

<a id="p080-b006"></a>

<!-- p080-b006 -->
A string that controls which sides of the plot the rugs appear on. It can be set to
                      a string containing any of "trbl", for top, right, bottom, and left.

<a id="p080-b007"></a>

<!-- p080-b007 -->
logical that controls whether to move the rug tassels outside of the plot area.
                      Default is off (FALSE). You will also need to use coord_cartesian(clip =
                      "off"). When set to TRUE, also consider changing the sides argument to "tr".
                      See examples.

<a id="p080-b008"></a>

<!-- p080-b008 -->
A grid::unit() object that sets the length of the rug lines. Use scale expansion
                      to avoid overplotting of data.

<a id="p080-b009"></a>

<!-- p080-b009 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p080-b010"></a>

<!-- p080-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p080-b011"></a>

<!-- p080-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p080-b012"></a>

<!-- p080-b012 -->
Value
     A ggplot2 layer

<a id="page-081"></a>

## PDF page 81

<a id="p081-b001"></a>

<!-- p081-b001 -->
geom_sf_sample                                           81

<a id="p081-b002"></a>

<!-- p081-b002 -->
Examples

<a id="p081-b003"></a>

<!-- p081-b003 -->
library(ggplot2)

<a id="p081-b004"></a>

<!-- p081-b004 -->
# ggplot
      p <- ggplot(mtcars, aes(wt, mpg)) +

<a id="p081-b005"></a>

<!-- p081-b005 -->
geom_point()
      # ggdibbler
      q <- ggplot(uncertain_mtcars, aes(wt, mpg)) +

<a id="p081-b006"></a>

<!-- p081-b006 -->
geom_point_sample(seed=4)

<a id="p081-b007"></a>

<!-- p081-b007 -->
p + geom_rug() #ggplot
      q + geom_rug_sample(seed=4, alpha=0.5) #ggdibbler

<a id="p081-b008"></a>

<!-- p081-b008 -->
geom_sf_sample  Visualise Sf Objects with Uncertainty

<a id="p081-b009"></a>

<!-- p081-b009 -->
Description

<a id="p081-b010"></a>

<!-- p081-b010 -->
Identical to geom_sf, except that the fill for each area will be a distribution. This function will
     replace the fill area with a grid, where each cell is filled with an outcome from the fill distribution.

<a id="p081-b011"></a>

<!-- p081-b011 -->
Usage

<a id="p081-b012"></a>

<!-- p081-b012 -->
geom_sf_sample(
        mapping = aes(),
        data = NULL,
        position = "subdivide",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE,
        times = 10,
        seed = NULL,
        n = deprecated(),
        ...

<a id="p081-b013"></a>

<!-- p081-b013 -->
)

<a id="p081-b014"></a>

<!-- p081-b014 -->
Arguments       Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping    TRUE (the default), it is combined with the default mapping at the top level of
                the plot. You must supply mapping if there is no plot mapping.
     data
                The data to be displayed in this layer. There are three options:
                If NULL, the default, the data is inherited from the plot data as specified in the
                call to ggplot().
                A data.frame, or other object, will override the plot data. All objects will be
                fortified to produce a data frame. See fortify() for which variables will be
                created.

<a id="page-082"></a>

## PDF page 82

<a id="p082-b001"></a>

<!-- p082-b001 -->
82                                                                                           geom_sf_sample

<a id="p082-b002"></a>

<!-- p082-b002 -->
position     A function will be called with a single argument, the plot data. The return
                  value must be a data.frame, and will be used as the layer data. A function
     na.rm        can be created from a formula (e.g. ~ head(.x, 10)).
     show.legend
     inherit.aes  A position adjustment to use on the data for this layer. This can be used in
     times        various ways, including to prevent overplotting and improving the display. The
     seed         position argument accepts the following:
     n
     ...             • The result of calling a position function, such as position_jitter(). This
                       method allows for passing extra arguments to the position.

<a id="p082-b003"></a>

<!-- p082-b003 -->
• A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
                       position_jitter(), give the position as "jitter".

<a id="p082-b004"></a>

<!-- p082-b004 -->
• For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p082-b005"></a>

<!-- p082-b005 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.
                  logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes.

<a id="p082-b006"></a>

<!-- p082-b006 -->
You can also set this to one of "polygon", "line", and "point" to override the
                  default legend.
                  If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p082-b007"></a>

<!-- p082-b007 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p082-b008"></a>

<!-- p082-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p082-b009"></a>

<!-- p082-b009 -->
Deprecated in favour of times.
                  Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p082-b010"></a>

<!-- p082-b010 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p082-b011"></a>

<!-- p082-b011 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p082-b012"></a>

<!-- p082-b012 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="page-083"></a>

## PDF page 83

<a id="p083-b001"></a>

<!-- p083-b001 -->
geom_smooth_sample                                                                  83

<a id="p083-b002"></a>

<!-- p083-b002 -->
• The key_glyph argument of layer() may also be passed on through ....
                      This can be one of the functions described as key glyphs, to change the
                      display of the layer in the legend.

<a id="p083-b003"></a>

<!-- p083-b003 -->
Value
     A ggplot2 geom representing a sf_sample which can be added to a ggplot object

<a id="p083-b004"></a>

<!-- p083-b004 -->
Examples

<a id="p083-b005"></a>

<!-- p083-b005 -->
# In it's most basic form, the geom will make a subdivision
      library(ggplot2)
      library(dplyr)
      library(sf)
      basic_data <- toy_temp_dist |>

<a id="p083-b006"></a>

<!-- p083-b006 -->
filter(county_name %in% c("Pottawattamie County", "Mills County", "Cass County"))
      basic_data |>

<a id="p083-b007"></a>

<!-- p083-b007 -->
ggplot() +
         geom_sf_sample(times=100, linewidth=0,

<a id="p083-b008"></a>

<!-- p083-b008 -->
aes(geometry = county_geometry, fill=temp_dist))
      # The original borders of the sf object can be hard to see,

<a id="p083-b009"></a>

<!-- p083-b009 -->
# so layering the original geometry on top can help to see the original boundaries
      basic_data |>

<a id="p083-b010"></a>

<!-- p083-b010 -->
ggplot() +
        geom_sf_sample(aes(geometry = county_geometry, fill=temp_dist), linewidth=0, times=100) +
         geom_sf(aes(geometry=county_geometry), fill=NA, linewidth=1)

<a id="p083-b011"></a>

<!-- p083-b011 -->
geom_smooth_sample Uncertain Smooth

<a id="p083-b012"></a>

<!-- p083-b012 -->
Description

<a id="p083-b013"></a>

<!-- p083-b013 -->
Identical to geom_smooth, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p083-b014"></a>

<!-- p083-b014 -->
Usage

<a id="p083-b015"></a>

<!-- p083-b015 -->
geom_smooth_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        stat = "smooth_sample",
        position = "identity",
        ...,
        method = NULL,
        formula = NULL,
        se = TRUE,
        na.rm = FALSE,

<a id="page-084"></a>

## PDF page 84

<a id="p084-b001"></a>

<!-- p084-b001 -->
84                             geom_smooth_sample

<a id="p084-b002"></a>

<!-- p084-b002 -->
orientation = NA,
       show.legend = NA,
       inherit.aes = TRUE
    )

<a id="p084-b003"></a>

<!-- p084-b003 -->
stat_smooth_sample(
       mapping = NULL,
       data = NULL,
       geom = "smooth",
       position = "identity",
       ...,
       times = 10,
       seed = NULL,
       method = NULL,
       formula = NULL,
       se = TRUE,
       n = 80,
       span = 0.75,
       fullrange = FALSE,
       xseq = NULL,
       level = 0.95,
       method.args = list(),
       na.rm = FALSE,
       show.legend = NA,
       inherit.aes = TRUE

<a id="p084-b004"></a>

<!-- p084-b004 -->
)

<a id="p084-b005"></a>

<!-- p084-b005 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p084-b006"></a>

<!-- p084-b006 -->
times     The data to be displayed in this layer. There are three options:
     seed      If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
               fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p084-b007"></a>

<!-- p084-b007 -->
A parameter used to control the number of values sampled from each distribu-
               tion.

<a id="p084-b008"></a>

<!-- p084-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
               multiple layers.

<a id="p084-b009"></a>

<!-- p084-b009 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="page-085"></a>

## PDF page 85

<a id="p085-b001"></a>

<!-- p085-b001 -->
geom_smooth_sample  85

<a id="p085-b002"></a>

<!-- p085-b002 -->
...                    • The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.
method
formula                • A string naming the position adjustment. To give the position as a string,
se                       strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p085-b003"></a>

<!-- p085-b003 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="p085-b004"></a>

<!-- p085-b004 -->
Other arguments passed on to layer()’s params argument. These arguments
                    broadly fall into one of 4 categories below. Notably, further arguments to the
                    position argument, or aesthetics that are required can not be passed through
                    .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p085-b005"></a>

<!-- p085-b005 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                         apply to the layer as a whole. For example, colour = "red" or linewidth
                         = 3. The geom’s documentation has an Aesthetics section that lists the
                         available options. The ’required’ aesthetics cannot be passed on to the
                         params. Please note that while passing unmapped aesthetics as vectors is
                         technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.

<a id="p085-b006"></a>

<!-- p085-b006 -->
• When constructing a layer using a stat_*() function, the ... argument
                         can be used to pass on parameters to the geom part of the layer. An example
                         of this is stat_density(geom = "area", outline.type = "both"). The
                         geom’s documentation lists which parameters it can accept.

<a id="p085-b007"></a>

<!-- p085-b007 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                         argument can be used to pass on parameters to the stat part of the layer.
                         An example of this is geom_area(stat = "density", adjust = 0.5). The
                         stat’s documentation lists which parameters it can accept.

<a id="p085-b008"></a>

<!-- p085-b008 -->
• The key_glyph argument of layer() may also be passed on through ....
                         This can be one of the functions described as key glyphs, to change the
                         display of the layer in the legend.

<a id="p085-b009"></a>

<!-- p085-b009 -->
Smoothing method (function) to use, accepts either NULL or a character vector,
                    e.g. "lm", "glm", "gam", "loess" or a function, e.g. MASS::rlm or mgcv::gam,
                    stats::lm, or stats::loess. "auto" is also accepted for backwards compat-
                    ibility. It is equivalent to NULL.
                    For method = NULL the smoothing method is chosen based on the size of the
                    largest group (across all panels). stats::loess() is used for less than 1,000
                    observations; otherwise mgcv::gam() is used with formula = y ~ s(x, bs = "cs")
                    with method = "REML". Somewhat anecdotally, loess gives a better appearance,
                    but is O(N 2) in memory, so does not work for larger datasets.
                    If you have fewer than 1,000 observations but want to use the same gam() model
                    that method = NULL would use, then set method = "gam", formula = y ~ s(x, bs = "cs").

<a id="p085-b010"></a>

<!-- p085-b010 -->
Formula to use in smoothing function, eg. y ~ x, y ~ poly(x, 2), y ~ log(x).
                    NULL by default, in which case method = NULL implies formula = y ~ x when
                    there are fewer than 1,000 observations and formula = y ~ s(x, bs = "cs") oth-
                    erwise.

<a id="p085-b011"></a>

<!-- p085-b011 -->
Display confidence band around smooth? (TRUE by default, see level to con-
                    trol.)

<a id="page-086"></a>

## PDF page 86

<a id="p086-b001"></a>

<!-- p086-b001 -->
86                                                            geom_smooth_sample

<a id="p086-b002"></a>

<!-- p086-b002 -->
na.rm             If FALSE, the default, missing values are removed with a warning. If TRUE,
    orientation       missing values are silently removed.

<a id="p086-b003"></a>

<!-- p086-b003 -->
show.legend       The orientation of the layer. The default (NA) automatically determines the ori-
                      entation from the aesthetic mapping. In the rare event that this fails it can be
    inherit.aes       given explicitly by setting orientation to either "x" or "y". See the Orienta-
    geom, stat        tion section for more detail.
    n
    span              logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
    fullrange         can also be a named logical vector to finely select the aesthetics to display. To
    xseq              include legend keys for all levels, even when no data exists, use TRUE. If NA, all
    level             levels are shown in legend, but unobserved levels are omitted.
    method.args
                      If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p086-b004"></a>

<!-- p086-b004 -->
Use to override the default connection between geom_smooth() and stat_smooth().
                      For more information about overriding these connections, see how the stat and
                      geom arguments work.

<a id="p086-b005"></a>

<!-- p086-b005 -->
Number of points at which to evaluate smoother.

<a id="p086-b006"></a>

<!-- p086-b006 -->
Controls the amount of smoothing for the default loess smoother. Smaller num-
                      bers produce wigglier lines, larger numbers produce smoother lines. Only used
                      with loess, i.e. when method = "loess", or when method = NULL (the default)
                      and there are fewer than 1,000 observations.

<a id="p086-b007"></a>

<!-- p086-b007 -->
If TRUE, the smoothing line gets expanded to the range of the plot, potentially be-
                      yond the data. This does not extend the line into any additional padding created
                      by expansion.

<a id="p086-b008"></a>

<!-- p086-b008 -->
A numeric vector of values at which the smoother is evaluated. When NULL
                      (default), xseq is internally evaluated as a sequence of n equally spaced points
                      for continuous data.

<a id="p086-b009"></a>

<!-- p086-b009 -->
Level of confidence band to use (0.95 by default).

<a id="p086-b010"></a>

<!-- p086-b010 -->
List of additional arguments passed on to the modelling function defined by
                      method.

<a id="p086-b011"></a>

<!-- p086-b011 -->
Value
     A ggplot2 layer

<a id="p086-b012"></a>

<!-- p086-b012 -->
Examples

<a id="p086-b013"></a>

<!-- p086-b013 -->
library(ggplot2)
      # ggplot
      ggplot(mpg, aes(displ, hwy)) +

<a id="p086-b014"></a>

<!-- p086-b014 -->
geom_point() +
         geom_smooth()

<a id="p086-b015"></a>

<!-- p086-b015 -->
# ggdibbbler
      ggplot(uncertain_mpg, aes(displ, hwy)) +

<a id="p086-b016"></a>

<!-- p086-b016 -->
geom_point_sample(alpha=0.5, size=0.2, seed = 22) +

<a id="page-087"></a>

## PDF page 87

<a id="p087-b001"></a>

<!-- p087-b001 -->
geom_spoke_sample                                                                         87

<a id="p087-b002"></a>

<!-- p087-b002 -->
geom_smooth_sample(linewidth=0.2, alpha=0.1, seed = 22)

<a id="p087-b003"></a>

<!-- p087-b003 -->
# Smooths are automatically fit to each group (defined by  categorical
# aesthetics or the group aesthetic) and for each facet.
# ggplot
ggplot(mpg, aes(displ, hwy, colour = class)) +

<a id="p087-b004"></a>

<!-- p087-b004 -->
geom_point() +
   geom_smooth(se = FALSE, method = lm)
# ggdibbler
ggplot(uncertain_mpg, aes(displ, hwy, colour = class)) +
   geom_point_sample(alpha=0.5, size=0.2, seed = 22) +
   geom_smooth_sample(linewidth=0.2, alpha=0.1,

<a id="p087-b005"></a>

<!-- p087-b005 -->
se = FALSE, method = lm, seed = 22)

<a id="p087-b006"></a>

<!-- p087-b006 -->
geom_spoke_sample  Line segments parameterised by location, direction and distance, with
                   uncertainty

<a id="p087-b007"></a>

<!-- p087-b007 -->
Description

<a id="p087-b008"></a>

<!-- p087-b008 -->
Identical to geom_spoke except that it will accept a distribution in place of any of the usual aesthet-
     ics.

<a id="p087-b009"></a>

<!-- p087-b009 -->
Usage

<a id="p087-b010"></a>

<!-- p087-b010 -->
geom_spoke_sample(
        mapping = NULL,
        data = NULL,
        stat = "identity_sample",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        arrow = NULL,
        arrow.fill = NULL,
        lineend = "butt",
        linejoin = "round",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p087-b011"></a>

<!-- p087-b011 -->
)

<a id="p087-b012"></a>

<!-- p087-b012 -->
Arguments          Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping       TRUE (the default), it is combined with the default mapping at the top level of
                   the plot. You must supply mapping if there is no plot mapping.

<a id="page-088"></a>

## PDF page 88

<a id="p088-b001"></a>

<!-- p088-b001 -->
88                                                                                   geom_spoke_sample
     data
     stat      The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     ...       fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p088-b002"></a>

<!-- p088-b002 -->
The statistical transformation to use on the data for this layer. When using a
               geom_*() function to construct a layer, the stat argument can be used to over-
               ride the default coupling between geoms and stats. The stat argument accepts
               the following:

<a id="p088-b003"></a>

<!-- p088-b003 -->
• A Stat ggproto subclass, for example StatCount.

<a id="p088-b004"></a>

<!-- p088-b004 -->
• A string naming the stat. To give the stat as a string, strip the function name
                    of the stat_ prefix. For example, to use stat_count(), give the stat as
                    "count".

<a id="p088-b005"></a>

<!-- p088-b005 -->
• For more information and other ways to specify the stat, see the layer stat
                    documentation.

<a id="p088-b006"></a>

<!-- p088-b006 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p088-b007"></a>

<!-- p088-b007 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p088-b008"></a>

<!-- p088-b008 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p088-b009"></a>

<!-- p088-b009 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p088-b010"></a>

<!-- p088-b010 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the
               position argument, or aesthetics that are required can not be passed through
               .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p088-b011"></a>

<!-- p088-b011 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                    apply to the layer as a whole. For example, colour = "red" or linewidth
                    = 3. The geom’s documentation has an Aesthetics section that lists the
                    available options. The ’required’ aesthetics cannot be passed on to the
                    params. Please note that while passing unmapped aesthetics as vectors is
                    technically possible, the order and required length is not guaranteed to be
                    parallel to the input data.

<a id="p088-b012"></a>

<!-- p088-b012 -->
• When constructing a layer using a stat_*() function, the ... argument
                    can be used to pass on parameters to the geom part of the layer. An example
                    of this is stat_density(geom = "area", outline.type = "both"). The
                    geom’s documentation lists which parameters it can accept.

<a id="p088-b013"></a>

<!-- p088-b013 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                    argument can be used to pass on parameters to the stat part of the layer.

<a id="page-089"></a>

## PDF page 89

<a id="p089-b001"></a>

<!-- p089-b001 -->
geom_spoke_sample                                                   89

<a id="p089-b002"></a>

<!-- p089-b002 -->
times                      An example of this is geom_area(stat = "density", adjust = 0.5). The
seed                       stat’s documentation lists which parameters it can accept.
arrow                    • The key_glyph argument of layer() may also be passed on through ....
arrow.fill                 This can be one of the functions described as key glyphs, to change the
lineend                    display of the layer in the legend.
linejoin
na.rm                 A parameter used to control the number of values sampled from each distribu-
show.legend           tion.

<a id="p089-b003"></a>

<!-- p089-b003 -->
inherit.aes           Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p089-b004"></a>

<!-- p089-b004 -->
specification for arrow heads, as created by grid::arrow().

<a id="p089-b005"></a>

<!-- p089-b005 -->
fill colour to use for the arrow head (if closed). NULL means use colour aes-
                      thetic.

<a id="p089-b006"></a>

<!-- p089-b006 -->
Line end style (round, butt, square).

<a id="p089-b007"></a>

<!-- p089-b007 -->
Line join style (round, mitre, bevel).

<a id="p089-b008"></a>

<!-- p089-b008 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p089-b009"></a>

<!-- p089-b009 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p089-b010"></a>

<!-- p089-b010 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p089-b011"></a>

<!-- p089-b011 -->
Value
     A ggplot2 layer

<a id="p089-b012"></a>

<!-- p089-b012 -->
Examples

<a id="p089-b013"></a>

<!-- p089-b013 -->
library(ggplot2)
      library(dplyr)
      library(distributional)

<a id="p089-b014"></a>

<!-- p089-b014 -->
# deterministic data
      set.seed(1)
      df <- expand.grid(x = 1:10, y=1:10)
      df$angle <- runif(100, 0, 2*pi)
      df$speed <- runif(100, 0, sqrt(0.1 * df$x))

<a id="p089-b015"></a>

<!-- p089-b015 -->
# uncertain data
      uncertain_df <- df |>

<a id="p089-b016"></a>

<!-- p089-b016 -->
group_by(x,y) |>
         mutate(angle = dist_normal(angle, runif(1,0, 0.5)),

<a id="p089-b017"></a>

<!-- p089-b017 -->
speed = dist_normal(speed, runif(1,0, 0.1))) |>
         ungroup()

<a id="page-090"></a>

## PDF page 90

<a id="p090-b001"></a>

<!-- p090-b001 -->
90                                                                       geom_violin_sample

<a id="p090-b002"></a>

<!-- p090-b002 -->
# ggplot
    ggplot(df, aes(x, y)) +

<a id="p090-b003"></a>

<!-- p090-b003 -->
geom_point() +
       geom_spoke(aes(angle = angle, radius = speed))

<a id="p090-b004"></a>

<!-- p090-b004 -->
# ggdibbler
    ggplot(uncertain_df, aes(x, y)) +

<a id="p090-b005"></a>

<!-- p090-b005 -->
geom_point_sample() + #' and here we used geom_point_sample
       geom_spoke_sample(aes(angle = angle, radius = speed), alpha=0.3)

<a id="p090-b006"></a>

<!-- p090-b006 -->
geom_violin_sample Violin plots with uncertainty

<a id="p090-b007"></a>

<!-- p090-b007 -->
Description

<a id="p090-b008"></a>

<!-- p090-b008 -->
Identical to geom_violin, except that it will accept a distribution in place of any of the usual aes-
     thetics.

<a id="p090-b009"></a>

<!-- p090-b009 -->
Usage

<a id="p090-b010"></a>

<!-- p090-b010 -->
geom_violin_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        stat = "ydensity_sample",
        position = "dodge_identity",
        ...,
        trim = TRUE,
        bounds = c(-Inf, Inf),
        quantile.colour = NULL,
        quantile.color = NULL,
        quantile.linetype = 0L,
        quantile.linewidth = NULL,
        draw_quantiles = deprecated(),
        scale = "area",
        na.rm = FALSE,
        orientation = NA,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p090-b011"></a>

<!-- p090-b011 -->
)

<a id="p090-b012"></a>

<!-- p090-b012 -->
stat_ydensity_sample(
        mapping = NULL,
        data = NULL,
        geom = "violin",
        position = "identity",

<a id="page-091"></a>

## PDF page 91

<a id="p091-b001"></a>

<!-- p091-b001 -->
geom_violin_sample                  91

<a id="p091-b002"></a>

<!-- p091-b002 -->
...,
   times = 10,
   seed = NULL,
   orientation = NA,
   bw = "nrd0",
   adjust = 1,
   kernel = "gaussian",
   trim = TRUE,
   scale = "area",
   drop = TRUE,
   bounds = c(-Inf, Inf),
   quantiles = c(0.25, 0.5, 0.75),
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p091-b003"></a>

<!-- p091-b003 -->
Arguments           Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping        TRUE (the default), it is combined with the default mapping at the top level of
     data           the plot. You must supply mapping if there is no plot mapping.

<a id="p091-b004"></a>

<!-- p091-b004 -->
times          The data to be displayed in this layer. There are three options:
     seed           If NULL, the default, the data is inherited from the plot data as specified in the
     position       call to ggplot().
                    A data.frame, or other object, will override the plot data. All objects will be
                    fortified to produce a data frame. See fortify() for which variables will be
                    created.
                    A function will be called with a single argument, the plot data. The return
                    value must be a data.frame, and will be used as the layer data. A function
                    can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p091-b005"></a>

<!-- p091-b005 -->
A parameter used to control the number of values sampled from each distribu-
                    tion.

<a id="p091-b006"></a>

<!-- p091-b006 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                    multiple layers.

<a id="p091-b007"></a>

<!-- p091-b007 -->
A position adjustment to use on the data for this layer. This can be used in
                    various ways, including to prevent overplotting and improving the display. The
                    position argument accepts the following:

<a id="p091-b008"></a>

<!-- p091-b008 -->
• The result of calling a position function, such as position_jitter(). This
                         method allows for passing extra arguments to the position.

<a id="p091-b009"></a>

<!-- p091-b009 -->
• A string naming the position adjustment. To give the position as a string,
                         strip the function name of the position_ prefix. For example, to use
                         position_jitter(), give the position as "jitter".

<a id="p091-b010"></a>

<!-- p091-b010 -->
• For more information and other ways to specify the position, see the layer
                         position documentation.

<a id="page-092"></a>

## PDF page 92

<a id="p092-b001"></a>

<!-- p092-b001 -->
92                                                                            geom_violin_sample

<a id="p092-b002"></a>

<!-- p092-b002 -->
...          Other arguments passed on to layer()’s params argument. These arguments

<a id="p092-b003"></a>

<!-- p092-b003 -->
broadly fall into one of 4 categories below. Notably, further arguments to the

<a id="p092-b004"></a>

<!-- p092-b004 -->
position argument, or aesthetics that are required can not be passed through

<a id="p092-b005"></a>

<!-- p092-b005 -->
.... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p092-b006"></a>

<!-- p092-b006 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                         apply to the layer as a whole. For example, colour = "red" or linewidth
                         = 3. The geom’s documentation has an Aesthetics section that lists the
                         available options. The ’required’ aesthetics cannot be passed on to the
                         params. Please note that while passing unmapped aesthetics as vectors is
                         technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.

<a id="p092-b007"></a>

<!-- p092-b007 -->
• When constructing a layer using a stat_*() function, the ... argument
                         can be used to pass on parameters to the geom part of the layer. An example
                         of this is stat_density(geom = "area", outline.type = "both"). The
                         geom’s documentation lists which parameters it can accept.

<a id="p092-b008"></a>

<!-- p092-b008 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                         argument can be used to pass on parameters to the stat part of the layer.
                         An example of this is geom_area(stat = "density", adjust = 0.5). The
                         stat’s documentation lists which parameters it can accept.

<a id="p092-b009"></a>

<!-- p092-b009 -->
• The key_glyph argument of layer() may also be passed on through ....
                         This can be one of the functions described as key glyphs, to change the
                         display of the layer in the legend.

<a id="p092-b010"></a>

<!-- p092-b010 -->
trim         If TRUE (default), trim the tails of the violins to the range of the data. If FALSE,
                 don’t trim the tails.

<a id="p092-b011"></a>

<!-- p092-b011 -->
bounds       Known lower and upper bounds for estimated data. Default c(-Inf, Inf)

<a id="p092-b012"></a>

<!-- p092-b012 -->
means that there are no (finite) bounds. If any bound is finite, boundary ef-

<a id="p092-b013"></a>

<!-- p092-b013 -->
fect of default density estimation will be corrected by reflecting tails outside
                 bounds around their closest edge. Data points outside of bounds are removed

<a id="p092-b014"></a>

<!-- p092-b014 -->
with a warning.

<a id="p092-b015"></a>

<!-- p092-b015 -->
quantile.colour,   quantile.color,  quantile.linewidth,
    quantile.linetype

<a id="p092-b016"></a>

<!-- p092-b016 -->
Default aesthetics for the quantile lines. Set to NULL to inherit from the data’s

<a id="p092-b017"></a>

<!-- p092-b017 -->
aesthetics. By default, quantile lines are hidden and can be turned on by chang-
                 ing quantile.linetype. Quantile values can be set using the quantiles argu-
                 ment when using stat = "ydensity" (default).

<a id="p092-b018"></a>

<!-- p092-b018 -->
draw_quantiles [Deprecated] Previous specification of drawing quantiles.

<a id="p092-b019"></a>

<!-- p092-b019 -->
scale        if "area" (default), all violins have the same area (before trimming the tails).
                 If "count", areas are scaled proportionally to the number of observations. If
                 "width", all violins have the same maximum width.

<a id="p092-b020"></a>

<!-- p092-b020 -->
na.rm        If FALSE, the default, missing values are removed with a warning. If TRUE,
                 missing values are silently removed.

<a id="p092-b021"></a>

<!-- p092-b021 -->
orientation  The orientation of the layer. The default (NA) automatically determines the ori-

<a id="p092-b022"></a>

<!-- p092-b022 -->
entation from the aesthetic mapping. In the rare event that this fails it can be
                 given explicitly by setting orientation to either "x" or "y". See the Orienta-
                 tion section for more detail.

<a id="page-093"></a>

## PDF page 93

<a id="p093-b001"></a>

<!-- p093-b001 -->
geom_violin_sample                                                        93

<a id="p093-b002"></a>

<!-- p093-b002 -->
show.legend           logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
inherit.aes           can also be a named logical vector to finely select the aesthetics to display. To
geom, stat            include legend keys for all levels, even when no data exists, use TRUE. If NA, all
bw                    levels are shown in legend, but unobserved levels are omitted.

<a id="p093-b003"></a>

<!-- p093-b003 -->
adjust                If FALSE, overrides the default aesthetics, rather than combining with them.
kernel                This is most useful for helper functions that define both data and aesthetics and
drop                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().
quantiles
                      Use to override the default connection between geom_violin() and stat_ydensity().
                      For more information about overriding these connections, see how the stat and
                      geom arguments work.

<a id="p093-b004"></a>

<!-- p093-b004 -->
The smoothing bandwidth to be used. If numeric, the standard deviation of
                      the smoothing kernel. If character, a rule to choose the bandwidth, as listed in
                      stats::bw.nrd(). Note that automatic calculation of the bandwidth does not
                      take weights into account.

<a id="p093-b005"></a>

<!-- p093-b005 -->
A multiplicate bandwidth adjustment. This makes it possible to adjust the band-
                      width while still using the a bandwidth estimator. For example, adjust = 1/2
                      means use half of the default bandwidth.

<a id="p093-b006"></a>

<!-- p093-b006 -->
Kernel. See list of available kernels in density().

<a id="p093-b007"></a>

<!-- p093-b007 -->
Whether to discard groups with less than 2 observations (TRUE, default) or keep
                      such groups for position adjustment purposes (FALSE).

<a id="p093-b008"></a>

<!-- p093-b008 -->
A numeric vector with numbers between 0 and 1 to indicate quantiles marked by
                      the quantile computed variable. The default marks the 25th, 50th and 75th per-
                      centiles. The display of quantiles can be turned on by setting quantile.linetype
                      to non-blank when using geom = "violin" (default).

<a id="p093-b009"></a>

<!-- p093-b009 -->
Value
     A ggplot2 layer

<a id="p093-b010"></a>

<!-- p093-b010 -->
Examples

<a id="p093-b011"></a>

<!-- p093-b011 -->
library(ggplot2)
      library(dplyr)
      library(distributional)

<a id="p093-b012"></a>

<!-- p093-b012 -->
# plot set up
      p <- ggplot(mtcars,

<a id="p093-b013"></a>

<!-- p093-b013 -->
aes(factor(cyl), mpg))
      q <- ggplot(uncertain_mtcars,

<a id="p093-b014"></a>

<!-- p093-b014 -->
aes(dist_transformed(cyl, factor, as.numeric), mpg))

<a id="p093-b015"></a>

<!-- p093-b015 -->
# ggplot
      p + geom_violin()
      # ggdibbler
      q + geom_violin_sample(alpha=0.1)

<a id="p093-b016"></a>

<!-- p093-b016 -->
# Default is to trim violins to the range of the data. To disable:

<a id="page-094"></a>

## PDF page 94

<a id="p094-b001"></a>

<!-- p094-b001 -->
94                                                     position_dodge_nested

<a id="p094-b002"></a>

<!-- p094-b002 -->
# ggplot
      p + geom_violin(trim = FALSE)
      # ggdibbler
      q + geom_violin_sample(trim = FALSE, alpha=0.1)

<a id="p094-b003"></a>

<!-- p094-b003 -->
position_dodge_nested Nested dodge positions

<a id="p094-b004"></a>

<!-- p094-b004 -->
Description

<a id="p094-b005"></a>

<!-- p094-b005 -->
These functions use nested positioning for distributional data, where one of the positions is dodged.
     This allows you to set different position adjustments for the "main" and "distribution" parts of your
     plot.

<a id="p094-b006"></a>

<!-- p094-b006 -->
Usage

<a id="p094-b007"></a>

<!-- p094-b007 -->
position_dodge_dodge(
        width = NULL,
        preserve = "single",
        orientation = "x",
        reverse = FALSE

<a id="p094-b008"></a>

<!-- p094-b008 -->
)

<a id="p094-b009"></a>

<!-- p094-b009 -->
position_dodge_identity(
        width = NULL,
        preserve = "single",
        orientation = "x",
        reverse = FALSE

<a id="p094-b010"></a>

<!-- p094-b010 -->
)

<a id="p094-b011"></a>

<!-- p094-b011 -->
position_identity_dodge(
        width = NULL,
        preserve = "single",
        orientation = "x",
        reverse = FALSE

<a id="p094-b012"></a>

<!-- p094-b012 -->
)

<a id="p094-b013"></a>

<!-- p094-b013 -->
Arguments         Dodging width, when different to the width of the individual elements. This
     width        is useful when you want to align narrow geoms with wider geoms. See the
                  examples.
     preserve
     orientation  Should dodging preserve the "total" width of all elements at a position, or the
                  width of a "single" element?

<a id="p094-b014"></a>

<!-- p094-b014 -->
Fallback orientation when the layer or the data does not indicate an explicit
                  orientation, like geom_point(). Can be "x" (default) or "y".

<a id="page-095"></a>

## PDF page 95

<a id="p095-b001"></a>

<!-- p095-b001 -->
position_dodge_nested                                                              95

<a id="p095-b002"></a>

<!-- p095-b002 -->
reverse                  If TRUE, will reverse the default stacking order. This is useful if you’re rotating
                         both the plot and legend.

<a id="p095-b003"></a>

<!-- p095-b003 -->
Value
     A ggplot2 position

<a id="p095-b004"></a>

<!-- p095-b004 -->
Aesthetics
     position_dodge() understands the following aesthetics. Required aesthetics are displayed in bold
     and defaults are displayed for optional aesthetics:

<a id="p095-b005"></a>

<!-- p095-b005 -->
• order → NULL

<a id="p095-b006"></a>

<!-- p095-b006 -->
Learn more about setting these aesthetics in vignette("ggplot2-specs").

<a id="p095-b007"></a>

<!-- p095-b007 -->
Examples

<a id="p095-b008"></a>

<!-- p095-b008 -->
library(ggplot2)

<a id="p095-b009"></a>

<!-- p095-b009 -->
# ggplot dodge
      ggplot(mpg, aes(class)) +

<a id="p095-b010"></a>

<!-- p095-b010 -->
geom_bar(aes(fill = drv),
                      position = position_dodge(preserve = "single"))

<a id="p095-b011"></a>

<!-- p095-b011 -->
# normal dodge without nesting
      ggplot(uncertain_mpg, aes(class)) +

<a id="p095-b012"></a>

<!-- p095-b012 -->
geom_bar_sample(aes(fill = drv), position = "dodge")

<a id="p095-b013"></a>

<!-- p095-b013 -->
# dodge_identity
      ggplot(uncertain_mpg, aes(class)) +

<a id="p095-b014"></a>

<!-- p095-b014 -->
geom_bar_sample(aes(fill = drv), position = "dodge_identity", alpha=0.2)

<a id="p095-b015"></a>

<!-- p095-b015 -->
# dodge_dodge
      ggplot(uncertain_mpg, aes(class)) +

<a id="p095-b016"></a>

<!-- p095-b016 -->
geom_bar_sample(aes(fill = drv), position = "dodge_dodge")

<a id="p095-b017"></a>

<!-- p095-b017 -->
# identity_dodge
      ggplot(mpg, aes(class)) +

<a id="p095-b018"></a>

<!-- p095-b018 -->
geom_bar(aes(fill = drv), alpha=0.5, position = "identity")
      ggplot(uncertain_mpg, aes(class)) +

<a id="p095-b019"></a>

<!-- p095-b019 -->
geom_bar_sample(aes(fill = drv), position = "identity_dodge", alpha=0.7)

<a id="page-096"></a>

## PDF page 96

<a id="p096-b001"></a>

<!-- p096-b001 -->
96                                                                             position_nest

<a id="p096-b002"></a>

<!-- p096-b002 -->
position_identity_identity
                                      Nested identity positions

<a id="p096-b003"></a>

<!-- p096-b003 -->
Description

<a id="p096-b004"></a>

<!-- p096-b004 -->
These functions use nested positioning for distributional data, where both of the positions are an
     identity. This allows you to set different position adjustments for the "main" and "distribution"
     parts of your plot.

<a id="p096-b005"></a>

<!-- p096-b005 -->
Usage
     position_identity_identity()

<a id="p096-b006"></a>

<!-- p096-b006 -->
Value
     A ggplot2 position

<a id="p096-b007"></a>

<!-- p096-b007 -->
Examples

<a id="p096-b008"></a>

<!-- p096-b008 -->
# Standard ggplots often have a position adjustment to fix overplotting
      # plot with overplotting
      library(ggplot2)
      ggplot(mpg, aes(class)) +

<a id="p096-b009"></a>

<!-- p096-b009 -->
geom_bar(aes(fill = drv), alpha=0.5,
                      position = "identity")

<a id="p096-b010"></a>

<!-- p096-b010 -->
# sometimes ggdibbler functions call for more                control over these
    # overplotting adjustments                                   "identity", alpha=0.1)
    ggplot(uncertain_mpg, aes(class)) +                          "identity_identity", alpha=0.1)

<a id="p096-b011"></a>

<!-- p096-b011 -->
geom_bar_sample(aes(fill = drv), position =
    # is the same as...
    ggplot(uncertain_mpg, aes(class)) +

<a id="p096-b012"></a>

<!-- p096-b012 -->
geom_bar_sample(aes(fill = drv), position =

<a id="p096-b013"></a>

<!-- p096-b013 -->
# nested positions allows us to differentiate which postion adjustments
    # are used for the plot groups vs the distribution samples

<a id="p096-b014"></a>

<!-- p096-b014 -->
position_nest        Any combination of nested positions

<a id="p096-b015"></a>

<!-- p096-b015 -->
Description

<a id="p096-b016"></a>

<!-- p096-b016 -->
This function lets you nest any two positions available in ggplot2 (your results may vary). This
     allows you to set different position adjustments for the "main" and "distribution" parts of your plot.

<a id="page-097"></a>

## PDF page 97

<a id="p097-b001"></a>

<!-- p097-b001 -->
position_stack_nested                                                             97

<a id="p097-b002"></a>

<!-- p097-b002 -->
Usage
     position_nest(position = "identity_identity")

<a id="p097-b003"></a>

<!-- p097-b003 -->
Arguments                a character of the nested position you want to use
     position

<a id="p097-b004"></a>

<!-- p097-b004 -->
Value
     A ggplot2 position

<a id="p097-b005"></a>

<!-- p097-b005 -->
Examples

<a id="p097-b006"></a>

<!-- p097-b006 -->
# nested positions allows us to differentiate which postion          adjustments
# are used for the plot groups vs the distribution samples
library(ggplot2)
ggplot(uncertain_mpg, aes(class)) +

<a id="p097-b007"></a>

<!-- p097-b007 -->
geom_bar_sample(aes(fill = drv), alpha=0.9,
                           position = position_nest("stack_dodge"))

<a id="p097-b008"></a>

<!-- p097-b008 -->
position_stack_nested Nested stack positions

<a id="p097-b009"></a>

<!-- p097-b009 -->
Description

<a id="p097-b010"></a>

<!-- p097-b010 -->
These functions use nested positioning for distributional data, where one of the positions is stacked.
     This allows you to set different position adjustments for the "main" and "distribution" parts of your
     plot.

<a id="p097-b011"></a>

<!-- p097-b011 -->
Usage

<a id="p097-b012"></a>

<!-- p097-b012 -->
position_stack_identity(vjust = 1, reverse = FALSE)

<a id="p097-b013"></a>

<!-- p097-b013 -->
position_stack_dodge(
        vjust = 1,
        reverse = FALSE,
        width = NULL,
        preserve = "single",
        orientation = "x"

<a id="p097-b014"></a>

<!-- p097-b014 -->
)

<a id="p097-b015"></a>

<!-- p097-b015 -->
Arguments                Vertical adjustment for geoms that have a position (like points or lines), not a
     vjust               dimension (like bars or areas). Set to 0 to align with the bottom, 0.5 for the
                         middle, and 1 (the default) for the top.
     reverse
                         If TRUE, will reverse the default stacking order. This is useful if you’re rotating
                         both the plot and legend.

<a id="page-098"></a>

## PDF page 98

<a id="p098-b001"></a>

<!-- p098-b001 -->
98                       position_subdivide

<a id="p098-b002"></a>

<!-- p098-b002 -->
width                Dodging width, when different to the width of the individual elements. This
                         is useful when you want to align narrow geoms with wider geoms. See the
    preserve             examples.
    orientation
                         Should dodging preserve the "total" width of all elements at a position, or the
                         width of a "single" element?

<a id="p098-b003"></a>

<!-- p098-b003 -->
Fallback orientation when the layer or the data does not indicate an explicit
                         orientation, like geom_point(). Can be "x" (default) or "y".

<a id="p098-b004"></a>

<!-- p098-b004 -->
Value
     A ggplot2 position

<a id="p098-b005"></a>

<!-- p098-b005 -->
Examples

<a id="p098-b006"></a>

<!-- p098-b006 -->
# Standard ggplots often have a position adjustment to fix overplotting
      # plot with overplotting
      library(ggplot2)
      ggplot(mpg, aes(class)) +

<a id="p098-b007"></a>

<!-- p098-b007 -->
geom_bar(aes(fill = drv),
                      position = "stack")

<a id="p098-b008"></a>

<!-- p098-b008 -->
# normal stack warps the scale and doesn't communicate useful info
      ggplot(uncertain_mpg, aes(class)) +

<a id="p098-b009"></a>

<!-- p098-b009 -->
geom_bar_sample(aes(fill = drv), position = "stack")

<a id="p098-b010"></a>

<!-- p098-b010 -->
# stack_identity
      ggplot(uncertain_mpg, aes(class)) +

<a id="p098-b011"></a>

<!-- p098-b011 -->
geom_bar_sample(aes(fill = drv), position = "stack_identity", alpha=0.2)

<a id="p098-b012"></a>

<!-- p098-b012 -->
# stack_dodge
      ggplot(uncertain_mpg, aes(class)) +

<a id="p098-b013"></a>

<!-- p098-b013 -->
geom_bar_sample(aes(fill = drv), position = "stack_dodge")

<a id="p098-b014"></a>

<!-- p098-b014 -->
position_subdivide Subdivide position aesthetic in a geometry

<a id="p098-b015"></a>

<!-- p098-b015 -->
Description
     If the outline of a polygon is deterministic but the fill is random, you should use position subdivide
     rather than varying the alpha value. This subdivide position can be used with geom_polygon_sample
     (soon to be extended to others such as geom_sf, geom_map, etc).

<a id="p098-b016"></a>

<!-- p098-b016 -->
Usage
     position_subdivide()

<a id="p098-b017"></a>

<!-- p098-b017 -->
Value
     A ggplot2 position

<a id="page-099"></a>

## PDF page 99

<a id="p099-b001"></a>

<!-- p099-b001 -->
sample_expand                                                                 99

<a id="p099-b002"></a>

<!-- p099-b002 -->
Examples

<a id="p099-b003"></a>

<!-- p099-b003 -->
library(ggplot2)
      library(distributional)
      library(dplyr)

<a id="p099-b004"></a>

<!-- p099-b004 -->
# make data polygon with uncertain fill values
      ids <- factor(c("1.1", "2.1", "1.2", "2.2", "1.3", "2.3"))

<a id="p099-b005"></a>

<!-- p099-b005 -->
values <- data.frame(
         id = ids,
         value = c(1, 2, 3, 4, 5, 6)

<a id="p099-b006"></a>

<!-- p099-b006 -->
)
      positions <- data.frame(

<a id="p099-b007"></a>

<!-- p099-b007 -->
id = rep(ids, each = 4),
         x = c(2, 1, 1.1, 2.2, 1, 0, 0.3, 1.1, 2.2, 1.1, 1.2, 2.5, 1.1, 0.3,

<a id="p099-b008"></a>

<!-- p099-b008 -->
0.5, 1.2, 2.5, 1.2, 1.3, 2.7, 1.2, 0.5, 0.6, 1.3),
         y = c(-0.5, 0, 1, 0.5, 0, 0.5, 1.5, 1, 0.5, 1, 2.1, 1.7, 1, 1.5,

<a id="p099-b009"></a>

<!-- p099-b009 -->
2.2, 2.1, 1.7, 2.1, 3.2, 2.8, 2.1, 2.2, 3.3, 3.2)
      )
      datapoly <- merge(values, positions, by = c("id"))
      uncertain_datapoly <- datapoly |>

<a id="p099-b010"></a>

<!-- p099-b010 -->
mutate(value = dist_uniform(value, value + 0.8))

<a id="p099-b011"></a>

<!-- p099-b011 -->
# ggplot
      ggplot(datapoly , aes(x = x, y = y)) +

<a id="p099-b012"></a>

<!-- p099-b012 -->
geom_polygon(aes(fill = value, group = id))

<a id="p099-b013"></a>

<!-- p099-b013 -->
# ggdibbler
      ggplot(uncertain_datapoly , aes(x = x, y = y)) +

<a id="p099-b014"></a>

<!-- p099-b014 -->
geom_polygon_sample(aes(fill = value, group = id), times=50,
                                       position = "subdivide")

<a id="p099-b015"></a>

<!-- p099-b015 -->
sample_expand  Simulate outcomes from dibble to make a tibble

<a id="p099-b016"></a>

<!-- p099-b016 -->
Description
     Simulates outcomes from all distributions in the dataset to make an "expanded" data set that can be
     intepreted by ggplot2. This can be used to debug ggdibbler plots, or used to make an uncertainty
     visualisation for a geom that doesn’t exist. If (and only if) you are implementing a ggdibbler version
     of a ggplot stat extension, you should use dibble_to_tibble instead.

<a id="p099-b017"></a>

<!-- p099-b017 -->
Usage
     sample_expand(data, times = 10, seed = NULL)

<a id="p099-b018"></a>

<!-- p099-b018 -->
dibble_to_tibble(data, params)

<a id="page-100"></a>

## PDF page 100

<a id="p100-b001"></a>

<!-- p100-b001 -->
100                                                                 scale_continuous_distribution

<a id="p100-b002"></a>

<!-- p100-b002 -->
Arguments    Distribution dataset to expand into samples
     data
     times   A parameter used to control the number of values sampled from each distribu-
             tion.
     seed
             Set the seed for the layers random draw, allows you to get the same draw from
     params  repeated sample_expand calls

<a id="p100-b003"></a>

<!-- p100-b003 -->
the params argument for the stat function sample_expand(uncertain_mpg, times=10)

<a id="p100-b004"></a>

<!-- p100-b004 -->
Value
     A data frame of resampled values from the input distributions

<a id="p100-b005"></a>

<!-- p100-b005 -->
scale_continuous_distribution
                                     Position scales for continuous distributions

<a id="p100-b006"></a>

<!-- p100-b006 -->
Description

<a id="p100-b007"></a>

<!-- p100-b007 -->
These scales allow for distributions to be passed to the x and y position by mapping distribution
     objects to continuous aesthetics. These scale can be used similarly to the scale_*_continuous func-
     tions, but they do not accept transformations. If you want to transform your scale, you should apply
     a transformation through the coord_* functions, as they are applied after the stat, so the existing
     ggplot infastructure can be used. For example, if you would like a log transformation of the x axis,
     plot + coord_transform(x = "log") would work fine.

<a id="p100-b008"></a>

<!-- p100-b008 -->
Usage

<a id="p100-b009"></a>

<!-- p100-b009 -->
scale_x_continuous_distribution(
        name = waiver(),
        breaks = waiver(),
        labels = waiver(),
        limits = NULL,
        expand = waiver(),
        oob = oob_keep,
        guide = waiver(),
        position = "bottom",
        sec.axis = waiver(),
        ...

<a id="p100-b010"></a>

<!-- p100-b010 -->
)

<a id="p100-b011"></a>

<!-- p100-b011 -->
scale_y_continuous_distribution(
        name = waiver(),
        breaks = waiver(),
        labels = waiver(),
        limits = NULL,
        expand = waiver(),

<a id="page-101"></a>

## PDF page 101

<a id="p101-b001"></a>

<!-- p101-b001 -->
scale_continuous_distribution  101

<a id="p101-b002"></a>

<!-- p101-b002 -->
oob = scales::oob_keep,
   guide = waiver(),
   position = "left",
   sec.axis = waiver(),
   ...
)

<a id="p101-b003"></a>

<!-- p101-b003 -->
Arguments    The name of the scale. Used as the axis or legend title. If waiver(), the default,
     name    the name of the scale is taken from the first mapping used for that aesthetic. If
     breaks  NULL, the legend title will be omitted.

<a id="p101-b004"></a>

<!-- p101-b004 -->
labels  One of:

<a id="p101-b005"></a>

<!-- p101-b005 -->
limits     • NULL for no breaks
                • waiver() for the default breaks computed by the transformation object
     expand
     oob        • A numeric vector of positions

<a id="p101-b006"></a>

<!-- p101-b006 -->
• A function that takes the limits as input and returns breaks as output (e.g.,
                  a function returned by scales::extended_breaks()). Note that for po-
                  sition scales, limits are provided after scale expansion. Also accepts rlang
                  lambda function notation.

<a id="p101-b007"></a>

<!-- p101-b007 -->
One of the options below. Please note that when labels is a vector, it is highly
             recommended to also set the breaks argument as a vector to protect against
             unintended mismatches.

<a id="p101-b008"></a>

<!-- p101-b008 -->
• NULL for no labels
                • waiver() for the default labels computed by the transformation object
                • A character vector giving labels (must be same length as breaks)

<a id="p101-b009"></a>

<!-- p101-b009 -->
• An expression vector (must be the same length as breaks). See ?plotmath
                  for details.

<a id="p101-b010"></a>

<!-- p101-b010 -->
• A function that takes the breaks as input and returns labels as output. Also
                  accepts rlang lambda function notation.

<a id="p101-b011"></a>

<!-- p101-b011 -->
One of:

<a id="p101-b012"></a>

<!-- p101-b012 -->
• NULL to use the default scale range
                • A numeric vector of length two providing limits of the scale. Use NA to

<a id="p101-b013"></a>

<!-- p101-b013 -->
refer to the existing minimum or maximum

<a id="p101-b014"></a>

<!-- p101-b014 -->
• A function that accepts the existing (automatic) limits and returns new
                  limits. Also accepts rlang lambda function notation. Note that setting
                  limits on positional scales will remove data outside of the limits. If the
                  purpose is to zoom, use the limit argument in the coordinate system (see
                  coord_cartesian()).

<a id="p101-b015"></a>

<!-- p101-b015 -->
For position scales, a vector of range expansion constants used to add some
             padding around the data to ensure that they are placed some distance away from
             the axes. Use the convenience function expansion() to generate the values for
             the expand argument. The defaults are to expand the scale by 5% on each side
             for continuous variables, and by 0.6 units on each side for discrete variables.

<a id="p101-b016"></a>

<!-- p101-b016 -->
One of:

<a id="page-102"></a>

## PDF page 102

<a id="p102-b001"></a>

<!-- p102-b001 -->
102                                                                                  scale_discrete_distribution

<a id="p102-b002"></a>

<!-- p102-b002 -->
guide               • Function that handles limits outside of the scale limits (out of bounds). Also
     position              accepts rlang lambda function notation.
     sec.axis
     ...                 • The default (scales::censor()) replaces out of bounds values with NA.
                         • scales::squish() for squishing out of bounds values into range.
                         • scales::squish_infinite() for squishing infinite values into range.
                      A function used to create a guide or its name. See guides() for more informa-
                      tion.
                      For position scales, The position of the axis. left or right for y axes, top or
                      bottom for x axes.
                      sec_axis() is used to specify a secondary axis.
                      Other arguments passed on to scale_(x|y)_continuous()

<a id="p102-b003"></a>

<!-- p102-b003 -->
Value
     A ggplot2 scale

<a id="p102-b004"></a>

<!-- p102-b004 -->
Examples

<a id="p102-b005"></a>

<!-- p102-b005 -->
library(ggplot2)
      library(distributional)
      set.seed(1997)
      point_data <- data.frame(xvar = c(dist_uniform(2,3),

<a id="p102-b006"></a>

<!-- p102-b006 -->
dist_normal(3,2),
                                                         dist_exponential(3)),
                                           yvar = c(dist_gamma(2,1),
                                                         dist_sample(x = list(rnorm(100, 5, 1))),
                                                         dist_exponential(1)))
      ggplot(data = point_data) +
         geom_point_sample(aes(x=xvar, y=yvar)) +
        scale_x_continuous_distribution(name="Hello, I am a random variable", limits = c(-5, 10)) +
         scale_y_continuous_distribution(name="I am also a random variable")

<a id="p102-b007"></a>

<!-- p102-b007 -->
scale_discrete_distribution
                                     Position scales for discrete distributions

<a id="p102-b008"></a>

<!-- p102-b008 -->
Description
     These scales allow for discrete distributions to be passed to the x and y position by mapping dis-
     tribution objects to discrete aesthetics. These scale can be used similarly to the scale_*_discrete
     functions. If you want to transform your scale, you should apply a transformation through the
     coord_* functions, as they are applied after the stat, so the existing ggplot infastructure can be used.

<a id="page-103"></a>

## PDF page 103

<a id="p103-b001"></a>

<!-- p103-b001 -->
scale_discrete_distribution                                 103

<a id="p103-b002"></a>

<!-- p103-b002 -->
Usage

<a id="p103-b003"></a>

<!-- p103-b003 -->
scale_x_discrete_distribution(
        name = waiver(),
        palette = seq_len,
        expand = waiver(),
        guide = waiver(),
        position = "bottom",
        sec.axis = waiver(),
        continuous.limits = NULL,
        drop = TRUE,
        ...

<a id="p103-b004"></a>

<!-- p103-b004 -->
)

<a id="p103-b005"></a>

<!-- p103-b005 -->
scale_y_discrete_distribution(
        name = waiver(),
        palette = seq_len,
        expand = waiver(),
        guide = waiver(),
        position = "left",
        sec.axis = waiver(),
        continuous.limits = NULL,
        drop = TRUE,
        ...

<a id="p103-b006"></a>

<!-- p103-b006 -->
)

<a id="p103-b007"></a>

<!-- p103-b007 -->
Arguments

<a id="p103-b008"></a>

<!-- p103-b008 -->
name       The name of the scale. Used as the axis or legend title. If waiver(), the default,

<a id="p103-b009"></a>

<!-- p103-b009 -->
the name of the scale is taken from the first mapping used for that aesthetic. If

<a id="p103-b010"></a>

<!-- p103-b010 -->
NULL, the legend title will be omitted.

<a id="p103-b011"></a>

<!-- p103-b011 -->
palette    A palette function that when called with a single integer argument (the number
           of levels in the scale) returns the numerical values that they should take.

<a id="p103-b012"></a>

<!-- p103-b012 -->
expand     For position scales, a vector of range expansion constants used to add some

<a id="p103-b013"></a>

<!-- p103-b013 -->
padding around the data to ensure that they are placed some distance away from
           the axes. Use the convenience function expansion() to generate the values for
           the expand argument. The defaults are to expand the scale by 5% on each side

<a id="p103-b014"></a>

<!-- p103-b014 -->
for continuous variables, and by 0.6 units on each side for discrete variables.

<a id="p103-b015"></a>

<!-- p103-b015 -->
guide      A function used to create a guide or its name. See guides() for more informa-
           tion.

<a id="p103-b016"></a>

<!-- p103-b016 -->
position   For position scales, The position of the axis. left or right for y axes, top or
           bottom for x axes.

<a id="p103-b017"></a>

<!-- p103-b017 -->
sec.axis   dup_axis() is used to specify a secondary axis.

<a id="p103-b018"></a>

<!-- p103-b018 -->
continuous.limits

<a id="p103-b019"></a>

<!-- p103-b019 -->
One of:

<a id="p103-b020"></a>

<!-- p103-b020 -->
• NULL to use the default scale range

<a id="page-104"></a>

## PDF page 104

<a id="p104-b001"></a>

<!-- p104-b001 -->
104                                                                       scale_discrete_distribution

<a id="p104-b002"></a>

<!-- p104-b002 -->
drop     • A numeric vector of length two providing a display range for the scale. Use
     ...        NA to refer to the existing minimum or maximum.

<a id="p104-b003"></a>

<!-- p104-b003 -->
• A function that accepts the limits and returns a numeric vector of length
                two.

<a id="p104-b004"></a>

<!-- p104-b004 -->
TRUE, will drop factor levels not associated with data

<a id="p104-b005"></a>

<!-- p104-b005 -->
Arguments passed on to discrete_scale

<a id="p104-b006"></a>

<!-- p104-b006 -->
breaks One of:
                   • NULL for no breaks
                   • waiver() for the default breaks (the scale limits)

<a id="p104-b007"></a>

<!-- p104-b007 -->
• A character vector of breaks

<a id="p104-b008"></a>

<!-- p104-b008 -->
• A function that takes the limits as input and returns breaks as output.
                     Also accepts rlang lambda function notation.

<a id="p104-b009"></a>

<!-- p104-b009 -->
limits One of:
                   • NULL to use the default scale values

<a id="p104-b010"></a>

<!-- p104-b010 -->
• A character vector that defines possible values of the scale and their
                     order

<a id="p104-b011"></a>

<!-- p104-b011 -->
• A function that accepts the existing (automatic) values and returns new
                     ones. Also accepts rlang lambda function notation.

<a id="p104-b012"></a>

<!-- p104-b012 -->
drop Should unused factor levels be omitted from the scale? The default, TRUE,
                uses the levels that appear in the data; FALSE includes the levels in the
                factor. Please note that to display every level in a legend, the layer should
                use show.legend = TRUE.

<a id="p104-b013"></a>

<!-- p104-b013 -->
na.translate Unlike continuous scales, discrete scales can easily show miss-
                ing values, and do so by default. If you want to remove missing values from
                a discrete scale, specify na.translate = FALSE.

<a id="p104-b014"></a>

<!-- p104-b014 -->
na.value If na.translate = TRUE, what aesthetic value should the missing
                values be displayed as? Does not apply to position scales where NA is al-
                ways placed at the far right.

<a id="p104-b015"></a>

<!-- p104-b015 -->
aesthetics The names of the aesthetics that this scale works with.
           minor_breaks One of:

<a id="p104-b016"></a>

<!-- p104-b016 -->
• NULL for no minor breaks
                   • waiver() for the default breaks (none for discrete, one minor break

<a id="p104-b017"></a>

<!-- p104-b017 -->
between each major break for continuous)

<a id="p104-b018"></a>

<!-- p104-b018 -->
• A numeric vector of positions

<a id="p104-b019"></a>

<!-- p104-b019 -->
• A function that given the limits returns a vector of minor breaks. Also
                     accepts rlang lambda function notation. When the function has two
                     arguments, it will be given the limits and major break positions.

<a id="p104-b020"></a>

<!-- p104-b020 -->
labels One of the options below. Please note that when labels is a vector, it is
                highly recommended to also set the breaks argument as a vector to protect
                against unintended mismatches.
                   • NULL for no labels
                   • waiver() for the default labels computed by the transformation object
                   • A character vector giving labels (must be same length as breaks)

<a id="p104-b021"></a>

<!-- p104-b021 -->
• An expression vector (must be the same length as breaks). See ?plot-
                     math for details.

<a id="page-105"></a>

## PDF page 105

<a id="p105-b001"></a>

<!-- p105-b001 -->
scale_type.distribution                                                      105

<a id="p105-b002"></a>

<!-- p105-b002 -->
• A function that takes the breaks as input and returns labels as output.
                                   Also accepts rlang lambda function notation.

<a id="p105-b003"></a>

<!-- p105-b003 -->
call The call used to construct the scale for reporting messages.
                         super The super class to use for the constructed scale

<a id="p105-b004"></a>

<!-- p105-b004 -->
Value
     A ggplot2 scale

<a id="p105-b005"></a>

<!-- p105-b005 -->
Examples

<a id="p105-b006"></a>

<!-- p105-b006 -->
library(ggplot2)
      # ggplot
      ggplot(smaller_diamonds, aes(x = cut, y = clarity)) +

<a id="p105-b007"></a>

<!-- p105-b007 -->
geom_count(aes(size = after_stat(prop)))
      # ggdibbler
      ggplot(smaller_uncertain_diamonds, aes(x = cut, y = clarity)) +

<a id="p105-b008"></a>

<!-- p105-b008 -->
geom_count_sample(aes(size = after_stat(prop)), times=10, alpha=0.1)

<a id="p105-b009"></a>

<!-- p105-b009 -->
scale_type.distribution
                                  Sets scale for distributions

<a id="p105-b010"></a>

<!-- p105-b010 -->
Description

<a id="p105-b011"></a>

<!-- p105-b011 -->
Generates a single value from the distribution and uses it to set the default ggplot scale. The scale
     can be changed later in the ggplot by using any scale_* function

<a id="p105-b012"></a>

<!-- p105-b012 -->
Usage

<a id="p105-b013"></a>

<!-- p105-b013 -->
## S3 method for class 'distribution'
     scale_type(x)

<a id="p105-b014"></a>

<!-- p105-b014 -->
Arguments                value being scaled
     x

<a id="p105-b015"></a>

<!-- p105-b015 -->
Value

<a id="p105-b016"></a>

<!-- p105-b016 -->
A character vector of scale types. The scale type is the ggplot scale type of the outcome of the
     distribution.

<a id="page-106"></a>

## PDF page 106

<a id="p106-b001"></a>

<!-- p106-b001 -->
106  smaller_uncertain_diamonds

<a id="p106-b002"></a>

<!-- p106-b002 -->
smaller_uncertain_diamonds
                                     An uncertain (and shrunk down) version of the diamonds data
                                     from‘ggplot2‘

<a id="p106-b003"></a>

<!-- p106-b003 -->
Description
     This dataset is a subset of the diamonds data. There is a deterministic version that is only a subset
     (smaller_diamonds) and a version that has random variables (uncertain_smaller_diamonds). The
     data is only a subset as the ggdibbler approach can take quite a long time when applied to the full
     sized diamonds data set. An uncertain version of the original diamonds data is also available as
     uncertain_diamonds, although it isn’t used in any examples.

<a id="p106-b004"></a>

<!-- p106-b004 -->
Usage
     smaller_diamonds

<a id="p106-b005"></a>

<!-- p106-b005 -->
uncertain_diamonds

<a id="p106-b006"></a>

<!-- p106-b006 -->
Format
     A data frame with almost 54000 observations and 10 variables:

<a id="p106-b007"></a>

<!-- p106-b007 -->
price Binomial random variable - price in US dollars ($326–$18,823)
     carat Normal random variable - weight of the diamond (0.2–5.01)
     cut Categorical random variable - quality of the cut (Fair, Good, Very Good, Premium, Ideal)
     color Categorical random variable - diamond colour, from D (best) to J (worst)
     clarity Categorical random variable - a measurement of how clear the diamond is (I1 (worst), SI2,

<a id="p106-b008"></a>

<!-- p106-b008 -->
SI1, VS2, VS1, VVS2, VVS1, IF (best))
     x Normal random variable - length in mm (0–10.74)
     y Normal random variable - width in mm (0–58.9)
     z Normal random variable - depth in mm (0–31.8)
     depth Normal random variable - total depth percentage = z / mean(x, y) = 2 * z / (x + y) (43–79)
     table Normal random variable - width of top of diamond relative to widest point (43–95)

<a id="p106-b009"></a>

<!-- p106-b009 -->
An object of class tbl_df (inherits from tbl, data.frame) with 1000 rows and 10 columns.
     An object of class tbl_df (inherits from tbl, data.frame) with 5000 rows and 20 columns.

<a id="page-107"></a>

## PDF page 107

<a id="p107-b001"></a>

<!-- p107-b001 -->
StatConnectSample                                  107

<a id="p107-b002"></a>

<!-- p107-b002 -->
StatConnectSample  Connect uncertain observations

<a id="p107-b003"></a>

<!-- p107-b003 -->
Description

<a id="p107-b004"></a>

<!-- p107-b004 -->
Identical to stat_connect, except that it will accept a distribution in place of any of the usual aes-
     thetics.

<a id="p107-b005"></a>

<!-- p107-b005 -->
Usage

<a id="p107-b006"></a>

<!-- p107-b006 -->
stat_connect_sample(
        mapping = NULL,
        data = NULL,
        geom = "path",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        connection = "hv",
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p107-b007"></a>

<!-- p107-b007 -->
)

<a id="p107-b008"></a>

<!-- p107-b008 -->
Arguments          Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping       TRUE (the default), it is combined with the default mapping at the top level of
     data          the plot. You must supply mapping if there is no plot mapping.

<a id="p107-b009"></a>

<!-- p107-b009 -->
geom          The data to be displayed in this layer. There are three options:
                   If NULL, the default, the data is inherited from the plot data as specified in the
                   call to ggplot().
                   A data.frame, or other object, will override the plot data. All objects will be
                   fortified to produce a data frame. See fortify() for which variables will be
                   created.
                   A function will be called with a single argument, the plot data. The return
                   value must be a data.frame, and will be used as the layer data. A function
                   can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p107-b010"></a>

<!-- p107-b010 -->
The geometric object to use to display the data for this layer. When using a
                   stat_*() function to construct a layer, the geom argument can be used to over-
                   ride the default coupling between stats and geoms. The geom argument accepts
                   the following:

<a id="p107-b011"></a>

<!-- p107-b011 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p107-b012"></a>

<!-- p107-b012 -->
• A string naming the geom. To give the geom as a string, strip the function
                        name of the geom_ prefix. For example, to use geom_point(), give the
                        geom as "point".

<a id="page-108"></a>

## PDF page 108

<a id="p108-b001"></a>

<!-- p108-b001 -->
108                                                                                      StatConnectSample
     position
                    • For more information and other ways to specify the geom, see the layer
     ...              geom documentation.

<a id="p108-b002"></a>

<!-- p108-b002 -->
times       A position adjustment to use on the data for this layer. This can be used in
     seed        various ways, including to prevent overplotting and improving the display. The
     connection  position argument accepts the following:

<a id="p108-b003"></a>

<!-- p108-b003 -->
• The result of calling a position function, such as position_jitter(). This
                      method allows for passing extra arguments to the position.

<a id="p108-b004"></a>

<!-- p108-b004 -->
• A string naming the position adjustment. To give the position as a string,
                      strip the function name of the position_ prefix. For example, to use
                      position_jitter(), give the position as "jitter".

<a id="p108-b005"></a>

<!-- p108-b005 -->
• For more information and other ways to specify the position, see the layer
                      position documentation.

<a id="p108-b006"></a>

<!-- p108-b006 -->
Other arguments passed on to layer()’s params argument. These arguments
                 broadly fall into one of 4 categories below. Notably, further arguments to the
                 position argument, or aesthetics that are required can not be passed through
                 .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p108-b007"></a>

<!-- p108-b007 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                      apply to the layer as a whole. For example, colour = "red" or linewidth
                      = 3. The geom’s documentation has an Aesthetics section that lists the
                      available options. The ’required’ aesthetics cannot be passed on to the
                      params. Please note that while passing unmapped aesthetics as vectors is
                      technically possible, the order and required length is not guaranteed to be
                      parallel to the input data.

<a id="p108-b008"></a>

<!-- p108-b008 -->
• When constructing a layer using a stat_*() function, the ... argument
                      can be used to pass on parameters to the geom part of the layer. An example
                      of this is stat_density(geom = "area", outline.type = "both"). The
                      geom’s documentation lists which parameters it can accept.

<a id="p108-b009"></a>

<!-- p108-b009 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                      argument can be used to pass on parameters to the stat part of the layer.
                      An example of this is geom_area(stat = "density", adjust = 0.5). The
                      stat’s documentation lists which parameters it can accept.

<a id="p108-b010"></a>

<!-- p108-b010 -->
• The key_glyph argument of layer() may also be passed on through ....
                      This can be one of the functions described as key glyphs, to change the
                      display of the layer in the legend.

<a id="p108-b011"></a>

<!-- p108-b011 -->
A parameter used to control the number of values sampled from each distribu-
                 tion.

<a id="p108-b012"></a>

<!-- p108-b012 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                 multiple layers.

<a id="p108-b013"></a>

<!-- p108-b013 -->
A specification of how two points are connected. Can be one of the folloing:

<a id="p108-b014"></a>

<!-- p108-b014 -->
• A string giving a named connection. These options are:
                        – "hv" to first jump horizontally, then vertically.
                        – "vh" to first jump vertically, then horizontally.
                        – "mid" to step half-way between adjacent x-values.
                        – "linear" to use a straight segment.

<a id="page-109"></a>

## PDF page 109

<a id="p109-b001"></a>

<!-- p109-b001 -->
StatEcdfSample                                                                                                   109

<a id="p109-b002"></a>

<!-- p109-b002 -->
na.rm               • A numeric matrix with two columns giving x and y coordinates respectively.
     show.legend           The coordinates should describe points on a path that connect point A at
     inherit.aes           location (0, 0) and point B at location (1, 1). At least one of these two
                           points is expected to be included in the coordinates.

<a id="p109-b003"></a>

<!-- p109-b003 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p109-b004"></a>

<!-- p109-b004 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p109-b005"></a>

<!-- p109-b005 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p109-b006"></a>

<!-- p109-b006 -->
Value
     A ggplot2 layer

<a id="p109-b007"></a>

<!-- p109-b007 -->
Examples

<a id="p109-b008"></a>

<!-- p109-b008 -->
# set up data
      library(ggplot2)
      x <- seq(0, 1, length.out = 20)[-1]
      smooth <- cbind(x, scales::rescale(1 / (1 + exp(-(x * 10 - 5)))))
      zigzag <- cbind(c(0.4, 0.6, 1), c(0.75, 0.25, 1))

<a id="p109-b009"></a>

<!-- p109-b009 -->
# ggplot
      ggplot(head(economics, 10), aes(date, unemploy)) +

<a id="p109-b010"></a>

<!-- p109-b010 -->
stat_connect(aes(colour = "zigzag"), connection = zigzag) +
         stat_connect(aes(colour = "smooth"), connection = smooth) +
         geom_point()
      # ggdibbler
      ggplot(head(uncertain_economics, 10), aes(date, unemploy)) +
         stat_connect_sample(aes(colour = "zigzag"), connection = zigzag, seed=64) +
         stat_connect_sample(aes(colour = "smooth"), connection = smooth, seed=64) +
         geom_point_sample(seed=64)

<a id="p109-b011"></a>

<!-- p109-b011 -->
StatEcdfSample        Compute uncertain empirical cumulative distributions

<a id="p109-b012"></a>

<!-- p109-b012 -->
Description
     Identical to stat_ecdf, except that it will accept a distribution in place of any of the usual aesthetics.

<a id="page-110"></a>

## PDF page 110

<a id="p110-b001"></a>

<!-- p110-b001 -->
110                             StatEcdfSample

<a id="p110-b002"></a>

<!-- p110-b002 -->
Usage

<a id="p110-b003"></a>

<!-- p110-b003 -->
stat_ecdf_sample(
        mapping = NULL,
        data = NULL,
        geom = "step",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        n = NULL,
        pad = TRUE,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p110-b004"></a>

<!-- p110-b004 -->
)

<a id="p110-b005"></a>

<!-- p110-b005 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p110-b006"></a>

<!-- p110-b006 -->
geom      The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
               fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p110-b007"></a>

<!-- p110-b007 -->
The geometric object to use to display the data for this layer. When using a
               stat_*() function to construct a layer, the geom argument can be used to over-
               ride the default coupling between stats and geoms. The geom argument accepts
               the following:

<a id="p110-b008"></a>

<!-- p110-b008 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p110-b009"></a>

<!-- p110-b009 -->
• A string naming the geom. To give the geom as a string, strip the function
                    name of the geom_ prefix. For example, to use geom_point(), give the
                    geom as "point".

<a id="p110-b010"></a>

<!-- p110-b010 -->
• For more information and other ways to specify the geom, see the layer
                    geom documentation.

<a id="p110-b011"></a>

<!-- p110-b011 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p110-b012"></a>

<!-- p110-b012 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="page-111"></a>

## PDF page 111

<a id="p111-b001"></a>

<!-- p111-b001 -->
StatEcdfSample                                                                                               111

<a id="p111-b002"></a>

<!-- p111-b002 -->
...             • A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
     times             position_jitter(), give the position as "jitter".
     seed
     n               • For more information and other ways to specify the position, see the layer
     pad               position documentation.
     na.rm
     show.legend  Other arguments passed on to layer()’s params argument. These arguments
     inherit.aes  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p111-b003"></a>

<!-- p111-b003 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p111-b004"></a>

<!-- p111-b004 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p111-b005"></a>

<!-- p111-b005 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p111-b006"></a>

<!-- p111-b006 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p111-b007"></a>

<!-- p111-b007 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p111-b008"></a>

<!-- p111-b008 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p111-b009"></a>

<!-- p111-b009 -->
if NULL, do not interpolate. If not NULL, this is the number of points to inter-
                  polate with.

<a id="p111-b010"></a>

<!-- p111-b010 -->
If TRUE, pad the ecdf with additional points (-Inf, 0) and (Inf, 1)

<a id="p111-b011"></a>

<!-- p111-b011 -->
If FALSE (the default), removes missing values with a warning. If TRUE silently
                  removes missing values.

<a id="p111-b012"></a>

<!-- p111-b012 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="p111-b013"></a>

<!-- p111-b013 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="page-112"></a>

## PDF page 112

<a id="p112-b001"></a>

<!-- p112-b001 -->
112                                                                    StatEllipseSample

<a id="p112-b002"></a>

<!-- p112-b002 -->
Examples

<a id="p112-b003"></a>

<!-- p112-b003 -->
library(ggplot2)
      library(dplyr)
      library(distributional)
      set.seed(44)
      # df
      df <- data.frame(

<a id="p112-b004"></a>

<!-- p112-b004 -->
x = c(rnorm(100, 0, 3), rnorm(100, 0, 10)),
         g = gl(2, 100)
      )
      uncertain_df <- df |>
         group_by(x) |>
         mutate(x = dist_normal(x, runif(1,0,5)),

<a id="p112-b005"></a>

<!-- p112-b005 -->
g_pred = dist_bernoulli(0.9-0.8*(2-as.numeric(g)))
         )
      # ggplot
      ggplot(df, aes(x)) +
         stat_ecdf(geom = "step")
      # ggdibbler
      ggplot(uncertain_df, aes(x)) +
         stat_ecdf_sample(geom = "step", alpha=0.3)

<a id="p112-b006"></a>

<!-- p112-b006 -->
# Multiple ECDFs
      # ggplot
      ggplot(df, aes(x, colour = g)) +

<a id="p112-b007"></a>

<!-- p112-b007 -->
stat_ecdf()
      # ggdibbler 1
      ggplot(uncertain_df, aes(x, colour = g)) +

<a id="p112-b008"></a>

<!-- p112-b008 -->
stat_ecdf_sample(alpha=0.3)

<a id="p112-b009"></a>

<!-- p112-b009 -->
StatEllipseSample  Compute normal data ellipses with uncertainty

<a id="p112-b010"></a>

<!-- p112-b010 -->
Description

<a id="p112-b011"></a>

<!-- p112-b011 -->
Identical to stat_ellipse, except that it will accept a distribution in place of any of the usual aesthetics.

<a id="p112-b012"></a>

<!-- p112-b012 -->
Usage

<a id="p112-b013"></a>

<!-- p112-b013 -->
stat_ellipse_sample(
        mapping = NULL,
        data = NULL,
        geom = "path",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        type = "t",
        level = 0.95,

<a id="page-113"></a>

## PDF page 113

<a id="p113-b001"></a>

<!-- p113-b001 -->
StatEllipseSample      113

<a id="p113-b002"></a>

<!-- p113-b002 -->
segments = 51,
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p113-b003"></a>

<!-- p113-b003 -->
Arguments          Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping       TRUE (the default), it is combined with the default mapping at the top level of
     data          the plot. You must supply mapping if there is no plot mapping.

<a id="p113-b004"></a>

<!-- p113-b004 -->
geom          The data to be displayed in this layer. There are three options:
                   If NULL, the default, the data is inherited from the plot data as specified in the
     position      call to ggplot().
                   A data.frame, or other object, will override the plot data. All objects will be
     ...           fortified to produce a data frame. See fortify() for which variables will be
                   created.
                   A function will be called with a single argument, the plot data. The return
                   value must be a data.frame, and will be used as the layer data. A function
                   can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p113-b005"></a>

<!-- p113-b005 -->
The geometric object to use to display the data for this layer. When using a
                   stat_*() function to construct a layer, the geom argument can be used to over-
                   ride the default coupling between stats and geoms. The geom argument accepts
                   the following:

<a id="p113-b006"></a>

<!-- p113-b006 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p113-b007"></a>

<!-- p113-b007 -->
• A string naming the geom. To give the geom as a string, strip the function
                        name of the geom_ prefix. For example, to use geom_point(), give the
                        geom as "point".

<a id="p113-b008"></a>

<!-- p113-b008 -->
• For more information and other ways to specify the geom, see the layer
                        geom documentation.

<a id="p113-b009"></a>

<!-- p113-b009 -->
A position adjustment to use on the data for this layer. This can be used in
                   various ways, including to prevent overplotting and improving the display. The
                   position argument accepts the following:

<a id="p113-b010"></a>

<!-- p113-b010 -->
• The result of calling a position function, such as position_jitter(). This
                        method allows for passing extra arguments to the position.

<a id="p113-b011"></a>

<!-- p113-b011 -->
• A string naming the position adjustment. To give the position as a string,
                        strip the function name of the position_ prefix. For example, to use
                        position_jitter(), give the position as "jitter".

<a id="p113-b012"></a>

<!-- p113-b012 -->
• For more information and other ways to specify the position, see the layer
                        position documentation.

<a id="p113-b013"></a>

<!-- p113-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
                   broadly fall into one of 4 categories below. Notably, further arguments to the
                   position argument, or aesthetics that are required can not be passed through
                   .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p113-b014"></a>

<!-- p113-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                        apply to the layer as a whole. For example, colour = "red" or linewidth

<a id="page-114"></a>

## PDF page 114

<a id="p114-b001"></a>

<!-- p114-b001 -->
114                     StatEllipseSample

<a id="p114-b002"></a>

<!-- p114-b002 -->
times                   = 3. The geom’s documentation has an Aesthetics section that lists the
     seed                    available options. The ’required’ aesthetics cannot be passed on to the
     type                    params. Please note that while passing unmapped aesthetics as vectors is
                             technically possible, the order and required length is not guaranteed to be
     level                   parallel to the input data.
     segments              • When constructing a layer using a stat_*() function, the ... argument
     na.rm                   can be used to pass on parameters to the geom part of the layer. An example
     show.legend             of this is stat_density(geom = "area", outline.type = "both"). The
                             geom’s documentation lists which parameters it can accept.
     inherit.aes           • Inversely, when constructing a layer using a geom_*() function, the ...
                             argument can be used to pass on parameters to the stat part of the layer.
                             An example of this is geom_area(stat = "density", adjust = 0.5). The
                             stat’s documentation lists which parameters it can accept.
                           • The key_glyph argument of layer() may also be passed on through ....
                             This can be one of the functions described as key glyphs, to change the
                             display of the layer in the legend.

<a id="p114-b003"></a>

<!-- p114-b003 -->
A parameter used to control the number of values sampled from each distribu-
                        tion.

<a id="p114-b004"></a>

<!-- p114-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                        multiple layers.

<a id="p114-b005"></a>

<!-- p114-b005 -->
The type of ellipse. The default "t" assumes a multivariate t-distribution, and
                        "norm" assumes a multivariate normal distribution. "euclid" draws a circle
                        with the radius equal to level, representing the euclidean distance from the
                        center. This ellipse probably won’t appear circular unless coord_fixed() is
                        applied.

<a id="p114-b006"></a>

<!-- p114-b006 -->
The level at which to draw an ellipse, or, if type="euclid", the radius of the
                        circle to be drawn.

<a id="p114-b007"></a>

<!-- p114-b007 -->
The number of segments to be used in drawing the ellipse.

<a id="p114-b008"></a>

<!-- p114-b008 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                        missing values are silently removed.

<a id="p114-b009"></a>

<!-- p114-b009 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                        any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                        can also be a named logical vector to finely select the aesthetics to display. To
                        include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                        levels are shown in legend, but unobserved levels are omitted.

<a id="p114-b010"></a>

<!-- p114-b010 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                        This is most useful for helper functions that define both data and aesthetics and
                        shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p114-b011"></a>

<!-- p114-b011 -->
Value
     A ggplot2 layer

<a id="p114-b012"></a>

<!-- p114-b012 -->
Examples
      library(ggplot2)

<a id="page-115"></a>

## PDF page 115

<a id="p115-b001"></a>

<!-- p115-b001 -->
StatIdentitySample                                                                   115

<a id="p115-b002"></a>

<!-- p115-b002 -->
library(distributional)
# ggplot
ggplot(faithful, aes(waiting, eruptions)) +

<a id="p115-b003"></a>

<!-- p115-b003 -->
geom_point() +
   stat_ellipse()
# ggdibbler
ggplot(uncertain_faithful, aes(waiting, eruptions)) +
   geom_point_sample() +
   stat_ellipse_sample()

<a id="p115-b004"></a>

<!-- p115-b004 -->
# ggplot
ggplot(faithful, aes(waiting, eruptions, color = eruptions > 3)) +

<a id="p115-b005"></a>

<!-- p115-b005 -->
geom_point() +
   stat_ellipse(type = "t")
# ggdibbler
ggplot(uncertain_faithful,

<a id="p115-b006"></a>

<!-- p115-b006 -->
aes(waiting, eruptions,
                color = dist_transformed(eruptions,function(x) x > 3, identity))) +

<a id="p115-b007"></a>

<!-- p115-b007 -->
geom_point_sample() +
   stat_ellipse_sample(type = "t") +
   labs(colour = "eruptions > 3")

<a id="p115-b008"></a>

<!-- p115-b008 -->
# ggplot
ggplot(faithful, aes(waiting, eruptions, fill = eruptions > 3)) +

<a id="p115-b009"></a>

<!-- p115-b009 -->
stat_ellipse(geom = "polygon")
# ggdibbler
ggplot(uncertain_faithful,

<a id="p115-b010"></a>

<!-- p115-b010 -->
aes(waiting, eruptions,
                fill = dist_transformed(eruptions, function(x) x > 3, identity))) +

<a id="p115-b011"></a>

<!-- p115-b011 -->
stat_ellipse_sample(geom = "polygon", alpha=0.1) +
   labs(fill = "eruptions > 3")

<a id="p115-b012"></a>

<!-- p115-b012 -->
StatIdentitySample Generates a sample from a distribution

<a id="p115-b013"></a>

<!-- p115-b013 -->
Description

<a id="p115-b014"></a>

<!-- p115-b014 -->
Can think of as the ggdibbler equivalent to "stat_identity". It is the default stat that we used for
     most geoms.

<a id="p115-b015"></a>

<!-- p115-b015 -->
Usage
     stat_identity_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,

<a id="page-116"></a>

## PDF page 116

<a id="p116-b001"></a>

<!-- p116-b001 -->
116                         StatIdentitySample

<a id="p116-b002"></a>

<!-- p116-b002 -->
seed = NULL,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE
     )

<a id="p116-b003"></a>

<!-- p116-b003 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p116-b004"></a>

<!-- p116-b004 -->
geom      The data to be displayed in this layer. There are three options:
               If NULL, the default, the data is inherited from the plot data as specified in the
     position  call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     ...       fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p116-b005"></a>

<!-- p116-b005 -->
The geometric object to use to display the data for this layer. When using a
               stat_*() function to construct a layer, the geom argument can be used to over-
               ride the default coupling between stats and geoms. The geom argument accepts
               the following:

<a id="p116-b006"></a>

<!-- p116-b006 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p116-b007"></a>

<!-- p116-b007 -->
• A string naming the geom. To give the geom as a string, strip the function
                    name of the geom_ prefix. For example, to use geom_point(), give the
                    geom as "point".

<a id="p116-b008"></a>

<!-- p116-b008 -->
• For more information and other ways to specify the geom, see the layer
                    geom documentation.

<a id="p116-b009"></a>

<!-- p116-b009 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p116-b010"></a>

<!-- p116-b010 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p116-b011"></a>

<!-- p116-b011 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="p116-b012"></a>

<!-- p116-b012 -->
• For more information and other ways to specify the position, see the layer
                    position documentation.

<a id="p116-b013"></a>

<!-- p116-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
               broadly fall into one of 4 categories below. Notably, further arguments to the
               position argument, or aesthetics that are required can not be passed through
               .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p116-b014"></a>

<!-- p116-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                    apply to the layer as a whole. For example, colour = "red" or linewidth

<a id="page-117"></a>

## PDF page 117

<a id="p117-b001"></a>

<!-- p117-b001 -->
StatIdentitySample                                                                     117

<a id="p117-b002"></a>

<!-- p117-b002 -->
times                    = 3. The geom’s documentation has an Aesthetics section that lists the
seed                     available options. The ’required’ aesthetics cannot be passed on to the
na.rm                    params. Please note that while passing unmapped aesthetics as vectors is
show.legend              technically possible, the order and required length is not guaranteed to be
                         parallel to the input data.
inherit.aes            • When constructing a layer using a stat_*() function, the ... argument
                         can be used to pass on parameters to the geom part of the layer. An example
                         of this is stat_density(geom = "area", outline.type = "both"). The
                         geom’s documentation lists which parameters it can accept.
                       • Inversely, when constructing a layer using a geom_*() function, the ...
                         argument can be used to pass on parameters to the stat part of the layer.
                         An example of this is geom_area(stat = "density", adjust = 0.5). The
                         stat’s documentation lists which parameters it can accept.
                       • The key_glyph argument of layer() may also be passed on through ....
                         This can be one of the functions described as key glyphs, to change the
                         display of the layer in the legend.

<a id="p117-b003"></a>

<!-- p117-b003 -->
A parameter used to control the number of values sampled from each distribu-
                    tion.

<a id="p117-b004"></a>

<!-- p117-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                    multiple layers.

<a id="p117-b005"></a>

<!-- p117-b005 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                    missing values are silently removed.

<a id="p117-b006"></a>

<!-- p117-b006 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                    any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                    can also be a named logical vector to finely select the aesthetics to display. To
                    include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                    levels are shown in legend, but unobserved levels are omitted.

<a id="p117-b007"></a>

<!-- p117-b007 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                    This is most useful for helper functions that define both data and aesthetics and
                    shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p117-b008"></a>

<!-- p117-b008 -->
Value
     A ggplot2 geom representing a point_sample which can be added to a ggplot object
     A ggplot2 layer

<a id="p117-b009"></a>

<!-- p117-b009 -->
Examples
      library(ggplot2)

<a id="p117-b010"></a>

<!-- p117-b010 -->
p <- ggplot(mtcars, aes(wt, mpg))
      p + stat_identity()

<a id="p117-b011"></a>

<!-- p117-b011 -->
q <- ggplot(uncertain_mtcars, aes(wt, mpg))
      q + stat_identity_sample(aes(colour = after_stat(drawID)))

<a id="page-118"></a>

## PDF page 118

<a id="p118-b001"></a>

<!-- p118-b001 -->
118                                                                  StatManualSample

<a id="p118-b002"></a>

<!-- p118-b002 -->
StatManualSample  Manually compute transformations with uncertainty

<a id="p118-b003"></a>

<!-- p118-b003 -->
Description

<a id="p118-b004"></a>

<!-- p118-b004 -->
Identical to stat_manual, except that it will accept a distribution in place of any of the usual aesthet-
     ics.

<a id="p118-b005"></a>

<!-- p118-b005 -->
Usage

<a id="p118-b006"></a>

<!-- p118-b006 -->
stat_manual_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        fun = identity,
        args = list(),
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p118-b007"></a>

<!-- p118-b007 -->
)

<a id="p118-b008"></a>

<!-- p118-b008 -->
Arguments         Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping      TRUE (the default), it is combined with the default mapping at the top level of
     data         the plot. You must supply mapping if there is no plot mapping.

<a id="p118-b009"></a>

<!-- p118-b009 -->
geom         The data to be displayed in this layer. There are three options:
                  If NULL, the default, the data is inherited from the plot data as specified in the
                  call to ggplot().
                  A data.frame, or other object, will override the plot data. All objects will be
                  fortified to produce a data frame. See fortify() for which variables will be
                  created.
                  A function will be called with a single argument, the plot data. The return
                  value must be a data.frame, and will be used as the layer data. A function
                  can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p118-b010"></a>

<!-- p118-b010 -->
The geometric object to use to display the data for this layer. When using a
                  stat_*() function to construct a layer, the geom argument can be used to over-
                  ride the default coupling between stats and geoms. The geom argument accepts
                  the following:

<a id="p118-b011"></a>

<!-- p118-b011 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="page-119"></a>

## PDF page 119

<a id="p119-b001"></a>

<!-- p119-b001 -->
StatManualSample  119

<a id="p119-b002"></a>

<!-- p119-b002 -->
position             • A string naming the geom. To give the geom as a string, strip the function
                       name of the geom_ prefix. For example, to use geom_point(), give the
...                    geom as "point".

<a id="p119-b003"></a>

<!-- p119-b003 -->
times                • For more information and other ways to specify the geom, see the layer
seed                   geom documentation.
fun
args              A position adjustment to use on the data for this layer. This can be used in
na.rm             various ways, including to prevent overplotting and improving the display. The
                  position argument accepts the following:

<a id="p119-b004"></a>

<!-- p119-b004 -->
• The result of calling a position function, such as position_jitter(). This
                       method allows for passing extra arguments to the position.

<a id="p119-b005"></a>

<!-- p119-b005 -->
• A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
                       position_jitter(), give the position as "jitter".

<a id="p119-b006"></a>

<!-- p119-b006 -->
• For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p119-b007"></a>

<!-- p119-b007 -->
Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p119-b008"></a>

<!-- p119-b008 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the
                       available options. The ’required’ aesthetics cannot be passed on to the
                       params. Please note that while passing unmapped aesthetics as vectors is
                       technically possible, the order and required length is not guaranteed to be
                       parallel to the input data.

<a id="p119-b009"></a>

<!-- p119-b009 -->
• When constructing a layer using a stat_*() function, the ... argument
                       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.

<a id="p119-b010"></a>

<!-- p119-b010 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.

<a id="p119-b011"></a>

<!-- p119-b011 -->
• The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p119-b012"></a>

<!-- p119-b012 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p119-b013"></a>

<!-- p119-b013 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p119-b014"></a>

<!-- p119-b014 -->
Function that takes a data frame as input and returns a data frame or data frame-
                  like list as output. The default (identity()) returns the data unchanged.

<a id="p119-b015"></a>

<!-- p119-b015 -->
A list of arguments to pass to the function given in fun.

<a id="p119-b016"></a>

<!-- p119-b016 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="page-120"></a>

## PDF page 120

<a id="p120-b001"></a>

<!-- p120-b001 -->
120                                                                                   StatManualSample

<a id="p120-b002"></a>

<!-- p120-b002 -->
show.legend      logical. Should this layer be included in the legends? NA, the default, includes if
     inherit.aes      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p120-b003"></a>

<!-- p120-b003 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p120-b004"></a>

<!-- p120-b004 -->
Value
     A ggplot2 layer

<a id="p120-b005"></a>

<!-- p120-b005 -->
Examples

<a id="p120-b006"></a>

<!-- p120-b006 -->
library(ggplot2)
      library(distributional)
      # A standard scatterplot
      p <- ggplot(mtcars,

<a id="p120-b007"></a>

<!-- p120-b007 -->
aes(disp, mpg, colour = factor(cyl))) +
         geom_point()

<a id="p120-b008"></a>

<!-- p120-b008 -->
q <- ggplot(uncertain_mtcars,
                        aes(disp, mpg,
                              colour = dist_transformed(cyl, factor, as.numeric))) +

<a id="p120-b009"></a>

<!-- p120-b009 -->
labs(colour="factor(cyl)") +
         geom_point_sample()

<a id="p120-b010"></a>

<!-- p120-b010 -->
# Using a custom function
      make_hull <- function(data) {

<a id="p120-b011"></a>

<!-- p120-b011 -->
hull <- chull(x = data$x, y = data$y)
         data.frame(x = data$x[hull], y = data$y[hull])
      }

<a id="p120-b012"></a>

<!-- p120-b012 -->
p + stat_manual(
         geom = "polygon",
         fun = make_hull,
         fill = NA

<a id="p120-b013"></a>

<!-- p120-b013 -->
)

<a id="p120-b014"></a>

<!-- p120-b014 -->
q + stat_manual_sample(
         geom = "polygon",
         fun = make_hull,
         fill = NA,

<a id="p120-b015"></a>

<!-- p120-b015 -->
)
      # Using the `transform` function with quoting
      p + stat_manual(

<a id="p120-b016"></a>

<!-- p120-b016 -->
geom = "segment",
         fun = transform,
         args = list(

<a id="p120-b017"></a>

<!-- p120-b017 -->
xend = quote(mean(x)),
            yend = quote(mean(y))

<a id="page-121"></a>

## PDF page 121

<a id="p121-b001"></a>

<!-- p121-b001 -->
StatQqLineSample                                             121

<a id="p121-b002"></a>

<!-- p121-b002 -->
)
)

<a id="p121-b003"></a>

<!-- p121-b003 -->
q + stat_manual_sample(
   geom = "segment",
   fun = transform,
   args = list(
      xend = quote(mean(x)),
      yend = quote(mean(y))
   )

<a id="p121-b004"></a>

<!-- p121-b004 -->
)

<a id="p121-b005"></a>

<!-- p121-b005 -->
# Using dplyr verbs with `vars()`
if (requireNamespace("dplyr", quietly = TRUE)) {

<a id="p121-b006"></a>

<!-- p121-b006 -->
# Get centroids with `summarise()`
   p + stat_manual(

<a id="p121-b007"></a>

<!-- p121-b007 -->
size = 10, shape = 21,
      fun = dplyr::summarise,
      args = vars(x = mean(x), y = mean(y))
   )

<a id="p121-b008"></a>

<!-- p121-b008 -->
q + stat_manual_sample(
      size = 10, shape = 21,
      fun = dplyr::summarise,
      args = vars(x = mean(x), y = mean(y))

<a id="p121-b009"></a>

<!-- p121-b009 -->
)
}

<a id="p121-b010"></a>

<!-- p121-b010 -->
StatQqLineSample  A quantile-quantile plot with uncertainty

<a id="p121-b011"></a>

<!-- p121-b011 -->
Description

<a id="p121-b012"></a>

<!-- p121-b012 -->
Identical to geom_qq, stat_qq, geom_gg_line, and stat_qq_line, except that they accept a distribu-
     tion in place of any of the usual aesthetics.

<a id="p121-b013"></a>

<!-- p121-b013 -->
Usage

<a id="p121-b014"></a>

<!-- p121-b014 -->
geom_qq_line_sample(
        mapping = NULL,
        data = NULL,
        geom = "abline",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        distribution = stats::qnorm,
        dparams = list(),

<a id="page-122"></a>

## PDF page 122

<a id="p122-b001"></a>

<!-- p122-b001 -->
122                                   StatQqLineSample

<a id="p122-b002"></a>

<!-- p122-b002 -->
line.p = c(0.25, 0.75),
        fullrange = FALSE,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE
     )

<a id="p122-b003"></a>

<!-- p122-b003 -->
stat_qq_line_sample(
        mapping = NULL,
        data = NULL,
        geom = "abline",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        distribution = stats::qnorm,
        dparams = list(),
        line.p = c(0.25, 0.75),
        fullrange = FALSE,
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p122-b004"></a>

<!-- p122-b004 -->
)

<a id="p122-b005"></a>

<!-- p122-b005 -->
geom_qq_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        distribution = stats::qnorm,
        dparams = list(),
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p122-b006"></a>

<!-- p122-b006 -->
)

<a id="p122-b007"></a>

<!-- p122-b007 -->
stat_qq_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        distribution = stats::qnorm,

<a id="page-123"></a>

## PDF page 123

<a id="p123-b001"></a>

<!-- p123-b001 -->
StatQqLineSample       123

<a id="p123-b002"></a>

<!-- p123-b002 -->
dparams = list(),
   na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p123-b003"></a>

<!-- p123-b003 -->
Arguments         Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping      TRUE (the default), it is combined with the default mapping at the top level of
     data         the plot. You must supply mapping if there is no plot mapping.

<a id="p123-b004"></a>

<!-- p123-b004 -->
geom         The data to be displayed in this layer. There are three options:
                  If NULL, the default, the data is inherited from the plot data as specified in the
     position     call to ggplot().
                  A data.frame, or other object, will override the plot data. All objects will be
     ...          fortified to produce a data frame. See fortify() for which variables will be
                  created.
                  A function will be called with a single argument, the plot data. The return
                  value must be a data.frame, and will be used as the layer data. A function
                  can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p123-b005"></a>

<!-- p123-b005 -->
The geometric object to use to display the data for this layer. When using a
                  stat_*() function to construct a layer, the geom argument can be used to over-
                  ride the default coupling between stats and geoms. The geom argument accepts
                  the following:

<a id="p123-b006"></a>

<!-- p123-b006 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p123-b007"></a>

<!-- p123-b007 -->
• A string naming the geom. To give the geom as a string, strip the function
                       name of the geom_ prefix. For example, to use geom_point(), give the
                       geom as "point".

<a id="p123-b008"></a>

<!-- p123-b008 -->
• For more information and other ways to specify the geom, see the layer
                       geom documentation.

<a id="p123-b009"></a>

<!-- p123-b009 -->
A position adjustment to use on the data for this layer. This can be used in
                  various ways, including to prevent overplotting and improving the display. The
                  position argument accepts the following:

<a id="p123-b010"></a>

<!-- p123-b010 -->
• The result of calling a position function, such as position_jitter(). This
                       method allows for passing extra arguments to the position.

<a id="p123-b011"></a>

<!-- p123-b011 -->
• A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
                       position_jitter(), give the position as "jitter".

<a id="p123-b012"></a>

<!-- p123-b012 -->
• For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p123-b013"></a>

<!-- p123-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p123-b014"></a>

<!-- p123-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth

<a id="page-124"></a>

## PDF page 124

<a id="p124-b001"></a>

<!-- p124-b001 -->
124                                                                           StatQqLineSample

<a id="p124-b002"></a>

<!-- p124-b002 -->
times                 = 3. The geom’s documentation has an Aesthetics section that lists the
     seed                  available options. The ’required’ aesthetics cannot be passed on to the
     distribution          params. Please note that while passing unmapped aesthetics as vectors is
     dparams               technically possible, the order and required length is not guaranteed to be
     line.p                parallel to the input data.
     fullrange           • When constructing a layer using a stat_*() function, the ... argument
     na.rm                 can be used to pass on parameters to the geom part of the layer. An example
     show.legend           of this is stat_density(geom = "area", outline.type = "both"). The
                           geom’s documentation lists which parameters it can accept.
     inherit.aes         • Inversely, when constructing a layer using a geom_*() function, the ...
                           argument can be used to pass on parameters to the stat part of the layer.
                           An example of this is geom_area(stat = "density", adjust = 0.5). The
                           stat’s documentation lists which parameters it can accept.
                         • The key_glyph argument of layer() may also be passed on through ....
                           This can be one of the functions described as key glyphs, to change the
                           display of the layer in the legend.

<a id="p124-b003"></a>

<!-- p124-b003 -->
A parameter used to control the number of values sampled from each distribu-
                      tion.

<a id="p124-b004"></a>

<!-- p124-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                      multiple layers.

<a id="p124-b005"></a>

<!-- p124-b005 -->
Distribution function to use, if x not specified

<a id="p124-b006"></a>

<!-- p124-b006 -->
Additional parameters passed on to distribution function.

<a id="p124-b007"></a>

<!-- p124-b007 -->
Vector of quantiles to use when fitting the Q-Q line, defaults defaults to c(.25,
                      .75).

<a id="p124-b008"></a>

<!-- p124-b008 -->
Should the q-q line span the full range of the plot, or just the data

<a id="p124-b009"></a>

<!-- p124-b009 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                      missing values are silently removed.

<a id="p124-b010"></a>

<!-- p124-b010 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                      any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                      can also be a named logical vector to finely select the aesthetics to display. To
                      include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                      levels are shown in legend, but unobserved levels are omitted.

<a id="p124-b011"></a>

<!-- p124-b011 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                      This is most useful for helper functions that define both data and aesthetics and
                      shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p124-b012"></a>

<!-- p124-b012 -->
Value
     A ggplot2 layer

<a id="p124-b013"></a>

<!-- p124-b013 -->
Examples

<a id="p124-b014"></a>

<!-- p124-b014 -->
library(ggplot2)
      library(distributional)
      df <- data.frame(y = rt(200, df = 5))
      uncertain_df <- data.frame(y=dist_normal(rt(200, df = 5), runif(200)))

<a id="page-125"></a>

## PDF page 125

<a id="p125-b001"></a>

<!-- p125-b001 -->
StatSummary2dSample                                 125

<a id="p125-b002"></a>

<!-- p125-b002 -->
# ggplot
p <- ggplot(df, aes(sample = y))
p + stat_qq() + stat_qq_line()

<a id="p125-b003"></a>

<!-- p125-b003 -->
# ggdibbler
q <- ggplot(uncertain_df, aes(sample = y))
q + stat_qq_sample() +

<a id="p125-b004"></a>

<!-- p125-b004 -->
stat_qq_line_sample()

<a id="p125-b005"></a>

<!-- p125-b005 -->
# Using to explore the distribution  of a variable
# ggplot                             = mpg)) +
ggplot(mtcars, aes(sample = mpg)) +

<a id="p125-b006"></a>

<!-- p125-b006 -->
stat_qq() +
   stat_qq_line()
# ggdibbler
ggplot(uncertain_mtcars, aes(sample
   stat_qq_sample() +
   stat_qq_line_sample()

<a id="p125-b007"></a>

<!-- p125-b007 -->
StatSummary2dSample Bin and summarise in 2d (rectangle & hexagons) with uncertain inputs

<a id="p125-b008"></a>

<!-- p125-b008 -->
Description

<a id="p125-b009"></a>

<!-- p125-b009 -->
Identical to stat_summary_2d, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p125-b010"></a>

<!-- p125-b010 -->
Usage

<a id="p125-b011"></a>

<!-- p125-b011 -->
stat_summary_2d_sample(
        mapping = NULL,
        data = NULL,
        geom = "tile",
        position = "identity_dodge",
        ...,
        times = 10,
        seed = NULL,
        binwidth = NULL,
        bins = 30,
        breaks = NULL,
        drop = TRUE,
        fun = "mean",
        fun.args = list(),
        boundary = 0,
        closed = NULL,
        center = NULL,
        na.rm = FALSE,

<a id="page-126"></a>

## PDF page 126

<a id="p126-b001"></a>

<!-- p126-b001 -->
126                             StatSummary2dSample

<a id="p126-b002"></a>

<!-- p126-b002 -->
show.legend = NA,
        inherit.aes = TRUE
     )

<a id="p126-b003"></a>

<!-- p126-b003 -->
stat_summary_hex_sample(
        mapping = NULL,
        data = NULL,
        geom = "hex",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,
        binwidth = NULL,
        bins = 30,
        drop = TRUE,
        fun = "mean",
        fun.args = list(),
        na.rm = FALSE,
        show.legend = NA,
        inherit.aes = TRUE

<a id="p126-b004"></a>

<!-- p126-b004 -->
)

<a id="p126-b005"></a>

<!-- p126-b005 -->
Arguments     Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping  TRUE (the default), it is combined with the default mapping at the top level of
     data     the plot. You must supply mapping if there is no plot mapping.

<a id="p126-b006"></a>

<!-- p126-b006 -->
geom     The data to be displayed in this layer. There are three options:
              If NULL, the default, the data is inherited from the plot data as specified in the
              call to ggplot().
              A data.frame, or other object, will override the plot data. All objects will be
              fortified to produce a data frame. See fortify() for which variables will be
              created.
              A function will be called with a single argument, the plot data. The return
              value must be a data.frame, and will be used as the layer data. A function
              can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p126-b007"></a>

<!-- p126-b007 -->
The geometric object to use to display the data for this layer. When using a
              stat_*() function to construct a layer, the geom argument can be used to over-
              ride the default coupling between stats and geoms. The geom argument accepts
              the following:

<a id="p126-b008"></a>

<!-- p126-b008 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p126-b009"></a>

<!-- p126-b009 -->
• A string naming the geom. To give the geom as a string, strip the function
                   name of the geom_ prefix. For example, to use geom_point(), give the
                   geom as "point".

<a id="p126-b010"></a>

<!-- p126-b010 -->
• For more information and other ways to specify the geom, see the layer
                   geom documentation.

<a id="page-127"></a>

## PDF page 127

<a id="p127-b001"></a>

<!-- p127-b001 -->
StatSummary2dSample  127

<a id="p127-b002"></a>

<!-- p127-b002 -->
position             A position adjustment to use on the data for this layer. This can be used in
...                  various ways, including to prevent overplotting and improving the display. The
                     position argument accepts the following:
times
seed                    • The result of calling a position function, such as position_jitter(). This
binwidth                  method allows for passing extra arguments to the position.
bins
                        • A string naming the position adjustment. To give the position as a string,
                          strip the function name of the position_ prefix. For example, to use
                          position_jitter(), give the position as "jitter".

<a id="p127-b003"></a>

<!-- p127-b003 -->
• For more information and other ways to specify the position, see the layer
                          position documentation.

<a id="p127-b004"></a>

<!-- p127-b004 -->
Other arguments passed on to layer()’s params argument. These arguments
                     broadly fall into one of 4 categories below. Notably, further arguments to the
                     position argument, or aesthetics that are required can not be passed through
                     .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p127-b005"></a>

<!-- p127-b005 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                          apply to the layer as a whole. For example, colour = "red" or linewidth
                          = 3. The geom’s documentation has an Aesthetics section that lists the
                          available options. The ’required’ aesthetics cannot be passed on to the
                          params. Please note that while passing unmapped aesthetics as vectors is
                          technically possible, the order and required length is not guaranteed to be
                          parallel to the input data.

<a id="p127-b006"></a>

<!-- p127-b006 -->
• When constructing a layer using a stat_*() function, the ... argument
                          can be used to pass on parameters to the geom part of the layer. An example
                          of this is stat_density(geom = "area", outline.type = "both"). The
                          geom’s documentation lists which parameters it can accept.

<a id="p127-b007"></a>

<!-- p127-b007 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                          argument can be used to pass on parameters to the stat part of the layer.
                          An example of this is geom_area(stat = "density", adjust = 0.5). The
                          stat’s documentation lists which parameters it can accept.

<a id="p127-b008"></a>

<!-- p127-b008 -->
• The key_glyph argument of layer() may also be passed on through ....
                          This can be one of the functions described as key glyphs, to change the
                          display of the layer in the legend.

<a id="p127-b009"></a>

<!-- p127-b009 -->
A parameter used to control the number of values sampled from each distribu-
                     tion.

<a id="p127-b010"></a>

<!-- p127-b010 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                     multiple layers.

<a id="p127-b011"></a>

<!-- p127-b011 -->
The width of the bins. Can be specified as a numeric value or as a function that
                     takes x after scale transformation as input and returns a single numeric value.
                     When specifying a function along with a grouping structure, the function will
                     be called once per group. The default is to use the number of bins in bins,
                     covering the range of the data. You should always override this value, exploring
                     multiple widths to find the best to illustrate the stories in your data.

<a id="p127-b012"></a>

<!-- p127-b012 -->
The bin width of a date variable is the number of days in each time; the bin
                     width of a time variable is the number of seconds.

<a id="p127-b013"></a>

<!-- p127-b013 -->
Number of bins. Overridden by binwidth. Defaults to 30.

<a id="page-128"></a>

## PDF page 128

<a id="p128-b001"></a>

<!-- p128-b001 -->
128                                                              StatSummary2dSample

<a id="p128-b002"></a>

<!-- p128-b002 -->
breaks            Alternatively, you can supply a numeric vector giving the bin boundaries. Over-
                       rides binwidth, bins, center, and boundary. Can also be a function that takes

<a id="p128-b003"></a>

<!-- p128-b003 -->
group-wise values as input and returns bin boundaries.

<a id="p128-b004"></a>

<!-- p128-b004 -->
drop              drop if the output of fun is NA.

<a id="p128-b005"></a>

<!-- p128-b005 -->
fun               function for summary.

<a id="p128-b006"></a>

<!-- p128-b006 -->
fun.args          A list of extra arguments to pass to fun

<a id="p128-b007"></a>

<!-- p128-b007 -->
closed            One of "right" or "left" indicating whether right or left edges of bins are

<a id="p128-b008"></a>

<!-- p128-b008 -->
included in the bin.

<a id="p128-b009"></a>

<!-- p128-b009 -->
center, boundary

<a id="p128-b010"></a>

<!-- p128-b010 -->
bin position specifiers. Only one, center or boundary, may be specified for a
                       single plot. center specifies the center of one of the bins. boundary specifies

<a id="p128-b011"></a>

<!-- p128-b011 -->
the boundary between two bins. Note that if either is above or below the range of
                       the data, things will be shifted by the appropriate integer multiple of binwidth.
                       For example, to center on integers use binwidth = 1 and center = 0, even if 0 is

<a id="p128-b012"></a>

<!-- p128-b012 -->
outside the range of the data. Alternatively, this same alignment can be specified
                       with binwidth = 1 and boundary = 0.5, even if 0.5 is outside the range of the

<a id="p128-b013"></a>

<!-- p128-b013 -->
data.

<a id="p128-b014"></a>

<!-- p128-b014 -->
na.rm             If FALSE, the default, missing values are removed with a warning. If TRUE,
                       missing values are silently removed.

<a id="p128-b015"></a>

<!-- p128-b015 -->
show.legend       logical. Should this layer be included in the legends? NA, the default, includes if
                       any aesthetics are mapped. FALSE never includes, and TRUE always includes. It

<a id="p128-b016"></a>

<!-- p128-b016 -->
can also be a named logical vector to finely select the aesthetics to display. To
                       include legend keys for all levels, even when no data exists, use TRUE. If NA, all

<a id="p128-b017"></a>

<!-- p128-b017 -->
levels are shown in legend, but unobserved levels are omitted.

<a id="p128-b018"></a>

<!-- p128-b018 -->
inherit.aes       If FALSE, overrides the default aesthetics, rather than combining with them.

<a id="p128-b019"></a>

<!-- p128-b019 -->
This is most useful for helper functions that define both data and aesthetics and
                       shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p128-b020"></a>

<!-- p128-b020 -->
Examples

<a id="p128-b021"></a>

<!-- p128-b021 -->
library(ggplot2)
      d <- ggplot(smaller_diamonds,

<a id="p128-b022"></a>

<!-- p128-b022 -->
aes(carat, depth, z = price))
      d + stat_summary_2d()

<a id="p128-b023"></a>

<!-- p128-b023 -->
b <- ggplot(smaller_uncertain_diamonds,
                        aes(carat, depth, z = price))

<a id="p128-b024"></a>

<!-- p128-b024 -->
b + stat_summary_2d_sample()

<a id="p128-b025"></a>

<!-- p128-b025 -->
# summary_hex
      d + stat_summary_hex(fun = ~ sum(.x^2))
      b + stat_summary_hex_sample(fun = ~ sum(.x^2), alpha=0.3)

<a id="page-129"></a>

## PDF page 129

<a id="p129-b001"></a>

<!-- p129-b001 -->
StatSummaryBinSample  129

<a id="p129-b002"></a>

<!-- p129-b002 -->
StatSummaryBinSample Summarise y values at unique/binned x with uncertainty

<a id="p129-b003"></a>

<!-- p129-b003 -->
Description

<a id="p129-b004"></a>

<!-- p129-b004 -->
Identical to stat_summary, except that it will accept a distribution in place of any of the usual
     aesthetics.

<a id="p129-b005"></a>

<!-- p129-b005 -->
Usage

<a id="p129-b006"></a>

<!-- p129-b006 -->
stat_summary_bin_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        geom = "pointrange",
        position = "identity",
        ...,
        fun.data = NULL,
        fun = NULL,
        fun.max = NULL,
        fun.min = NULL,
        fun.args = list(),
        bins = 30,
        binwidth = NULL,
        breaks = NULL,
        na.rm = FALSE,
        orientation = NA,
        show.legend = NA,
        inherit.aes = TRUE,
        fun.y = deprecated(),
        fun.ymin = deprecated(),
        fun.ymax = deprecated()

<a id="p129-b007"></a>

<!-- p129-b007 -->
)

<a id="p129-b008"></a>

<!-- p129-b008 -->
stat_summary_sample(
        mapping = NULL,
        data = NULL,
        times = 10,
        seed = NULL,
        geom = "pointrange",
        position = "identity",
        ...,
        fun.data = NULL,
        fun = NULL,
        fun.max = NULL,
        fun.min = NULL,

<a id="page-130"></a>

## PDF page 130

<a id="p130-b001"></a>

<!-- p130-b001 -->
130                               StatSummaryBinSample

<a id="p130-b002"></a>

<!-- p130-b002 -->
fun.args = list(),
        na.rm = FALSE,
        orientation = NA,
        show.legend = NA,
        inherit.aes = TRUE,
        fun.y = deprecated(),
        fun.ymin = deprecated(),
        fun.ymax = deprecated()
     )

<a id="p130-b003"></a>

<!-- p130-b003 -->
Arguments      Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping   TRUE (the default), it is combined with the default mapping at the top level of
     data      the plot. You must supply mapping if there is no plot mapping.

<a id="p130-b004"></a>

<!-- p130-b004 -->
times     The data to be displayed in this layer. There are three options:
     seed      If NULL, the default, the data is inherited from the plot data as specified in the
     geom      call to ggplot().
               A data.frame, or other object, will override the plot data. All objects will be
     position  fortified to produce a data frame. See fortify() for which variables will be
               created.
               A function will be called with a single argument, the plot data. The return
               value must be a data.frame, and will be used as the layer data. A function
               can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p130-b005"></a>

<!-- p130-b005 -->
A parameter used to control the number of values sampled from each distribu-
               tion.

<a id="p130-b006"></a>

<!-- p130-b006 -->
Set the seed for the layers random draw, allows you to plot the same draw across
               multiple layers.

<a id="p130-b007"></a>

<!-- p130-b007 -->
The geometric object to use to display the data for this layer. When using a
               stat_*() function to construct a layer, the geom argument can be used to over-
               ride the default coupling between stats and geoms. The geom argument accepts
               the following:

<a id="p130-b008"></a>

<!-- p130-b008 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p130-b009"></a>

<!-- p130-b009 -->
• A string naming the geom. To give the geom as a string, strip the function
                    name of the geom_ prefix. For example, to use geom_point(), give the
                    geom as "point".

<a id="p130-b010"></a>

<!-- p130-b010 -->
• For more information and other ways to specify the geom, see the layer
                    geom documentation.

<a id="p130-b011"></a>

<!-- p130-b011 -->
A position adjustment to use on the data for this layer. This can be used in
               various ways, including to prevent overplotting and improving the display. The
               position argument accepts the following:

<a id="p130-b012"></a>

<!-- p130-b012 -->
• The result of calling a position function, such as position_jitter(). This
                    method allows for passing extra arguments to the position.

<a id="p130-b013"></a>

<!-- p130-b013 -->
• A string naming the position adjustment. To give the position as a string,
                    strip the function name of the position_ prefix. For example, to use
                    position_jitter(), give the position as "jitter".

<a id="page-131"></a>

## PDF page 131

<a id="p131-b001"></a>

<!-- p131-b001 -->
StatSummaryBinSample                                                    131

<a id="p131-b002"></a>

<!-- p131-b002 -->
• For more information and other ways to specify the position, see the layer
                        position documentation.

<a id="p131-b003"></a>

<!-- p131-b003 -->
...          Other arguments passed on to layer()’s params argument. These arguments

<a id="p131-b004"></a>

<!-- p131-b004 -->
broadly fall into one of 4 categories below. Notably, further arguments to the

<a id="p131-b005"></a>

<!-- p131-b005 -->
position argument, or aesthetics that are required can not be passed through

<a id="p131-b006"></a>

<!-- p131-b006 -->
.... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p131-b007"></a>

<!-- p131-b007 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                        apply to the layer as a whole. For example, colour = "red" or linewidth
                        = 3. The geom’s documentation has an Aesthetics section that lists the

<a id="p131-b008"></a>

<!-- p131-b008 -->
available options. The ’required’ aesthetics cannot be passed on to the
                        params. Please note that while passing unmapped aesthetics as vectors is

<a id="p131-b009"></a>

<!-- p131-b009 -->
technically possible, the order and required length is not guaranteed to be

<a id="p131-b010"></a>

<!-- p131-b010 -->
parallel to the input data.

<a id="p131-b011"></a>

<!-- p131-b011 -->
• When constructing a layer using a stat_*() function, the ... argument
                        can be used to pass on parameters to the geom part of the layer. An example
                        of this is stat_density(geom = "area", outline.type = "both"). The

<a id="p131-b012"></a>

<!-- p131-b012 -->
geom’s documentation lists which parameters it can accept.

<a id="p131-b013"></a>

<!-- p131-b013 -->
• Inversely, when constructing a layer using a geom_*() function, the ...
                        argument can be used to pass on parameters to the stat part of the layer.
                        An example of this is geom_area(stat = "density", adjust = 0.5). The

<a id="p131-b014"></a>

<!-- p131-b014 -->
stat’s documentation lists which parameters it can accept.

<a id="p131-b015"></a>

<!-- p131-b015 -->
• The key_glyph argument of layer() may also be passed on through ....

<a id="p131-b016"></a>

<!-- p131-b016 -->
This can be one of the functions described as key glyphs, to change the

<a id="p131-b017"></a>

<!-- p131-b017 -->
display of the layer in the legend.

<a id="p131-b018"></a>

<!-- p131-b018 -->
fun.data     A function that is given the complete data and should return a data frame with
             variables ymin, y, and ymax.

<a id="p131-b019"></a>

<!-- p131-b019 -->
fun.min, fun, fun.max

<a id="p131-b020"></a>

<!-- p131-b020 -->
Alternatively, supply three individual functions that are each passed a vector of

<a id="p131-b021"></a>

<!-- p131-b021 -->
values and should return a single number.

<a id="p131-b022"></a>

<!-- p131-b022 -->
fun.args     Optional additional arguments passed on to the functions.

<a id="p131-b023"></a>

<!-- p131-b023 -->
bins         Number of bins. Overridden by binwidth. Defaults to 30.

<a id="p131-b024"></a>

<!-- p131-b024 -->
binwidth     The width of the bins. Can be specified as a numeric value or as a function that
             takes x after scale transformation as input and returns a single numeric value.
             When specifying a function along with a grouping structure, the function will
             be called once per group. The default is to use the number of bins in bins,
             covering the range of the data. You should always override this value, exploring
             multiple widths to find the best to illustrate the stories in your data.

<a id="p131-b025"></a>

<!-- p131-b025 -->
The bin width of a date variable is the number of days in each time; the bin
             width of a time variable is the number of seconds.

<a id="p131-b026"></a>

<!-- p131-b026 -->
breaks       Alternatively, you can supply a numeric vector giving the bin boundaries. Over-
             rides binwidth and bins.

<a id="p131-b027"></a>

<!-- p131-b027 -->
na.rm        If FALSE, the default, missing values are removed with a warning. If TRUE,
             missing values are silently removed.

<a id="p131-b028"></a>

<!-- p131-b028 -->
orientation  The orientation of the layer. The default (NA) automatically determines the ori-
             entation from the aesthetic mapping. In the rare event that this fails it can be

<a id="page-132"></a>

## PDF page 132

<a id="p132-b001"></a>

<!-- p132-b001 -->
132                                                                       StatUniqueSample

<a id="p132-b002"></a>

<!-- p132-b002 -->
given explicitly by setting orientation to either "x" or "y". See the Orienta-
                  tion section for more detail.

<a id="p132-b003"></a>

<!-- p132-b003 -->
show.legend  logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It

<a id="p132-b004"></a>

<!-- p132-b004 -->
can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all

<a id="p132-b005"></a>

<!-- p132-b005 -->
levels are shown in legend, but unobserved levels are omitted.

<a id="p132-b006"></a>

<!-- p132-b006 -->
inherit.aes If FALSE, overrides the default aesthetics, rather than combining with them.
                            This is most useful for helper functions that define both data and aesthetics and
                            shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p132-b007"></a>

<!-- p132-b007 -->
fun.ymin, fun.y, fun.ymax

<a id="p132-b008"></a>

<!-- p132-b008 -->
[Deprecated] Use the versions specified above instead.

<a id="p132-b009"></a>

<!-- p132-b009 -->
Examples

<a id="p132-b010"></a>

<!-- p132-b010 -->
library(ggplot2)
      library(distributional)
      d <- ggplot(mtcars, aes(cyl, mpg)) + geom_point()
      b <- ggplot(uncertain_mtcars, aes(cyl, mpg)) + geom_point_sample(seed=4)

<a id="p132-b011"></a>

<!-- p132-b011 -->
d + stat_summary(fun = "median", colour = "red", geom = "point")
      b + stat_summary_sample(fun = "median", colour = "red", geom = "point")

<a id="p132-b012"></a>

<!-- p132-b012 -->
d + aes(colour = factor(vs)) + stat_summary(fun = mean, geom="line")
      b + aes(colour = dist_transformed(vs, factor, as.numeric)) +

<a id="p132-b013"></a>

<!-- p132-b013 -->
stat_summary_sample(fun = mean, geom="line", seed=4) +
         labs(colour = "factor(vs)")

<a id="p132-b014"></a>

<!-- p132-b014 -->
StatUniqueSample  Remove duplicates (with uncertainty?)

<a id="p132-b015"></a>

<!-- p132-b015 -->
Description

<a id="p132-b016"></a>

<!-- p132-b016 -->
Identical to stat_unique, except that it will accept a distribution in place of any of the usual aesthet-
     ics. Note that the values will only be unique within each draw, (at the final plot level you might still
     have double ups).

<a id="p132-b017"></a>

<!-- p132-b017 -->
Usage

<a id="p132-b018"></a>

<!-- p132-b018 -->
stat_unique_sample(
        mapping = NULL,
        data = NULL,
        geom = "point",
        position = "identity",
        ...,
        times = 10,
        seed = NULL,

<a id="page-133"></a>

## PDF page 133

<a id="p133-b001"></a>

<!-- p133-b001 -->
StatUniqueSample       133

<a id="p133-b002"></a>

<!-- p133-b002 -->
na.rm = FALSE,
   show.legend = NA,
   inherit.aes = TRUE
)

<a id="p133-b003"></a>

<!-- p133-b003 -->
Arguments         Set of aesthetic mappings created by aes(). If specified and inherit.aes =
     mapping      TRUE (the default), it is combined with the default mapping at the top level of
     data         the plot. You must supply mapping if there is no plot mapping.

<a id="p133-b004"></a>

<!-- p133-b004 -->
geom         The data to be displayed in this layer. There are three options:
                  If NULL, the default, the data is inherited from the plot data as specified in the
     position     call to ggplot().
                  A data.frame, or other object, will override the plot data. All objects will be
     ...          fortified to produce a data frame. See fortify() for which variables will be
                  created.
                  A function will be called with a single argument, the plot data. The return
                  value must be a data.frame, and will be used as the layer data. A function
                  can be created from a formula (e.g. ~ head(.x, 10)).

<a id="p133-b005"></a>

<!-- p133-b005 -->
The geometric object to use to display the data for this layer. When using a
                  stat_*() function to construct a layer, the geom argument can be used to over-
                  ride the default coupling between stats and geoms. The geom argument accepts
                  the following:

<a id="p133-b006"></a>

<!-- p133-b006 -->
• A Geom ggproto subclass, for example GeomPoint.

<a id="p133-b007"></a>

<!-- p133-b007 -->
• A string naming the geom. To give the geom as a string, strip the function
                       name of the geom_ prefix. For example, to use geom_point(), give the
                       geom as "point".

<a id="p133-b008"></a>

<!-- p133-b008 -->
• For more information and other ways to specify the geom, see the layer
                       geom documentation.

<a id="p133-b009"></a>

<!-- p133-b009 -->
A position adjustment to use on the data for this layer. This can be used in
                  various ways, including to prevent overplotting and improving the display. The
                  position argument accepts the following:

<a id="p133-b010"></a>

<!-- p133-b010 -->
• The result of calling a position function, such as position_jitter(). This
                       method allows for passing extra arguments to the position.

<a id="p133-b011"></a>

<!-- p133-b011 -->
• A string naming the position adjustment. To give the position as a string,
                       strip the function name of the position_ prefix. For example, to use
                       position_jitter(), give the position as "jitter".

<a id="p133-b012"></a>

<!-- p133-b012 -->
• For more information and other ways to specify the position, see the layer
                       position documentation.

<a id="p133-b013"></a>

<!-- p133-b013 -->
Other arguments passed on to layer()’s params argument. These arguments
                  broadly fall into one of 4 categories below. Notably, further arguments to the
                  position argument, or aesthetics that are required can not be passed through
                  .... Unknown arguments that are not part of the 4 categories below are ignored.

<a id="p133-b014"></a>

<!-- p133-b014 -->
• Static aesthetics that are not mapped to a scale, but are at a fixed value and
                       apply to the layer as a whole. For example, colour = "red" or linewidth
                       = 3. The geom’s documentation has an Aesthetics section that lists the

<a id="page-134"></a>

## PDF page 134

<a id="p134-b001"></a>

<!-- p134-b001 -->
134                                                               StatUniqueSample

<a id="p134-b002"></a>

<!-- p134-b002 -->
times             available options. The ’required’ aesthetics cannot be passed on to the
     seed              params. Please note that while passing unmapped aesthetics as vectors is
     na.rm             technically possible, the order and required length is not guaranteed to be
     show.legend       parallel to the input data.
                     • When constructing a layer using a stat_*() function, the ... argument
     inherit.aes       can be used to pass on parameters to the geom part of the layer. An example
                       of this is stat_density(geom = "area", outline.type = "both"). The
                       geom’s documentation lists which parameters it can accept.
                     • Inversely, when constructing a layer using a geom_*() function, the ...
                       argument can be used to pass on parameters to the stat part of the layer.
                       An example of this is geom_area(stat = "density", adjust = 0.5). The
                       stat’s documentation lists which parameters it can accept.
                     • The key_glyph argument of layer() may also be passed on through ....
                       This can be one of the functions described as key glyphs, to change the
                       display of the layer in the legend.

<a id="p134-b003"></a>

<!-- p134-b003 -->
A parameter used to control the number of values sampled from each distribu-
                  tion.

<a id="p134-b004"></a>

<!-- p134-b004 -->
Set the seed for the layers random draw, allows you to plot the same draw across
                  multiple layers.

<a id="p134-b005"></a>

<!-- p134-b005 -->
If FALSE, the default, missing values are removed with a warning. If TRUE,
                  missing values are silently removed.

<a id="p134-b006"></a>

<!-- p134-b006 -->
logical. Should this layer be included in the legends? NA, the default, includes if
                  any aesthetics are mapped. FALSE never includes, and TRUE always includes. It
                  can also be a named logical vector to finely select the aesthetics to display. To
                  include legend keys for all levels, even when no data exists, use TRUE. If NA, all
                  levels are shown in legend, but unobserved levels are omitted.

<a id="p134-b007"></a>

<!-- p134-b007 -->
If FALSE, overrides the default aesthetics, rather than combining with them.
                  This is most useful for helper functions that define both data and aesthetics and
                  shouldn’t inherit behaviour from the default plot specification, e.g. annotation_borders().

<a id="p134-b008"></a>

<!-- p134-b008 -->
Examples

<a id="p134-b009"></a>

<!-- p134-b009 -->
library(ggplot2)
      # ggplot
      ggplot(mtcars, aes(vs, am)) +

<a id="p134-b010"></a>

<!-- p134-b010 -->
geom_point(alpha = 0.1)
      # ggdibbler
      ggplot(uncertain_mtcars, aes(vs, am)) +

<a id="p134-b011"></a>

<!-- p134-b011 -->
geom_point_sample(alpha = 0.01)

<a id="p134-b012"></a>

<!-- p134-b012 -->
# ggplot
      ggplot(mtcars, aes(vs, am)) +

<a id="p134-b013"></a>

<!-- p134-b013 -->
geom_point(alpha = 0.1, stat = "unique")
      # ggdibbler
      ggplot(uncertain_mtcars, aes(vs, am)) +

<a id="p134-b014"></a>

<!-- p134-b014 -->
geom_point_sample(alpha = 0.01, stat = "unique_sample")

<a id="page-135"></a>

## PDF page 135

<a id="p135-b001"></a>

<!-- p135-b001 -->
toy_temp       135

<a id="p135-b002"></a>

<!-- p135-b002 -->
toy_temp       A toy data set that has the ambient temperature as measured by a
               collection of citizen scientists for each Iowa county

<a id="p135-b003"></a>

<!-- p135-b003 -->
Description
     There are several measurements for each county, with no location marker for individual scientists
     to preserve anonyminity. Counties can have different numbers of observations as well as a different
     levels of variance between the observations in the county.

<a id="p135-b004"></a>

<!-- p135-b004 -->
Format
     A tibble with 99 observations and 4 variables

<a id="p135-b005"></a>

<!-- p135-b005 -->
county_name the name of each Iowa county
     recorded_temp the ambient temperature recorded by the citizen scientist
     scientistID the ID number for the scientist who made the recording
     county_geometry the shape file for each county of Iowa
     county_longitude the centroid longitude for each county of Iowa
     county_latitude the centroid latitude for each county of Iowa

<a id="p135-b006"></a>

<!-- p135-b006 -->
toy_temp_dist  A toy data set that provides data for a map with the temperature of
               each area represented by a random variable.

<a id="p135-b007"></a>

<!-- p135-b007 -->
Description
     The map shows a wave pattern in temperature on the state of Iowa. Each estimate also has an
     uncertainty component added, and is represented as a distribution

<a id="p135-b008"></a>

<!-- p135-b008 -->
Format
     A tibble with 99 observations and 4 variables
     county_name the name of each Iowa county
     temp_dist the temperature of each county as a distribution
     county_geometry the shape file for each county of Iowa

<a id="page-136"></a>

## PDF page 136

<a id="p136-b001"></a>

<!-- p136-b001 -->
136                                                                               uncertain_faithful

<a id="p136-b002"></a>

<!-- p136-b002 -->
uncertain_economics An uncertain version of the economics data from‘ggplot2‘

<a id="p136-b003"></a>

<!-- p136-b003 -->
Description
     This dataset is identical to the economics data, except that every variable in the data set is repre-
     sented by a normal random variable. The original ‘economics‘ dataset is based on real US economic
     time series data, but the uncertainty we added is hypothetical and included for illustrative purposes.

<a id="p136-b004"></a>

<!-- p136-b004 -->
Usage
     uncertain_economics_long

<a id="p136-b005"></a>

<!-- p136-b005 -->
Format
     A data frame with almost 574 observations and 6 variables:
     date A deterministic variable - Month of data collection
     pce Normal random variable - personal consumption expenditures, in billions of dollars
     pop Normal random variable - total population, in thousands
     psavert Normal random variable - personal savings rate
     uempmed Normal random variable - median duration of unemployment, in weeks
     unemploy Normal random variable - number of unemployed in thousands
     An object of class tbl_df (inherits from tbl, data.frame) with 2870 rows and 4 columns.

<a id="p136-b006"></a>

<!-- p136-b006 -->
uncertain_faithful Old Faithful data with uncertainty

<a id="p136-b007"></a>

<!-- p136-b007 -->
Description
     The old faithful data from the datasets package but with added uncertainty.

<a id="p136-b008"></a>

<!-- p136-b008 -->
Format
     A data frame:
     eruptions Eruption time in mins
     waiting Waiting time to next eruption in mins

<a id="page-137"></a>

## PDF page 137

<a id="p137-b001"></a>

<!-- p137-b001 -->
uncertain_faithfuld                                                            137

<a id="p137-b002"></a>

<!-- p137-b002 -->
uncertain_faithfuld 2d density estimate of Old Faithful data with uncertainty

<a id="p137-b003"></a>

<!-- p137-b003 -->
Description

<a id="p137-b004"></a>

<!-- p137-b004 -->
A 2d density estimate of the waiting and eruptions variables data faithful. Unlike other uncertain
     datasets, the only uncertain variable is density. Since this is based on a model, it wouldn’t make
     sense for erruptions or waiting to be represented as random variables.

<a id="p137-b005"></a>

<!-- p137-b005 -->
Format

<a id="p137-b006"></a>

<!-- p137-b006 -->
A data frame with 5,625 observations and 3 variables:
     eruptions Eruption time in mins
     waiting Waiting time to next eruption in mins
     density0 A 2d density estimate that is normally distributed with a low variance
     density A 2d density estimate that is normally distributed with a medium variance
     density2 A 2d density estimate that is normally distributed with a high variance

<a id="p137-b007"></a>

<!-- p137-b007 -->
uncertain_mpg        An uncertain version of the MPG data from ‘ggplot2‘

<a id="p137-b008"></a>

<!-- p137-b008 -->
Description

<a id="p137-b009"></a>

<!-- p137-b009 -->
This dataset is based on the Fuel economy data from 1999 to 2008 from ‘ggplot2‘, but every value is
     represented by a distribution. Every variable in the data set is represetned by a categorical, discrete,
     or continuous random variable. The original MPG dataset in ggplot is a real a subset of the fuel
     economy data from the EPA, but the uncertainty is hypothetical uncertainty for each data type,
     added by us for illustrative purposes.

<a id="p137-b010"></a>

<!-- p137-b010 -->
Format

<a id="p137-b011"></a>

<!-- p137-b011 -->
A data frame with 234 rows and 11 variables:

<a id="p137-b012"></a>

<!-- p137-b012 -->
manufacturer manufacturer, as a categorical random variable
     model model name as a categorical random variable
     displ engine displacement, as a uniform random variable to represent bounded data
     year year of manufacture, as a sample of possible years
     cyl number of cylinders, as a categorical random variable
     trans type of transmission, as a categorical random variable
     drv the type of drive train, as a categorical random variable
     cty city miles per gallon, as a discrete random variable
     hwy highway miles per gallon, as a discrete random variable
     fl fuel type, as a categorical random variable
     class "type" of car, as a categorical random variable

<a id="page-138"></a>

## PDF page 138

<a id="p138-b001"></a>

<!-- p138-b001 -->
138                                                          walktober

<a id="p138-b002"></a>

<!-- p138-b002 -->
uncertain_mtcars  An uncertain version of the mtcars data from base R ‘datasets‘

<a id="p138-b003"></a>

<!-- p138-b003 -->
Description

<a id="p138-b004"></a>

<!-- p138-b004 -->
This dataset is identical to the mtcars data, except that every variable in the data set is represented
     by a categorical, discrete, or continuous random variable. The original ‘mtcars‘ dataset in datasets
     is based on real data extracted from the 1974 Motor Trend US magazine, but the uncertainty we
     added is hypothetical and included for illustrative purposes.

<a id="p138-b005"></a>

<!-- p138-b005 -->
Format

<a id="p138-b006"></a>

<!-- p138-b006 -->
A data frame with 32 observations and 11 variables:

<a id="p138-b007"></a>

<!-- p138-b007 -->
mpg Uniform random variable - Miles/(US) gallon as
     cyl Categorical random variable - Number of cylinders
     disp Uniform random variable - Displacement (cu.in.)
     hp Normal random variable - Gross horsepower
     drat Uniform random variable - Rear axle ratio
     wt Uniform random variable - Weight (1000 lbs)
     qsec Uniform random variable - 1/4 mile time
     vs Bernouli random variable - Engine (0 = V-shaped, 1 = straight)
     am Bernouli random variable - Transmission (0 = automatic, 1 = manual)
     gear Categorical random variable - Number of forward gears
     carb Categorical random variable- Number of carburetors

<a id="p138-b008"></a>

<!-- p138-b008 -->
walktober         Step Counts from Walktober 2025 Challenge

<a id="p138-b009"></a>

<!-- p138-b009 -->
Description
     Daily step counts during October 2025 for five teams of four people competing in the Walktober
     2025 Challenge.

<a id="p138-b010"></a>

<!-- p138-b010 -->
Format
     A data frame with 744 observations and 4 variables:
     team Team name
     name Name of team member
     date Date steps were recorded
     steps Number of steps recorded on ‘date‘

<a id="page-139"></a>

## PDF page 139

<a id="p139-b001"></a>

<!-- p139-b001 -->
Index

<a id="p139-b002"></a>

<!-- p139-b002 -->
∗ datasets                                                coord_cartesian(), 101
      geom_bar_sample, 6
      geom_bin_2d_sample, 10                              density(), 39, 93
      geom_boxplot_sample, 13                             dibble_to_tibble (sample_expand), 99
      geom_contour_sample, 17                             discrete_scale, 104
      geom_count_sample, 22                               dup_axis(), 103
      geom_density_2d_sample, 33
      geom_dotplot_sample, 40                             expansion(), 101, 103
      geom_freqpoly_sample, 43
      geom_hex_sample, 47                                 faithful, 137
      geom_quantile_sample, 66                            fortify(), 4, 8, 11, 15, 19, 23, 26, 30, 34, 37,
      geom_ribbon_sample, 74
      geom_sf_sample, 81                                              41, 45, 48, 51, 54, 58, 61, 64, 67, 71,
      geom_smooth_sample, 83                                          75, 79, 81, 84, 88, 91, 107, 110, 113,
      geom_violin_sample, 90                                          116, 118, 123, 126, 130, 133
      position_dodge_nested, 94
      position_nest, 96                                   geom, 9, 12, 17, 24, 36, 39, 46, 50, 69, 86, 93
      position_stack_nested, 97                           geom_abline_sample, 3
      position_subdivide, 98                              geom_area_sample (geom_ribbon_sample),
      smaller_uncertain_diamonds, 106
      StatConnectSample, 107                                          74
      StatEcdfSample, 109                                 geom_bar_sample, 6
      StatEllipseSample, 112                              geom_bin_2d_sample, 10
      StatIdentitySample, 115                             geom_boxplot_sample, 13
      StatManualSample, 118                               geom_col_sample (geom_bar_sample), 6
      StatQqLineSample, 121                               geom_contour, 35
      StatSummary2dSample, 125                            geom_contour_filled_sample
      StatSummaryBinSample, 129
      StatUniqueSample, 132                                           (geom_contour_sample), 17
      uncertain_economics, 136                            geom_contour_sample, 17
                                                          geom_count_sample, 22
aes(), 4, 7, 11, 15, 19, 23, 26, 30, 34, 37, 41,          geom_crossbar_sample, 25
                                                          geom_curve_sample, 29
            44, 48, 51, 54, 58, 61, 64, 67, 71, 75,       geom_density2d_filled_sample

<a id="p139-b003"></a>

<!-- p139-b003 -->
79, 81, 84, 87, 91, 107, 110, 113,                        (geom_density_2d_sample), 33
                                                          geom_density2d_sample
            116, 118, 123, 126, 130, 133
annotation_borders(), 5, 9, 12, 17, 21, 24,                           (geom_density_2d_sample), 33
                                                          geom_density_2d_filled_sample
            28, 32, 35, 39, 42, 46, 49, 52, 56, 59,
                                                                      (geom_density_2d_sample), 33
            62, 65, 69, 72, 77, 80, 82, 86, 89, 93,       geom_density_2d_sample, 33
                                                          geom_density_sample, 36
            109, 111, 114, 117, 120, 124, 128,            geom_dotplot_sample, 40
                                                          geom_errorbar_sample
            132, 134
                                                                      (geom_crossbar_sample), 25

<a id="p139-b004"></a>

<!-- p139-b004 -->
139

<a id="page-140"></a>

## PDF page 140

<a id="p140-b001"></a>

<!-- p140-b001 -->
140                                                                                                 INDEX

<a id="p140-b002"></a>

<!-- p140-b002 -->
geom_freqpoly_sample, 43                                         76, 80, 83, 85, 89, 92, 108, 111, 114,
geom_hex_sample, 47                                              117, 119, 124, 127, 131, 134
geom_histogram_sample
                                                     lambda, 101, 102, 104, 105
            (geom_freqpoly_sample), 43               layer geom, 21, 77, 108, 110, 113, 116, 119,
geom_hline_sample (geom_abline_sample),
                                                                 123, 126, 130, 133
            3                                        layer position, 5, 8, 11, 15, 20, 23, 27, 31,
geom_jitter_sample, 50
geom_label_sample, 53                                            35, 38, 41, 45, 49, 51, 55, 58, 62, 64,
geom_line_sample (geom_path_sample), 56                          68, 71, 76, 79, 82, 85, 88, 91, 108,
geom_linerange_sample                                            111, 113, 116, 119, 123, 127, 131,
                                                                 133
            (geom_crossbar_sample), 25               layer stat, 4, 20, 27, 31, 51, 54, 58, 61, 64,
geom_path_sample, 56                                             71, 75, 79, 88
geom_point_sample, 60                                layer(), 5, 8, 11, 12, 15, 16, 20, 23, 24, 27,
geom_pointrange_sample                                           28, 31, 38, 41, 42, 45, 49, 51, 52, 55,
                                                                 58, 59, 62, 64, 65, 68, 71, 72, 76, 79,
            (geom_crossbar_sample), 25                           80, 82, 83, 85, 88, 89, 92, 108, 111,
geom_polygon_sample, 63                                          113, 114, 116, 117, 119, 123, 124,
geom_qq_line_sample (StatQqLineSample),                          127, 131, 133, 134

<a id="p140-b003"></a>

<!-- p140-b003 -->
121                                      MASS::bandwidth.nrd(), 36
geom_qq_sample (StatQqLineSample), 121               mgcv::gam(), 85
geom_quantile_sample, 66
geom_raster_sample, 69                               position_dodge_dodge
geom_rect_sample (geom_raster_sample),                           (position_dodge_nested), 94

<a id="p140-b004"></a>

<!-- p140-b004 -->
69                                       position_dodge_identity
geom_ribbon_sample, 74                                           (position_dodge_nested), 94
geom_rug_sample, 78
geom_segment_sample                                  position_dodge_nested, 94
                                                     position_identity_dodge
            (geom_curve_sample), 29
geom_sf_sample, 81                                               (position_dodge_nested), 94
geom_smooth_sample, 83                               position_identity_identity, 96
geom_spoke_sample, 87                                position_identity_stack
geom_step_sample (geom_path_sample), 56
geom_text_sample (geom_label_sample), 53                         (position_stack_nested), 97
geom_tile_sample (geom_raster_sample),               position_nest, 96
                                                     position_stack_dodge
            69
geom_violin_sample, 90                                           (position_stack_nested), 97
geom_vline_sample (geom_abline_sample),              position_stack_identity

<a id="p140-b005"></a>

<!-- p140-b005 -->
3                                                    (position_stack_nested), 97
ggplot(), 4, 8, 11, 15, 19, 23, 26, 30, 34, 37,      position_stack_nested, 97
                                                     position_subdivide, 98
            41, 45, 48, 51, 54, 58, 61, 64, 67, 71,  PositionDodgeDodge
            75, 79, 81, 84, 88, 91, 107, 110, 113,
            116, 118, 123, 126, 130, 133                         (position_dodge_nested), 94
grid::arrow(), 21, 32, 35, 59, 68, 89                PositionDodgeIdentity
grid::pathGrob(), 21, 35, 65
grid::unit(), 80                                                 (position_dodge_nested), 94
guides(), 102, 103                                   PositionIdentityDodge

<a id="p140-b006"></a>

<!-- p140-b006 -->
key glyphs, 5, 8, 12, 16, 20, 24, 28, 31, 38,                    (position_dodge_nested), 94
            42, 45, 49, 52, 55, 59, 62, 65, 68, 72,  PositionIdentityStack

<a id="p140-b007"></a>

<!-- p140-b007 -->
(position_stack_nested), 97
                                                     PositionNest (position_nest), 96

<a id="page-141"></a>

## PDF page 141

<a id="p141-b001"></a>

<!-- p141-b001 -->
INDEX                                                                                                141

<a id="p141-b002"></a>

<!-- p141-b002 -->
PositionStackDodge                               stat_contour_filled_sample
            (position_stack_nested), 97                      (geom_contour_sample), 17

<a id="p141-b003"></a>

<!-- p141-b003 -->
PositionStackIdentity                            stat_contour_sample
            (position_stack_nested), 97                      (geom_contour_sample), 17

<a id="p141-b004"></a>

<!-- p141-b004 -->
PositionSubdivide (position_subdivide),          stat_count_sample (geom_bar_sample), 6
            98                                   stat_density_2d_filled_sample

<a id="p141-b005"></a>

<!-- p141-b005 -->
pretty(), 21, 35                                             (geom_density_2d_sample), 33
                                                 stat_density_2d_sample
quantreg::rq(), 69
quantreg::rqss(), 69                                         (geom_density_2d_sample), 33
                                                 stat_density_sample
sample_expand, 99
scale_continuous_distribution, 100                           (geom_density_sample), 36
scale_discrete_distribution, 102                 stat_ecdf_sample (StatEcdfSample), 109
scale_type.distribution, 105                     stat_ellipse_sample
scale_x_continuous_distribution
                                                             (StatEllipseSample), 112
            (scale_continuous_distribution),     stat_identity_sample
            100
scale_x_discrete_distribution                                (StatIdentitySample), 115
            (scale_discrete_distribution),       stat_manual_sample (StatManualSample),
            102
scale_y_continuous_distribution                              118
            (scale_continuous_distribution),     stat_qq_line_sample (StatQqLineSample),
            100
scale_y_discrete_distribution                                121
            (scale_discrete_distribution),       stat_qq_sample (StatQqLineSample), 121
            102                                  stat_quantile_sample
scales::censor(), 102
scales::extended_breaks(), 101                               (geom_quantile_sample), 66
scales::squish(), 102                            stat_smooth_sample
scales::squish_infinite(), 102
sec_axis(), 102                                              (geom_smooth_sample), 83
smaller_diamonds                                 stat_sum_sample (geom_count_sample), 22
            (smaller_uncertain_diamonds),        stat_summary_2d_sample
            106
smaller_uncertain_diamonds, 106                              (StatSummary2dSample), 125
stat, 9, 12, 17, 24, 36, 39, 46, 50, 69, 86, 93  stat_summary_bin_sample
stat_align_sample (geom_ribbon_sample),
            74                                               (StatSummaryBinSample), 129
stat_bin_2d_sample                               stat_summary_hex_sample
            (geom_bin_2d_sample), 10
stat_bin_hex_sample (geom_hex_sample),                       (StatSummary2dSample), 125
            47                                   stat_summary_sample
stat_bin_sample (geom_freqpoly_sample),
            43                                               (StatSummaryBinSample), 129
stat_boxplot_sample                              stat_unique_sample (StatUniqueSample),
            (geom_boxplot_sample), 13
stat_connect_sample                                          132
            (StatConnectSample), 107             stat_ydensity_sample

<a id="p141-b006"></a>

<!-- p141-b006 -->
(geom_violin_sample), 90
                                                 StatAlignSample (geom_ribbon_sample), 74
                                                 StatBin2dSample (geom_bin_2d_sample), 10
                                                 StatBindotSample (geom_dotplot_sample),

<a id="p141-b007"></a>

<!-- p141-b007 -->
40
                                                 StatBinhexSample (geom_hex_sample), 47
                                                 StatBinSample (geom_freqpoly_sample), 43
                                                 StatBoxplotSample

<a id="p141-b008"></a>

<!-- p141-b008 -->
(geom_boxplot_sample), 13
                                                 StatConnectSample, 107
                                                 StatContourFilledSample

<a id="page-142"></a>

## PDF page 142

<a id="p142-b001"></a>

<!-- p142-b001 -->
142                                                        INDEX

<a id="p142-b002"></a>

<!-- p142-b002 -->
(geom_contour_sample), 17      walktober, 138
StatContourSample

<a id="p142-b003"></a>

<!-- p142-b003 -->
(geom_contour_sample), 17
StatCountSample (geom_bar_sample), 6
StatDensity2dFilledSample

<a id="p142-b004"></a>

<!-- p142-b004 -->
(geom_density_2d_sample), 33
StatDensity2dSample

<a id="p142-b005"></a>

<!-- p142-b005 -->
(geom_density_2d_sample), 33
StatDensitySample (geom_count_sample),

<a id="p142-b006"></a>

<!-- p142-b006 -->
22
StatEcdfSample, 109
StatEllipseSample, 112
StatIdentitySample, 115
StatManualSample, 118
StatQqLineSample, 121
StatQqSample (StatQqLineSample), 121
StatQuantileSample

<a id="p142-b007"></a>

<!-- p142-b007 -->
(geom_quantile_sample), 66
stats::bw.nrd(), 39, 93
stats::loess(), 85
stats::quantile(type), 17
StatSfSample (geom_sf_sample), 81
StatSmoothSample (geom_smooth_sample),

<a id="p142-b008"></a>

<!-- p142-b008 -->
83
StatSummary2dSample, 125
StatSummaryBinSample, 129
StatSummaryHexSample

<a id="p142-b009"></a>

<!-- p142-b009 -->
(StatSummary2dSample), 125
StatSummarySample

<a id="p142-b010"></a>

<!-- p142-b010 -->
(StatSummaryBinSample), 129
StatSumSample (geom_count_sample), 22
StatUniqueSample, 132
StatYdensitySample

<a id="p142-b011"></a>

<!-- p142-b011 -->
(geom_violin_sample), 90

<a id="p142-b012"></a>

<!-- p142-b012 -->
toy_temp, 135
toy_temp_dist, 135
transformation object, 101

<a id="p142-b013"></a>

<!-- p142-b013 -->
uncertain_diamonds
            (smaller_uncertain_diamonds),

<a id="p142-b014"></a>

<!-- p142-b014 -->
106
uncertain_economics, 136
uncertain_economics_long

<a id="p142-b015"></a>

<!-- p142-b015 -->
(uncertain_economics), 136
uncertain_faithful, 136
uncertain_faithfuld, 137
uncertain_mpg, 137
uncertain_mtcars, 138
