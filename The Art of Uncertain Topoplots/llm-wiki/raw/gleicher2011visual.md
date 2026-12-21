---
id: "gleicher2011visual"
title: "gleicher2011visual"
source_file: "The Art of Uncertain Topoplots/papers/uncited/gleicher2011visual.pdf"
source_sha256: "f7b614bfd4386351a5013a90f60a09c772c393e82e13a2d30be0051ba04d16af"
extraction_format: 1
---

# gleicher2011visual — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Research Paper                                                    Information Visualization
                                                                  10(4) 289–309
Visual comparison for information                                 ! The Author(s) 2011
visualization                                                     Reprints and permissions:
                                                                  sagepub.co.uk/journalsPermissions.nav
Michael Gleicher1, Danielle Albers1, Rick Walker2, Ilir Jusufi3,  DOI: 10.1177/1473871611416549
Charles D. Hansen4 and Jonathan C. Roberts2                       ivi.sagepub.com

<a id="p001-b002"></a>

<!-- p001-b002 -->
Abstract
Data analysis often involves the comparison of complex objects. With the ever increasing amounts and com-
plexity of data, the demand for systems to help with these comparisons is also growing. Increasingly, infor-
mation visualization tools support such comparisons explicitly, beyond simply allowing a viewer to examine
each object individually. In this paper, we argue that the design of information visualizations of complex
objects can, and should, be studied in general, that is independently of what those objects are. As a first
step in developing this general understanding of comparison, we propose a general taxonomy of visual
designs for comparison that groups designs into three basic categories, which can be combined. To clarify
the taxonomy and validate its completeness, we provide a survey of work in information visualization related
to comparison. Although we find a great diversity of systems and approaches, we see that all designs are
assembled from the building blocks of juxtaposition, superposition and explicit encodings. This initial explo-
ration shows the power of our model, and suggests future challenges in developing a general understanding
of comparative visualization and facilitating the development of more comparative visualization tools.

<a id="p001-b003"></a>

<!-- p001-b003 -->
Keywords
Comparison, taxonomy, survey

<a id="p001-b004"></a>

<!-- p001-b004 -->
Introduction                                             assistance in trying to provide comparative visualiza-
                                                         tion more broadly: each new scenario seems to require
Scientists, engineers and analysts work with increas-    a speciﬁc custom solution, with little guidance avail-
ingly large and complex data sets. Visualization tools   able to inform the design for other applications.
are essential to understanding, analyzing and commu-     To date, however, there has been little discussion of
nicating data. Information visualization with complex    the general issues common to comparison tasks.
data often involves comparison. Comparison tasks
appear across many domains such as biology, network         Our premise is that there are issues common to
analysis, organic chemistry, medical physiology and      comparison, independent of what is being compared.
homeland security and types of data objects including    Developing an understanding of comparison in general
graphs, tabular data and surfaces.                       will facilitate the development of future comparison
                                                         tools. As a ﬁrst step in this direction, this paper
   While visualization has traditionally focused on
tools for examining individual objects, the past few     1Department of Computer Sciences, University of Wisconsin,
years have seen an increasing number of systems          Madison, WI, USA.
explicitly designed to address comparison tasks. For     2School of Computer Science, Bangor University, Bangor,
example, successful systems have been demonstrated       Gwynedd, UK.
for comparing large phylogenic trees,1 module rela-      3School of Computer Science, Physics and Mathematics, Linnaeus
tionships within large software systems,2 genetic        University, Va¨xjo¨, Sweden.
sequences3 and other complex data objects. These sys-    4School of Computing and SCI Institute, University of Utah, Salt
tems show the value in developing tools that explicitly  Lake City, UT, USA.
support comparison tasks.
                                                         Corresponding author:
   Example systems show the potential of, and chal-      Michael Gleicher, Department of Computer Sciences, University of
lenges for, comparative visualization for information    Wisconsin, 1210 West Dayton St., Madison, WI 53706, USA
visualization. However, they offer only limited          Email: gleicher@cs.wisc.edu

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
290                                                        Information Visualization 10(4)

<a id="p002-b002"></a>

<!-- p002-b002 -->
presents a taxonomy of visual designs for comparison       user must compare the length of adjacent bars.
that apply across the range of application domains and     However, we focus on problems such as comparing
data types. By providing a simple map of the space of      two separate graphs or sequences as the issues of com-
designs, our model can help in understanding the pat-      parison become more pronounced. Similarly, prob-
terns common in the comparison of complex objects.         lems of information fusion, where different types of
                                                           data must be registered together, may also utilize
   Speciﬁcally, we propose a taxonomy that divides the     related principles. We also place these out of the
space of comparative designs into three general cate-      scope of this article.
gories, based on how the relationships between the
related parts of different objects are encoded. These         Complexity comes in many forms. Generally, it
three categories – juxtaposition (showing different        involves objects with many subparts, such as graphs
objects separately), superposition (overlaying objects in  or sequences. The complexity comes not only from
the same space) and explicit encoding of relationships –   the size (the number of subparts) but also the abstract-
will be introduced in the next section. This taxonomy      ness of the information (such as connectedness
is independent of the objects being compared: we see       in graphs) and the subtleness of the patterns within
examples of all design categories for many different       the data.
applications and data types. However, the categories
do seem to have issues, trade-offs and solutions that         Visualizing a single complex object can be difﬁcult.
apply across domains.                                      However, when performing a comparison additional
                                                           issues arise. For example, the viewer needs to ﬁnd
   Our model grew out of the Dagstuhl workshop             connections both within and between objects. The
‘Information Visualization’.4 The three-way taxonomy       relationships may be complex themselves – multidi-
was suggested as part of a broader model of general-       mensional and multiscale. New perceptual issues can
ized comparison by the ﬁrst author. The Dagstuhl           arise, as we will mention later.
‘working group’ discussion focused on developing
this model, including noting its similarities to taxo-        A key challenge in comparison is dealing with scal-
nomies in related areas (such as coordinated multiple      ability. The comparison problems scale in both the
views5). The idea that such a simple model could ade-      complexity of the objects and the number of objects
quately capture the space was surprising. Therefore, to    to compare. In our survey, we see systems that com-
validate the model, we have conducted a survey aimed       pare just two complex objects, such as the AC
at ﬁnding the diversity of comparison solutions across     Plagiarism Detection System,6 Mizbee,7 the
information visualization. This survey not only con-       Semantic Graph Visualizer,8 COMBO9 and
ﬁrms that the model covers the range of designs in a       SHERLOCK,10 or a larger number of objects, such
meaningful way, but has also helped us reﬁne the           as Parallel Sets,11 ETE,12 HNMap,13 The
model without increasing its complexity. The survey        Information Mural14 and ActiviTree.15
also helps illustrate the model.
                                                           How to compare objects?
   This paper provides a taxonomy for mapping the
design space of comparative visualizations. We do          Given that comparing complex objects is difﬁcult, we
not suggest that one category of designs is superior       can ask how visualization systems can provide support
to another: on the contrary, we ﬁnd that each strategy     to make it easier. One strategy is to remove the com-
has strengths and weaknesses. The map of the design        plexity by abstracting it away, turning complex objects
space can serve to understand trade-offs in selecting an   into simpler ones that are easier to compare. This
approach for a new design. We provide a survey of          strategy has been applied in comparative visualization
information visualization systems designed for com-        systems either by abstracting the objects themselves,
parison of complex objects to elucidate and conﬁrm         for example Amenta and Klingner16 abstract trees as
this model. However, our primary conclusion is that a      points in a low dimensional space, or by abstracting
better understanding of comparison will be valuable in     the relationships between them, for example Holten17
developing speciﬁc visualization solutions.                uses hierarchical edge bundling to portray the relation-
                                                           ships between trees. Note that abstraction is orthogo-
Problem and scope                                          nal to the problem of comparison: after simpliﬁcation,
                                                           objects still need to be compared.
Our focus in this paper is on the comparison of complex
objects of similar form. Although comparison might            Another alternative is that a viewer can be provided
apply at any level of complexity, it is most useful and    with no explicit support for making the comparison
important as the objects being considered grow more        between objects. In such a situation the viewer must
complex. For instance, a single bar chart might be         examine each object separately. They may look at
considered as a juxtaposition comparison, in which a       objects sequentially, or they might use separate win-
                                                           dows side by side (or even use separate machines).

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Gleicher et al.                                           291

<a id="p003-b002"></a>

<!-- p003-b002 -->
Either way, the viewer must rely on his or her memory     abstraction of the data done before comparison, and
to make the comparison. Visualizations explicitly         provides a complementary space to our taxonomy.
designed to aid with comparison seek to reduce this       Other surveys explore designs for applying speciﬁc
memory effort.                                            strategies to speciﬁc problems, notably work on
                                                          visual encodings for ﬂow visualizations that enable
   Our focus in this paper is on visualizations designed  superposition designs.25 While we believe our taxon-
to support comparison. Our observation is that while      omy is valuable to visualization applications beyond
there is a very diverse array of designs supporting a     information visualization, we focus on information
wide range of situations (e.g. varying data types and     visualization here.
tasks), these designs all seem to combine three basic
elements: juxtaposition, superposition and explicit          Our categories are not unprecedented. For
encoding. We have limited our scope in this paper to      example, Roberts26 uses similar categories (separate,
focus on this taxonomy of visual design strategies.       overlay, fusion) to categorize the types of views in mul-
                                                          tiple-view coordination systems.

<a id="p003-b003"></a>

<!-- p003-b003 -->
Related work                                              A taxonomy of comparative designs

<a id="p003-b004"></a>

<!-- p003-b004 -->
To our knowledge, the only work in the information        Our key observation is that the range of visual designs
visualization community that explicitly explores the      for explicitly assisting with comparison fall into three
range of comparison solutions is Graham and               categories. Juxtaposition (or separation) designs pre-
Kennedy’s survey of comparison for the speciﬁc data       sent each object separately (i.e. next to each other, in
type of trees.18 While many of the general issues come    either time or space). Superposition (or overlay) designs
up in their survey, their focus is on the various visual  present multiple objects in the same coordinate system
encodings of trees and is therefore speciﬁc to this data  (i.e. on top of one another). A third category of design
type. Our taxonomy is orthogonal to theirs, and could     is explicit representation of the relationships that directly
serve as a tool for understanding the different encod-    encodes connections between objects visually.
ings they consider. Although there are numerous other     A simple example of these categories is shown in
taxonomies proposed in the literature, none of these      Figure 1.
consider the issues of comparison. Taxonomies of
tasks,19 data types20,21 and algorithms22 all provide        Juxtaposition designs place objects separately in
ways of looking at different aspects of visualizations,   either time or space. Such designs rely on the viewer’s
and could be combined with our views of comparison        memory to make the connections between objects.
strategies.                                               However, with proper design, juxtapositions can help
                                                          the user shift their attention between objects or see
   The broader visualization community also con-          patterns between elements. Tufte calls spatial juxtapo-
siders comparison. A few works consider comparing         sition designs small multiples and suggests that ‘com-
comparison strategies. Notably, a three-way taxonomy      parison must take place within the eyespan’.27 More
of comparison has been proposed by Pang and col-          discussion follows in the Juxtaposition Section below.
leagues.23,24 This taxonomy considers the degree of

<a id="p003-b005"></a>

<!-- p003-b005 -->
Figure 1. A simple example of comparative visualizations: comparing two time series. For example, the data might
represent measurements from two sensors (X and Y) taken over time. The three basic approaches for comparative
visualization are (a) juxtaposition, (b) superposition, (c,d) explicit encoding of relationships. Two new representations from
fusion are shown: (c) signal subtraction and (d) a time alignment curve, such as produced by dynamic time warping. Used
with permission.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
292                                                         Information Visualization 10(4)

<a id="p004-b002"></a>

<!-- p004-b002 -->
Superposition designs overlay multiple objects, pre-     comparison, for example by using analytic or statistical
senting them at the same place and time. Figure 1(b)        methods to make the comparisons and then potentially
shows two co-located lines that are visually distin-        using more standard visual designs to portray these
guished by color.                                           results. Similarly, there are many interaction tech-
                                                            niques that are used to help with comparison. These
   Explicit encodings compute the relationships between     are also closely related to the designs we consider. For
objects and provide visual encoding of the relation-        example, multiple-view coordination interaction is
ships. Figure 1(c) shows the subtraction of the two         often used to enhance visual comparison designs, for
objects, and Figure 1(d) shows a time warp alignment.       example to allow for interactive highlighting of corre-
                                                            sponding selected parts in juxtaposed views. Such
   The three categories can be distinguished by the         interactions usually have a visual component, for
principal mechanism used to make connections                example the highlighting, that do appear in our taxon-
between objects: juxtaposition uses the viewer’s            omy (e.g. as explicit encodings).
memory, superposition uses the visual system and
explicit encodings use computation to determine the            Although there are many possible ways to map the
relationships. The three categories can also be distin-     space of comparative visualizations, we believe that our
guished by how the correspondences between parts are        taxonomy is useful for a number of reasons. Foremost,
encoded: in juxtaposition, they are not; in superposi-      it categorizes the space of designs in a manner that
tion, proximity is used to encode connections; and          allows related methods to be grouped by design, so
explicit encodings use some other visual encodings.         that we can better generalize the constraints and
                                                            advantages of each form. Common issues and solu-
   We feel these three categories are fundamental: they     tions can be transferred between similar designs even
provide the building blocks that all comparisons can        when the underlying data or domain are quite differ-
assemble. However, the three designs may be com-            ent. The design categories also bring a connection with
bined to create hybrid ones that use elements of two        the perceptual/cognitive resources that people use in
categories. We have not encountered a hybrid of all         comparison: juxtaposition relies on memory to hold
three, though it may be possible. Therefore, although       the multiple items and make connections; superposi-
our taxonomy might contain seven different categories       tion may make comparison more efﬁcient by keeping
(juxtaposition, superposition, explicit encodings, jux-     information in spatially local correspondence; explicit
taposition + explicit encodings, superposition + explicit   encodings parallel more analytic comparison where
encodings, juxtaposition + superposition, and all three     new models are constructed. The taxonomy also
combined), we consider only three basic categories          seems to be complete (it covers all designs we have
and three hybrid categories. Figure 2 illustrates all of    encountered) and relatively clean (most designs clearly
the categories, including some of the key variants of       fall into one category).
each, on a simple example of comparing a network via
a node-link diagram.                                        Other factors in comparative designs

<a id="p004-b003"></a>

<!-- p004-b003 -->
The hybrid categories are important as they provide      Our focus in this paper is on the taxonomy of visual
designs that mix the basic design elements to address       strategies for comparison that emerged from the
issues in any particular one. However, they are differ-     Dagstuhl workshop. However, some other methods
ent from the primary categories as they do not intro-       are worth mentioning as they dovetail with visual
duce any new mechanisms. Juxtaposition may be               strategies.
coupled with explicit encodings, for example to use
view coordination to highlight corresponding parts or          Interaction techniques are an invaluable tool in aug-
to draw connections to emphasize them. Superposition        menting visual comparison, and have been applied in
designs are sometimes combined with explicit encod-         many ways to address issues in comparative designs.
ings to overcome clutter; for example, showing graph        Common interaction paradigms to assist comparison
differences on a union graph. The combination of jux-       include brushing and linking to make connections
taposition and superposition is uncommon.                   between related components, interactive rearrange-
                                                            ment and alignment to reorder objects to allow for
   The three primary categories and three hybrid cat-       easier comparison, and view control mechanisms spe-
egories form a map of the space of comparative              cialized to facilitate comparison (such as the guaran-
designs, visualized in Figure 3. Although some visual-      teed visibility mechanisms of TreeJuxtaposer1). The
ization systems may contain multiple displays, and          utility of interaction applies across the space of visual
therefore multiple designs, we have found that most,        designs.
if not all, comparative designs fall into one of these six
places.                                                        Analytic and statistical tools provide not only an
                                                            alternative to visual comparison, but can also serve
   We emphasize that our taxonomy is focused on the
visual design for comparison of complex objects. That
is not to say that there are not other ways to approach

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Gleicher et al.                                                                                             293

<a id="p005-b002"></a>

<!-- p005-b002 -->
(a) Na¨ve Juxtaposition  (b) Juxtaposition (using
(each network laid out   similar layouts to aid
independently)           comparison)

<a id="p005-b003"></a>

<!-- p005-b003 -->
(c) Superposition (in the  (d) Explicit Encoding:
                                                        same space)                Replacement (upper:
                                                                                   union graph, lower:
                                                                                   intersection graph)

<a id="p005-b004"></a>

<!-- p005-b004 -->
(e) Explicit Encoding:   (f) Juxtaposition +            (g) Juxtaposition +        (h) Juxtaposition +
Additive (members of     Superposition                  Explicit Encodings:        Explicit Encoding:
the intersection shown                                  Using view coordination    Additive (intersections
added to one of the                                     to highlight               added)
graphs)                                                 correspondences

<a id="p005-b005"></a>

<!-- p005-b005 -->
(i) Juxtaposition +                           (j) Superposition +                  (k) Superposition +
Explicit Encoding:                            Explicit Encoding:                   Explicit Encoding: Ab-
Abstraction (cliques                          Overlay encoding                     straction+superposition
shown over juxtaposed                                                              (cliques shown over
views)                                                                             superimposed view)

<a id="p005-b006"></a>

<!-- p005-b006 -->
Figure 2. Two networks (illustrated as node-link diagrams) are compared using designs of the six categories, with some
of the major types in categories shown. These designs are meant as an illustration to define the category/type, not as
being representative of a successful strategy for comparing two small networks.

<a id="p005-b007"></a>

<!-- p005-b007 -->
to complement it and enhance visual designs.            registration can be used to remove inconsequential dif-
Automatic comparison tools, such as alignment or dis-   ferences so that mental alignment of basic forms need
tance metrics, provide some information that relate     not be done by the viewer, or may provide indications
complex objects. Sometimes, such methods serve as       of the relationships, such as providing matching land-
a data reduction providing a new visualization problem  mark points to help connect between objects.
in interpreting the automated comparisons. In other
instances, automated comparisons can be used to            The perceptual and cognitive science communities
facilitate more detailed visual analysis. For example,  have considered the question of visual comparison for
                                                        a while (see Farell28). Recent results suggest that some

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
294                                                        Information Visualization 10(4)

<a id="p006-b002"></a>

<!-- p006-b002 -->
Figure 3. The design space provides three primary categories (juxtaposition, superposition, and explicit representation)
with the three intermediary categories. The visualization is taken from our database of systems that we have researched.
Our database includes a number of representative systems from the Information Visualization literature whose designs
explicitly support the comparison of complex objects, which demonstrates the diversity of the systems.

<a id="p006-b003"></a>

<!-- p006-b003 -->
kinds of comparisons are easy, whereas others are          juxtaposition: they combine animation and small mul-
more difﬁcult. For example, translated copies are          tiple displays in the study of dynamic data.
easy to compare,29 but texture, orientation, scale,
space and time may complicate comparison.24,30,31             A related use of animation for comparison is to
This is in part because visual comparison happens at       alternate the display of two aligned objects, such that
different semantic and cognitive levels.23,32 It is na¿ve  the differences ‘blink’. Such blink comparison is a
to call the difﬁculties in seeing differences ‘change      form of superposition design as it places objects to
blindness’ as it is really a more complex set of phenom-   be compared in the same space so that differences
ena33 that relate to limitations in the mechanisms of      can be detected as low-level visual features (i.e.
perception.34 Recent studies have shown that difﬁcul-      blinking).
ties in detecting change can occur even when the
change takes place in a visually persistent image.35–37       Another use of animation is to help illustrate the
                                                           connections between objects to be compared, for
   Animation, or temporally changing images, is a fun-     example by showing animated transitions. Although
damental tool for many different types of visual com-      there is evidence that transitions can be helpful in
parison. As it is used in many different ways to           understanding the connections between complex
facilitate comparison, it interacts with our taxonomy      objects,39 the underlying perceptual mechanisms sug-
in multiple ways. The most straightforward use of ani-     gest that the approach may not scale well.40–42 Such
mation is the serial display of the objects to be com-     use of animation is considered an explicit encoding in
pared. In terms of our taxonomy, we would consider         our taxonomy, and might serve either by itself or to
this a juxtaposition in time as it predominantly           enhance a juxtaposed or superimposed design (i.e. as a
requires the use of the viewer’s memory and attention      design that would fall into a hybrid category such as
shifts to make connections between objects. The issues     juxtaposition + explicit encoding).
around ‘change blindness’ discussed above inﬂuence
the effectiveness of such a strategy. The parallels        A survey of comparison visualizations
between spatial and temporal juxtaposition can also
be seen in time-lapse imagery, a technique popularized     In this section, we survey a number of representative
over a century ago by Muybridge’s photography. Keefe       systems from the information visualization literature,
et al.38 explore the interchange animation and spatial     the designs of which explicitly support the comparison
                                                           of complex objects. Rather than trying to identify all

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Gleicher et al.                                             295

<a id="p007-b002"></a>

<!-- p007-b002 -->
systems that support comparison, we seek instead to            While this survey is not exhaustive, we feel that it is
show the diversity of application domains and data          sufﬁciently comprehensive to give an idea of how the
types, and to show that the diversity of designs is         design space is populated. In addition to choosing a
mapped by our taxonomy.                                     selective sampling of exemplary systems, we have also
                                                            systematically scanned the past 4 years of information
   The design space provides three primary categories       visualization conference proceedings. While some
(juxtaposition, superposition and explicit representa-      important examples are undoubtedly missing, the
tion). Each pairing of these categories creates a mean-     sampling is large enough for emerging patterns to be
ingful category in its own right, yielding a total of six   considered informative and not just artifacts of sam-
categories. In our survey, all comparative visualization    pling error.
designs fall into one of these categories. We will note
some outliers, systems with classiﬁcations that empha-         Our selection criteria were based on whether we felt
size the boundaries of the categories, but we have          that a system (or a design within a system) was explic-
found that such examples reinforce, rather than blur,       itly intended to help with the comparison of some form
the distinctions.                                           of complex object. These criteria cause us to exclude
                                                            some categories of tools. For example, we do not
   An overall map of the design space is shown in           include toolkits that might be used in assembling spe-
Figure 3. This triangular scatterplot shows where           ciﬁc visualization designs. Similarly, we do not include
each design falls into the categorization and allows        general purpose visualization tools for looking at
the demographics of designs to emerge. Although the         (potentially large quantities of) simpler objects, such
popularity of different designs may be an artifact of our   as Tableau (http://www.tableausoftware.com), JMP
sparse sampling of examples, we feel the major trends       (http://www.jmp.com) or Spotﬁre (http://spotﬁre.tib-
can be explained.                                           co.com/). To place such general tools or toolkits
                                                            would require examining a particular way in which
   After a discussion of our survey methodology, the        they are used to perform comparison for a particular
following subsections describe each category.               kind of complex object. Although such tools and toolk-
                                                            its may certainly be used to realize a wide variety of
Survey methodology                                          comparative designs, their ﬂexibility does not provide
                                                            insight on designs for comparison, as we seek to
In order to understand the diversity of designs for the     explore in this survey.
comparison of complex objects, we conducted a survey
of the information visualization literature and identi-        The criteria for ‘complex’ objects is, admittedly, ad
ﬁed over 110 references that we felt included designs       hoc. However, rather than trying to deﬁne a clear
for the comparison of complex objects. We note that         boundary of what is, and is not, a visual comparison
this leads to more designs than systems, as many sys-       of complex objects, we simply have aimed to include
tems include several designs of different types (e.g. in    enough examples to see the diversity in comparison
providing multiple views). The overall result is that       designs. This has caused us to exclude some systems
each design does appear to fall into a single category      that compare less complex objects, but also to omit
(including the three basic categories and the hybrid        systems that compare complex objects by applying
categories). Some systems may appear in multiple cat-       analysis that reduces the complexity of the objects,
egories, as they contain multiple designs, each falling     such as dimensionality reduction, and then uses stan-
into a different category.                                  dard methods for the visualization of collections of
                                                            simpler objects. Although the use of analysis to allow
   A list of systems surveyed is listed in the appendix of  standard visualization approaches to be applied for the
this paper. In total, 111 systems and 173 designs were      comparison of complex objects is a common and
considered (again, many systems included multiple           important approach, we have chosen to focus on the
designs). Space concerns preclude us from discussing        use of visual designs that directly compare complex
each system, and the comparisons they contain, ade-         objects. While our design framework may apply to
quately. Instead, we provide a companion website            basic visualization approaches for collections of
(http://graphics.cs.wisc.edu/Vis/CompIV) for this           simple objects, such as graphs, scatterplots, and paral-
paper that contains a full list of the various systems      lel coordinate views, we are not sure if it would provide
and comparison designs we have surveyed, along              any new insights on them.
with a brief explanation of how each was categorized.
By providing this table as a companion website, we are         The primary focus of our survey is to show the
able to provide adequate descriptions of each system,       diversity of comparative designs, therefore we have
allow for sorting or ﬁltering by various criteria, provide  used our six categories (three basic designs and their
dynamic visualizations of the data, and provide the         combinations) as the primary organization. However,
opportunity to have the survey grow as we become            it is useful to simultaneously categorize systems in
aware of more systems.

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
296                                                         Information Visualization 10(4)

<a id="p008-b002"></a>

<!-- p008-b002 -->
other ways to show the diversity of applications of each    juxtaposition displays. For instance, the UNIX tool
design type. For example, one might categorize sys-         diff was developed in the early 1970s55 and outputs
tems by their application domain (such as genetics or       line-by-line difference of two ﬁles. This representation
social connections), data type (such as networks or         would be considered an explicit encoding, as it shows
sequences) or some other categorization proposed in         the relationships (differences) between texts. In prac-
the visualization community (such as the visual form        tice, visual tools for ﬁle comparison usually combine
categories of Bertin43 and Lohse et al.44).                 the two: visual difference utilities often explicitly show
                                                            the differences, but in the context of the ﬁles them-
   Although there are many ways to categorize such a        selves, often with side-by-side views. Subsequent sec-
survey, we feel that organization by comparative design     tions discuss such explicit encoding designs and their
is a useful one. Systems within each category are           combinations. Juxtaposition does appear in text com-
diverse, spanning different data types and problem          parison systems. For example, SHERLOCK10 com-
domains, yet face similar problems and often can use        pares two submissions side by side and online tools
similar solutions. In the following sections, we use a      such as Turnitin56 demonstrate where ﬁles are
few representative examples to illustrate the categories,   copied from each other, from items already stored in
and refer to the companion website and tables for           a repository and from internet sites. Other web-brows-
more examples.                                              ing tools demonstrate juxtaposition capability, such as
                                                            WebForager,57 in which several web pages are in a vir-
Juxtaposition                                               tual space to allow the user to choose where to browse.

<a id="p008-b003"></a>

<!-- p008-b003 -->
Juxtaposition designs show the objects to be compared          A key challenge in juxtaposition design is aiding the
separately. This separation can occur in either time or     viewer in seeing the relationships between separate
space. The key element in a juxtaposition design is that    objects. Pure juxtaposition designs arguably rely on
individual objects are shown independently. Many            the natural ability to see pattern in repeated objects,
examples of systems incorporating juxtaposition             which can be helped through careful design and plac-
designs are given in the companion website.                 ing the objects sufﬁciently close together.45 For exam-
                                                            ple, Sequence Surveyor,58,59 shown in Figure 4,
   Juxtaposition usually occurs in space (placing dif-      attempts to use perceptual principles to design juxta-
ferent views next to each other). This is sometimes         posed views that enable pattern ﬁnding. However,
referred to as a small multiples design,45 and, depend-     designs often attempt to assist a viewer with making
ing on their appearance, they can be named dual             these connections, leading to the hybrid categories
views46 or side-by-side views.47 Juxtaposition in time,     (below) that blend juxtaposition with another strategy.
a form of animation, was discussed earlier.                 For instance, many of the later textual difference tools
Juxtapositions in space or time share similar issues in     include some explicit coordination and are thus found
that they rely on memory for comparison, although           in the ‘Juxtaposition/explicit encodings’ section.
this may be augmented by pre-attentive pattern or
motion perception.                                          Superposition

<a id="p008-b004"></a>

<!-- p008-b004 -->
At the surface, juxtaposition designs are easy to        Superposition designs show the objects to be com-
implement as they require few changes to what is            pared in the same space. Such designs can be referred
required to draw the individual objects. They can be        to as overlay designs as they usually involve overlaying
applied to any visual representation. Juxtaposition         one object over another. This might be as simple as
works best when visual processing can easily match          making one object semi-transparent (such as the X-ray
objects, allowing for repeated patterns and differences     lens of Shaw et al.60), or even allowing one object to
to be noticed. While perceptual science suggests that       partially obscure another (as with the two graphs in
certain kinds of changes are easier to factor,36,48–53 the  Figure 1(b)). Usually, the different objects are shown
design of good small multiples displays is an art.45 In     in a symmetric, but slightly different, way (in Figure
principle, scaling juxtaposition to larger numbers of       1(b), each time series is shown as a line, but with dif-
objects to compare is straightforward, as the indepen-      ferent colors). As with juxtaposition designs, the dis-
dent displays simply must be replicated; however, such      play of the objects are independent, although,
designs may not scale well perceptually.                    sometimes, small adjustments may be made to
                                                            improve clarity and avoid occlusions.
   One of the earliest demonstrations of juxtaposition
is shown by the English Hexapla New Testament.54               One important element of superposition design is a
Here, six English translations of the Bible are located     sense of ‘the same space’. For some representations,
in parallel columns, additionally with the Greek trans-     such as maps or charts with axes, the spaces in which
lation at the top. Such a display requires the viewer to    objects are embedded are clear and can be made
identify differences. Because difference ﬁnding is easy
to automate, computational tools rarely use pure

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Gleicher et al.                                            297

<a id="p009-b002"></a>

<!-- p009-b002 -->
Figure 4. Sequence Surveyor58,59 uses juxtaposition to compare aligned genomic sequences. Each row represents the
sequence of genes of an organism. Homologs (groups of matching genes) are assigned the same color. Colors are
assigned based on the position of genes in the reference genome (indicated by the green rectangle). In such a juxtapo-
sition design, each object (here a row representing a genome) is displayed independently: the viewer must make the
connections between objects. In contrast, Figure 7 shows similar data in a design where the connections are explicitly
encoded.

<a id="p009-b003"></a>

<!-- p009-b003 -->
equivalent. For other data types, deﬁning a common         registration) between data objects, but this differs from
spatialization so that multiple objects can be placed ‘in  the hybrid superposition/explicit encoding category
the same space’ can be more challenging. An example        (discussed below) because these processes are not
of a spatialization created to allow for superposition is  encoded visually, but rather used to deﬁne the space
the comparison of networks depicted as node-link           in which the objects themselves are shown.
graphs by laying out the union graph, and then show-
ing each network depicted on the same layout. An              Superposition is commonly used for situations in
early example of using the union graph for layout is       which either the spatialization is a key component of
the GEVOL61 system, which shows each frame in an           the data or the comparison or different objects being
animated sequence using this consistent layout,            compared are similar enough to one another that they
whereas Jianu et al.62 superimpose proteomic net-          can be viewed on the same plane for the purpose of
works and pathway data on a single view, as shown          detecting similarity and difference between objects.
in Figure 5.                                               Superposition is very common in chart-style visualiza-
                                                           tions in the form of overlaying value sets onto the same
   Another important element in superposition              set of axes. Additionally, maps frequently superimpose
designs is to show several objects in the same space.      different levels of data on a cartographic framework
This is particularly difﬁcult when the data are dense      (such as illustrated by Wood et al.66). Similarly, dia-
(such as an image). The simplest solution, making the      grams may be compared using superposition in order
images semi-transparent (i.e. blending), has issues        to view the similarity between different processes on
with clutter, interdependence and scaling beyond a         the same plane. The space-ﬁlling complexity of net-
very small number (usually two or three). Methods          works and images makes effective use of superposition
such as color weaving63 and attribute blocks64 offer       challenging.
alternatives to blending based on alternating samples
from different images. Malik et al.65 provide an exten-    Explicit encoding
sion of this basic approach: their methods provide
superimposed images for comparisons at different           The explicit encoding category includes designs in
scales, and larger numbers of images to be overlaid.       which the relationships between objects are shown
An example is shown in Figure 6.                           explicitly by providing a visual encoding of them.
                                                           Such a design, by deﬁnition, requires that the relation-
   More generally, superposition may use computation       ships between objects are known. This requires some
to ﬁnd a common spatialization (e.g. an alignment or

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
298                                                     Information Visualization 10(4)

<a id="p010-b002"></a>

<!-- p010-b002 -->
Figure 5. Jianu et al.62 present an example of superimposition. In (a), protein interactions of a specific condition are
superimposed over the canonical model. In (b), the data is superimposed over a user-constructed model. By showing data
in the same space, the related parts are related visually. Used with permission.

<a id="p010-b003"></a>

<!-- p010-b003 -->
Figure 6. Multi-image view of the voltage dataset series of Malik et al.65 This design addresses the problem of multi-way
superposition by breaking the space into hexagonal regions. Each region depicts data from the different series, as indi-
cated by the key in the lower left. Used with permission.

<a id="p010-b004"></a>

<!-- p010-b004 -->
presupposed sense of what relationships might be of     relationships, sparing the viewer of that effort; on the
interest, and some mechanism to compute them            other hand, it requires knowing what relationships to
explicitly. In contrast, other basic designs do not     look for and having a mechanism for ﬁnding them so
need to know the relationships between objects: the     that they can be presented.
objects are shown directly, and the viewer ﬁnds the
relationships. The use of explicit encoding provides a     Pure explicit encoding designs visually encode only
trade-off: on one hand, it uses computation to ﬁnd      the relationships between objects. The objects them-
                                                        selves are not visualized; rather, a new object

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Gleicher et al.                                            299

<a id="p011-b002"></a>

<!-- p011-b002 -->
determined (usually computed) as the relationship             Decontextualization is one reason why purely expli-
between the original objects is presented visually. We     cit encoding designs are rarely used alone. Explicit
might think of such designs as a replacement of the        encodings are often combined with other displays,
original objects with the new object that represents       either in a multiple view system or in hybrid
the relationships.                                         approaches. The classic example is text comparison,
                                                           such as the UNIX diff tool, which shows changed
   Pure explicit encoding designs always have a two-       lines from ﬁles, with little context to show where
step process, in which ﬁrst the relationships among        these lines come from. More modern, visual tools pro-
objects are computed, and then these relationships         vide more context.
are depicted. Simple examples of the ﬁrst step include
ﬁnding similarities and differences, for example com-         Another example of combating decontextualization
puting the difference between two series or the inter-     is Mizbee,7 which explicitly displays the synteny rela-
section of two sets or graphs. The resulting               tionships between two genomes. The overview chro-
relationships may have the same type as the original       mosome is displayed around the reference and
data (e.g. the difference between two time series is also  chromosomes of interest are drawn in the loop of the
a time series) or it might have a different form (e.g. a   reference. Matching regions are delineated by curves
sequence alignment is different from a sequence).          and the information is coordinated to additional visu-
Several notable examples of purely explicit designs        alization displays including a parallel axis plot.
are given in the companion website.
                                                              In order to combat decontextualization, an explicit
   One issue in purely explicit encoding designs is that   encoding of the representation may be superimposed
the relationships are removed from the context of the      on top of a visualization encoding of the objects, or
original objects. This can be an advantage if the goal of  may be shown next to a visualization of the objects
the visualization is to focus on these relationships.      (e.g. the views are juxtaposed). Note that in these
However, it can be difﬁcult for a viewer to connect        cases, we are not necessarily using juxtaposition or
these relationships back to the objects themselves.        superposition as a comparative visualization design.
Also, the things other than the relationships that         For example, in an additive design, explicit encoding
have been found will not be made visible to the            of the relationships between an object and others are
viewer, so he or she has fewer chances of ﬁnding           superimposed on a view of the object itself. Examples
them. This can happen for relationship types different     of the additive strategy to combat decontexualization
from what has been computed or in cases where the          include synteny (gene matching) genetic sequence
comparison computations are imperfect or sparse (e.g.      viewers, such as Mizbee7 and Mauve67 (Figure 7).
connections between sparse points may not provide          Connections between sequences are explicitly shown
much information about the connections of points in        with a representation of the sequences. However, the
between).                                                  connections cannot be seen from the sequence

<a id="p011-b003"></a>

<!-- p011-b003 -->
Figure 7. Mauve67 uses an additive explicit encoding design to compare conservation trends over a set of aligned
genomic sequences. Subsequences (contigs) not conserved by the reference are removed, while matching contigs are
explicitly linked. If these links are removed, the conservation patterns are no longer visible. Used with permission.

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
300                                                       Information Visualization 10(4)

<a id="p012-b002"></a>

<!-- p012-b002 -->
representation alone. For this reason, we still catego-   juxtaposition and superposition views; however, these
rize additive designs in the explicit encoding category.  displays are separate (although possibly linked). Such
In contrast, hybrid designs use superposition (or jux-    systems are more a statement of the value of both
taposition) to show the relations between objects as      design types, rather than showing a true hybrid
well as having relationships shown explicitly.            design. For example, FromDaDy68 uses superposition
                                                          to show an overview comparing a large number of
   Comparison by explicit representation is most com-     ﬂight trajectories, and then uses a juxtaposition to
monly used when the relationships between objects are     show details of smaller subsets of this overview.
the subject of the comparison. Networks frequently        Mixes of superposition and juxtaposition are also
use additive representation in comparison through         common in creating comparisons of comparisons.
links in node-link diagrams. Flow data across geo-
graphic regions is another common example of explicit        One exception to this contradiction occurs when
representations in maps.                                  visualizations are composed in more than two dimen-
                                                          sions. This scenario allows for superposition in two
Juxtaposition combined with superposition                 dimensions and juxtaposition in the rest. Although
                                                          visualization in more than two dimensions raises per-
The hybrid of juxtaposition and superposition designs     ceptual concerns, tools such as the 2.5D related met-
has the contradiction that objects being compared are     abolic pathway visualization69 (Figure 8) leverage
shown both in separate spaces and in the same space.      projection to conduct comparison using this type of
Many information visualization systems combine            hybrid design.

<a id="p012-b003"></a>

<!-- p012-b003 -->
Figure 8. 2.5D proteomic network comparison69 uses extra dimensions to simultaneously use juxtaposition and super-
position for network comparison. Manipulating the viewing perspective changes how much each comparison technique is
used. Used with permission.

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Gleicher et al.                                           301

<a id="p013-b002"></a>

<!-- p013-b002 -->
As discussed earlier, animating by showing a              Another category of juxtaposition/explicit encoding
sequence of views to compare can have elements of         hybrid designs are additive, where linkages are shown
both juxtaposition and superposition.                     visually overlaid over a juxtaposed view. For example,
                                                          in sequence comparison visualizations, arrows link
Juxtaposition combined with explicit                      corresponding blocks between juxtaposed representa-
encoding                                                  tions of the different sequences. Textual difference
                                                          tools provide an example of juxtaposition and explicit
The combination of juxtaposition and explicit encod-      encoding. Vdiff,70 shown in Figure 9, shows lines con-
ing includes designs that show multiple objects to be     necting text elements to denote items of text that have
compared separately while explicitly showing speciﬁc      been inserted, unchanged or deleted. Other tools such
relations that have been computed. This combination       as ItLv71 display changes of text as bars that are
of techniques is particularly valuable because each       aligned on a timeline.
technique can address some of the shortcomings in
the other. Explicit encodings can help the user make         One such juxtaposition/explicit encoding approach
the connections between juxtaposed views, and the         displays two networks independently. Additionally, it
juxtaposed views can give context for the encoded rela-   computes a merged graph and shows it in the middle
tionships. A number of examples of this combination       of the two graphs being compared. The color coding is
of mechanisms are given in the companion website.         used to identify differences and similarities in the
                                                          merged graph.8 Color coding is used in another
   One key subcategory of juxtaposition/explicit          approach where constraint layout techniques are
encoding hybrid designs is coordinated multiple           used to compare a number of networks. Similar ele-
views brushing, especially coordinated brushing           ments (nodes) of the network are drawn in the same
(linked highlighting). Such designs assist users in con-  level to facilitate the process of identifying the similar-
necting between juxtaposed objects by showing corre-      ities, while color coding is used to denote the
sponding parts when one is selected.                      differences.72

<a id="p013-b003"></a>

<!-- p013-b003 -->
Figure 9. Vdiff70 demonstrates explicit encoding combined with juxtaposition. Files are shown juxtaposed to provide the
viewer with context, and specific relationships are shown through the use of lines to highlight insertion, similarity and
emission. Used with permission.

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
302                                                       Information Visualization 10(4)

<a id="p014-b002"></a>

<!-- p014-b002 -->
A ﬁnal category of juxtaposition/explicit encoding     visual representation can be useful, for example to
hybrid designs uses abstraction of each object in         emphasize the connections by the redundancy, or to
order to create a more effective juxtaposition. For       show multiple types of relationships. A table of exam-
example, networks may be displayed as juxtaposed          ple designs using superposition/explicit encoding
node-link diagrams with the common arcs highlighted       designs is provided in the companion website.
in all.
                                                             One type of superposition/explicit design uses the
Superposition combined with explicit                      explicit encodings to emphasize patterns in the over-
encoding                                                  laid views, often to help manage the clutter created
                                                          when complex objects are superimposed. For instance,
The combination of superposition and explicit encod-      the multiﬁeld graph technique73 superposes a pair of
ing of relationships between objects includes designs     data sets and then derives a ﬂow volume from the
that show multiple objects within the same coordinate     fusion of the superposition.
system (e.g. as transparent overlays on top of one
another) but also make use of explicit visual represen-      Another subcategory of superposition/explicit
tations of the connections between objects.               design involves the abstraction of complex objects
                                                          into a superposition view and explicitly encoding the
   The combination of superposition and explicit          relationships between these objects. For example,
encodings may be redundant, or even in conﬂict.           DataMeadow74 uses this technique as comparison
Superposition already encodes relationships between       between different objects. Comparison is ﬁrst con-
objects by spatial proximity. This provides little space  ducted by creating a parallel-coordinate style
for explicitly encoding relationships (as the related     DataRose for different collections of objects ﬁltered
objects are already proximal). However, encoding the      over either a standard query or fusion ﬁlter. These
relationships by both proximity and some explicit         DataRose objects are then connected using links to
                                                          show relationships between their respective objects.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Figure 10. Topographic BGPlay75 uses explicit encoding and superposition to visualize ISP prefix data. Relationships
between the prefixes are shown as a network, while an overlying topographic map encodes region information for the
ISPs. Used with permission.

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
Gleicher et al.                                           303

<a id="p015-b002"></a>

<!-- p015-b002 -->
Topographic BGPlay75 (Figure 10) inverts this             it is built by bringing in advantages of its components.
approach and overlays a topographic map of internet       However, hybrid designs also bring issues such as
service provider (ISP) preﬁx locations on top of ISP      complexity and clutter. There is clearly a set of
data networks, managing network layout to corre-          design issues and principles that needs to be devel-
spond to the topography of the overlying map.             oped. The trade-off between design complexity and
                                                          task performance needs to be better understood.
   Superposition/explicit designs are frequently used
in situations where a summarization of an object or          The concept of comparative tasks should also be
group of objects can be represented using a superpo-      better understood. Comparison is not a single
sitioned visual glyph, such as a star plot. Networks      task, but rather a range of tasks that a viewer may
frequently make use of this technique by blending         need to perform given a number of related objects.
node-link data with superposition representations of      Many basic tasks can be enumerated, such as ﬁnding
data points at the nodes. Images can also make use        similarities, differences and trends, spotting outliers or
of these techniques by relying on superposition for       determining causality of changes. However, a com-
the spatialization of object data and overlaying glyphs   plete taxonomy of such tasks, and their implications
representing the data at particular points. Maps can      for visualizations that support them, is an open
use heatmap overlay for superposition encodings and       question.
explicitly represent ﬂow across geographic regions
using additive encodings. However, diagrams do not           The survey of existing solutions show that the issues
frequently use these techniques as the spatialization of  of visual comparison have been addressed in a wide
the data points is predeﬁned in a manner such that its    variety of ways. There is no single right answer, but
overlay corresponds to the relationships within the       rather a wide range of ways to assemble the basic ele-
data, and thus eliminating the need to explicitly         ments depending on the speciﬁc needs of the problem.
encode the relationships.                                 The range of existing solutions provides a large reper-
                                                          toire of useful design elements. However, there are
Conclusion                                                many basic design problems for which good solutions
                                                          are not known, such as the superposition of many
The wide range of existing systems shows the impor-       objects, or assisting a user in tracking a complex set
tance of visual comparison. However, although this        of correspondences. Some of these basic elements
broad range of tools has a great diversity in the kinds   begin to run into some very basic perceptual and cog-
of data, application domain and designs used to show      nitive limits.34
comparisons, all of these designs are built from the
three primary building blocks: juxtaposition, superpo-       Researchers who are faced with the challenge of
sition and explicit encodings.                            developing novel visual depictions will beneﬁt from a
                                                          better understanding of comparative designs, espe-
   Although there are plenty of successful examples of    cially when faced with the challenges of new data
comparative designs of varying types, there are few       sets. Scalability is a key challenge: new comparison
guidelines to help choose between strategies when cre-    problems bring more items to compare and more com-
ating a design for a new problem. It is tempting to seek  plexity in these items. Many of the existing approaches
the superiority of one approach over another, but in      scale poorly. New problems also bring more diversity
reality it seems that each has its trade-offs.            in the kinds of data, but also the kinds of relationships
Juxtapositions are simple to create and can be scaled     viewers may seek to understand in the data. A better
naively, but place too much of the comparative burden     understanding of the design space, to facilitate new
on a viewer’s memory. Superpositions better allow the     designs, will be valuable in addressing these new
viewer to use their perceptual system rather than         needs. We believe that by breaking visual comparison
memory, but have issues with clutter and scalability.     into basic elements, we will be able to generalize suc-
Explicit encodings can ofﬂoad the burden of compar-       cessful design patterns, including coupling them with
ison from the viewer, but require the relationships       interaction and analysis.
between objects to be known and must address
issues of decontextualization. Developing a better           Even some very basic design issues have many open
understanding of these trade-offs seems valuable for      questions. For example, layout in juxtaposed views is
helping guide design: these simpliﬁed statements do       fundamental, but not well explored. One common
not capture the complexity of the perceptual, cognitive   issue in juxtaposed views is that order matters. Even
or design issues.                                         though the choice of how the various views are ordered
                                                          may be arbitrary, it has signiﬁcant effects on how the
   Hybrid designs seem to offer the best mechanism        array of subdisplays are perceived and how compari-
toward managing the trade-offs: each type of hybrid is    sons can be made. Different arrangements may make
capable of addressing issues in the blocks from which     some comparisons easier or harder. Although the abil-
                                                          ity to use arrangement to emphasize some aspects of

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
304                                                           Information Visualization 10(4)

<a id="p016-b002"></a>

<!-- p016-b002 -->
the data has been explored in some systems, such as           References
the work of Slingsby et al.,76 we are far from having a
full understanding of the issues in ordering and layout        1. Munzner T, Guimbretie`re F, Tasiran S, Zhang L and Zhou Y.
for juxtaposed views.                                              Treejuxtaposer: Scalable tree comparison using focus+context
                                                                   with guaranteed visibility. ACM Trans Graph 2003; 22(3):
   By focusing on the common elements of how visual                453–462.
comparison is performed, independent of the data
types or domains, we can gain insight into comparison          2. Holten D and vanWijk JJ. Visual comparison of hierarchically
in general, as well as ﬁnd ways to transfer designs                organized data. Comput Graph Forum 2008; 27: 759–766.
between applications. While our survey is not encyclo-
pedic, it provides numerous examples that point to             3. Procter JB, Thompson J, Letunic I, Creevey C, Jossinet F and
common challenges, as well as common solutions. In                 Barton GJ. Visualization of multiple alignments, phylogenies
our own work, this has already lead to cross-fertiliza-            and gene family evolution. Nat Method 2010; 7(3 Suppl):
tion between domains (e.g. applying ideas from geno-               S16–S25.
mic sequence comparison to literary scholarship58,59),
as well as inspiring us to focus on problems we see as         4. Kerren A, Plaisant C and Stasko JT. Information visualization.
central (e.g. the perceptual issues in juxtaposed                  Schloss Dagstuhl Workshop June, 2010.
designs).
                                                               5. Roberts JC. State of the art: Coordinated & multiple views in
   Our survey introduces one new way of looking at                 exploratory visualization. CMV ’07: Proceedings of the Fifth
comparison: the basic forms of the visual design. We               International Conference on Coordinated and Multiple Views in
believe that there are other ways to explore comparison            Exploratory Visualization 2007; 61–71.
in general (e.g. without regard to the speciﬁcs of what
is being compared). Our initial taxonomy based on              6. Freire M. Visualizing program similarity in the Ac plagiarism
design strategy shows the potential for general consid-            detection system. Proceedings of the Working Conference on
eration of comparison. We are exploring other ways to              Advanced Visual Interfaces, AVI ’08. ACM: New York, 2008;
look at comparison across the range of applications, in            404–407.
addition to exploiting the lessons of our initial
understanding.                                                 7. Meyer M, Munzner T and Pfister H. Mizbee: A multiscale syn-
                                                                   teny browser. IEEE Trans Visual Comput Graph 2009; 15(6):
   As the amount of available data grows, the need for             897–904.
comparative tools will also grow. There have been
many successes at developing visual tools that support         8. Andrews K, Wohlfahrt M and Wurzinger G. Visual graph com-
comparison. In this paper, we have tried to begin the              parison. Proceedings of the 2009 13th International Conference
process of learning from the examples to develop gen-              Information Visualisation. IEEE Computer Society:
eral principles that will facilitate the design of future          Washington, DC, 2009; 62–67.
tools. The taxonomy of basic design types provides a
way to see commonality across the diversity of appli-          9. Engels R, Yu T, Burge C, Mesirov JP, DeCaprio D and Galagan
cations, suggesting a number of directions for future              JE. Combo: A whole genome comparative browser.
research.                                                          Bioinformatics (Oxford, England) 2006; 22(14): 1782–1783.

<a id="p016-b003"></a>

<!-- p016-b003 -->
Acknowledgements                                              10. White D and Joy M. Sentence-based natural language plagia-
                                                                   rism detection. J Educ Resource Comput 2004; 4(4): 2–22.
We thank the members of the working group at the Dagstuhl
seminar for their help in developing the taxonomy and for     11. Bendix F, Kosara R and Hauser H. Parallel sets: Visual analysis
their encouragement in exploring it.                               of categorical data. IEEE Symposium on Information
                                                                   Visualization, 2005 2005; 133–140.
   Gleicher and Albers were supported in part by National
Science Foundation (NSF) awards IIS-0946598 and               12. Huerta-Cepas J, Dopazo J and Gabaldon T. Ete: A python envi-
CMMI-0941013. Albers was supported in part by the                  ronment for tree exploration. BMC Bioinformatics 2010; 11(1):
BACTER training program DoE Genomics:GTL and                       24–30.
SciDAC Programs (DE-FG02-04ER25627). Hansen was
supported in part by NSF OCI-0906379, National                13. Mansmann F, Keim DA, North SC, Rexroad B and Sheleheda
Nuclear Security Administration through DOE Research               D. Visual analysis of network traffic for resource planning, inter-
Grant DE-NA0000740, King Abdullah University of                    active monitoring, and interpretation of security threats. IEEE
Science and Technology Award No. KUS-C1-016-04 and                 Trans Visual Comput Graph 2007; 13(6): 1105–1112.
DOE VACET SciDAC. Walker and Roberts were supported
in part by the Research Institute of Visual Computing, which  14. Jerding D and Stasko J. The information mural: A technique for
is funded by the Welsh Assembly Government as the ﬁrst             displaying and navigating large information spaces. Proceedings
One Wales national research centre.                                of Visualization 1995 Conference 1995; 43–50.

<a id="p016-b004"></a>

<!-- p016-b004 -->
15. Vrotsou K, Johansson J and Cooper M. ActiviTree: Interactive
                                                                   visual exploration of sequences in event-based data using graph
                                                                   similarity. IEEE Trans Visual Comput Graph 2009; 15(6):
                                                                   945–952.

<a id="p016-b005"></a>

<!-- p016-b005 -->
16. Amenta N and Klingner J. Case study: Visualizing sets of evo-
                                                                   lutionary trees. Proceedings of the IEEE Symposium on Information
                                                                   Visualization, INFOVIS ’02. IEEE Computer Society:
                                                                   Washington, DC, 2002; 71–74.

<a id="p016-b006"></a>

<!-- p016-b006 -->
17. Holten D. Hierarchical edge bundles: Visualization of adjacency
                                                                   relations in hierarchical data. IEEE Trans Visual Comput Graph
                                                                   2006; 12: 741–748.

<a id="p016-b007"></a>

<!-- p016-b007 -->
18. Graham M and Kennedy J. A survey of multiple tree visualisa-
                                                                   tion. Information Visualization 2009.

<a id="p016-b008"></a>

<!-- p016-b008 -->
19. Amar R and Stasko J. Best paper: A knowledge task-based
                                                                   framework for design and evaluation of information visualiza-
                                                                   tions. IEEE Symposium on Information Visualization 2004;
                                                                   143–150.

<a id="p016-b009"></a>

<!-- p016-b009 -->
20. Roth SF and Mattis J. Data characterization for intelligent gra-
                                                                   phics presentation. Proceedings of the SIGCHI Conference on

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
Gleicher et al.                                                       305

<a id="p017-b002"></a>

<!-- p017-b002 -->
Human Factors in Computing Systems: Empowering People,           42. Franconeri SL, Lin J, Pylyshyn ZW, Fisher B and Enns JT.
     CHI ’90. ACM: New York, 1990; 193–200.                                Multiple object tracking is limited by crowding, but not
21. Wehrend S and Lewis C. A problem-oriented classification of            speed. Psychonomic Bull Rev 2008; 15(4): 802–808.
     visualization techniques. VIS ’90: Proceedings of the 1st
     Conference on Visualization ’90. IEEE Computer Society Press:    43. Bertin J. Semiology of Graphics. Madison, WI: The University of
     Los Alamitos, CA, 1990; 139–143.                                      Wisconsin Press, 1983.
22. Tory M and Moller T. Rethinking visualization: A high-level
     taxonomy. IEEE Symposium on Information Visualization 2004;      44. Lohse GL, Biolsi K, Walker N and Rueter HH. A classification
     151–158.                                                              of visual representations. Comm ACM 1994; 37(12): 36–49.
23. Shen Q, Pang A and Uselton S. Data level comparison of wind
     tunnel and computational fluid dynamics data. Visualization      45. Tufte ER. Envisioning Information. Cheshire, CT: Graphics
     ’98. Proceedings October 1998; 415–418.                               Press, 1990.
24. Verma V and Pang A. Comparative flow visualization. IEEE
     Trans Visual Comput Graph 2004; 10(6): 609–624.                  46. Namata GM, Staats B, Getoor L and Shneiderman B. A
25. Urness T, Interrante V, Longmire E, Marusic I, O’Neill S and           dual-view approach to interactive network visualization.
     Jones T. Strategies for the visualization of multiple 2D vector       Proceedings of the 16th ACM Conference on Information and
     fields. IEEE Comput Graph Appl 2006; 26(4): 74–82.                    Knowledge Management, CIKM ’07. ACM: New York,
26. Roberts JC. Exploratory visualization with multiple linked             2007; 939–942.
     views. In: MacEachren A, Kraak MJ and Dykes J (eds)
     Exploring Geovisualization. Amsterdam: Elsevier, 2004.           47. Lam H, Munzner T and Kincaid R. Overview use in multiple
27. Tufte ER. Beautiful Evidence. Cheshire, CT: Graphics Press,            visual information resolution interfaces. IEEE Trans Visual
     2006.                                                                 Comput Graph 2007; 13(6): 1278–1285.
28. Farell B. ‘Same’ – ‘different’ judgements: A review of current
     controversies in perceptual comparison. Psychol Bull 1985; 98:   48. DiGirolamo G and Hintzman D. First impressions are lasting
     419–456.                                                              impressions: A primacy effect in memory for repetitions.
29. Larsen A and Bundesen C. Effects of spatial separation in visual       Psychonomic Bull Rev 1997; 4: 121–124.
     pattern matching: Evidence on the role of mental translation. J
     Exp Psychol Hum Percept Perform 1998; 24(3): 719–731.            49. Nowell L, Hetzler E and Tanasse T. Change blindness in infor-
30. Bair A and House D. Grid with a view: Optimal texturing for            mation visualization: A case study. INFOVIS ’01: Proceedings of
     perception of layered surface shape. IEEE Trans Visual Comput         the IEEE Symposium on Information Visualization 2001
     Graph 2007; 13(6): 1656–1663.                                         (INFOVIS’01). 2001; 15.
31. Larsen A and Bundesen C. Size scaling in visual pattern recog-
     nition. J Exp Psychol Hum Percept Perform 1978; 4(1): 1–20.      50. Rensink RA, ORegan JK and Clark JJ. On the failure to detect
32. Hyun JS, Woodman GF, Vogel EK, Hollingworth A and Luck                 changes in scenes across brief interruptions. Vis Cognit 2000;
     SJ. The comparison of visual working memory representations           7(1/2/3): 127–145.
     with perceptual inputs. J Exp Psychol Hum Percept Perform 2009;
     35: 1140–1160.                                                   51. Scott-Brown KC, Baker MR and Orbach HS. Comparison
33. Rensink RA. Change detection. Annu Rev Psychol 2002; 53(1):            blindness. Vis Cognit 2000; 7(1–3): 253–267.
     245–277.
34. Franconeri SL. The nature and status of visual resources. Vis     52. Shapiro K. Change blindness: Theory or paradigm? Vis Cognit
     Resour, in press.                                                     2000; 7(1): 83–91.
35. Mitroff SR, Simons D and Franconeri S. The siren song of
     implicit change detection. J Exp Psychol Hum Percept Perform     53. Simons D and Levin D. Change blindness. Trends Cognit Sci
     2002; 28(4): 798–815.                                                 1997; 1(7): 261–267.
36. Simons DJ, Franconeri SL and Reimer RL. Change blindness
     in the absence of a visual disruption. Perception 2000; 29:      54. Tregelles SP (ed.) English Hexapla New Testament. Samuel
     1143–1154.                                                            Bagster and Sons, 1841.
37. Simons DJ, Mitroff SR and Franconeri SL. Implicit and explicit
     representations in scene perception. In: Peterson MA and         55. Hunt JW and McIlroy MD. An Algorithm for Differential File
     Rhodes G (eds) Perception of Faces, Objects, and Scenes:              Comparison. Technical Report 41, Computing Science
     Analytic and Holistic Processes (Advances in Visual Cognition).       Technical Report, Bell Laboratories, 1976.
     Oxford University Press, 2003.
38. Keefe DF, Ewert M, Ribarsky W and Chang R. Interactive            56. Sutherland-Smith W and Carr R. Turnitin.com: Teachers’
     coordinated multiple-view visualization of biomechanical              perspectives of antiplagiarism software in raising issues of
     motion data. IEEE Trans Visual Comput Graph 2008; 15(6):              educational integrity. J Univ Teach Learn Pract 2005; 2(3):
     1383–1390.                                                            94–101.
39. Heer J and Robertson G. Animated transitions in statistical data
     graphics. IEEE Trans Visual Comput Graph 2007; 13(6):            57. Card SK, Robertson GG and York W. The webbook and the
     1240–1247.                                                            web forager: An information workspace for the world-wide web.
40. Alvarez GA and Franconeri SL. How many objects can you                 Proceedings of the SIGCHI Conference on Human Factors in
     track? Evidence for a resource-limited tracking mechanism.            Computing Systems: Common Ground, CHI ’96. ACM: New
     J Vis 2007; 7(13): 1–10.                                              York, 1996; 111–117.
41. Franconeri SL, Jonathan S and Scimeca JM. Tracking multiple
     objects is limited only by object spacing, not speed, time, or   58. Albers D, Dewey C and Gleicher M. Sequence surveyor:
     capacity. Psychol Sci 2010; 21(7): 920–925.                           Leveraging overview for scalable genomic alignment visualiza-
                                                                           tion. IEEE Trans Visual Comput Graph, (Proceedings Visualization/
                                                                           Information Visualization 2011) 17(12).

<a id="p017-b003"></a>

<!-- p017-b003 -->
59. Albers D, Dewey C and Gleicher M. Sequence surveyor:
                                                                           Scalable multiple sequence alignment overview visualization.
                                                                           VIZBI Workshop on Visualizing Biological Data Poster Session,
                                                                           2011 March.

<a id="p017-b004"></a>

<!-- p017-b004 -->
60. Shaw CD, Hall JA, Ebert DS and Roberts DA. Interactive lens
                                                                           visualization techniques. Proceedings of the Conference on
                                                                           Visualization ’99: Celebrating Ten Years, VIS ’99. IEEE
                                                                           Computer Society Press: Los Alamitos, CA, 1999; 155–160.

<a id="p017-b005"></a>

<!-- p017-b005 -->
61. Collberg C, Kobourov S, Nagra J, Pitts J and Wampler K. A
                                                                           system for graph-based visualization of the evolution of
                                                                           software. Proceedings of the 2003 ACM Symposium on
                                                                           Software Visualization, SoftVis ’03. ACM: New York, 2003; 77–86.

<a id="p017-b006"></a>

<!-- p017-b006 -->
62. Jianu R, Yu K, Cao L, Nguyen V, Salomon AR and Laidlaw
                                                                           DH. Visual integration of quantitative proteomic data,

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
306                                                                    Information Visualization 10(4)

<a id="p018-b002"></a>

<!-- p018-b002 -->
pathways, and protein interactions. IEEE Trans Visual Comput       82. Collins C, Penn G and Carpendale S. Bubble sets: Revealing
     Graph 2010; 16(4): 609–620.                                              set relations with isocontours over existing visualizations. IEEE
63. Hagh-Shenas H, Kim S, Interrante V and Healey C. Weaving                  Trans Visual Comput Graph 2009; 15: 1009–1016.
     versus blending: A quantitative assessment of the information
     carrying capacities of two alternative methods for conveying       83. Barsky A, Munzner T, Gardy J and Kincaid R. Cerebral:
     multivariate data with color. IEEE Trans Visual Comput Graph             Visualizing multiple experimental conditions on a graph with
     2007.                                                                    biological context. IEEE Trans Visual Comput Graph 2008; 14:
64. Miller JR. Attribute blocks: Visualizing multiple continuously            1253–1260.
     defined attributes. IEEE Comput Graph Appl 2007; 27: 57–69.
65. Malik MM, Heinzl C and Gro¨ ller ME. Comparative visualiza-         84. Grant JR and Stothard P. The CGView server: A comparative
     tion for parameter studies of dataset series. IEEE Trans Visual          genomics tool for circular genomes. Nucleic Acids Res 2008;
     Comput Graph 2010; 16(5): 829–840.                                       36(Suppl 2): W181–W184.
66. Wood J, Dykes J, Slingsby A and Clarke K. Interactive visual
     exploration of a large spatiotemporal dataset: Reflections on a    85. Duran C, Boskovic Z, Imelfort M, Batley J, Hamilton NA and
     geovisualization mashup. IEEE Trans Visual Comput Graph                  Edwards D. CMap3D: A 3D visualization tool for comparative
     2007; 13(6): 1176–1183.                                                  genetic maps. Bioinformatics (Oxford, England) 2010; 26(2):
67. Darling ACE, Mau B, Blattner FR and Perna NT. Mauve:                      273–274.
     Multiple alignment of conserved genomic sequence with rear-
     rangements. Genome Res 2004; 14(7): 1394–1403.                     86. Ogawa M and Ma KL. Code swarm: A design study in organic
68. Hurter C, Tissoires B and Conversy S. Fromdady: Spreading                 software visualization. IEEE Trans Visual Comput Graph 2009;
     aircraft trajectories across views to support iterative queries.         15(6): 1097–1104.
     IEEE Trans Visual Comput Graph 2009; 15: 1017–1024.
69. Brandes U, Dwyer T and Schreiber F. Visualizing related met-        87. Lee D, Choi JH, Dalkilic MM and Kim S. COMPAM:
     abolic pathways in two and a half dimensions. Graph Drawing              Visualization of combining pairwise alignments for multiple
     2003; 111–122.                                                           genomes. Bioinformatics (Oxford, England) 2006; 22(2):
70. Barnes DJ, Russell MT and Wheadon MC. Developing and                      242–244.
     adapting UNIX tools for workstations. Proceedings European
     Unix Users Group 1988; 321–333.                                    88. Ribler RL and Abrams M. Using visualization to detect
71. Monroy C, Kochumman R, Furuta R and Urbina E. Interactive                 plagiarism in computer science classes. Proceedings of the
     timeline viewer (itlv): A tool to visualize variants among docu-         IEEE Symposium on Information Vizualization 2000, INFOVIS
     ments. Lecture Notes in Computer Science. Springer-Verlag, 2002,         ’00. IEEE Computer Society: Washington, DC, 2000;
     pp.39–49.                                                                173–177.
72. Schreiber F. Visual comparison of metabolic pathways. J Vis
     Lang Comput 2003; 14(4): 327–340.                                  89. Tu Y and Shen HW. Visualizing changes of hierarchical data
73. Sauber N, Theisel H and Seidel HP. Multifield-graphs: An                  using treemaps. IEEE Trans Visual Comput Graph 2007; 13(6):
     approach to visualizing correlations in multifield scalar data.          1286–1293.
     IEEE Trans Visual Comput Graph 2006; 12(5): 917–924.
74. Elmqvist N, Stasko J and Tsigas P. DataMeadow: A visual             90. Graham M and Kennedy J. Exploring multiple trees through
     canvas for analysis of large-scale multivariate data. IEEE               dag representations. IEEE Trans Visual Comput Graph 2007;
     Symposium on Visual Analytics Science and Technology October             13: 1294–1301.
     2007; 187–194.
75. Cortese PF, Di Battista G, Moneta A, Patrignani M and               91. Chen J, MacEachren AM and Peuquet DJ. Constructing over-
     Pizzonia M. Topographic visualization of prefix propagation in           view + detail dendrogram-matrix views. IEEE Trans Visual
     the internet. IEEE Trans Visual Comput Graph 2006; 12:                   Comput Graph 2009; 15: 889–896.
     725–732.
76. Slingsby A, Dykes J and Wood J. Configuring hierarchical lay-       92. Livny M, Ramakrishnan R, Beyer K, Chen G, Donjerkovic D,
     outs to address research questions. IEEE Trans Visual Comput             Lawande S, Myllymaki J and Wenger K. DEVise. ACM
     Graph 2009; 15(6): 977–984.                                              SIGMOD Record 1997; 26(2): 301–312.
77. Deines E, Bertram M, Mohring J, Jegorovs J, Michel F, Hagen
     H and Nielson GM. Comparative visualization for wave-based         93. Fiers MWEJ, van de Wetering H, Peeters THJM, van Wijk JJ
     and geometric acoustics. IEEE Trans Visual Comput Graph                  and Nap JP. DNAVis: Interactive visualization of comparative
     2006; 12(5): 1173–1180.                                                  genome annotations. Bioinformatics (Oxford, England) 2006;
78. Carver TJ, Rutherford KM, Berriman M, Rajandream MA,                      22(3): 354–355.
     Barrell BG and Parkhill J. ACT: The Artemis compari-
     son tool. Bioinformatics (Oxford, England) 2005; 21(16):           94. Strobelt H, Oelke D, Rohrdantz C, Stoffel A, Keim DA and
     3422–3423.                                                               Deussen O. Document cards: A top trumps visualization for
79. Tan D, Smith G, Lee B and Robertson G. AdaptiviTree:                      documents. IEEE Trans Visual Comput Graph 2009; 15(6):
     Adaptive tree visualization for tournament-style brackets.               1145–1152.
     IEEE Trans Visual Comput Graph 2007; 13(6): 1113–1120.
80. Jin H and Cho H. Visualization of whole genome                      95. Church K and Helfman J. Dotplot: A program for exploring
     alignment with LOD representation. Lect Notes Comput Sci                 self-similarity in millions of lines of text and code. J Comput
     2006; 502–509.                                                           Graph Stat 1993; 2(2): 153–174.
81. Kadaba N, Irani P and Leboe J. Visualizing causal semantics
     using animations. IEEE Trans Visual Comput Graph 2007; 13(6):      96. Hinrichs U, Schmidt H and Carpendale S. Emdialog: Bringing
     1254–1261.                                                               information visualization into the museum. IEEE Trans Visual
                                                                              Comput Graph 2008; 14: 1181–1188.

<a id="p018-b003"></a>

<!-- p018-b003 -->
97. Chen Y, Wang L, Dong M and Hua J. Exemplar-based visu-
                                                                              alization of large document corpus (infovis2009-1115). IEEE
                                                                              Trans Visual Comput Graph 2009; 15: 1161–1168.

<a id="p018-b004"></a>

<!-- p018-b004 -->
98. Henry N and Fekete JD. Matrixexplorer: A dual-representa-
                                                                              tion system to explore social networks. IEEE Trans Visual
                                                                              Comput Graph 2006; 12: 677–684.

<a id="p018-b005"></a>

<!-- p018-b005 -->
99. Smith G, Czerwinski M, Meyers B, Robbins D, Robertson G
                                                                              and Tan DS. FacetMap: A scalable search and browse visual-
                                                                              ization. IEEE Trans Visual Comput Graph 2006; 12(5):
                                                                              797–804.

<a id="p018-b006"></a>

<!-- p018-b006 -->
100. Guo D. Flow mapping and multivariate visualization of large
                                                                              spatial interaction data. IEEE Trans Visual Comput Graph
                                                                              2009; 15: 1041–1048.

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
Gleicher et al.                                                          307

<a id="p019-b002"></a>

<!-- p019-b002 -->
101. Kawahara Y, Sakate R, Matsuya A, Murakami K, Sato Y,                120. Novotny´ M and Hauser H. Outlier-preserving focus+context
       Zhang H, Gojobori T, Itoh T and Imanishi T. G-compass: A                 visualization in parallel coordinates. IEEE Trans Visual Comput
       web-based comparative genome browser between human and                   Graph 2006; 12(5): 893–900.
       other vertebrate genomes. Bioinformatics (Oxford, England)
       2009; 25(24): 3321–3322.                                          121. Collins C, Viegas F and Wattenberg M. Parallel tag clouds
                                                                                to explore and analyze faceted text corpora. IEEE Symposium
102. Vliegen R, Wijk JV and Der EV. Visualizing business data with              on Visual Analytics Science and Technology, IEEE 2009;
       generalized treemaps. IEEE Trans Visual Comput Graph 2006;               91–98.
       20387: 789–796.
                                                                         122. Meyer M, Wong B, Styczynski M, Munzner T and Pfister H.
103. Kim B, Lee B, Knoblach S, Hoffman E and Seo J. GeneShelf:                  Pathline: A tool for comparative functional genomics.
       A web-based visual interface for large gene expression time-             EuroVis10 Joint Eurographics – IEEE VGTC Symposium on
       series data repositories. IEEE Trans Visual Comput Graph 2009;           Visualization 2010; 29(3).
       15(6): 905–912.
                                                                         123. Groth P, Weiss B, Pohlenz HD and Leser U. Mining pheno-
104. Dykes J and Brunsdon C. Geographically weighted visualiza-                 types for gene function prediction. BMC Bioinformatics 2008;
       tion: Interactive graphics for scale-varying exploratory analy-          9(1): 136–150.
       sis. IEEE Trans Visual Comput Graph 2007; 13: 1161–1168.
                                                                         124. Crampes M, de Oliveira-Kumar J, Ranwez S and Villerd J.
105. Heer J, Mackinlay J, Stolte C and Agrawala M. Graphical                    Visualizing social photos on a Hasse diagram for eliciting rela-
       histories for visualization: Supporting analysis, communica-             tions and indexing new photos. IEEE Trans Visual Comput
       tion, and evaluation. IEEE Trans Visual Comput Graph 2008;               Graph 2009; 15: 985–992.
       14: 1189–1196.
                                                                         125. van Ham F, Wattenberg M and Vie´gas FB. Mapping text with
106. Elmqvist N and Tsigas P. Causality visualization using ani-                phrase nets. IEEE Trans Visual Comput Graph 2009; 15(6):
       mated growing polygons. IEEE Symposium on Information                    1169–1176.
       Visualization 2003 2003; 189–196.
                                                                         126. Stolte C and Hanrahan P. Polaris: A system for query,
107. Kidwell P, Lebanon G and Cleveland WS. Visualizing incom-                  analysis and visualization of multi-dimensional relational data-
       plete and partially ranked data. IEEE Trans Visual Comput                bases. IEEE Symposium on Information Visualization 2000
       Graph 2008; 14(6): 1356–1363.                                            2000; 5–14.

<a id="p019-b003"></a>

<!-- p019-b003 -->
108. Kumar G and Garland M. Visual exploration of complex time-          127. Clarkson E, Desai K and Foley J. Resultmaps: Visualization
       varying graphs. IEEE Trans Visual Comput Graph 2006; 12(5):              for search interfaces. IEEE Trans Visual Comput Graph 2009;
       805–812.                                                                 15: 1057–1064.

<a id="p019-b004"></a>

<!-- p019-b004 -->
109. Paulovich FV and Minghim R. HiPP: A novel hierarchical              128. Elmqvist N, Dragicevic P and Fekete JD. Rolling the dice:
       point placement strategy and its application to the exploration          Multidimensional visual exploration using scatterplot matrix
       of document collections. IEEE Trans Visual Comput Graph                  navigation. IEEE Trans Visual Comput Graph 2008; 14(6):
       2008; 14(6): 1229–1236.                                                  1539–1548.

<a id="p019-b005"></a>

<!-- p019-b005 -->
110. Fisher D. Hotmap: Looking at geographic attention. IEEE             129. Willett W, Heer J and Agrawala M. Scented widgets:
       Trans Visual Comput Graph 2007; 13: 1184–1191.                           Improving navigation cues with embedded visualizations.
                                                                                IEEE Trans Visual Comput Graph 2007; 13(6): 1129–1136.
111. Mehler A, Bao Y, Li X, Wang Y and Skiena S. Spatial analysis
       of news sources. IEEE Trans Visual Comput Graph 2006; 12(5):      130. Esteban-Marcos A, Darling AE and Ragan MA. Seevolution:
       765–771.                                                                 Visualizing chromosome evolution. Bioinformatics (Oxford,
                                                                                England) 2009; 25(7): 960–961.
112. Freire M, Plaisant C, Shneiderman B and Golbeck J.
       ManyNets: An interface for multiple network analysis and          131. Liu Z, Stasko J and Sullivan T. SellTrend: Inter-attribute
       visualization. Proceedings of the 28th International Conference          visual analysis of temporal transaction data. IEEE Trans
       on Human Factors in Computing Systems. ACM, 2010; 213–                   Visual Comput Graph 2009; 15(6): 1025–1032.
       222.
                                                                         132. Mao Y, Dillon J and Lebanon G. Sequential document visu-
113. Ivanov Y, Wren C, Sorokin A and Kaur I. Visualizing the his-               alization. IEEE Trans Visual Comput Graph 2007; 13(6):
       tory of living spaces. IEEE Trans Visual Comput Graph 2007;              1208–1215.
       13(6): 1153–1160.
                                                                         133. Suvanaphen E and Roberts JC. Textual difference visuali-
114. Eick SG. Visualizing multi-dimensional data. ACM                           zation of multiple search results utilizing detail in context.
       SIGGRAPH Computer Graphics 2000; 34(1): 61.                              Proceedings of the Theory and Practice of Computer Graphics
                                                                                2004. IEEE Computer Society: Washington, DC, 2004; 2–
115. Woodring J and Shen HW. Multi-variate, time varying, and                   8.
       comparative visualization with contextual cues. IEEE Trans
       Visual Comput Graph 2006; 12(5): 909–916.                         134. Erten C, Kobourov SG, Le V and Navabi A. Simultaneous
                                                                                graph drawing: Layout algorithms and visualization
116. Dwyer T, Hong SH, Koschu¨ tzki D, Schreiber F and Xu K.                    schemes. 11th Symposium on Graph Drawing (GD) 2003;
       Visual analysis of network centralities. Proceedings of the 2006         437–449.
       Asia-Pacific Symposium on Information Visualisation – Volume
       60, APVis ’06. Australian Computer Society, Inc:                  135. Almagro-Garcia J, Manske M, Carret C, Campino S, Auburn
       Darlinghurst, Australia, 2006; 189–197.                                  S, Macinnis BL, Maslen G, Pain A, Newbold CI, Kwiatkowski
                                                                                DP and Clark TG. SnoopCGH: Software for visualizing com-
117. Henry N, Fekete JD and McGuffin MJ. Nodetrix: A hybrid                     parative genomic hybridization data. Bioinformatics (Oxford,
       visualization of social networks. IEEE Trans Visual Comput               England) 2009; 25(20): 2732–2733.
       Graph 2007; 13: 1302–1309.
                                                                         136. Havre S, Hetzler E, Perrine K, Jurrus E and Miller N.
118. Shneiderman B and Aris A. Network visualization by semantic                Interactive visualization of multiple query results. Proceedings
       substrates. IEEE Trans Visual Comput Graph 2006; 12(5):                  of the IEEE Symposium on Information Visualization 2001
       733–740.                                                                 (INFOVIS’01). IEEE Computer Society: Washington, DC,
                                                                                2001; 105–112.
119. Shen Z, Ma KL and Eliassi-Rad T. Visual analysis of large
       heterogeneous social networks by semantic and structural          137. Archambault D, Munzner T and Auber D. Smashing pea-
       abstraction. IEEE Trans Visual Comput Graph 2006; 12(6):                 cocks further: Drawing quasi-trees from biconnected
       1427–1439.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
308                                                                                               Information Visualization 10(4)

<a id="p020-b002"></a>

<!-- p020-b002 -->
components. IEEE Trans Visual Comput Graph 2006; 12:           147. Callahan SP, Freire J, Santos E, Scheidegger CE, Silva CT and
       813–820.                                                              Vo HT. VisTrails: Visualization meets data management. ACM
138. Ahlberg C. Spotfire. ACM SIGMOD Record 1996; 25(4):                     SIGMOD Record 2006; 745–747.
       25–29.
139. Yuan X, Guo P, Xiao H, Zhou H and Qu H. Scattering points        148. Schmid C and Hinterberger H. Comparative multivariate visu-
       in parallel coordinates. IEEE Trans Visual Comput Graph 2009;         alization across conceptually different graphic displays. Seventh
       15(6): 1001–1008.                                                     International Working Conference on Scientific and Statistical
140. Chevenet F, Brun C, Banuls AL, Jacq B and Christen R.                   Database Management 1994; 42–51.
       Treedyn: Towards dynamic graphics and annotations for
       analyses of trees. BMC Bioinformatics 2006; 7(1):              149. WinDiff Tool, Microsoft sdk tools, http:msdn.microsoft.
       439–448.                                                              comenuslibraryaa242739% 28vV_ S.60%29.aspx. Visited
141. Robertson G, Fernandez R, Fisher D, Lee B and Stasko J.                 October 2010.
       Effectiveness of animation in trend visualization. IEEE Trans
       Visual Comput Graph 2008; 14(6): 1325–1332.                    150. Vie´gas FB, Wattenberg M and Feinberg J. Participatory visu-
142. Wilkinson L, Anand A and Grossman R. Graph-theoretic                    alization with Wordle. IEEE Trans Visual Comput Graph 2009;
       scagnostics. IEEE Symposium on Information Visualization,             15(6): 1137–1144.
       2005 2005; 157–164.
143. Chang R, Wessel G, Kosara R, Sauda E and Ribarsky W.             151. Dorling D, Barford A and Newman M. WORLDMAPPER:
       Legible cities: Focus-dependent multiresolution visualization         The world as you’ve never seen it before. IEEE Trans Visual
       of urban relationships. IEEE Trans Visual Comput Graph                Comput Graph 2006; 12(5): 757–764.
       2007; 13: 1169–1175.
144. Keim DA and Kriegel HP. VisDB: Database exploration using        152. Fua YH, Ward MO and Rundensteiner EA. Hierarchical par-
       multidimensional visualization. IEEE Comput Graph Appl                allel coordinates for exploration of large datasets. Visualization
       1994; 14(5): 40–49.                                                   Conference, IEEE 1999; 43–50.
145. Do¨ rk M, Carpendale S, Collins C and Williamson C. Visgets:
       Coordinated visualizations for web-based information explo-    Appendix
       ration and discovery. IEEE Trans Visual Comput Graph 2008;
       14: 1205–1212.                                                 Systems considered
146. Collins C and Carpendale S. Vislink: Revealing relationships
       amongst visualizations. IEEE Trans Visual Comput Graph 2007;   We show here a list of systems considered in producing
       13: 1192–1199.                                                 our taxonomy. Further details are available on the
                                                                      associated website (http://graphics.cs.wisc.edu/Vis/
                                                                      CompIV).

<a id="p020-b003"></a>

<!-- p020-b003 -->
2.5D related metabolic       Ac plagiarism detection                  Acoustic visualization77    ACT78
   pathways69                   system6
                                                                      AlignScope80                Animated causal diagrams81
ActiviTree15                 AdaptiviTree79                           CGView server84             CMap3D85
Bubble sets82                Cerebral83                               COMPAM87                    Composite categorical pat-
code_swarm86                 COMBO9
                                                                      DataMeadow74                   terngram (CCP)88
Contrast treemaps89          DAG tree comparison                                                  Dendogram-matrix views91
                                visualization90                       DNAVis93
DEVise92                                                              Edge explorer65             Document cards94
Dotplot95                    Diff55                                   Exemplar-based              EMDialog96
English Hexapla new          DynaVis39                                                            Explorer98
                             ETE12                                       visualization97
   testament54                                                        FromDaDy68                  G-compass101
FacetMap99                   FlowMap100                               Geographically weighted     Geovisualization mashup66
Generalized tree maps102     GeneShelf103
                                                                         interactive graphics104  Heat maps for incomplete and
GEVOL61                      Graphical histories105                   Growing polygons106            partially ranked data107

<a id="p020-b004"></a>

<!-- p020-b004 -->
Hierarchical edge bundles17  Hierarchical structuring of              HiPP109                     HNMap13
                                dense graphs via
Hotmap110                       stratification108                     ItLv71                      Layout constraint graphs72

<a id="p020-b005"></a>

<!-- p020-b005 -->
Lydia111                     Integrated proteomic data                Mauve67                     MERL forensic surveillance
                                visualization62                                                      system113
                                                                                                                           (continued)
                             ManyNets112

<a id="page-021"></a>

## PDF page 21

<a id="p021-b001"></a>

<!-- p021-b001 -->
Gleicher et al.                                                                         309

<a id="p021-b002"></a>

<!-- p021-b002 -->
Continued                       Motion visualization      Multi-dimensional data cube  Multi-image view65
                                    framework38               visualization114
Mizbee7                                                                                 Network centralities
                                 Multifield-graphs73       Multiple VIR interfaces47       visualization116
Multi-variate, time-varying
   and comparative visualiza-    NVSS118                   OntoVis119                   Outlier-preserving parallel
   tion with contextual cues115                                                            coordinates120
                                 Parallel tag clouds121    Pathline122
NodeTrix117                      Phrase nets125            Polaris126                   Phenoclustering123
                                 Scented widgets129        Seevolution130               ResultMap127
Parallel sets11                  Sequential document       SES133                       SellTrend131
PhotoMap124                                                                             SHERLOCK10
Scatterplot matrix128               visualization132       Sockeye70
Semantic graph visualiser        SnoopCGH135                                            SPARKLER136
                                                           SPPC139
   (SGV)8                        Spotfire138               TreeDyn140                   The information mural14
Simultaneous graph drawing       Tree set visualization16                               Trendalyzer141
                                                           Turnitin56
   algorithms134                 Tukey scagnostics142                                   UrbanVis143
SPF tree visualizations137                                 VisGets145
Topographic maps for             VisDB144                  WinDiff149                   VisLink146
                                 VisuLab148                XmdvTool152                  Wordle150
   BGPlay75                      X-ray lens60
Trendalyzer and two static

<a id="p021-b003"></a>

<!-- p021-b003 -->
variants141
Vdiff70
VisTrails147
WorldMapper151
