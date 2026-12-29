---
id: "koo2018integrating"
title: "Integrating Spatial Data Analysis Functionalities in a GIS Environment: Spatial Analysis Using ArcGIS Engine and R (SAAR)"
source_file: "The Art of Uncertain Topoplots/papers/uncertainty-tools/koo2018integrating.pdf"
source_sha256: "b11eddb1dc22b996a1b226ce10aabe2db54353a0e606430f5a040ad52fa4516a"
extraction_format: 1
---

# Integrating Spatial Data Analysis Functionalities in a GIS Environment: Spatial Analysis Using ArcGIS Engine and R (SAAR) — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Received: 30 January 2018 | Revised: 17 April 2018 | Accepted: 18 April 2018

<a id="p001-b002"></a>

<!-- p001-b002 -->
DOI: 10.1111/tgis.12452

<a id="p001-b003"></a>

<!-- p001-b003 -->
RESEARCH ARTICLE

<a id="p001-b004"></a>

<!-- p001-b004 -->
Integrating spatial data analysis functionalities
in a GIS environment: Spatial Analysis using
ArcGIS Engine and R (SAAR)

<a id="p001-b005"></a>

<!-- p001-b005 -->
Hyeongmo Koo  | Yongwan Chun  | Daniel A. Griffith

<a id="p001-b006"></a>

<!-- p001-b006 -->
School of Economic, Political and Policy      Abstract
Sciences, The University of Texas at Dallas,
Richardson, TX, USA                           Spatial data analysis (SDA) tools to efficiently handle and explore spa-
                                              tial data have become readily available. Although these SDA tools
Correspondence                                have their own strengths and purposes, they suffer from limited sup-
Hyeongmo Koo, The University of Texas at      port in terms of a development environment offering easy
Dallas, School of Economic, Political and     customization and high extensibility, a strength of open source soft-
Policy Sciences, 800 West Campbell Road,      ware. This article presents a standalone software package for SDA in
Richardson, TX 75080, USA,                    a geographic information system (GIS) environment, called Spatial
Email: Hyeongmo.Koo@utdallas.edu              Analysis using ArcGIS Engine and R (SAAR), which provides an inte-
                                              grated GIS and SDA environment. A set of SDA tools in SAAR utilizes
                                              functions in R using R.NET, while other tools were developed in .NET
                                              independent of R. SAAR provides an efficient working environment
                                              for both general and advanced GIS users. For general GIS users with
                                              limited programming skills, SAAR furnishes advanced SDA tools in a
                                              popular ArcGIS environment with graphical user interfaces. For
                                              advanced GIS users, SAAR offers an extensible GIS platform to help
                                              them customize and implement SDA functions with relatively little
                                              development effort. This article demonstrates some functionalities of
                                              SAAR using census data for Texas counties.

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 | INTRODUCTION

<a id="p001-b008"></a>

<!-- p001-b008 -->
A synergy arising from integrating spatial data analysis (SDA) techniques with geographic information systems has
been discussed in the literature (e.g. Goodchild, Haining, & Wise, 1992), revealing that an integration of these two
components provides capabilities to efficiently handle spatial data for GIS, and to effectively visualize and explore data
for SDA. Some well-known outcomes within this context include GeoDa and OpenGeoDa (Anselin, Syabri, & Kho,
2006; Anselin & McCann, 2009), CommonGIS (Andrienko et al., 2002; Andrienko, Andrienko, & Voss, 2003), STARS
(Rey & Janikas, 2006), and GeoSurveillance (Yamada, Rogerson, & Lee, 2009). These packages offer a wide array of
SDA tools and GIS functions, each offering slightly different strengths according to its designed purpose. Regardless,
these packages also have potential weaknesses. First, they do not support a seamless working environment between
SDA and GIS. Analysts may need to move back and forth between an SDA tool and GIS software, for example, to

<a id="p001-b009"></a>

<!-- p001-b009 -->
Transactions in GIS. 2018;22:721–736.         wileyonlinelibrary.com/journal/tgis  © 2018 John Wiley & Sons Ltd | 721

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
722  |      KOO ET AL.

<a id="p002-b002"></a>

<!-- p002-b002 -->
create a high-quality final map with an SDA result. This undesirable feature can be a hurdle for GIS users who are not
familiar with a particular SDA tool. Second, many of the packages either do not support, or are limited in their support
of, a development environment for customization and/or extensibility. For example, spatial regression capabilities, such
as those based upon the simultaneous autoregressive or conditional autoregressive model, are lacking in these pack-
ages. Although some packages support an open source environment, extensive programming is necessary to implement
SDA functions. In contrast, one strength of R, an open source software environment for statistical computing and
graphics, is its high extensibility and easy customization; that is, users can freely customize and extend its functions.
However, R requires a very steep learning curve due to its command-line interface, and is still limited in its abilities and
user-friendliness for visualizing and exploring spatial data.

<a id="p002-b003"></a>

<!-- p002-b003 -->
This article presents an SDA software package in a popular ArcGIS environment, called Spatial Analysis using Arc-
GIS Engine and R (SAAR). This application provides an environment integrating GIS and SDA using ArcGIS Engine and
R. Specifically, using ArcGIS Engine components, SAAR can efficiently and effectively visualize and explore spatial data
with a familiar and interactive graphical user interface (GUI) in a popular GIS environment, and can also support a light-
weight and specialized standalone application environment rather than a complete and general-purpose GIS applica-
tion. SDA tools in SAAR are implemented programmatically with R functions based on an interoperability bridge
program R.NET (R.NET, 2015). This seamless interoperation between ArcGIS Engine and R is hidden from end-users,
and does not require a user to open and install R and other additional components. In this development environment,
SAAR furnishes various advanced SDA tools with relatively little development effort. In addition, it can provide an effi-
cient development framework with high extensibility and easy customization because it involves an open source
environment.

<a id="p002-b004"></a>

<!-- p002-b004 -->
This article provides a detail introduction to SAAR. Section 2 describes the motivation for its development. Section
3 presents the main functionality of SAAR with its distinctive development configuration. Then, detailed capabilities of
the functions are illustrated in Section 4, with median house values in Texas counties (Section 5). Following an evalua-
tion of the software in Section 6, this article concludes in Section 7 with a discussion on future directions for the con-
tinued development of SAAR.

<a id="p002-b005"></a>

<!-- p002-b005 -->
2 | MOTIVATION

<a id="p002-b006"></a>

<!-- p002-b006 -->
SDA and GIS have been incorporated in two general approaches (Goodchild et al., 1992). One modifies or extends
statistical software packages for spatial data handling (e.g. LeSage, 1999; Bivand, 2000; Bivand & Gebhardt,
2000). Although this approach provides an easy implementation of SDA techniques for GIS, it suffers from two
major drawbacks. First, because of its aspatial statistical software environment, this approach has limited visual-
izing methods for spatial data. Hence, this incorporation is limited in exploratory SDA (ESDA) (Symanzik, 2014)
and model validation checking, which is inconsistent with the trend of modern software development (Goodchild
et al., 1992). Second, general statistical software packages (e.g. R and SAS) often require a steep learning curve
(Delmelle, Delmelle, Casas, & Barto, 2011), because of their command-line interfaces and programming skill
requirements.

<a id="p002-b007"></a>

<!-- p002-b007 -->
Another approach is integrating SDA tools into a GIS application. Broadly speaking, this approach can be further
classified into either loose or tight coupling of an existing GIS application with a statistical application, or a standalone
application (Goodchild et al., 1992). In loose coupling, GIS and statistical applications operate independently and trans-
fer input and output files through common data formats (e.g. CrimeStat) (Levine, 2010). A manual communication
between input and output files in loose coupling causes inefficiencies in workflow. In contrast, tight coupling modifies
a GIS application to operate statistical software packages within the GIS environment (e.g. Symanzik, Cook, Lewin-
Koh, Majure, & Megretskaia, 2000; Rura & Griffith, 2010; Delmelle et al., 2011). Thus, tight coupling can allow commu-
nications between GIS and statistical applications through a GIS application interface, and hide a process for data
exchange from end-users (Delmelle et al., 2011). Also, tight coupling generally supports an interactive exploration of
spatial data through linked windows and brushing techniques in GIS applications (e.g. Unwin & Hofmann, 1997; Bruns-
don, Fotheringham, & Charlton, 1998; Dykes, 1998; Haining, Wise, & Ma, 1998). However, tight coupling can

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
KOO ET AL.       |  723

<a id="p003-b002"></a>

<!-- p003-b002 -->
potentially suffer from application version upgrades, because it primarily relies on main GIS software. That is, a tight
coupling application requires installation of particular GIS software, and needs constant maintenance to match its ver-
sion to that of the employed GIS software, specifically when new version releases of the main GIS software occur.

<a id="p003-b003"></a>

<!-- p003-b003 -->
For integrating SDA with GIS, standalone software packages have been developed to provide a more efficient
installation and a more stable maintenance environment than coupling implementations (e.g. Andrienko et al., 2002,
2003; Anselin et al., 2006; Rey & Janikas, 2006; Anselin & McCann, 2009; Yamada et al., 2009; Jacquez, Goovaerts,
Kaufmann, & Rommel, 2014). However, these standalone software packages often require extensive efforts for devel-
opment because SDA techniques may need to be developed from scratch. Furthermore, basic GIS functions are not
readily available and need to be programmatically implemented (Vandergast, Perry, Lugo, & Hathaway, 2011). Even if
extensive effort is expended to develop a standalone software package, an update of the software package (e.g. an
implementation of new SDA techniques) still requires huge development efforts due to a limitation of the software
package for customization and/or extensibility. For example, Open GeoDa (Anselin & McCann, 2009) and spatial statis-
tics tools in ArcGIS Desktop (Esri, 2016), which are popular SDA applications, still have limited spatial regression capa-
bilities. In addition, although SpaceStat 4.0 (Jacquez et al., 2014) furnishes various aspatial regression procedures (e.g.
Poisson and logistic models) and mixed model regression, it also contains only spatial lag and error models.

<a id="p003-b004"></a>

<!-- p003-b004 -->
SAAR was developed to overcome these limitations by integrating ArcGIS Engine and R. Specifically, ArcGIS
Engine, which supports building a customized standalone GIS application without requiring the complete ArcGIS Desk-
top environment, helps SAAR efficiently visualize and explore spatial data with familiar GUIs in a popular GIS environ-
ment. In addition, it provides stable maintenance in a standalone application environment, with a smaller amount of
required disk space than that of a complete GIS application. SAAR implements powerful SDA functions relatively easily
because it utilizes various SDA functions in R, benefitting from R’s open source environment (Bivand & Gebhardt,
2000; Bivand, Pebesma, & Gomez-Rubio, 2013b). Furthermore, SAAR can achieve high extensibility and easy custom-
ization because of a relatively simple development process for integration between ArcGIS Engine and R.

<a id="p003-b005"></a>

<!-- p003-b005 -->
This preceding integration is consistent with efforts to integrate R functionalities in popular GIS applications: R
and ArcGIS. However, because the R processing configuration in QGIS still has a command-line-based interface to exe-
cute R functions from a GIS environment (i.e. not a GUI), GIS end-users still find these modules difficult to use without
acquiring R programming skills. The R-ArcGIS Bridge can implement R functions in a geoprocessing tool in an ArcGIS
environment, and help to visualize geoprocessing results with a map. However, because the current R-ArcGIS Bridge
supports limited output types in an ArcGIS dataset (e.g. a shapefile and geodatabase), it cannot produce various types
of SDA results (e.g. graphs and summary tables).

<a id="p003-b006"></a>

<!-- p003-b006 -->
3 | THE DEVELOPMENT ARCHITECTURE

<a id="p003-b007"></a>

<!-- p003-b007 -->
SAAR is a standalone application including two main groups of functionalities: GIS and SDA (Figure 1). Each group
consists of two components: a visualization and an analytic engine. The visualization engines for both groups use
the .NET Framework for displaying general graphics windows and controls. ArcGIS Engine is used for map display
and navigation for GIS functionality. Note that a valid Esri license (i.e. an ArcGIS Engine Runtime or an ArcGIS
Desktop license) is required to run SAAR. Meanwhile, SAAR has separate analytic engines for GIS and SDA func-
tionalities. Specifically, the GIS analytic engine utilizes ArcObjects to manipulate and retrieve spatial data, and the
analytic engine for SDA techniques utilizes R functions.

<a id="p003-b008"></a>

<!-- p003-b008 -->
The distinctive feature in the development environment of SAAR is the integration of these two different GIS
and SDA analytic engines using an interoperability bridge program R.NET (R.NET, 2015). Because the GIS func‐
tionality of SAAR is developed in the .NET Framework, operating R functions within the .NET Framework through
R.NET is the first integration step. Specifically, R.NET enables R functions to operate in the native R shared li‐
braries within the .NET Framework. In SAAR, all necessary R libraries and developed internal SDA functions are
included in the installation package of SAAR, so that end‐users do not need to install any additional programs or
libraries.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
724  |      KOO ET AL.

<a id="p004-b002"></a>

<!-- p004-b002 -->
FI G U RE 1 The basic architecture of SAAR

<a id="p004-b003"></a>

<!-- p004-b003 -->
The interoperation between the .NET Framework and R is developed with a relatively simple process through
R.NET (Figure 2). First, the instance of an R.NET object needs to be retrieved and initialized in order to use R in
the .NET Framework. An initialized R.NET object can create various types of bridge classes that can transfer input
and output between R and the .NET Framework. For example, a double array class in .NET is compatible with the
bridge class of a numeric vector in R.NET, and the numeric vector in R.NET interacts as a real vector in R using
the method SetSymbol of R.NET. After transferring an input from the .NET Framework to R, an R function can
be executed from the .NET Framework using the Evaluate method of R.NET. The outcome of the R function can
also be retrieved through a bridge class, or directly with a .NET class (i.e. arrays). Following these relatively simple
steps, this seamless interoperation between R and the .NET Framework is achieved in SAAR, and SDA functions
in R are fully integrated into a GIS environment without the need to develop programming code from scratch for
functions. Furthermore, advanced users should be able to easily customize and extend SAAR by bringing more
functionalities from R while having relatively little experience working with .NET programming.

<a id="p004-b004"></a>

<!-- p004-b004 -->
4 | FUNCTIONS IN SAAR

<a id="p004-b005"></a>

<!-- p004-b005 -->
This section describes a list of the currently implemented functions in SAAR, and their detailed specifications. Figure 3
presents functions available in SAAR, which are classified into the following three broad categories: basic GIS and geo-
visualization; ESDA; and confirmatory spatial data analysis (CSDA).

<a id="p004-b006"></a>

<!-- p004-b006 -->
First, SAAR provides basic GIS and geovisualization functions. Because SAAR is specialized for advanced SDA
techniques, it furnishes fundamental GIS functionalities for spatial data exploration and tabular manipulation. The fun-
damental functions for spatial data display and navigation are primarily accomplished using controls in ArcGIS Engine.
For tabular data manipulation, SAAR offers functions for adding and deleting fields, as well as a field calculator. In addi-
tion, SAAR supports various geovisualization functions, ranging from general thematic mapping techniques to advanced

<a id="p004-b007"></a>

<!-- p004-b007 -->
FI G URE 2 The integration process between R and the .NET Framework using R.NET

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
KOO ET AL.       |  725

<a id="p005-b002"></a>

<!-- p005-b002 -->
FI G URE 3 An overview of the existing SAAR functions

<a id="p005-b003"></a>

<!-- p005-b003 -->
bivariate mapping for uncertainty visualization. General thematic mapping techniques, which include choropleth and
proportional symbols, are implemented mainly with ArcObjects. They support an interactive GUI to provide a flexible
manipulation of maps for various color schemes and map classification methods. The available map classification meth-
ods include not only common map classification methods such as Jenks’s natural breaks (Jenks, 1977), quantiles, and
the equal interval method, but also recent map classification methods incorporating uncertainty information (Sun,
Wong, & Kronenfeld, 2014; Koo, Chun, & Griffith, 2017). In addition, SAAR furnishes uncertainty visualization tools as
both static and dynamic methods. Static methods including bivariate mapping techniques for uncertainty visualization
are implemented, which support a simultaneous display of attributes with their corresponding uncertainties (Koo,
Chun, & Griffith, 2018). Dynamic methods include the form of animation, in which a longer duration represents a
smaller uncertainty (e.g. Fisher, 1993) and interactive control, which changes the appearance of a thematic map based
on a level of uncertainty (e.g. Rheingans, 1992).

<a id="p005-b004"></a>

<!-- p005-b004 -->
Second, SAAR furnishes both exploratory data analysis (EDA) and ESDA tools. A number of general statistical
graphs (e.g. histogram and scatter plot) are supported, and dynamic linking and brushing, which are central techniques
in EDA and ESDA (Cleveland & McGill, 1988; Symanzik et al., 2000), are implemented. The usefulness of dynamic link-
ing and brushing in ESDA has been demonstrated within various ESDA applications (e.g. Brunsdon et al., 1998; Dykes,
1998; Haining et al., 1998). SAAR also supports advanced dynamic linking and brushing to explore associations for spa-
tial neighbors in various contexts, such as one point in a data space corresponding to pairwise locations (e.g. a vario-
gram-cloud), one location with its neighbors on a map (e.g. spatial correlogram), and a general one-to-one matching
between a location in a data space and a map. Technically, in SAAR, dynamic linking and brushing are achieved with
the unique identification numbers of both an input and outputs. Thus, one graphics window or a single layer in map
view serves as an input to define a subset of values or locations among observations, but the number of linked maps
and graphs (i.e. outputs) is unlimited. Also, different color symbols are used for an input (in cyan) and target sources (in
red), so that users can distinguish them easily from each other (see Figure 5 later).

<a id="p005-b005"></a>

<!-- p005-b005 -->
Third, various CSDA tools are implemented in SAAR. Specifically, SAAR mainly uses functions in the spdep
package (Bivand, 2002) to construct a spatial weights matrix, test for spatial autocorrelation, and estimate spatial
regression model parameters. SAAR supports construction of a spatial weights matrix based on polygon contigu‐
ities (i.e. rook and queen definitions), point pattern by distance (i.e. a fixed distance and k‐nearest neighbors), and
Delaunay triangulations. In addition, SAAR furnishes graphical tools to examine the spatial configuration affiliated
with a spatial weights matrix, including a connectivity histogram and a map with dynamic linking and brushing.
SAAR contains functions to measure spatial autocorrelation for both global contexts—Moran coefficient (MC) and
Geary ratio (GR)—and local contexts—MCi, and Gi* (Getis & Ord, 1992). The significance tests for these measures
can be conducted under normality and/or randomization assumptions, with a multiple‐testing adjustment option

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
726  |                                                                                          KOO ET AL.

<a id="p006-b002"></a>

<!-- p006-b002 -->
TABLE 1 Descriptive statistics of the selected variables for the 254 counties in Texas

<a id="p006-b003"></a>

<!-- p006-b003 -->
Variable            Min                          Max   Mean  STD                        Median  IQR
                                                                                        85,200  40,300
Median house value  31,500 286,400 94,342 37,872                                        1976    14
                                                                                        6.9     3.3
Median year in which a structure was built 1948  2000  1976  10.1

<a id="p006-b004"></a>

<!-- p006-b004 -->
Unemployment rate   0                            17.6  7.1   2.9

<a id="p006-b005"></a>

<!-- p006-b005 -->
(i.e. the Bonferroni correction) also being available. Furthermore, bivariate spatial autocorrelation measures for
both global and local tests are implemented, which simultaneously consider the correlation between two variables
as well as the spatial autocorrelation of these variables (Lee, 2001, 2004, 2009). SAAR supports various types of
spatial regression models, including the simultaneous autoregressive (SAR), conditional autoregressive (CAR), spa‐
tial moving average (SMA), and spatial Durbin specifications (Anselin, 1988). In addition, the various Jacobian com‐
putation methods in the spdep package (e.g. Cholesky, Chebyshev, and Monte Carlo approximate log‐determinant
methods as well as the exact eigenvalue approach) (Bivand, Hauke, & Kossowski, 2013a) are available for different
types of spatial weights matrices (i.e. sparse and dense), which makes the estimation of a spatial regression model
possible for large‐size datasets. Furthermore, SAAR furnishes Moran eigenvector spatial filtering (MESF) (Griffith,
2003) tools for both linear and generalized linear models (GLM) (e.g. Poisson and binomial). Briefly, MESF extracts
eigenvectors from a spatial weights matrix, and uses them as independent variables in a stepwise regression spec‐
ification (Griffith, 2003); more computationally efficient calculations for this technique are available (e.g. Chun,
Griffith, Lee, & Sinha, 2016), and are also implemented in SAAR.

<a id="p006-b006"></a>

<!-- p006-b006 -->
5 | AN APPLICATION

<a id="p006-b007"></a>

<!-- p006-b007 -->
This section demonstrates the functionalities of SAAR using an empirical dataset. It follows a general SDA process,
ranging from simple mapping, ESDA, and CSDA, to an uncertainty exploration in the analyses and data. The empirical
data are obtained from the 2010–2014 5-year American Community Survey (ACS) data for Texas counties. Specifically,
this section mainly presents an SDA using the estimates of median house value (hvalue) for the 254 counties in Texas.
Two additional variables, the unemployment rate (unemploy) and median year in which a structure was built (year), are
used as covariates in the context of regression. ACS reports margins of error (MOEs) with estimates. The MOEs are
used for uncertainty visualization and classification as a form of the coefficient of variation (CV) and/or standard error.
Table 1 summarizes descriptive statistics for these variables.

<a id="p006-b008"></a>

<!-- p006-b008 -->
5.1 | A simple mapping and geovisualization

<a id="p006-b009"></a>

<!-- p006-b009 -->
Figure 4 presents the simple choropleth map of hvalue in the main GUI of SAAR. The GUIs of SAAR are user-friendly
and compatible with those in the contemporary computing environment (Figure 4a). Basically, all functions are
arranged as menu items and toolbar buttons in the GUIs, and corresponding context menus are structured based on
user interaction. In Figure 4, the choropleth maps are prepared with different map classification methods and color
schemes. Specifically, the choropleth maps of hvalue and unemploy are constructed based on a quantile method to
properly reflect the correlation between two variables (Slocum, McMaster, Kessler, & Howard, 2009), and the map of
year is drawn with an equal interval method. With the three choropleth maps, positive correlation is visually observed
between hvalue and year, and negative correlation is observed between hvalue and unemploy, especially in the three
major Metropolitan Statistical Areas (MSAs): Dallas–Fort Worth–Arlington; Houston–The Woodlands–Sugar Land; and
San Antonio–New Braunfels. Furthermore, SAAR furnishes tools to construct a page layout for map printing, where
map elements (e.g. legend, north arrow, and scale bar) can be arranged. The map layout including map elements (i.e.
Figures 4b and c) can also be printed or exported as an image file employing several image file formats, including JPEG,
Tagged Image File Format (TIFF), and bitmap image (BMP).

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
KOO ET AL.       |  727

<a id="p007-b002"></a>

<!-- p007-b002 -->
5.2 | Exploratory data analysis

<a id="p007-b003"></a>

<!-- p007-b003 -->
SAAR contains EDA tools with the support of dynamic linking and brushing techniques among statistical graphs and a
layer map in a map view. EDA tools support not only generic graphics such as histogram, boxplot, and scatter plot, but
also violin (Hintze & Nelson, 1998) and quantile comparison plots. Figure 5 demonstrates these EDA functions in
SAAR, with the distribution of hvalue and a relationship between hvalue and the selected covariates: unemploy and
year. The histogram in Figure 5c shows the numerical distribution of hvalue, with some extremely high values high-
lighted. It indicates that the distribution of hvalue is positively skewed. This skewed distribution implies the need for an
appropriate data transformation to make the variable comply with the normality assumption of many statistical techni-
ques (e.g. linear regression). As observed by visual inspection of the choropleth maps in the previous section, the scat-
ter plot in Figure 5a depicts a positive relationship between hvalue and year, whereas the scatter plot in Figure 5b
portrays a negative relationship between hvalue and unemploy.

<a id="p007-b004"></a>

<!-- p007-b004 -->
The relationships among the three variables can be explored further with dynamic linking and brushing. In Figure
5a, the observations with 1995 or later for year are selected and brushed as an input (highlighted in cyan). Dynamic
linking and brushing highlight the same counties in the histogram with the cross-hatched red symbol (Figure 5c), in the
scatter plot in red (Figure 5b), and in the map in cyan (Figure 5d). Specifically, the histogram in Figure 5c shows that
the selected counties with 1995 or later for year comprise a large proportion of counties with high median house

<a id="p007-b005"></a>

<!-- p007-b005 -->
FI G URE 4 The GUI of SAAR and choropleth maps of selected variables: (a) median house values; (b) unemployment
rates; and (c) median years in which a structure was built

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
728  |      KOO ET AL.

<a id="p008-b002"></a>

<!-- p008-b002 -->
FI G URE 5 Exploratory data tools with dynamic brushing and linking: (a) the scatter plot for median house value and
median year in which a structure was built; (b) the scatter plot for median house value and unemployment rate; (c) the
histogram of median house value; and (d) the choropleth map of median house value

<a id="p008-b003"></a>

<!-- p008-b003 -->
values. In addition, the highlighted observations in the scatter plot (Figure 5b) show roughly that there is no significant
correlation between year and unemploy, which presumes that inclusion of both variables as covariates in a regression
model may not create a multicollinearity problem. Finally, the map shows that the newly built houses are mainly
located in suburban areas of the three major MSAs in Texas.

<a id="p008-b004"></a>

<!-- p008-b004 -->
5.3 | Exploratory spatial data analysis and spatial autocorrelation

<a id="p008-b005"></a>

<!-- p008-b005 -->
SAAR provides a set of global and local spatial autocorrelation measures. Figure 6 illustrates the test results for both
global and local spatial autocorrelation for hvalue. Figure 6a shows the global MC result, which indicates significantly
strong and positive spatial autocorrelation (MC 5 0.502 and p value < 0.001 under a normality assumption). Figure 6c
portrays a local MC map that exhibits the counties with significant local MC values (p value < 0.05). These counties are
differentially symbolized based on the different types of local spatial associations (i.e. high–high, high–low, low–high,
and low–low). In the local MC map, the significant high–high clusters, which mean a high value is surrounded by neigh-
boring high values, are found in the four major MSAs in Texas, whereas the significant low–low clusters are displayed
in north-central Texas. In addition, Kenedy County in southern Texas is the significant high–low spatial outlier, which
means a high value is surrounded by low neighboring values. This outlier might occur due to relatively higher median
house values in Padre Island compared with its surrounding regions.

<a id="p008-b006"></a>

<!-- p008-b006 -->
SAAR also supports ESDA tools, including conditioned choropleth maps (Carr, Wallin, & Carr, 2000) and a
connectivity histogram and map (Anselin et al., 2006) for exploring spatial weights. In addition, a Moran scatter
plot is implemented as a visual tool to explore the global MC (Anselin, 1996) (Figure 6b), where the slope of a re‐
gression line represents a global MC value when using standardized variables (here, slope = 0.502 and MC = 0.502
for hvalue). Also, SAAR furnishes a spatial correlogram tool to explore spatial autocorrelation at a particular spatial

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
KOO ET AL.       |  729

<a id="p009-b002"></a>

<!-- p009-b002 -->
FI G URE 6 Spatial autocorrelation in median house values: (a) global Moran coefficient; (b) Moran scatter plot; and (c)
the cluster map of local Moran coefficients (p value < 0.05)
lag and its trend across spatial lags (Bailey & Gatrell, 1995). Figure 7a shows a spatial correlogram based on MC
for hvalue, where blue dots display local MC values at corresponding spatial lags. Bold lines at the center of box
plots represent the averages of local MC values at each spatial lag, which corresponds to the global MC values
(Anselin, 1995), and a red horizontal dotted line shows the expected value of MC at corresponding spatial lags.
In Figure 7a, the spatial correlogram illustrates positive spatial autocorrelation at the first‐order spatial lag, with
spatial autocorrelation decreasing as the order of spatial lags increases.

<a id="p009-b003"></a>

<!-- p009-b003 -->
SAAR provides advanced dynamic linking and brushing, and a Moran scatter plot and a spatial correlogram can be
used to illustrate this technique. That is, one point in both graphs is brushed on a map with not only a corresponding
location, but also its neighbors. The advanced dynamic linking and brushing help to explore a spatial configuration,
especially at higher-order spatial lags and for distance-based spatial weights (e.g. k-nearest neighbors and Delaunay tri-
angulations). For example, Figures 6c and 7b clearly show the selected counties and their first-order and fourth-order
queen’s case neighbors, respectively. Furthermore, in a spatial correlogram (e.g. Figure 7a), the selected observations at
a particular spatial lag are also connected through lines to the same observations at other spatial lags, visually highlight-
ing spatial autocorrelation trends for the observations.

<a id="p009-b004"></a>

<!-- p009-b004 -->
FI G URE 7 A spatial correlogram with advanced dynamic linking and brushing for median house value: (a) spatial
correlogram; and (b) brushing on the linked map

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
730  |      KOO ET AL.

<a id="p010-b002"></a>

<!-- p010-b002 -->
FI G URE 8 Box–Cox transformed median house values

<a id="p010-b003"></a>

<!-- p010-b003 -->
5.4 | Data transformations and regression analysis

<a id="p010-b004"></a>

<!-- p010-b004 -->
SAAR supports various regression analysis tools, including simple linear regression, GLM, various spatial regressions,
and MESF for linear and GLM specifications. In addition, SAAR supports a Box–Cox transformation tool to convert an
input variable to one that better mimics a normal distribution (i.e. bell-shaped curve). Figure 8 demonstrates the Box–
Cox transformation tool and its result for hvalue. The maximum likelihood estimate of the exponent parameter for this
Box–Cox transformation is 20.24. The transformed variable conforms reasonably well to a normal distribution based
on the normal quantile–quantile (QQ) plot, histogram, and Shapiro–Wilk test (0.992) compared with the positively
skewed distribution of the variable before being subjected to this transformation (see Figure 5c).

<a id="p010-b005"></a>

<!-- p010-b005 -->
Figure 9a reports the result of linear regression with the Box–Cox transformed hvalue as the dependent variable,
and year and unemploy as independent variables. Results of the linear regression analysis reveal a positive relationship
between hvalue and year, and a negative relationship between hvalue and unemploy. That is, the coefficient estimates
of year and unemploy are 0.002 and 20.003, respectively. Also, these two covariates explain a sizeable proportion of
the variance in the dependent variable, with an adjusted-R2 of 0.576. However, the linear regression residuals have sig-
nificant positive spatial autocorrelation (MC 5 0.261, p value < 0.001) (Figure 9a), which indicates that the linear
regression specification should be replaced with a spatial regression specification. The map of the linear regression

<a id="p010-b006"></a>

<!-- p010-b006 -->
FI G URE 9 A linear regression analysis result: (a) a summary of the linear regression results; and (b) a map of the linear
regression residuals

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
KOO ET AL.       |  731

<a id="p011-b002"></a>

<!-- p011-b002 -->
FI G URE 10 A SAR analysis result: (a) a summary of the SAR results; and (b) a map of the SAR residuals
residuals (Figure 9b) also clearly displays spatial structure in the regression residuals. This result implies that a spatial
regression model is necessary to properly account for unexplained spatial autocorrelation in the residuals of the linear
regression.

<a id="p011-b003"></a>

<!-- p011-b003 -->
Figure 10 illustrates spatial regression results for a SAR model (i.e. spatial error model), with the same variables.
The linear and SAR specifications yield similar estimated coefficient magnitudes with the same signs. However, the
SAR (Figure 10a) clearly shows an improvement compared to the linear regression (Figure 9a). The estimated spatial
autocorrelation parameter of the SAR specification is significant (k 5 0.471, p value < 0.001), which coincides with the
positive spatial autocorrelation in the linear regression residuals. The SAR specification properly accounts for spatial
autocorrelation, and spatial structure is not observed in the SAR residual map (Figure 10b).

<a id="p011-b004"></a>

<!-- p011-b004 -->
SAAR also furnishes an MESF tool for linear and GLM models. Figure 11 presents the results of MESF for linear
regression with the same variables. In Figure 11a, the MESF selects 27 of 59 candidate eigenvectors1,2 and, with the
selected eigenvectors, shows a considerable improvement compared with the conventional linear regression results
(see Figure 9a). Specifically, spatial autocorrelation in the linear regression residuals is successfully accounted for by
the MESF model (MC 5 20.133, p value 5 0.892), which is also suggested by no prominent spatial structure in the
residuals map from the MESF analysis (Figure 11b). In addition, the MESF model has a better fit than the linear regres-
sion model; the MESF model has a much higher adjusted-R2 value (0.762 > 0.579).

<a id="p011-b005"></a>

<!-- p011-b005 -->
5.5 | Geovisualization and map classification incorporating uncertainty information

<a id="p011-b006"></a>

<!-- p011-b006 -->
SAAR provides toolsets to explore uncertainty in spatial data and SDA output in two different contexts: geovisualiza-
tion and map classification. Extending bivariate mapping techniques, geovisualization tools in SAAR are implemented in

<a id="p011-b007"></a>

<!-- p011-b007 -->
FI G URE 11 An MESF analysis result: (a) a summary of the MESF results; and (b) a map of the MESF residuals

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
732  |      KOO ET AL.

<a id="p012-b002"></a>

<!-- p012-b002 -->
FI G URE 12 Geovisualization methods for uncertainty exploration: (a) overlaid symbols on a choropleth map; and (b) color-
ing properties combined with proportional symbols

<a id="p012-b003"></a>

<!-- p012-b003 -->
three different ways: the coloring properties to proportional symbols (CPPS), overlaid symbols on a choropleth map
(OSCM), and composite symbol (CS) methods (Koo et al., 2018). Figures 12a and b visualize the estimates of hvalue
and their corresponding uncertainty levels (i.e. CV) using OSCM and CPPS, respectively. In Figure 12a, a choropleth
map represents the estimates in color, and the overlaying textures portray their uncertainty levels: a smaller spacing
(more dense symbols) denotes a higher level of uncertainty. In Figure 12b, the symbol sizes of the circles represent the
estimates, and lightness denotes their uncertainties: a lighter color represents a higher uncertainty.

<a id="p012-b004"></a>

<!-- p012-b004 -->
Although uncertainty visualization methods offer map users reliability information about estimates and their spatial
pattern in a choropleth map (see Figures 12a and b), this spatial pattern still might be unreliable because the map classi-
fication is constructed in the presence of sampling error (Sun, Wong, & Kronenfeld, 2017). Hence, SAAR furnishes map
classification methods incorporating uncertainty information based on the separability criterion devised by Sun et al.
(2014), and also on optimal classification methods (Koo et al., 2017). Figure 13 exhibits results of the two map classifi-
cation methods for the estimates of hvalue, with their uncertainty information. Figure 13a shows the result of the sepa-
rability method. This map classification method is useful for highlighting statistical outliers incorporating uncertainty
information because it heuristically maximizes the statistical difference between classes (Sun et al., 2014). Meanwhile,
Figure 13b, the outcome of an optimal classification method, is based on minimizing a total sum of pairwise Bhatta-
charyya distances in a class, and hence achieves homogeneity among the classes, simultaneously accounting for esti-
mates and uncertainty information. It also has a more balanced number of observations (i.e. counties) for each class
compared with its separability-based counterpart. Detailed discussions of these methods can be found in Sun et al.
(2014) and Koo et al. (2017).

<a id="p012-b005"></a>

<!-- p012-b005 -->
FI G URE 13 Map classification methods incorporating uncertainty information: (a) the separability method (Sun et al.,
2014); and (b) the optimal classification method with Bhattacharyya distance (Koo et al., 2017)

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
KOO ET AL.                    |  733

<a id="p013-b002"></a>

<!-- p013-b002 -->
6 | SOFTWARE EVALUATION

<a id="p013-b003"></a>

<!-- p013-b003 -->
A focus group was convened to evaluate the usefulness and requirements of SAAR. The group consisted of 13 gradu-
ate students, enrolled in both Master’s and Ph.D. programs of study, with different backgrounds and experiences work-
ing with spatial data. Prior to the survey, the functionalities of SAAR were introduced, and the participants replicated
the SDA described in the previous application section with the same empirical dataset: the three variables of hvalue,
unemploy, and year for the 254 counties in Texas. The participants explored SAAR further, conducting an SDA with
their own datasets, and then each completed an evaluation questionnaire. Specifically, this questionnaire consists of
six open questions. The first three questions ask for background information about the participants: their majors, edu-
cational backgrounds, and SDA and GIS usage experiences. The fourth question asks about the usefulness of SAAR for
their research. The fifth and sixth questions seek user input pertaining to additional functionality and the fulfillment of
design goals, respectively.

<a id="p013-b004"></a>

<!-- p013-b004 -->
The participants have various disciplinary backgrounds: economics, public policy, statistics, and marketing, as well
as GIS. Nine participants were Ph.D. students, and the remaining four were Master’s students. Six participants, the
non-GIS students, had less than a year of working experience with spatial data. With regard to the usefulness of SAAR
in their fields of study, overall the participants indicate that they found SAAR to be useful and easy-to-use for SDA.
Specifically, the practical usefulness generally was discussed in terms of two aspects. First, the participants from eco-
nomics and statistics pointed out the usefulness of SAAR because of its easier-to-use toolset for spatial statistical anal-
yses, especially spatial regression models and MESF, vis-a-vis R. Second, the GIS participants placed more emphasis on
the effective data visualization tools in SAAR (e.g. dynamic linking and brushing), supporting examinations of spatial
relationships in data. Also, they mentioned that R and other statistics software require considerable effort to investi-
gate such relationships.

<a id="p013-b005"></a>

<!-- p013-b005 -->
The participants’ responses for additional desirable functionality in SAAR suggest three broad themes: an
extension of existing functions, the inclusion of additional functions, and the supporting of various data types.
First, the participants suggest extending the functionalities of existing tools. For example, they stressed that
distance‐based spatial weights (e.g. Euclidean, inverse, and great circle distances) can be useful to explore spatial
associations at a given spatial scale. In addition, they recommended an easy user interface to generate an eigen‐
vector map, which can be a useful tool for MESF, because it can represent a wide spectrum of spatial autocorrela‐
tion scenarios (e.g. Griffith, 2003). Also, the limited mapping functions, which support a fixed style of each map
component (e.g. scale bar, north arrow, and legend), were singled out for improvement so that users can prepare
a high‐quality map with more styles and options. Second, additional functions for SAAR that are particularly
relevant to the participants’ disciplines were suggested. Specifically, the GIS participants suggested supporting
interpolation methods (e.g. kriging and semi‐variogram construction) to further explore the degree of spatial auto‐
correlation, along with distances between spatial units. The participants from marketing recommended inclusion
of spatial analysis tools for point data, with specific mention of cluster detection methods. The participants from
statistics underlined the importance of spatial panel analysis tools (e.g. Elhorst, 2010). Finally, SAAR currently sup‐
ports the shapefile format for SDA input, which should be augmented by support for more GIS data formats. With
regard to the question about the fulfillment of GUI design goals, there is a clear consensus among the participants
that the simplicity of SAAR's GUI helped them to find appropriate tools easily, and, furthermore, they suggested
preserving this GUI simplicity as much as possible in future extensions of SAAR.

<a id="p013-b006"></a>

<!-- p013-b006 -->
7 | CONCLUDING REMARKS

<a id="p013-b007"></a>

<!-- p013-b007 -->
This article presents SAAR, which provides an integrated environment for GIS and SDA. SAAR can benefit both general
and advanced GIS users. For the former, SAAR provides powerful ESDA and CSDA techniques, as well as fundamental
GIS functions and geovisualization methods in a popular GIS environment with a user-friendly GUI. For the latter,
SAAR can provide a flexible framework to help users customize and extend SDA functions in a popular GIS environ-
ment with relatively little development effort. This possibility is fundamentally enabled by the framework of SAAR, the

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
734  |                                                      KOO ET AL.

<a id="p014-b002"></a>

<!-- p014-b002 -->
integration of the high extensibility of R (Bivand et al., 2013b), and a simple integration process between R and .NET.
Furthermore, because of its open source environment, SAAR can function as a platform with which an advanced GIS
user can easily add more SDA tools of his/her own choosing (https://github.com/hyeongmokoo/SAAR).

<a id="p014-b003"></a>

<!-- p014-b003 -->
SAAR is still under active development and will be extended further in the future. First, making the source code of
SAAR available as cross-platform software will be a definitive way to increase accessibility to this application for end-
users. Currently, the visualization and analytic engines for GIS functionalities in SAAR are developed using proprietary
libraries in Esri’s ArcGIS Engine, which is available only on the MS Windows platform. This change to a cross-platform
format requires considerable effort to modify the GUIs and internal functions for visualization and GIS functions. Sec-
ond, like ArcGIS for Desktop, ArcGIS Engine is a native 32-bit application, which makes SAAR run as a 32-bit applica-
tion even on 64-bit MS Windows. Thus, SAAR is limited in handling large datasets because of the accompanying
computer memory size limitation of the 32-bit Windows systems. Third, the SDA functionalities need to be extended
further. Specifically, implementing nonlinear regression (e.g. negative binomial) together with its MESF specification
would allow the modeling of various types of variables. In addition, an extension of the Jacobian approximation meth-
ods (e.g. Griffith & Sone, 1995) would bolster the spatial regression tool’s capabilities with large datasets. Fourth, more
SDA functionalities for spatio-temporal data analysis are desirable, ones similar to STARS (Rey & Janikas, 2006) and
SpaceStat (Jacquez et al., 2014). Because of the high extensibility of the analytic engine in SAAR, implementation of
spatio-temporal analysis functions can be achieved relatively easily. However, due to a limited capability to handle tem-
poral data in GIS, an additional visualization engine is necessary to efficiently display spatial–temporal data (e.g. a
three-dimensional display), although SAAR already supports interactivity of the various charts and a map view to exam-
ine data across various dimensions. Finally, the integration based on R.NET may have a potential issue arising from the
support of R.NET in the future. However, the R.NET source code is available, which allows researchers to address
potential issues such as supporting a newer version of the software. Furthermore, this limitation merits further future
investigation with regard to other interoperability bridge programs (e.g. statconn.NET; http://www.autstat.com).

<a id="p014-b004"></a>

<!-- p014-b004 -->
NOTES
1 GIS software developed with ArcGIS Engine is allowed to be legally distributed.
2 The candidate eigenvector set in this application was determined by the equation proposed in Chun et al. (2016).

<a id="p014-b005"></a>

<!-- p014-b005 -->
ACKNOWLEDGMENTS
This research was supported by the National Institutes of Health, grant 1R01HD076020‐01A1; any opinions,
findings, and conclusions or recommendations expressed in this material are those of the authors, and do not
necessarily reflect the views of the National Institutes of Health.

<a id="p014-b006"></a>

<!-- p014-b006 -->
ORCID               http://orcid.org/0000‐0002‐5446‐1668
Hyeongmo Koo        http://orcid.org/0000‐0002‐4957‐1379
Yongwan Chun
Daniel A. Griffith    http://orcid.org/0000‐0001‐5125‐6450

<a id="p014-b007"></a>

<!-- p014-b007 -->
REFERENCES

<a id="p014-b008"></a>

<!-- p014-b008 -->
Andrienko, G., Andrienko, N., & Voss, H. (2003). GIS for everyone: The CommonGIS project and beyond. In M. P. Peterson
     (Ed.), Maps and the internet (pp. 131–146). Amsterdam, The Netherlands: Elsevier Science.

<a id="p014-b009"></a>

<!-- p014-b009 -->
Andrienko, N., Andrienko, G., Voss, H., Bernardo, F., Hipolito, J., & Kretchmer, U. (2002). Testing the usability of interac‐
     tive maps in CommonGIS. Cartography & Geographic Information Science, 29, 325–342.

<a id="p014-b010"></a>

<!-- p014-b010 -->
Anselin, L. (1988). Spatial econometrics: Methods and models. Boston, MA: Kluwer.
Anselin, L. (1995). Local indicators of spatial association – LISA. Geographical Analysis, 27, 93–115.
Anselin, L. (1996). The Moran scatterplot as an ESDA tool to assess local instability in spatial association. In M. Fischer,

<a id="p014-b011"></a>

<!-- p014-b011 -->
H. Scholten, & D. Unwin (Eds.), Spatial analytical perspectives on GIS in environmental and socio‐economic sciences (pp.
     111–125). London, UK: Taylor & Francis.
Anselin, L., & McCann, M. (2009). OpenGeoDa: Open source software for the exploration and visualization of geospa‐
     tial data. In Proceedings of the 17th ACM SIGSPATIAL International Conference on Advances in Geographic Information
     Systems (pp. 550–551). Seattle, WA: ACM.

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
KOO ET AL.       |  735

<a id="p015-b002"></a>

<!-- p015-b002 -->
Anselin, L., Syabri, I., & Kho, Y. (2006). GeoDa: An introduction to spatial data analysis. Geographical Analysis, 38, 5–22.
Bailey, T. C., & Gatrell, A. C. (1995). Interactive spatial data analysis. Essex, UK: Longman Scientific & Technical.
Bivand, R. S. (2000). Using the R statistical data analysis language on GRASS 5.0 GIS database files. Computers &

<a id="p015-b003"></a>

<!-- p015-b003 -->
Geosciences, 26, 1043–1052.
Bivand, R. S. (2002). Spatial econometrics functions in R: Classes and methods. Journal of Geographical System, 4, 405–421.
Bivand, R., & Gebhardt, A. (2000). Implementing functions for spatial statistical analysis using the R language. Journal of

<a id="p015-b004"></a>

<!-- p015-b004 -->
Geographical Systems, 2, 307–317.
Bivand, R., Hauke, J., & Kossowski, T. (2013a). Computing the Jacobian in Gaussian spatial autoregressive models: An

<a id="p015-b005"></a>

<!-- p015-b005 -->
illustrated comparison of available methods. Geographical Analysis, 45, 150–179.
Bivand, R. S., Pebesma, E. J., & Gómez‐Rubio, V. (2013b). Applied spatial data analysis with R. New York, NY: Springer.
Brunsdon, C., Fotheringham, A. S., & Charlton, M. (1998). Geographically weighted regression: Modelling spatial non‐sta‐

<a id="p015-b006"></a>

<!-- p015-b006 -->
tionarity. The Statistician, 47, 431–443.
Carr, D. B., Wallin, J. F., & Carr, D. A. (2000). Two new templates for epidemiology applications: linked micromap plots and

<a id="p015-b007"></a>

<!-- p015-b007 -->
conditioned choropleth maps. Statistics in Medicine, 19, 2521–2538.
Chun, Y., Griffith, D. A., Lee, M., & Sinha, P. (2016). Eigenvector selection with stepwise regression techniques to con‐

<a id="p015-b008"></a>

<!-- p015-b008 -->
struct eigenvector spatial filters. Journal of Geographical Systems, 18, 67–85.
Cleveland, W. C., & McGill, M. E. (1988). Dynamic graphics for statistics. Belmont, CA: Wadsworth & Brooks/Cole.
Delmelle, E., Delmelle, E. C., Casas, I., & Barto, T. (2011). H.E.L.P: A GIS‐based Health Exploratory anaLysis tool for

<a id="p015-b009"></a>

<!-- p015-b009 -->
Practitioners. Applied Spatial Analysis & Policy, 4, 113–137.
Dykes, J. (1998). Cartographic visualization: Exploratory spatial data analysis with local indicators of spatial association

<a id="p015-b010"></a>

<!-- p015-b010 -->
using Tcl/Tk and cdv. The Statistician, 47, 485–497.
Elhorst, J. P. (2010). Spatial panel data models. In M. M. Fischer & A. Getis (Eds.), Handbook of applied spatial analysis (pp.

<a id="p015-b011"></a>

<!-- p015-b011 -->
377–407). Berlin, Germany: Springer.
Esri. (2016). ArcGIS Desktop: Release 10.5. Redlands, CA: Esri.
Fisher, P. (1993). Visualizing uncertainty in soil maps by animation. Cartographica, 30, 20–27.
Getis, A., & Ord, J. K. (1992). The analysis of spatial association by use of distance statistics. Geographical Analysis, 24,

<a id="p015-b012"></a>

<!-- p015-b012 -->
189–206.
Goodchild, M., Haining, R., & Wise, S. (1992). Integrating GIS and spatial data analysis: Problems and possibilities.

<a id="p015-b013"></a>

<!-- p015-b013 -->
International Journal of Geographical Information Systems, 6, 407–423.
Griffith, D. A. (2003). Spatial autocorrelation and spatial filtering: Gaining understanding through theory and scientific visual‐

<a id="p015-b014"></a>

<!-- p015-b014 -->
ization. Berlin, Germany: Springer.
Griffith, D. A., & Sone, A. (1995). Trade‐offs associated with normalizing constant computational simplifications for esti‐

<a id="p015-b015"></a>

<!-- p015-b015 -->
mating spatial statistical models. Journal of Statistical Computation & Simulation, 51, 165–183.
Haining, R., Wise, S., & Ma, J. (1998). Exploratory spatial data analysis in a geographic information system environment.

<a id="p015-b016"></a>

<!-- p015-b016 -->
The Statistician, 47, 457–469.
Hintze, J. L., & Nelson, R. D. (1998). Violin plots: A box plot–density trace synergism. American Statistician, 52, 181–184.
Jacquez, G. M., Goovaerts, P., Kaufmann, A., & Rommel, R. (2014). SpaceStat 4.0 user manual: Software for the space‐time

<a id="p015-b017"></a>

<!-- p015-b017 -->
analysis of dynamic complex systems. Ann Arbor, MI: Biomedware.
Jenks, G. F. (1977). Optimal data classification for choropleth maps. Lawrence, KS: Department of Geography, University of

<a id="p015-b018"></a>

<!-- p015-b018 -->
Kansas. Occasional Paper No. 2.
Koo, H., Chun, Y., & Griffith, D. A. (2017). Optimal map classification incorporating uncertainty information. Annals of the

<a id="p015-b019"></a>

<!-- p015-b019 -->
American Association of Geographers, 107, 575–590.
Koo, H., Chun, Y., & Griffith, D. A. (2018). Geovisualizing attribute uncertainty of interval and ratio variables: A framework

<a id="p015-b020"></a>

<!-- p015-b020 -->
and an implementation for vector data. Journal of Visual Languages & Computing, 44, 89–96.
Lee, S. Il. (2001). Developing a bivariate spatial association measure: An integration of Pearson's r and Moran's I. Journal

<a id="p015-b021"></a>

<!-- p015-b021 -->
of Geographical Systems, 3, 369–385.
Lee, S. Il. (2004). A generalized significance testing method for global measures of spatial association: An extension of the

<a id="p015-b022"></a>

<!-- p015-b022 -->
Mantel test. Environment & Planning A, 36, 1687–1703.
Lee, S. Il. (2009). A generalized randomization approach to local measures of spatial association. Geographical Analysis,

<a id="p015-b023"></a>

<!-- p015-b023 -->
41, 221–248.
LeSage, J. P. (1999). Applied econometrics using MATLAB. Toronto, ON, Canada: University of Toronto.
Levine, N. (2010). CrimeStat: A spatial statistics program for the analysis of crime incident locations (v. 3.3). Houston, TX: Ned

<a id="p015-b024"></a>

<!-- p015-b024 -->
Levine & Associates and Washington, D.C.: National Institute of Justice.
R.NET. (2015). R.NET for users 1.6. Retrieved from http://jmp75.github.io/rdotnet/
Rey, S. J., & Janikas, M. V. (2006). STARS: Space‐Time Analysis of Regional Systems. Geographical Analysis, 38, 67–86.
Rheingans, P. (1992). Color, change, and control of quantitative data display. In Proceedings of the IEEE Conference on

<a id="p015-b025"></a>

<!-- p015-b025 -->
Visualization (pp. 252–259). Boston, MA: IEEE.
Rura, M. J., & Griffith, D. A. (2010). Spatial statistics in SAS. In A. Getis & M. M. Fischer (Eds.), Handbook of applied spatial

<a id="p015-b026"></a>

<!-- p015-b026 -->
analysis (pp. 43–52). Berlin, Germany: Springer.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
736  |      KOO ET AL.

<a id="p016-b002"></a>

<!-- p016-b002 -->
Slocum, T. A., McMaster, R. B., Kessler, F. C., & Howard, H. H. (2009). Thematic cartography and geovisualization. Upper
     Saddle River, NJ: Prentice Hall.

<a id="p016-b003"></a>

<!-- p016-b003 -->
Sun, M., Wong, D. W., & Kronenfeld, B. (2014). A classification method for choropleth maps incorporating data reliability
     information. Professional Geographer, 67, 72–83.

<a id="p016-b004"></a>

<!-- p016-b004 -->
Sun, M., Wong, D. W., & Kronenfeld, B. (2017). A heuristic multi‐criteria classification approach incorporating data quality
     information for choropleth mapping. Cartography & Geographic Information Science, 44, 246–258.

<a id="p016-b005"></a>

<!-- p016-b005 -->
Symanzik, J., Cook, D., Lewin‐Koh, N., Majure, J. J., & Megretskaia, I. (2000). Linking ArcView and XGobi: Insight behind
     the front end. Journal of Computational & Graphical Statistics, 9, 470–490.

<a id="p016-b006"></a>

<!-- p016-b006 -->
Unwin, A., & Hofmann, H. (1997). New interactive graphics tools for exploratory analysis of spatial data. In S. Carver (Ed.),
     Innovations in GIS (pp. 46–55). London, UK: Taylor & Francis.

<a id="p016-b007"></a>

<!-- p016-b007 -->
Vandergast, A. G., Perry, W. M., Lugo, R. V., & Hathaway, S. A. (2011). Genetic landscapes GIS toolbox: Tools to map
     patterns of genetic divergence and diversity. Molecular Ecology Resources, 11, 158–161.

<a id="p016-b008"></a>

<!-- p016-b008 -->
Yamada, I., Rogerson, P. A., & Lee, G. (2009). GeoSurveillance: A GIS‐based system for the detection and monitoring of
     spatial clusters. Journal of Geographical Systems, 11, 155–173.

<a id="p016-b009"></a>

<!-- p016-b009 -->
How to cite this article: Koo H, Chun Y, Griffith DA. Integrating spatial data analysis functionalities in a
GIS environment: Spatial Analysis using ArcGIS Engine and R (SAAR). Transactions in GIS. 2018;22:721–736.
https://doi.org/10.1111/tgis.12452
