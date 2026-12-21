---
id: "islam2024visualizing"
title: "Visualizing Uncertainty with Simulated Chromatic Aberration"
source_file: "The Art of Uncertain Topoplots/papers/studies/islam2024visualizing.pdf"
source_sha256: "2f56ef6afe508bb066929f08f5cab641a506e82dbf43a66c415117d3b98015ff"
extraction_format: 1
---

# Visualizing Uncertainty with Simulated Chromatic Aberration — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Journal of Perceptual Imaging R 7: 1–16, 2024.
                                                                            c Society for Imaging Science and Technology 2024

<a id="p001-b002"></a>

<!-- p001-b002 -->
Visualizing Uncertainty with Simulated Chromatic
                         Aberration

<a id="p001-b003"></a>

<!-- p001-b003 -->
Rashidul Islam and Stephen Brooks

<a id="p001-b004"></a>

<!-- p001-b004 -->
Dalhousie University, 6050 University Avenue, Halifax, B3H 1W5, Canada
                                                E-mail: sbrooks@cs.dal.ca

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract. The area of uncertainty visualization attempts to                 precise data collection may exceed its value. This cost can
determine the impact of alternative representations and evaluate            therefore impact both the accuracy and the completeness of
their effectiveness in decision-making. Uncertainties are often an          the obtained dataset.
integral part of data, and model predictions often contain a signiﬁcant
amount of uncertain information. In this study, we explore a novel               Subsequent modifications to the data collected may
idea for a visualization to present data uncertainty using simulated        include abstraction, scale changes, projections, dimension-
chromatic aberration (CA). To produce uncertain data to visualize,          ality reductions, and analog-to-digital conversions [2] as
we ﬁrst utilized existing machine learning models to generate               well as many types of errors resulting from modeling
predictive results using public health data. We then visualize              including machine learning. We refer to these as process
the data itself and the associated uncertainties with artiﬁcially           or modeling errors, and the potential for such errors is
spatially separated color channels, and the user perception of              ever present especially when data is subjected to a chain
this CA representation is evaluated in a comparative user study.            of multiple manipulations, each of which can contribute to
From quantitative analysis, it is observed that users are able to           compounding errors into the data.
identify targets with the CA method more accurately than the
comparator state-of-the-art approach. In addition, the speed of target           In a non-domain specific way, we might define error
identiﬁcation was signiﬁcantly faster in CA as compared to the              as the discrepancy between measurement and true value.
alternative, but the subjective preferences of users do not vary            However, it has been noted that a universally complete
signiﬁcantly between the two.                                               definition of data quality may be diﬃcult to define as the
Keywords: visualization, chromatic aberration, user study, uncer-           particular application area can be a factor [9]. Nevertheless, a
tainty                                                                      variety of common measures have been developed as a metric
c 2024 Society for Imaging Science and Technology.                          for reliability or confidence and used across many disciplines
[DOI: 10.2352/J.Percept.Imaging.2024.7.000403]                              [3].

<a id="p001-b006"></a>

<!-- p001-b006 -->
1. INTRODUCTION                                                                  Uncertainty visualization is an ongoing area of research
Data is an essential part of daily life, and many datasets have a           [39, 49] but a topic that many commercial practitioners avoid
degree of uncertainty either in known or unknown form. The                  due to the additional complexity that it introduces. However,
uncertainties in data can originate from diﬀerent sources,                  Greis et al. [18] explored game-like experimental tasks
and it is important to analyze and measure the amount of                    and compared representations that communicate diﬀerent
uncertainty in the data. The most commonly considered                       amounts of uncertainty information to the user, and results
aspect of uncertainty is measures of error, which can emerge                showed that participants did not favor representations with
from both data collection and processing of collected data                  no uncertainty as they valued the additional information.
[9]. However, a third source of error could be referred to as               Deitrick et al. [14] also studied whether uncertainty visual-
‘‘use error,’’ which is associated with the application of data             ization influences, or results in, diﬀerent decisions and found
[2].                                                                        through a human-subject experiment that it can be a factor.

<a id="p001-b007"></a>

<!-- p001-b007 -->
The first opportunity for error is at the data collection                   There are several traditional approaches to handling
phase, which is also often referred to as source error. Source              uncertainty, including error bars [3]; however, these can
errors can include errors in the data itself or even in                     often be diﬃcult to integrate directly into more general
the identification of the data. Missteps on the part of the                 visualizations [20]. In addition, there are various studies con-
data collector, time pressure constraints, diﬃcult ambient                  ducted for uncertainty representations; for example, textual
or environmental conditions, or inherent limitations in                     representation such as captions or tooltips [29], graphical
instruments used to collect the data are just some of the                   representations such as glyphs [29, 39], custom color palettes
contributing factors to source errors. But error can also be the            such as value-suppressing uncertainty palette (VSUP) [12],
result of compromises and tradeoﬀs since the cost of highly                 bivariate choropleth maps [35], and texture patterns [4]. But
                                                                            to our knowledge, no uncertainty representation has made
Received May 6, 2024; accepted for publication Aug. 9, 2024; published      use of chromatic aberration (CA).
online Sept. 25, 2024. Associate Editor: James A. Ferwerda.
                                                                                 Chromatic aberration is a well-known phenomenon of
2575-8144/2024/7/000403/16/$00.00                                           color distortion or alteration that is sometimes seen around
                                                                            high contrast edges of objects in photographs and can also

<a id="p001-b008"></a>

<!-- p001-b008 -->
J. Percept. Imaging                                                      1  August 2024

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p002-b002"></a>

<!-- p002-b002 -->
result from impaired vision. Since diﬀerent colors of light          quality, errors in data, or the accuracy of predictions. Given
refract to diﬀerent angles upon traveling through materials          that errors are inherent in many types of data, improper
with refractive indices [47], the resulting images may appear        or absent uncertainty representations can mislead decision-
to be distorted [24]. Since CA is an image quality problem,          making for data analysts. Prediction generation is becoming
most of the research concerning CA is conducted to fix the           increasingly important when using machine learning models
problem and improve image quality. On the other hand,                such as neural networks (multilayer perceptron [MLP],
uncertainty is the problem of data quality, and relevant             LSTM, and GRU) [40] for performance evaluation, ARIMA
research is most often conducted to reduce it to improve data        or PROPHET [16, 46] for time series analysis, and XGBoost
certainty. Our goal is neither to improve image quality nor          for epidemic predictions [34]. For example, a decision-
data quality; our aim is to utilize simulated and approximate        support tool [38] for medical centers and health-care services
chromatic aberration as a novel representation of uncertainty        has been proposed for influenza prediction and liver disease
visualization.                                                       predictive analysis [47]. All these works have been conducted
                                                                     without specific concern for uncertainty visualization.
     To evaluate this novel approach, we first collected
relevant data from well-known sources and generated                       Botchen et al. [4] focus on the uncertainty that occurs
uncertainty data from model predictions using machine                during data acquisition and utilize texture-based techniques
learning models. Uncertainties were then calculated from the         to visualize uncertainty in time-dependent 2D flow fields. In
resultant forecasts [16]. We then visualized the uncertainty         their system, the user can interactively manipulate aspects
in the data using CA as well as a recent state-of-the-art            of the system such as particle density, error influence, or
competing method, VSUP. We then conducted a con-                     dye injection to aﬀect the visualization of the uncertainty
trolled human–computer interaction experiment to evaluate            within the flow field. They cite several potential sources
whether our new visual representation was more beneficial            of uncertainty but focus on those resulting from data
than the existing approach.                                          acquisition. Their solution is to use semi-Lagrangian texture
                                                                     advection to show flow direction by streaklines and convey
     We chose to compare our method with VSUP [12]                   uncertainty by blurring these streaklines. However, unlike
as it is a recent and novel visualization technique that             our more abstract visualization approach, their solution is
emphasizes uncertainty over specific data values. By using           tailored to a specific problem, namely the representation of
color gradients, VSUP palettes help users focus on the range         flow fields.
and impact of uncertainty rather than on precise numerical
details. As with our method, VSUP is intended for situations              A common task in medical visualization is the parti-
in which understanding the variability and confidence in             tioning of images or volumetric data into salient regions
the data is essential for making well-informed decisions.            that correspond to a variety of structures, materials, or
We further chose VSUP as a comparator since they also                pathologies. Medical data collection often includes noise,
conducted a user study which showed that it oﬀers benefits           which is a source of data uncertainty. Quite often, the
over traditional bivariate mappings of uncertainty and value.        segmentation task employs sophisticated computational
This is due to the non-uniform budgeting of visual channels,         models, which can also introduce a second layer of model
which allows VSUP to make more eﬃcient use of the                    uncertainty. Lundstrom et al. [36] propose probabilistic
limited visual encoding space. Our own study will test for           transfer functions in order to assign material probabilities
improvements from our CA approach over VSUP itself.                  to model cases. This produces a distribution of materials
                                                                     at every 3D location, for which animation is used where
2. RELATED WORK                                                      each material is shown for a duration that is proportional
From a vision perspective, chromatic aberration leads to             to its probability. There are interesting ideas introduced in
various forms of color imperfections in the image. Koh et al.        this paper; however, this is also a specialized solution to
[30] presented a user study to observe the eﬀect of CA on            a particular problem. In addition, we did not pursue an
users’ judgment with lateral chromatic aberration for chart          animated solution due to the well-known issues of limited
reading in information visualization on display devices and          short-term memory and change blindness, which can be a
suggested some guidelines for designers to avoid such issues.        factor to consider for users [10].
Other work [5, 25] proposed image warping techniques to
resolve the problem. Real cameras have an aperture through                Finger et al. [15] describe two studies in which blended
which light falls on an image plane to register the image, but       icons were used to convey uncertainty regarding the identity
diﬀraction is an issue in this process. Therefore, [33] presents     of a radar contact as hostile or friendly. A classification study
a novel rendering system for defocus blur and lens eﬀects by         first showed that participants could sort, order, and rank
approximating optical aberrations. But our purpose is quite          icons from five sets intended to represent diﬀerent levels
diﬀerent from these prior works as we explore the use of             of uncertainty. Three icon sets were selected for further
an approximate and simulated CA as a means to represent              study in an experiment in which participants had to identify
uncertainty.                                                         the status of contacts as either hostile or friendly. Contacts
                                                                     and probabilistic estimates of their identities were depicted
     Uncertainty is an unavoidable part of data, and due to          on a simulated radar screen in one of three ways: with
the complexity it introduces, practitioners often avoid it in        degraded icons and probabilities, with non-degraded icons
their visualizations. The term uncertainty can refer to data         and probabilities, and with degraded icons only. Results

<a id="p002-b003"></a>

<!-- p002-b003 -->
J. Percept. Imaging                                               2                                 August 2024

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p003-b002"></a>

<!-- p003-b002 -->
showed that participants using displays with only degraded          work may explore how it might be eﬀectively incorporated
icons performed better on some measures than the other              into particular visualization designs, a topic that we will
tested conditions.                                                  revisit in future work.

<a id="p003-b003"></a>

<!-- p003-b003 -->
Kay et al. [29] present a novel mobile interface design             One approach of uncertainty visualization is to encode
and visualization of uncertainty for transit predictions on         data values and uncertainty values independently, using
mobile phones based on discrete outcomes. In a controlled           two visual attributes in a bivariate map. But these resulting
experiment, they found that quantile dot plots reduce the           bivariate maps can be diﬃcult to interpret, and the
variance of probabilistic estimates compared to density             discriminability of marks can be reduced due to the
plots and facilitate more confident estimation by end users         interference between visual channels. To address this issue,
in the context of real-time transit prediction scenarios.           Correll et al. [12] introduce VSUPs, and we highlight this
Other researchers [31, 35] investigated how data uncertainty        approach as it is the comparator approach of our user
visualized in maps might influence the process and outcomes         study. The VSUP allocates smaller color ranges of the visual
of spatial decision-making, especially when made under              channel to data when uncertainty is high and larger ranges
time pressure. According to researchers, the limitations of         when uncertainty is low. This allocation of visual variables
this research are that they did not consider the eﬀect of           promotes patterns of decision-making that make use of
stress along with time constraints and it was limited to a          uncertainty information, discouraging comparison of values
cartographic display.                                               in unreliable regions of the data and promoting comparison
                                                                    in regions of high certainty. In traditional approaches, the
     Bubble treemaps [17] combine the representation of             outputs for each combination of value and uncertainty might
treemaps with the quantitative encoding of bubble charts,           be represented as a 2D grid of colors whereas the VSUP
oﬀering a visualization method for hierarchical datasets            approach produces a grid of pie-shaped arcs, mapping data
with an element of uncertainty. It maintains the hierarchical       to a smaller set of colors for higher levels of uncertainty.
structure of data by representing nodes as bubbles within
hierarchically nested areas as represented and bounded by                However, the main limitation of VSUPs [12] results from
contoured lines. The size of the bubbles represents the             their key design decision to filter out higher uncertainty
magnitude of a particular measure, while the wiggles of the         values by grouping them altogether, which suppresses the
contours can indicate uncertainty. This method is designed          values for decision-making when uncertainties are high. Due
for exploring hierarchical structures and understanding how         to this elimination of uncertainty information, designers
uncertainty varies across diﬀerent levels of the hierarchy.         need to carefully consider whether this representation is
They present some interesting use cases but, unlike for             suitable for specific systems. Another limitation is that
example VSUP [12], do not evaluate its eﬀectiveness with a          both uncertainty and value are represented by color, and
user study. And while interesting and novel, it is worth noting     the perceptual challenges associated with color channels
that these bubble treemaps are a custom type of visualization       are well-known. The limited ability of users to distinguish
for a particular type of data, namely hierarchical data,            fine diﬀerences of hue means that users may struggle to
whereas our aim is to introduce a new basic visualization           match an array of hues that are simultaneously mapped to
element that may have applicability to a variety of visual          both value and uncertainty. This requires the concept of a
designs and data types.                                             limited ‘‘budget’’ of distinguishable colors. Given the limited
                                                                    budget of discernible hues, it necessitates that the data be
     We can also consider uncertainty handling in widely            quantized; due to this quantization, uncertainty visualization
used software packages such as ggdist [26], which is an             for continuous values is not possible.
R package that enhances data distribution visualization by
extending ggplot2 with specialized tools. This also extends         3. UNCERTAINTY DATA GENERATION
to tidybayes [21], which is an R package that integrates            We require data with uncertainty to proceed with our study.
Bayesian statistical methods and provides a set of functions        Although the novelty of this work does not lie in the chosen
that make it easier to interpret Bayesian inferences. The           method of data prediction, for clarity, we now discuss the
package tidybayes builds on top of (and re-exports) several         collected dataset, data manipulation and pre-processing, a
functions for visualizing uncertainty from its sister package       brief description of the predictive model, and the generation
ggdist [26]. One of these functions is to create curves to          of uncertainty from predicted data.
represent time series data, incorporating uncertainty bands
to show confidence intervals. This type of plot aims to             3.1 Data Collection
help users understand the variability and uncertainty for           We chose the Covid-19 dataset from the WHO-authorized
this type of data, providing a view of the range of possible        data repository, and we consolidated and validated the
values. However, as with our previous note regarding bubble         raw data before feeding it into several machine learning
treemaps, with the introduction of our approach, our initial        models [16, 47]. In particular, the date, location, new_cases,
aim is first to assess CA as a new basic visualization element      and total_cases are some of the useful attributes for our
that may have applicability to a variety of visual designs and      predictions. The full dataset includes hundreds of thousands
data types rather than focusing on any particular type of           of records for Covid data from more than 237 countries and
data such as time series or hierarchical data. Once we have         territories.
established CA’s potential as a basic visual element, further

<a id="p003-b004"></a>

<!-- p003-b004 -->
J. Percept. Imaging                                              3                                  August 2024

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p004-b002"></a>

<!-- p004-b002 -->
Figure 1. Essential architecture of an MLP network.

<a id="p004-b003"></a>

<!-- p004-b003 -->
The dataset is collected as an Excel file, which includes             Figure 2. Example of daily Covid forecasting for 200 days.
daily occurrences and/or counts of all properties. The total_*
fields such as total_cases and total_deaths are cumulative,              To train the model, we chose the top 100 most impacted
and so every day, that is updated from the previous day’s           countries (based on the number of new cases). Uncertainties
counts. If there is no value in a cell for a certain date for       were then calculated from the ranges of predicted values
a country, that cell would be empty; so that needed to be           for every time step (daily) during the specified 200 days of
handled during pre-processing. In practice, we used the             the forecasting period. Figure 2 shows the daily forecasting
average of the prior and subsequent values to fill in missing       of the number of new cases for the United States based
data points.                                                        on previous statistics. The black line on the left shows the
                                                                    actual occurrences, the red line towards the right shows
3.2 Predictive Models with Uncertainty                              the predicted number of cases, and the grayed background
A time series forecasting model comprises a sequence of data        surrounding the predicted line represents the ranges of
points captured, using time as an input parameter. It uses          model prediction. This means the model can predict a value
historical data to predict values for the next duration, for        between the lower and upper values for a particular day, and
instance, data for the next few weeks. Although we explored         that gray area represents the area of uncertainty.
prediction experiments with several machine learning and
statistical algorithms (MLP, CNN, LSTM, and ARIMA), for                  To map values and their variations onto display devices,
this visualization study, we used the results produced from         we first normalize the uncertainty. We scale the range of
an MLP, which is a class of feedforward artificial neural           variation in the data based on the maximum uncertainty in
networks [8].                                                       the data found in the country that exhibits the most uncer-
                                                                    tainty in its predictions. For this, we generate uncertainty
     An MLP is a neural network connecting multiple layers          data for each country, Ut , from the predictive results (the
in a directed graph, which means that the signal passes             range between lower bound Lt and higher bound Ht ) for each
through the nodes only in one direction. Figure 1 shows the         of 200 days, t:
essential architecture of an MLP network. It can be used
for time series forecasting by taking multiple observations                                     Ut = Lt −H t ,
at prior time steps, called lag observations, and using them
as input features and predicting one or more time steps             and we then sum the average uncertainty AC of each country
from those observations. The training dataset is therefore          C dividing by the number of days t:
a list of samples, where each sample has some number of
observations from days prior to the time being forecasted,                                      Ac = Ut .
and the forecast is the day in the sequence.                                                                 t

<a id="p004-b004"></a>

<!-- p004-b004 -->
The specific process we used for setting up and running        We then find the maximum average uncertainty from
the network is as follows. We first initialize a ‘‘Sequential’’     all countries, M, and then divide each country’s average
model from the Keras deep learning library [11], and a dense        uncertainty by that maximum to produce a normalized
layer is added to the model with 24 inputs and 500 nodes            average uncertainty for each country:
using the rectified linear activation function (relu). We then
add another dense layer with one output. We then compile                                          ˆ AC
the model with the mean square error loss function and the                                        Ac = .
Adam optimizer, fitting the model with the training dataset,
and then obtain the prediction output for each time step t                                               M
(per day). Finally, we calculate the ranges (lower bound Lt ,
mean Mt , and upper bound Ut ) of each prediction at time t.        Once we have the normalized form of uncertainty for every
                                                                    country, Aˆ c, we then map the normalized uncertainty to a
                                                                    radial displacement rc for each country C in our application
                                                                    with a scaling factor of 9 pixels, yielding radial displacements

<a id="p004-b005"></a>

<!-- p004-b005 -->
J. Percept. Imaging                                              4                                  August 2024

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p005-b002"></a>

<!-- p005-b002 -->
Figure 3. Underlying geometry of CA.

<a id="p005-b003"></a>

<!-- p005-b003 -->
of 0 to 9 pixels. For example, countries that have higher            Figure 4. CA representation on circles (top) and rectangles (bottom).
uncertainties might have normalized uncertainty values Aˆ c
such as 1, 0.9, and 0.8, which map to normalized radial              commonly available blending mode (such as the CSS mix-
displacements rc of 9, 8.1, and 6.4, respectively.                   blend-mode ‘‘darken’’) to blend all three circles. Using the
                                                                     normalized radial displacements rc calculated in Section 3.2,
     Our guiding principle for mapping the values is to be           we then draw the first chromatic circle C1 with color (R, 255,
as fair as possible to the competing method in our study             255) at a shifted location of
(VSUP), and so we mapped the data values themselves to
the eight color levels used in the pie-shaped VSUP color                                    (x, y + rc ),
map along the top. So although this constraint of VSUP is
somewhat arbitrary for our approach, we again normalized             the second chromatic circle C2 with color (255, G, 255) at a
the data values and then scaled up to a range suitable for
eight color levels. In the user study itself, we felt it more        shifted location of
important to be as fair and consistent as possible between
the two methods rather than express the absolute numerical                                  √
values.
                                                                                            +3             −1
4. DESIGN OF CA VISUALIZATION                                        x + rC × 2 , y + rC × 2 ,
Chromatic aberration occurs when light of diﬀerent wave-
lengths does not focus to the same convergent point because          and the third chromatic circle C3 with color (255, 255, B) at
light with shorter wavelengths refracts more than light with
longer wavelengths. Inspired by this phenomenon, we can              a shifted location of
consider a circle that represents the predicted number of new
cases for a country on a specific day. But since there is an                                √
associated uncertainty with each prediction, a single circle
will not be suﬃcient to represent the bivariate (number of                                  −3             +1
cases and uncertainty) distribution. Instead of a single circle,     x + rC × 2 , y + rC × 2 .
we use three circles with separated RGB color channels,
applying lateral shifts from the center of the circle by the         Using this approach, the resultant aberration is presented
amount of uncertainty, and blend them together in the center.        with the uncertainty for a country in Figure 4. The center
Figure 3 shows this geometric arrangement on a unit radius           area’s color represents the predicted number of new cases,
circle.                                                              and the color separated edges represent the amount of
                                                                     uncertainty in that prediction. In this way, each of the items
     To draw a circle representing uncertainty, we can draw          in the figure represents both the predicted value and the
three chromatic circles. We first set the center of the target       amount of uncertainties.
circle at (x, y) and let the radial oﬀset r represent the
uncertainty. This can be implemented using many available            5. USER STUDY DESIGN
visualization toolkits. For example, in the widely used D3           Uncertainty visualization presents a complex challenge
(d3js.org) library, this can be easily achieved with a               that requires careful design of user studies. Various study
                                                                     types include experimental, descriptive, observational, and
                                                                     within-/between-subject studies. Our research involved a
                                                                     within-subject comparative study evaluating uncertainty
                                                                     visualizations using metrics such as task time, error rate,
                                                                     and subjective assessments (NASA-TLX, System Usability

<a id="p005-b004"></a>

<!-- p005-b004 -->
J. Percept. Imaging                                               5                                            August 2024

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p006-b002"></a>

<!-- p006-b002 -->
Scale [SUS]). We aim to understand how well chromatic                       Figure 5. Possible flow of questionnaires for a participant.
aberration performs compared to the state-of-the-art VSUP
visualization in terms of accuracy, eﬃciency (user response         participant. We employed the balanced Latin squares method
times), and user preference. This helps in assessing how well       to counterbalance the presentation of components, ensuring
the visualization supports the intended tasks and identifying       that no two consecutive participants received the same order
any additional needs or requirements.                               and that each component was presented first to an equal
                                                                    number of participants (8 out of 32). This approach helps
5.1 Primary Study Components                                        mitigate learning eﬀects and ensures balanced emphasis
Beyond the initial testing, Component Questions and Post-           across components.
Session Questionnaires (PSQs) are the two main categories
of question for the participants. Component Questions               5.4 Study Procedure
requires the user to select visualization elements defined          The study session contained several stages that included a
by both the data value and the degree of uncertainty. As            color blindness test, introductions before starting a session,
already noted, VSUP is a recent and prominent technique             sessions for each of the core components, and Post-Session
for uncertainty visualization. In that paper, they used a           Questionnaires. In the following, we explain each of the
grid-chart representation, but in our study we broadened the        stages. Over the course of the interactive sessions, the
test cases somewhat using both a grid chart and a circle chart,     following data was collected:
which form the following core components of our study:
                                                                       • Answers to the questionnaire questions
   • CA + Circle: Chromatic aberration is applied on circles           • Videos (screen only)
      in a circle chart.                                               • Audio recordings of the session.

<a id="p006-b003"></a>

<!-- p006-b003 -->
• CA + Grid: Chromatic aberration is applied on squares               Timing information was also recorded to facilitate a
      in a grid chart.                                              comparison of the time requirements of each competing
                                                                    visualization approach.
   • VSUP + Circle: Uncertainties are presented using color
      with circular shapes.                                              Since the study was conducted online during Covid,
                                                                    an event was created through the online meeting platform
   • VSUP + Grid: Uncertainties are presented using color           MS Teams. When the participant logged in to the system,
      with square shapes.                                           the researcher greeted and welcomed the participant and
                                                                    exchanged formal greetings. If the participant faced any
     The two chart representations and two uncertainty              technical diﬃculty, then the researcher tried to help by any
visualizations are implemented in four diﬀerent components.         possible means. The researcher then briefed the participant
                                                                    about the steps he or she had to go through and explained
     The comparator method, VSUP, makes use of a grid               how he was going to conduct the session. Participants were
chart with its custom color set. To make the comparison             also asked if his/her system had a Firefox/Edge browser
fair, we have grouped our uncertainties into four levels since      installed, which is mandatory for the study. If not, he/she
VSUP also uses four levels of uncertainties. In our case,           would be requested to install it and the researcher might
we have quantized our CA data and made four equidistant             instruct further if they needed any help regarding the
values of uncertainties such as 33, 52, 71, and 90 to represent     installation of the browser. After this, the participant was
the chromatic aberration in both circles and rectangles. In         requested to open it and informed that the researcher would
addition, to fill the circles and rectangles of CA, we have         give two URLs for the session: (i) for the color blindness test
used the eight standard VSUP colors to make the evaluation          and (ii) for the questionnaire about the study.
consistent.
                                                                         To maintain similarity with the work of Correll et al.
5.2 Recruitment                                                     [12], a color blindness/vision test was first administered
We recruited 32 participants to ensure balanced represen-           to ensure participants were capable of discerning color
tation for all components. Most participants (97%) were             accurately. Specifically, we presented a set of Ishihara plates
undergraduate or graduate students with a background                [22] as a color blindness test, and participants were asked
in computer science or information and communication                to detect the embedded numbers. Participants who failed to
technology. To ensure accurate results, we conducted color          pass the color vision test were politely asked to withdraw
blindness tests and required participants to have a reliable        from the study.
Internet connection and a computer as the study was
conducted entirely online.                                               After the color blindness test was passed successfully,
                                                                    the researcher asked participants some basic questions,
5.3 Counterbalancing                                                which we thought might be relevant to their performance.
Many empirical evaluations of input devices or interaction          For instance, the following information was noted by the
techniques involve comparing a new device or technique              main researcher:
against alternatives. Our study used a within-subject design,
allowing each participant to test every component while
addressing potential learning eﬀects. Each component in-
cludes eight questions, presented in random order to each

<a id="p006-b004"></a>

<!-- p006-b004 -->
J. Percept. Imaging                                              6                                  August 2024

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p007-b002"></a>

<!-- p007-b002 -->
Figure 6. Sample Question. The number inside CA bubbles denotes the amount of uncertainty represented by those chromatic circles; e.g., CA = 71
refers to 71% uncertainty.

<a id="p007-b003"></a>

<!-- p007-b003 -->
• Educational (science, arts, etc.) background                    verbally to the participant along with the opportunity for the
                                                                     participant to ask any questions they may have had.
   • Professional background (IT, accountant, etc.)
                                                                          The order of the questionnaire was changed by counter-
   • Computer skills (basic, intermediate, expert)                   balancing for individual participants. And so, this could be
                                                                     one possible sequence for a particular user:
   • Mathematical and geometric knowledge
                                                                      1. Example of CA + Bubble
   • Visualization and computer graphics knowledge                    2. Questionnaire on CA + Bubble
                                                                      3. Example of VSUP + Bubble
   • Computer gaming skill                                            4. Questionnaire on VSUP + Bubble
                                                                      5. Example of CA + Grid
   • Measurement knowledge (inch, feet, pixel, etc.).                 6. Questionnaire on CA + Grid
                                                                      7. Example of VSUP + Grid
     After the pre-session discussion, there were two types           8. Questionnaire on VSUP + Grid.
of questions posed in our user study design: Component
Questions and PSQs. By Component Questions, we refer                      Then we asked them to answer the following two types
to the questions relevant to those four core components.             of additional questionnaires:
On the other hand, PSQs refer to the questions to obtain
user feedback from the experience of using the four core              9. Questions on SUS
components of the system. The PSQs include SUS questions             10. Questions on NASA-TLX.
and NASA-TLX Workload Scale questions.
                                                                     5.5 Component Questions
     If we consider A, B, C, and D as four components of the         We now present a sampling of questions that were presented
study, then Figure 5 shows a possible flow of the components         to the user, with additional explanatory information placed
that come one after another randomly during the session of           within them. Figs. 3 and 4 show example component
the participants as discussed in Section 5.3. It also shows that     questions for the CA + Circle and VSUP + Circle
PSQs appear at the completion of four modules.                       modules with the addition of explanatory markups for
                                                                     better understanding. We note that in the study session,
     At the beginning of every section, the bottom-right part        the markups were not shown since the primary researcher
of the user interface (UI) showed the session description.           clarified the underlying mechanism to the participants
The researcher described the features (chart, legend, how            and/or answered any question the participants had before
questions will be asked, etc.). After completion of the              and during the session. There are significant commonalities
explanation, the participant was asked to click the ‘‘Start’’        in the two figures. Both present the following:
button when ready. Once he or she pressed the ‘‘Start’’ button,
the questionnaire began immediately and questions were                  • The clickable chart in the left area
presented one at a time.                                                • A legend for both value and uncertainty in the top right
                                                                        • The question asked of the participant (select a value &
     When presented with a question, the user needed to
select a cell (bubble or rectangle) from the chart based on                uncertainty level) in the bottom right.
the provided Value and Uncertainty/CA combination. An
example question is shown in Figure 6. After a cell was
selected by the user, the next question appeared at the same
place until the eighth question of the section was reached. We
presented one example question prior to the questionnaire
of each section. In the actual sessions, it was also described

<a id="p007-b004"></a>

<!-- p007-b004 -->
J. Percept. Imaging                                               7                                 August 2024

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p008-b002"></a>

<!-- p008-b002 -->
Figure 7. CA+Circle questionnaire interface.

<a id="p008-b003"></a>

<!-- p008-b003 -->
Figure 8. VSUP+Circle questionnaire interface.

<a id="p008-b004"></a>

<!-- p008-b004 -->
Apart from the uncertainty method itself, the main point     from the circles of the circle chart rather than the squares of
of diﬀerence between Figures 7 and 8 is found in the legend.      the grid chart, the figures are very similar to Figs. 7 and 8.
The CA requires a composite legend, with colors shown for
value and levels of CA for uncertainty. The VSUP’s legend              Figures 11 and 12 show the PSQ interfaces for the NASA-
is more integrated since both value and uncertainty are           TLX Workload related questions and the SUS questions. We
mapped to a pie-shaped color map. Note, however, that the         separated both UIs in the figure where CA and VSUP occupy
top row of colors used for value in both CA and VSUP              the top and bottom, respectively. Since the mechanism
was intentionally made the same to facilitate comparison.         is the same for both CA+Circle and CA+Grid, they are
The VSUP legend is pie-shaped because data points with            grouped together and placed at the top of the UI in the
higher levels of uncertainty are mapped to fewer colors under     CA section. Similarly, VSUP+Circle and VSUP+Grid are
the assumption that higher uncertainty yields a reduced           grouped together for the same reason and placed at the
discrimination of values.                                         bottom in the VSUP section of the UI. For both CA and
                                                                  VSUP, we have shown the same question. For SUS, the
     Figures 9 and 10 show example component questions for        questions are in the scale range of 1 to 5, where 1 means
the CA+Grid and VSUP+Grid modules including the added             ‘‘Strongly Disagree’’ and 5 means ‘‘Strongly Agree’’ and the
explanatory markups for better legibility. We note that apart     rest of the scales 2, 3, and 4 carry in between weights based

<a id="p008-b005"></a>

<!-- p008-b005 -->
J. Percept. Imaging                                            8                                    August 2024

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p009-b002"></a>

<!-- p009-b002 -->
Figure 9. CA+Grid questionnaire interface.

<a id="p009-b003"></a>

<!-- p009-b003 -->
Figure 10. VSUP+Grid questionnaire interface.

<a id="p009-b004"></a>

<!-- p009-b004 -->
on their values whereas for NASA-TLX, it is on a scale of 1         maximum of 8 points for a component. Figure 13 graphically
(Very Low) to 21 (Very High).                                       shows the correct response scores for both the circle chart
                                                                    and the grid chart for all 32 participants, where higher scores
6. RESULTS AND NUMERICAL ANALYSIS                                   are better. As we will see in the subsequent analysis, when
We recorded several sources of data from the user study,            using chromatic aberration, users scored approximately 10%
which include (i) quantitative questionnaire results; (ii) time     better on average. We note that this is not uniformly so, as
utilization data for each component; (iii) SUS data for CA          there are a few instances of users performing better with
and VSUP; and (iv) NASA-TLX for CA and VSUP. We                     VSUP.
analyzed these data and present the results in the following
sections.                                                                We analyzed user performance (accuracy) with ANOVA
                                                                    for the four components and we subsequently used the t-test
6.1 Quantitative Questionnaire Results                              for two grouped (CA and VSUP) components. We first define
As we have four components (CA + Circle, CA + Grid,                 the null (Ho) and alternative hypotheses (Ha) as follows:
VSUP + Circle, VSUP + Grid), we collected the performance
data for each component separately. As previously stated,            Ho: µ1 = µ2 = µ3 = µ4 (user accuracy was equal for all
there were eight questions for each component and every                   components)
question carried 1 point. For answering correctly, the
participant gained 1 point and did not lose any points for           Ha: Not all means are equal (user accuracy was not equal for
incorrect answers. Our 32 participants could therefore gain a             all components).

<a id="p009-b005"></a>

<!-- p009-b005 -->
Specifically, these hypotheses are tested using an F-ratio
                                                                    for one-way ANOVA. We obtained the test results shown

<a id="p009-b006"></a>

<!-- p009-b006 -->
J. Percept. Imaging                                              9                                  August 2024

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p010-b002"></a>

<!-- p010-b002 -->
Figure 11. PSQ interface for SUS.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Figure 12. PSQ interface for NASA-TLX.

<a id="p010-b004"></a>

<!-- p010-b004 -->
Table I. Summary of ANOVA test results.                    hypothesis isrejected at the α = 0.05 significance level, and
                                                                   the user accuracy was not equal for all components.
Source  DoF Sum of squares Mean square F -stat p-value
                                                                        We then compare the combined CA and VSUP data
Between groups 3     19.588   6.529              3.850 0.0113      from the four components’ performance data by grouping
                     210.285                                       the two pairs CA = (CA+Circle and CA+Grid) and VSUP =
Within groups 124    229.873  1.696                                (VSUP+Circle and VSUP+Grid). The statistical summary of
                                                                   user accuracy performance is CA (mean = 5.938, SD = 1.105,
Total   127                                                        SEM = 0.195, N = 32) and VSUP (mean = 5.422,
                                                                   SD = 1.078, SEM = 0.191, N = 32). Here we define the null
in Table I for the significance level α = 0.05, and the            (Ho) and alternative hypotheses (Ha) as follows:
degrees of freedom are df 1 = 3 and df 2 = 124. Therefore,
the rejection region for this F-test is R = {F: F > 2.678}          Ho: µD = (µ1 − µ2) ≥ 0 (performance of CA is higher or
and the computed test statistic F equals 3.8499, which is                equal to the performance of VSUP)
not in the 95% region of acceptance: [−∞: 2.678]. Given
that F = 3.85 > Fc = 2.678, it is concluded that the null           Ha: µD = (µ1 − µ2) < 0 (performance of CA is less than
                                                                         the performance of VSUP).

<a id="p010-b005"></a>

<!-- p010-b005 -->
J. Percept. Imaging                                            10                                            August 2024

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p011-b002"></a>

<!-- p011-b002 -->
Figure 13. User accuracy scores for the circle chart (top) and the grid chart (bottom) when using chromatic aberration (blue) and value-suppressing
uncertainty palettes (orange). Higher scores are better.

<a id="p011-b003"></a>

<!-- p011-b003 -->
This corresponds to a left-tailed test, for which a          analysis, when using chromatic aberration, users were able
t-test for paired samples is used. Using a significance           to complete the tasks approximately 11% faster on average.
level of α = 0.05, the critical value for a left-tailed test      We also note anecdotally that some individuals have very
is tc = −1.696 and the rejection region for this left-tailed      diﬀerent response times with CA versus VSUP. In particular,
test is R = {t : t < −1.696}. The computed test statistic is      the chart exhibits some markedly longer VSUP response
3.61 and since it is observed that t = 3.61 ≥ tc = −1.696,        times for some users. However, the results are not uniform
it is concluded that the null hypothesis is not rejected. We      as there are some instances of users performing faster with
can say that the accuracy performance of CA quantitatively        VSUP.
surpassed the performance of VSUP.
                                                                       The statistical summary of the timing data is CA
     Our system also tracked the user response times for          (mean = 8.675, SD = 2.320, SEM = 0.410, N = 32) and
every component. Figure 14 graphically shows the user             VSUP (mean = 9.647, SD = 3.123, SEM = 0.552, N = 32),
response times for tasks completed for both the circle chart      where a shorter response duration is preferred. For user
and the grid chart for all 32 participants, where lower           response times, we define the null (Ho) and alternative
response times are better. As we will see in the subsequent       hypotheses (Ha) as follows:

<a id="p011-b004"></a>

<!-- p011-b004 -->
J. Percept. Imaging                                           11                                    August 2024

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p012-b002"></a>

<!-- p012-b002 -->
Figure 14. User response times for the circle chart (top) and the grid chart (bottom) when using chromatic aberration (blue) and value-suppressing uncertainty
palettes (orange). Lower response times are better.

<a id="p012-b003"></a>

<!-- p012-b003 -->
Ho: µD = (µ1 − µ2) ≤ 0 (CA response was equal to or                  6.2 Qualitative Results
      faster than VSUP response)                                      The SUS test provides a useful tool for measuring the
                                                                      usability of systems based on subjective user experience [6]. It
 Ha: µD = (µ1 − µ2) > 0 (CA response was slower than                  consists of a ten-item questionnaire with five scale responses
      VSUP response).                                                 from participants from Strongly Agree to Strongly Disagree,
                                                                      which classifies the ease of use of the system being tested.
     This corresponds to a right-tailed test, for which a             Figure 15 (top) graphically shows the average SUS scores for
t-test for paired samples is used. Again, using a significance        all ten questions:
level of α = 0.05, the critical value for a right-tailed test is
tc = 1.696 and the rejection region for this right-tailed test         1. I think that I would like to use this system frequently.
is R = {t : t > 1.696}. The computed test statistic is equal to        2. I found the system unnecessarily complex.
−2.656. Since it is observed that t = −2.656 ≤ tc = 1.696,             3. I thought the system was easy to use.
it is then concluded that the null hypothesis is not rejected.         4. I think that I would need the support of a technical
We can say that the response time performance of the CA
method was faster than the VSUP method.                                    person to be able to use this system.
                                                                       5. I found the various functions in this system were well

<a id="p012-b004"></a>

<!-- p012-b004 -->
integrated.

<a id="p012-b005"></a>

<!-- p012-b005 -->
J. Percept. Imaging                                               12                                August 2024

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p013-b002"></a>

<!-- p013-b002 -->
Figure 15. System Usability Scale (top) and NASA-TLX (bottom) scores recorded for chromatic aberration (blue) and value-suppressing uncertainty palettes
(orange).

<a id="p013-b003"></a>

<!-- p013-b003 -->
6. I thought there was too much inconsistency in this                   The statistical overview of the scores is CA
     system.                                                        (mean = 60.078, SD = 16.307, SEM = 2.883, N = 32)
                                                                    and VSUP (mean = 61.094, SD = 14.227, SEM = 2.515,
 7. I would imagine that most people would learn to use this        N = 32). The Shapiro–Wilk tests on both distributions
     system very quickly.                                           showed that they do not meet the normality test for CA
                                                                    (W(32) = 0.913, p = 0.013) and VSUP (W(32) = 0.889,
 8. I found the system very cumbersome to use.                      p = 0.003). We therefore used the Kruskal–Wallis test on
 9. I felt very confident using the system.                         the data, which is a non-parametric alternative to the paired
10. I needed to learn a lot of things before I could get going      t-test since the distributions are not normal. The purpose
                                                                    of the test is to assess whether the samples come from
     with this system.                                              populations with the same population median. We define
                                                                    the null (Ho) and alternative hypotheses (Ha) as follows:
     As can be seen from the chart, there is a general pattern
of consistency between the scores for the two methods of             Ho: The samples come from populations with equal
visualization with only minor variations, which is reflected              medians.
in the following analysis, which shows a lack of statistically
significant diﬀerence.                                               Ha: The samples come from populations with medians that
                                                                          are not all equal.
     We interpret the results by normalizing the scores to
produce a percentile ranking. By convention of SUS scoring,              Using a significance level of α = 0.05, and with the
based on Sauro [44], we converted SUS results to SUS scores         number of degrees of freedom equal to df = 2 − 1 = 1, the
by the following rules:                                             rejection region for this chi-square test is R = {χ2 : χ2 >
                                                                    3.841}. The computed test (H ) statistic is 0.146 and since
 1. For odd-numbered items: subtract 1 from the user                χ 2 = 0.146 ≤ 3.841, it is concluded that the null hypothesis
     response.                                                      is not rejected. This implies that although the subjective SUS
                                                                    scores of the two methods varied slightly in our experiment,
 2. For even-numbered items: subtract the user responses            the diﬀerences were not statistically significant as per the
     from 5. This scales all values from 0 to 4 (with 4 being       Kruskal–Wallis test at α = 0.05.
     the most positive response).

<a id="p013-b004"></a>

<!-- p013-b004 -->
3. Add the converted responses for each user and multiply
     that total by 2.5. This converts the range of possible
     values to a range from 0 to 100.

<a id="p013-b005"></a>

<!-- p013-b005 -->
J. Percept. Imaging                                             13                                  August 2024

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p014-b002"></a>

<!-- p014-b002 -->
Table II. Kruskal–Wallis test results of NASA-TLX.                    significant diﬀerences were found at α = 0.05 in the
                                                                                          subjective NASA-TLX test.
NASA-TLX             p                H                                   Result
                                                                                               Although participants did not oﬀer many verbal com-
Mental demand        0.6626           0.190                             Not rejected      ments, we note those that were made during the experiment.
                                                                        Not rejected      Participants (4, 21) commented that the ‘‘CA representation
Within groups        0.8038           0.062                             Not rejected      is deterministically diﬃcult,’’ but we also noted that in these
                                                                        Not rejected      cases, the comment was the opposite of their performance
Temporal demand      0.8932           0.018                             Not rejected      given that they performed better in CA than VSUP. It
                                                                        Not rejected      is noteworthy nonetheless. Some other participants (19,
Performance          0.0574           3.610                                               24) made a more nuanced comment, stating that ‘‘CA
                                                                                          representation is complex but gives more confidence to find
Effort               0.8038           0.062                                               target.’’ Another comment that was commonly expressed by
                                                                                          participants (14, 25, 31) is that ‘‘Colors are very close in VSUP
Mental frustration   0.6772           0.173                                               which made them puzzled to select target.’’

<a id="p014-b003"></a>

<!-- p014-b003 -->
TLX stands for Task Load Index and is a measure of                                   7. LIMITATIONS
perceived workload [37]. As with the SUS test, we have also                               There are several limitations of this work that we wish
collected the NASA-TLX data from our system. TLX uses                                     to highlight. Although we did not have a prerequisite for
increments of high, medium, and low for each point resulting                              participants to be university students, based on the responses
in 21 gradations on the scales. To compute the final scores,                              we received, most were from universities (undergraduate
we subtract 1 from the given rating in the range of 1–21 and                              and graduate students) with only a subset of the population
multiply by 5. Fig. 15 (bottom) graphically shows the average                             being working professionals. Based on this, one must be
TLX scores for all six questions. As can be seen from the                                 cautious not to generalize to significantly younger or older
chart, there is once again a general pattern of consistency                               demographics when considering issues such as fatigue. We
between the scores for the two methods of visualization with                              believe the prior VSUP study [12] also had participants with
only minor variations.                                                                    similar backgrounds.

<a id="p014-b004"></a>

<!-- p014-b004 -->
To begin the analysis of this data, we applied the                                        Related to the sample demographics, in order to
Shapiro–Wilk normality test at α = 0.05. We determine the                                 maintain coherence with the prior work of Correll et al.
test results as follows:                                                                  [12], and more generally, based on standard practice in such
                                                                                          experiments, users with color blindness did not participate
CA: mental demand (W = 0.906, p-value = 0.009), physical                                  in the experiment. However, with regard to color vision
                                                                                          impairment, a point of note is that although we did not
        demand (W = 0.914, p-value = 0.014), temporal                                     design or test the visualization for color blind support, when
                                                                                          compared with an alternative such as VSUP, which is purely
        demand (W = 0.948, p-value = 0.128), performance                                  based on very subtle diﬀerences of color, our approach at
                                                                                          least oﬀers a spatial encoding of the uncertainty information,
        (W = 0.948, p-value = 0.014), eﬀort (W = 0.942,                                   namely when the R, G, and B elements separate. The limited
                                                                                          discernible color palette of someone with limited color vision
        p-value = 0.085),             mental                            frustration       might be solely applied to the value, leaving uncertainty to be
                                                                                          encoded with spatial separation. We speculate that because
        (W = 0.916, p-value= 0.017).                                                      we are not trying to encode both uncertainty and the data
                                                                                          values into color, our method may be more adaptable for
VSUP: mental demand (W = 0.863, p-value = 0.001),                                         color impaired applications than VSUP, but this would need
    physical demand (W = 0.903, p-value = 0.007),                                         to be tested with further studies.
    temporal demand (W = 0.938, p-value = 0.067),
    performance (W = 0.887, p-value = 0.003), eﬀort                                            However, if one considers other visual impairments
    (W = 0.901, p-value = 0.006), mental frustration                                      such as myopia, presbyopia, or astigmatism, which aﬀect
    (W = 0.877, p-value = 0.002).                                                         the sharpness of the image, then other issues may come
                                                                                          into play such as fatigue, eye strain, or general eﬀectiveness.
     Other than temporal demand, none of the perceived                                    This also warrants further study. A general countermeasure
workload groups were found to be normal in distribution.                                  worth mentioning is providing some choice for users with
Hence, we again use the Kruskal–Wallis non-parametric                                     visual impairments, whether that be VSUP, CA, or CA with
test to evaluate the diﬀerences between the two methods                                   a limited color palette for value.
of uncertainty representation (CA and VSUP) for the
NASA-TLX ratings provided by the participants. We define                                       In addition, in the CA representation, one needs to be
the null (Ho) and alternative hypotheses (Ha) as follows:                                 careful so that chromatic objects and adjacent objects do not
                                                                                          overlap. An additional level of care must be applied in the
Ho: The samples come from populations with equal                                          case of implementing zooming based on the zoom scale of the
    medians.                                                                              visualization in order to keep them consistent. This relates

<a id="p014-b005"></a>

<!-- p014-b005 -->
Ha: The samples come from populations with medians that
    are not all equal.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Table II shows the summary of the test results at the
α = 0.05 significance level, with df = 1 and χ2 = 3.841.

<a id="p014-b007"></a>

<!-- p014-b007 -->
As shown in Table II, since none of the perceived
workload H values exceeded the χ2 values, no statistically

<a id="p014-b008"></a>

<!-- p014-b008 -->
J. Percept. Imaging                                                                   14                    August 2024

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p015-b002"></a>

<!-- p015-b002 -->
to the potential use of CA in geographic information system            It would also be interesting to explore the limits of
(GIS) applications, which we will return to in the following      CA in applications requiring choropleth maps and other
section. Another potential limitation is how CA may interact      GIS-related visualizations. Despite the spatial requirement
with other glyph shapes.                                          that the CA separation requires, a choropleth map might
                                                                  be possible using a buﬀer between each element to allow
     Lastly, although our approximation of CA is computa-         for some degree of chromatic aberration at the boundaries.
tionally inexpensive and very accessible for use in widely        Alternatively, the R, G, and B chromatic displacements for
used web-based visualizations, if one were to implement a         each element in the map might instead maintain the outer
more complex CA rendering method, then further study with         boundary shape as a maximum area. Then each R, G,
participants may be required. In particular, we note that in      and B displacement would need to shrink somewhat and
real-world chromatic aberration, chromatic blurring appears       move away from the center internally, within that original
continuously from the inner edge to the outer edge.               boundary of each map element. This may oﬀer a stronger
                                                                  overall Gestalt of the uncertainty in the map, but the tradeoﬀ
8. CONCLUSIONS AND FUTURE WORK                                    might be a tighter limit on how small individual elements
In this paper, we proposed a novel approach for uncertainty       could become.
visualization, namely chromatic aberration. We conducted
a within-subject comparative user study between the state-             Beyond GIS maps, one might speculate on the breadth
of-the-art alternative, VSUP, and our system to assess user       of applicability to other types of data, such as temporal data,
performance accuracy/error rate, task completion time, and        and other forms of visualization. With some graphs that
subjective assessment (with NASA-TLX and SUS). From               are defined by lines and curves, the CA would may need
the numerical analysis of the results, we see that the            to be adapted and applied locally along the line or curve,
user performance of CA is both statistically more accurate        rather than uniformly displacing the entire curve into three
(10%) and faster (11%) when compared to VSUP, whereas             renderings for R, G and B. Other graphs are primarily defined
in the subjective assessment, the two methods do not              with their silhouettes, such as violin charts, density charts,
vary significantly. Future studies could look at further          and ridgeline charts. And as with curve and line-based charts,
task-specific uses of CA, which might shed more light on          for these charts that provide most of their information along
the lack of statistical diﬀerences with regard to subjective      silhouettes, the CA would likely need to be applied locally
preference.                                                       along those boundary curves. Some other types of graphs,
                                                                  such as stream graphs, may often contain large flat areas of
     We noted that in real chromatic aberration, blurring         color and these might benefit from the overlay of an artificial
appears continuously from the inner edge to the outer edge.       texture prior to the local application of simulated CA. This
However, our simplified implementation allows us to reduce        might allow the CA to diﬀerentiate that texture locally based
the aberration to both double and/or single parameter(s),         on uncertainty. But given that our method has purposely
which facilitates the representation of uncertainty. It also      been designed for implementation in widely used online
allows one to implement the approach relatively easily using      visualization libraries, such as D3, it is our hope that other
standard and widely available graphical operations. However,      practitioners begin to experiment with possibilities that we
additional research could be conducted that examines              are as yet unable to anticipate.
more sophisticated chromatic aberration eﬀects. In addition,
further research could be carried out with more levels of         REFERENCES
uncertainties than were tested by Correll et al. [12].
                                                                   1 B. Auﬀarth, Machine Learning for Time-Series with Python (Packt
     Related to this, one might look more closely at the             Publishing, United Kingdom, 2021).
mapping of uncertainty to the scale of CA displacements.
Additional research would be required to determine the opti-       2 M. K. Beard, ‘‘Use error: The neglected error component,’’ Proc.
mal or minimal displacement required to convey uncertainty.          AUTO-CARTO 9 (Baltimore, MD, 1989), pp. 808–817.
More broadly speaking, as this is the first attempt at using
chromatic aberration for this novel purpose, there likely          3 G. Bonneau, H. Hege, C. Johnson, M. M. Oliveira, K. Potter, P.
remains significant scope to optimize and adapt its use with         Rheingans, and T. Schultz, ‘‘Overview and State-of-the-Art of Uncertainty
further refinements and ideas.                                       Visualization,’’ in Scientific Visualization. Mathematics and Visualization,
                                                                     edited by C. Hansen, M. Chen, C. Johnson, A. Kaufman, and H. Hagen
     Other possibilities include studying the use of CA              (Springer, London, 2014).
in animated and interactive visualizations, using CA for
contextual highlighting, and testing the eﬀectiveness of           4 R. P. Botchen, D. Weiskopf, and T. Ertl, ‘‘Texture-based visualization of
CA for use with more complex glyphs, as well as the                  uncertainty in flow fields,’’ Proc. IEEE Visualization (IEEE, Piscataway,
potential intersection between CA and known pre-attentive            NJ, 2005), pp. 647–654.
visual eﬀects. Another aspect that could be explored is
using CA with alternative data types such as categorical,          5 T. E. Boult and G. Wolberg, ‘‘Correcting chromatic aberrations using
hierarchical, and time series data, which might then relate          image warping,’’ Proc. IEEE Computer Society Conf. on Computer Vision
more specifically to other existing work such as bubble              and Pattern Recognition (IEEE, Piscataway, NJ, 1992), pp. 684–687.
treemaps [17], ggdist [26], and tidybayes [21].
                                                                   6 K. Brodlie, R. A. Osorio, and A. Lopes, ‘‘A review of uncertainty in
                                                                     data visualization,’’ Expanding the Frontiers of Visual Analytics and
                                                                     Visualization (Springer, Berlin, 2012), pp. 81–109.

<a id="p015-b003"></a>

<!-- p015-b003 -->
7 J. Brooke, ‘‘SUS: A quick and dirty usability scale,’’ in Usability Evaluation
                                                                     in Industry, edited by P. W. Jordan, B. Thomas, B. A. Weerdmeester, and
                                                                     A. L. McClelland (Taylor and Francis, London, 2014).

<a id="p015-b004"></a>

<!-- p015-b004 -->
8 J. Brownlee, ‘‘Deep learning models for time series forecasting,’’ Machine
                                                                     Learning Mastery (2018).

<a id="p015-b005"></a>

<!-- p015-b005 -->
J. Percept. Imaging                                           15                                    August 2024

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
Islam and Brooks: Visualizing uncertainty with simulated chromatic aberration

<a id="p016-b002"></a>

<!-- p016-b002 -->
9 B. Buttenfield and M. K. Beard, ‘‘Visualizing the quality of spatial             30 K. Koh, B. Kim, and J. Seo, ‘‘Eﬀect of lateral chromatic aberration for chart
                                                                                       reading in information visualization on display devices,’’ Advanced Visual
   information,’’ Proc. AUTO-CARTO 10 (Baltimore, MD, 1991), Vol. 6,                   Interfaces (ACM, New York, NY, 2014), pp. 289–292.

<a id="p016-b003"></a>

<!-- p016-b003 -->
pp. 423–427.                                                                     31 M. Korporaal, I. T. Ruginski, and S. I. Fabrikant, ‘‘Eﬀects of uncertainty
10 E. Cakmak, H. Schäfer, J. Buchmüller, J. Fuchs, T. Schreck, A. Jordan, and          visualization on map-based decision making under time pressure,’’
                                                                                       Human-Media Interaction (Frontiers Media SA, Lausanne, Switzerland,
   D. Keim, ‘‘MotionGlyphs: Visual abstraction of spatio-temporal networks             2020), Vol. 2.

<a id="p016-b004"></a>

<!-- p016-b004 -->
in collective animal behavior,’’ Comput. Graph. Forum 39, 63–75 (2020).          32 H. Lam, E. Bertini, P. Isenberg, C. Plaisant, and S. Carpendale, ‘‘Empiri-
11 F. Chollet, ‘‘Keras: Deep Learning for Humans’’. Available at https://githu         cal Studies in Information Visualization: Seven Scenarios,’’ IEEE Trans.
                                                                                       Vis. Comput. Graphics 18, 1520–1536 (2012).
   b.com/fchollet/keras (2015, accessed 2023).
12 M. Correll, D. Moritz, and J. Heer, ‘‘Value-suppressing uncertainty              33 S. Lee, E. Eisemann, and H.-P. Seidel, ‘‘Real-time lens blur eﬀects and
                                                                                       focus control,’’ ACM Trans. Graphics 29, 1–7 (2010).
   palettes,’’ Proc. CHI Conf. on Human Factors in Computing Systems (ACM,
                                                                                    34 J. Leo, E. Luhanga, and K. Michael, ‘‘Machine learning model for
   Montreal, Canada, 2018), pp. 1–11.                                                  imbalanced cholera dataset in Tanzania,’’ Sci. World J. 1–12 (Wiley,
13 M. Correll and M. Gleicher, ‘‘Error bars considered harmful: Exploring              Hoboken, NJ, 2019).

<a id="p016-b005"></a>

<!-- p016-b005 -->
alternate encodings for mean and error,’’ IEEE Trans. Vis. Comput.               35 L. R. Lucchesi and C. K. Wikle, ‘‘Visualizing uncertainty in areal data
                                                                                       with bivariate choropleth maps, map pixelation and glyph rotation,’’
   Graphics 20, 2142–2151 (2014).                                                      Statistics 6, 292–302 (2017).
14 S. Deitrick and R. Edsall, ‘‘The influence of uncertainty visualization
                                                                                    36 C. Lundstrom, P. Ljung, A. Persson, and A. Ynnerman, ‘‘Uncertainty
   on decision making: An empirical evaluation,’’ Progress in Spatial Data             visualization in medical volume rendering using probabilistic animation,’’
                                                                                       IEEE Trans. Vis. Comput. Graphics 13, 1648–1655 (2007).
   Handling (Springer, Berlin, Heidelberg, 2006), pp. 719–738.
15 R. Finger and A. M. Bisantz, ‘‘Utilizing graphical formats to convey             37 S. Mach, J. P. Gründling, F. Schmalfuß, and J. F. Krems, ‘‘How to
                                                                                       assess mental workload quick and easy at work: A method comparison,’’
   uncertainty in a decision-making task,’’ Theor. Issues Ergon. Sci. 3, 1–25          Advances in Intelligent Systems and Computing (Springer, United States,
                                                                                       2019), pp. 978–984.
   (2002).
16 E. Gecili, A. Ziady, and R. D. Szczesniak, ‘‘Forecasting COVID-19 con-           38 G. Miranda, J. Baetens, N. Bossuyt, O. Bruno, and B. Baets, ‘‘Real-time
                                                                                       prediction of influenza outbreaks in Belgium,’’ Epidemics (Elsevier,
   firmed cases, deaths and recoveries: Revisiting established time series             United Kingdom, 2019), 28.

<a id="p016-b006"></a>

<!-- p016-b006 -->
modeling through novel applications for the USA and Italy,’’ PLoS One            39 A. Pang, C. Wittenbrink, and S. Lodha, ‘‘Approaches to uncertainty
                                                                                       visualization,’’ Vis. Comput. 13, 370–390 (1997).
   16 (2021).
17 J. Görtler, C. Schulz, D. Weiskopf, and O. Deussen, ‘‘Bubble treemaps            40 M. Panja, T. Chakraborty, S. Nadim, I. Ghosh, U. Kumar, and N. Liu, ‘‘An
                                                                                       ensemble neural network approach to forecast Dengue outbreak based on
   for uncertainty visualization,’’ IEEE Trans. Vis. Comput. Graphics 24,              climatic condition,’’ Chaos, Solitons & Fractals 167 (2023).

<a id="p016-b007"></a>

<!-- p016-b007 -->
719–728 (2018).                                                                  41 M. Riveiro, ‘‘Evaluation of uncertainty visualization techniques for
18 M. Greis, P. Agroudy, H. Schuﬀ, T. Machulla, and A. Schmidt,                        information fusion,’’ Int’l. Conf. Information Fusion (IEEE, Piscataway,
                                                                                       NJ, 2007), pp. 1–8.
   ‘‘Decision-making under uncertainty: How the amount of presented
                                                                                    42 C. Satrio, W. Darmawan, B. Unrica Nadia, and N. Hanafiah, ‘‘Time series
   uncertainty influences user behavior,’’ Proc. Nordic Conf.on Human-                 analysis and forecasting of coronavirus disease in Indonesia using
                                                                                       ARIMA model and PROPHET,’’ Procedia Comput. Sci. 179, 524–532
   Computer Interaction (ACM, New York, NY, USA, 2016), pp. 1–4.                       (2021).
19 S. Greenberg and B. Buxton, ‘‘Usability evaluation considered harmful
                                                                                    43 J. Sauro and J. R. Lewis, ‘‘Quantifying the user experience: Practical
   (some of the time),’’ Proc. Conf. Human Factors in Computing Systems                statistics for user research,’’ 2nd ed. (Elsevier, Amsterdam, Netherlands,
                                                                                       2016).
   (CHI) (ACM, Florence, Italy, 2008), pp. 111–120.
20 H. Griethe and H. Schumann, ‘‘The visualization of uncertain data:               44 J. Sauro and J. Lewis, Quantifying the User Experience: Practical Statistics
                                                                                       for User Research (Morgan Kaufmann, Waltham, Massachusetts, 2012).
   Methods and problems,’’ Proc. SimVis (Institute for Operations Research
                                                                                    45 M. Schneider, M. McDowell, P. Guttorp, E. A. Steel, and N. Fleischhut,
   and the Management Sciences, Magdeburg, Germany, 2006), pp. 143–                    ‘‘Eﬀective uncertainty visualization for aftershock forecast maps,’’ Natural
                                                                                       Hazards and Earth System Sciences (European Geosciences Union,
   156.                                                                                Munich, Germany, 2022), Vol. 22, pp. 1499–1518.
21 W. Hadley, ‘‘Tidy data,’’ J. Stat. Softw. 59, 1–23 (2014).
22 L. H. Hardy, G. Rand, and M. C. Rittler, ‘‘Tests for detection and analysis      46 X. Song, J. Xiao, J. Deng, Q. Kang, Y. Zhang, and J. Xu, ‘‘Time series
                                                                                       analysis of influenza incidence in Chinese provinces from 2004 to 2011,’’
   of color blindness; An evaluation of the Ishihara test,’’ Arch Ophthal 4,           Medicine (Baltimore) 26, e3929 (2016).

<a id="p016-b008"></a>

<!-- p016-b008 -->
268–275 (1945).                                                                  47 M. Srivenkatesh, ‘‘Performance evolution of diﬀerent machine learning
23 B. Hanington and B. Martin, Universal Methods of Design (Rockport                   algorithms for prediction of liver disease,’’ Int. J. Innovative Technology
                                                                                       and Exploring Engineering 9, 2278–3075 (2019).
   Publishers, Beverly, MA, 2019).
24 J. Hullman, X. Qiao, M. Correll, A. Kale, and M. Kay, ‘‘In pursuit of            48 S. Weidman, ‘‘Deep learning from scratch: Building with python from
                                                                                       first principles’’, O’Reilly Media, 1st edition, Oct. 15, 2019.
   error: A survey of uncertainty visualization evaluation,’’ IEEE Trans. Vis.
                                                                                    49 C. M. Wittenbrink, A. T. Pang, and S. K. Lodha, ‘‘Glyphs for visualizing
   Comput. Graphics 25, 903–913 (2019).                                                uncertainty in vector fields,’’ IEEE Trans. Vis. Comput. Graphics 2,
25 M. K. Johnson and H. Farid, ‘‘Exposing digital forgeries through                    266–279 (1996).

<a id="p016-b009"></a>

<!-- p016-b009 -->
chromatic aberration,’’ Proc. Multimedia and Security (ACM, New York,            50 H. S. Yoo, ‘‘Color illusions on liquid crystal displays and design guidelines
                                                                                       for information visualization,’’ Master of Science, Virginia Tech, http://hd
   NY, USA, 2006), pp. 48–55.                                                          l.handle.net/10919/36372, December, 7, 2007).
26 M. Kay, ‘‘ggdist: Visualizations of distributions and uncertainty in the

<a id="p016-b010"></a>

<!-- p016-b010 -->
grammar of graphics,’’ IEEE Trans. Vis. Comput. Graphics 30, 414–424

<a id="p016-b011"></a>

<!-- p016-b011 -->
(2024).
27 G. Keppel, Design and Analysis: A Researcher’s Handbook, 4th ed. (Upper

<a id="p016-b012"></a>

<!-- p016-b012 -->
Saddle River, NJ, 2004).
28 A. Kamal, P. Dhakal, A. Y. Javaid, V. K. Devabhaktuni, D. Kaur,

<a id="p016-b013"></a>

<!-- p016-b013 -->
J. Zaientz, and R. Marinier, ‘‘Recent advances and challenges in

<a id="p016-b014"></a>

<!-- p016-b014 -->
uncertainty visualization: A survey,’’ J. Vis. 24, 1–30 (2021).
29 M. Kay, T. Kola, J. R. Hullman, and S. A. Munson, ‘‘When (ish) is my bus?:

<a id="p016-b015"></a>

<!-- p016-b015 -->
User-centered visualizations of uncertainty in everyday, mobile predictive

<a id="p016-b016"></a>

<!-- p016-b016 -->
systems,’’ Proc. CHI Conf. on Human Factors in Computing Systems (ACM,

<a id="p016-b017"></a>

<!-- p016-b017 -->
New York, NY, 2016), pp. 5092–5103.

<a id="p016-b018"></a>

<!-- p016-b018 -->
J. Percept. Imaging                                                             16                  August 2024
