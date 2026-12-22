---
id: "geshvadi2025optimizing"
title: "geshvadi2025optimizing"
source_file: "The Art of Uncertain Topoplots/papers/candidates/2d-review/excluded/geshvadi2025optimizing.pdf"
source_sha256: "567e6e96f82485ea23d008f56d1eef966d560bb3707817f37aa99d7e914b958f"
extraction_format: 1
---

# geshvadi2025optimizing — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757
https://doi.org/10.1007/s11548-025-03407-z

<a id="p001-b002"></a>

<!-- p001-b002 -->
ORIGINAL ARTICLE

<a id="p001-b003"></a>

<!-- p001-b003 -->
Optimizing registration uncertainty visualization to support
intraoperative decision-making during brain tumor resection

<a id="p001-b004"></a>

<!-- p001-b004 -->
M. Geshvadi1,2,3 · R. Dorent2,3 · C. Galvin2,3 · L. Rigolo2,3 · N. Haouchine2,3 · T. Kapur2,3 · S. Pieper2,3,4 ·
M. Vangel2,3 · W. M. Wells2,3 · A. J. Golby2,3 · D. Haehn1 · S. Frisken2,3

<a id="p001-b005"></a>

<!-- p001-b005 -->
Received: 10 January 2025 / Accepted: 15 April 2025 / Published online: 13 May 2025
© CARS 2025

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract
Purpose Neurosurgeons need to precisely localize and resect tumors without damaging critical brain tissue. However,
deformation of the brain (i.e., ‘brain shift’) and other factors introduce uncertainty during image-guided surgery. We present
a new visualization software that supports qualitative and quantitative exploration of the effectiveness of a broad range of
methods for communicating uncertainty. We expect that the ability to visualize uncertainty during surgery will help surgeons
better understand uncertainty in neuronavigation and make more informed decisions.
Methods We developed UVisExplore, a software module for exploring various visualization techniques for understanding the
spatial distribution of uncertainty in image registration. UVisExplore incorporates multiple classic uncertainty visualization
techniques and introduces two novel paradigms appropriate for surgical environments. We also introduce a novel game-based
approach to evaluate visualization effectiveness before surgery. The game scenario emulates the cognitive decision-making
process during tumor resection allowing quantitative evaluation of visualization effectiveness in a non-threatening environment
while training neurosurgeons to better understand uncertainty.
Results Six clinicians and three computer scientists participated in a study using our game. Participants explored different
uncertainty visualization techniques in a tumor resection task and provided feedback. Surgeon-participants preferred surgeon-
centric approaches, which emphasize uncertainty near the surgical probe. They also preferred explicit numerical measures
of uncertainty displayed in millimeters. The game provided valuable insights into uncertainty visualization preferences and
interpretation.
Conclusions We provide an open-source 3D Slicer module for visualizing registration uncertainty and a game that allows
users to explore uncertainty visualization for tumor resection surgery. UVisExplore provides a platform for exploring and
comparing various uncertainty visualization techniques while simulating the decision-making process during surgery. The
visualization module and the game proved to be a valuable communication tool and helped narrow the ﬁeld of candidate
visualizations that we plan to test during surgical procedures in the next phase of our research.

<a id="p001-b007"></a>

<!-- p001-b007 -->
Keywords Uncertainty visualization · Registration · Tumor resection surgery

<a id="p001-b008"></a>

<!-- p001-b008 -->
Introduction                                                 damage to surrounding brain tissue, ultimately increasing
                                                             patients’ overall quality of life and survival [1, 2]. To
The fundamental objective of brain tumor surgery is to max-  maximize positive outcomes, neuronavigation has helped
imize the extent of brain tumor resection while minimizing   considerably in providing intraoperative guidance to sur-
                                                             geons, allowing them to visualize the position of their
B M. Geshvadi                                                surgical instruments relative to the tumor and critical brain
                                                             structures in preoperative imaging [3]. However, neuronavi-
     Mahsa.Geshvadi001@umb.edu                               gation requires precise alignment (i.e., registration) between
1 UMass Boston, Boston, USA                                  the patient’s head and the preoperative imaging. Registration
2 Brigham and Women’s Hospital, Boston, USA                  errors of several millimeters at the start of surgery are typical
3 Harvard Medical School, Boston, USA                        [4]. Moreover, the registration accuracy and the validity of
4 Isomics, Inc, Cambridge, USA                               preoperative imaging decrease as surgery progresses due to

<a id="p001-b009"></a>

<!-- p001-b009 -->
123

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
1750  International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757

<a id="p002-b002"></a>

<!-- p002-b002 -->
Fig. 1 a Preoperative MRI. b Intraoperative MRI after brain shift   of relevant literature on visualization in medical imaging,
                                                                    including approaches for both qualitative and quantitative
brain shift and tumor resection, thus introducing additional        evaluations. Some studies have attempted to provide general
uncertainty into the localization of neuronavigation systems.       methods for visualizing uncertainty [14, 15]. However, our
                                                                    initial investigations through informal interviews found that
Brain shift                                                         surgeons ﬁnd many uncertainty visualization methods over-
                                                                    whelming, particularly in complex surgical environments
Brain shift is the dynamic and non-rigid deformation of the         where cognitive load is high.
brain caused by various physical, surgical, and biological
phenomena, such as head position, ﬂuid levels and osmotic              In this paper, we investigated the gap between exist-
concentration (Fig. 1). Brain shift invalidates the initial regis-  ing uncertainty visualization techniques and the practical
tration between the patient’s head and preoperative imaging         integration of these methods into the complex surgical envi-
and violates the rigid body assumption of most commercial           ronment. This complexity, and the diversity of personal
neuronavigation systems [5].                                        preferences among surgeons, exposed a need for tools to
                                                                    explore, customize, and evaluate uncertainty visualization
   Brain shift can be compensated by registering preopera-          methods. Thus, we developed UVisExplore, a Python-based
tive imaging (typically magnetic resonance imaging (MRI))           software module in 3D Slicer [16] for this purpose. We also
onto intraoperative imaging, such as MRI [6], surgical cam-         introduce a novel game-based approach for evaluating the
eras [7] or ultrasound (US) [8]. Intraoperative MRI is easily       effectiveness of these uncertainty visualization methods. Our
interpreted by neurosurgeons. However, acquiring intraoper-         goal is to help surgeons effectively understand the concept
ative MRI can require 90 + minutes of additional operating          of uncertainty and make more informed decisions.
room time and is expensive, disruptive to surgery [9], and
often not available. Other techniques use intraoperative 2D         Contributions
images from surgical or depth cameras to compensate for
brain shift. These techniques register preoperative MRI to          1. We introduce two novel uncertainty visualization
the 2D images [7, 10], offering ﬂexibility and low cost but             paradigms speciﬁcally tailored for intraoperative tumor
need an unobstructed view of the brain surface and are of lim-          resection: surgeon-centric and tumor-based uncertainty
ited use during resection. Intraoperative US is an inexpensive          visualization.
and real-time alternative to other imaging techniques. How-
ever, US images are difﬁcult to interpret and may not show          2. We present UVisExplore, a software system for explor-
tumor margins clearly [11, 12]. Multiple methods for reg-               ing a broad range of uncertainty visualization methods,
istering these different imaging modes to preoperative MRI              including classic methods, surgeon-centric, and tumor-
exist, but all are subject to spatially varying error and uncer-        based methods. The system facilitates interactive explo-
tainty.                                                                 ration of individual methods and their parameters and of
                                                                        combinations of these methods. This software is available
   Registration error and uncertainty, even when localized              under an open-source software license at (link-to-be-
to speciﬁc regions, can reduce a surgeon’s overall conﬁ-                provided-on-acceptance).
dence in neuronavigation. Providing a visualization of the
spatial distribution of registration uncertainty could help sur-    3. We introduce the use of game-based approaches for quan-
geons know where navigation can and cannot be trusted. We               tifying the effectiveness of uncertainty visualization. We
hypothesize that this knowledge will increase their conﬁ-               provide a game which simulates the decision-making
dence in neuronavigation. However, effectively conveying                process during tumor resection in the presence of reg-
the spatial distribution of registration uncertainty remains            istration uncertainty.
a signiﬁcant challenge. Geshvadi [13] provides a review
                                                                    Methods

<a id="p002-b003"></a>

<!-- p002-b003 -->
Exploring uncertainty visualization

<a id="p002-b004"></a>

<!-- p002-b004 -->
Visualization module

<a id="p002-b005"></a>

<!-- p002-b005 -->
UVisExplore is implemented as a custom Python module
                                                                    in 3D Slicer [16], an open-source medical image visualiza-
                                                                    tion platform. UVisExplore allows users to explore a variety

<a id="p002-b006"></a>

<!-- p002-b006 -->
123

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757  1751

<a id="p003-b002"></a>

<!-- p003-b002 -->
• Text mode displays registration uncertainty at the tooltip
                                                                    as a graphical overlay. The uncertainty can be visualized

<a id="p003-b003"></a>

<!-- p003-b003 -->
as a numerical measurement (e.g., 6 mm) or encoded in

<a id="p003-b004"></a>

<!-- p003-b004 -->
the size or shape of the cursor (Fig. 6A and B).
                                                                  • Color overlay mode uses classic color overlay methods

<a id="p003-b005"></a>

<!-- p003-b005 -->
but restricts the visualization to a sphere surrounding the

<a id="p003-b006"></a>

<!-- p003-b006 -->
instrument (Fig. 6C).
                                                                  • Auditory mode gives verbal warnings in high-uncertainty

<a id="p003-b007"></a>

<!-- p003-b007 -->
regions.
                                                                  • Flicker mode causes the image to ﬂicker when the instru-

<a id="p003-b008"></a>

<!-- p003-b008 -->
ment moves into unsafe regions.

<a id="p003-b009"></a>

<!-- p003-b009 -->
Fig. 2 User interface screenshot                                  Understanding user preference—qualitative
                                                                  evaluation
of uncertainty visualization methods and method features.
Based on feedback during interviews with neurosurgeons            Evaluating the effectiveness of uncertainty visualization is
and literature review (e.g., see [13]), we selected variable      challenging because uncertainty is intuitively communicated
features for each method (Fig. 2).                                and is inherently related to probabilities. It is also essential
                                                                  to assess its effectiveness under realistic conditions [19]. We
   Four different visualization categories are: classic 1) Color  evaluated the effectiveness of the visualizations both quali-
overlay (Fig. 3) and 2) image ﬁlter-based methods (Fig. 4)        tatively and quantitatively.
and our novel 3) Tumor-Based and 4) Surgeon-Centric meth-
ods. Features are controlled with sliders and checkboxes.            For qualitative studies, we used an iterative design process
                                                                  for exploring user preferences for uncertainty visualization.
   Tumor-based methods visualize uncertainty using ‘error         We initially discussed our motivation with two neurosur-
bars’ around the tumor boundary by drawing both minimum           geons, reﬁned it based on their input, and presented multi-
and maximum offset surfaces predicted by the registration         ple uncertainty visualization method initial prototypes and
uncertainty along the boundary (Fig. 5). It reveals a safe zone   obtained feedback through informal interviews and ques-
inside the minimum offset surface where surgeons can oper-        tionnaires. During demonstrations, we invited neurosurgeons
ate with conﬁdence. Grigoryan et al. [17] provide a similar       to express their ideas and insights regarding their perceived
visualization of boundary uncertainty using color maps.           effectiveness using the think-aloud protocol [20]. This pro-
                                                                  vided insights into what worked well and what did not,
Surgeon-centric methods                                           helping us reﬁne the visualization features.

<a id="p003-b010"></a>

<!-- p003-b010 -->
Focus the uncertainty visualization where the surgeon is most        We presented UVisExplore to a group of 15 subjects,
interested, i.e., at the tip of their surgical instrument in the  including one neurosurgeon, one medical doctor, three
navigation system (Fig. 6). This is similar to the sensitivity    senior image-guided neurosurgery researchers and ten junior
lens of Lundström et al. [18]. We investigated four different     researchers with computational and/or pre-medical back-
surgeon-centric modes designed for tumor resection surgery:       grounds. We presented the system and showed examples of
                                                                  the various visualization modes and features. Subjects were
                                                                  asked to ﬁll out an online survey during the presentation.
                                                                  Questions in the survey were designed to record the subjects’
                                                                  impressions about how useful and intuitive the various meth-
                                                                  ods and features were. At the end, the survey asked subjects
                                                                  for their preferred methods or combination of methods and
                                                                  posed an open-ended question for additional suggestions.

<a id="p003-b011"></a>

<!-- p003-b011 -->
Game-based evaluation of uncertainty
                                                                  visualization

<a id="p003-b012"></a>

<!-- p003-b012 -->
Ultimately, novel technologies for surgical guidance must
                                                                  be tested and evaluated in the operating room. However,
                                                                  focus on patient care and critical decision-making leave little

<a id="p003-b013"></a>

<!-- p003-b013 -->
123

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
1752                                International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757

<a id="p004-b002"></a>

<!-- p004-b002 -->
Fig. 3 A Color overlay (red
indicates high uncertainty, green
low). B A binary visualization to
categorize uncertainty based on a
user-selected threshold (e.g.,
above 3 mm of uncertainty). C
The color overlay can be visible
only when the uncertainty is
above the user-selected threshold

<a id="p004-b003"></a>

<!-- p004-b003 -->
Fig. 4 Image ﬁltering methods:
A Applies Gaussian blur based
on local uncertainty. B Adds
white noise where uncertainty is
higher. C Adjusts transparency
based on local uncertainty

<a id="p004-b004"></a>

<!-- p004-b004 -->
Fig. 5 A Tumor boundary
(green) with offset boundaries
(red, yellow) based on local
registration uncertainty at the
segmented boundary. B Red
boundary shows maximum
tumor extent. C 3D view displays
3D offset surfaces

<a id="p004-b005"></a>

<!-- p004-b005 -->
time for iterative exploration of user preferences and per-   a compelling, competitive activity that encourages users to
formance evaluation. To provide more controlled and less      stay engaged.
stressful environments, we introduce the concept of using
games to evaluate uncertainty visualization. A game can pro-     We developed a computer game for evaluating registration
vide realistic situations for learning about uncertainty and  uncertainty visualization during brain tumor resection in the
understanding its impact on surgical decisions. Users can     presence of brain shift. The user is presented with a preop-
explore various visualization methods, features, and combi-   erative MRI image after it has been deformably registered
nations and chose those that suit their preferences and the   to intraoperative imaging. The system has a corresponding
demands of the game. The game provides a backdrop for         map of spatially varying uncertainty of the deformable reg-
communication between user and researcher while offering      istration. The user is asked to virtually resect tumor from

<a id="p004-b006"></a>

<!-- p004-b006 -->
Fig. 6 Surgeon-centric methods
visualize uncertainty near the
instrument via A uncertainty in
millimeters, B a resizable cursor,
or C a localized color overlay

<a id="p004-b007"></a>

<!-- p004-b007 -->
123

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757  1753

<a id="p005-b002"></a>

<!-- p005-b002 -->
Fig. 7 Brain Image Deformation A the preoperative image and planned       approach leads to higher noise in areas with expected higher
resection (in green) after (imperfect) deformable registration to intra-  deformation.
operative imaging. This is the image seen by the game player. B shows
the true registration according to a simulated deformation-uncertainty       Next, we scaled the Perlin noise to deﬁne maximal dis-
generation. C highlights the difference between the true tumor bound-     placements in millimeters to 4 mm. This rescaled Perlin noise
ary at the time of intraoperative imaging and the boundary predicted by   is considered an upper bound of the displacement ﬁeld asso-
the (imperfect) deformable registration                                   ciated with the residual registration errors. The uncertainty
                                                                          map was then generated by calculating the Euclidean dis-
the image with and without visualization of the registra-                 tance of this upper bound in millimeters. We then created the
tion uncertainty. This game allows users to set visualization             true but hidden registration error by multiplying the upper
parameters.                                                               bound of the displacement ﬁeld by another Perlin noise nor-
                                                                          malized between 0 and 1. This ensured that registration error
Data                                                                      is upper-bounded by the uncertainty.

<a id="p005-b003"></a>

<!-- p005-b003 -->
Figure 7 shows sample image data from a clinical case used                   Finally, we created a triplet of images comprising 1) a
in our game. In a clinical situation, the true deformable regis-          registered image that compensates for brain shift but is sub-
tration is unknown (otherwise the uncertainty would be zero).             ject to registration error; 2) an uncertainty map showing the
There are methods for simultaneously estimating registration              distribution of uncertainty in the registration error, which
and uncertainty. However, it is still an open question as to how          indicates the upper bound of uncertainty; and 3) a registra-
to validate the predicted uncertainties. For this reason, our             tion error map showing the actual registration error as ground
game used simulated deformation and uncertainty pairs. Sim-               truth. This triplet provided a comprehensive dataset for users
ulation allowed us to deﬁne ‘known’ deformable registration               to explore uncertainty visualization and ground truth mea-
and then to generate corresponding registration uncertainty               surements could be used for quantitative evaluation.
and predicted deformable registration for use in the game.
This approach provided known ground truth registration and                Object of the game
uncertainty maps to support quantitative evaluation.
                                                                          The goal is to resect tumor as completely as possible with-
   We utilized preoperative images of contrast enhancing                  out removing healthy tissue. Players are presented with the
brain tumors from the ReMIND dataset [21]. Speciﬁcally,                   imperfectly registered preoperative image and (sometimes)
we select post-contrast T1 scans with manual delineations                 with a visualization of the registration uncertainty map. Play-
of the tumors. From this dataset, 2D axial slices showing                 ers know that the registration is imperfect and that they can
brain tumors were selected from clinical datasets. To simulate            use the uncertainty map to guide their decision-making about
deformable registration and its corresponding uncertainty, we             whether to resect at a particular location (for example, to
generated an uncertainty map using Perlin noise [22]. Perlin              avoid resection in regions near the tumor boundary where
noise, known for its structured and locally smooth character-             uncertainty is high).
istics, has previously been used to simulate resection cavities
[23]. To mimic realistic conditions where brain shift does not            Scoring
affect the skull, the displacement ﬁeld is set to zero outside
the brain. As most deformations are expected to occur near                Players receive positive points for every true tumor pixel
the tumor due to tissue resection, retraction, and other surgi-           erased. They receive negative points for every pixel outside
cal maneuvers, we multiplied the Perlin noise by a Gaussian               the tumor erased (Fig. 8). The ﬁnal score is a weighted sum of
dilution of the binary segmentation mask of the tumor. This               these positive and negative points; typically, negative points
                                                                          are given larger weights to emulate the importance of pre-
                                                                          serving healthy tissue.

<a id="p005-b004"></a>

<!-- p005-b004 -->
Gameplay

<a id="p005-b005"></a>

<!-- p005-b005 -->
Preliminary setup

<a id="p005-b006"></a>

<!-- p005-b006 -->
A 5-min tutorial explains that the preoperative image has
                                                                          been deformed to match intraoperative imaging but that
                                                                          the deformable registration is imperfect and has an associ-
                                                                          ated spatially varying registration uncertainty. The available
                                                                          uncertainty visualization modes and features are explained
                                                                          and demonstrated. The order that these modes are presented

<a id="p005-b007"></a>

<!-- p005-b007 -->
123

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
1754  International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757

<a id="p006-b002"></a>

<!-- p006-b002 -->
Fig. 8 The orange tip indicates the user’s resection tool, and the black
area shows the resected region. A When the tip is within the true tumor,
the user earns points. B When resecting outside the tumor, loses points

<a id="p006-b003"></a>

<!-- p006-b003 -->
Fig. 10 Challenge level: Users only see the uncertainty visualization
                                                                          they selected and do not have access to scores or the actual registration
                                                                          error distribution

<a id="p006-b004"></a>

<!-- p006-b004 -->
Fig. 9 Training level: Users can view the actual registration error dis-  Challenge level
tribution (shown in white) and their real-time scores. This example
includes both tumor-based and surgeon-centric text mode visualizations    The second level more closely emulates real tumor resection,
                                                                          where surgeons do not necessarily know if the tissue they are
was randomized to prevent bias. Players are then presented                resecting is tumor or healthy tissue. Thus, in this level, players
with a ﬁrst deformably registered image and its registration              cannot see their scores, or the ground truth images (Fig. 10).
uncertainty map. They are encouraged to explore different                 No undo option is provided, so players need to resect critical
visualization features.                                                   areas with care.

<a id="p006-b005"></a>

<!-- p006-b005 -->
Players perform the challenge twice: ﬁrst without visual-
                                                                          ization to establish a baseline of what they would resect with
                                                                          just knowing that the registration was imperfect. Second,
                                                                          players perform the resection on the same dataset but with
                                                                          uncertainty visualization. Positive and negative scores with
                                                                          and without visualization are revealed after both attempts at
                                                                          the challenge level.

<a id="p006-b006"></a>

<!-- p006-b006 -->
Training level                                                            Evaluation

<a id="p006-b007"></a>

<!-- p006-b007 -->
The purpose of this level is to introduce players to the goal             We performed a study in which ﬁve neurosurgeons, one med-
of the game, the gameplay, and the concept of uncertainty. In             ical doctor without neurosurgery training, and three computer
this level, players can see the ground truth deformation and              scientists used our game in the presence of a researcher. Dur-
their negative and positive scores to understand the effects of           ing the preliminary setup and training levels, the researcher
their decisions while playing (Fig. 9). Players resect tumor              recorded player comments and feedback about the visualiza-
by moving their computer mouse over the area they want to                 tion techniques, observed how the techniques were explored,
resect. Training time is limited to provide equal practice time           and recorded the mode, features, or combination of modes
for players. Players are allowed to continue to explore and               that the player selected for the challenge level.
customize and change their selected visualization during the
training level. At the end of this level, their ﬁnal visualization
choice is ﬁxed and used in the next level.

<a id="p006-b008"></a>

<!-- p006-b008 -->
123

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757  1755

<a id="p007-b002"></a>

<!-- p007-b002 -->
Table 1 Uncertainty Visualization selection for participants            visualization technique in the operating room, 80% of the
                                                                        neurosurgeons responded in the afﬁrmative.
Participant #  Selected Uncertainty Visualization Technique
                                                                           We hypothesized that players would achieve higher pos-
1              CO + SCTM                                                itive scores and lower negative scores with uncertainty
2              CO + TB                                                  visualization. All non-neurosurgeon participants received
3              SCTM + TB                                                fewer negative scores with uncertainty visualization. Since
4              SCCO + SCTM + TB                                         negative scores reﬂect the resection of healthy tissue, reduc-
5              CO + SCTM + TB                                           ing negative scores is particularly important. Therefore,
6, 7, 8, 9     SCTM + TB                                                the uncertainty visualization appears to improve decision-
                                                                        making for non-neurosurgeons (Table 2).
Participants 1–3: computer scientist, Participant 4: MD without neuro-
surgery training, Participants 5–9: neurosurgeons. CO Color Overlay,       The results were more mixed for the neurosurgeons (par-
SCTM Surgeon Centric Text Mode, SCCO Surgeon Centric Color              ticipants 5–9). Only 40% of surgeons improved their overall
Overlay, TB Tumor Based.                                                scores, and only 40% reduced their negative scores.

<a id="p007-b003"></a>

<!-- p007-b003 -->
Results                                                                    In post-game interviews, two neurosurgeons explained
                                                                        that they ignored the uncertainty visualization. Without the
Exploring uncertainty visualization                                     ground truth image provided at the Challenge level, they
                                                                        relied on their knowledge of anatomy to make decisions.
Our subject survey showed that tumor-based visualizations               Essentially, they were more conservative near critical struc-
were selected as the most intuitive. Regarding usefulness,              tures and less conservative where excessive resection was
53% of subjects speciﬁed tumor-based methods. The neu-                  not critical. A third clinician dismissed the uncertainty map
rosurgeon pointed out that the most helpful visualization               altogether because it did not ﬁt their knowledge and expe-
method depends on context (e.g., during presurgical plan-               rience. In particular, they expected the direction of brain
ning, during tumor resection, or during a time-out during               shift to follow gravity and they expected higher uncertain-
surgery) and emphasized the need for a customizable tool.               ties inside the tumor and lower at the skull. Their skepticism
Many subjects made valuable suggestions which we used to                biased them against the game from the start. This feedback
enhance UVisExplore. In addition, users expressed a strong              was very important as it reﬂected that our Perlin noise-based
desire for the ability to control visualization features and the        simulation failed to take anatomy and physics into account;
need for interactive exploration of modes, mode combina-                future versions of the game can account for these biophysical
tions, and features.                                                    effects.

<a id="p007-b004"></a>

<!-- p007-b004 -->
Game-based evaluation of uncertainty                                    Discussion and conclusions
visualization
                                                                        We present UVisExplore, a software system designed to
Table 1 shows what game players selected for uncertainty                explore, teach, and evaluate a broad range of techniques for
visualization after the training level. 88% of participants             visualizing registration uncertainty during tumor resection
included tumor-based modes, and 88% included text modes.                surgery. We developed UVisExplore to address the need for
All of the neurosurgeons selected a combination of tumor-               an easy-to-use tool for exploring visualization methods in
based and text-based modes. One of them also used a                     real and simulated environments. We used UVisExplore to
color overlay. 77% explored multiple techniques during the              teach clinicians about uncertainty visualization and to gather
training level and chose their ﬁnal method based on their               user feedback. After exploring different techniques, all neu-
exploration. None of the participants chose the ﬁltering,               rosurgeons showed a clear preference for tumor-based and
ﬂicker, or audio modes. Players stated that they found it dif-          surgeon-centric text modes.
ﬁcult to set useful thresholds for these modes.
                                                                           We introduced the use of a game paradigm for testing
   The selection of tumor-based and text modes by all                   the effectiveness of uncertainty visualization. We devel-
the neurosurgeons highlights the effectiveness of our novel             oped a game to simulate tumor resection after brain shift
techniques. Neurosurgeons were most interested in uncer-                to evaluate the effect of uncertainty visualization on sur-
tainty visualization centered on the surgical probe, with the           gical decision-making. Using the game, we found that
tumor boundary being the most critical area for uncertainty             non-surgeons improved their scores when uncertainty visu-
visualization. When asked if they would use their selected              alization was present. Our results were more mixed for
                                                                        neurosurgeons. In general, uncertainty visualization was less
                                                                        helpful to them. However, during post-game interviews, we

<a id="p007-b005"></a>

<!-- p007-b005 -->
123

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
1756                                        International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757
Table 2 Level 2 Game Scores
                             Participant #  Without Visualization            With Visualization
                                                                             Positive
                                            Positive               Negative                                               Negative

<a id="p008-b002"></a>

<!-- p008-b002 -->
1              259                    − 22      259                                          − 11
                                                                                                                          −1
                             2              279                    − 18      237                                          − 48

<a id="p008-b003"></a>

<!-- p008-b003 -->
3              347                    − 84      318                                          0
                                                                                                                          − 12
                             4              156                    0         169                                          − 35
                                                                                                                          −3
                             5              163                    − 24      176                                          − 31
                                                                                                                          −6
                             6              315                    − 33      294

<a id="p008-b004"></a>

<!-- p008-b004 -->
7              262                    − 26      206

<a id="p008-b005"></a>

<!-- p008-b005 -->
8              284                    − 23      297

<a id="p008-b006"></a>

<!-- p008-b006 -->
9              264                    −6        274

<a id="p008-b007"></a>

<!-- p008-b007 -->
(participant roles as in Table 1). The best possible score: 404 positive and zero negative.

<a id="p008-b008"></a>

<!-- p008-b008 -->
learned several things that we plan to use to improve our        decision-making. This tool cannot begin to model the com-
game for future work.                                            plexity of tumor surgery, but it can allow surgeons to explore
                                                                 and understand the concepts of uncertainty in navigation in
   One limitation of our work is that neurosurgeons were not     a controlled and safe environment.
involved in selecting speciﬁc cases or deformation models
for our experiments. As a result, we found that some of the         In future, we plan to add more levels to our game and
simulated tumor deformations are not physically realistic. In    include a more diverse set of tumor images, and we also plan
future work, we plan to develop simulations that incorporate     to develop a 3D version of the game. We aim to make the next
typical properties of brain shift and that respect anatomical    version more dynamic, with the brain shift occurring over
constraints. These insights highlight the importance of con-     the course of the tumor resection, and we plan to improve
sidering neuroanatomy when deforming the image and of            simulation accuracy and explore different surgical scenar-
close collaboration with neurosurgeons to ensure that images     ios, such as during presurgical planning, tumor resection,
are clinically relevant and that simulations are intuitive. We   or a time-out during surgery, where different visualization
learned that uncertainty is more signiﬁcant in critical areas,   techniques might be more or less valuable. We plan to use
such as motor function and language regions, where sur-          UVisExplore and our game-based approach as a training tool
geons will perform more conservative resections. We plan         for neurosurgeons and neurosurgical residents to teach them
to add cost functions to our scoring system that weigh criti-    about uncertainty and improve their understanding of it. Ulti-
cal regions more heavily than non-critical regions. Because      mately, we plan to begin evaluating uncertainty visualization
our synthetic deformation was not entirely believable (in one    in real surgical settings.
case, the brain shifted against gravity), some neurosurgeons
mistrusted the visualization and used their prior knowledge      Funding This work was funded in part by the U.S. National Insti-
instead. In spite of these challenges, we believe that game-     tutes of Health (NIH) through grants R01EB032387, R01EB027134,
based methods are an important new direction for evaluating      P41EB028741, and funded in part by the Massachusetts Life Sciences
uncertainty visualization.                                       Center through grant Bits-to-Bytes 34428.

<a id="p008-b009"></a>

<!-- p008-b009 -->
One limitation is the difﬁculty in accurately simulating the  Declarations
complexity of brain tumor surgery in a 2D game model. High-
grade brain tumors often have inﬁltrative components that        Conﬂict of interest The authors have no competing interests to declare.
extend beyond the gadolinium-enhancing margins, and the
extent of safe resection is determined by numerous factors.      Ethics approval This study was approved by the Institutional Review
Furthermore, brain shift is a multifactorial process inﬂuenced   Board (IRB) of Brigham and Women’s Hospital.
by skull opening, tissue manipulation, edema, microhem-
orrhages, and other intraoperative factors that develop with     Informed consent This article does used patient data from a public
varying intensity and timelines. We do not attempt to predict    database under IRB approval.
all deformations. While intraoperative ultrasound and MRI
can mitigate uncertainty to some extent, there will always
remain some uncertainty. It is important that surgeons under-
stand and appreciate this uncertainty during intraoperative

<a id="p008-b010"></a>

<!-- p008-b010 -->
123

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
International Journal of Computer Assisted Radiology and Surgery (2025) 20:1749–1757  1757

<a id="p009-b002"></a>

<!-- p009-b002 -->
References                                                                 13. Geshvadi M (2025) Visualizing uncertainty in image guided
                                                                                surgery a review. arXiv preprint arXiv:2501.06280
 1. Sanai N, Polley M-Y, McDermott MW, Parsa AT, Berger MS (2011)
     An extent of resection threshold for newly diagnosed glioblas-        14. Weiskopf D (2022) Uncertainty visualization: concepts, methods,
     tomas: clinical article. J Neurosurg 115(1):3–8. https://doi.org/10.       and applications in biological data visualization. Front Bioinf.
     3171/2011.2.JNS10998                                                       https://doi.org/10.3389/fbinf.2022.793819

<a id="p009-b003"></a>

<!-- p009-b003 -->
2. González-Darder José M (2019) Trepanation, Trephining and              15. Gillmann C, Saur D, Wischgoll T, Scheuermann G (2021)
     Craniotomy: History and Stories. Springer International Publish-           Uncertainty-aware visualization in medical imaging–a survey.
     ing, Cham                                                                  Comput Graph Forum 40(3):665–689. https://doi.org/10.1111/cgf.
                                                                                14333
 3. Marcus HJ, Pratt P, Hughes-Hallett A, Cundy TP, Marcus AP,
     Yang G-Z, Darzi A, Nandi D (2015) Comparative effectiveness           16. Fedorov A, Beichel R, Kalpathy-Cramer J, Finet J, Fillion-Robin
     and safety of image guidance systems in surgery: a preclinical             J, Pujol S, Bauer C, Jennings D, Fennessy F, Sonka M, Buatti J,
     randomised study. The Lancet 385:S64. https://doi.org/10.1016/             Aylward S, Miller JV, Pieper S, Kikinis R (2012) 3D slicer as an
     S0140-6736(15)60379-8                                                      image computing platform for the quantitative imaging network.
                                                                                Magn Reson Imag 30(9):1323–1341. https://doi.org/10.1016/j.mri.
 4. Frisken S, Luo M, Juvekar P, Bunevicius A, Machado I, Unadkat               2012.05.001
     P, Bertotti MM, Toews M, Wells WM, Miga MI, Golby AJ (2019)
     A comparison of thin-plate spline deformation and ﬁnite element       17. Grigoryan G, Rheingans P (2002) Probabilistic surfaces: Point
     modeling to compensate for brain shift during tumor resection. Int         based primitives to show surface uncertainty. In: IEEE Visualiza-
     J Comput Ass Radiol Surg 15(1):75–85. https://doi.org/10.1007/             tion, 2002. VIS 2002
     s11548-019-02057-2
                                                                           18. Lundström C, Ljung P, Persson A, Ynnerman A (2007) Uncer-
 5. Gerard IJ, Kersten-Oertel M, Hall JA, Denis Sirhan D, Collins L             tainty visualization in medical volume rendering using probabilistic
     (2021) Brain shift in neuronavigation of brain tumors: an updated          animation. IEEE Trans Visual Comput Graph 13(6):1648–1655.
     review of intra-operative ultrasound applications. Front Oncol.            https://doi.org/10.1109/TVCG.2007.70518
     https://doi.org/10.3389/fonc.2020.618837
                                                                           19. Hullman J, Qiao X, Correll M, Kale A, Kay M (2019) In pursuit
 6. Nimsky C, Ganslandt O, Cerny S, Hastreiter P, Greiner G,                    of error: a survey of uncertainty visualization evaluation. IEEE
     Fahlbusch R (2000) Quantiﬁcation of, visualization of, and com-            Trans Visual Comput Graph 25(1):903–913. https://doi.org/10.
     pensation for brain shift using intraoperative magnetic resonance          1109/TVCG.2018.2864889
     imaging. Neurosurgery 47:5
                                                                           20. Jääskeläinen R (2010) Think-aloud protocol. In: Gambier Y, van
 7. Haouchine N, Juvekar P, Wells III WM, Cotin S, Golby A, Frisken S           Doorslaer L (eds) Handbook of translation studies: volume 1. John
     (2020) Deformation aware augmented reality for craniotomy using            Benjamins Publishing Company, Amsterdam, pp 371–373
     3D/2D non-rigid registration of cortical vessels. In: Martel AL,
     Abolmaesumi P, Stoyanov D, Mateus D, Zuluaga MA, Kevin Zhou           21. Juvekar P, Dorent R, Kögl F, Torio E, Barr C, Rigolo L, Galvin C,
     S, Racoceanu D, Joskowicz L (eds) Medical image computing and              Jowkar N, Kazi A, Haouchine N, Cheema H, Navab N, Pieper S,
     computer assisted intervention – MICCAI 2020: 23rd International           Wells WM, Bi WL, Golby A, Frisken S, Kapur T (2024) ReMIND:
     Conference, Lima, Peru, October 4–8, 2020, Proceedings, Part IV.           the brain resection multimodal imaging database. Sci Data 9:491
     Springer International Publishing, Cham
                                                                           22. Perlin K (2002) Improving noise,” In: Proceedings of the 29th
 8. Xiao Y, Rivaz H, Chabanas M, Fortin M, Machado I, Yangming                  annual conference on Computer graphics and interactive tech-
     O, Heinrich MP, Schnabel JA, Zhong X, Maier A, Wein W, Shams               niques
     R, Kadoury S, Drobny D, Modat M, Reinertsen I (2020) Eval-
     uation of MRI to ultrasound registration methods for brain shift      23. Pérez-García F, Dorent R, Rizzi M, Cardinale F, Frazzini V, Navarro
     correction: the CuRIOUS2018 challenge. IEEE Trans Med Imag                 V, Essert C, Ollivier I, Vercauteren T, Sparks R, Duncan JS,
     39(3):777–786. https://doi.org/10.1109/TMI.2019.2935060                    Ourselin S (2021) A self-supervised learning strategy for post-
                                                                                operative brain cavity segmentation simulating resections. Int J
 9. Altaf A, Shakir M, Malik MJA, Arif A, Islam O, Mubarak F, Knopp             Comput Ass Radiol Surg 16(10):1653–1661. https://doi.org/10.
     E, Khan Siddiqui S, Enam A (2023) Intraoperative use of low-ﬁeld           1007/s11548-021-02420-2
     magnetic resonance imaging for brain tumors: a systematic review.
     Surg Neurol Int 14:357. https://doi.org/10.25259/SNI_510_2023         Publisher’s Note Springer Nature remains neutral with regard to juris-
                                                                           dictional claims in published maps and institutional afﬁliations.
10. Fan X, Roberts DW, Schaewe TJ, Ji S, Holton LH, Simon DA,
     Paulsen KD (2016) Intraoperative image updating for brain shift       Springer Nature or its licensor (e.g. a society or other partner) holds
     following dural opening. J Neurosurg 126(6):1924–1933. https://       exclusive rights to this article under a publishing agreement with the
     doi.org/10.3171/2016.6.JNS152953                                      author(s) or other rightsholder(s); author self-archiving of the accepted
                                                                           manuscript version of this article is solely governed by the terms of such
11. Dorent R, Haouchine N, Kogl F, Joutard S, Juvekar P, Torio E,          publishing agreement and applicable law.
     Golby AJ, Ourselin S, Frisken S, Vercauteren T, Kapur T (2023)
     Uniﬁed brain MR-ultrasound synthesis using multi-modal hier-
     archical representations. In: International conference on medical
     image computing and computer-assisted intervention

<a id="p009-b004"></a>

<!-- p009-b004 -->
12. Dorent R, Torio E, Haouchine N, Galvin C, Frisken S, Golby A,
     Kapur T, Wells WM (2024) Patient-speciﬁc real-time segmenta-
     tion in trackerless brain ultrasound. InInternational Conference on
     Medical Image Computing and Computer-Assisted Intervention.
     Cham: Springer Nature Switzerland

<a id="p009-b005"></a>

<!-- p009-b005 -->
123
