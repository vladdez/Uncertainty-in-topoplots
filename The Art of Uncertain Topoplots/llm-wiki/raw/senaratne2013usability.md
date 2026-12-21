---
id: "senaratne2013usability"
title: "senaratne2013usability"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/senaratne2013usability.pdf"
source_sha256: "ca2477af7b0b688d8149e9cbc7fed468b5e8b2649ba1051351dc5d0f2933883b"
extraction_format: 1
---

# senaratne2013usability — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Usability of Uncertainty Visualisation Methods: A
   Comparison between Different User Groups

<a id="p001-b002"></a>

<!-- p001-b002 -->
Hansi Senaratne, Dominik Reusser, Tobias Schreck

<a id="p001-b003"></a>

<!-- p001-b003 -->
Abstract: This paper presents the results of a web based survey assessing the usability of main uncertainty visualisation
methods for users belonging to different key domains such as GIS and Climate change research. We assess the usability of
the visualisation methods based on the user's performance in selected learnability tasks, in addition to assessing user
preferences. A correspondence analysis between these two results was further carried out to find the association between the
user's performance and preference. The key outcome of our study is the ranking of uncertainty visualisation methods
according to their suitability for different user domains, as tested for within our study. The gained results are a valuable basis
for tools, such as our Uncertainty Visualisation Selector (described later) which can recommend the most appropriate
uncertainty visualisation methods according to user defined requirements.

<a id="p001-b004"></a>

<!-- p001-b004 -->
1. Introduction                                                 2. The Usability Study

<a id="p001-b005"></a>

<!-- p001-b005 -->
Uncertainty visualisation presents quantified uncertainties of  In our web-based usability study, 48 participants took part.
data in a visual context. This is important for thorough data   They categorised themselves in to one or more of the eight
analysis, information derivation and decision making. Van de    user domains. Three data sets were used to produce the five
Kassteele & Velders [6] showcase this necessity in a setting    visualisations; (i) PM10 concentration data for Contouring,
for air quality analysis. Advances in cartography have led to   Adjacent maps and Statistical dimensions in a GIS (ii)
the development of a wealth of spatio-temporal uncertainty      simulated ground level Ozone concentration data for Error
visualisation methods in fields such as climate change or       bars & Intervals, (iii) land use data for Asia with Symbols
decision support to visualise positional, thematic and          method. Aside from the three static methods (Contouring,
temporal uncertainties. Pang [4] has presented various          Adjacent maps, Symbols), the two interactive tools to depict
uncertainty visualisation methods matching one or more of       the Error bars and Intervals, and SDGIS, were presented to
the visual variables to uncertainty quality measure.            the users in the form of a video which showed the basic
MacEachren [2] further described the basic coincident and       functionality of the tools. Following a three step approach,
adjacent representation methods to visualise spatio-temporal    first the users acquainted themselves with the visualisations,
uncertainties. With the evolvement of different uncertainty     at the second stage the users had to assume the role of
visualisation methods, their complexity in terms of usage       decision makers to answer questions, where their
increases as well. I.e., to understand the impact of            performance was assessed. Thirdly, the users had to pick their
visualisation methods they need to be assessed on their         preferences unbiased of the data's nature. The visualisations
usability [1]. Usability is the extent to which a user can      and the datasets were selected based on the requirements of
understand and utilise the functionality of a system [3]. This  the UncertWeb project1. Figure 1 gives an overview of the
understanding comes from the experience and the                 utilised visualisations.
background of the user. Further research on usability of
different visualisation methods show that the various           Figure 1. (Left to right) Contouring, Adjacent maps, Symbols,
visualisation methods differ upon their usability among users   Statistical dimension in a GIS, Error bars.
of different domains [5]. Senaratne et al. [5] evaluated in a
previous study the following visualisation methods:             2.1 Evaluation - Performance
Contouring, Adjacent maps, Symbols, Error bars & Intervals
as well as Statistical dimensions in a GIS (SDGIS). The         For each visualisation method we assessed the user's
scope of this usability study was to derive suitable            performance and preference through which learnability and
uncertainty visualisation methods for users coming from         likability components of usability were assessed.
different user domains: GIS, map visualisation, urban           Performance was taken as the proportion of correct answers
planning, decision support, and statistics. By building up on
this previous study, we here extend it and include three        1 www.uncertweb.org
additional user domains: climate change research, climate
change administration, development practitioners. Further we
provide an empirical comparison between those eight user
domains on the learnability and likability components of
usability [3]. The ultimate goal of this study is to derive a
ranking of methods as per suitability for each user domain,
through exploring the association between the user's
performance (learnability) and preference (likability) within
each uncertainty visualisation method.

<a id="p001-b006"></a>

<!-- p001-b006 -->
 Hansi Senaratne and Tobias Schreck are with the Visual
             Analytics group, University of Konstanz, E-mail:
             {Hansi.Senaratne, Tobias.Schreck}@uni-konstanz.de

<a id="p001-b007"></a>

<!-- p001-b007 -->
 Dominik Reusser is with the Potsdam Institute for
             Climatology, E-mail: reusser@pik-potsdam.de

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
to each visualisation method. As also evident from [5] the      Figure 2. Example CA factor map: Correspondence analysis
majority of users from all domains performed well in            between performance and preference for Statistics user domain.
Adjacent maps, Symbols and Contouring. The two interactive
tools proved to be the most difficult to answer. Some users     We have integrated those results into the Uncertainty
suggested that these two tools would be most suitable to be     Visualisation Selector2 tool, which recommends suitable
used by expert users in the field of geo-spatial uncertainty    uncertainty visualisation methods to the user based on the
analysis, due to their complexity.                              user domain as well as various data requirements such as the
                                                                measurement scale of the data, the data type, and uncertainty
                                                                type of the dataset.

<a id="p002-b002"></a>

<!-- p002-b002 -->
2.2 Evaluation - Preference                                     3. Conclusions

<a id="p002-b003"></a>

<!-- p002-b003 -->
As for user's preference, which was based on the visual         Extending the setup from [5], we conducted a usability study
appeal and comprehensibility of the visualisation methods,      on selected uncertainty visualisation methods with different
the results differed from [5]. As the users were given the      user domains. Specifically, we included the climate change
options of choosing more than one visualisation method, a       research/administration and development practitioner user
majority of the users from urban planning, decision support,    domains in addition to map visualisation, urban planning,
and GIS chose Symbols as their preferred method with            decision support, statistics and GIS domains. This allowed us
Adjacent maps and SDGIS as their secondary choices. Map         to do a comparison between performance and preference of
visualisation, statistics, climate change research, climate     users from these different user domains. To find the
change administration and Development practitioners chose       association between performance and preference we
Adjacent maps as their first choice of preference and SDGIS     conducted a correspondence analysis between these two
and Symbols methods as their following choices. Some users      usability components. This analysis showed that all user
explained the reason for choosing the two tools, (though        groups except for decision support have a close association
performing poorly) due to the dynamic/interactive nature of     for the Adjacent maps method, and decision support has a
the visualisations which provide the user with analytical       close association for Symbols method. Further, the Symbols
capabilities.                                                   uncertainty visualisation method also showed a close
                                                                association for the urban planning and GIS user group In
2.3 Correspondence  Analysis                                    future work these ranking results can be implemented into
                                                                visualisation tools that can adapt the visual representation to
between Performance & Preference                                the specific user domains at hand.

<a id="p002-b004"></a>

<!-- p002-b004 -->
To analyse the association between the user performance and

<a id="p002-b005"></a>

<!-- p002-b005 -->
preference we have conducted a correspondence analysis

<a id="p002-b006"></a>

<!-- p002-b006 -->
(CA) between these two results. Through this analysis we

<a id="p002-b007"></a>

<!-- p002-b007 -->
conclude which uncertainty visualisation methods were           References

<a id="p002-b008"></a>

<!-- p002-b008 -->
easiest to learn and were also picked as preferred choice by    [1]  Koua, EL., MacEachren, A., Kraak, M.-J. (2006).

<a id="p002-b009"></a>

<!-- p002-b009 -->
each user category, thereby the most suitable method(s) for          Evaluating the Usability of Visualization Methods in an

<a id="p002-b010"></a>

<!-- p002-b010 -->
that user domain. For the map visualisation, urban planning,         Exploratory Geovisualization environment. Internation

<a id="p002-b011"></a>

<!-- p002-b011 -->
GIS, statistics, climate change research, climate change             National Journal of Geographical Information Science

<a id="p002-b012"></a>

<!-- p002-b012 -->
research administration, and development practitioner user           20(4), 425-448.

<a id="p002-b013"></a>

<!-- p002-b013 -->
groups a close association between performance and              [2]  MacEachren AM, Robinson A, Hopper S, Gardner S,

<a id="p002-b014"></a>

<!-- p002-b014 -->
preference was evident for Adjacent maps uncertainty                 Murray R, Gahegan M, Hetzler E. (2005). Visualizing

<a id="p002-b015"></a>

<!-- p002-b015 -->
visualisation method. Further, the Symbols uncertainty               Geospatial Information Uncertainty: What We Know and

<a id="p002-b016"></a>

<!-- p002-b016 -->
visualisation method also showed a close association for the         What We Need to Know. Cartography and Geographic

<a id="p002-b017"></a>

<!-- p002-b017 -->
Information Science, 32, 139-160.

<a id="p002-b018"></a>

<!-- p002-b018 -->
urban planning and GIS user group as well as for the decision   [3]  Nielsen J. (2002). The Usability Engineering Life Cycle.

<a id="p002-b019"></a>

<!-- p002-b019 -->
support user group. An example CA biplot for the statistics          Computer, 25 (3), 12-22.

<a id="p002-b020"></a>

<!-- p002-b020 -->
user domain is presented in Figure 2, where performance and     [4]  Pang AT. (2001). Visualizing Uncertainty in Geo-spatial

<a id="p002-b021"></a>

<!-- p002-b021 -->
preference for each method are mapped in blue and red                Data. In: Proceedings of the Workshop on the

<a id="p002-b022"></a>

<!-- p002-b022 -->
symbols respectively. The relative closeness (least horizontal       Intersections between Geospatial Information and

<a id="p002-b023"></a>

<!-- p002-b023 -->
distance) between performance and preference confers to              Information Technology, Arlington, TX, USA.

<a id="p002-b024"></a>

<!-- p002-b024 -->
highest association. In this case, the Adjacent maps method is  [5]  Senaratne, H., Gerharz, L., Pebesma, E., Schwering, A.

<a id="p002-b025"></a>

<!-- p002-b025 -->
the most suitable.                                                   (2012): Usability of Spatio-Temporal Uncertainty

<a id="p002-b026"></a>

<!-- p002-b026 -->
Visualisation Methods. 15th AGILE International

<a id="p002-b027"></a>

<!-- p002-b027 -->
Conference on Geographic Information Science -

<a id="p002-b028"></a>

<!-- p002-b028 -->
Bridging the Geographic Information Sciences (24th -

<a id="p002-b029"></a>

<!-- p002-b029 -->
27th April), Avignon, France. Lecture Notes in

<a id="p002-b030"></a>

<!-- p002-b030 -->
Geoinformation and Cartography, Springer.

<a id="p002-b031"></a>

<!-- p002-b031 -->
[6]  Van de Kasteele J, Velders GJM. (2006). Uncertainty

<a id="p002-b032"></a>

<!-- p002-b032 -->
Assessment of Local NO2 Concentrations Derived from

<a id="p002-b033"></a>

<!-- p002-b033 -->
Error-in-Variable External Drift Kriging and its

<a id="p002-b034"></a>

<!-- p002-b034 -->
Relationship to the 2010 Air Quality Standard.

<a id="p002-b035"></a>

<!-- p002-b035 -->
Atmospheric Environment, 40(14), 2583-2595.

<a id="p002-b036"></a>

<!-- p002-b036 -->
2 http://geoviqua.dev.52north.org/UVS/
