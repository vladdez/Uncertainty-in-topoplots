---
id: "kraus2020assessing"
title: "kraus2020assessing"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/excluded/kraus2020assessing.pdf"
source_sha256: "9af15d97577b69f199d69d746c7633273947ef48dbe5096e20e4d923b4b4663a"
extraction_format: 1
---

# kraus2020assessing — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Assessing 2D and 3D Heatmaps for Comparative Analysis:
                            An Empirical Study

<a id="p001-b002"></a>

<!-- p001-b002 -->
Matthias Kraus              Katrin Angerbauer                                                   Juri Buchmüller
University of Konstanz        University of Stuttgart                                           University of Konstanz
matthias.kraus@uni.kn     katrin.angerbauer@visus.uni-                                         juri.buchmueller@uni.kn

<a id="p001-b003"></a>

<!-- p001-b003 -->
stuttgart.de

<a id="p001-b004"></a>

<!-- p001-b004 -->
Daniel Schweitzer         Daniel A. Keim                                                         Michael Sedlmair
 University of Konstanz   University of Konstanz                                                   University of Stuttgart
daniel.schweitzer@uni.kn                                                                       michael.sedlmair@visus.uni-
                           daniel.keim@uni.kn
                                                                                                         stuttgart.de

<a id="p001-b005"></a>

<!-- p001-b005 -->
Johannes Fuchs
                          University of Konstanz
                          johannes.fuchs@uni.kn

<a id="p001-b006"></a>

<!-- p001-b006 -->
ABSTRACT                                                                                       INTRODUCTION
Heatmaps are a popular visualization technique that encode                                     Heatmaps are omnipresent in information visualization. They
2D density distributions using color or brightness. Experi-                                    are frequently used not only as a basic module for novel ap-
mental studies have shown though that both of these visual                                     plications and visualization designs [52, 51, 60], but also as
variables are inaccurate when reading and comparing numeric                                    a tool for presenting research results [42, 12, 59]. Heatmaps
data values. A potential remedy might be to use 3D heatmaps                                    allow the analyst to quickly grasp a 2D distribution because
by introducing height as a third dimension to encode the data.                                 of their capability to facilitate intuitive encoding of values by
Encoding abstract data in 3D, however, poses many problems,                                    color in a 2D grid. The technique is also frequently deployed
too. To better understand this tradeoff, we conducted an em-                                   for comparison tasks, for example, to convey a temporal pro-
pirical study (N = 48) to evaluate the user performance of 2D                                  gression of 2D distributions. When heatmaps are used in a
and 3D heatmaps for comparative analysis tasks. We test our                                    visual analytics pipeline to display intermediate results, vi-
conditions on a conventional 2D screen, but also in a virtual                                  sualizations have to be compared with visualizations from
reality environment to allow for real stereoscopic vision. Our                                 previous analysis steps to evaluate the improvement caused by
main results show that 3D heatmaps are superior in terms                                       parameter changes. Side-by-side comparisons of 2D distribu-
of error rate when reading and comparing single data items.                                    tions are also frequent tasks. For instance, Schreck et al. [52]
However, for overview tasks, the well-established 2D heatmap                                   deployed heatmap visualizations to compare distributions of
performs better.                                                                               different properties in Kohonen maps. In their application, the
                                                                                               analyst can quickly identify attributes for which their neural
Author Keywords                                                                                network is optimized for. Besides, there are many examples
virtual reality; visual analytics; heatmaps                                                    in literature in which pre-post comparisons are presented. For
                                                                                               instance, when two heatmaps are compared, one of which
CCS Concepts                                                                                   depicts values in their original form, and a second depicts the
•Human-centered computing → Heat maps; Virtual real-                                           distribution after applying a change [18, 61, 43].
ity;
                                                                                               However, when comparing multiple heatmaps with each other,
 Permission to make digital or hard copies of all or part of this work for personal or         several issues emerge. In juxtapositioned comparisons, the
 classroom use is granted without fee provided that copies are not made or distributed         analyst must locate a speciﬁc location in multiple heatmaps in
 for proﬁt or commercial advantage and that copies bear this notice and the full citation      order to compare individual values. This leads to a high cogni-
 on the ﬁrst page. Copyrights for components of this work owned by others than the             tive load and a high potential error rate. Supportive methods
 author(s) must be honored. Abstracting with credit is permitted. To copy otherwise, or        like linking and brushing can alleviate this problem but might
 republish, to post on servers or to redistribute to lists, requires prior speciﬁc permission  lead to additional issues, such as a perceptual distortion of val-
 and/or a fee. Request permissions from permissions@acm.org.                                   ues close to the highlight. Alternatively, multiple distributions
 CHI’20, April 25–30, 2020, Honolulu, HI, USA                                                  could be joined into a single aggregation visualization, such
© 2020 Copyright held by the owner/author(s). Publication rights licensed to ACM.              as a difference map. Aggregations like this facilitate various
 ISBN 978-1-4503-6708-0/20/04. . . $15.00                                                      tasks, such as offset extraction, but make others impossible
DOI: https://doi.org/10.1145/3313831.3376675                                                   (e.g., exact value extraction).

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
To overcome problems of juxtapositioned comparisons, one          comparing the performance of 2D and 3D heatmaps for com-
could extend the 2D heatmap by a third dimension, double en-      parison tasks in virtual and conventional screen environments.
coding value by color and height. The resulting 3D heatmaps
could then be superpositioned for comparison. This might          RELATED WORK
facilitate local referencing in multiple 2D distributions and     In the following, we will ﬁrst provide a brief overview of
thus reduce the overall cognitive load without juxtapositioning   where and how heatmaps were used in previous works. Next,
while preserving all information of each distribution.            we will summarize motives for deploying virtual reality as a
                                                                  medium for the observation of visualizations. Subsequently,
To date, however, a vast amount of work in the InfoVis domain     we survey several existing approaches to comparative visual-
has pointed against the use of 3D for abstract data. 3D is        izations, with a focus on heatmaps.
accompanied by fundamental issues such as occlusion [26],
perceptual distortion [45], and the absence of a common base-     Heatmap Visualizations
line [47]. After due deliberation, however, we believe that       Heatmaps are a well-known technique to visualize continuous
there are good reasons why the applicability and usefulness of    data. Their applicability and usefulness has been demonstrated
3D heatmaps should be further investigated. Reason one are        in various domains, for example, in medicine for volume sur-
the shortcomings of traditional 2D heatmaps for comparative       face visualizations [55], in geography for temperature visu-
analysis, as described above. Reason two are new display          alizations [15] or even for abstract trajectory analysis [52].
technologies like Virtual and Augmented Reality (VR/AR)           Often, heatmaps are used for the presentation of 2D distri-
that are becoming more widespread and will necessitate us to      butions, which are the result of statistic evaluations [36, 16].
think about proper data representations within them. It is not    They are also frequently deployed for lining up and comparing
clear yet, in how far drawbacks of 3D data representations will   two or more results, such as different experimental conditions
persist in such environments, or if they might be reduced or      or pre-post comparisons [52, 35, 49]. For the comparative
even balanced out in comparison to conventional screen-based      analysis of 2D heatmaps, there is a large number of different
visualizations. Properties unique to VR approaches such as        techniques for merging two or more heatmaps into a blended
available degrees of freedom, cognitive immersion, or inter-      view of them. For instance, Jo et al. [34] present various ap-
action possibilities have been identiﬁed as beneﬁcial in many     proaches to visualizing two density maps in one visualization
use cases. Among others, related research revealed beneﬁts of     using different blending techniques.
VR in terms of improved spatial memory [38], learning perfor-     Three-dimensional heatmaps, also referred to as heightmaps,
mance [50], spatial understanding [14], the understanding of      extend 2D heatmap visualizations by double-encoding the
geometric models [62], and collaboration aspects [17]. Advan-     “heat” by a position as well (i.e., height). Of course, color can
tages of using VR to observe established visualizations could     be replaced entirely or used to encode an additional attribute.
be demonstrated in several cases, for example for scatterplots    Most commonly, heightmaps are associated with geographic
[3], graph visualizations [20], and ﬂow visualizations [23].      visualizations such as OpenSpace [41] or Google Earth [25]
                                                                  in which landscape elevations are mapped to height. However,
Towards better understanding of this new design space, we         3D heatmaps have also been deployed in a variety of visual-
present a prototype for the interactive exploration of data dis-  izations for more abstract data, such as in sound analysis for
tributions with 3D heatmaps. In addition to standard func-        frequency visualizations [51] or in medicine for the analysis of
tionality for exploratory analysis, our prototype speciﬁcally     vascular movements [60]. Büschel et al. [10] used heightmaps
supports comparative analysis tasks on multiple heatmaps. To      to investigate spatial interaction in AR environments on 3D
do so, we employ a novel interaction metaphor, where users        data visualizations. Tory et al. [56] present an empirical study
can shift stacked heatmaps into each other for spatial and nu-    for a search and value extraction task on scatterplots and 3D
merical comparison. In a quantitative user study we focus on      data landscapes. For the investigated task, the point-based
the prototype’s capabilities for comparative analysis and com-    spatialization was superior compared to the 3D heatmap-like
pare our visualization approach of stacked 3D heatmaps with       representation. Our work adds to the line of work of empiri-
the conventional approach of juxtapositioned 2D heatmaps.         cally studying heatmaps, by focusing on the aspects of 2D vs.
Based on a literature review, we identiﬁed the most common        3D heatmaps and the impact of stereoscopic perception and
types of tasks in comparative heatmap analysis, including         immersion on performance.
Lookup-Tasks, Locate-Tasks, and Overview-Tasks. In addition
to comparing the two different visualizations, we also tested     3D Visualizations and Virtual Reality
the type of Medium in our experiment. Half of the participants    In general, 3D visualizations are not the preferred solution for
conducted the study on a conventional monitor screen, the         abstract data as they are accompanied by ﬂaws like occlusion
other half in a virtual reality environment, additionally allow-  and perceptual distortion [39]. Sedlmair et al. [53] compared
ing us to assess the impact of VR on the analytic performance     the performance of 2D and 3D scatterplots for cluster veriﬁca-
of users.                                                         tion tasks on dimensionality reduced data and, based on their
                                                                  results, strongly advise against using 3D visualizations for this
In summary, we make the following two main contributions:         task. However, in the recent past, virtual reality devices, such
(i) we present a 3D heatmap prototype in VR that supports the     as Oculus Rift or HTC Vive, have gained attention in the ﬁeld
comparative analysis of multiple distributions, and (ii) based    of information visualization. Dwyer et al. coined the term
on this prototype, we present the results of an empirical study   ‘Immersive Analytics’ by deﬁning it as “the use of engaging,

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
embodied analysis tools to support data understanding and            of 3D representations. In the following section we will then
decision making” [19]. In their book, Marriott et al. [37] pro-      focus on evaluating one aspect of the prototype in more detail:
vide a collection of papers that characterize this research area.    its capabilities for comparative analysis.
Among others, they point out that immersive analytics can be
an opportunity for decision making and knowledge generation          Design Considerations
even for abstract data. The deployment of virtual reality en-        In 3D heatmaps, the third dimension can be used to double
vironments for 3D visualizations has proven advantageous in          encode the value by color and height. This strengthens the
some cases [27, 62, 48]. According to Donalek et al. [17],           encoding since the value is additionally encoded by the more
improved depth perception in VR leads to a better overall per-       powerful visual variable “size” [4]. However, this comes at
ception of the datascape geometry and a better understanding         a price: drawbacks caused by the nature of 3D visualizations
of the data in graph visualizations. Similarly, Erra et al. [20]     such as occlusion and perceptual distortion appear on the
found a beneﬁcial effect of VR on graph exploration tasks.           scene. Previous research has demonstrated a potential beneﬁt
Etemadpour et al. [21] conducted several studies comparing           of VR in various immersive analytics use cases such as im-
stereoscopic visualizations to projection-based ones. They           proved spatial memory, more natural interaction capabilities,
found that surface-based visual encoding beneﬁts more from a         and better depth perception [17, 27, 62]. In order to com-
VR setting than point-based renderings.                              pensate for disadvantages caused by the three-dimensionality
We add to this line of research by assessing design factors          of the visualization, we deploy the visualization in a virtual
that have not been studied so far. For comparative tasks, su-        reality environment. Concerning comparative tasks, the three-
perpositioned 3D heatmaps could pose a beneﬁt compared to            dimensional visualization has the advantage that superposi-
conventional juxtapositioned heatmaps when inspected in VR.          tioning is possible. This could ease spatial referencing and
                                                                     reduce the mental workload compared to juxtapositioned 2D
Comparative Visualizations                                           visualizations. To follow up on this presumption, we strive
The comparison of two or more data sets is a frequent task in        to evaluate the performance of 3D heatmap visualizations for
visual analysis. Hence, a vast amount of different visualiza-        comparative analysis tasks in virtual reality environments. We
tion techniques and approaches exist for comparing several           assume that the three-dimensional visualization, in combina-
visualizations. Most commonly applied are side-by-side visu-         tion with stereoscopic vision, could be advantageous for such
alizations [52, 33]. With this approach, the observer has to ﬁnd     tasks. Therefore, we developed a prototype that provides a
the same position in each visualization, which can be a tedious      platform for 3D heatmap visualizations and the associated
and inaccurate task. Linking and brushing can be deployed            functionality for explorative analysis. In the following, we
to ease this process. For time-series comparisons, Gleicher          present the three most important design considerations for our
et al. [24] presented several strategies. Besides juxtaposition      prototype:
and superposition, the signals can be merged by calculating a
difference signal and displaying it instead. However, each of        1. To facilitate an interactive visual exploration workﬂow,
the named strategies has its beneﬁts and drawbacks. Alabi et         we follow Shneiderman’s well-established “information seek-
al. [1] surveyed various techniques to compare surface visual-       ing mantra” [54]: overview ﬁrst, zoom and ﬁlter, and details
izations. Among others, they listed the usage of transparency        on demand. A 3D heatmap visualization is used as a base
in combination with overlapping surfaces, the partitioning of        visualization that provides the user with an overview of the
the surfaces into slices aligned in alternating order, and the uti-  distribution. The visualization environment must supply the
lization of semi-opaque textures. Multiple coordinated views         functionality to adapt the visual encoding (color coding) and
can be used to look at one data set from different perspectives.     the representation of data (sampling rate, normalization). Fur-
This design consists of different windows in which different         thermore, it must provide the functionality to enlarge areas
projections or visualizations of the same data entity are dis-       of interest (zoom) and to ﬁlter data. It must also provide the
played [32, 40, 8]. For comparative analysis, any comparison         functionality to extract exact value information for points of
technique can be used separately in each coordinated view.           interest.

<a id="p003-b002"></a>

<!-- p003-b002 -->
In our work, we add to this strain of research by assessing          2. The prototype must provide the functionality to display mul-
the performance of superpositioned 3D heatmaps for typical           tiple visualizations simultaneously, thus enabling comparative
comparative tasks. Moreover, we assess the impact of immer-          analysis tasks. We decided to align the 3D heatmaps horizon-
sion on user performance by deploying the compared types of          tally in order to obtain a common plane of reference and, at
visualization on a conventional screen and in a virtual reality      the same time, provide the metaphor of natural landscapes.
environment.                                                         Individual layers of heatmaps should be movable only in the
                                                                     vertical direction, preserving spatial referencing. Shifting
PROTOTYPE DESCRIPTION                                                could help users to identify connected surfaces and partially
In this section, we will ﬁrst discuss some general design con-       overcome problems associated with occlusion. For instance,
siderations for visualizing 3D heatmaps in VR, and how we            one heatmap can be shifted through the other until its surface
implemented them in our prototype. Subsequently, we will             pierces through the surface of the other at a speciﬁc location
focus on comparing heatmap visualizations and explore the            of interest. The extent of the required shift then indicates the
possible advantages of 3D and VR. Finally, we will investigate       offset of values at the given location.
how the interactive embedding of 2D visualizations in the 3D
design space can help the user to overcome the disadvantages         3. Although 3D visualizations have several disadvantages, they
                                                                     also offer new design possibilities and metaphors. In order to

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
take advantage of 2D visualizations, the visualization design              Figure 2. Stacked 3D heatmaps for comparative tasks. In this example,
space should not be limited to 3D. Users should be able to                 one heatmap (blue) shows the frequency of arrests at any location in a
seamlessly transition data visualized in the 3D representation             district of Baltimore. The second heatmap (red) depicts locations where
into 2D projections of the same data. The user must be able to             crimes were reported by victims. The analyst can select any location on
create 2D aggregations from the 3D representation and display              the map to get detailed information about that location (pillars).
them in the visualization environment in order to overcome
drawbacks associated with 3D visualizations.                               Stacked 3D heatmaps in VR naturally lean themselves towards
                                                                           interaction techniques that allow intuitive comparisons of two
Prototype: Base Visualization                                              or more heatmaps. Instead of coordinating attention between
The visualization environment was developed using the gam-                 several visualizations, as it is the case with small multiple
ing engine Unity3D [57] and consists of a 5m×5m room with                  visualizations, we propose to vertically shift heatmaps into
a table in the center, surrounded by white walls. The 3D                   each other. In doing so, values can be compared along the
heatmap visualization is placed on top of the table and framed             vertical axis through a speciﬁc point of interest. Figure 2
by axes at each corner. The visualization can be inspected                 depicts two horizontally aligned heatmaps stacked on top of
through an HTC Vive Pro [31] head-mounted display (HMD)                    each other. For optimal visual differentiation, each displayed
by walking around the table.                                               3D heatmap should have a distinct color scale. Each value in
                                                                           the heatmaps is double encoded by value and height, where
Figure 1. The user can interactively change the color encoding (left).     color and height can be used to compare values within the
Data ranges can be selected and applied as a ﬁlter to zoom the visualiza-  same heatmap, and height can be used for efﬁciently compare
tion to the selected data range (right).                                   values of two heatmaps. The user can shift the heatmaps
                                                                           interactively along the vertical axis. Shifting one heatmap
As depicted in Figure 1 (top), the visual encoding can be                  relative to another eases the detection of coherence between
adapted interactively. The user can change the coloring of                 them when peaks of one heatmap appear and rise through the
the heatmap, emphasizing certain data ranges. Further, it is               other (see Figure 3). For exact value comparison, heatmaps
possible to select data ranges in the heatmap by hovering over             can be snapped in with aligning axes to establish a common
an arbitrary axis and zoom into the selected data range (see               baseline for the visualizations.
Figure 1, bottom). Details on certain locations can be obtained
by clicking on it, which opens an information pop-up.                      Figure 3. Superimposed heatmaps, one encoding arrests and the other
                                                                           reported crimes. Meshing (left) or transparency (right) can be used to
Comparison of Multiple Heatmaps                                            overcome occlusion. The geo-map layer can be used as a cutting plane
Comparing two visualizations to ﬁnd correlations or other co-              to serve as a common plane of reference for shifted peaks or to cover
herences is a frequent task [24]. While conceivable, directly              distracting parts of the visualization (left).
comparing two heatmaps with one using color and the other
using opacity to encode the values is perceptually extremely               Besides shifting the heatmaps and the base map arbitrarily,
challenging and not feasible in practice. Thus, in traditional             the prototype provides further parameterization options: As
visualization environments, side-by-side or selective, conﬁned             shown in Figure 3, a base geo-map can provide further spatial
comparisons are state of the art. Another option is to merge               reference (left), and the appearance of the heatmap itself can
the data sets of both visualizations, which are to be compared             be customized to display a meshed surface (left) or a semi-
into a new visualization, e.g., by creating difference maps or             transparent surface (right). As these representations allow
aggregated views. Juxtapositioned small multiples increase                 users to look through surfaces, the user gets the possibility to
the cognitive load in comparative tasks since the user has to              see how strongly the values of the different heatmaps correlate
coordinate his or her attention between two or more different              in certain areas. The color maps can be adjusted interactively.
visualizations. I.e., a particular location in one heatmap has
to be located in a second heatmap in order to compare the
values. Aggregated visualizations that simultaneously encode
information of two or more distributions often lack crucial
information. For instance, when creating a difference map of
two heatmaps, only the value offset is displayed, whereas the
absolute level of values disappears. Of course, these views can
be displayed additionally to juxtapositioned small multiples,
but this further increases the overall mental workload. Inter-
action methods, such as linking and brushing, can reduce the
mental effort, but the fundamental challenges remain.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
For better readability and comparability, a user can interac-                 Figure 5. Heatmap visualizations. In the 2D condition (left), two 2D
tively place labels anywhere on the map to compare values of                  heatmaps represent the distributions to be compared (left, top). Addi-
one or more different points between all displayed heatmaps                   tionally, two aggregated heatmaps show combinations of both distribu-
(see Figure 2, labels A and B). The pink lines perpendicular to               tions (left, bottom). In the 3D condition (right), two 3D heatmaps are
the map support the comparison as visual cues, pointing out                   superpositioned on top of a cube. Each of them has a uniform color for
the selected position on all layers.                                          visual distinction.

<a id="p005-b002"></a>

<!-- p005-b002 -->
Transformation & Projection from 3D to 2D                                     compared. Each of the bottom two heatmaps is an aggregation
Three-dimensional visualizations can have some disadvan-                      of the upper two distributions. The ﬁrst one (bottom left) is a
tages in visual analytics tasks. For example, occlusion and                   difference map (values of heatmap A minus values of heatmap
perspective distortion can occur. To overcome problems aris-                  B), and the second one (bottom right) displays the sum of the
ing from 3D visualizations, we integrated the possibility to                  values of both heatmaps (normalized to range between 0 and
create 2D projections from selections in the 3D visualization                 10). The aggregation views were added to make a fair com-
seamlessly. The user can select the data to be projected using                parison to state-of-the-art methods for comparative analysis
the selection box tool (see Figure 4). By pressing and holding                [53]. We used a color scale (blue-white-red) that is frequently
the trigger button on one of the sides of the selection box,                  deployed for comparative tasks of heatmaps with negative
an aggregation is generated and attached to the controller. It                values [46, 28, 7, 12]. In the VR condition the visualization
can then be placed on a wall by releasing the button at the                   was attached to a wall standing in the virtual environment and
desired position. The side of the selection box that was clicked              participants were able to move in the virtual space, whereas in
determines by which axis the data is aggregated. As if the                    the Screen condition the 2D visualization was centered on the
selection box had been compressed, only the selected side                     screen and no motion interactions were provided.
remains. Projections can be arbitrarily organized, deleted,
or supplemented by annotations (drawing function). For the                    The visualization of the 3D condition is depicted in Figure 5
aggregation, currently, the third dimension that needs to be                  on the right. Each distribution is visualized as a meshed 3D
reduced is averaged to demonstrate the concept. Of course,                    heatmap with a uniform color for visual distinction. We ab-
any other aggregation function can also be used.                              stained from using unique color gradients for each heatmap
                                                                              for improved visual distinctness of the two distributions. To
Figure 4. 2D projections of 3D heatmap. In this example, all data is se-      increase the controllability and fairness of the study, we re-
lected (red selection box, left). Two 2D line charts (right) were created     moved advanced interaction capabilities, such as ﬁltering, and
interactively by selecting two different sides of the selection box, result-  creating 2D projections from 3D heatmaps. Participants were
ing in different forms of aggregation. Example: single household power        able to spatially navigate in the visualization environment us-
consumption over one year.                                                    ing either keyboard and mouse (Screen condition) or body
                                                                              movements (VR condition). As a further interaction, it was
STUDY: HEATMAPS FOR COMPARATIVE ANALYSIS                                      possible to shift each heatmap up and down by dragging its
In order to evaluate the previously presented approach of                     red anchor cube vertically. Apart from these, there were no
stacked 3D heatmaps, we conducted a user study with 48                        further interaction capabilities in the study (e.g., no zooming,
participants. We compared the novel approach with the con-                    no adaption of color maps).
ventional analog approach of juxtapositioned 2D heatmaps.
To assess the role of VR, we also considered the 2D version in                While we sought to make the comparison between 2D and
a virtual reality environment.                                                3D conditions as fair as possible, there are some limitations
                                                                              stemming from the interactive nature of the design space that
Study Design                                                                  we intend to study. Limitations caused by these differences in
The conducted study comprises two experimental factors:                       interaction capabilities are discussed in the limitation section.
Medium (Screen, VR) and Dimensionality of the visualiza-
tion (2D, 3D – see Figure 5). We used a between-subjects                      Comparative Tasks
design to avoid learning effects. The sample was divided into                 For an appropriate selection of tasks, we surveyed all IEEE Vis
four groups, each of which is a combination of the two factors                papers of the last ﬁve years. We identiﬁed 54 papers that used
(Screen2D, Screen3D, VR2D, VR3D).                                             heatmaps for comparative tasks and classiﬁed them into four
                                                                              types of tasks provided in the visualization tasks taxonomy
The 2D condition (Figure 5, left) consists of four heatmaps.                  by Brehmer and Munzner [6]: Lookup, Locate, Browse and
The upper two heatmaps are the distributions that have to be                  Explore.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
We did not distinguish whether the comparative task was the                compared the heatmaps of different tasks and focused on ﬁnd-
main focus of the paper or just implicitly mentioned in the pre-           ing common hot-spots in several heatmaps. Various analogue
sentation of the results. Based on the comparative tasks found,            examples can be found in literature [2, 18, 61]. We used a
we created an abstract version of the tasks with the aim of re-            task where participants had to ﬁnd two locations where both
ﬂecting the common purpose of each category. Due to limited                heatmaps had an equally intense hot spot. Participants were
controllability in the study for default exploration (location             asked to point out the identiﬁed shared peaks. Using the re-
and target unknown) and browsing (location is known and tar-               spective input device of the condition, participants could click
get unknown) tasks, we refrained from adopting them directly.              on a heatmap to create a marker at the selected position. Mark-
Instead, we identiﬁed an essential element from both types                 ers could be re-positioned arbitrarily. There were precisely
of tasks and merged them into a single Overview task. For                  two shared peaks in each heatmap pair in all trials of this task.
exploration and browsing tasks, the analyst must understand
the overall distribution of the heatmaps to be compared.                   Overview
                                                                           For many tasks of the classes Explore and Browse, it plays a
Lookup                                                                     vital role in keeping track of the entire distribution. Borkin et
Target and location are known. For comparative analysis, this              al. [5] compared pairs of eye-tracking ﬁxation heatmaps in an
means that the value at a speciﬁc location has to be extracted             exploratory manner. They did not only search for new, interest-
from two different heatmaps in order to be compared with each              ing properties in both heatmaps (explore), but also picked out
other. For instance, Wang et al. [59] developed a visualization            locations of interest and investigated correlations between the
technique for networks in which they deployed heatmaps in                  two heatmaps at that position (browse). Many other examples
the background to visualize density. They compared multiple                of papers exist, in which such exploring and browsing tasks
of these heatmaps with each other by picking out a location                were applied [22, 43, 11]. In most of the tasks, an overview
of interest in a heatmap and reference the same location in                is a crucial factor for solving the task efﬁciently. Therefore,
a second heatmap. Various other examples for comparative                   we deployed a task with which we could assess how well the
tasks on heatmaps exist that compare values at a speciﬁc lo-               overall distributions in two heatmaps can be compared. Half of
cation in multiple heatmaps [42, 12, 58]. To avoid the unfair              the presented pairs of heatmaps were ﬂipped and rotated ver-
comparison between the visual variables color and height, we               sions of each other with different noise levels. So the overall
abstained from asking participants to extract exact values from            structure was similar, but the overall appearance was slightly
heatmaps and created a task in which participants should es-               different. Participants had to judge if the second heatmap was
timate the distances between pairs of locations and compare                a transformed version of the ﬁrst one. Like this, we could
the relative difference of distances. Therefore, we placed two             assess if participants were able to keep track of the overall
markers in each heatmap. For each heatmap, participants                    distribution in each heatmap.
should estimate the value offset and compare it relatively to
the other one. Instead of asking for the total difference, par-            Data
ticipants should only indicate - with “Yes” or “No” - whether              In order to conduct a controlled user study, we created a set
the value offset in the ﬁrst heatmap is higher than the value              of distinct distribution pairs with certain, measurable charac-
offset in the second heatmap (see Figure 6). To indicate the               teristics. For each task, 14 distribution pairs were generated.
positions to be compared, we inserted colored markers into                 For each distribution, we placed 10 to 20 Gaussian kernels
the respective visualization. In the 2D condition, the 3D pins             randomly on a 100×100 pixel grid. Each position in the grid
could be perceived as colored dots when inspected from above.              can contain a value between 0 and 1. The kernel size (30 -
                                                                           60 pixel) and the peak value at the center of the kernel (0.5 -
Figure 6. Study interface. Interaction board is attached to the right      1.0 value points) vary randomly within the speciﬁed ranges.
border of the screen in the Screen conditions and attached to the left VR  In a pilot study, we experimented with different parameter
controller in the VR conditions.                                           settings and identiﬁed the one used as the one with the best
                                                                           results. Participants were able to solve roughly 50% of the
Locate                                                                     tasks correctly. In the end, we added random noise to each
Target is known, but the location is unknown. For comparative              distribution (0.0 - 0.4 value points).
analysis, this describes a class of tasks in which the analyst
visually searches for common characteristics in both heatmaps.             Lookup
For instance, Papadopoulos et al. [44] visualized experimental             As this task does not need any further constraints, distribution
results of user movement as heatmaps. They then visually                   pairs were generated as described above. This results in pairs
                                                                           of distinct distributions as depicted in Figure 7 (left).

<a id="p006-b002"></a>

<!-- p006-b002 -->
Locate
                                                                           For this task, precisely two locations in both distributions of a
                                                                           pair need to have the same value. Therefore, we added only
                                                                           8-18 random peaks in each distribution and added two more
                                                                           common peaks in both of them. This guarantees that for each
                                                                           pair, exactly two peaks exist that are of the same height and at
                                                                           the same location (see Figure 7, center).

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Overview                                                                  After these three main parts, participants were asked to ﬁll in
                                                                          three questionnaires: NASA Task Load Index (TLX), System
For this task, half of the distribution pairs were not altered (see       Usability Scale (SUS), and a custom questionnaire. Finally,
Figure 7, left). For each pair of the other half, one distribution        they were compensated for participating (10 e).
was randomly generated. Its counterpart was then generated
by rotating it one to three times by 90◦ and ﬂipping it on the            Apparatus
horizontal axis between each rotation with a probability of               The experiment took place in laboratories at the University
50%. The noise was applied to each distribution separately.               of Konstanz and the University of Stuttgart. In addition to
This results in distribution pairs with one being a mirrored and          the participant, a study supervisor was present in each ses-
rotated version of the other as depicted in Figure 7 (right).             sion. Participants in the Screen condition sat in front of a 24"
                                                                          monitor with a resolution of 1920 × 1200 pixel. In this con-
                                                                          dition, participants interacted with the study software using a
                                                                          mouse and a keyboard. In the VR condition, participants were
                                                                          equipped with an HTC Vive Pro [31] and two Vive controllers.

<a id="p007-b002"></a>

<!-- p007-b002 -->
Figure 7. Sample distribution pairs for each task. Left: Lookup, center:  Sample
Locate, right: Overview.                                                  A sample of N = 48 participants (28 female, 20 male) was
                                                                          recruited via invitations on social media channels, mailing
In order to be able to qualitatively assess differences in the four       lists, and ﬂyers distributed around the universities. Most of
conditions for real-world data as well, we included an open               the participants did not have much experience with virtual
discussion trial in which we showed real-world data to the                realities (Mdn = 2), heatmaps (Mdn = 1.5), and information
participants and discussed it. For this, we used the Baltimore            visualization (Mdn = 2). Medians represent experience ratings
crime dataset depicted in Figure 2.                                       of users on a scale from very few = 1 to very much = 5.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Procedure                                                                 Dependent Variables
Participants were welcomed and gave written informed con-                 For each task (Lookup, Locate, Overview), we assessed the
sent. They were then introduced to the topic by reading an                error rate and the task completion time. The error rate for the
information sheet. The study supervisor immediately clariﬁed              tasks Lookup and Overview was calculated as the percentage
questions that arose during the reading. After participants were          of incorrectly answered trials. For the Locate task, we
familiar with how to interpret the base visualization (2D/3D              calculated for each participant whether both markers were set
heatmap), they were prepared to start the study trials by sitting         within a small radius (10 cm) around the ground truth position
down in front of the monitor or ﬁtting the HMD on their heads.            of the shared peaks. The error rate was then calculated
The experiment was structured into three main parts. First,               similarly to the other two tasks. The task completion time was
participants executed a block of 42 trials in total (four training        measured as the time between two button clicks (display of
trials + ten trials in each task). For each of the three tasks,           visualization and login of the answer).
they ﬁrst completed four training trials in which they were               We assessed participants’ capability to recall distributions
introduced to the current task and confronted with the correct            from the last ﬁve trials. For the evaluation, we calculated a
answer. Once they fully understood the task, participants com-            memorization rate as the percentage of correctly selected
pleted ten trials without any support from the study supervisor.          answers.
The order of tasks was counterbalanced (Latin Square design).             The NASA Raw Task Load Index (TLX [29]) was used to
The order of the deployed data was randomized (each task had              assess users’ overall task load in the respective constellation of
a pool of datasets).                                                      Medium and Dimensionality. Besides, participants completed
Second, participants completed ten memorization tasks. In                 the System Usability Scale (SUS [9]) to provide feedback on
this task, participants had to indicate for one heatmap whether           each condition.
the given distribution was part of the previous ﬁve trials. Half          Additionally, participants ﬁlled in a custom questionnaire
of the distributions shown were selected from the ten available           assessing their subjective opinion. For instance, the perceived
candidates, and the other half were new distributions that were           difﬁculty of each task, the certainty of participants’ answers
not shown in any of the previous trials.                                  and the level of perceived immersion.
Third, a real-world crime dataset was displayed and discussed             For the real-world data discussion, the study supervisor took
with the participants. While viewing the visualization, the               notes during the conversation. Additionally, we recorded
study supervisor explained the dataset. We showed two dis-                the entire conversation to encode it after the study in a
tributions, one depicting arrests in the city of Baltimore and            video analysis procedure. We ﬁltered out where participants
the other showing reports of crimes. Subsequently, the study              had difﬁculties interpreting the visualizations correctly or
investigator asked several questions to determine if the visual-          comparing the two distributions. Moreover, we summarized
ization was well understood. Next, an open discussion on the              which aspects participants mentioned as drawbacks and
situation in Baltimore was initiated.                                     beneﬁts of the particular condition.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Hypotheses                                                        Figure 8. Average user performance scores in the four conditions. The
Based on observations from a pilot study, initial user feedback   score is calculated as 1 - error rate, where the error rate is the percent-
on our base visualization environment, and related literature,    age of incorrect answers. The score reﬂects user performance. Only
we derived the following hypotheses. All hypotheses were          signiﬁcant results are reported.
tailored to the conducted study, but could partially be extended
to a broader scope.                                               users scored signiﬁcantly lower in the Screen2D condition
H1 Lookup-Task: We expect participants to perform better          (Mdn = 0.65) compared to all other conditions: Screen3D
with regard to reading values in the 3D condition, due to a       (Mdn = 0.90,U = 29.50, z = −2.48, p = .013, r = −.36),
more meaningful encoding of values by the variable height         VR2D (Mdn = 0.85,U = 38.00, z = −1.99, p = .047, r =
instead of color [4]. We further expect that VR poses a beneﬁt    −.29), and VR3D (Mdn = 1.00,U = 102, z = −2.89, p =
compared to the screen representation because of stereoscopic     .004, r = −.42). Additionally, for the VR conditions, par-
vision due to previous research ﬁndings. Hibbard et al. [30],     ticipants in the VR2D condition performed worse than in the
for instance, attributed better depth estimation and improved     VR3D condition (U = 108, z = −2.51, p = .012, r = −.36).
appreciation of 3D shapes and positions of objects to stereo-     Thus, except for the pairwise comparison between Screen3D
scopic perception. We, therefore, expect the VR3D group to        and VR2D, participants performed worse in 2D conditions
perform best in this task.                                        compared to 3D conditions.
H2 Locate-Task: We expect lower error rates and task com-         For the task Overview, participants performed signiﬁcantly
pletion times in the 3D condition because of users’ improved      better in the 2D conditions compared to both 3D condi-
capability to detect highly granular value changes due to the     tions: Screen2D (Mdn = 1.00) lead to better results than
deployment of the visual variable height instead of color [4].    Screen3D (Mdn = 0.75,U = 7.00, z = −3.86, p < .001, r =
Moreover, due to superposition, no mental mapping from one        −.56) and VR3D (Mdn = 0.80,U = 103.50, z = −2.82, p =
heatmap to the other is required in the 3D condition, which       .005, r = −.41). Similarly, the performance was better in
should also be reﬂected in higher performance.                    the VR2D (Mdn = 1.00) condition than in the Screen3D
H3 Overview-Task: We expect higher performance in the 2D          (U = 88.5, z = −3.67, p < .001, r = −.53) and VR3D con-
condition due to juxtapositioned visualizations. Etempadpour      dition (U = 105, z = −2.75, p = .006, r = −.40).
et al. [21] identiﬁed the loss of overview in virtual environ-    When comparing conditions solely based on the independent
ments as a critical issue. In side-by-side views, each heatmap    variable Dimensionality, for all three tasks differences emerge
can be observed separately while overplotting in the 3D condi-    (see Figure 9): Lookup-Task (H(1) = 9.96, p = .002), Locate-
tion hampers the perception of individual structures.             Task (H(1) = 7.12, p = .008), and Overview-Task (H(1) =
H4 Memorability: We expect participants to perform better in      21.92, p < .001).
the VR condition due to increased spatial memory [13]. The
spatial component supports the memorization of outstanding        Figure 9. Average user performance scores by Dimensionality. The score
features. In VR, all heatmaps and their components are related    is calculated as 1 - error rate, where the error rate is the percentage of
to a physical location (immersion), whereas on the screen, no     incorrect answers. The score reﬂects user performance.
direct mapping is established.

<a id="p008-b002"></a>

<!-- p008-b002 -->
Results
We report signiﬁcant results of our quantitative analysis
as well as qualitative feedback from the real-world data
discussion. All statistical tests were performed using IBM
SPSS Statistics (version 25) and are based on a signiﬁcance
level of α = .05. For each dependent variable, we ﬁrst tested
whether the data was normally distributed (Kolmogorov-
Smirnov). Depending on the outcome, we used either a
one-way independent ANOVA for normally distributed data or
its non-parametric counterpart, the Kruskal-Wallis test. Task
load (TLX) and usability (SUS) were the only two dependent
variables with normally distributed data. As post hoc tests,
we deployed the Tukey-HSD test or the Mann-Whitney test
(non-parametric). All info graphics depict mean values with
error bars indicating the standard error of the mean. Asterisks
indicate signiﬁcant differences (* p ≤ 0.05, ** p ≤ 0.01,
*** p ≤ 0.001).

<a id="p008-b003"></a>

<!-- p008-b003 -->
Error Rate
Error rates differed signiﬁcantly between the four investigated
conditions for the tasks Lookup (H(3) = 13.62, p = .003) and
Overview (H(3) = 23.88, p < .001). Figure 8 depicts pairwise
comparisons between the four conditions. In the Lookup task,

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Task Completion Time

<a id="p009-b002"></a>

<!-- p009-b002 -->
As depicted in Figure 10, the tasks Lookup (H(3) = 8.52, p =
.036) and Overview (H(3) = 24.90, p < .001) revealed signif-
icant differences between groups. In the Lookup task, partici-
pants required more time in the Screen3D condition (Mdn =
21.51s) compared to both VR conditions: VR2D (Mdn =
9.56s, U = 23.00, z = −2.83, p = .005, r = −.41), and VR3D
(Mdn = 11.69s, U = 38.00, z = −1.96, p = .050, r = −.28).

<a id="p009-b003"></a>

<!-- p009-b003 -->
Figure 10. Average task completion times in seconds per task and condi-  Figure 11. Left: average task load scores of the TLX Questionnaire.
tion. Only signiﬁcant results are reported.                              High values indicate a high subjectively perceived task load. Right: av-
                                                                         erage usability scores of the SUS Questionnaire. High values indicate
In the Overview task, participants required signiﬁcantly more            high perceived system usability.
time in both 3D conditions compared to 2D conditions.
They were faster in the Screen2D condition (Mdn = 9.04s)                 two different visualizations and ﬁnding one position in the
compared to the Screen3D condition (Mdn = 30.42s, U =                    two heatmaps (n = 5). Moreover, it was difﬁcult for them to
17.00, z = −3.18, p = .001, r = −.46) and in the VR2D condi-             make out small value changes from the linear color gradient
tion (Mdn = 6.24s) compared to the VR3D condition (Mdn =                 (n = 4). Opinions differed regarding the usefulness of aggre-
15.79s, U = 8.00, z = −3.70, p < .001, r = −.53). When com-              gation views: Two participants said that they were particularly
paring the two 2D conditions, participants performed faster in           helpful and two said they saw no beneﬁt in them.
VR (U = 38.00, z = −1.96, p = .050, r = −.28).                           For the 3D condition, participants indicated the low resolution
                                                                         of the surface grid (n = 4) as a hindering factor. Two men-
Memorization                                                             tioned that the capability to shift one layer into the other eases
With regard to the calculated memorization score, no signiﬁ-             the distinction between the two layers and the detection of
cant differences emerged between groups or single variables              commonalities and differences. Participants also mentioned
(Medium, Dimensionality).                                                occlusion and overlap as factors that limited their overall per-
                                                                         formance. In the Screen3D condition, participants found the
Task Load & Usability                                                    interaction with keyboard and mouse unfamiliar (n = 4). In the
Figure 11 depicts the results of the NASA TLX questionnaire              case of the VR3D condition, two participants emphasized that
and the SUS questionnaire. For the task load an overall differ-          stereoscopic vision was advantageous to observe the 3D struc-
ence between groups could be detected (F(3, 44) = 3.67, p =              ture of the heatmaps, to distinguish them, and ﬁnd differences
.019, ω = 0.38). Post hoc tests revealed only one signiﬁcant             such as common peaks.
difference between single groups: the condition Screen2D
(M = 29.51, SD = 16.35) was perceived as less demanding                  DISCUSSION
than the condition VR3D (M = 49.31, SD = 13.25).                         The Lookup task required the user to compare pairs of values
                                                                         extracted from heatmaps. Results show that for each medium
In addition, the groups differed in terms of assigned us-                (Screen and VR) participants had lower error rates in the 3D
ability scores (F(3, 44) = 3.99, p = .013, ω = 2.91). Post               condition. With regard to the task completion time, no signiﬁ-
hoc tests revealed a signiﬁcant difference between the two               cant differences emerged. However, a reversed trend appeared,
VR conditions. Participants evaluated the VR2D condition                 which is reﬂected in higher median task completion times
(M = 32.33, SD = 5.71) with higher usability scores than the             in the 3D condition. This could be due to increased interac-
VR3D condition (M = 24.17, SD = 7.59).                                   tion effort with more degrees of freedom to ﬁnd the optimal
                                                                         perspective on the visualization. Participants’ statements also
Qualitative Feedback                                                     underline their difﬁculty in perceiving the exact value from col-
Throughout the real-world data discussion, various statements            ors in 2D heatmaps. Based on these results, we can, therefore,
were frequently made by participants. Most of them referred              accept hypothesis H1.
to the Dimensionality of the visualization. In the 2D con-
dition, several participants mentioned that the comparison               In the Locate task, participants should ﬁnd commonalities
was hampered due to the requirement of switching between                 in the comparative analysis. They were asked to scan two
                                                                         heatmaps for positions where both have equally high hot spots.
                                                                         The statistical analysis showed no signiﬁcant differences be-
                                                                         tween the four conditions in terms of error rate and task com-
                                                                         pletion time. Thus, H2 has to be rejected. However, when
                                                                         comparing only 2D and 3D conditions, participants performed
                                                                         better with regard to the error rate when using 3D heatmaps.
                                                                         Statements of participants also reﬂect an advantage of the 3D
                                                                         representation of the heatmaps. The ability to shift heatmaps
                                                                         into each other allows the user to identify the offset between

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
two heatmaps at any position quickly. By shifting one heatmap     large amount of different visualization design options exists
up and through the other, its peaks rise through the surface of   that could have had an impact on our results, such as colored
the ﬁrst one. This could also be helpful for similar tasks where  and semi-transparent surfaces.
smaller correlations between two heatmaps are of interest.
                                                                  With regard to the lookup task, the way the task was set might
In the Overview task, participants required signiﬁcantly more     have affected user performance. Colored markers were placed
time in the 3D conditions. Moreover, they performed worse         on the surface in the 3D condition and participants were asked
in the 3D conditions in terms of the error rate. Therefore, H3    to compare relative value offsets by solely considering the
can be accepted. This could be due to an improved overview        provided annotations (markers). Since we displayed the 3D
caused by juxtapositioned heatmaps. In the side-by-side visual-   heatmaps as meshes, participants were able to look at the
izations, the overall distribution can be observed more quickly,  visualization from the side, reducing the task to a vertical
whereas perspective distortion, overlapping, and occlusion        offset comparison task. This favors the 3D condition for this
makes it hard to observe the entire shape of a distribution.      task. Therefore, choosing a different visualization design, such
                                                                  as double encoded surfaces, might lead to different results.
Concerning memorization scores, no signiﬁcant differences
emerged between conditions. H4 can, therefore, not be ac-         In the 2D condition, we used a blue-white-red color map that
cepted. This could possibly be due to the fact that the visual-   is often used for comparative tasks in heatmaps. The choice
ization was limited to a small space in the virtual environment.  of the color map can substantially impact user performance
Participants were not required to move around a lot. If partici-  though. Therefore, the use of other color maps, which, for
pants were standing on the 3D heatmaps and surrounded by          example, highlight zero values more clearly, might increase
the visualization, they possibly could have made more use of      the performance of users in the 2D condition.
their spatial memory for the memorization task.
                                                                  We only assessed the comparative analysis of two heatmaps
Differences between the two 2D conditions (Screen vs. VR)         at a time. If more than two heatmaps are compared simulta-
were partially signiﬁcant (e.g., task performance in the Lookup   neously, a matrix of heatmaps might be more scaleable than
task). This unexpected result could be due to different actual    superpositioned heatmaps. Also, most of the participants did
sizes in which visualizations were perceived with the respec-     not have much experience with heatmaps. In particular, for
tive mediums. While the visualization in the Screen condition     aggregated 2D heatmaps, we expect a steep learning curve,
was limited to a 24" screen, participants could approach the      which could increase the performance of expert users. Hard-
virtual wall in the VR condition and thus perceptually enlarge    ware constraints caused by the current state of technology
the 2D visualization. Future work could pursue this ﬁnding by     for HMDs may also have affected the overall performance of
controlling the size of the visualization in VR.                  participants in the VR setting.

<a id="p010-b002"></a>

<!-- p010-b002 -->
Moreover, future work could follow up on our ﬁndings and          CONCLUSION
extend the study design by an independent variable for the        We presented an approach for the comparative analysis of
appearance of 3D heatmap surfaces. As Tory et al. [56] dis-       heatmaps. In a quantitative user study with 48 participants,
covered for non-immersive 3D landscapes, the effectiveness        we compared our approach to a common alternative of jux-
of the visualization increased when double encoding values        tapositioned 2D heatmaps. In addition to comparing the two
with height and color. Additionally, it would be interesting      different types of visualizations, we assessed the impact of
to qualitatively assess a potential beneﬁt introduced by a hy-    immersion on the overall performance of users. Results of the
brid visualization design space that facilitates the seamless     user study indicate that for value extraction tasks and property
transition between the 3D visualization and 2D projections.       detection tasks, the 3D approach outperforms the conventional
                                                                  visualization in terms of lower error rates, but requires more
LIMITATIONS                                                       time. Juxtapositioned 2D heatmap visualizations, on the other
As with all empirical work, our study comes with limitations.     hand, were providing a better overview of both distributions,
Most importantly we note that the compared dimensionality         allowing a better comparison on higher levels. We can con-
conditions (2D and 3D) differ substantially in their visual rep-  clude that 3D heatmap visualizations can indeed be a suitable
resentation and the interaction capabilities offered. We strove   representation in speciﬁc comparative analysis tasks. How-
to minimize the degrees of freedom for both representations by    ever, analysts should always consider the cost-beneﬁt ratio
providing only the tools necessary to complete the given tasks.   when introducing 3D visualizations for abstract data. A pos-
In the 3D version, the possibility to shift heatmaps up and       sible solution, yet to investigate, is to make use of hybrid
down is a crucial component of the technique itself, while, in    design spaces, cherry-picking beneﬁts of both (2D and 3D)
previous research, the 2D version is commonly used without        visualization design spaces.
any interaction. This choice might have inﬂuenced our results.
There is a variety of possible interaction techniques for 2D      ACKNOWLEDGEMENTS
heatmaps that could potentially increase its performance. Fu-     This work was funded by the European Union’s Horizon 2020
ture work might, for example, introduce a tool to interactively   VICTORIA project under grant agreement No. 740754 and
ﬁlter or select value ranges in the 2D condition. Similarly,      from the Deutsche Forschungsgemeinschaft (DFG, German
we decided not to use double encoded 3D heatmaps. Instead,        Research Foundation) – Project-ID 251654672 – TRR 161.
we tried to evaluate the impact of using 3D by comparing
uniformly colored 3D meshes with ﬂat 2D heatmaps. Again, a

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
REFERENCES                                                           International Conference on Interactive Surfaces and
 [1] Oluwafemi S Alabi, Xunlei Wu, Jonathan M Harter,                Spaces. ACM, New York, NY, USA, 62–71. DOI:
      Madhura Phadke, Lifford Pinto, Hannah Petersen,
      Steffen Bass, Michael Keifer, Sharon Zhong, Chris                http://dx.doi.org/10.1145/3132272.3134125
      Healey, and others. 2012. Comparative visualization of
      ensembles using ensemble surface slicing. In             [11] Jan Byška, Mathieu Le Muzic, M Eduard Gröller, Ivan
      Visualization and Data Analysis 2012, Vol. 8294.               Viola, and Barbora Kozlikova. 2016.
      International Society for Optics and Photonics, SPIE,          AnimoAminoMiner: Exploration of protein tunnels and
      Burlingame, California, United States, 82940U. DOI:            their properties in molecular dynamics. IEEE
        http://dx.doi.org/10.1117/12.908288                          transactions on visualization and computer graphics 22,
                                                                     1 (2016), 747–756. DOI:
 [2] Eric Alexander and Michael Gleicher. 2016. Task-driven
      comparison of topic models. IEEE transactions on                 http://dx.doi.org/10.1109/TVCG.2015.2467434
      visualization and computer graphics 22, 1 (2016),
      320–329. DOI:                                            [12] Nan Cao, Conglei Shi, Sabrina Lin, Jie Lu, Yu-Ru Lin,
                                                                     and Ching-Yung Lin. 2016. Targetvue: Visual analysis
        http://dx.doi.org/10.1109/TVCG.2015.2467618                  of anomalous user behaviors in online communication
                                                                     systems. IEEE transactions on visualization and
 [3] B. Bach, R. Sicat, J. Beyer, M. Cordeil, and H. Pﬁster.         computer graphics 22, 1 (2016), 280–289. DOI:
      2018. The Hologram in My Hand: How Effective is
      Interactive Exploration of 3D Visualizations in                  http://dx.doi.org/10.1109/TVCG.2015.2467196
      Immersive Tangible Augmented Reality? IEEE
      Transactions on Visualization and Computer Graphics      [13] Andy Cockburn and Bruce McKenzie. 2002. Evaluating
      24, 1 (Jan 2018), 457–467. DOI:                                the effectiveness of spatial memory in 2D and 3D
                                                                     physical and virtual environments. In Proceedings of the
        http://dx.doi.org/10.1109/TVCG.2017.2745941                  SIGCHI conference on Human factors in computing
                                                                     systems Changing our world, changing ourselves - CHI
 [4] Jacques Bertin. 2010. Semiology of Graphics: Diagrams,         ’02. ACM, New York, NY, USA, 203. DOI:
      Networks, Maps. Esri Press, Redlands.
                                                                       http://dx.doi.org/10.1145/503376.503413
 [5] Michelle A Borkin, Zoya Bylinskii, Nam Wook Kim,
      Constance May Bainbridge, Chelsea S Yeh, Daniel          [14] Robert Coulter, Linda Saland, T Caudell, Timothy E
      Borkin, Hanspeter Pﬁster, and Aude Oliva. 2016.                Goldsmith, and D Alverson. 2007. The effect of degree
      Beyond memorability: Visualization recognition and             of immersion upon learning performance in virtual
      recall. IEEE transactions on visualization and computer        reality simulations for medical education, In Medicine
      graphics 22, 1 (2016), 519–528. DOI:                           Meets Virtual Reality. Studies in health technology and
                                                                     informatics 15 (2007), 155. DOI:
        http://dx.doi.org/10.1109/TVCG.2015.2467732
                                                                       http://dx.doi.org/10.1097/00042871-200701010-00099
 [6] Matthew Brehmer and Tamara Munzner. 2013. A
      multi-level typology of abstract visualization tasks.    [15] J Huw Davies. 2013. Global map of solid Earth surface
      IEEE transactions on visualization and computer                heat ﬂow. Geochemistry, Geophysics, Geosystems 14, 10
      graphics 19, 12 (2013), 2376–2385. DOI:                        (2013), 4608–4622. DOI:

<a id="p011-b002"></a>

<!-- p011-b002 -->
http://dx.doi.org/10.1109/TVCG.2013.124                        http://dx.doi.org/10.1002/ggge.20271

<a id="p011-b003"></a>

<!-- p011-b003 -->
[7] Matthew Brehmer, Jocelyn Ng, Kevin Tate, and Tamara       [16] Madhusmita Dehingia, Narayan C Talukdar, Rupjyoti
      Munzner. 2016. Matches, mismatches, and methods:               Talukdar, Nageshwar Reddy, Sharmila S Mande, Manab
      multiple-view workﬂows for energy portfolio analysis.          Deka, Mojibur R Khan, and others. 2015. Gut bacterial
      IEEE transactions on visualization and computer                diversity of the tribes of India and comparison with the
      graphics 22, 1 (2016), 449–458. DOI:                           worldwide data. Scientiﬁc Reports 5, 18563 (2015),
                                                                     2045–2322. DOI:http://dx.doi.org/10.1038/srep18563
        http://dx.doi.org/10.1109/TVCG.2015.2466971
                                                               [17] Ciro Donalek, S. George Djorgovski, Scott Davidoff,
 [8] Dominique Brodbeck and Luc Girardin. 2003. Design               Alex Cioc, Anwell Wang, Giuseppe Longo, Jeffrey S.
      study: Using multiple coordinated views to analyze             Norris, Jerry Zhang, Elizabeth Lawler, Stacy Yeh,
      geo-referenced high-dimensional datasets. In                   Ashish Mahabal, Matthew J. Graham, and Andrew J.
      Proceedings International Conference on Coordinated            Drake. 2014. Immersive and Collaborative Data
      and Multiple Views in Exploratory Visualization. IEEE,         Visualization Using Virtual Reality Platforms. CoRR
      CMV, London UK, 104–111. DOI:                                  abs/1410.7670 (2014), 609–614. DOI:

<a id="p011-b004"></a>

<!-- p011-b004 -->
http://dx.doi.org/10.1109/CMV.2003.1215008                     http://dx.doi.org/10.1109/BigData.2014.7004282

<a id="p011-b005"></a>

<!-- p011-b005 -->
[9] John Brooke and others. 1996. SUS-A quick and dirty       [18] Soumya Dutta, Chun-Ming Chen, Gregory Heinlein,
      usability scale. Usability Evaluation In Industry 189,         Han-Wei Shen, and Jen-Ping Chen. 2017. In situ
      194 (1996), 189–194.                                           distribution guided analysis and visualization of
                                                                     transonic jet engine simulations. IEEE transactions on
[10] Wolfgang Büschel, Patrick Reipschläger, Ricardo                 visualization and computer graphics 23, 1 (2017),
      Langner, and Raimund Dachselt. 2017. Investigating the         811–820. DOI:
      Use of Spatial Interaction for 3D Data Visualization on
      Mobile Devices. In Proceedings of the 2017 ACM                   http://dx.doi.org/10.1109/TVCG.2016.2598604

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
[19] Tim Dwyer, Kim Marriott, Tobias Isenberg, Karsten         [29] Sandra G Hart and Lowell E Staveland. 1988.
      Klein, Nathalie Riche, Falk Schreiber, Wolfgang                Development of NASA-TLX (Task Load Index):
      Stuerzlinger, and Bruce H Thomas. 2018. Immersive              Results of empirical and theoretical research. In
      analytics: An introduction. In Immersive Analytics.            Advances in psychology. Vol. 52. Elsevier, Amsterdam,
      Springer, 6330 Cham, Switzerland, 1–23. DOI:                   Netherlands, 139–183. DOI:

<a id="p012-b002"></a>

<!-- p012-b002 -->
http://dx.doi.org/10.1007/978-3-030-01388-2_1                  http://dx.doi.org/10.1016/S0166-4115(08)62386-9

<a id="p012-b003"></a>

<!-- p012-b003 -->
[20] Ugo Erra, Delﬁna Malandrino, and Luca Pepe. 2019.         [30] Paul B Hibbard, Alice E Haines, and Rebecca L
      Virtual reality interfaces for interacting with                Hornsey. 2017. Magnitude, precision, and realism of
      three-dimensional graphs. International Journal of             depth perception in stereoscopic vision. Cognitive
      Human–Computer Interaction 35, 1 (2019), 75–88. DOI:           Research: Principles and Implications 2, 1 (2017), 25.
                                                                     DOI:http://dx.doi.org/10.1186/s41235-017-0062-7
        http://dx.doi.org/10.1080/10447318.2018.1429061
                                                               [31] HTC Vive 2019. HTC Vive Developer Website.
[21] Ronak Etemadpour, Eric Monson, and Lars Linsen.                 https://www.vive.com/eu/. (2019). Accessed:
      2013. The effect of stereoscopic immersive                     2019-08-27.
      environments on projection-based multi-dimensional
      data visualization. In Proceedings of the International  [32] Alexander Hubmann-Haidvogel, Arno Scharl, and
      Conference on Information Visualisation. IEEE, London,         Albert Weichselbraun. 2009. Multiple coordinated views
      UK, 389–397. DOI:                                              for searching and navigating web content repositories.
                                                                     Information Sciences 179, 12 (2009), 1813–1821. DOI:
        http://dx.doi.org/10.1109/IV.2013.51
                                                                       http://dx.doi.org/10.1016/j.ins.2009.01.030
[22] Rebecca Faust, David Glickenstein, and Carlos
      Scheidegger. 2019. DimReader: Axis lines that explain    [33] Victoria Interrante, Henry Fuchs, and Stephen M Pizer.
      non-linear projections. IEEE transactions on                   1997. Conveying the 3D shape of smoothly curving
      visualization and computer graphics 25, 1 (2019),              transparent surfaces via texture. IEEE Transactions on
      481–490. DOI:                                                  Visualization & Computer Graphics 2 (1997), 98–117.
                                                                     DOI:http://dx.doi.org/10.1109/2945.597794
        http://dx.doi.org/10.1109/TVCG.2018.2865194
                                                               [34] Jaemin Jo, Frédéric Vernier, Pierre Dragicevic, and
[23] Andrew S Forsberg, David H Laidlaw, Andries                     Jean-Daniel Fekete. 2018. A Declarative Rendering
      Van Dam, Robert M Kirby, GE Kafniadakis, and                   Model for Multiclass Density Maps. IEEE Transactions
      Jonathan L Elion. 2000. Immersive virtual reality for          on Visualization and Computer Graphics 25, 1 (2018),
      visualizing ﬂow through an artery. In Proceedings              470–480. DOI:
      Visualization 2000. VIS 2000 (Cat. No. 00CH37145).
      IEEE, Los Alamitos, CA, USA, 457–460. DOI:                       http://dx.doi.org/10.1109/TVCG.2018.2865141

<a id="p012-b004"></a>

<!-- p012-b004 -->
http://dx.doi.org/10.1109/VISUAL.2000.885731           [35] Paul Klemm, Kai Lawonn, Sylvia Glaßer, Uli Niemann,
                                                                     Katrin Hegenscheid, Henry Völzke, and Bernhard Preim.
[24] Michael Gleicher, Danielle Albers, Rick Walker, Ilir            2016. 3D regression heat map analysis of population
      Jusuﬁ, Charles D Hansen, and Jonathan C Roberts. 2011.         study data. IEEE transactions on visualization and
      Visual comparison for information visualization.               computer graphics 22, 1 (2016), 81–90. DOI:
      Information Visualization 10, 4 (2011), 289–309. DOI:
                                                                       http://dx.doi.org/10.1109/TVCG.2015.2468291
        http://dx.doi.org/10.1177/1473871611416549
                                                               [36] David Krakov and Dror G Feitelson. 2013. Comparing
[25] Google Earth 2019. Google Earth Computer Program.               performance heatmaps. In Workshop on Job Scheduling
      https://www.google.com/earth/. (2019). Accessed:               Strategies for Parallel Processing. Springer, Berlin,
      2019-09-17.                                                    Heidelberg, 42–61. DOI:

<a id="p012-b005"></a>

<!-- p012-b005 -->
[26] Antonio Gracia, Santiago González, Víctor Robles,                 http://dx.doi.org/10.1007/978-3-662-43779-7_3
      Ernestina Menasalvas, and Tatiana Von Landesberger.
      2016. New insights into the suitability of the third     [37] Kim Marriott, Falk Schreiber, Tim Dwyer, Karsten
      dimension for visualizing multivariate/multidimensional        Klein, Nathalie Henry Riche, Takayuki Itoh, Wolfgang
      data: A study based on loss of quality quantiﬁcation.          Stuerzlinger, and Bruce H Thomas. 2018. Immersive
      Information Visualization 15, 1 (2016), 3–30. DOI:             Analytics. Vol. 11190. Springer, 6330 Cham,
                                                                     Switzerland. DOI:
        http://dx.doi.org/10.1177/1473871614556393
                                                                       http://dx.doi.org/10.1007/978-3-030-01388-2
[27] K. Gruchalla. 2004. Immersive well-path editing:
      investigating the added value of immersion. In IEEE      [38] Leonel Merino, Johannes Fuchs, Michael Blumenschein,
      Virtual Reality 2004. IEEE, Chicago, IL, USA, 157–164.         Craig Anslow, Mohammad Ghafari, Oscar Nierstrasz,
      DOI:http://dx.doi.org/10.1109/VR.2004.1310069                  Michael Behrisch, and Daniel A Keim. 2017. On the
                                                                     Impact of the Medium in the Effectiveness of 3D
[28] Tobias Günther and Holger Theisel. 2017. Backward               Software Visualizations. In 2017 IEEE Working
      ﬁnite-time Lyapunov exponents in inertial ﬂows. IEEE           Conference on Software Visualization. IEEE, Shanghai,
      transactions on visualization and computer graphics 23,        China, 11–21. DOI:
      1 (2017), 970–979. DOI:
                                                                       http://dx.doi.org/10.1109/VISSOFT.2017.17
        http://dx.doi.org/10.1109/TVCG.2016.2599016

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
[39] Tamara Munzner. 2008. Process and Pitfalls in Writing      [49] Andy Pryke, Sanaz Mostaghim, and Alireza Nazemi.
      Information Visualization Research Papers. In                   2007. Heatmap visualization of population based multi
      Information Visualization, Andreas Kerren, John T.              objective algorithms. In International Conference on
      Stasko, Jean-Daniel Fekete, and Chris North (Eds.).             Evolutionary Multi-Criterion Optimization. Springer,
      Springer-Verlag, Berlin, Heidelberg, 134–153. DOI:              Berlin, Heidelberg, 361–375. DOI:

<a id="p013-b002"></a>

<!-- p013-b002 -->
http://dx.doi.org/10.1007/978-3-540-70956-5_6                   http://dx.doi.org/10.1007/978-3-540-70928-2_29

<a id="p013-b003"></a>

<!-- p013-b003 -->
[40] Steven Noel, Michael Jacobs, Pramod Kalapa, and            [50] Eric D Ragan, Ajith Sowndararajan, Regis Kopper, and
      Sushil Jajodia. 2005. Multiple coordinated views for            Doug A Bowman. 2010. The effects of higher levels of
      network attack graphs. In Visualization for Computer            immersion on procedure memorization performance and
      Security, 2005.(VizSEC 05). IEEE Workshop on. IEEE,             implications for educational virtual environments.
      Minneapolis, MN, USA, 99–106. DOI:                              Presence: Teleoperators and Virtual Environments 19, 6
                                                                      (2010), 527–543. DOI:
        http://dx.doi.org/10.1109/VIZSEC.2005.1532071
                                                                        http://dx.doi.org/10.1162/pres_a_00016
[41] Open Space 2019. OpenSpace Computer Program.
      https://www.openspaceproject.com/. (2019). Accessed:      [51] Harold Rodriguez, Diane Beck, David Lind, and
      2019-09-17.                                                     Benjamin Lok. 2008. Audio Analysis of
                                                                      Human/Virtual-Human Interaction. In Intelligent Virtual
[42] Cicero AL Pahins, Sean A Stephens, Carlos                        Agents, Helmut Prendinger, James Lester, and Mitsuru
      Scheidegger, and Joao LD Comba. 2017. Hashedcubes:              Ishizuka (Eds.). Springer Berlin Heidelberg, Berlin,
      Simple, low memory, real-time visual exploration of big         Heidelberg, 154–161. DOI:
      data. IEEE transactions on visualization and computer
      graphics 23, 1 (2017), 671–680. DOI:                              http://dx.doi.org/10.1007/978-3-540-85483-8_16

<a id="p013-b004"></a>

<!-- p013-b004 -->
http://dx.doi.org/10.1109/TVCG.2016.2598624             [52] Tobias Schreck, Jürgen Bernard, Tatiana
                                                                      Von Landesberger, and Jörn Kohlhammer. 2008. Visual
[43] Cesar Palomo, Zhan Guo, Cláudio T Silva, and Juliana             cluster analysis of trajectory data with interactive
      Freire. 2016. Visually exploring transportation                 Kohonen Maps. In 2008 IEEE Symposium on Visual
      schedules. IEEE transactions on visualization and               Analytics Science and Technology. IEEE, Columbus,
      computer graphics 22, 1 (2016), 170–179. DOI:                   OH, USA, 3–10. DOI:

<a id="p013-b005"></a>

<!-- p013-b005 -->
http://dx.doi.org/10.1109/TVCG.2015.2467592                     http://dx.doi.org/10.1109/VAST.2008.4677350

<a id="p013-b006"></a>

<!-- p013-b006 -->
[44] Charilaos Papadopoulos, Ievgeniia Gutenko, and Arie E      [53] Michael Sedlmair, Tamara Munzner, and Melanie Tory.
      Kaufman. 2016. VEEVVIE: visual explorer for                     2013. Empirical Guidance on Scatterplot and Dimension
      empirical visualization, VR and interaction experiments.        Reduction Technique Choices. IEEE Transactions on
      IEEE transactions on visualization and computer                 Visualization and Computer Graphics 19 (2013),
      graphics 22, 1 (2016), 111–120. DOI:                            2634–2643. DOI:

<a id="p013-b007"></a>

<!-- p013-b007 -->
http://dx.doi.org/10.1109/TVCG.2015.2467954                     http://dx.doi.org/10.1109/tvcg.2013.153

<a id="p013-b008"></a>

<!-- p013-b008 -->
[45] Harald Piringer, Robert Kosara, and Helwig Hauser.         [54] B. Shneiderman. 1996. The eyes have it: a task by data
      2004. Interactive focus+context visualization with              type taxonomy for information visualizations. In
      linked 2D/3D scatterplots. In Proceedings - Second              Proceedings 1996 IEEE Symposium on Visual
      International Conference on Coordinated and Multiple            Languages. IEEE, Boulder, CO, USA, 336–343. DOI:
      Views in Exploratory Visualization, CMV 2004. IEEE,
      London, UK, 49–60. DOI:                                           http://dx.doi.org/10.1109/VL.1996.545307

<a id="p013-b009"></a>

<!-- p013-b009 -->
http://dx.doi.org/10.1109/CMV.2004.1319526              [55] Paul M Thompson, Kiralee M Hayashi, Greig
                                                                      De Zubicaray, Andrew L Janke, Stephen E Rose, James
[46] Jorge Poco, Angela Mayhua, and Jeffrey Heer. 2018.               Semple, David Herman, Michael S Hong, Stephanie S
      Extracting and retargeting color mappings from bitmap           Dittmer, David M Doddrell, and others. 2003. Dynamics
      images of visualizations. IEEE transactions on                  of gray matter loss in Alzheimer’s disease. Journal of
      visualization and computer graphics 24, 1 (2018),               neuroscience 23, 3 (2003), 994–1005. DOI:
      637–646. DOI:
                                                                        http://dx.doi.org/10.1523/jneurosci.23-03-00994.2003
        http://dx.doi.org/10.1109/TVCG.2017.2744320
                                                                [56] M. Tory, D. Sprague, F. Wu, W. So, and T. Munzner.
[47] Nicholas F Polys and Doug A Bowman. 2004. Design                 2007. Spatialization Design: Comparing Points and
      and display of enhancing information in desktop                 Landscapes. IEEE Transactions on Visualization and
      information-rich virtual environments: challenges and           Computer Graphics 13, 06 (nov 2007), 1262–1269. DOI:
      techniques. Virtual Reality 8, 1 (2004), 41–54. DOI:
                                                                        http://dx.doi.org/10.1109/TVCG.2007.70596
        http://dx.doi.org/10.1007/s10055-004-0134-0
                                                                [57] Unity 3D 2019. Unity 3D Developer Website.
[48] Daniel Probst and Jean-Louis Reymond. 2018.                      https://www.unity3d.com/. (2019). Accessed:
      Exploring Drugbank in Virtual Reality Chemical Space.           2019-09-17.
      Journal of Chemical Information and Modeling 58 (6
      2018), 1731–1735. DOI:

<a id="p013-b010"></a>

<!-- p013-b010 -->
http://dx.doi.org/10.26434/chemrxiv.6629150.v1

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
[58] Hong Wang, Yafeng Lu, Shade T Shutters, Michael                 Library, IEEE, Chichester, UK, 959–966. DOI:
      Steptoe, Feng Wang, Steven Landis, and Ross
      Maciejewski. 2019b. A Visual Analytics Framework for             http://dx.doi.org/10.1111/j.1467-8659.2009.01440.x
      Spatiotemporal Trade Network Analysis. IEEE
      transactions on visualization and computer graphics 25,  [61] Wenchao Wu, Jiayi Xu, Haipeng Zeng, Yixian Zheng,
      1 (2019), 331–341. DOI:                                        Huamin Qu, Bing Ni, Mingxuan Yuan, and Lionel M Ni.
                                                                     2016. Telcovis: Visual exploration of co-occurrence in
        http://dx.doi.org/10.1109/TVCG.2018.2864844                  urban human mobility based on telco data. IEEE
                                                                     transactions on visualization and computer graphics 22,
[59] Xumeng Wang, Wei Chen, Jia-Kai Chou, Chris Bryan,               1 (2016), 935–944. DOI:
      Huihua Guan, Wenlong Chen, Rusheng Pan, and
      Kwan-Liu Ma. 2019a. GraphProtector: A Visual                     http://dx.doi.org/10.1109/TVCG.2015.2467194
      Interface for Employing and Assessing Multiple Privacy
      Preserving Graph Algorithms. IEEE transactions on        [62] Song Zhang, Cagatay Demiralp, Daniel F Keefe, Marco
      visualization and computer graphics 25, 1 (2019),              DaSilva, David H Laidlaw, Benjamin D Greenberg,
      193–203. DOI:                                                  Peter J Basser, Carlo Pierpaoli, Ennio Antonio Chiocca,
                                                                     and Thomas S Deisboeck. 2001. An immersive virtual
        http://dx.doi.org/10.1109/TVCG.2018.2865021                  environment for DT-MRI volume visualization
                                                                     applications: a case study. In Proceedings of the
[60] Niels Willems, Huub Van De Wetering, and Jarke J                conference on Visualization’01. IEEE, San Diego, CA,
      Van Wijk. 2009. Visualization of vessel movements. In          USA, 437–440. DOI:
      Computer Graphics Forum, Vol. 28. Wiley Online
                                                                       http://dx.doi.org/10.1109/VISUAL.2001.964545
