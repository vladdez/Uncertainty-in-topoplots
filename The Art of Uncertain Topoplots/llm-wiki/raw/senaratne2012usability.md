---
id: "senaratne2012usability"
title: "senaratne2012usability"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/senaratne2012usability.pdf"
source_sha256: "62b68de2210e68cf6f32747c4dae9b42a7ed5f2150c7d2a8137dfd8e16d0f9d9"
extraction_format: 1
---

# senaratne2012usability — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Usability of Spatio-Temporal Uncertainty
Visualisation Methods

<a id="p001-b002"></a>

<!-- p001-b002 -->
Hansi Senaratne1, 2, Lydia Gerharz1, Edzer Pebesma1, 2, Angela Schwering1

<a id="p001-b003"></a>

<!-- p001-b003 -->
1 Institute for Geoinformatics, University of Muenster, Germany
http://www.ifgi.de
2 52°North Initiative for Geospatial Open Source Software, Germany
http://www.52north.org

<a id="p001-b004"></a>

<!-- p001-b004 -->
Abstract

<a id="p001-b005"></a>

<!-- p001-b005 -->
The presented work helps users of spatio-temporal uncertainty visualisa-
tion methods to select suitable methods according to their data and re-
quirements. For this purpose, an extensive web-based survey has been car-
ried out to assess the usability of selected methods for users in different
domains, such as G IS and spatial statistics. The results of the survey are
used to incorporate a usability parameter in a categorisation design to
characterise the uncertainty visualisation methods. This enables users to
determine the uncertainty visualisation method(s) that are most suitable
according to their domain of expertise. Finally, the categorisation design
has been implemented and incorporated in a web-based tool as the Uncer-
tainty Visualisation Selector. This web application can automatically rec-
ommend suitable uncertainty visualisation method(s) from user and data
requirements.

<a id="p001-b006"></a>

<!-- p001-b006 -->
Keywords: spatio-temporal uncertainty, geovisualisation, domain-specific
usability, web application

<a id="p001-b007"></a>

<!-- p001-b007 -->
J. Gensel et al. (eds.), Bridging the Geographic Information Sciences, Lecture Notes  3

<a id="p001-b008"></a>

<!-- p001-b008 -->
in Geoinformation and Cartography, DOI: 10.1007/978-3-642-29063-3_1,

<a id="p001-b009"></a>

<!-- p001-b009 -->
Ó Springer-Verlag Berlin Heidelberg 2012

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
4  H. Senaratne et al.

<a id="p002-b002"></a>

<!-- p002-b002 -->
1 Introduction

<a id="p002-b003"></a>

<!-- p002-b003 -->
Uncertainty visualisation aims at presenting the quantified uncertainties of
data in a visual context. This is important for thorough data analysis, in-
formation derivation, as well as decision making. An example is the uncer-
tainty visualisation of air pollutant concentration predictions across geo-
graphical regions (Van de Kassteele & Velders 2006).

<a id="p002-b004"></a>

<!-- p002-b004 -->
Over the past two decades, various approaches have emerged to visual-
ise uncertainties in spatio-temporal data, and to cater different data and
user requirements. These requirements can be determined from the meas-
urement scale of the phenomenon (also referred to as data type), the data
format, and the uncertainty type accounted for (Senaratne & Gerharz
2011). User requirements refer to the usability, in particular to how easy it
is to learn and understand the visualisation technique.

<a id="p002-b005"></a>

<!-- p002-b005 -->
Users dealing with uncertainty in data have a use case specific require-
ments when it comes to visualising their data uncertainties (Davis & Keller
1997). One single method cannot fulfil all requirements in order to visual-
ise uncertain data with different combinations of the above mentioned pa-
rameters. For a user, it can be challenging to select a suitable uncertainty
visualisation method for a given use case, since he/she needs to be aware
of the parameters supported by the method.

<a id="p002-b006"></a>

<!-- p002-b006 -->
Further, the various visualisation methods differ upon their usability
among users of different domains. Usability is the extent to which a user
can understand and utilise the functionality of a system (Nielsen 2002).
This understanding comes from the experience and the background of the
user. Hence, different uncertainty visualisation methods cater to different
user domains. Therefore, users may find it difficult to understand and in-
teract with specific uncertainty visualisation methods due to lack of exper-
tise.

<a id="p002-b007"></a>

<!-- p002-b007 -->
The objective of this paper is to help users selecting the most suitable
uncertainty visualisation method(s) according to their data and user re-
quirements. In the following, Section 2 summarises the related work. Sec-
tion 3 describes a usability study on spatio-temporal uncertainty visualisa-
tions methods for different user domains. The results from the study are
presented in Section 4. Section 5 introduces the Uncertainty Visualisation
Selector, a tool that supports users in selecting the quantitative uncertainty
visualisation method(s) upon user and data requirements. The paper final-
ises with a conclusion and an outlook.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  5

<a id="p003-b002"></a>

<!-- p003-b002 -->
2 Background and related work

<a id="p003-b003"></a>

<!-- p003-b003 -->
2.1 Types of uncertainty in spatio-temporal data

<a id="p003-b004"></a>

<!-- p003-b004 -->
Due to processing and transformations, spatio-temporal data inherits an
amount of ambiguity or uncertainty (Pang 2001). Longley (2005) distin-
guishes three types of uncertainties for geographical data: (i) uncertainty of
location data, also known as positional uncertainty, refers to not knowing
the exact location of a geographic feature, such as a tree or a river course;
(ii) temporal uncertainty, which is the inexactness of the temporal dimen-
sion of events that occur and vary through time, and (iii) attribute uncer-
tainty, which refers to uncertainty of an attribute value, for example, the
incompleteness of our knowledge about the temperature for a given area.
In this work we focus on the third type, namely quantified uncertainties in
attributes.

<a id="p003-b005"></a>

<!-- p003-b005 -->
2.2 Uncertainty visualisation

<a id="p003-b006"></a>

<!-- p003-b006 -->
According to MacEachren (1995), vision can be considered as an informa-
tion processing system, and graphics to that matter is the main language
applicable to this information processing. Thus, information can be con-
sidered as the content and the graphics can be considered the container of
the subjected content (Bertin 1983). Marr (1982) expressed vision as the
“process of discovering from images what is present in the world, and
where it is”. This implies that visualising uncertainties is required for
comprehension. Therefore, different graphical variables have been pro-
posed to represent spatio-temporal uncertainties.

<a id="p003-b007"></a>

<!-- p003-b007 -->
Senaratne & Gerharz (2011) categorised most popular spatio-temporal
uncertainty visualisation methods according to the parameters, data type,
data format, uncertainty type and interaction type. The data type depends
on the measurement scale of an attribute and is of type continuous, ordinal
or categorical (Heuvelink et al. 2007). The data format is the type of spa-
tial data format in which the data is presented. This is typically raster or
vector format. The uncertainty type of spatio-temporal data refers to the
property of the data that is uncertain. This can be positional, temporal, or
attribute uncertainty (Longley et al. 2005). Lastly, interaction type can be
static, dynamic or interactive.

<a id="p003-b008"></a>

<!-- p003-b008 -->
These categories are presented in Figure 1 in the form of a decision tree.
By following branches of this tree for given parameter values, it is possible

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
6  H. Senaratne et al.

<a id="p004-b002"></a>

<!-- p004-b002 -->
to choose the uncertainty visualisation method(s) according to the data and
user requirements.

<a id="p004-b003"></a>

<!-- p004-b003 -->
Fig. 1. Categorisation of selected uncertainty visualisation methods (Senaratne &
Gerharz 2011)

<a id="p004-b004"></a>

<!-- p004-b004 -->
2.3 Usability testing

<a id="p004-b005"></a>

<!-- p004-b005 -->
When assessing how users interact with a system, there are particular
components of usability, which can be tested. These components are as
follows; easy to learn, efficient to use, easy to remember, minimal errors
and subjectively pleasing.

<a id="p004-b006"></a>

<!-- p004-b006 -->
Out of the given components of usability of a system, the easy to learn
aspect also known as learnability of the selected uncertainty visualisation
methods has been assessed in this research. In the context of uncertainty
visualisation methods, the learnability is the ability of different methods to
communicate uncertainty to the users.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  7

<a id="p005-b002"></a>

<!-- p005-b002 -->
From a study that was done on usability testing by Nielsen (1989), it
was evident that four out of the ten major usability effects were due to the
individual differences between users and only two were due to the differ-
ences of the given tasks. This proves the importance of acquainting the
user and treating this aspect as an important component when testing the
usability of a system. Usability of the different uncertainty visualisation
methods depends on the user’s background experiences (Gerharz & Pe-
besma 2009). Therefore, this research aims at assessing which uncertainty
visualisation methods are most suitable for different user domains, e.g. sta-
tistics or urban planning.

<a id="p005-b003"></a>

<!-- p005-b003 -->
2.4 Usability studies on uncertainty visualisation methods

<a id="p005-b004"></a>

<!-- p005-b004 -->
Since the early 1990s, usability tests were conducted in numerous styles
giving importance to one or more components of usability, achieving in-
teresting and influential results.

<a id="p005-b005"></a>

<!-- p005-b005 -->
Evans (1997) assessed Static Colour Bivariate Maps (MacEachren et al.
2005), Flickering Animation method (Fisher 1993) and Toggling
(MacEachren 1992), out of which the Toggling method was least preferred
by all users.

<a id="p005-b006"></a>

<!-- p005-b006 -->
MacEachren et al. (1998) assessed Adjacent Maps (MacEachren et al.
1998), Texture Overlay method (Kardos et al. 2003) and a Colour Model
(MacEachren et al. 2005). The results enlightened that users preferred the
Texture Overlay method for exploratory purposes and the Colour Model
for presentation purposes.

<a id="p005-b007"></a>

<!-- p005-b007 -->
Cliburn et al. (2002) evaluated the usability of a Colour Model (Hengl et
al. 2002), Transparency method (MacEachren et al. 2005) and Glyphs
method (Pang 2001). Users with scientific backgrounds preferred the use
of Glyphs, users with less experience in sciences preferred the Colour
Model, and Transparency method was preferred by decision makers.

<a id="p005-b008"></a>

<!-- p005-b008 -->
Aerts et al. (2003) assessed the Adjacent Maps method (MacEachren et
al. 1998) and the Animated Toggling method (MacEachren 1992) where,
users unanimously preferred Adjacent Maps slightly over the Toggling
method.

<a id="p005-b009"></a>

<!-- p005-b009 -->
More recently, Gerharz & Pebesma (2009) assessed Adjacent Maps
(MacEachren et al. 1998), Whitening (Hengl 2003) and Aguila (a tool that
introduces a statistical dimension to GIS) (Pebesma et al. 2007). Adjacent
Maps method was preferred by all users and the interactive method im-
plemented in Aguila was found to be more suitable as an expert tool.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
8                                                               H. Senaratne et al.

<a id="p006-b002"></a>

<!-- p006-b002 -->
3 Usability study

<a id="p006-b003"></a>

<!-- p006-b003 -->
To test the user-specific requirements, the participants were asked to select
their domain of expertise out of map visualisation, urban planning, deci-
sion support, GIS, and statistics domains. In the following section, an
overview of the data sets is given before the created uncertainty visualisa-
tions are described in Section 3.2. In Section 3.3, the design of the Web-
based study is explained.

<a id="p006-b004"></a>

<!-- p006-b004 -->
3.1 Data sets

<a id="p006-b005"></a>

<!-- p006-b005 -->
The first data set was a residual Kriging analysis of PM10 concentration
data in raster format with 25 km x 25 km cell size. PM10 are airborne par-
ticles with 10 µm diameters or less. The Kriging interpolation was per-
formed on annual averages of PM10 measurements over Europe for the
year 2005 from the AirBase database provided by the EEA1 (European
Environmental Agency). The uncertainties of these PM10 maps are in es-
sence Kriging variances (Gerharz & Pebesma 2009). Resulting maps rep-
resent attribute uncertainties for continuous data in raster format.

<a id="p006-b006"></a>

<!-- p006-b006 -->
The second data set was acquired by the Global Land Cover-mapping
20002 project and contained land use data for Asia acquired by the
VEGETATION instrument on board of the SPOT 4 with a spatial resolu-
tion of 1 km and a temporal resolution of 1 day (Agrawal et al. 2003). The
uncertainty of these land use classes were caused by wrong labelling, miss-
ing classes, wrong position of the boundaries between classes and disap-
pearances of small patches of land. These uncertainties were validated
through a confidence building method where captured data was compared
with ancillary data and through sampling methods. The land use data hold
attribute uncertainties for categorical data in vector format.

<a id="p006-b007"></a>

<!-- p006-b007 -->
The third data set comprised of simulated ground level Ozone data. This
data was encoded in conformance to the Observations and Measurements
standard3 of the Open Geospatial Consortium. These ground level Ozone
data included attribute uncertainties for continuous data in vector format.

<a id="p006-b008"></a>

<!-- p006-b008 -->
1 http://www.eea.europa.eu/themes/air/airbase
2 http://bioval.jrc.ec.europa.eu/products/glc2000/products.php
3 http://www.opengeospatial.org/standards/om

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  9

<a id="p007-b002"></a>

<!-- p007-b002 -->
3.2 Creation of uncertainty visualisation methods

<a id="p007-b003"></a>

<!-- p007-b003 -->
The uncertainty visualisation methods subjected in the usability assess-
ment were: Adjacent Maps, Contouring, Symbols, Error Bars and Confi-
dence Intervals, and Aguila. The selection was based on the needs of the
EU FP-7 project UncertWeb4. The methods were carefully inspected for
their accordance with the categorisation to ensure that the provided data, in
its nature were compatible to be used with the methods. In the following
sections, the visualisations created according to those methods are de-
scribed.

<a id="p007-b004"></a>

<!-- p007-b004 -->
3.2.1 Adjacent maps visualisation

<a id="p007-b005"></a>

<!-- p007-b005 -->
The adjacent maps of two side by side raster maps were created using Ar-
cGIS 10.0 (Ormsby et al. 2010) (Figure 2), to visualise the value and the
associated uncertainty within the PM10 data set side by side. In order to
create maps with colour sequences which make sense to the cognitive per-
ception, the suggested colour palettes from ColorBrewer (Brewer et al.
2003) were used, where these colour palettes are formalised according to
the nature of data. The selected colour schemes could also be identified
without any confusion due to red-green colour blindness.

<a id="p007-b006"></a>

<!-- p007-b006 -->
Fig. 2. Adjacent Maps method. PM10 concentration data (left) and uncertainty of
the PM10 data (right) over Europe are represented on two side by side maps

<a id="p007-b007"></a>

<!-- p007-b007 -->
4 http://www.uncertweb.org/

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
10  H. Senaratne et al.

<a id="p008-b002"></a>

<!-- p008-b002 -->
Fig. 3. Contouring method. PM10 concentration data is presented in the back-
ground and uncertainty in the data is represented through contours in the fore-
ground

<a id="p008-b003"></a>

<!-- p008-b003 -->
3.2.2 Contouring visualisation

<a id="p008-b004"></a>

<!-- p008-b004 -->
The Contouring method (Dutton 1992) displays contour lines that connect
locations where the attribute has a constant value (Longley et al. 2005). In
Figure 3, this technique was applied to depict the uncertainties of the
PM10 concentration over Europe. In the background, PM10 concentration
data are depicted as raster through colour saturation. Uncertainty of PM10
concentration shown in the foreground is represented through thickening
contours. These contours were created in ArcGIS 10.0 using the 3D Ana-
lyst tool.

<a id="p008-b005"></a>

<!-- p008-b005 -->
3.2.3 Symbols visualisation

<a id="p008-b006"></a>

<!-- p008-b006 -->
The Symbols method (Pang 2001) expresses the figurative similarities of
objects based on shape or colour (Bertin 1983). Assigning colours to sym-
bols were done with much caution as it needs to convey a realistic meaning
to the users such that they can relate to it. Here, the uncertainties in the
land use data set of Asia were depicted using circular symbols as seen in
the foreground of Figure 4. Different land use classes over Asia are dis-
played in the background. The increasing uncertainty was shown by sym-
bols of increasing size and varying colour. The colours green, yellow, or-
ange and red were used in order, to represent increasing uncertainties, red
communicating highest uncertainties.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  11

<a id="p009-b002"></a>

<!-- p009-b002 -->
Fig. 4. Uncertainty of land use classes represented through symbols of varying
colour and size

<a id="p009-b003"></a>

<!-- p009-b003 -->
Fig. 5. Statistical dimension in a GIS using Aguila

<a id="p009-b004"></a>

<!-- p009-b004 -->
3.2.4 Visualisation of spatio-temporal probability distributions using
Aguila

<a id="p009-b005"></a>

<!-- p009-b005 -->
Aguila is an open source, statistical, interactive visualisation tool for ana-
lysing spatio-temporal data that has uncertainty data encoded as probabil-
ity distributions (Pebesma et al. 2007). The annual mean PM10 concentra-
tion data was represented on a map in a separate window where different
values were represented through a colour ramp (Figure 5, left window).
Each raster cell shows a characteristic of the full probability density func-

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
12  H. Senaratne et al.

<a id="p010-b002"></a>

<!-- p010-b002 -->
tion (PDF) for this cell, estimated from PM10 mean and variance, under
the assumption that the distribution is normal. Figure 5, upper right win-
dow, shows the probability of exceedance for the grid cell under the cross
hair of the left window map. The cursor in the PDF window can be used to
define which quantile is shown in the map. Alternatively, the cursor can be
used to select values and visualise the cumulative or exceedance probabil-
ity according to that value (see Figure 5). The cursor on the figure is
pointed at Southern Portugal and the corresponding exceedance probability
for threshold 30 µg/m³ is shown in the PDF graph in top right window, the
value being nearly 1. Exceedance probability is the probability that a quan-
tity (here: PM10) exceeds a threshold value. From this figure, it is evident
that the probability of exceeding the threshold is quite high, implying that
the uncertainty about exceeding this threshold is low. The window below
the PDF graph in Figure 5 represents the respective cursor values for the
probability.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Because it takes some time and skills to operate Aguila, for our survey,
to assess the usability of this method, a video clip was recorded for a given
scenario depicting the exceedance probability for certain regions over
Europe. Thus, even though this method is dynamic and interactive in na-
ture, only the dynamic aspect of it could be tested through the video clip.

<a id="p010-b004"></a>

<!-- p010-b004 -->
3.2.5 Error bars and intervals visualisation

<a id="p010-b005"></a>

<!-- p010-b005 -->
Error bars (Olston & Mackinlay 2002) are a popular means to represent the
distribution of data values which causes uncertainty. Figure 6 shows the
Web client developed in the UncertWeb project that has been used to cre-
ate visualisations for the ground level Ozone data set. As shown in the fig-
ure, the visualisation includes on the left a time series for the ground level
Ozone data at one location with the error bars at each data point to illus-
trate the amount of uncertainty involved in the measurements. The prob-
ability coverage of the error bars can be adjusted by the slider on the right
side of the time series plot. For each time step the full PDF for the Ozone
values at this point can be shown.

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  13

<a id="p011-b002"></a>

<!-- p011-b002 -->
Fig. 6. Uncertainty of ground level Ozone depicted through Error bars and its PDF
at a given time

<a id="p011-b003"></a>

<!-- p011-b003 -->
Similarly, intervals can be used in an identical manner. This visuali-
sation method was developed through an Open Layers Web client. A video
clip that depicts an interaction with this client was used in the usability
study to present the method to the participants.

<a id="p011-b004"></a>

<!-- p011-b004 -->
3.3 Design of the usability study

<a id="p011-b005"></a>

<!-- p011-b005 -->
Designing an approach similar to Evans (1997), the usability study was
sectioned into three stages. At the first stage, it was assessed if the user ac-
knowledges spatio-temporal uncertainty when presented visually. The sec-
ond stage of the study involved decision making questions where the par-
ticipants were presented with the visualisation and had to cautiously
analyse the data and uncertainty together in order to answer the questions.
It was envisioned that the participants apply the knowledge acquired from
the first stage of the study, when making decisions.

<a id="p011-b006"></a>

<!-- p011-b006 -->
After acquiring an idea of the different uncertainty visualisation meth-
ods and decision making problems, in the third stage users had to mark
their preferred uncertainty visualisation methods. Furthermore, through the
correspondence between the performances (statistics of correct and wrong
answers) and preferences, the learnability aspect of uncertainty visualisa-
tion methods was assessed. In order to assess the feasibility of the research
design of the web-based survey, a pilot study was initially carried out.

<a id="p011-b007"></a>

<!-- p011-b007 -->
The web-based usability study5 was created using the LimeSurvey
online tool6. The first set of questions acquired personal information of the

<a id="p011-b008"></a>

<!-- p011-b008 -->
5 http://surveys.ifgi.de/index.php?sid=47734&lang=en
   6 http://www.limesurvey.org/

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
14  H. Senaratne et al.

<a id="p012-b002"></a>

<!-- p012-b002 -->
participant that was not intended to trace back to the user. They comprised
of age, gender and the background experience information. Following the
strategy used by Aerts et al. 2003, the participants were given the choice of
five different domains to mark as background experience. These domains
were, map visualisation, urban planning, decision support, GIS and statis-
tics. Participants who marked one or more of these domains were consid-
ered as experienced in dealing with uncertainty in their data. The partici-
pants who did not belong to any of the five domains were given the option
of marking “I don’t have experience in any of the above fields” (as done
by Aerts et al. 2003). Additionally, a text field was provided where the
participant could type in their domain of expertise, if they did not belong
to any of the explicitly stated backgrounds. When evaluating, this field was
carefully analysed not to miss out any participant in categorising them into
one of the five domains. Through this user categorisation, it was possible
to evaluate the results of the survey with respect to the different domains,
and hence conclude the most suitable uncertainty visualisation method(s)
for each domain user group.

<a id="p012-b003"></a>

<!-- p012-b003 -->
4. Results and discussion of the usability survey

<a id="p012-b004"></a>

<!-- p012-b004 -->
This section provides an analysis of the Web-based usability survey re-
sponses. The survey was forwarded to several mailing lists and networks
in order to acquire a substantial amount of responses for a fine evaluation.
This resulted in a total of 140 responses out of which 81 participants com-
pleted the survey, resulting in a 58% success rate. Only the fully com-
pleted surveys were included in the analysis. Out of the 81 participants, the
frequency of users in GIS domain was 66 (31.7%), map visualisation was
52 (25%), statistics were 47 (22.6%), decision support was 21 (10.1), ur-
ban planning was 15 (7.2) and the frequency of users in the “Other” cate-
gory was 7 (3.4%). The users in the “Other” category were the users who
did not belong to any of the domains. The analysis was performed for three
main aspects: Section 4.1 analyses the performance of the participants,
while Section 4.2 evaluates based on the users responses, which methods
were preferred in the end. Section 4.3 carries out a correspondence analy-
sis between performance and preference.

<a id="p012-b005"></a>

<!-- p012-b005 -->
4.1 User performance

<a id="p012-b006"></a>

<!-- p012-b006 -->
Performance within the context of the usability assessment in this research
is the proportion of correct answers given by the participant to the decision

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods                  15

<a id="p013-b002"></a>

<!-- p013-b002 -->
making questions that were posed at the second stage of the survey. The
understanding that was gained at each user domain was evaluated through
the percentage of users that answered correctly for the question of each
method as shown in Figure 7.

<a id="p013-b003"></a>

<!-- p013-b003 -->
Other (f = 7)                                    Aguila
          Statistics (f = 47)                                   Web client
                                                                Symbols
                 GIS (f = 66)                                   Adjacent Maps
Decision support (f = 21)                                       Contouring
                                                                f= Frequency
  Urban planning (f = 15)                                       count of users
Map visualisation (f = 52)

<a id="p013-b004"></a>

<!-- p013-b004 -->
0 20 40 60 80 100

<a id="p013-b005"></a>

<!-- p013-b005 -->
Fig. 7. Percentage of users from each domain that answered correctly for each
method

<a id="p013-b006"></a>

<!-- p013-b006 -->
A majority of users from the five domains answered correctly for the
Adjacent Maps and Symbols methods, with the method Contouring fol-
lowing shortly behind. The Web client and the Aguila methods were the
most difficult to answer. This difficulty can be reasoned from the com-
ments that were given by some participants when they were asked about
the comprehensibility of the method, as the lack of descriptiveness of the
graphs in the Web client and in Aguila.

<a id="p013-b007"></a>

<!-- p013-b007 -->
Further, representing these two interactive methods as a dynamic video
probably accounted for the poor performance as well. As the users did not
get to interact with these two methods, it clearly prevented them from ex-
ploring the tools and further advancing their knowledge. A majority of us-
ers from the “Other” category performed well in the Adjacent Maps
method with Symbols and Contouring following behind. As of the domain
users, these participants also found it difficult to understand the Web client
and Aguila methods, which might explain their poor performance.

<a id="p013-b008"></a>

<!-- p013-b008 -->
4.2 User preferences

<a id="p013-b009"></a>

<!-- p013-b009 -->
At the very end of the survey, the users were asked which method(s) they
would choose if they had to visualise their data uncertainties, based on

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
16  H. Senaratne et al.

<a id="p014-b002"></a>

<!-- p014-b002 -->
visual appeal and comprehensibility (Figure 8). Since the users were given
the option of marking one or more methods, a majority of users from the
different domains opted Adjacent Maps as their second choice along with
others. Though not as significant as for the Adjacent Maps method, there
was also a slight popularity for the Symbols method. However, the
methods Contouring, Aguila and the Web client remain dominant as a
majority choice. Contrastingly, the “Other” users, picked Adjacent Maps
and Aguila methods as a majority preference.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Fig. 8. Summary of results when the users were asked which uncertainty visualisa-
tion method(s) they would use if they had to visualise their uncertain data

<a id="p014-b004"></a>

<!-- p014-b004 -->
4.3 Correspondence between user performance and user
preference

<a id="p014-b005"></a>

<!-- p014-b005 -->
Two way tables (Tables 1-6) containing measures of correspondence be-
tween the user’s performance and preference have been analysed for each
user domain. This was used to analyse which uncertainty visualisation
method(s) are most suitable to be used by a respective user group. These
two factors are important in determining the most suitable methods for a
user group, as performance conveys what the user understood the best and
preference conveys what the users desires most to visualise their data
uncertainties. Therefore, the highest correspondence between these two
factors reveals the most suitable uncertainty visualisation method(s) for the
different user domains.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Since the users were allowed to select multiple preferences, the totals of
each column and row do not indicate the total number of users belonging
to that respective domain. The highlighted cells in these tables merely

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods                     17

<a id="p015-b002"></a>

<!-- p015-b002 -->
depict how many users performed well at each method and in turn selected
that particular method as the preferred method to use.

<a id="p015-b003"></a>

<!-- p015-b003 -->
Table 1. Correspondence between performance and preference for Map Visualisa-
                                          tion domain

<a id="p015-b004"></a>

<!-- p015-b004 -->
Performance  Contouring  Contouring  Preference  Symbols        WebClient  Aguila
                         17          Adj. Maps   5              16         15
             Adj. Maps               17
             Symbols     21                      7              15         16
             WebClient   20          16          7              15         15
             Aguila      4           17          0              2          2
                         5           2           2              3          6
                                     4

<a id="p015-b005"></a>

<!-- p015-b005 -->
Table 2. Correspondence between performance and preference for Urban Plan-
                                        ning domain

<a id="p015-b006"></a>

<!-- p015-b006 -->
Performance  Contouring  Contouring  Preference  Symbols        WebClient  Aguila
             Adj. Maps   4                       3              4          5
             Symbols                 Adj. Maps   4              4          6
             WebClient   5           3           4              4          6
             Aguila      5           3                          0          1
                         1           3           0                         2
                         1           0           1              0
                                     1

<a id="p015-b007"></a>

<!-- p015-b007 -->
Table 3. Correspondence between performance and preference for Decision Sup-
                                          port domain

<a id="p015-b008"></a>

<!-- p015-b008 -->
Performance  Contouring  Contouring  Preference  Symbols        WebClient  Aguila
             Adj. Maps   8                       2              8          8
             Symbols                 Adj. Maps   3              8          9
             WebClient   9           5           3              8          9
             Aguila      9           5                          0          1
                         0                       0                         4
                         5           5           0              1
                                     0
                                     2

<a id="p015-b009"></a>

<!-- p015-b009 -->
Table 4. Correspondence between performance and preference for GIS domain

<a id="p015-b010"></a>

<!-- p015-b010 -->
Performance  Contouring  Contouring  Preference  Symbols        WebClient  Aguila
             Adj. Maps   19                      7              22         19
             Symbols                 Adj. Maps   10             20         21
             WebClient   23          18          10             21         19
             Aguila      23          18                         2          4
                         4                       1                         8
                         4           19          3              6
                                     4
                                     4

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
18                                                                           H. Senaratne et al.

<a id="p016-b002"></a>

<!-- p016-b002 -->
Table 5. Correspondence between performance and preference for Statistics do-
                                             main

<a id="p016-b003"></a>

<!-- p016-b003 -->
Performance  Contouring  Contouring  Preference  Symbols  WebClient          Aguila
             Adj. Maps   14                      4        15                 13
             Symbols                 Adj. Maps   6        14                 17
             WebClient   16          10          5        14                 14
             Aguila      16          12                   1                  2
                         3           12          0                           5
                         4           2           1        5
                                     4

<a id="p016-b004"></a>

<!-- p016-b004 -->
Table 6. Correspondence between performance and preference for "Other" users

<a id="p016-b005"></a>

<!-- p016-b005 -->
Performance  Contouring  Contouring  Preference  Symbols  WebClient          Aguila
             Adj. Maps   1                       0        1                  0
             Symbols                 Adj. Maps   0        1                  2
             WebClient   1           2           1        1                  1
             Aguila      2           2                    0                  0
                         0                       0                           0
                         0           2           0        0
                                     0
                                     1

<a id="p016-b006"></a>

<!-- p016-b006 -->
In Tables 1 to 6 it is evident that the correspondence between perform-
ance and preference dominates in static visualisation methods (Contouring,
Adjacent Maps and Symbols) when compared to the two dynamic visuali-
sation methods.

<a id="p016-b007"></a>

<!-- p016-b007 -->
Regardless of the poor performances in the Web client and Aguila
methods, there is a substantial number of participants who gave their
preference for these two methods. This can be explained by the
misinterpretations of the two methods and hence the possible impression
of the participants that they answered correctly. As stated before, this is
possibly a result of representing the interactive methods as a dynamic
video.

<a id="p016-b008"></a>

<!-- p016-b008 -->
In conclusion of the above described evaluation, the most suitable
spatio-temporal uncertainty visualisation methods are derived for each user
domain. The method(s) with highest correspondence are the most suitable
for that particular user domain. These rankings are presented in Table 7.

<a id="p016-b009"></a>

<!-- p016-b009 -->
Table 7. Most suitable uncertainty visualisation methods; left to right with de-
                                      creasing suitability

<a id="p016-b010"></a>

<!-- p016-b010 -->
Domain                   Most Suitable Uncertainty Visualisation Method(s).

<a id="p016-b011"></a>

<!-- p016-b011 -->
Map Visualisation        Contouring, Adjacent Maps, Aguila, Web client
Urban Planning           Contouring, Symbols, Aguila, Web client
Decision Support         Contouring, Aguila, Web client
GIS                      Contouring, Adjacent Maps, Aguila, Web client
Statistics               Contouring, Adjacent Maps, Aguila, Web client
Other                    Adjacent Maps

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  19

<a id="p017-b002"></a>

<!-- p017-b002 -->
5 The uncertainty visualisation selector

<a id="p017-b003"></a>

<!-- p017-b003 -->
This section presents the design of the categorisation of spatio-temporal
uncertainty visualisation methods and the implementation of the Uncer-
tainty Visualisation Selector tool7. Upon specification of user and data re-
quirements, the tool automatically selects an uncertainty visualisation
method(s) using the decision tree derived from the categorisation. Figure 9
shows the UML class diagram, which gives an overview of the structure of
the Uncertainty Visualisation Selector. The abstract type visualisation
method in the centre is sub-classed into three main categories based on the
interaction type, namely static, dynamic and interactive visualisation
methods. The other parameters which are discussed above (uncertainty
type, data type and data format) are as well modelled as separate abstract
types and aggregated by the visualisation method type. Concrete parameter
values (e.g. positional uncertainty as a specific uncertainty type) are mod-
elled as subtypes of the parameter types.

<a id="p017-b004"></a>

<!-- p017-b004 -->
To introduce the usability aspect, the visualisation method is aggregated
by the type Domain which is sub-classed into the considered types of do-
mains (e.g. GIS, Statistics, etc.). Each concrete domain has an ordered list
of suitable uncertainty visualisation methods as derived from the usability
study.

<a id="p017-b005"></a>

<!-- p017-b005 -->
This categorisation design was implemented in Java and integrated into
a web application as a JavaServer Page (JSP) (Falkner et al. 2001). The
web application provides dropdown menus from which users can select the
different parameters. After clicking the submit button, a list of uncertainty
visualisation methods are presented, that suffice the specified requirements
and that were derived as most suitable to the user’s domain, based on the
usability study. However, only a limited number of uncertainty visualisa-
tion methods are assessed on their usability. Therefore, in case the speci-
fied combination of parameters does not confirm to any of the assessed
methods, the user is prompted to select “None” from the domain list and
submit again to retrieve a list of visualisation methods without considering
the aspect of domain suitability.

<a id="p017-b006"></a>

<!-- p017-b006 -->
7 http://geoviqua.dev.52north.org/UVS/

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
20                                                                                              H. Senaratne et al.

<a id="p018-b002"></a>

<!-- p018-b002 -->
UncertaintyType          PositionalUncertainty
                                                                                                 AttributeUncertainty
                                 VisualisationMethod                   1..*
                                                        1..*                  1..*                 ContinuousType
                                                                                      DataType     CategoricalType

<a id="p018-b003"></a>

<!-- p018-b003 -->
StaticVisualisationMethod     o rd e re d L i stOfVi sM e th o d s  1..*                          VectorFormat
 DynamicVisualisationMethod                                                     DataFormat           RasterFormat
Interactiv eVisualisationMethod
                                 Domain

<a id="p018-b004"></a>

<!-- p018-b004 -->
MapVisualisationDomain UrbanPlanningDomain DecisionSupportDomain GISDomain StatisticsDomain OtherDomain

<a id="p018-b005"></a>

<!-- p018-b005 -->
Fig. 9. UML class diagram depicting the interrelation between uncertainty visuali-
sation methods and the parameters that are used to characterise these methods

<a id="p018-b006"></a>

<!-- p018-b006 -->
6 Conclusion & outlook

<a id="p018-b007"></a>

<!-- p018-b007 -->
This research helps users to select uncertainty visualisation methods. We
realised that, even if the users are provided with a set of methods to use,
from a categorisation based upon their data type, uncertainty type, data
format and preferred interaction type, these methods were not necessarily
usable by all kinds of users. Building upon this, a web-based usability
study was conducted on selected uncertainty visualisation methods. The
participants who took part in this study categorised themselves into the
user domains: map visualisation, urban planning, decision support, GIS
and statistics. Through a measurement of correspondence between their
performance and preference, the most suitable uncertainty visualisation
method(s) were derived for each user domain (Table 7). The user prefer-
ence was based on the visual appeal and comprehensibility of the methods.

<a id="p018-b008"></a>

<!-- p018-b008 -->
Subsequently, the categorisation of spatio-temporal uncertainty visuali-
sation methods was implemented in a web application, the Uncertainty
Visualisation Selector. User domain was added as a parameter in order to
further characterise the methods. The Uncertainty Visualisation Selector
enables the user to specify the data requirements (data type, data format
and uncertainty type) and user requirements (domain he/she belongs to)
upon which, suitable uncertainty visualisation methods are generated
through realising the categorisation.

<a id="p018-b009"></a>

<!-- p018-b009 -->
The design of the usability study is described here as a transparent and
generic approach which can be followed to assess the usability of other
methods in future. Compared to related studies, this usability study with 81

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  21

<a id="p019-b002"></a>

<!-- p019-b002 -->
participants was comparatively large (to the best knowledge of the authors,
only the study by MacEachren et al. (1998) had a larger number, consist-
ing of 84 participants). Instead of the common distinction of expert users
and non-expert users, a m ore fine grain categorisation between users ac-
cording to their domains of expertise had been applied. Hence, the suitable
uncertainty visualisation method(s) could be derived for each domain.

<a id="p019-b003"></a>

<!-- p019-b003 -->
However, by categorising the participants of the survey into different
domains, the conducted usability study lacked inexperienced users which
resulted in a weak evaluation for this group. In future usability studies of
this nature, it seems useful to allot more inexperienced participants in or-
der to derive a stronger evaluation for this group.

<a id="p019-b004"></a>

<!-- p019-b004 -->
A limiting factor was the representation of the two interactive methods
(Web client and Aguila method) in the form of dynamic videos as part of
the web-based survey. In the future, it is commended to assess the usability
on these two methods in their interactive nature, in order to get an en-
hanced evaluation of their usability.

<a id="p019-b005"></a>

<!-- p019-b005 -->
Looking at the categorisation of spatio-temporal uncertainty visualisa-
tion methods, additional parameters could be added in the future. One such
parameter is the uncertainty representation type of the uncertain data that
needs to be visualised. Not all methods can deal with the different uncer-
tainty representation types (full PDFs, quantiles). Therefore, by including
such a parameter, the purpose of the web application would be further en-
hanced. This web application has the potential to be integrated with a visu-
alisation tool in creating visualisations.

<a id="p019-b006"></a>

<!-- p019-b006 -->
Acknowledgement

<a id="p019-b007"></a>

<!-- p019-b007 -->
This work was supported in part by the European Commission through the
FP7 research projects “Quality aware Visualisation for the Global Earth
Observation System of Systems (GeoViQua)” (FP7 ENV 2010-1-265178)
and “Uncertainty enabled Model Web (UncertWeb)” (FP7/2007-2013).

<a id="p019-b008"></a>

<!-- p019-b008 -->
References

<a id="p019-b009"></a>

<!-- p019-b009 -->
Aerts JCJH, Clarke KC, Keuper AD. (2003). Testing Popular Visualization Techniques for
     Representing Model Uncertainty. Cartography and Geographic Information Science,
     30(3), pp. 249-261.

<a id="p019-b010"></a>

<!-- p019-b010 -->
Agrawal S, Joshi PK, Shukla Y, Roy PS. (2003). SPOT Vegetation Multi Temporal Data
    for Classifying Vegetation in South Central Asia. Current Science, 84(11), pp. 1440-
    1448.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
22  H. Senaratne et al.

<a id="p020-b002"></a>

<!-- p020-b002 -->
Bertin J. (1983). Semiology of Graphics: Diagrams, Networks, Maps. (Translation by Wil-
    liam J. Berg). The University of Wisconsin Press, Madison, WI, USA.

<a id="p020-b003"></a>

<!-- p020-b003 -->
Brewer CA, Hatchard GW, Harrower MA. (2003). ColorBrewer in Print: A Catalog of
    Color Schemes for Maps. Catography and Geographic Information Science, 30(1), pp.
    5-32.

<a id="p020-b004"></a>

<!-- p020-b004 -->
Cliburn DC, Fedemma JJ, Miller JR, Slocum TA. (2002). Design and Evaluation of a Deci-
    sion Support System in a Water Balance Application. Computer & Graphics, 26, pp.
    931-949.

<a id="p020-b005"></a>

<!-- p020-b005 -->
Davis TJ, Keller CP. (1997). Modelling and Visualizing Multiple Spatial Uncertainties.
    Computers & Geosciences, 23(4), pp. 397-408.

<a id="p020-b006"></a>

<!-- p020-b006 -->
Dutton G. (1992). Handling Positional Uncertainty in Spatial Databases. In: Proceedings of
    the 5th International Symposium on Spatial Data Handling, Charleston, SC, USA. Au-
    gust 1992, pp. 460-469.

<a id="p020-b007"></a>

<!-- p020-b007 -->
Evans BJ. (1997). Dynamic Display of Spatial Data Reliability: Does it Benefit the Map
    User? Computers & Geosciences, 23, pp. 409-422.

<a id="p020-b008"></a>

<!-- p020-b008 -->
Falkner J, Timney J, GalbraithI B. (2001). Beginning JSP Web Development. Wrox Press
    Ltd. Birmingham, UK.

<a id="p020-b009"></a>

<!-- p020-b009 -->
Fisher P. (1993). Visualizing Uncertainty in Soil Maps by Animation. Cartographica,
    30(2+3), pp. 20-27.

<a id="p020-b010"></a>

<!-- p020-b010 -->
Gerharz LE, Pebesma EJ. (2009). Usability of Interactive and Non-Interactive Visualisation
    of Uncertain Geospatial Information. In: Reinhardt, W., Krüger, A., Ehlers, M. (Eds.),
    Geoinformatik 2009 Konferenzband, Osnabrück, Germany. 31 March-1 April 2009. Pp.
    223-230.

<a id="p020-b011"></a>

<!-- p020-b011 -->
Hengl T, Walvoort DJJ, Brown A. (2002). Pixel (PM) and Colour Mixture (CM): GIS
    Techniques for Visualisation of Fuzziness and Uncertainty of Natural Resource Inven-
    tories. In: Hunter, G. J., Lowell, K. (Eds.), Proceedings of the 5th International Sympo-
    sium on Spatial Accuracy Assessment in Natural Resources and Environmental Sci-
    ences (Accuracy 2002), Melbourne, Australia, Pp. 300-309.

<a id="p020-b012"></a>

<!-- p020-b012 -->
Hengl T. (2003). Visualisation of Uncertainty Using the HIS Colour Model: Computations
    with colours. In: Proceedings of the 7th International Conference on GeoComputation,
    Southampton, UK.8-10 September 2003, pp. 8-17.

<a id="p020-b013"></a>

<!-- p020-b013 -->
Heuvelink GBM, Brown JD, van Loon EE. (2007). A Probabilistic Framework for Repre-
    senting and Simulating Uncertain Environmental Variables. International Journal of
    Geographical Information Science, 21(5), pp. 497-513.

<a id="p020-b014"></a>

<!-- p020-b014 -->
Kardos JD, Moore A, Benwell GL. (2003). Visualising Uncertainty in Spatially-Referenced
    Attribute Data Using Hierarchical Spatial Data Structures. In: Proceedings of the 7th
    International Conference on GeoComputation, Southhampton, UK. 8-10 September
    2003.

<a id="p020-b015"></a>

<!-- p020-b015 -->
Longley PA, Goodchild MF, Maguire DJ, Rhind DW. (2005). Geographic Information Sys-
    tems and Science (2nd edition). Wiley & Sons. West Sussex, UK.

<a id="p020-b016"></a>

<!-- p020-b016 -->
MacEachren AM. (1992). Visualising Uncertain Information. Cartographic Perspective, 13,
    pp. 10-19.

<a id="p020-b017"></a>

<!-- p020-b017 -->
MacEachren AM. (1995). How Maps Work: Representation, Visualization and Design.
    Guilford Press. New York, USA.

<a id="p020-b018"></a>

<!-- p020-b018 -->
MacEachren AM, Brewer CA, Pickle IW. (1998). Visualising Georeferenced Data: Repre-
    senting Reliability of Health Statistics. Environment and Planning A, 30, pp. 1547-
    1561.

<a id="p020-b019"></a>

<!-- p020-b019 -->
MacEachren AM, Robinson A, Hopper S, Gardner S, Murray R, Gahegan M, Hetzler E.
    (2005). Visualizing Geospatial Information Uncertainty: What We Know and What We
    Need to Know. Cartography and Geographic Information Science, 32, pp. 139-160

<a id="p020-b020"></a>

<!-- p020-b020 -->
Marr D. (1982). Vision. W.H. Freeman and Company. New York, USA.

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
Usability of Spatio-Temporal Uncertainty Visualisation Methods  23

<a id="p021-b002"></a>

<!-- p021-b002 -->
Nielsen J. (1989). The Matters That Really Matter for Hypertext Usability. Proceedings of
    Hypertext 89. ACM Press. New York, USA, pp. 239-248.

<a id="p021-b003"></a>

<!-- p021-b003 -->
Nielsen J. (2002). The Usability Engineering Life Cycle. Computer, 25 (3), pp.12-22.
Olston C, Mackinlay J. (2002). Visualizing Data with Bounded Uncertainty. In: Proceed-

<a id="p021-b004"></a>

<!-- p021-b004 -->
ings of the IEEE Symposium on Information Visualization, Boston, MA, USA. 28-29
    October 2002, pp. 37-40.
Ormsby T, Napoleon EJ, Burke R, Groessl C, Bowden L. (2010). Getting to Know ArcGIS
    Desktop (2nd edition). Esri Press. Redlands, USA.
Pang AT. (2001). Visualizing Uncertainty in Geo-spatial Data. In: Proceedings of the
    Workshop on the Intersections between Geospatial Information and Information Tech-
    nology, Arlington, TX, USA. October 2001.
Pebesma EJ, de Jong K, Briggs D. (2007). Interactive Visualization of Uncertain Spatial
    and Spatio-temporal Data under Different Scenarios: An Air Quality Example. Interna-
    tional Journal of Geographical Information Science, 21(5), pp. 515-527.
Senaratne H, Gerharz L. (2011). An Assessment and Categorisation of Quantitative Uncer-
    tainty Visualisation Methods. The 14th AGILE International Conference on Geographic
    Information Science. 18.-21 April, Utrecht, Netherlands. Online available:
    http://plone.itc.nl/agile_old-/Conference/2011-utrecht/contents/pdf/posters/p_144.pdf.
    Accessed on 20 Sep 2011.
Van de Kassteele J, Velders GJM. (2006). Uncertainty Assessment of Local NO2 Concen-
    trations Derived from Error-in-Variable External Drift Kriging and its Relationship to
    the 2010 Air Quality Standard. Atmospheric Environment, 40(14), pp. 2583-2595.

<a id="p021-b005"></a>

<!-- p021-b005 -->
View publication stats
