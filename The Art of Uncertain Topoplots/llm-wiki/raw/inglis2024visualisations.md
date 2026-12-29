---
id: "inglis2024visualisations"
title: "Visualisations for Bayesian Additive Regression Trees"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/inglis2024visualisations.pdf"
source_sha256: "168be080b3ad5bc267f77ed15cff6df59395d8b869fb153c96bbdaa490bdca00"
extraction_format: 1
---

# Visualisations for Bayesian Additive Regression Trees — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Bayesian Analysis (2021)  TBA, Number TBA, pp. 1

<a id="p001-b002"></a>

<!-- p001-b002 -->
Visualizations for Bayesian Additive Regression
                                                                      Trees∗

<a id="p001-b003"></a>

<!-- p001-b003 -->
Alan Inglis†, Andrew Parnell‡, and Catherine Hurley§

<a id="p001-b004"></a>

<!-- p001-b004 -->
arXiv:2208.08966v2 [stat.CO] 11 Sep 2022  Abstract. Tree-based regression and classiﬁcation has become a standard tool
                                          in modern data science. Bayesian Additive Regression Trees (BART) has in par-
                                          ticular gained wide popularity due its ﬂexibility in dealing with interactions and
                                          non-linear eﬀects. BART is a Bayesian tree-based machine learning method that
                                          can be applied to both regression and classiﬁcation problems and yields competi-
                                          tive or superior results when compared to other predictive models. As a Bayesian
                                          model, BART allows the practitioner to explore the uncertainty around predic-
                                          tions through the posterior distribution. In this paper, we present new visual-
                                          ization techniques for exploring BART models. We construct conventional plots
                                          to analyze a model’s performance and stability as well as create new tree-based
                                          plots to analyze variable importance, interaction, and tree structure. We employ
                                          Value Suppressing Uncertainty Palettes (VSUP) to construct heatmaps that dis-
                                          play variable importance and interactions jointly using color scale to represent
                                          posterior uncertainty. Our new visualizations are designed to work with the most
                                          popular BART R packages available, namely BART, dbarts, and bartMachine. Our
                                          approach is implemented in the R package bartMan (BART Model ANalysis).

<a id="p001-b005"></a>

<!-- p001-b005 -->
Keywords: Model visualization, Bayesian Additive Regression Trees, Posterior
                                          uncertainty, Variable Importance, Uncertainty visualization.

<a id="p001-b006"></a>

<!-- p001-b006 -->
1 Introduction

<a id="p001-b007"></a>

<!-- p001-b007 -->
Bayesian Additive Regression Trees (BART; Chipman et al., 2010) is a non-parametric
                                          sum-of-trees-based ensemble method. BART has been shown to be a useful predic-
                                          tive tool and has been applied in diverse areas such as risk management (Liu et al.,
                                          2015), proteomics (Hern´andez et al., 2015), and avalanche forecasting (Blattenberger
                                          and Fowles, 2014). The BART method has also been extended into many areas, such as
                                          survival analysis (Sparapani et al., 2016) and causal inference (Hill, 2011; Hahn et al.,
                                          2020). Its excellent empirical performance has motivated works on its theoretical foun-
                                          dations (Linero and Yang, 2018; Prado et al., 2021). BART now enjoys widespread use

<a id="p001-b008"></a>

<!-- p001-b008 -->
∗Alan Inglis and Andrew Parnell’s work was supported by a Science Foundation Ireland Career
                                          Development Award grant 17/CDA/4695. In addition Andrew Parnell’s work was supported by: an
                                          investigator award (16/IA/4520); a Marine Research Programme funded by the Irish Government, co-
                                          ﬁnanced by the European Regional Development Fund (Grant-Aid Agreement No. PBA/CC/18/01);
                                          European Union’s Horizon 2020 research and innovation programme InnoVar under grant agreement
                                          No 818144; SFI Centre for Research Training in Foundations of Data Science 18CRT/6049, and SFI
                                          Research Centre awards I-Form 16/RC/3872 and Insight 12/RC/2289 P2. For the purpose of Open
                                          Access, the author has applied a CC BY public copyright licence to any Author Accepted Manuscript
                                          version arising from this submission.

<a id="p001-b009"></a>

<!-- p001-b009 -->
†Hamilton Institute, Maynooth University alan.inglis@mu.ie
                                              ‡Hamilton Institute, Insight Centre for Data Analytics, Maynooth University andrew.parnell@mu.ie
                                              §Department of Mathematics and Statistics, Maynooth University catherine.hurley@mu.ie

<a id="p001-b010"></a>

<!-- p001-b010 -->
© 2021 International Society for Bayesian Analysis

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
2

<a id="p002-b002"></a>

<!-- p002-b002 -->
due to its competitive performance against other tree-based predictive models, such as
Random Forest (Breiman, 2001) and Gradient Boosted Trees (Friedman, 2000).

<a id="p002-b003"></a>

<!-- p002-b003 -->
BART models are used for making predictions for both binary and continuous re-
sponse variables and are ﬁt using the R packages dbarts (Dorie, 2020), bartMachine
(Kapelner and Bleich, 2016), and BART (Sparapani et al., 2021), among others. These
packages oﬀer limited visualizations and in some cases leave it to the user to manually
create their own visualizations by extracting information from the ﬁtted model. Our
goal is to create novel visualizations and to streamline this process for the aforemen-
tioned BART packages by creating a suite of plots for visualizing and evaluating both
the BART ﬁt and the posterior distribution. In our work, various aspects of a BART
model can be assessed (e.g., variable importance and variable interaction) by analyzing
the structure of the trees used in the model. However, our approach goes beyond many
standard machine learning visualization techniques by allowing for uncertainty in the
posterior to propagate into the diagrams.

<a id="p002-b004"></a>

<!-- p002-b004 -->
One of the more challenging aspects of model visualization is the depiction of uncer-
tainty. The predictions from the BART models we create exhibit uncertainty associated
with the posterior distribution, and the way we choose to represent this uncertainty
may have an impact on how the model is analyzed and how our audience interprets the
ﬁndings. This issue has been well studied in areas that regularly deal with uncertainties
in data (e.g. Pang et al., 1997; Brodlie et al., 2012). For example, error bars, conﬁdence
intervals, or quantile intervals are common tools used to display uncertainty. However,
these tools cannot be universally applied to all situations where displaying the uncer-
tainty is necessary, such as in heatmaps or point clouds. When using point clouds to
map data over many iterations, 95% conﬁdence ellipses can be used to encircle points.
An example of this can be seen in Section 3.3.

<a id="p002-b005"></a>

<!-- p002-b005 -->
Methods for producing visualizations of importance and interaction for standard
machine learning models can be found in Inglis et al. (2022). However, in Bayesian
models it is important to include the uncertainties that arise as part of the calculation
of a full joint posterior distribution. Our new displays use a method called Value Sup-
pressing Uncertainty Palettes (Correll et al., 2018), which allows for both the value and
the uncertainty to be displayed in a single plot. Traditional methods for displaying a
value and uncertainty simultaneously require a 2D bivariate map, conventionally dis-
played as a square (for example, see Robertson and O’Callaghan, 1986; Teuling et al.,
2011). However, due to the large color-space of 2D bivariate maps, the ability to distin-
guish between two diﬀerent visual aspects can become challenging. VSUPs improve on
this method by using an arc to assign colors and blend together data values with high
uncertainty so that values become more distinguishable as the uncertainty decreases.
This reduction of the visual color-space helps to both distinguish between low and high
uncertainty and promotes caution when the uncertainty is high (Correll et al., 2018).

<a id="p002-b006"></a>

<!-- p002-b006 -->
By examining the trees in a BART model we can learn about the stability and
variability of tree structures as the algorithm iterates to build the posterior. We oﬀer
new tree-based plots that focus attention on certain aspects of the model ﬁt in an intu-
itive way. We provide space-saving layouts as well as providing various sorting/ﬁltering
methods and coloring options. When combined with ordination techniques, we provide

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
3

<a id="p003-b002"></a>

<!-- p003-b002 -->
easy to use tools which aid in highlighting interesting aspects of the model ﬁt, such as
variable importance or common interactions.

<a id="p003-b003"></a>

<!-- p003-b003 -->
Multidimensional scaling (MDS) plots are a common method for graphically dis-
playing relationships between objects in multidimensional space (Torgerson, 1952). Ob-
jects that are similar appear closer on the graph, whereas objects objects that are less
similar are farther away. MDS can be used to reduce the number of dimensions in high-
dimensional data as well as interpret dissimilarities as graph distances. We construct an
MDS display of a BART ﬁt and extend it to display the uncertainty. For each iteration
of the BART ﬁt, we perform MDS on proximities and rotate each plot to match a partic-
ular target iteration. From this we get a point cloud, where a conﬁdence ellipse is used
to encircle each observation. With this display the analyst can explore, for example,
outliers that may require further investigation.

<a id="p003-b004"></a>

<!-- p003-b004 -->
Aside from our three main novel visualizations, we include a selection of standard
diagnostic plots, such as trace, residual, and overall model ﬁt plots, that will quickly
assess aspects such as convergence and model behavior. Each of our plots can be run
on any of the aforementioned R-packages, despite their diﬀering formats and function
arguments.

<a id="p003-b005"></a>

<!-- p003-b005 -->
While we make what we believe to be good default choices for the plots we pro-
duce, we provide the option to adjust many of the settings. Each aspect of the de-
sign of our plots is given careful consideration; we focus on eﬃcient layouts, which
includes both clustering and ﬁltering, color choice, and eﬀectively displaying uncer-
tainty. Our new displays are appropriate for regression and classiﬁcation ﬁts and are
designed to work with the three aforementioned BART packages but could readily be
extended to incorporate other BART packages. Our implementation is available as the
R package bartMan (BART Model ANalysis) which is found at https://github.com/
AlanInglis/bartMan.

<a id="p003-b006"></a>

<!-- p003-b006 -->
The outline of this paper is as follows: in Section 2 we describe the formulation of a
BART model and provide a brief discussion on how to access variable importance and
variable interactions. In Section 3 we describe our new visualizations for assessing vari-
able importance and variable interactions with uncertainty, tree-based analysis, outlier
identiﬁcation with multidimensional scaling, and a selection of enhanced model diag-
nostic plots on a simple example. In Section 4 we study BART’s variable importance
and variable interaction methods compared to a model agnostic approach. In Section 5
we demonstrate our new methods on a case study. Finally, in Section 6 we conclude by
discussing potential advantages and disadvantages of our approach, as well as potential
avenues for further research.

<a id="p003-b007"></a>

<!-- p003-b007 -->
2 Bayesian Additive Regression Trees and Variable
    Importance

<a id="p003-b008"></a>

<!-- p003-b008 -->
We begin with by reviewing Bayesian additive regression trees and follow with a review
of both variable importance and variable interactions in a BART model.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
4

<a id="p004-b002"></a>

<!-- p004-b002 -->
2.1 A Short Introduction to Bayesian Additive Regression Trees

<a id="p004-b003"></a>

<!-- p004-b003 -->
In this section we provide a brief overview of the BART model to aid the reader in
understanding our later visualizations. Those looking for a more complete description
should see Chipman et al. (2010). BART is a Bayesian non-parametric model based
on an ensemble of trees that can be used for predicting continuous and multi-class
responses. Unlike regression models where a linear structure is pre-speciﬁed, BART
does not assume any functional form for the model, and so automatically uncovers
main and interaction eﬀects. Given a continuous response variable yi with associated
predictors xi, the BART model, with m trees is expressed as:

<a id="p004-b004"></a>

<!-- p004-b004 -->
m

<a id="p004-b005"></a>

<!-- p004-b005 -->
yi = g(xi, Tj, Mj) + i,                                      (1)

<a id="p004-b006"></a>

<!-- p004-b006 -->
j=1

<a id="p004-b007"></a>

<!-- p004-b007 -->
where i ∼ N(0, σ2) and g(xi, Tj, Mj) = µj is a function that assigns a predicted
value for the observations falling into terminal node of tree j. Tj represents the struc-
ture/topology of tree j including the split variables and the values associated with the

<a id="p004-b008"></a>

<!-- p004-b008 -->
splits Mj = (µj1, · · · , µjbj ) represent the set of predicted values at the bj terminal nodes
of the trees.

<a id="p004-b009"></a>

<!-- p004-b009 -->
The tree structure T is composed of binary splitting rules of the form [xj ≤ c], where
observations which satisfy the condition go to the left and the remainder to the right.
The trees are updated at each iteration in a Markov chain Monte Carlo approach where
each tree structure is modiﬁed by either growing, pruning, changing, or swapping nodes.
Growing a tree means that a terminal node is randomly chosen and two new terminal
nodes are created, while pruning collapses a pair of terminal nodes to their parent. A
splitting rule can also be changed to a diﬀerent rule, or swapped for another splitting
rule in the same tree. In the grow and change moves a new splitting rule is required
and is proposed by uniformly sampling a splitting variable and a split value though the
exact generation of these rules is implementation dependent.

<a id="p004-b010"></a>

<!-- p004-b010 -->
Figure 1 shows an example of the tree structure modiﬁcations in action. In Figure 1,
a tree, T1k, is generated from BART in 4 diﬀerent instances, where k = 1, 2, 3, 4 indicates
the iteration number in which the tree is updated. In the full BART model multiple
trees are estimated and the predictions are created from the sum of the µ values across
the trees. The tree is displayed as an icicle plot (Kruskal and Landwehr, 1983) with the
splitting rules (that is, covariates and split points) shown as colored rectangles and the
terminal nodes µj are shown as grey rectangles. Icicle plots were ﬁrst introduced by
Kruskal and Landwehr (1983) as a way to display hierarchical data in a space eﬃcient
manner. We use icicle plots to display our tree plots in later sections.

<a id="p004-b011"></a>

<!-- p004-b011 -->
In panel (a) of Figure 1 at iteration 1, observations that satisfy the splitting criterion

<a id="p004-b012"></a>

<!-- p004-b012 -->
go left and tree T1(1) has two internal nodes and three terminal nodes. The grow move is
shown going from panel (a) to panel (b), that is T1(1) to T1(2). An example prune move
would correspond to T1(2) reverting to T1(1). In panel (c) we can see the change move as
the splitting rule that deﬁnes µ13 and µ14 in T1(2) is changed. Finally, in (d) the swap
move can be seen when comparing the internal nodes of T1(3) and T1(4).

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
5

<a id="p005-b002"></a>

<!-- p005-b002 -->
x4 ≤ 1                                          x4 ≤ 1

<a id="p005-b003"></a>

<!-- p005-b003 -->
x1 ≤ 0.5                    µ13                 x1 ≤ 0.5                    x2 ≤ 0.6

<a id="p005-b004"></a>

<!-- p005-b004 -->
µ11                 µ12                         µ11            µ12          µ13            µ14

<a id="p005-b005"></a>

<!-- p005-b005 -->
(a) T1(1)                                       (b) T1(2)
                 x4 ≤ 1                                         x1 ≤ 0.5

<a id="p005-b006"></a>

<!-- p005-b006 -->
x1 ≤ 0.5                    x6 ≤ 0.7            x4 ≤ 1                      x6 ≤ 0.7

<a id="p005-b007"></a>

<!-- p005-b007 -->
µ11            µ12          µ13            µ14  µ11            µ12          µ13            µ14

<a id="p005-b008"></a>

<!-- p005-b008 -->
(c) T1(3)                                       (d) T1(4)

<a id="p005-b009"></a>

<!-- p005-b009 -->
Figure 1: An example of a tree, T1k, generated from BART over k = 1, 2, 3, 4 iterations. displayed
as an icicle plot with the splitting rules (that is, covariates and split points) shown as colored

<a id="p005-b010"></a>

<!-- p005-b010 -->
rectangles and the terminal nodes µj are shown as grey rectangles. In panel (a), k = 1,
observations that satisfy the splitting criterion go left and tree T1(1) has two internal nodes
and three terminal nodes. Moving from panel (a) to (b) shows the grow move for the tree.

<a id="p005-b011"></a>

<!-- p005-b011 -->
Reverting from (b) back to (a) corresponds to a prune move. Panel (c) shows the change move
as the splitting rule that deﬁnes µ13 and µ14 in T1(2) is changed. Finally, in (d) the swap move
can be seen when comparing the internal nodes of T1(3) and T1(4).

<a id="p005-b012"></a>

<!-- p005-b012 -->
As a Bayesian model, BART adopts a set of prior distributions for the tree structure,
terminal node parameters, and residual variance. To control the depth and shape of the
tree structure, a branching process prior is considered where the probability of a node
being non-terminal at depth d is proportional to α(1 + d)−β, where α ∈ (0, 1) and
β ≥ 0. Chipman et al. (2010) recommend α = 2 and β = 0.95 as default, which favors
shallow and balanced trees. A side eﬀect of this choice is that noise (i.e. uninformative)

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
6

<a id="p006-b002"></a>

<!-- p006-b002 -->
variables are often chosen in shallower tree structures as the tree prior can outweigh the

<a id="p006-b003"></a>

<!-- p006-b003 -->
likelihood when a large number of trees is used. The terminal node parameters µj are

<a id="p006-b004"></a>

<!-- p006-b004 -->
assumed to be independent and identically distributed, that is, µj                        ∼  N(0  ,  σ2   ),  where

<a id="p006-b005"></a>

<!-- p006-b005 -->
µ

<a id="p006-b006"></a>

<!-- p006-b006 -->
σ2   is  the  residual  variance     of  the  terminal  node  parameters,  which      is  usually    ﬁxed.    The

<a id="p006-b007"></a>

<!-- p006-b007 -->
µ

<a id="p006-b008"></a>

<!-- p006-b008 -->
value    of   σ2   is  usually  set  with  the  aim  of  forcing  the  trees  to  be  shallow        and      shrink

<a id="p006-b009"></a>

<!-- p006-b009 -->
µ

<a id="p006-b010"></a>

<!-- p006-b010 -->
their predictions towards zero so that each tree only contributes a small amount to the

<a id="p006-b011"></a>

<!-- p006-b011 -->
overall prediction. Finally, the prior on the residual variance σ2 is an Inverse Gamma.

<a id="p006-b012"></a>

<!-- p006-b012 -->
Posterior sampling is based on a Metropolis-within-Gibbs MCMC structure where
the trees are sequentially updated through partial residuals. For one MCMC iteration,
each tree in the ensemble is modiﬁed and then compared to its previous version via
a Metropolis-Hastings update. The update involves a marginalized likelihood and the
tree prior. The marginalized likelihood is an essential element to avoid trans-dimensional
MCMC, and simpliﬁes computation. Given the tree structure, all terminal node param-
eters µj are updated based on a closed-form posterior conditional distribution. After
updating all trees, the variance σ2 is updated; a more complete description can be found
in Chipman et al. (2010) and Tan and Roy (2019).

<a id="p006-b013"></a>

<!-- p006-b013 -->
In the above, we have described the BART model for a univariate and continuous
response variable. However BART has been extended into many diﬀerent areas, such
as survival analysis (Sparapani et al., 2016; Linero et al., 2021), time series analysis
(Starling et al., 2020), multivariate skewed response (Um, 2021), and high-dimensional
data (Hern´andez et al., 2018; Linero and Yang, 2018; He et al., 2019). While in this
work we do not apply our methods to these extensions of BART, there is in principle
no reason why our methodology could not be extended to incorporate the above BART
extensions.

<a id="p006-b014"></a>

<!-- p006-b014 -->
2.2 Variable Importance and Variable Interaction Calculations with
       BART

<a id="p006-b015"></a>

<!-- p006-b015 -->
Variable importance is a measure of a single variable’s impact on the response. Mul-
tiple methods exist for evaluating variable importance, depending on the model; for a
comprehensive review of diﬀerent variable importance techniques see Wei et al. (2015).
Chipman et al. (2010) propose a method called the inclusion proportion to evaluate the
variable importance in a BART model from the posterior samples of the tree structures.
Their measure of variable importance ﬁrst calculates for each iteration the proportion
of times a variable is used to split nodes considering all m trees, and then averages these
proportions across all iterations.

<a id="p006-b016"></a>

<!-- p006-b016 -->
More formally, let K be the number of posterior samples obtained from a BART
model. Let crk be the number of splitting rules using the rth predictor as a split variable
in the kth posterior sample of the trees’ structure across m trees. Additionally, let
c.k = r=1 p crk represent the total number of splitting rules found in the kth posterior
sample across the total p variables. Therefore, zrk = crk/c.k is the proportion of splitting

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
7

<a id="p007-b002"></a>

<!-- p007-b002 -->
rules for the rth variable, and the average use per splitting rule is given by:

<a id="p007-b003"></a>

<!-- p007-b003 -->
1K
                                            VImpr = K zrk (2)

<a id="p007-b004"></a>

<!-- p007-b004 -->
k=1

<a id="p007-b005"></a>

<!-- p007-b005 -->
However Chipman et al. (2010) noted that this method of evaluating importance is
less eﬀective when the number of trees, m, is large because weakly inﬂuential predictor
variables can be added to the tree structure and so may provide spurious importance
values for the non-important variables. As m decreases this eﬀect is diminished because
the less important variables get swapped out of the trees for more informative variables.

<a id="p007-b006"></a>

<!-- p007-b006 -->
Variable interaction is generally considered as when a pair (or more) of variables
jointly impact on the response. In our work we focus on bivariate interactions only.
Kapelner and Bleich (2016) suggested a measure of interaction obtained by observing
successive splitting rules in each tree. Let crqk be the number of splitting rules using
predictors r and q successively (in either order) in the kth posterior sample. Additionally,
let c..k = r=1 q=1 p p crqk represent the total number of successive splitting rules found
in the kth posterior sample. We follow the convention of Kapelner and Bleich (2016)
and we treat the order of successive splits as not important and we sum the r, q counts
with the q, r counts. Therefore, the proportion zrqk = crqk/c..k, provides an estimate of
the interaction between variables r and q:

<a id="p007-b007"></a>

<!-- p007-b007 -->
1K
                                           VIntrq = K zrqk. (3)

<a id="p007-b008"></a>

<!-- p007-b008 -->
k=1

<a id="p007-b009"></a>

<!-- p007-b009 -->
As this method follows a similar technique to evaluating the inclusion proportion,
the same pitfalls noted by Chipman et al. (2010) apply, namely that the prior distri-
bution may favor trees containing successive predictor variables where there is no true
interaction present if the number of trees is large. For a comparison of both the variable
importance and variable interaction methods against a model agnostic approach for
evaluating these metrics, see Section 4.

<a id="p007-b010"></a>

<!-- p007-b010 -->
It should be noted that if any of the variables used to build the BART model are
categorical, the aforementioned BART packages replace the categorical variables with
d dummy variables, where d is the number of factor levels. For some of our plots,
the inclusion proportions for variable importance and interaction are then adjusted by
aggregating over factor levels. This provides a complete picture of the importance of a
factor, rather than that associated with individual factor levels.

<a id="p007-b011"></a>

<!-- p007-b011 -->
Since both the VImp and VInt values are calculated from the full posterior, it is
trivial to compute an uncertainty associated with their measurement, simply by storing
the importance and interaction calculations per iteration. These can be summarized by
the usual means by which posterior distributions are analyzed. We will use uncertainty
metrics obtained from these distributions in our variable importance and interaction
displays of Section 3.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
8

<a id="p008-b002"></a>

<!-- p008-b002 -->
3 New visualizations for BART

<a id="p008-b003"></a>

<!-- p008-b003 -->
To illustrate our new visualizations we use a subset of the iris data (Fisher, 1936) where
the response is binary and made up of two species (that is, setosa and versicolor). We
then ﬁt a BART model to the data using bartMachine, using the default setting of
1000 iterations with a burn-in of 250. For simplicity of exposition we set the number of
trees to be 20.

<a id="p008-b004"></a>

<!-- p008-b004 -->
We introduce the following visualizations: improved plots of variable importance and
interaction which include the uncertainty induced by the posterior distribution of trees;
plots of the tree structures which show the splitting variables, the split distribution, and
the terminal node values; the ability to identify outlying and inﬂuential observations
through the terminal node proximity matrix and multi-dimensional scaling; and a set
of enhanced model diagnostics for identifying convergence and performance issues.

<a id="p008-b005"></a>

<!-- p008-b005 -->
3.1 Variable Importance and Interaction with Uncertainty

<a id="p008-b006"></a>

<!-- p008-b006 -->
In this section we present visualizations of the variable importance methods described
in Section 2.2. In Figure 2 we show the median of the inclusion proportion as a black
point, with the variables ordered from the largest median importance measure (at the
top) and descending. In this case the 25% to 75% quantile interval extending from
each point is displayed as a grey bar. We can see that Petal.Length is the most impor-
tant variable and that Sepal.Width and Petal.Width have similar inclusion proportions.
Sepal.Width importance has a lower degree of uncertainty, as indicated by the relatively
small quantile interval, whereas the Petal.Width importance has a large quantile inter-
val associated with it, and therefore its importance measure should be viewed with a
level of caution.

<a id="p008-b007"></a>

<!-- p008-b007 -->
In Inglis et al. (2022), the authors propose using a heatmap to display both impor-
tance and interactions simultaneously, where the importance values are on the diagonal

<a id="p008-b008"></a>

<!-- p008-b008 -->
Petal.Length

<a id="p008-b009"></a>

<!-- p008-b009 -->
Sepal.Width

<a id="p008-b010"></a>

<!-- p008-b010 -->
Petal.Width

<a id="p008-b011"></a>

<!-- p008-b011 -->
Sepal.Length

<a id="p008-b012"></a>

<!-- p008-b012 -->
0.1  0.2  0.3         0.4  0.5

<a id="p008-b013"></a>

<!-- p008-b013 -->
Importance

<a id="p008-b014"></a>

<!-- p008-b014 -->
Figure 2: Inclusion proportions for the iris data are shown with the 25% to 75% quantile interval
extending from the points. Here Petal.Length is ranked as the most important variable.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
9

<a id="p009-b002"></a>

<!-- p009-b002 -->
and interaction values on the oﬀ-diagonal. The advantage of such a display is that it
allows one to easily identify which variables are relevant as separate predictors while
also seeing which variable pairs have high interaction. This method, coupled with the
seriation technique described by Inglis et al. (2022), brings predictors with high impor-
tance and interaction to the top-left of the heatmap and less relevant predictors to the
bottom-right.

<a id="p009-b003"></a>

<!-- p009-b003 -->
Here we adapt the heatmap displays of importance and interactions to include the
uncertainty using a VSUP. The colors for the VSUP heatmap were carefully chosen to
be distinguishable, color-blind friendly, and to aid in highlighting high values, while still
making the uncertainty prominent. To achieve this, we follow the advice of Strode et al.
(2019), who build upon the work of Trumbo (1981), and aim to highlight and focus the
reader’s attention on the interesting data.

<a id="p009-b004"></a>

<!-- p009-b004 -->
Figure 3 presents a comparison of heatmaps showing the importance and interactions
jointly with and without uncertainty. In both heatmaps the variable importance is
displayed on the diagonal and the interactions on the oﬀ-diagonal. In (a), we can see that
Petal.Length is the most important variable when predicting Species. There also appears
to be a strong interaction between Petal.Length and Petal.Width. In (b) the same values
are shown but with a measure of uncertainty included, in this case the coeﬃcient of
variation (CV). Other error metrics such as standard deviation can be applied, though
in the case of using proportions larger values tend to have greater uncertainty and so
our preference is for the CV. In both (a) and (b) the same method is used to obtain
the importance and interaction scores, resulting in comparable scales. Comparing the
two plots we observe that in (b) the most important variable, Petal.Length, has a small

<a id="p009-b005"></a>

<!-- p009-b005 -->
(a)  (b)

<a id="p009-b006"></a>

<!-- p009-b006 -->
Figure 3: In (a) the importance values are on the diagonal and interaction values on the oﬀ-
diagonal. Petal.Length is the most important variable and there is a strong interaction between
Petal.Length and Petal.Width. In (b) the same values values are shown but with the coeﬃcient
of variation included by use of a VSUP. Both the importance measure of Petal.Length, and the
interaction measure between Petal.Length and Petal.Width have low coeﬃcient of variation.

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
10
variation relative to its mean. The Petal.Length and Petal.Width interaction value has a
low coeﬃcient of variation and is consequently highlighted in (b), whereas Petal.Length
and Sepal.Length have a low interaction score with relatively high variation.

<a id="p010-b002"></a>

<!-- p010-b002 -->
3.2 Tree-Based Plots

<a id="p010-b003"></a>

<!-- p010-b003 -->
In this section we examine more closely the structure of the decision trees created
when building a BART model. Examining the tree structure may yield information on
the stability and variability of the tree structures as the algorithm iterates to create
the posterior. By sorting and coloring the trees appropriately we can identify important
variables and common interactions between variables for a given iteration. Alternatively
we can look at how a single tree evolves through the iteration to explore the ﬁtting
algorithm’s stability.

<a id="p010-b004"></a>

<!-- p010-b004 -->
In Figure 4, we show how a single selected tree changes over all 1000 post burn-in
iterations. We use an icicle plot to display the trees. As noted by Barlow and Neville

<a id="p010-b005"></a>

<!-- p010-b005 -->
Variable

<a id="p010-b006"></a>

<!-- p010-b006 -->
Petal.Length
                                                                                                                                                                                                                                                Petal.Width
                                                                                                                                                                                                                                                Sepal.Length
                                                                                                                                                                                                                                                Sepal.Width
                                                                                                                                                                                                                                                Stump/Leaf

<a id="p010-b007"></a>

<!-- p010-b007 -->
Figure 4: A single tree over 1000 iterations. The colored bars indicate which variable is used
for the split at that point. Grey boxes indicate stumps or terminal nodes. The vertical black
lines in the terminal nodes indicate the proportion of the data being split into the left or right
terminal node.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
11

<a id="p011-b002"></a>

<!-- p011-b002 -->
(2001), icicle plots are preferred by users when compared to other methods to display
decision trees and use space more eﬃciently. Additionally, the number of observations
within each decision tree node is represented in icicle plots by scaling the node size
accordingly. In Figure 4, each parent node is colored according to the variable with the
terminal nodes all colored a dark grey. A stump is represented by a solid grey square
(although stumps can be removed from the plots if desired). (More options to color the
nodes by certain parameters are shown in later plots in this section.) With this display
we see how a tree evolves over iterations. Here we see the prevalence of Petal.Length as a
splitting variable (red rectangles) once again indicating the importance of this predictor.
Additionally, most iterations have a single split on the root node, with very few trees
showing an interaction. As the nodes are sized according to the number of observations,
we observe that in the seventh and eighth rows some trees have an empty, white space.
In this case most of the observations fall into the single terminal node on the left. The
remaining observations go right and split again.

<a id="p011-b003"></a>

<!-- p011-b003 -->
In our tree displays, it is also useful to view diﬀerent aspects or metrics. In Figure
5 we explore some of these aspects by displaying all the trees in a selected iteration (in
this case, we chose the iteration with lowest residual standard deviation). We consider
variations which color terminal nodes and stumps by the mean response (panel (a)),
color them by the terminal node parameter value (panel (b)), sort the trees by structure
starting with the most common tree and descending to the least common tree found
for easy identiﬁcation of the most important splits (panel (c)), or sort the trees by
depth (panel (d)). As the µ values in (b) are centered around zero, we use a single-hue,
colorblind friendly, diverging color palette to display the values. For comparison, we use
the same palette to represent the mean response values in (a).

<a id="p011-b004"></a>

<!-- p011-b004 -->
Diﬀerent interesting ﬁndings are seen in the four panels. Panel (b) indicates that tree
5 (the top right tree displayed) has a much greater inﬂuence on the overall predictions
than the others, which seems surprising given the nature of the shrinkage prior used in
BART which aims to shrink the terminal node parameters towards zero. From (c) we
observe that the most common tree structure in this iteration is actually a stump. The
most common non-stump tree type has Sepal.Width as the root with a single binary
split. Furthermore, in this iteration Petal.Length and Sepal.Width are both used as a
splitting variable an equal number of times. In (d) it is quickly identiﬁed that the vast
majority of trees in this iteration have one or zero splits.

<a id="p011-b005"></a>

<!-- p011-b005 -->
When the number of variables or trees is large it can become harder to identify
interesting features. We provide a plot that can be used to highlight interesting features
by accentuating selected variables by coloring them brightly while uniformly coloring
the remaining variables a light grey. When coupled with the sorting shown previously
in Figure 5 we have found that this more clearly identiﬁes relationships of interest. As
the iris data has very few predictors, we omit this plot here but an example of it can
be seen the larger case study example of Figure 14 in Section 5.

<a id="p011-b006"></a>

<!-- p011-b006 -->
Finally, as an alternative to the sorting of the tree structures, seen in Figure 5 (c),
we provide a bar plot summarizing the tree structures. Figure 6 shows a barplot of
the frequency of the tree types over all iterations, ﬁltered to show the top 10 most
frequent trees, where the legend indicates the tree structure with the node sizes equally

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
12

<a id="p012-b002"></a>

<!-- p012-b002 -->
(a)  (b)

<a id="p012-b003"></a>

<!-- p012-b003 -->
(c)  (d)

<a id="p012-b004"></a>

<!-- p012-b004 -->
Figure 5: All trees in a selected iteration. In (a) the terminal nodes and stumps are colored by
the mean response. In (b) the terminal nodes and stumps are colored by the predicted value
µ. In (c) we sort the trees by structure starting with the most common tree and descending to
the least common tree shape and in (d) we sort the trees by tree depth.

<a id="p012-b005"></a>

<!-- p012-b005 -->
proportioned. To count the tree structures, we use the same sorting algorithm as Figure
5 (c). This seems most useful when summarizing a large number of trees (though again
these plots can also be created for a single tree across iterations or to display all trees
in a single iteration). We can see that the most common tree type over all iterations is
the tree that has a single binary split on Petal.Length, with the second most common
being the tree that has a single binary split on Sepal.Width. Additionally, we can see
that Petal.Length appears in several of the other top 10 most common tree structures.
This is in agreement with the inclusion proportion variable importance plot of Figure
2 which tells us that Petal.Length is used as a splitting rule most often.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
13

<a id="p013-b002"></a>

<!-- p013-b002 -->
0            2000                                     4000                6000

<a id="p013-b003"></a>

<!-- p013-b003 -->
Count

<a id="p013-b004"></a>

<!-- p013-b004 -->
Variable  Petal.Length  Petal.Width  Sepal.Length  Sepal.Width  Stump

<a id="p013-b005"></a>

<!-- p013-b005 -->
Figure 6: Bar plot of the top 10 most frequent tree types over all iterations. Trees with a single
binary split on Petal.Length occur the most often.

<a id="p013-b006"></a>

<!-- p013-b006 -->
3.3 Outlier Identiﬁcation with Multidimensional Scaling

<a id="p013-b007"></a>

<!-- p013-b007 -->
Proximity matrices combined with multidimensional scaling (MDS) are commonly used
in random forests to identify outlying observations (Breiman, 2001). Both proximites
and MDS have been shown to be useful tools and can be applied to wide range of data
types, including genomic and ecological data (for example, see Englund and Verikas,
2012; Cutler et al., 2007). However, to our knowledge, these methods have not yet been
implemented for a BART model. When two observations lie in the same terminal node
repeatedly they can be said to be similar, and so an N ×N proximity matrix is obtained
by accumulating the number of times at which this occurs for each pair of observations,
and subsequently divided by the total number of trees. A higher value indicates that two
observations are more similar. The proximity matrix is then visualized using classical
MDS (henceforth MDS) to plot their relationship in a lower dimensional projection.

<a id="p013-b008"></a>

<!-- p013-b008 -->
In BART there is a proximity matrix for every iteration and thus a posterior dis-
tribution of proximity matrices. While trivial to then apply MDS to each matrix we
introduce a rotational constraint so that we can similarly obtain a posterior distribu-
tion of each observation in the lower dimensional space. We ﬁrst choose a target iteration
(we use the iteration with lowest residual standard deviation) and apply MDS. For each
subsequent iteration we rotate the MDS solution matrix to match this target as closely
as possible using Procrustes’ method. We end up with a point for each observation per
iteration per MDS dimension. We then group the observations by the mean of each
group and produce a scatterplot, where each point represents the centroid of the lo-
cation of each observation across all the MDS solutions. This allows for an easier to
read estimate of potentially outlying data points. We extend this further by displaying
the 95% conﬁdence ellipses around each observation’s posterior location in the reduced
space. Since these are often overlapping we have created an interactive version that

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
14

<a id="p014-b002"></a>

<!-- p014-b002 -->
Figure 7: Interactive MDS plot of the iris data where the points are colored by class (in this
case, either Species). Each 95% conﬁdence ellipse corresponds to each observation’s posterior
location. When hovering the mouse pointer over an ellipse, the ellipse is highlighted and the
observation is displayed.

<a id="p014-b003"></a>

<!-- p014-b003 -->
highlights an observation’s ellipse when hovering the mouse pointer above the ellipse
(Figure 7 shows a screenshot of this interaction in use). The observation number is also
displayed during this action.

<a id="p014-b004"></a>

<!-- p014-b004 -->
In Figure 7, each point represents the centroid of the location of each observation
across all the MDS solutions and are colored according to their class (in this case, either
Species). We can see that most of the variability is, unsurprisingly, in the ﬁrst-dimension,
and while some points have quite diﬀerent posterior distributions, the uncertainty on
many of them is large. Observation 86 appears to have a large uncertainty and is sepa-
rated by some distance from the other observations in that class. This is an interesting
ﬁnding as previous outlier detection studies using the iris data (such as Acuna and
Rodriguez (2004) and Liu et al. (2015)) have not identiﬁed this observation as an out-
lier. Further investigation, by examining the tree structure and a proximity matrix plot
(which, in the interest of space, we omit here) show that this observation is commonly
found in the same nodes as those observations from the other class.

<a id="p014-b005"></a>

<!-- p014-b005 -->
3.4 Enhanced BART model diagnostics

<a id="p014-b006"></a>

<!-- p014-b006 -->
In this section, we examine some of the more common issues a researcher may face
when running a BART model. These include checking for convergence, the stability of
the trees, the eﬃciency of the algorithm, and the predictive performance of the model.
In our experience, most popular BART R packages are limited in scope for creating
informative model visualizations (with the possible exception of bartMachine which
features versions of Figures 8 and 9). Our goal in these plots is to provide a convenient

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
15

<a id="p015-b002"></a>

<!-- p015-b002 -->
and useful summary of the model’s characteristics which is invariant to the choice of
package. A useful side eﬀect of these plots is the ability to compare BART ﬁts from
diﬀerent BART R packages. In the following section we show a selection of diagnostic
plots using both the bartMachine and dbarts packages to build our models. Both
models have the same hyperparameters of 1000 iterations with a burn-in of 250 and 20
trees. We use the same two-species subset of the iris data as before.

<a id="p015-b003"></a>

<!-- p015-b003 -->
Acceptance Rate of Trees

<a id="p015-b004"></a>

<!-- p015-b004 -->
As discussed in Section 2, BART uses a Metropolis-Hastings algorithm to determine
the type of tree structure accepted at each tree in each MCMC iteration. The trees are
individually modiﬁed by either a grow, prune, change, or swap step and compared to its
previous version by calculating the acceptance ratio. The acceptance rate is therefore
measured as the percentage of accepted proposed trees across the iterations.

<a id="p015-b005"></a>

<!-- p015-b005 -->
Figure 8 shows the post burn-in percentage acceptance rate across 1000 iterations
for both BART models, where each point represents a single iteration. A regression line
is shown to indicate the changes in acceptance rate across iterations and to identify the
mean rate. Both plots are forced to display the same vertical axis range. Clearly there
is a higher acceptance rate (approx 35%) in the dbarts ﬁt. None of the iterations in
dbarts have zero trees accepted, while this occurs commonly for bartMachine. This
can also be seen in Figure 4 where there are runs of identical trees, indicating that no
new trees were accepted during this period.

<a id="p015-b006"></a>

<!-- p015-b006 -->
1.00                                                                                                                                                                    1.00

<a id="p015-b007"></a>

<!-- p015-b007 -->
0.75                                                                                                                                                                    0.75
% Acceptence Rate of Trees
                                                                                                                                            % Acceptence Rate of Trees0.500.50

<a id="p015-b008"></a>

<!-- p015-b008 -->
0.25                                                                                                                                                                    0.25

<a id="p015-b009"></a>

<!-- p015-b009 -->
0.00            250  500        750            1000                                                                                                                     0.00            250  500        750            1000
             0                                                                                                                                                                       0

<a id="p015-b010"></a>

<!-- p015-b010 -->
Iteration                                                                                                                                                               Iteration

<a id="p015-b011"></a>

<!-- p015-b011 -->
(a) Acceptance rate per iteration using                                                                                                                                 (b) Acceptance rate per iteration using
                        bartMachine                                                                                                                                                                 dbarts

<a id="p015-b012"></a>

<!-- p015-b012 -->
Figure 8: Post burn-in acceptance rate of trees per iteration for a bartMachine and dbarts
ﬁt in (a) and (b), respectively. A black regression line is shown to indicate the changes in
acceptance rate across iterations and to identify the mean rate. We can see that the dbarts ﬁt
has a higher acceptance rate than the bartMachine ﬁt.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
16

<a id="p016-b002"></a>

<!-- p016-b002 -->
Tree Depth, Node Number, and Split Distribution

<a id="p016-b003"></a>

<!-- p016-b003 -->
As with the acceptance rate, the average tree depth and average number of all nodes per
iteration can give an insight into the ﬁt’s stability. Figure 9 displays these two metrics
for both BART ﬁts. A locally estimated scatterplot smoothing (LOESS) regression line
is shown to indicate the changes in both the average tree depth and the average number
of nodes across iterations. From Figure 9 (a) and (c), we can see that both the post
burn-in average tree depth and the average number of nodes per iteration is much more
stable in the dbarts ﬁt. However, although we use the default number of iterations
suggested by the bartMachine package, increasing this may improve stability.

<a id="p016-b004"></a>

<!-- p016-b004 -->
Figure 10 shows the densities of split values over all post burn-in iterations for
each variable for both models (in green), combined with the densities of the predictor
variables (labeled “data”, in red). This plot appears to be new; we have not found
anything similar in any of the existing packages. We can see that the split value density
for Sepal.Width in the bartMachine ﬁt, in (a), has large peak at around 3.2 and the
bartMachine ﬁt’s split values have more modes.

<a id="p016-b005"></a>

<!-- p016-b005 -->
In addition to the previous plots, we provide a panel of basic summary diagnostics
of the model ﬁt which can be used for both classiﬁcation and regression models. For
the former, we display metrics such as precision-recall and ROC (with uncertainties
included), a confusion matrix, ﬁtted value plots, and a histogram of predicted proba-

<a id="p016-b006"></a>

<!-- p016-b006 -->
1.6                                                 1.6

<a id="p016-b007"></a>

<!-- p016-b007 -->
1.4                                                 1.4

<a id="p016-b008"></a>

<!-- p016-b008 -->
Mean Tree Depth  1.2                                Mean Tree Depth  1.2

<a id="p016-b009"></a>

<!-- p016-b009 -->
1.0                                                 1.0

<a id="p016-b010"></a>

<!-- p016-b010 -->
0.8                                                 0.8

<a id="p016-b011"></a>

<!-- p016-b011 -->
0  250  500        750  1000                        0  250  500        750  1000

<a id="p016-b012"></a>

<!-- p016-b012 -->
Iteration                                           Iteration

<a id="p016-b013"></a>

<!-- p016-b013 -->
(a) Average tree depth from bartMachine.            (b) Average tree depth from dbarts.

<a id="p016-b014"></a>

<!-- p016-b014 -->
4.0                                                 4.0

<a id="p016-b015"></a>

<!-- p016-b015 -->
Mean Tree Nodes  3.5                                Mean Tree Nodes  3.5

<a id="p016-b016"></a>

<!-- p016-b016 -->
3.0                                                 3.0

<a id="p016-b017"></a>

<!-- p016-b017 -->
2.5                                                 2.5

<a id="p016-b018"></a>

<!-- p016-b018 -->
0  250  500        750  1000                        0  250  500        750  1000

<a id="p016-b019"></a>

<!-- p016-b019 -->
Iteration                                           Iteration

<a id="p016-b020"></a>

<!-- p016-b020 -->
(c) Average number of nodes from bartMachine.       (d) Average number of nodes from dbarts.

<a id="p016-b021"></a>

<!-- p016-b021 -->
Figure 9: In the top row we show the post burn-in average tree depth per iteration for a
bartMachine and dbarts ﬁt in (a) and (b), respectively. In the bottom row we show the post
burn-in average number of nodes per iteration for a bartMachine and dbarts ﬁt in (c) and
(d), respectively. A black LOESS regression curve is shown to indicate the changes in both the
average tree depth and number of nodes across iterations.

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
17

<a id="p017-b002"></a>

<!-- p017-b002 -->
Sepal.Length               Sepal.Width                     Sepal.Length                  Sepal.Width

<a id="p017-b003"></a>

<!-- p017-b003 -->
split                                                      split
value                                                      value

<a id="p017-b004"></a>

<!-- p017-b004 -->
data                                                       data

<a id="p017-b005"></a>

<!-- p017-b005 -->
Petal.Length               Petal.Width                     Petal.Length                  Petal.Width

<a id="p017-b006"></a>

<!-- p017-b006 -->
split                                                      split
value                                                      value

<a id="p017-b007"></a>

<!-- p017-b007 -->
data                                                       data

<a id="p017-b008"></a>

<!-- p017-b008 -->
0  2  4             6  80     2  4            6  8         0  2  4             6         0  2  4            6

<a id="p017-b009"></a>

<!-- p017-b009 -->
Value                                                      Value

<a id="p017-b010"></a>

<!-- p017-b010 -->
(a) Split value distribution obtained from a               (b) Split value distribution obtained from a
                   bartMachine ﬁt.                                                dbarts ﬁt.

<a id="p017-b011"></a>

<!-- p017-b011 -->
Figure 10: Split values densities (in green) over all iterations for each variable overlayed on the
densities of the predictors (in red) for a bartMachine ﬁt in (a) and a dbarts ﬁt in (b).

<a id="p017-b012"></a>

<!-- p017-b012 -->
bilities. For the latter, we show a trace plot of the model variance, a Q-Q plot, and an
array of model performance plots and residual plots over all iterations. In the interest
of space, we exclude the summary diagnostics for the classiﬁcation model and display
the summary diagnostic plots for the regression model only, as seen in Section 5.

<a id="p017-b013"></a>

<!-- p017-b013 -->
4 Comparative analysis of variable Importance and
    Interactions in a BART model

<a id="p017-b014"></a>

<!-- p017-b014 -->
In this section we provide an examination of the variable inclusion proportion methods
for evaluating importance and interactions in a BART model (as outlined in Section
2.2) by comparing the raw inclusion proportions with and without uncertainty included
against alternative methods used to assess the importance and interactions of variables.
These alternative methods do not allow for the inclusion of uncertainty in the metrics
they create.

<a id="p017-b015"></a>

<!-- p017-b015 -->
As previously discussed, BART models obtain a measure of importance by observing
the proportion of times a variable is used as a split variable across all trees, averaged
over all iterations. The more times a variable is used as a split variable, the more
important that variable is deemed to be. Similarly, a measure of interaction can be
obtained in a BART model by observing the proportion of successive splits over all
trees, averaged over all iterations. However, as noted by Chipman et al. (2010), this
method of assessing importance (and interactions) comes with certain pitfalls. Namely,
if the number of trees is large, then non-important predictor variables can be preferred
as the likelihood is relatively ﬂat and so the tree prior dominates. This can lead to
to spurious importance and interactions scores for variables that, in reality, have little
inﬂuence on the response. This eﬀect can be mitigated somewhat by the inclusion of
uncertainty to evaluate the reliability of the measured importance or interaction scores.

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
18

<a id="p018-b002"></a>

<!-- p018-b002 -->
Additionally, Chipman et al. (2010) state that decreasing the number of trees when
building the model diminishes this eﬀect as less important variables get swapped out of
the trees for more informative variables.

<a id="p018-b003"></a>

<!-- p018-b003 -->
To compare the usefulness of a BART model’s importance and interactions, we
compare the BART methodology, with and without uncertainty included, against a
model agnostic approach to assess the importance and interactions. To measure the
agnostic variable importance we use a permutation method. Permutation importance
was ﬁrst introduced by Breiman (2001) and works by calculating the change in the
model’s predictive performance after a variable has been randomly permuted. That
is, a model score is initially recorded, then a single variable is randomly permuted
(this is repeated for each variable) and the model score is recalculated on the new
dataset. The diﬀerence between the baseline model’s performance and the permuted
model’s performance is taken as the variable importance score. To measure the agnostic
interactions we use Friedman’s H-statistic (or H-index) (Friedman and Popescu, 2008).
For this method the partial dependence for a pair of variables is compared to their
marginal eﬀects.

<a id="p018-b004"></a>

<!-- p018-b004 -->
Friedman’s H-statistic is deﬁned as:

<a id="p018-b005"></a>

<!-- p018-b005 -->
2 i=1 n [fjk(xij , xik) − fj (xij ) − fk(xik)]2
    Hjk =                                 n2                     (4)
                                          i=1 fjk(xij , xik)

<a id="p018-b006"></a>

<!-- p018-b006 -->
where fjk(xj, xk) represents the two-way partial dependence function of both variables,
fj(xj) and fk(xk) represent the partial dependence functions of the single variables,
and all partial dependence functions are mean-centered. The obtained measure is scaled
in the range (0,1). Inglis et al. (2022) note, however, that variations in the numerator
can lead to spuriously high H-values when the denominator in (4) is small because the
partial dependence function for the variables j and k is ﬂat in this case. To combat this,
the square-root of the average un-normalized (numerator only) version of Friedman’s
H2 for calculating pairwise interactions is suggested:

<a id="p018-b007"></a>

<!-- p018-b007 -->
1  n

<a id="p018-b008"></a>

<!-- p018-b008 -->
Hjk = n [fjk(xij , xik) − fj (xij ) − fk(xik)] (5)        2

<a id="p018-b009"></a>

<!-- p018-b009 -->
i=1

<a id="p018-b010"></a>

<!-- p018-b010 -->
To explore and compare the variable importance and variable interactions, we gen-
erate data using the Friedman benchmark equation (Friedman, 1991):

<a id="p018-b011"></a>

<!-- p018-b011 -->
y = 10 sin(πx1x2) + 20(x3 − 0.5)2 + 10x4 + 5x5 +
                         where xj ∼ U (0, 1), j = 1, 2, . . . , 10; ∼ N (0, 1).

<a id="p018-b012"></a>

<!-- p018-b012 -->
We simulate 250 observations and ﬁt a BART model using the dbarts R package, using
the default number of iterations (1000) and burn-in (100). We then set the number
of trees to be 20, 100, and 200 to evaluate how well the BART model can capture
the importance and interactions. There are ﬁve important variables and an interaction
between x1 and x2 in Equation 6, and ﬁve additional predictors x6, x7, . . . x10 unrelated
to the response.

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
19

<a id="p019-b002"></a>

<!-- p019-b002 -->
x1 x2 x3 x4 x5 x6 x7 x8 x9 x10  Vint                   x1 x2 x3 x4 x5 x6 x7 x8 x9 x10  Vint
 x1                                               0.4   x1                                               0.20
 x2                                               0.3   x2
 x3                                               0.2   x3                                               0.15
 x4                                               0.1   x4
 x5                                               0.0   x5                                               0.10
 x6                                                     x6
 x7                                        Vimp         x7                                               0.05
 x8                                               3     x8
 x9                                               2     x9                                               0.00
x10                                               1    x10
                                                  0                                               Vimp
                                                                                                         0.25
                                                                                                         0.20
                                                                                                         0.15
                                                                                                         0.10
                                                                                                         0.05
                                                                                                         0.00

<a id="p019-b003"></a>

<!-- p019-b003 -->
(a) Agnostic Method                                    (b) Inclusion proportion method (c) Inclusion proportion with
     with 20 trees.
                                                       with 20 trees.                                                uncertainty with 20 trees.

<a id="p019-b004"></a>

<!-- p019-b004 -->
x1 x2 x3 x4 x5 x6 x7 x8 x9 x10  Vint                   x1 x2 x3 x4 x5 x6 x7 x8 x9 x10  Vint
 x1                                               0.6   x1                                               0.100
 x2                                               0.4   x2                                               0.075
 x3                                               0.2   x3                                               0.050
 x4                                               0.0   x4                                               0.025
 x5                                                     x5                                               0.000
 x6                                        Vimp         x6
 x7                                               4     x7                                        Vimp
 x8                                               3     x8                                               0.16
 x9                                               2     x9                                               0.12
x10                                               1    x10                                               0.08
                                                  0                                                      0.04
                                                                                                         0.00

<a id="p019-b005"></a>

<!-- p019-b005 -->
(d) Agnostic Method                                    (e) Inclusion proportion method (f) Inclusion proportion with
    with 100 trees.
                                                       with 100 trees.                                               uncertainty with 100 trees.

<a id="p019-b006"></a>

<!-- p019-b006 -->
x1 x2 x3 x4 x5 x6 x7 x8 x9 x10                         x1 x2 x3 x4 x5 x6 x7 x8 x9 x10                         x1 x2 x3 x4 x5 x6 x7 x8 x9 x10
 x1                                                     x1                                                      x1
 x2                                                     x2
 x3                                        Vint         x3                                        Vint          x2                                                                                                                                                                                CV
 x4                                               0.6   x4                                               0.06                                                                                                                                 Vint
 x5                                               0.5   x5                                               0.05
 x6                                               0.4   x6                                               0.04   x3 0 0.06 0.015 0.03 0.045
 x7                                               0.3   x7                                               0.03                                                                                                                                                                                    0
 x8                                               0.2   x8                                               0.02
 x9                                               0.1   x9                                               0.01                                                                                                                                                                                0.3
x10                                               0.0  x10                                               0.00   x4

<a id="p019-b007"></a>

<!-- p019-b007 -->
Vimp                                                   Vimp                                                                                                                                                                                    0.6
                                                  4
                                                                                                         0.10                                                                                                                                                                         0.9
                                                  3                                                             x5
                                                                                                         0.05
                                                  2                                                                                                                                                                                                                               1.2
                                                                                                         0.00
                                                  1                                                             x6                                          Vimp

<a id="p019-b008"></a>

<!-- p019-b008 -->
0                                                                                                         0.035 0.07 0.105

<a id="p019-b009"></a>

<!-- p019-b009 -->
0                                                                                                                              0.14
                                                                                                                                                                                                                                                                                                0.1
                                                                                                                x7
                                                                                                                                                                                                                                                                                        0.13

<a id="p019-b010"></a>

<!-- p019-b010 -->
0.16  CV
                                                                                                                x8

<a id="p019-b011"></a>

<!-- p019-b011 -->
0.19

<a id="p019-b012"></a>

<!-- p019-b012 -->
0.22
                                                                                                                x9

<a id="p019-b013"></a>

<!-- p019-b013 -->
x10

<a id="p019-b014"></a>

<!-- p019-b014 -->
(g) Agnostic Method                                    (h) Inclusion proportion method (i) Inclusion proportion with
    with 200 trees.
                                                       with 200 trees.                                               uncertainty with 200 trees.

<a id="p019-b015"></a>

<!-- p019-b015 -->
Figure 11: Comparison of diﬀerent methods to determine importance and interactions in a
BART model with 20, 100, and 200 trees in the ﬁrst, second, and third rows respectively.

<a id="p019-b016"></a>

<!-- p019-b016 -->
In the ﬁrst column of Figure 11 (panels (a), (d), and (g)) we use the alternative
agnostic permutation approach for measuring importance and Friedman’s H-statistic
to obtain the interaction measures. In the second column (panels (b), (e), and (h)) we
calculate the standard BART model variable inclusion proportion for the importance
and interactions. Finally, in the third column (panels (c), (f), and (i)), we display the
same information as in the second column but with uncertainty included, in this case
via the coeﬃcient of variation. For each row of Figure 11 we set the number of trees to
20, 100, and 200.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
20

<a id="p020-b002"></a>

<!-- p020-b002 -->
Using the alternative agnostic method (ﬁrst column) the ﬁve important variables
are identiﬁed with x4 being ranked as the most important and the interaction between
x1 and x2 is prominent. This remains consistent, regardless of the number of trees
used when building the model. When using the inclusion proportions (second column)
the interaction between x1 and x2 is strong and individually x1 and x2 are the most
important. In (b) the ﬁve important variables are identiﬁed. However, as the number
of trees increases (see (e) and (h)) variables x6, . . . , x10 are incorrectly designated as
important. Spurious values are measured for both importance and interactions when
increasing the number of trees. Examining the VSUPs (third column) the interaction
between x1 and x2 is prominent and the ﬁve important variables are again evident.
Increasing the number of trees has the eﬀect of increasing the relative uncertainty for
the spurious values and therefore, highlights the variables of interest. For example, if
we compare panels (e) and (f) each based on 100 trees, we see that most of the spurious
importance and interaction values in (e) have a moderate degree of relative uncertainty
in (f).

<a id="p020-b003"></a>

<!-- p020-b003 -->
It is worth noting that for 20, 100, or 200 trees, although the agnostic method had
relatively consistent results, this method may not be computationally practical as it
is a slow calculation which gets compounded by the increase in trees. Additionally,
the agnostic approach would have be repeated multiple times to allow a measure of
uncertainty to be obtained. Conversely, calculating the inclusion proportion is quick.
For example, calculating the inclusion proportion for importance and interactions for
when the number of trees is 20 (as in panels (b) and (c)) took approximately 1.5 seconds
on a MacBook Pro 2.3 GHz Dual-Core Intel Core i5 with 8GB of RAM. Whereas, using
the agnostic approach to measure the importance and uncertainty (as in panel (a))
took approximately 43 seconds on the same machine. When viewed with the uncertainty
included, the inclusion proportion method performs well when compared to the agnostic
method, particularly when the number of trees is low.

<a id="p020-b004"></a>

<!-- p020-b004 -->
5 Case Study: Seoul Bike Sharing Data

<a id="p020-b005"></a>

<!-- p020-b005 -->
In this section we apply our methods on a larger real-world data set. Here we exam-
ine and create visualizations concerning bike sharing data from Seoul, South Korea
(Sathishkumar, 2020). The data contains 14 features and includes weather data (for
example, humidity, rainfall, snowfall, and several others), the time of the bike rental (in
seasons, months, and days), and some local information (such as if the day of rental
was a holiday), with the total number of bikes rented per day as the response. The orig-
inal data contained 8760 hourly observations which we summarize to obtain the daily
counts. For a full description of the data see the Supplementary Materials. The data
has been previously studied in Sathishkumar and Yongyun (2020a) and Sathishkumar
et al. (2020) who found that the temperature of the day was an important factor for
predicting the total number of rentals. Sathishkumar and Yongyun (2020b) also found
that the individual month and season play a signiﬁcant role in predicting bike rentals.

<a id="p020-b006"></a>

<!-- p020-b006 -->
For our study we ﬁt a BART model, using the BART package, with 1000 iterations,
a burn-in of 100, and 100 trees, with the goal of investigating which of the predictor

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
21

<a id="p021-b002"></a>

<!-- p021-b002 -->
variables has a signiﬁcant impact on the response. We apply a cube root transformation
to the response as initially the residuals displayed some evidence of non-normality. As
mentioned in Section 2.2 on factor dummy variables, we perform an aggregation of the
dummy variables’ inclusion proportions for both the importance and the interactions
so these metrics can be assessed on the entire factor. The variables treated as factors in
the data are Month (the month of the year a bike is rented), Season (season of the year
a bike is rented), Wkend (if the day of bike rental is a weekend or not), and Holiday (if
the day of bike rental is a public holiday or not).

<a id="p021-b003"></a>

<!-- p021-b003 -->
To begin Figure 12 shows the model’s diagnostics to assess the stability of the
model ﬁt. The top two rows indicate a reasonable performance of the residuals with
a moderately stable convergence of the residual standard deviation. The black vertical
line in the trace plot indicates the separation between the pre and post burn-in period.
The bottom row shows that the model ﬁts the training data well and that the Month is
clearly the most important variable for predicting the count of bikes rented. However,

<a id="p021-b004"></a>

<!-- p021-b004 -->
Q-Q plot                                        Trace plot

<a id="p021-b005"></a>

<!-- p021-b005 -->
2                                              2.0

<a id="p021-b006"></a>

<!-- p021-b006 -->
Sample    0                                   Sigma      1.6

<a id="p021-b007"></a>

<!-- p021-b007 -->
-2                                             1.2

<a id="p021-b008"></a>

<!-- p021-b008 -->
-2          0        2                 0.8                      300   600        900
                                                                0

<a id="p021-b009"></a>

<!-- p021-b009 -->
Theoretical                                                   Iteration

<a id="p021-b010"></a>

<!-- p021-b010 -->
Fitted vs Residuals                              Histogram

<a id="p021-b011"></a>

<!-- p021-b011 -->
30000

<a id="p021-b012"></a>

<!-- p021-b012 -->
2                                   Frequency

<a id="p021-b013"></a>

<!-- p021-b013 -->
Residual  0                                              20000

<a id="p021-b014"></a>

<!-- p021-b014 -->
-2                                             10000

<a id="p021-b015"></a>

<!-- p021-b015 -->
-4                                             0

<a id="p021-b016"></a>

<!-- p021-b016 -->
10  15      20       25     30                                -5.0  -2.5  0.0        2.5

<a id="p021-b017"></a>

<!-- p021-b017 -->
Fitted                                                        Residual

<a id="p021-b018"></a>

<!-- p021-b018 -->
Actual vs Fitted

<a id="p021-b019"></a>

<!-- p021-b019 -->
30                                                 Month
                                                           Season
Fitted    25                                  Variable
                                                              Temp
          20                                                Rainfall
                                                            Solar.R
          15                                                Holiday
                                                            Wkend
          10
                                                               Year
              10      15  20       25  30                 Humidity                0.1   0.2        0.3
                                                          Snowfall
                                                           Visibility

<a id="p021-b020"></a>

<!-- p021-b020 -->
Dew.Pt
                                                         Wind.Spd

<a id="p021-b021"></a>

<!-- p021-b021 -->
0.0

<a id="p021-b022"></a>

<!-- p021-b022 -->
Actual                                                       Importance

<a id="p021-b023"></a>

<!-- p021-b023 -->
Figure 12: General diagnostic plots for a BART regression ﬁt on bike sharing demand data. Top
left: A QQ-plot of the residuals after ﬁtting the model. Top right: σ by MCMC iteration. Middle
left: Residuals versus ﬁtted values with 95% credible intervals. Middle right: A histogram of
the residuals. Bottom Left: Actual values versus ﬁtted values with 95% credible intervals.
Bottom right: Variable importance plot with 25 to 75% quantile interval shown. We can see
in the bottom left panel that the model ﬁts the training data reasonably well, with a good
convergence seen in the top right panel.

<a id="page-022"></a>

## PDF page 22

<a id="p022-b001"></a>

<!-- p022-b001 -->
22

<a id="p022-b002"></a>

<!-- p022-b002 -->
in the bottom right panel, we can see that Month has a large 25-75% quantile interval
when compared to the other variables. The second most important variable is Season
followed by Temp (average daily temperature in ◦C).

<a id="p022-b003"></a>

<!-- p022-b003 -->
We explore the impact of the variables on the response by examining the impor-
tance and interactions jointly in the variable importance and variable interaction plots
of Figure 13. For illustration purposes only we show the plot without uncertainty in
the left panel and with uncertainty on the right (as before we use the coeﬃcient of
variation). In Figure 13 (a) we observe a strong interaction between the variable Month
and several others, notably; Rainfall (in mm), Solar.R (Solar radiance in mJ/m2), Sea-
son, and Temp. The strongest interaction can be seen between Month and Rainfall.
In Figure 13(b) many of the low importance and interaction scores have high relative
uncertainty, so the viewer’s attention is drawn to the interesting variables. The most
important variable Month remains important relative to its uncertainty. Equally, the
strong interactions observed in (a) between Month and several others have a low as-
sociated variation in (b). In (a) all variables except Month have similar importance
scores, but relative to uncertainty, the importance of the last seven variables (Humidity
to Wind.Spd) is reduced, represented by greeny-grey colors along the diagonal (b). The
interactions between these variables are mostly low and/or with high relative uncer-
tainty, the interaction between Snowfall and Year being an exception.

<a id="p022-b004"></a>

<!-- p022-b004 -->
In Figure 14 we take a deeper look at the structure of the trees for a selected itera-
tion. As before we choose the iteration with the lowest residual standard deviation. As
with the importance and interactions, by default we recombine the categorical variables
to display the entire factor. With such a large number of predictors, it can become

<a id="p022-b005"></a>

<!-- p022-b005 -->
onth ainfall olar.R on eas emp umidity kend ay ility olid isib ear   nowfal ew. l Pt ind.Spd
              MR S S T H WH V Y                                                    SDW

<a id="p022-b006"></a>

<!-- p022-b006 -->
Month                                                                          Vint
   Rainfall                                                                               0.05
   Solar.R                                                                                0.04
  Season                                                                                  0.03
                                                                                          0.02
     Temp                                                                                 0.01
 Humidity                                                                                 0.00

<a id="p022-b007"></a>

<!-- p022-b007 -->
Wkend                                                                           Vimp
   Holiday                                                                                0.4
  Visibility
                                                                                          0.3
      Year
 Snowfall                                                                                 0.2

<a id="p022-b008"></a>

<!-- p022-b008 -->
Dew.Pt                                                                                 0.1
Wind.Spd
                                                                                          0.0

<a id="p022-b009"></a>

<!-- p022-b009 -->
(a)                                                                                            (b)

<a id="p022-b010"></a>

<!-- p022-b010 -->
Figure 13: In (a) Variable importance and interaction plot without uncertainty. In (b) the
same values are shown but with the uncertainty included by use of a VSUP. In (b) we can see
that the interaction values between Month and several other variables have a low coeﬃcient of
variation associated with them.

<a id="page-023"></a>

## PDF page 23

<a id="p023-b001"></a>

<!-- p023-b001 -->
23

<a id="p023-b002"></a>

<!-- p023-b002 -->
Variable

<a id="p023-b003"></a>

<!-- p023-b003 -->
Month
                                                                                                                                                                                                                                  Season
                                                                                                                                                                                                                                  Temp
                                                                                                                                                                                                                                  Solar.R
                                                                                                                                                                                                                                  Rainfall
                                                                                                                                                                                                                                  Others

<a id="p023-b004"></a>

<!-- p023-b004 -->
Figure 14: All trees from a selected iteration, highlighting the most interesting variables and
sorted by the frequency of tree type. In this case, the terminal nodes are colored dark grey and
the stumps have been removed.

<a id="p023-b005"></a>

<!-- p023-b005 -->
challenging to eﬀectively display a distinguishable hue for each when plotting the trees.
To combat this we can select the most interesting variables observed in Figure 13 and
highlight them by using bright discernible colors. To aid in eﬃcient examination, we
sort the trees by frequency of tree type and remove the stumps.

<a id="p023-b006"></a>

<!-- p023-b006 -->
In this iteration we can see that the most common tree is a single binary split with
Month as the parent. It should also be noted that Month is chosen as the root parent
more frequently than any other variable and also appears deeper in several other trees
and is subsequently the most common variable found in this iteration. The previously
noted interactions between Month and the other variables can be observed in the lower
portion of the plot.

<a id="p023-b007"></a>

<!-- p023-b007 -->
We employ our MDS plot in Figure 15 to help ﬁnd outliers. Here we can see that each
observation has moderate uncertainty, represented by the surrounding 95% uncertainty
ellipses. We have highlighted observation 347 which lies slightly farther away from the
group. Inspecting this observation in the data tells us that this observation corresponds
to bike rentals on December 24th, which is a public holiday. Bike rentals were well
below average for this day, particularly for a public holiday, which has usually high bike
rentals. The temperature on this day was also well below average. This may indicate as
to why this particular observation lies slightly farther from its group.

<a id="p023-b008"></a>

<!-- p023-b008 -->
To summarize, we have used our visualizations to identify and examine variables
associated with the prediction of bike rentals in Seoul, South Korea. Our approach

<a id="page-024"></a>

## PDF page 24

<a id="p024-b001"></a>

<!-- p024-b001 -->
24

<a id="p024-b002"></a>

<!-- p024-b002 -->
347

<a id="p024-b003"></a>

<!-- p024-b003 -->
Figure 15: MDS plot of a BART ﬁt on the Seoul bike sharing data. The observations appear to
have a moderate degree of uncertainty. Observation 347 (highlighted) appears to be an outlier
as it lies slightly farther away from its group.

<a id="p024-b004"></a>

<!-- p024-b004 -->
allowed us to examine the overall model ﬁt and how individual and pairs of variables
impact on the ﬁt. Through our tree-based plots we can examine the inner structure
of our ﬁt. Speciﬁcally, we found the month a bike was rented was ranked the most
important variable. Our methods rated Season as an important predictor, agreeing
with previous studies (Sathishkumar and Yongyun, 2020b). We also ﬁnd Temperature
to be important, again verifying the ﬁndings of Sathishkumar and Yongyun (2020a) and
Sathishkumar et al. (2020).

<a id="p024-b005"></a>

<!-- p024-b005 -->
6 Discussion

<a id="p024-b006"></a>

<!-- p024-b006 -->
We have presented new and informative visualizations for posterior evaluation of BART
models. We extend the traditional method of assessing variable importance and variable
interactions by including the uncertainty that comes with Bayesian models in our point
plots and heatmaps that feature the value suppressing uncertainty palettes methods of
Correll et al. (2018). With our tree-based plots in Section 3.2 we can examine the struc-
ture of the decision trees that are created when building the model as well as providing
useful summaries of tree types by way of grouping tree structures by diﬀerent metrics.
We display outlier detection methods by way of an interactive multidimensional scaling
plot in Section 3.3 to provide an in-depth examination of a model’s ﬁt. Finally, we pro-
vide a selection of enhanced model diagnostic plots in Section 3.4, which are practical
for assessing a model ﬁt via a suite of plots that visualize aspects of a model such as
stability, tree acceptance rate, average number of nodes, and average tree depth plots.
These plots also provide a useful summary of the overall model ﬁt via convergence,
residual, and Q-Q plots (for regression), and ROC, precision-recall, and confusion ma-

<a id="page-025"></a>

## PDF page 25

<a id="p025-b001"></a>

<!-- p025-b001 -->
25

<a id="p025-b002"></a>

<!-- p025-b002 -->
trices (for classiﬁcation). Our approach is simple to use, adaptable, customisable, and
can be useful for comparing diﬀerent BART model ﬁts.

<a id="p025-b003"></a>

<!-- p025-b003 -->
Our importance and interaction plots can be useful in determining which variables
have the greatest impact on the response and the inclusion of uncertainty can help in
deciding if a given variable’s importance is worthwhile. A drawback to this method is
that the use of inclusion proportions as an importance/interaction measure relies on
the splitting rules in the model. Since BART chooses the splitting rule uniformly across
all variables, non-important variables can be included. This eﬀect can be mitigated by
selecting a smaller number of trees, however this may limit the predictive performance
of the model, as noted by Chipman et al. (2010). The examples of Section 4 show that
using the proportions alone as an importance measure can be misleading, but that the
use of a VSUPs with relative uncertainty provide a correction.

<a id="p025-b004"></a>

<!-- p025-b004 -->
A current drawback occurs when the number of trees and/or MCMC iterations is
large, so that the computational time to build the data frame of trees used for producing
these visualizations can vary, depending on the R package used. For example, a model
with 20 trees and 500 MCMC iterations took approximately 8.2, 9.2, and 90 seconds for
a BART, dbarts, and bartMachine ﬁt, respectively, on a MacBook Pro 2.3 GHz Dual-
Core Intel Core i5 with 8GB of RAM. The disparity between bartMachine and the
other packages is due to the way bartMachine uses a Java back-end to extract the raw
node data from the model. Although some steps were taken to speed up this process, it
remains largely outside of our control.

<a id="p025-b005"></a>

<!-- p025-b005 -->
Our methods are ﬂexible and can be easily extended to work with other BART
packages, such as bayesplot (Gabry et al., 2019), which is an R package that provides
a large library of plotting methods for use with Bayesian models ﬁts. Similarly, our
methods could be extended to incorporate diﬀerent extensions of BART, such as the
methods of Prado et al. (2021) for model trees BART (MOTR-BART). Rather than
having a single value for the prediction at the node level, MOTR-BART estimates a
linear predictor using the covariates that were used as split variables in the relevant
tree. A diﬀerent method for measuring the importance and interactions could also be
investigated for future work, such as DART (Linero, 2018), which modiﬁes a BART
model by placing a Dirichlet hyper-prior on the splitting proportions of the regression
tree prior. When using DART, Linero (2018) recommend selecting predictor variables
from a so-called median probability model (Barbieri and Berger, 2004) to conduct vari-
able selection, where the median probability model is deﬁned as a model containing
variables whose posterior inclusion probability is at least 50%. Alternatively, Shapley
values (Shapley, 1997) could be used to measure importance.

<a id="p025-b006"></a>

<!-- p025-b006 -->
References

<a id="p025-b007"></a>

<!-- p025-b007 -->
Acuna, E. and Rodriguez, C. (2004). “A meta analysis study of outlier detection meth-
   ods in classiﬁcation.” Technical paper, Department of Mathematics, University of
   Puerto Rico at Mayaguez , 1: 25. 14

<a id="p025-b008"></a>

<!-- p025-b008 -->
Barbieri, M. M. and Berger, J. O. (2004). “Optimal predictive model selection.” The
   annals of statistics, 32(3): 870–897. 25

<a id="page-026"></a>

## PDF page 26

<a id="p026-b001"></a>

<!-- p026-b001 -->
26

<a id="p026-b002"></a>

<!-- p026-b002 -->
Barlow, T. and Neville, P. (2001). “A comparison of 2-D visualizations of hierarchies.”
   In Information Visualization, IEEE Symposium on, 131–131. Citeseer. 10

<a id="p026-b003"></a>

<!-- p026-b003 -->
Blattenberger, G. and Fowles, R. (2014). “Avalanche forecasting: Using bayesian ad-
   ditive regression trees (BART).” In Demand for Communications Services–Insights
   and Perspectives, 211–227. Springer. 1

<a id="p026-b004"></a>

<!-- p026-b004 -->
Breiman, L. (2001). “Random Forests.” Machine Learning, 45(1): 5–32. 2, 13, 18

<a id="p026-b005"></a>

<!-- p026-b005 -->
Brodlie, K., Allendes Osorio, R., and Lopes, A. (2012). “A review of uncertainty in data
   visualization.” Expanding the frontiers of visual analytics and visualization, 81–109.
   2

<a id="p026-b006"></a>

<!-- p026-b006 -->
Chipman, H. A., George, E. I., and McCulloch, R. E. (2010). “BART: Bayesian additive
   regression trees.” The Annals of Applied Statistics, 4(1): 266–298. 1, 4, 5, 6, 7, 17,
   18, 25

<a id="p026-b007"></a>

<!-- p026-b007 -->
Correll, M., Moritz, D., and Heer, J. (2018). “Value-suppressing uncertainty palettes.”
   In Proceedings of the 2018 CHI Conference on Human Factors in Computing Systems,
   1–11. 2, 24

<a id="p026-b008"></a>

<!-- p026-b008 -->
Cutler, D. R., Edwards Jr, T. C., Beard, K. H., Cutler, A., Hess, K. T., Gibson, J., and
   Lawler, J. J. (2007). “Random forests for classiﬁcation in ecology.” Ecology, 88(11):
   2783–2792. 13

<a id="p026-b009"></a>

<!-- p026-b009 -->
Dorie, V. (2020). “dbarts: Discrete Bayesian Additive Regression Trees Sampler.” R
   package version 0.9-19.
   URL https://CRAN.R-project.org/package=dbarts 2

<a id="p026-b010"></a>

<!-- p026-b010 -->
Englund, C. and Verikas, A. (2012). “A novel approach to estimate proximity in a
   random forest: An exploratory study.” Expert systems with applications, 39(17):
   13046–13050. 13

<a id="p026-b011"></a>

<!-- p026-b011 -->
Fisher, R. A. (1936). “The use of multiple measurements in taxonomic problems.”
   Annals of eugenics, 7(2): 179–188. 8

<a id="p026-b012"></a>

<!-- p026-b012 -->
Friedman, J. H. (1991). “Multivariate Adaptive Regression Splines.” The Annals of
   Statistics, 19(1): 1–67. 18

<a id="p026-b013"></a>

<!-- p026-b013 -->
— (2000). “Greedy Function Approximation: A Gradient Boosting Machine.” The
   Annals of Statistics, 29. 2

<a id="p026-b014"></a>

<!-- p026-b014 -->
Friedman, J. H. and Popescu, B. E. (2008). “Predictive learning via rule ensembles.”
   The Annals of Applied Statistics., 916–954. 18

<a id="p026-b015"></a>

<!-- p026-b015 -->
Gabry, J., Simpson, D., Vehtari, A., Betancourt, M., and Gelman, A. (2019). “Visual-
   ization in Bayesian workﬂow.” J. R. Stat. Soc. A, 182: 389–402. 25

<a id="p026-b016"></a>

<!-- p026-b016 -->
Hahn, P. R., Murray, J. S., Carvalho, C. M., et al. (2020). “Bayesian regression tree
   models for causal inference: regularization, confounding, and heterogeneous eﬀects.”
   Bayesian Analysis. 1

<a id="p026-b017"></a>

<!-- p026-b017 -->
He, J., Yalov, S., and Hahn, P. R. (2019). “XBART: Accelerated Bayesian additive

<a id="page-027"></a>

## PDF page 27

<a id="p027-b001"></a>

<!-- p027-b001 -->
27

<a id="p027-b002"></a>

<!-- p027-b002 -->
regression trees.” Proceedings of the 22nd International Conference on Artiﬁcial In-
   telligence and Statistics, 89. 6

<a id="p027-b003"></a>

<!-- p027-b003 -->
Hern´andez, B., Pennington, S. R., and Parnell, A. C. (2015). “Bayesian methods for
   proteomic biomarker development.” EuPA Open Proteomics, 9: 54–64. 1

<a id="p027-b004"></a>

<!-- p027-b004 -->
Hern´andez, B., Raftery, A. E., Pennington, S. R., and Parnell, A. C. (2018). “Bayesian
   additive regression trees using Bayesian model averaging.” Statistics and computing,
   28(4): 869–890. 6

<a id="p027-b005"></a>

<!-- p027-b005 -->
Hill, J. L. (2011). “Bayesian nonparametric modeling for causal inference.” Journal of
   Computational and Graphical Statistics, 20(1): 217–240. 1

<a id="p027-b006"></a>

<!-- p027-b006 -->
Inglis, A., Parnell, A., and Hurley, C. B. (2022). “Visualizing Variable Importance and
   Variable Interaction Eﬀects in Machine Learning Models.” Journal of Computational
   and Graphical Statistics, 1–13. 2, 8, 9, 18

<a id="p027-b007"></a>

<!-- p027-b007 -->
Kapelner, A. and Bleich, J. (2016). “bartMachine: Machine Learning with Bayesian
   Additive Regression Trees.” Journal of Statistical Software, 70(4): 1–40. 2, 7

<a id="p027-b008"></a>

<!-- p027-b008 -->
Kruskal, J. B. and Landwehr, J. M. (1983). “Icicle plots: Better displays for hierarchical
   clustering.” The American Statistician, 37(2): 162–168. 4

<a id="p027-b009"></a>

<!-- p027-b009 -->
Linero, A. R. (2018). “Bayesian regression trees for high-dimensional prediction and
   variable selection.” Journal of the American Statistical Association, 113(522): 626–
   636. 25

<a id="p027-b010"></a>

<!-- p027-b010 -->
Linero, A. R., Basak, P., Li, Y., and Sinha, D. (2021). “Bayesian Survival Tree Ensem-
   bles with Submodel Shrinkage.” Bayesian Analysis, 1(1): 1–24. 6

<a id="p027-b011"></a>

<!-- p027-b011 -->
Linero, A. R. and Yang, Y. (2018). “Bayesian regression tree ensembles that adapt to
   smoothness and sparsity.” Journal of the Royal Statistical Society: Series B (Statis-
   tical Methodology), 80(5): 1087–1110. 1, 6

<a id="p027-b012"></a>

<!-- p027-b012 -->
Liu, Y., Traskin, M., Lorch, S. A., George, E. I., and Small, D. (2015). “Ensemble of
   trees approaches to risk adjustment for evaluating a hospital’s performance.” Health
   care management science, 18(1): 58–66. 1, 14

<a id="p027-b013"></a>

<!-- p027-b013 -->
Pang, A. T., Wittenbrink, C. M., Lodha, S. K., et al. (1997). “Approaches to uncertainty
   visualization.” The Visual Computer , 13(8): 370–390. 2

<a id="p027-b014"></a>

<!-- p027-b014 -->
Prado, E. B., Moral, R. A., and Parnell, A. C. (2021). “Bayesian additive regression
   trees with model trees.” Statistics and Computing, 31(3): 1–13. 1, 25

<a id="p027-b015"></a>

<!-- p027-b015 -->
Robertson, P. K. and O’Callaghan, J. F. (1986). “The generation of color sequences
   for univariate and bivariate mapping.” IEEE Computer Graphics and Applications,
   6(2): 24–32. 2

<a id="p027-b016"></a>

<!-- p027-b016 -->
Sathishkumar, V. (2020). “Seoul Bike Sharing Demand Prediction.” 20

<a id="p027-b017"></a>

<!-- p027-b017 -->
Sathishkumar, V., Park, J., and Cho, Y. (2020). “Using data mining techniques for bike
   sharing demand prediction in metropolitan city.” Computer Communications, 153:
   353–366. 20, 24

<a id="page-028"></a>

## PDF page 28

<a id="p028-b001"></a>

<!-- p028-b001 -->
28

<a id="p028-b002"></a>

<!-- p028-b002 -->
Sathishkumar, V. and Yongyun, C. (2020a). “A rule-based model for Seoul Bike shar-
   ing demand prediction using weather data.” European Journal of Remote Sensing,
   53(sup1): 166–183. 20, 24

<a id="p028-b003"></a>

<!-- p028-b003 -->
— (2020b). “Season wise bike sharing demand analysis using random forest algorithm.”
   Computational Intelligence. 20, 24

<a id="p028-b004"></a>

<!-- p028-b004 -->
Shapley, L. S. (1997). “A value for n-person games.” Classics in game theory, 69. 25

<a id="p028-b005"></a>

<!-- p028-b005 -->
Sparapani, R., Spanbauer, C., and McCulloch, R. (2021). “Nonparametric Machine
   Learning and Eﬃcient Computation withBayesian Additive Regression Trees: The
   BART R Package.” Journal of Statistical Software, 97(1): 1–66. 2

<a id="p028-b006"></a>

<!-- p028-b006 -->
Sparapani, R. A., Logan, B. R., McCulloch, R. E., and Laud, P. W. (2016). “Nonpara-
   metric survival analysis using Bayesian additive regression trees (BART).” Statistics
   in medicine, 35(16): 2741–2753. 1, 6

<a id="p028-b007"></a>

<!-- p028-b007 -->
Starling, J. E., Murray, J. S., Carvalho, C. M., Bukowski, R. K., and Scott, J. G. (2020).
   “BART with targeted smoothing: An analysis of patient-speciﬁc stillbirth risk.” The
   Annals of Applied Statistics, 14(1): 28–50. 6

<a id="p028-b008"></a>

<!-- p028-b008 -->
Strode, G., Morgan, J. D., Thornton, B., Mesev, V., Rau, E., Shortes, S., and Johnson,
   N. (2019). “Operationalizing Trumbo’s principles of bivariate choropleth map design.”
   Cartographic Perspectives, 94: 5–24. 9

<a id="p028-b009"></a>

<!-- p028-b009 -->
Tan, Y. V. and Roy, J. (2019). “Bayesian additive regression trees and the General
   BART model.” Statistics in medicine, 38(25): 5048–5069. 6

<a id="p028-b010"></a>

<!-- p028-b010 -->
Teuling, A., St¨ockli, R., and Seneviratne, S. I. (2011). “Bivariate colour maps for
   visualizing climate data.” International journal of climatology, 31(9): 1408–1412. 2

<a id="p028-b011"></a>

<!-- p028-b011 -->
Torgerson, W. S. (1952). “Multidimensional scaling: I. Theory and method.” Psychome-
   trika, 17(4): 401–419. 3

<a id="p028-b012"></a>

<!-- p028-b012 -->
Trumbo, B. E. (1981). “A theory for coloring bivariate statistical maps.” The American
   Statistician, 35(4): 220–226. 9

<a id="p028-b013"></a>

<!-- p028-b013 -->
Um, S. (2021). “Bayesian Additive Regression Trees for Multivariate Responses.” Ph.D.
   thesis, The Florida State University. 6

<a id="p028-b014"></a>

<!-- p028-b014 -->
Wei, P., Lu, Z., and Song, J. (2015). “Variable importance analysis: a comprehensive
   review.” Reliability Engineering & System Safety, 142: 399–432. 6
