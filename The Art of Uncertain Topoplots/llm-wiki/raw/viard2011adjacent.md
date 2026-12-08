---
id: "viard2011adjacent"
title: "viard2011adjacent"
source_file: "The Art of Uncertain Topoplots/papers/candidates/juxtaposed-superimposed/viard2011adjacent.pdf"
source_sha256: "d09b02672c0ac5dee8067c95246f7329049326f0bc80d63c34e4e654e6e0db60"
extraction_format: 1
---

# viard2011adjacent — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Computers & Geosciences 37 (2011) 511–520

<a id="p001-b002"></a>

<!-- p001-b002 -->
Contents lists available at ScienceDirect

<a id="p001-b003"></a>

<!-- p001-b003 -->
Computers & Geosciences

<a id="p001-b004"></a>

<!-- p001-b004 -->
journal homepage: www.elsevier.com/locate/cageo

<a id="p001-b005"></a>

<!-- p001-b005 -->
Adjacent versus coincident representations of geospatial uncertainty:
Which promote better decisions?$

<a id="p001-b006"></a>

<!-- p001-b006 -->
Thomas Viard a,Ã, Guillaume Caumon a, Bruno Le´ vy b

<a id="p001-b007"></a>

<!-- p001-b007 -->
a Gocad Research Group, CRPG-CNRS, Nancy Universite´, Vandoeuvre-les-Nancy, France
b INRIA Lorraine, ALICE team, Villers-les-Nancy, France

<a id="p001-b008"></a>

<!-- p001-b008 -->
article info                      abstract

<a id="p001-b009"></a>

<!-- p001-b009 -->
Article history:                  3D geological models commonly built to manage natural resources are much affected by uncertainty
Received 2 December 2009          because most of the subsurface is inaccessible to direct observation. Appropriate ways to intuitively
Received in revised form          visualize uncertainties are therefore critical to draw appropriate decisions. However, empirical assess-
9 July 2010                       ments of uncertainty visualization for decision making are currently limited to 2D map data, while most
Accepted 9 August 2010            geological entities are either surfaces embedded in a 3D space or volumes.
Available online 9 November 2010
                                       This paper ﬁrst reviews a typical example of decision making under uncertainty, where uncertainty
Keywords:                         visualization methods can actually make a difference. This issue is illustrated on a real Middle East oil and
Uncertainty visualization         gas reservoir, looking for the optimal location of a new appraisal well. In a second step, we propose a user
User study                        study that goes beyond traditional 2D map data, using 2.5D pressure data for the purposes of well design.
Perception                        Our experiments study the quality of adjacent versus coincident representations of spatial uncertainty as
Transparency                      compared to the presentation of data without uncertainty; the representations’ quality is assessed in
                                  terms of decision accuracy. Our study was conducted within a group of 123 graduate students specialized
                                  in geology.

<a id="p001-b010"></a>

<!-- p001-b010 -->
& 2010 Elsevier Ltd. All rights reserved.

<a id="p001-b011"></a>

<!-- p001-b011 -->
1. Introduction                                                                 (e.g. chloropleth maps) and disregard 2.5D and 3D data that are
                                                                                routinely used in geological applications.
    Spatial uncertainty is present at multiple levels in subsurface
studies, from structural interpretation to dynamic ﬂow simulation. In           1.1. Contributions
geological modeling, a signiﬁcant endeavor has been made to sample
this uncertainty by producing several possible 3D geological realiza-               This work discusses the applications of two different visualiza-
tions instead of one best – and probably ﬂawed – deterministic model            tion methods for geological issues, i.e., adjacent versus coincident
(e.g., Arpat and Caers, 2007; Chambers and Yarus, 2006; Deutsch and             representations of geospatial uncertainty, and evaluates their
Tran, 2002; Hu, 2000). Visualizing such a population of 3D model                relative merits through an empirical user study. In this paper:
realizations is paramount for some applications such as assessing
risks of water table contamination due to anthropic pollution,                  1. We review a taxonomy of the multiple concepts encapsulated in
studying mechanical rock properties prior to the construction of                    the term ‘‘uncertainty’’ (Section 2.1), and discuss which strate-
large buildings (e.g., arch-gravity dams), or targeting of new drillholes           gies have been adopted so far to represent these concepts in a
to produce/discover natural resources in potentially high-pay areas.                meaningful way (Section 2.2). We further review studies about
                                                                                    the effects of uncertainty visualization on decision making
    While a large body of work proposes methods to visualize                        (Section 2.3).
spatial uncertainty, we need to improve our understanding on how
uncertainty is perceived and how it affects human decisions                     2. We present an example of uncertainty visualization method
(Harrower, 2003). An increasing number of studies address this                      (Section 3) with its use for a geological issue where uncertainty
issue (e.g., Evans, 1997; Leitner and Buttenﬁeld, 2000; Edwards and                 visualization can add value to decision making, i.e., the quest for
Nelson, 2001; Aerts et al., 2003; Deitrick and Edsall, 2006);                       the optimal location of a new appraisal well in a hydrocarbon
however, these experiments are currently limited to 2D data                         reservoir (Section 4). This issue is illustrated on a real middle-
                                                                                    east oil and gas ﬁeld. The source code and executables can be
   $Code available from server at http://www.gocad.org/www/research/freesoft        freely downloaded at our website.
ware.php.
                                                                                3. 123 graduate students in geoscience participated in a formal
   Ã Corresponding author. Tel.: +33 03 83 59 64 37; fax: + 33 03 83 59 64 60.      study to evaluate adjacent versus coincident uncertainty
     E-mail address: viard@gocad.org (T. Viard).

<a id="p001-b012"></a>

<!-- p001-b012 -->
0098-3004/$ - see front matter & 2010 Elsevier Ltd. All rights reserved.
doi:10.1016/j.cageo.2010.08.004

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
512                            T. Viard et al. / Computers & Geosciences 37 (2011) 511–520

<a id="p002-b002"></a>

<!-- p002-b002 -->
representations of 2.5D pressure data. The protocol of our study      Table 2
    is presented in Section 5, and results and implications are           Visual variables proposed by Bertin (1983), MacEachren (1992) and McGranaghan
    discussed in Section 6.                                               (1993).

<a id="p002-b003"></a>

<!-- p002-b003 -->
2. Background                                                             Visual variable Description

<a id="p002-b004"></a>

<!-- p002-b004 -->
2.1. Preliminary notions                                                  Location     (x,y) position of an element on the visual plane
                                                                          Size         Dimensions of an element
    What is uncertainty? Uncertainty is a complex, multi-faceted          Value        Local amount of black that is perceived
concept that can affect different parameters of a study for different     Grain        Local variation in the scale of the elements
reasons. Most authors agree to see uncertainty as a metadata              Color        Local hue and saturation
representing a lack of knowledge about a model or a piece of              Orientation  Local angle of the elements
information, but they encompass this characteristic into several          Shape        Combination of size and orientation
different notions such as error, accuracy, precision, completeness,       Focus        Power of attraction of an element to the eye
volume support, etc. Some authors even consider uncertainty as a          Realism      Perceptual similarity of an element to a real-world object
component of a broader concept, termed ‘‘data imperfection’’
according to Gershon (1998).                                              degree – and may be multivariate if either primary data or
                                                                          uncertainty are not deﬁned as scalar values; such a high data-
    Past research has proposed several formalizations of the notions      dimensionality calls for appropriate visualization methods
related to uncertainty. The US Geological Survey (USGS) propose a         (Rheingans and Landreth, 1995). A wide variety of visualization
Spatial Data Transfer Standard (SDTS) in which they include notions of    algorithms have been used to depict local uncertainty together
positional accuracy, attribute accuracy, logical consistency, comple-     with the value of interest in various ﬁelds, including GIS, meteor-
teness and lineage (USGS, 1977). Thomson et al. (2005) extend the         ology, oceanography or medical research (Griethe and Schumann,
SDTS with a typology of uncertainty that also integrates the concepts     2006; Pang, 2006; Johnson and Sanderson, 2003; Pang et al., 1997;
of currency, credibility, subjectivity and interrelatedness (see Table 1  MacEachren, 1992). Some of these research include adjacent
for a description of their typology) – the appropriateness of their       representations of uncertainty, i.e., uncertainty map being displayed
typology, revised after MacEachren et al. (2005), has been empirically    separately from the primary data, but most of them focus on
assessed and reﬁned by Roth (2009a) in the context of ﬂoodplain           coincident representations of uncertainty, i.e., representations
mapping under uncertainty. After discussions with experts involved        where uncertainty is integrated into the same display as the
in various scientiﬁc domains, Skeels et al. (2008) propose a hier-        primary data (MacEachren et al., 1998). Based on the work of
archical typology of uncertainty, with measure precision on the           Shortridge (1982), MacEachren (1995) further distinguishes
lowest level, completeness on the middle level and inferences on          between coincident integral representations of uncertainty, which
the highest level; they ﬁnd that notions of credibility and disagree-     directly alter the display of the primary data, and coincident
ment are transversal to these three levels.                               separable representations of uncertainty, which allow for selective
                                                                          attention to either variable.
    Uncertainty quantiﬁcation: Even if uncertainty were a clearly
deﬁned concept, the problem of its characterization would stand               Zuk and Carpendale (2006) evaluate the quality of several
still. Several impediments limit uncertainty characterization             uncertainty visualization methods based on the perception criteria
(Buttenﬁeld, 1993); for example, one participant interviewed by           developed by Bertin (1983), Tufte (2001) and Ware (2004). They
Skeels et al. (2008) highlighted that he may not be aware of the          notably work upon Bertin’s visual variables, which are location, size,
presence of uncertainty (which he called unknown unknows). Being          value, grain, color, orientation and shape (Table 2). MacEachren
aware of the presence of uncertainty is often not enough—in many          (1992) adds an eighth visual variable which he calls focus. He
scientiﬁc applications, there is a need to know the amount of             proposes different ways of manipulating focus through contour
uncertainty associated to the data. This is frequently related to the     crispness, ﬁll clarity, fog and resolution. McGranaghan (1993)
notion of error; however, the error compares a measured value to          further expands this set of perceptual variables with the notion
the actual value, which is often unknown (termed as known                 of realism, which is a signiﬁcant concern in computer graphics.
unknows in Skeels et al., 2008, i.e. uncertainty you are aware of,
but that cannot be measured).                                                 Some other authors apply criteria from the perception commu-
                                                                          nity to assess the quality of visualization methods – for example,
2.2. Uncertainty visualization                                            the uncertainty display should not obscure the display of the
                                                                          primary variable; also, visualization should use preattentive pro-
2.2.1. Theoretical framework                                              cessing1 to be understood at a glance (Healey et al., 1996; Tory and
    In uncertainty visualization, data are at least bivariate –           Mo¨ ller, 2004; Ware, 2004).

<a id="p002-b005"></a>

<!-- p002-b005 -->
consisting of a primary attribute and its associated uncertainty          2.2.2. Dedicated visualization methods
                                                                              This section provides a quick review of some existing uncer-
Table 1
Uncertainty typology. Adapted from Thomson et al. (2005).                 tainty visualization methods. It is not intended as a comprehensive
                                                                          state of the art, but rather as a set of examples of different separable
Uncertainty type  Description                                             versus integral methods.

<a id="p002-b006"></a>

<!-- p002-b006 -->
Accuracy/error    Deviation from the actual value                             Visually separable methods: Cedilnik and Rheingans (2000)
Precision         Resolution of the measurement                           overlay distorted wire-frame lines to the visualization as an
Completeness      Amount of missing information                           annotation of the uncertainty degree (Fig. 1a). Their work can be
Consistency       Coherency between pieces of information                 seen as a variation of Wright (1942), who suggests changing the
Lineage           Information history, from collection to presentation    value and grain of contour lines to display contour uncertainty.
Currency/timing   Extent to which pieces of information are up-to-date
Credibility       Reliability of the source                                    1 Preattentive processing is a perception mechanism inherent to our visual
Subjectivity      Amount of human judgments in the information            system that allows humans to perceive some features of a scene very quickly (less
Interrelatedness  Independence between pieces of information              than 200 ms according to Healey et al., 1996, which is the time required for eye
                                                                          movement) and without any need to focus on the scene.

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
T. Viard et al. / Computers & Geosciences 37 (2011) 511–520                             513

<a id="p003-b002"></a>

<!-- p003-b002 -->
Fig. 1. Visualizations of facies uncertainty on a channel dataset. (a) Uncertainty visualization with procedural annotation lines. The line width denotes the local uncertainty
degree. (b) Pattern-based uncertainty visualization with variable intensity. High-intensity areas have higher facies uncertainty. (c) Fill-clarity uncertainty visualization.
Blurred patterns indicate high facies uncertainty. (d) Color-coded facies uncertainty map. For ﬁgures (a), (b) and (c), yellow denotes sandy areas and blue denotes shaly areas.
(For interpretation of the references to color in this ﬁgure legend, the reader is referred to the web version of this article.)

<a id="p003-b003"></a>

<!-- p003-b003 -->
Using lines results in little of the primary data hidden by the                         deformation algorithm (Hu, 2000). This preserves the spatial
uncertainty display. Another method is the use of patterns,                             variability of Gaussian random ﬁelds in interpolated frames.
typically with a variable grain or intensity (Fig. 1b), as done by                      Davis and Keller (1997) create a patch-based animation of slope
Interrante (2000) along maps, Rhodes et al. (2003) along isosur-                        stability data. They especially focus on the integration of several
faces and Djurcilov et al. (2001) as a post-processing step of a                        sources of uncertainty such as soil type, soil characteristics or
volume rendering algorithm. Their approaches subdivide uncer-                           elevation values, using fuzzy logic and Monte-Carlo sampling
tainty space into a set of smaller ranges, each of which is assigned a                  methods. Dooley and Lavin (2007) propose an animated visualiza-
different pattern. This results in a categorization of uncertainty                      tion of plant hardiness zone maps, in which they consider
levels.                                                                                 uncertainties due to the data sampling density and to the selected
                                                                                        interpolation method. Their approach results in maps being dis-
    Visually integral methods: MacEachren (1992) uses focus in                          played sequentially.
geographical information systems (GIS), e.g., by changing the ﬁll
clarity of land-cover patterns based on their uncertainty degree                        2.3. Decision making under uncertainty
(Fig. 1c). Kosara et al. (2001) extend this notion to what they call
semantic depth of ﬁeld (SDOF). While classical image processing                             Representation of spatial uncertainty has little interest if it does
blurs objects based on their depth of ﬁeld, SDOF blurs objects                          not affect the way people think about their problems to improve
according to their relevance. Unlike most highlighting methods                          their decisions (Deitrick and Edsall, 2006). Improvements can
(Robinson, 2006), this de-emphasizes irrelevant objects in order to                     relate to accuracy, decision speed and conﬁdence in the results
put the focus on the most important ones.                                               (Harrower, 2003). Uncertainty was initially believed to clutter data
                                                                                        display, because of the burden introduced by additional informa-
    Animation methods: Animation methods use time to convey a                           tion (McGranaghan, 1993). However, studies performed by Leitner
sense of uncertainty.2 Fisher (1993) introduces an animation                            and Buttenﬁeld (2000) and Aerts et al. (2003) conclude that
method to convey a sense of uncertainty in soil maps; he selects                        embedding primary map data with uncertainty tends to actually
patches at random map locations through time and re-evaluates                           clarify the display. Their results are consistent with the ﬁndings of
the patch type based on the local soil types distribution. Srivastava                   Evans (1997) and Edwards and Nelson (2001), whose studies
(1994a) proposes animation to display a sequence of possible                            showed that users perform better with integrated uncertainty
models, using a modiﬁed p-ﬁeld algorithm. The frames of this                            displays than with separate maps. Sanyal et al. (2009) also found
animation can be ordered according to a relevant objective                              that uncertainty perception is not uniform, i.e., that the perception
function (Srivastava, 1994b). Ehlschlaeger et al. (1996) improve                        of low uncertainty locations differs from the perception of high
the interpolation schemes between keyframes as in the gradual                           uncertainty locations.

<a id="p003-b004"></a>

<!-- p003-b004 -->
2 Note that although animation is an integral method sensus-stricto, as the            Most of the experiments discuss the effects of user expertise
uncertainty display is fully integrated into the display of the primary data, we treat  on decision-making under uncertainty. There is no clear conse-
animation methods separately because they typically do not need any explicit            nsus in the literature whether the level of expertise may bias
measure of uncertainty.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
514                                       T. Viard et al. / Computers & Geosciences 37 (2011) 511–520

<a id="p004-b002"></a>

<!-- p004-b002 -->
decision-making under uncertainty; results from Kobus et al.              density with discrete uncertainty levels. Hence, the method
(2001) and Hope and Hunter (2007) suggest that participants’              removes the burden of deﬁning a discrete set of patterns, i.e.,
expertise inﬂuences their decisions, whereas Evans (1997) and             any relevant 2D pattern can be used in our implementation. We
Aerts et al. (2003) ﬁnd either little or no signiﬁcant difference         have tested several types of pattern empirically, e.g., fabric, grid,
between novices and experts. Roth (2009b) argues that these               circles, chessboard, etc. We generally use ‘‘fabric’’ patterns because
contradictory ﬁndings may come from the task complexity—the               they reproduce natural textures (Interrante, 2000) that make the
more complex, the greater the inﬂuence of the participant’s               pattern easy to recognize for most users. However, our tests were
expertise.                                                                performed with participants experienced in geomodeling. We
                                                                          therefore used a grid pattern in the user study, which is similar
    An increasing number of studies focus on the effects of               to grid wire-frames that participants were familiar with.
uncertainty visualization for decision-making, but most experi-
ments have been performed with 2D data, resulting in poor                     Control on the interference: The degree of interference between
knowledge about perception of 2.5D/3D data that are widely used           the pattern and the background color-coded property can be tuned
in geology. This work aims at bridging the gaps that exist with such
higher dimensional data.                                                  by replacing ap in color equation (1) with apu ¼ o Á ap, where
                                                                          oA ½0,1 is a constant user-deﬁned value. If o is close to 0, the
3. Uncertainty visualization design
                                                                          pattern should be hardly visible even at locations of maximum
    Our tests on participants and our case study were performed
using an implementation of the uncertainty visualization method           intensity I(u), whereas it should be clearly visible if o is close to 1
based on pattern transparency, as described below. Whereas a full-        (Fig. 2). In our experiments, we use an o value of 0.8 to prevent the
featured software with 3D support has been implemented in a
commercial geomodeling software, we provide an open-source                pattern from being over-perceived in the display.
package containing the source code, binaries and a technical                  Perception quality: We chose pattern-based uncertainty visua-
documentation of our GPU-accelerated implementation at http://
www.gocad.org/www/research/freesoftware.php.                              lization over other existing methods because of its high quality in
                                                                          terms of perception:
    Uncertainty visualization using pattern transparency: In our
experiments, we use transparency to convey a sense of uncertainty,         Interferences—Pattern-based uncertainty visualization has the
by compositing both the value and the color visual variables
(Zuk and Carpendale, 2006). We blend a predeﬁned pattern to                   advantage of being perceptually separable from the primary
the color-coded data, with a blending ratio expressed as a function           geological property; furthermore, the choice of adapted patterns
of uncertainty. This results in the pattern being visible at some             minimizes the hidden areas of the model, which is likely to result
interesting areas; for our problem, we chose to make the pattern              in lower interferences with the underlying color-coded data.
visible at high uncertainty areas to bring the attention of partici-
pants to these locations, because Sanyal et al. (2009) suggest that        Intuitive display—Transparency has proven to be highly con-
uncertainty perception is non-uniform.
                                                                              nected to the notion of uncertainty, resulting in an intuitive
    The blending ratio can be seen as a measure of the pattern                sign-vehicle for uncertainty (Griethe and Schumann, 2006;
intensity, noted I(u) where u corresponds to some local scalar                Grigoryan and Rheingans, 2004; Johnson and Sanderson,
uncertainty measure. For every single pixel, the blending results in          2003; MacEachren, 1992).
a ﬁnal RGB color Cf calculated as
                                                                           Preattentivity—Because blending the pattern affects the value of
Cf ¼ ð1Àap Á IðuÞÞ Á Ci þ ap Á IðuÞ Á Cp          ð1Þ
                                                                              the image, the local levels of uncertainty are likely to be
where Ci is the RGB color before applying the pattern, Cp is the RGB          processed preattentively.

<a id="p004-b003"></a>

<!-- p004-b003 -->
color of the pattern and ap is the pattern opacity at the current pixel.  4. Uncertainty visualization in geology: an example scenario

<a id="p004-b004"></a>

<!-- p004-b004 -->
Pattern deﬁnition: Our pattern-based uncertainty visualization            Since geoscientists typically face various types of uncertainty,
                                                                          uncertainty visualization algorithms can be valuable in many differ-
method is a variation of Rhodes et al. (2003), for our pattern uses       ent issues. In this section, we review one speciﬁc issue that frequently
transparency with continuous uncertainty values rather than               happens in the oil and gas industry – i.e., the quest for the optimal
                                                                          location of a new appraisal well – in order to provide a typical example
                                                                          of decision-making in geosciences. Appraisal wells primarily aim at
                                                                          gathering information about an unknown area of the subsurface, and

<a id="p004-b005"></a>

<!-- p004-b005 -->
ω =0                                 ω =0.2  ω =0.4                  ω =0.6  ω =0.8               ω =1

<a id="p004-b006"></a>

<!-- p004-b006 -->
Fig. 2. Average porosity map on a stratigraphic layer, blended with ‘‘fabric’’ pattern with several values of o. Top: whole layer without pattern. Bottom: zooms with different
values of o.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
T. Viard et al. / Computers & Geosciences 37 (2011) 511–520                            515

<a id="p005-b002"></a>

<!-- p005-b002 -->
are typically drilled at the early steps of the assessment of a reservoir.
This example is illustrated on the Nan1 reservoir.3 We ﬁrst describe
the geological context of the Nan1 ﬁeld (Section 4.1) and the
uncertainty characterization workﬂow (Section 4.2), before discuss-
ing the well locations which are geologically relevant (Section 4.3).

<a id="p005-b003"></a>

<!-- p005-b003 -->
4.1. The Nan1 ﬁeld                                                                     Fig. 3. Two sections of a synthetic geological model showing stacked paleo-
                                                                                       channels with different channel densities. Left: the low channel density results
    Nan1 is a Middle East onshore oil and gas ﬁeld, covering                           in signiﬁcant facies heterogeneity as in the W formation. Right: the high channel
approximately 20 km2. Oil is accumulated in a structural trap                          density results in an almost homogeneously sandy medium as in the B formation.
made of low permeability faults and folded strata. The reservoir is
located in two stratigraphic formations, named B and W.                                zone with moderate uncertainty, which is often preferred when the
                                                                                       reservoir is about to enter the production phase. Our visualization
    The B formation was formed in a channeled deltaic environ-                         methods may be valuable for both approaches, as both require to
ment. It shows a lot of sand bodies stacked on each other, with a                      know about the local uncertainty degree.
good potential in oil and gas content. The B formation is quite
homogeneous due to the high density of sand bodies (Fig. 3),                               The Nan1 reservoir shows complex and highly non-linear
resulting in a low spatial uncertainty degree on the location of                       structures, such as channels, faults and folds. Only three appraisal
sand-rich areas.                                                                       wells were drilled so far, which is clearly not sufﬁcient to highlight
                                                                                       the properties of the reservoir. Minimizing reservoir uncertainty is
    The W formation was formed in a ﬂuvial environment. The                            thus more valuable than minimizing the risk of drilling in a low-pay
density of sand bodies is much less favorable and lateral hetero-                      area at this step. Reservoir engineers may be interested in a better
geneity is signiﬁcant. There is thus a higher uncertainty degree on                    estimation of the hydrocarbon reserves, typically by ﬁnding the
the location of reservoir rocks. The W formation is estimated to                       oil–water contact. To avoid future overcosts, they may also
contain between 10% and 20% of the oil in place. A better estimation                   consider conversion of appraisal wells later in the development
of the net-to-gross is therefore a worthy challenge, and may help                      of the ﬁeld, which requires speciﬁc care about the placement of the
improving the oil production.                                                          well. For instance, a water-injection well should be placed so that
                                                                                       water could sweep oil toward a production well, which means that
4.2. Uncertainty characterization                                                      there should not be any low-permeability zone in-between. Special
                                                                                       attention must be paid to faults, which can act either as drains or
    In this study, we focus on the W formation because its                             seals, and to the elevation of the reservoir top. Injectors should also
evaluation is very sensitive to spatial uncertainty. Because the W                     be located at the boundaries of high-pay areas, so that no oil is lost
formation was deposited in a clastic ﬂuvial environment, we model                      being swept in areas without production wells.
the facies with the Fluvsim object-based stochastic method
(Deutsch and Tran, 2002), which reproduces the geometry of                                 Uncertainty visualization: We applied our pattern-based uncer-
complex channelizing sand bodies (Journel et al., 1998). We                            tainty visualization (Section 3) to a layer of the Nan1 ﬁeld (Fig. 4) in
represent two different facies, the channels and the ﬂood plain.                       order to determine the location of a new appraisal well. Note that
These sedimentary bodies are conditioned to the observations                           for a truly optimal well location, this study should be performed on
collected along three existing appraisal wells, and honor analog                       all of the layers of the reservoir.
geological observations (sinuosity, height, width, etc.).
                                                                                           Using the criteria deﬁned earlier, we were able to deﬁne two
    For each rock type simulation, we then simulate the petrophy-                      possible well locations in the Nan1 model. Location A is on the
sical properties using statistics inferred from core samples. The                      boundary of an area with reasonably high expected porosity, so
ﬂoodplain porosity is considered constant, but the channels show a                     that the appraisal well may ﬁnally be converted into a water-
higher variability and are therefore simulated using a stochastic                      injector. This location is quite deep, however, which means there is
algorithm. In this study, we use sequential Gaussian simulation                        a high risk to miss the oil-saturated zone. Location B has a higher
conditioned to well data. The number of realizations is a trade-off                    position, and is therefore more likely to reach hydrocarbons. Its
between the accuracy of the uncertainty sampling and the CPU cost                      expected porosity is high, so that the appraisal well could be
of the realizations’ generation and storage. In this example, we set                   converted into a producing well on further developments. It may
the cursor to 100 realizations.                                                        nevertheless be affected by the southern fault permeability, i.e.,
                                                                                       turning it into a producer would result in low hydrocarbon
    After the generation of the set of realizations, it is possible to                 production if the fault has a sealing effect.
compute some uncertainty metrics at every single spatial location
of the model. We use a normalized standard deviation metric on the                     4.4. Discussion
set of porosity realizations.
                                                                                           On this simple example, uncertainty visualization algorithms
4.3. Optimal well location                                                             were used to support the choice of a new appraisal well location, as
                                                                                       they could carry information about the porosity and its associated
    Appraisal well criteria: To bring as much value as possible, an                    uncertainty at once. Secondary objectives of the appraisal well
appraisal well should ideally reach high-pay areas with a high                         should, however, still be assessed by an expert geologist, as the
uncertainty. These requirements conﬂict with each other, since a                       location of the well is not solely based on the degree of uncertainty.
high-pay area with high uncertainty could actually turn out to be a                    Furthermore, the beneﬁts of uncertainty visualization are not
low-pay area when drilled. Hence, geoscientists have to decide                         limited to data exploration: uncertainty visualization should also
between drilling in an area with a high uncertainty degree where
most is unknown, which is typically valuable at the early steps of
reservoir characterization, or drilling in an expectedly high-pay

<a id="p005-b004"></a>

<!-- p005-b004 -->
3 Courtesy of Total. For conﬁdentiality reasons, all names and scales related to
the reservoir have been modiﬁed.

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
516  T. Viard et al. / Computers & Geosciences 37 (2011) 511–520

<a id="p006-b002"></a>

<!-- p006-b002 -->
Fig. 4. Visualization of a faulted geological layer of the Nan1 ﬁeld showing both the average porosity (color) and its associated uncertainty (pattern intensity). Areas where
pattern is visible have high uncertainty degree. The paths of the ﬁrst appraisal wells are represented as red lines, with a derrick glyph showing their head location. The gray
translucent planes correspond to important faults which split the model into several compartments (minor fault planes are not represented). Locations A and B are two
possible candidates for the drilling of a new appraisal well, assessed using local uncertainty behavior and domain-dependent knowledge (possible well reconversion in the
production phase). (For interpretation of the references to color in this ﬁgure legend, the reader is referred to the web version of this article.)

<a id="p006-b003"></a>

<!-- p006-b003 -->
be seen as a way to communicate results to a non-expert audience,        5.1.2. Model and technical background
in a clear and intuitive manner.                                             The Cloudspin model: The study used a pressure data set generated

<a id="p006-b004"></a>

<!-- p006-b004 -->
5. Methodology                                                           in the Cloudspin reservoir.4 The Cloudspin reservoir is an oil and gas
                                                                         ﬁeld, whose expected production results were simulated with 27 ﬂow
    This section describes our methodology during the user study         simulations—the low number of simulations is due to the large CPU
design. It is organized around two main axes: (i) the protocol of the    power requirements of ﬂow simulations. As the local pressure around
user study (Section 5.1) and (ii) the methods used for the analysis of   the production well is lower than the reservoir pressure, the hydro-
the answers (Section 5.2). Results are discussed in Section 6.           carbons passively ﬂow toward the production well. However, the
                                                                         simulations were performed with several realizations of permeability
5.1. Protocol                                                            and various Pressure–Volume–Temperature tables as input para-
                                                                         meters. As the viscosity of the hydrocarbons and the rocks perme-
    Our user study was designed to determine whether uncertainty         ability varies, so will the local speed of the hydrocarbons’ ﬂow,
visualization tools affect decision-making, and if they do, to           resulting in different reservoir production outcomes. Uncertainty was
determine whether adjacent or coincident displays perform better         sampled using all simulated pressure ﬁelds taken at a speciﬁc time-
than the other.                                                          step of the simulation, then quantiﬁed with a normalized standard
                                                                         deviation metric (also termed variation coefﬁcient). The area of high
5.1.1. Participants                                                      uncertainty highlights the possible boundaries of the depleted area at
    Our study involved 123 participants with a background in             this time-step.

<a id="p006-b005"></a>

<!-- p006-b005 -->
geology, including one domain expert, 5 PhD students from the                Pressure in well design: In this user study, participants were
CRPG-CNRS laboratory and 117 MSc students from the Ecole                 required to consider the development of water-injection wells. The
Nationale Supe´ rieure de Ge´ ologie. The domain expert was a            goal of such wells is to sweep oil toward the production well, resulting
professional of the oil and gas industry; his level of expertise can     in improved production results. However, the possible local over-
be considered as excellent. The 5 PhD students had a variety of          pressure must be studied prior to drilling a new well, so that the well
different backgrounds; their level of expertise in over-pressured        head counterbalances overpressure at any time. Incorrect estimation
reservoirs ranges from fair to good. The 117 MSc students were           of the overpressure may result in a blow up of the well head, putting
involved in geological thematics, but could not be considered as         human lives at risk and destroying costly equipment.
domain experts at this step of their training; their level of expertise
ranges from low to fair. Note that participants were selected for        5.1.3. User study description
logistical reasons rather than because of their expertise.                   We split the participants into three groups. All participants were

<a id="p006-b006"></a>

<!-- p006-b006 -->
asked the same questions, but were provided with different

<a id="p006-b007"></a>

<!-- p006-b007 -->
4 Data courtesy of Schlumberger and model courtesy of Paradigm.

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
T. Viard et al. / Computers & Geosciences 37 (2011) 511–520               517

<a id="p007-b002"></a>

<!-- p007-b002 -->
Fig. 5. Pictures of the Cloudspin reservoir provided with the user study. Top left: average pressure map (available to groups 1 and 2). Top right: uncertainty map (available to
group 2). Bottom: average pressure map with uncertainty (available to group 3).

<a id="p007-b003"></a>

<!-- p007-b003 -->
pictures of the reservoir depending on the group to which they            center or west of the reservoir main panel. This question was
belonged (Fig. 5), as suggested in Deitrick and Edsall (2006). The        intended as a simple map reading test, in order to assess and
ﬁrst group was given pressure data only, the second group pressure        compare the groups’ abilities.
and uncertainty data displayed separately, and the third group
pressure and uncertainty data in a single display using our pattern           The second question required participants to compare well
transparency visualization method. The images were taken in the           locations A and B in terms of worst possible overpressure. Location
same conditions for all three groups; all were given short written        A showed higher pressure than location B, but associated uncer-
explanations about the geological background and the risks                tainty was lower. We designed this question to study how
associated to incorrect overpressure estimation (Section 5.1.2).          uncertainty could affect decision in binary choices, and whether
All materials were provided as colored paper prints; we ensured           the way uncertainty is presented could inﬂuence decisions.
that images were printed with high quality and that colors were
correctly approximated by the printer.                                        In the third question, participants were asked to rank well
                                                                          locations D, E, F, G and H from lowest to highest possible over-
    Question design: Because all participants were asked the same         pressure. The goal of this question is quite similar to question 2, but
questions, we assume that any statistical difference in the answers       involves much more qualitative decision making, as quantifying
between the groups would come from the data that were provided.           the worst possible pressure for each of the ﬁve wells may be
To be valid, this assumption requires that (i) all groups have            difﬁcult to achieve in a limited amount of time.
participants with comparable skills and (ii) a signiﬁcant amount of
answers is collected for each group, so that the statistics are not       5.2. Analysis
biased by random behaviors. To meet these requirements, (i) we
designed a question meant to compare the groups’ abilities and                The analysis of the answers was performed using different
(ii) we tried to reach as many participants as possible and assigned      statistical tools. The summary of the tools we used is listed below
them to either group with equal probability, so that the groups           on a question-per-question basis.
were approximately the same size.
                                                                          Question 1. It was analyzed using a simple percentage of correct
    Description and goal of the questions: Participants were asked three  vs. incorrect answers. Although this method does not allow for
different questions with increasing complexity. In the ﬁrst question,     advanced statistical testing of the distribution of the answers, the
participants were asked to indicate in which area of the reservoir        large number of correct answers made more sophisticated testing
pressure was the highest, given three possible choices—east,              methods useless (Section 6).

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
518                                                               T. Viard et al. / Computers & Geosciences 37 (2011) 511–520

<a id="p008-b002"></a>

<!-- p008-b002 -->
Question 2. The results of question 2 were analyzed with the                       guarantees that our group assignment process did not introduce
Wilcoxon (1945) signed-rank test, which was chosen because it                      any bias in terms of map-reading skills. The four participants with
does not assume any type of distribution for the answers (non-                     incorrect answers were discarded in questions 2 and 3 for addi-
parametric test).                                                                  tional safety.

<a id="p008-b003"></a>

<!-- p008-b003 -->
The Wilcoxon test compares two sets of samples, assuming that                  Question 2. Results: Distribution of the answers in question 2 were
they come from the same distribution (H0 hypothesis). We then                      compared using statistical hypothesis testing; answer rates are
compute the conditional probability piÀj of the answers of groups i                reported in Fig. 6, and probabilities that answers are sampled from
                                                                                   similar distributions under the H0 hypothesis are reported in
and j under H0. If piÀj is below a threshold a, the H0 hypothesis is               Table 4. We found that groups 2 and 3 have statistically similar
                                                                                   answers, while group 1 differs from both groups 2 and 3.
rejected, i.e. we make the choice to consider that groups i and j have
statistically different answers. We compared the answers of groups                    Interpretation: Group 1 had no information about the local
                                                                                   uncertainty, while groups 2 and 3 were provided with uncertainty
1, 2 and 3 with a threshold a of 0.01.                                             maps. Hence, we interpret these results as the effects of uncertainty
                                                                                   on decision-making. This conclusion is similar to the studies
Question 3. For the analysis of question 3, we have computed the                   performed by Leitner and Buttenﬁeld (2000) and Deitrick and
                                                                                   Edsall (2006). Note that all groups have the same level of accuracy
error between the answer and the actual order. This error is                       for that question since wells A and B have very similar worst
                                                                                   possible pressures, i.e., 10.50 bar for well A and 10.42 bar for well B.
computed as the sum of the errors for each well, as detailed in
                                                                                      The way uncertainty is presented has no clear effect on the
Eq. (2). It can be seen as the total pressure mismatch between the                 answers of this question. We believe this is connected to the
                                                                                   question complexity; indeed, it is quite easy to quantify pressure
answer and the actual maximum possible pressure of the reservoir,                  and uncertainty at only two well locations, no matter whether
                                                                                   uncertainty is presented jointly or separately.
i.e. the error acts as a measure of the perception mismatch:
                                                                                   Question 3. Results: The results of question 3 are reported in

<a id="page-009"></a>

## PDF page 9

_[No extractable text on this page.]_

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
0  if  wells  i  and  j  are  correctly  ordered       Table 5; they show that group 1 was closer to the actual pressure

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
ordering than group 3, who in turn performed better than group 2.
     X   X                                                                         The Wilcoxon test showed that answers of groups 1 and 3 have
E ¼

<a id="page-012"></a>

## PDF page 12

_[No extractable text on this page.]_

<a id="page-013"></a>

## PDF page 13

_[No extractable text on this page.]_

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
AbsðP ð2Þ iÀPjÞ otherwise                                                  similar distribution patterns under the H0 hypothesis, while
     i A O j A O,j a i                                                             answers of group 2 differ from the two other groups (Table 6).

<a id="p014-b002"></a>

<!-- p014-b002 -->
where E is the error, O is the set of well locations [well1 ¼D,                       Interpretation: The average error results suggest that a visualiza-
well2 ¼ E, well3 ¼ F, well4 ¼ G, well5 ¼ H] and Pi is the maximum                  tion which integrates a joint display of uncertainty is clearer than
possible pressure at well i.                                                       two separate visualizations for data and uncertainty for qualitative
                                                                                   choices, but that it still occludes part of the primary information
    The average error of a group allows to determine whether the                   present in the map. However, looking at the conﬁdence interval
selected visualization method improves or clutters perception.
Furthermore, we applied the Wilcoxon signed-rank test to the
distribution of the errors, in order to highlight common answer
patterns between groups.

<a id="p014-b003"></a>

<!-- p014-b003 -->
6. Results and discussion                                                          Table 4
                                                                                   Comparison between the distribution of the answers in question 2.
6.1. Interpretation of the results
                                                                                   Groups compared p(similar distributions j H0) Conclusion
    This section provides detailed description of the results we
obtained and their implications for each question.                                 Groups 1 and 2                   p1–2 ¼ 0.0007            Different distributions
                                                                                   Groups 1 and 3                   p1–3 ¼ 0.0053            Different distributions
Question 1. Results: Within the 123 participants to the study, more                Groups 2 and 3                   p2–3 ¼ 0.3501            Similar distributions
than 96% answered correctly to the ﬁrst question. We analyzed the
correct answer rates for each group; results are reported in Table 3.
Participants with incorrect answers were all MSc students.

<a id="p014-b004"></a>

<!-- p014-b004 -->
Interpretation: The large majority of the participants were able to
read the data they were provided with. We found that all three
groups had an equivalent ability to read the pressure map, which

<a id="p014-b005"></a>

<!-- p014-b005 -->
Table 3                                                                            Table 5
Correct answer rate in question 1.                                                 Average perception mismatch for each group in question 3.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Group                       Correct answer                Answer     Incorrect
                            rate (%)                      count      answer count
                                                                                   Group                            Average mismatch (kbar)   Deviation (kbar)
                                                          41         2
Group 1                      95.1                         40         2             Group 1                          0.59                      7 0.23
Group 2                      95.0                         42         0             Group 2                          2.60                      7 0.31
Group 3                     100.0                                                  Group 3                          1.00                      7 0.35

<a id="p014-b007"></a>

<!-- p014-b007 -->
Group 1                                                                Well A Well B
                                             Group 2
                                             Group 3        10%      20% 30% 40% 50% 60% 70%                        80%        90%  100%

<a id="p014-b008"></a>

<!-- p014-b008 -->
0%                    Fig. 6. Answer rates for question 2.

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
T. Viard et al. / Computers & Geosciences 37 (2011) 511–520  519

<a id="p015-b002"></a>

<!-- p015-b002 -->
Table 6                                                                7. Conclusion
Comparison between the distribution of the answers in question 3.
                                                                           This paper aimed at answering the following questions:
Groups compared p(similar distributions j H0) Conclusion                   Does uncertainty visualization inﬂuence decision making? Since
                                                                       this question has already received a positive answer in the
Groups 1 and 2  p1–2 ¼ 0.0002  Different distributions                 literature, we see this test as a cross-check of the consistency of
Groups 1 and 3  p1–3 ¼ 0.9957  Similar distributions                   our study, rather than as a new result. The second question of our
Groups 2 and 3  p2–3 ¼ 0.0043  Different distributions                 study revealed different answer patterns whether participants
                                                                       were aware of uncertainty or not, which suggests that uncertainty
about the average error for groups 1 and 3, we found a non-empty       visualization does have an inﬂuence on decision making; hence,
intersection, i.e. both groups may actually be at the same level of    our results agree with the ﬁndings of previous studies.
perception quality.                                                        Is there a difference in terms of decision-making accuracy between
                                                                       coincident and adjacent displays of spatial uncertainty? Our study
   This hypothesis was checked using the Wilcoxon signed-rank          resulted in contradictory ﬁndings about the inﬂuence of the way
test; we found that answers of groups 1 and 3 had similar              uncertainty is displayed: our second question resulted in similar
distribution patterns under the H0 hypothesis, i.e., that they are     results for adjacent and coincident displays, while our third question
actually sampled from the same initial distribution. This result       highlighted signiﬁcant differences between the two methods. We
implies that the average error difference between groups 1 and 3       interpret these different results as a consequence of the increasing
may actually be an artifact, possibly coming from a heterogeneous      complexity of the tasks participants had to perform; the second
sampling of the participants, but more likely coming from random       question was simple enough to be carried out with adjacent displays,
behaviors. This suggests that the joint display of uncertainty         while the third question involved complex multi-location assess-
presented in this paper has the same level of clarity than the         ments, for which adjacent maps introduced a perceptual and
map by itself, i.e., that this joint display of uncertainty does not   cognitive overload (Harrower, 2003). This suggests that the way
clutter the perception.                                                uncertainty is presented actually inﬂuences user perception; hence,
                                                                       visualizations dedicated to real-world applications should aim at
   Conversely, the average error obtained for group 2 suggests that a  using compact representations of the information in order to mini-
separate display of the data and the uncertainty obscures percep-      mize cognitive burdens for the users.
tion when compared to the other methods; the Wilcoxon test                 Does uncertainty visualization act to clarify or to clutter the display of
conﬁrms that group 2 does not share common distribution patterns       uncertain data? The third question studied the accuracy of the
with any other group.                                                  answers with respect to the actual value presented on the display;
                                                                       it has shown that data presented without uncertainty and coincident
6.2. Discussion                                                        displays of uncertainty shared the same answer patterns and were
                                                                       close to the best decision, i.e., that uncertainty visualization can
    While the setup of the user study allowed us to answer some of     present a large amount of information in compact displays without
the questions we were investigating, some technical, material or       obscuring the important structures in the data. This assertion has to
organizational issues prevented us from gathering some interest-       be contrasted with the results of adjacent uncertainty displays, where
ing pieces of information. This part discusses the limitations of our  decisions were much less accurate. This once again points out that
methodology.                                                           only careful design of uncertainty visualizations, with minimal
                                                                       burden on the user, can actually add value to the decisions.
    Decision-making speed: Our study was practically distributed as        Is the perception of 2.5D/3D data different from the perception of 2D
a paper form that could be ﬁlled in a limited amount of time.          map data in presence of uncertainty? The results of our study are
Unfortunately, those conditions did not allow us to measure the        generally consistent with the previous research on this topic, e.g.,
time participants took on each question, since the form was            Leitner and Buttenﬁeld (2000) and Deitrick and Edsall (2006), which
distributed to large groups of participants at once. We were only      suggests there is no signiﬁcant difference in the perception of 2.5D
able to limit the total amount of time available to answer all the     data as compared to traditional map data. However, our experiments
questions. Time measures would have allowed statistical testing of     did not include any testing of actual 3D data. Exploration of 3D data
the decision-making speed between groups, which could have been        substantially differs from exploration of 2D/2.5D data, because it
seen as a ﬁrst approximation of the intuitiveness of each approach.    typically involves more user interactions, e.g., moving the view point,
                                                                       zooming some particular areas or changing the lights. While such
    Participants’ representativity: More than 95% of the participants  interactions increase the complexity of the logistics of user study
were MSc students; hence, the population used in our experiment        design, they may inﬂuence the way uncertainty is perceived in the
clearly suffered from a lack of domain experts. According to Roth      data. Furthermore, results from Sanyal et al. (2009) show that it was
(2009b) the task complexity strengthens the inﬂuence of the            signiﬁcantly harder for users to assess uncertainty on 2D data than on
participant’s expertise. Our experiments involved well targeting,      1D data; a similar ascending complexity can thus be expected when
which is indeed a challenging task. Hence, it is reasonable to expect  jumping from 2D/2.5D data to 3D data. Hence, we consider that the
a bias in the results of our user study, even though the limited       question of user perception on volumes is open; understanding how
number of experts does not allow statistical testing of this           3D uncertainties can be seen is a fundamental issue that still needs to
hypothesis.                                                            be answered in order to produce efﬁcient uncertainty visualizations
                                                                       for geological applications, but also for other scientiﬁc domains such
    Statistical relevance: In our experiments, participants were       as medical research, meteorology or oceanography.
evenly distributed into three groups who were asked the same
set of three questions, each group having access to a different        Acknowledgements
visualization method. This methodology avoids learning bias, but
limits the number of questions that can be tested, hence decreases         We want to express our acknowledgment to all the participants
the statistical relevance of the study. We could have provided the     of the user study, and to Irina Panﬁlova for her useful pieces of
three visualization methods in a random order to each participant,
which would have increased our pool of answers while minimizing
the effects of learning bias.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
520  T. Viard et al. / Computers & Geosciences 37 (2011) 511–520

<a id="p016-b002"></a>

<!-- p016-b002 -->
advice when designing the user study. We also thank the anon-                           Johnson, C., Sanderson, A., 2003. A next step: visualizing errors and uncertainty. IEEE
ymous reviewers for their suggestions to improve this paper.                                 Computer Graphics and Applications 23 (5), 6–10.

<a id="p016-b003"></a>

<!-- p016-b003 -->
We thank Total for providing the Nan1 model used in the case                        Journel, A., Gundeso, R., Gringarten, E., Yao, T., 1998. Stochastic modelling of a ﬂuvial
study, and Paradigm for providing the Cloudspin uncertainty model                            reservoir: a comparative review of algorithms. Journal of Petroleum Science and
used in the user study—many thanks to Alexandre Hugot and                                    Engineering 21 (1), 95–121.
Emmanuel Gringarten for their work and explanations on the
Cloudspin model. We also acknowledge Paradigm for providing the                         Kobus, D., Proctor, S., Holste, S., 2001. Effects of experience and uncertainty during
Gocad software and developer API. This research is part of a PhD                             dynamic decision making. International Journal of Industrial Ergonomics 28 (5),
thesis funded by the Gocad consortium. All the members of the                                275–290.
consortium are hereby acknowledged for their support.
                                                                                        Kosara, R., Miksch, S., Hauser, H., 2001. Semantic depth of ﬁeld. In: Proceedings of the
    This is CRPG-CNRS contribution no. 2044.                                                 IEEE Symposium on Information Visualization, pp. 97–104.

<a id="p016-b004"></a>

<!-- p016-b004 -->
References                                                                              Leitner, M., Buttenﬁeld, B., 2000. Guidelines for the display of attribute certainty.
                                                                                             Cartography and Geographic Information Science 27 (1), 3–14.
Aerts, J., Clarke, K., Keuper, A., 2003. Testing popular visualization techniques for
     representing model uncertainty. Cartography and Geographic Information             MacEachren, A., 1992. Visualizing uncertain information. Cartographic Perspective
     Science 30 (3), 249–262.                                                                13, 10–19.

<a id="p016-b005"></a>

<!-- p016-b005 -->
Arpat, G.B., Caers, J., 2007. Conditional simulation with patterns. Mathematical        MacEachren, A., 1995. How Maps Work. Guilford Press, New York.
     Geology 39 (2), 177–203.                                                           MacEachren, A., Brewer, C., Pickle, L., 1998. Visualizing georeferenced data:

<a id="p016-b006"></a>

<!-- p016-b006 -->
Bertin, J., 1983. Semiology of Graphics. The University of Wisconsin Press.                  representing reliability of health statistics. Environment and Planning A 30,
Buttenﬁeld, B., 1993. Representing data quality. Cartographica: The International            1547–1562.
                                                                                        MacEachren, A., Robinson, A., Hopper, S., Gardner, S., Murray, R., Gahegan, M.,
     Journal for Geographic Information and Geovisualization 30 (2), 1–7.                    Hetzler, E., 2005. Visualizing geospatial information uncertainty: what we
Cedilnik, A., Rheingans, P., 2000. Procedural annotation of uncertain information. In:       know and what we need to know. Cartography and Geographic Information
                                                                                             Science 32 (3), 139–161.
     Proceedings of the 11th IEEE Visualization 2000 Conference (VIS 2000).             McGranaghan, M., 1993. A cartographic view of spatial data quality. Cartographica:
Chambers, R., Yarus, J., 2006. Practical geostatistics—an armchair overview for              The International Journal for Geographic Information and Geovisualization
                                                                                             30 (2), 8–19.
     petroleum reservoir engineers. Journal of Petroleum Technology Distinguished       Pang, A., 2006. Visualizing uncertainty in natural hazards. Risk Assessment,
     Author Series 58 (11), 78–86.                                                           Modeling and Decision Support 14, 261–294.
Davis, T., Keller, C., 1997. Modelling and visualizing multiple spatial uncertainties.  Pang, A., Wittenbrink, C., Lodha, S., 1997. Approaches to uncertainty visualization.
     Computers and Geosciences 23 (4), 397–408.                                              The Visual Computer 13 (8), 370–390.
Deitrick, S., Edsall, R., 2006. The inﬂuence of uncertainty visualization on decision   Rheingans, P., Landreth, C., 1995. Perceptual principles for effective visualizations.
     making: an empirical evaluation. In: Progress in Spatial Data Handling, 12th            In: Grinstein, G., Levkowitz, H. (Eds.), Perceptual Issues in Visualization.
     International Symposium on Spatial Data Handling, pp. 719–738.                          Springer-Verlag, pp. 59–73.
Deutsch, C., Tran, T., 2002. Fluvsim: a program for object-based stochastic modeling    Rhodes, P., Laramee, R., Bergeron, R., Sparr, T., 2003. Uncertainty visualization
     of ﬂuvial depositional systems. Computers and Geosciences 28 (4), 525–535.              methods in isosurface rendering. In: EUROGRAPHICS 2003 Short Papers,
Djurcilov, S., Kim, K., Lermusiaux, P., Pang, A., 2001. Volume rendering data with           pp. 83–88.
     uncertainty information. In: Proceedings of the EG+ IEEE VisSym on Data            Robinson, A., 2006. Highlighting techniques to support geovisualization. In:
     Visualization, pp. 243–252.                                                             Proceedings of the ICA Workshop on Geovisualization and Visual Analytics.
Dooley, M., Lavin, S., 2007. Visualizing method-produced uncertainty in isometric       Roth, R., 2009a. A qualitative approach to understanding the role of geographic
     mapping. Cartographic Perspectives 56, 17–36.                                           information uncertainty during decision making. Cartography and Geographic
Edwards, L., Nelson, E., 2001. Visualizing data certainty: a case study using                Information Science 36 (4), 315–330.
     graduated circle maps. Cartographic Perspectives 38, 19–36.                        Roth, R., 2009b. The impact of user expertise on geographic risk assessment under
Ehlschlaeger, C., Shortridge, A., Goodchild, M., 1996. Visualizing spatial data              uncertain conditions. Cartography and Geographic Information Science 36 (1),
     uncertainty using animation. Computers & Geosciences 23 (4), 387–395.                   29–43.
Evans, B., 1997. Dynamic display of spatial data-reliability: does it beneﬁt the map    Sanyal, J., Zhang, S., Bhattacharya, G., Amburn, P., Moorhead, R., 2009. A user study to
     user? Computers and Geosciences 23 (4), 409–422.                                        compare four uncertainty visualization methods for 1D and 2D datasets. IEEE
Fisher, P., 1993. Visualizing uncertainty in soil maps by animation. Cartographica:          Transactions on Visualization and Computer Graphics 15 (6), 1209–1218.
     The International Journal for Geographic Information and Geovisualization          Shortridge, B., 1982. Stimulus processing models from psychology: can we use them
     30 (2), 20–27.                                                                          in cartography? Cartography and Geographic Information Science 9 (2),
Gershon, N., 1998. Visualization of an imperfect world. IEEE Computer Graphics and           155–167.
     Applications 18 (4), 43–45.                                                        Skeels, M., Lee, B., Smith, G., Robertson, G., 2008. Revealing uncertainty for
Griethe, H., Schumann, H., 2006. The visualization of uncertain data: methods and            information visualization. In: Proceedings of the Working Conference on
     problems. In: Proceedings of SimVis 2006, SCS Publishing House, pp. 143–156.            Advanced Visual Interfaces. ACM, pp. 376–379.
Grigoryan, G., Rheingans, P., 2004. Point-based probabilistic surfaces to show          Srivastava, R., 1994a. The visualization of spatial uncertainty. In: Yarus, J.M.,
     surface uncertainty. IEEE Transactions on Visualization and Computer Graphics,          Chambers, R.L. (Eds.), The Visualization of Spatial Uncertainty, Stochastic
     546–573.                                                                                Modeling and Geostatistics: Principles, Methods, and Case Studies, American
Harrower, M., 2003. Representing uncertainty: Does it help people make better                Association of Petroleum Geologists, pp. 339–345.
     decisions? In: UCGIS Workshop: Geospatial Visualization and Knowledge              Srivastava, R.M., 1994b. The interactive visualization of spatial uncertainty. SPE
     Discovery Workshop, National Conference Center, Landsdowne, VA, November,               27965, pp. 87–95.
     pp. 18–20.                                                                         Thomson, J., Hetzler, E., MacEachren, A., Gahegan, M., Pavel, M., 2005. A typology for
Healey, C., Booth, K., Enns, J., 1996. High-speed visual estimation using preattentive       visualizing uncertainty. In: Proceedings of the SPIE, vol. 5669, pp. 146–157.
     processing. Transactions on Computer–Human Interaction 3 (2), 107–135.             Tory, M., Mo¨ ller, T., 2004. Human factors in visualization research. IEEE Transactions
Hope, S., Hunter, G., 2007. Testing the effects of thematic uncertainty on spatial           on Visualization and Computer Graphics 10 (1).
     decision-making. Cartography and Geographic Information Science 34 (3),            Tufte, E., 2001. The Visual Display of Quantitative Information, second ed. Graphics
     199–214.                                                                                Press, Cheshire, 197pp.
Hu, L., 2000. Gradual deformation and iterative calibration of gaussian-related         USGS, 1977. Spatial data transfer standard (sdts): Logical speciﬁcations, 193pp.
     stochastic models. Mathematical Geology 32 (1), 87–108.                            Ware, C., 2004. Information Visualization: Perception for Design, second ed. Morgan
Interrante, V., 2000. Harnessing natural textures for multivariate visualization. IEEE       Kaufmann Publishers, 486pp.
     Computer Graphics and Applications 20 (6), 6–11.                                   Wilcoxon, F., 1945. Individual comparisons by ranking methods. Biometrics Bulletin
                                                                                             1 (6), 80–83.
                                                                                        Wright, J., 1942. Map makers are human: comments on the subjective in maps.
                                                                                             Geographical Review, 527–544.
                                                                                        Zuk, T., Carpendale, S., 2006. Theoretical analysis of uncertainty visualization. In:
                                                                                             Proceedings of SPIE, vol. SPIE-6060, pp. 66–79.
