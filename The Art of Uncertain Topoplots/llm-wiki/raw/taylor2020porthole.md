---
id: "taylor2020porthole"
title: "Porthole and Stormcloud: Tools for Visualisation of Spatiotemporal M/EEG Statistics"
source_file: "The Art of Uncertain Topoplots/papers/uncited/taylor2020porthole.pdf"
source_sha256: "32e0ec83bd1144419495528a43133640c75c0edde082396d354d6e157ddbc93f"
extraction_format: 1
---

# Porthole and Stormcloud: Tools for Visualisation of Spatiotemporal M/EEG Statistics — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Neuroinformatics
https://doi.org/10.1007/s12021-019-09447-6

<a id="p001-b002"></a>

<!-- p001-b002 -->
SOFTWARE ORIGINAL ARTICLE

<a id="p001-b003"></a>

<!-- p001-b003 -->
Porthole and Stormcloud: Tools for Visualisation of Spatiotemporal
M/EEG Statistics

<a id="p001-b004"></a>

<!-- p001-b004 -->
Jeremy A Taylor1,2,3,4 & Marta I Garrido1,2,3,5,6

<a id="p001-b005"></a>

<!-- p001-b005 -->
# Springer Science+Business Media, LLC, part of Springer Nature 2019

<a id="p001-b006"></a>

<!-- p001-b006 -->
Abstract
Electro- and magneto-encephalography are functional neuroimaging modalities characterised by their ability to quantify dynamic
spatiotemporal activity within the brain. However, the visualisation techniques used to illustrate these effects are currently limited
to single- or multi-channel time series plots, topographic scalp maps and orthographic cross-sections of the spatiotemporal data
structure. Whilst these methods each have their own strength and weaknesses, they are only able to show a subset of the data and
are suboptimal at articulating one or both of the space-time components.

<a id="p001-b007"></a>

<!-- p001-b007 -->
Here, we propose Porthole and Stormcloud, a set of data visualisation tools which can automatically generate context
appropriate graphics for both print and screen with the following graphical capabilities:

<a id="p001-b008"></a>

<!-- p001-b008 -->
• Animated two-dimensional scalp maps with dynamic timeline annotation and optional user interaction;
• Three-dimensional construction of discrete clusters within sparse spatiotemporal volumes, rendered with ‘cloud-like’ appear-

<a id="p001-b009"></a>

<!-- p001-b009 -->
ance and augmented by cross-sectional scalp maps indicating local maxima.

<a id="p001-b010"></a>

<!-- p001-b010 -->
These publicly available tools were designed specifically for visualisation of M/EEG spatiotemporal statistical parametric
maps, however, we also demonstrate alternate use cases of posterior probability maps and weight maps produced by machine
learning classifiers. In principle, the methods employed here are transferrable to visualisation of any spatiotemporal image.

<a id="p001-b011"></a>

<!-- p001-b011 -->
Keywords EEG . MEG . Space-time cube . Visualisation . Statistical parametric mapping . Machine learning

<a id="p001-b012"></a>

<!-- p001-b012 -->
Introduction                                                          and for the audience to understand them (Olah and Carter
                                                                      2017). Data visualisation is a critical, yet often overlooked
The ability to effectively communicate experimental findings          mode of communication with the potential to bridge this gap
is central to any scientific endeavour. As the complexity of our      by accentuating or summarising the author’s key messages in
research increases, there is an inherent tradeoff between the         a clear and efficient manner. However, whilst there are a num-
time investment necessary for the author to explain their ideas       ber of generic visualisation tropes that the reader has grown

<a id="p001-b013"></a>

<!-- p001-b013 -->
Electronic supplementary material The online version of this article  3 Centre for Advanced Imaging, University of Queensland,
(https://doi.org/10.1007/s12021-019-09447-6) contains supplementary        Brisbane, Australia
material, which is available to authorized users.
                                                                      4 School of Information Technology and Electrical Engineering,
* Jeremy A Taylor                                                          University of Queensland, Brisbane, Australia
     jeremy.taylor2@unimelb.edu.au
                                                                      5 School of Mathematics and Physics, University of Queensland,
1 Melbourne School of Psychological Sciences, University of                Brisbane, Australia
     Melbourne, Melbourne, Australia
                                                                      6 Australian Research Council Centre of Excellence for Integrative
2 Queensland Brain Institute, University of Queensland,                    Brain Function, Melbourne, Australia
     Brisbane, Australia

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
accustomed to, we suggest that these are largely suboptimal at                                                                             Neuroinform
articulating the necessary context surrounding the data in
some domain-specific subfields of neuroscience.                      multi-channel or ‘butterfly’ plot (Fig. 1b, or repeated drilling
                                                                     in multiple spatial locations). Whilst this representation of the
   Electroencephalography (EEG) and magnetoencephalog-               data is useful for understanding how the signal recorded from
raphy (MEG) are functional neuroimaging modalities which             one channel evolves over time, it provides no information on
measure fluctuations in electrical and magnetic components of        the spatial profile.
the electromagnetic field, respectively, as generated by the
brain in action. Both methods are characterised by an excellent         Another conventional way of displaying M/EEG data is
temporal resolution and a high density of sensors or channels,       through topographic scalp maps (Fig. 1c), which typically
often providing whole-scalp coverage. Whilst M/EEG data              display ERP/ERF activity spatially interpolated over channels
can be analysed on a discrete single-channel basis (Fig. 1a),        at a given time point, a range of time points, or the average
these channels can also be interpolated to create a two-             over all time points. In other words, this data representation
dimensional map (Fig. 1c) of brain activity over the full sur-       can be obtained by slicing a spatiotemporal volume of data
face of the scalp (Koles and Paranjape 1988). As such, the           across the x-y plane for a range of time points, t, a process
time series data from these recordings can be processed as a         otherwise referred to as time cutting (Bach et al. 2016).
three-dimensional volume, comprising the two spatial dimen-          Topographic scalp maps are often presented at specific time
sions on the surface of the scalp over time. We refer to these       points of interest, or as a sequence at set intervals over the
volumes as spatiotemporal or scalp-time images. In terms of          length of the t-axis, akin to small multiples, described by
analysis, transforming the data in this manner is particularly       Tufte (2001) as a set of small figures on shared axes for direct
useful for computational modelling, enabling us to obtain spa-       comparison. However, as the amount of paper required to
tiotemporal statistical parametric maps (SPM; Friston et al.         display the full sequence of scalp maps at the native sampling
2011; Litvak et al. 2011) and inquire about regionally specific      frequency is prohibitive, typically only a subset of these time
statistical effects across the dataset as a whole, without bias or   points are shown. As such, presenting the data in this manner
making any a priori assumptions, i.e. pre-selecting a subset of      is able to provide high spatial resolution, but low temporal
the data, such as specific channels and/or time components of        resolution.
the event-related potential/field (ERP/ERF).
                                                                        An orthographic projection (Fig. 1d) comprises a set of
   Spatiotemporal images are by no means a new construct,            three planar cross-sections which intersect orthogonally
nor specific to neuroscience. The generalist three-dimensional       through a single point within the spatiotemporal volume,
space model, representing a two-dimensional space over time          denoted here as (x,y,t). In addition to a topographic scalp
is more commonly referred to as a space-time cube, originally        map (i.e. cutting across the x-y plane at time t), temporal
devised by Torsten Hägerstrand (1970) for analysing social           slices are made perpendicular to both spatial axes in the x-
interactions on a geographical map. This model has since been        t and y-t planes, an operation referred to as space cutting
applied to many other domains, each with their own specific          (Bach et al. 2016). These projections offer high temporal
visualisation challenges and solutions, enabling the most im-        resolution and moderate spatial resolution with respect to
portant information within the volume to be easily interpret-        the point of interest but mask all other information as a
able by the intended audience. These challenges primarily            result. Such operations may be useful when the volume
stem from the fact that by presenting three-dimensional data         can be navigated by moving the point of interest via user
on a two-dimensional medium, whether this be in print or on          interaction, but are less than ideal for a static two-
screen, we are only able to accurately represent a subset of the     dimensional medium.
data. These two-dimensional visualisations can all be
expressed in terms of the operations which are applied to               It is worth noting that here, we refer to M/EEG sensor time
the space-time cube to extract these data. For a comprehensive       series data as ‘volumetric’ simply because they can be proc-
review of these operations, refer to Bach et al. (2016). Here,       essed as such, resulting in spatiotemporal images which are
we critique the core visualisation methods currently being           three-dimensional and can be fully described by the space-
used for presenting M/EEG analysis; single- or multi-                time cube model. It is also possible to reconstruct the sources
channel plots, serial topographic scalp maps and orthographic        of activity within the brain which give rise to the measures
projections, and later propose alternatives that we believe cap-     observed on the scalp. The visualisation methods for this type
ture more information from the data.                                 of image, as well as those acquired natively as a three-
                                                                     dimensional volume, such as magnetic resonance imaging
   A single-channel time series (as shown in Fig. 1a) can be         (MRI) or positron emission tomography (PET), fall outside
described as a vector extracted from a single point on the           the scope of this paper.
spatial x-y plane and parallel to the t-axis, an operation referred
to as time drilling (Bach et al. 2016). The responses measured          Although M/EEG are able to capture spatial and tem-
simultaneously from all sensors can also be overlaid onto a          poral changes in brain activity, all of these visualisation
                                                                     techniques currently being employed are limited in their
                                                                     ability to articulate one, if not all space-time components
                                                                     of the data. Over-reliance on these methods may be due to

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Neuroinform

<a id="p003-b002"></a>

<!-- p003-b002 -->
Fig. 1 Examples of existing M/
EEG visualisation methods. a
Time drilling - Single channel plot
of grand-average brain responses
evoked by attended standard
(blue) and deviant (red) stimuli,
recorded from fronto-central
(FCz) channel. Standard error
shown as shaded areas, star indi-
cates time points of significant
different responses (p < 0.05,
paired t-test, FDR corrected). b
Repeated drilling - Butterfly plot
of grand-average response to
attended deviant stimuli. Each
line indicates the ERP measured
at one of 64 channels. c Time
cutting - Topographic scalp maps
of grand-average response to
attended deviant stimulus, sam-
pled at 20 ms intervals from 0 to
400 ms. d Space cutting -
Orthographic projection of grand-
average response to attended de-
viant stimulus, sectioned through
the FCz channel at time 250 ms.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Neuroinform

<a id="p004-b002"></a>

<!-- p004-b002 -->
a dearth of freely available user-friendly tools which can       represent the proportion of signal that can be explained by
be used by both programmers and non-programmers alike,           the experimental conditions (Friston et al. 2011). To test
designed specifically for these modalities and spatiotem-        hypotheses about these conditions, t- or F-statistics and
poral data structures.                                           their associated p-values are obtained for each voxel as
                                                                 a linear combination of the β parameters and residual
   In this paper, we introduce Porthole and Stormcloud           variance, also known as a contrast (Poline et al. 2007).
(https://github.com/JeremyATaylor/Porthole), a set of            t- or F-contrasts differ in the types of questions they can
visualisation tools designed to address these shortcomings,      answer: the SPM t-test uses a single-tail and is only able
demonstrating improvements in the illustration of sparse         to test for positive effects (whether the response to one
spatiotemporal data through interactive two-dimensional ani-     condition is greater than another), whereas the F-test is
mations and three-dimensional rendering. In the Software         unsigned and can test for both positive and negative ef-
Overview and Implementation section, we break down each          fects (whether the responses to conditions differ).
individual component of the visual environment and outline
the operations performed in generating the visualisations. In       We therefore arrive at a corresponding three-
the Exemplar Applications section, we provide examples of        dimensional map of t- or F-values and wish to consider
figures produced when applying these tools to outputs from       the volume as a whole. However, as the spatiotemporal
three different analyses on empirical data (https://github.com/  volume can comprise in the order of 100,000 voxels, it
JeremyATaylor/Porthole/Datasets); namely statistical             becomes increasingly likely to make false discoveries
parametric maps, posterior probability maps, and machine         when performing a large number of statistical tests simul-
learning weight maps. Finally, we discuss the key                taneously. To determine where the effects of interest are
advantages, limitations, and possible future directions for      localised, the statistic map is thresholded at a given level
this work.                                                       of confidence, and any groups of voxels, or clusters of
                                                                 activity above this threshold are examined. This threshold
Overview of Data Properties                                      level can be computed using random field theory and
                                                                 family-wise error (FWE) correction for multiple compari-
The visualisation methods employed here were developed           sons over all voxels (Brett et al. 2004; Worsley 1995,
specifically for use with scalp-time images generated            1996), or remain uncorrected at the discretion of the user.
using Statistical Parametric Mapping (SPM; Friston               We can then draw conclusions about this thresholded data
et al. 2011), a univariate modelling technique commonly          at the cluster-level (the chance of finding another cluster
used for analysing neuroimaging data, as implemented             containing this number of voxels) or at the peak-level (the
within a freely available software package (Litvak et al.        chance of finding another single voxel of this value).
2011). In the following section, we provide a brief over-        Below, we propose techniques to visualise these three-
view of the SPM operations and terminology, the types of         dimensional t-/F-maps in a way which preserves both
images produced and the effects of interest within these         the higher temporal resolution of the data and the spatial
images. Using this framework as a basis allowed us to            topology of the activation clusters.
make some reasonable assumptions about the data, as
outlined in the Data Characteristics section, and directly       Data Characteristics
informed our design approach, detailed under Software
Overview and Implementation.                                     Using this SPM framework as a basis, we are able to make a
                                                                 number of key reasonable assumptions about the data and use
Statistical Parametric Mapping                                   these to directly inform our design approach:
                                                                 & Sparsity. By thresholding the data at high statistical sig-
SPM assumes that the distribution of values contained within
the image voxels are members of a known probability density          nificance, the volume will have high sparsity; the number
function, namely Student’s t or F distributions with mean zero.      of elements which are insignificant (NaN, or below thresh-
Any values considered unlikely to be drawn from this distri-         old) will vastly outweigh those elements which contain
bution are interpreted as effects resultant from the experimen-      numeric, non-zero values.
tal conditions.                                                  & Smoothness. As each element shares a contiguous rela-
                                                                     tionship with its neighbours in both the spatial and time
   To make such inferences, a mass-univariate approach is            dimensions, the volume as a whole, as well as the clusters
employed by independently estimating general linear                  of significant activity within the volume will have an in-
models (GLM) at each individual voxel by regressing all              herent smoothness.
of the experimental variables across all participants. The       & Unipolarity. The statistical t- and F-tests performed on
resulting coefficients, or β parameters from these models            the data only result in positive real numbers.

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Neuroinform                                                         in cartesian coordinates. For example, in Fig. 2, we show
                                                                    image number 100 of the total 101 images referring to time
Software Overview and Implementation                                t = 395 ms, with peak significance of t-value = 6.0576 spatial-
                                                                    ly located at voxel (18,21) on the x-y plane.
Programming Language
                                                                    Importing Data
We chose to write these tools for MATLAB (The Mathworks
Inc., Natick, Massachusetts), given that it is currently the pri-   For the visualisations to run independently of the SPM envi-
mary software used by the neuroimaging community. In this           ronment, we import these datasets from the universal NIfTI-1
way, the user does not need to leave their existing workflow or     format (.nii) into generic three-dimensional arrays and save in
install additional software. This also avoids potential compat-     MATLAB format (.mat) via the nii2ph function.
ibility issues, as any operating system and hardware configu-
ration currently running MATLAB should be able to use these         Initialising the Visual Environment
visualisation tools.
                                                                    Each dataset also requires specification of metadata and user
Porthole                                                            preferences via graphical user interface (ph_gui.m, shown in
                                                                    Appendix A), which are appended to the data structure.
Porthole (porthole.m) is our toolset for visualisation of spatio-
temporal statistics as animated scalp maps. As shown in Fig.           The data type, the p-value and correction associated with
2, the main display window comprises a two-dimensional car-         the SPM thresholding are shown in the legend. By default, the
tesian grid system, overlaid with a scalp outline with nose and     colour mapping is autofit to the global minimum and maxi-
ears used to indicate head orientation. The user also has the       mum values within the dataset. The user can also specify their
option for a secondary channel coordinate overlay for inter-        preferred thresholds, which may be useful in defining a com-
pretation in sensor space. Iterating through each time slice, the   mon legend to be shared by a series of visualisations, enabling
animation is performed by assigning variations in colour to         direct comparison between them, or lowering the precision of
each element in the grid.                                           these extrema.

<a id="p005-b002"></a>

<!-- p005-b002 -->
Visual Components                                                      In order to annotate the timeline and readout, the epoch
                                                                    timing is defined by the sampling frequency and pre-
The display window is also framed by a number of additional         stimulus interval. As the effects of interest may occur late
objects which provide the necessary contextual information to       within the epoch, the bounds of the animation loop can be
gain a full appreciation for the data.                              controlled by specifying the desired start and finish time.

<a id="p005-b003"></a>

<!-- p005-b003 -->
The legend (bottom left corner, ph_get_legend.m) is a gen-          The display window can be customised by setting the scalp
eral point of reference, summarising the contents of the dataset    shape to be circular or oval (0.8 width × 1 height voxel di-
as a whole. This indicates the type of data being shown, the        mensions), with options to overlay channel locations and/or
criteria used to threshold the data, the global maxima and          channel labels (ph_channel_plot.m) using the 10–10 or 10–20
minima within the dataset, and the colour mapping between           international standard template for EEG electrode placement
them. Our default colour mapping transitions from red to yel-       (Oostenveld and Praamstra 2001).
low, which denotes an increase in statistical significance with
a lower bound (Christen et al. 2013).                               Animating the Display Window

<a id="p005-b004"></a>

<!-- p005-b004 -->
The timeline (right, ph_get_timeline.m) gives the user a         To perform the animation process, the face colours of each
sense of the overall response and distribution of data along        element in the display grid are reset according to the changes
the t-axis. The length of the timeline is coloured by extracting    in data values read across time slices. The range of colours
the local maxima within each time bin (non-planar drilling in       able to be displayed on-screen are defined in a three-
Bach et al. 2016). This also serves a similar purpose as the        dimensional RGB (or red, green and blue additive)
single channel asterisk annotation as shown in Fig. 1a, indi-       colourspace, packaged as a three element vector or triplet.
cating the time windows of statistical significance and associ-     As such, we are able to perform standard linear algebra oper-
ated level of confidence. An arrowhead (ph_get_arrow.m) is          ations on this colour space. Should the user wish to display the
translated along the timeline with the animation, indicating the    image sequences at slower speeds, additional frames can be
current position within the volume and forms a key naviga-          generated by performing a sinusoidal interpolation between
tional tool when using the interactive mode.                        the colour triplets assigned to elements (x,y,t) and (x,y,t + 1)
                                                                    through vector calculus.
   The information readout (top left corner) displays the nu-
merical data relating to the current time slice. Parameters listed     Two different modes are provided for the user to display
are the image index, peri-stimulus time, the local maxima and       their datasets in the desired manner; animation mode and
the size and spatial location of peak local significance, shown

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Neuroinform

<a id="p006-b002"></a>

<!-- p006-b002 -->
Fig. 2 Example frame from Porthole visualisation. Scalp map animation  readout. Animation can also be controlled manually via user interaction.
is performed by iteratively assigning colours to each element in the   Data shown is a statistical parametric map, illustrating the main effect of
display window. The timeline summarises the overall response and       surprise, contrasting standard and deviant evoked responses to an
indicates current temporal position within the volume. The display     auditory oddball paradigm.
window is framed by contextual metadata in the legend and information

<a id="p006-b003"></a>

<!-- p006-b003 -->
interactive mode. In animation mode, the image sequences are           Fig. 3 Examples of Stormcloud visualisations. 3D spatiotemporalb
played automatically. Interactive mode pauses the animation
and enables the user to iterate between images manually, with-         clusters rendered from dual isometric perspectives with spatial
out interpolation, using the arrow keys. Animation mode is the         dimensions on x-y plane, time domain along z-axis, and voxel
default setting upon startup and the display mode can be tog-          transparency mapped to level of statistical significance. Peaks within
gled at any time by pressing the space bar.                            clusters of interest are annotated by cross-sectional 2D scalp maps. a
                                                                       Statistical parametric map - main effect of surprise, computed via t-con-
Stormcloud                                                             trast between standard and deviant responses, thresholded at p < 0.001
                                                                       (uncorrected). b Machine learning feature importance map - weights
Stormcloud (stormcloud.m) is an extension of the                       obtained from binary support vector machine classification between un-
Porthole framework used for rendering the full spatiotem-              attended standard and attended deviant responses, multiplied by grand
poral data as a volume, containing discrete cloud-like                 mean image and thresholded at top 5% highest contribution to model
clusters with scalp map annotations referring to peaks                 predictions. c Posterior probability map - evidence that attention boosts
within those clusters and are intended for publishing in               the evoked responses to both standard and deviant stimuli, computed via
print. Stormcloud uses a shared data structure with                    Bayesian model selection and thresholded at 90% posterior probability. d
Porthole (see Importing Data section) and a similar graph-             Time-frequency - alpha band phase coherence for main effect of surprise,
ical user interface (sc_gui.m, shown in Appendix B).                   computed via t-contrast between standard and deviant responses,
                                                                       thresholded at p < 10−6 (FWE corrected). The images and metadata used
                                                                       to create these figures are available at https://github.com/JeremyATaylor/
                                                                       Porthole/Datasets

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Neuroinform

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Neuroinform

<a id="p008-b002"></a>

<!-- p008-b002 -->
Rendering the Volume                                                    The set of scalp maps is obtained from given time indices
                                                                     using the ph_export_maps function, which generates high-
To model the data volumetrically (as illustrated in Fig. 3), we      resolution images akin to the Porthole display window and
first create a set of small cubic objects with unitary vertices for  saves them in the working directory. Like the Porthole
each voxel above threshold within the dataset. Rather than           customisation options, scalp shape can be specified as a circle
mapping colours to the data points using RGB components              or oval, and custom colour map thresholds can also be
as in Porthole, the voxel face colour is here set to a constant      adjusted.
mid-grey and the appearance is instead controlled by manip-
ulating transparency (or opacity) using a fourth component,          Exemplar Applications
alpha. These alpha values control whether a surface appears
fully transparent (α = 0), opaque (α = 1), or at infinitely many     In this section, we present three examples which highlight the
levels of semi-transparency (0 < α < 1). By normalising the          strengths of these visualisation tools and possible applications.
dataset, we can therefore perform a direct mapping such that         The experimental effect being analysed is known as Mismatch
the significance level for each voxel is proportional to its         Negativity (MMN; Näätänen 1990), which can be simply de-
transparency. When the collective set of voxels are rendered         scribed as sensory prediction error, the difference between
in this manner, the clusters have a cloud-like appearance,           responses to predictable and unpredictable stimuli, or the
where highly significant elements appear darker, less signifi-       brain’s response to surprise. The dataset used was provided
cant elements are lighter and insignificant voxels are invisible.    by Harris et al. (2018) and is freely available at https://
                                                                     figshare.com/s/1ef6dd4bbdd4059e3891. Each of these
   The volume is presented in isometric perspective, defined         examples operates on a basis set of pre-processed spatiotem-
in spherical coordinates as azimuth angle of 45° (rotated in the     poral images and returns a single thresholded image
x-y plane around the z-axis), and elevation angle of 35.264°         summarising the results. These thresholded images are then
(i.e. arctan(1/√2), rotated from the x-y plane toward the z-axis).   imported to Porthole and Stormcloud frameworks as per
In isometric perspective, the angles between the x, y and z--        Section 3.2.2, which in turn generate the visualisations.
axes appear equal (120°), providing a level of spatial accuracy      Porthole video screen captures corresponding to each of these
which is more directly interpretable than other methods of 3D        examples are available in the supplementary materials. Pre-
projection — parallel lines appear parallel, lines of the same       alpha versions of the Stormcloud toolset have also been used
length appear to have the same length, and surfaces with the         previously by Garrido et al. (2016), Timmermann et al. (2017)
same area appear to have the same area.                              , Larsen et al. (2018) and Garrido et al. (2018).

<a id="p008-b003"></a>

<!-- p008-b003 -->
However, although we are rendering the volume in three-           Dataset
dimensions, through the printing process we are ultimately
presenting the volume on a two-dimension surface from a              Experimental Design
single viewpoint. As many datasets contain irregular shapes,
a single viewpoint can obfuscate some of the data in the back-       A group of 21 healthy adults underwent EEG recording
ground. There are four possible isometric viewing angles to          whilst listening to auditory stimuli with two overlaid com-
choose from, which we describe in terms of the scalp orienta-        ponents; Gaussian white noise, which was played binau-
tion and which quadrant is closest to the observer; right-pos-       rally, and an auditory oddball paradigm that used pure
terior, right-anterior, left-anterior, and left-posterior. We rec-   tones, played monaurally. The oddball paradigm com-
ommend rendering the volume from all four of these different         prised a sequence of pure sinusoidal tones, 50 ms in du-
viewpoints and selecting those which best articulate the effects     ration, presented at 500 ms intervals and occasionally de-
to be conveyed.                                                      viating in frequency in 15% of trials. Silent intervals or
                                                                     ‘gaps’ were also embedded within the white noise, which
Annotating the Volume                                                could be singular or repeated. In a given block, partici-
                                                                     pants were asked to pay attention to these gap stimuli in
Whilst loading the dataset, Stormcloud automatically iden-           one ear whilst ignoring those in the other ear and report
tifies the discrete clusters of activity within the volume, as       the number via button press. All participants provided
well as the number of voxels and points of peak significance         written and verbal informed consent and were
within these clusters. Using these criteria as a guide, the author   compensated for their time in accordance with guidelines
can then specify which clusters they wish to annotate, such          set by the University of Queensland Human Research
that they can be explicitly referred to within the text. Using the
ph_draw_scalp function, scalp outlines are drawn around the
volume at the time points when these peaks occur and a com-
panion two-dimensional scalp map can be displayed next to
these points of interest.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Neuroinform

<a id="p009-b002"></a>

<!-- p009-b002 -->
Ethics committee. For more information regarding the              similarities between all voxels in the image (kernel method;
task, refer to Garrido et al. (2018) and Harris et al. (2018).    Schölkopf and Smola 2000).

<a id="p009-b003"></a>

<!-- p009-b003 -->
Data Collection and Pre-Processing                                   We first defined our basis dataset as the mean spatiotem-
                                                                  poral images, with one image for each participant and condi-
Continuous EEG data were recorded using a 64 channel              tion. Using the Support Vector Machine algorithm (SVM;
BioSemi ActiveTwo system (Amsterdam, Netherlands) with            Burges 1998), we trained a model to classify images accord-
electrode placement in accordance with the international 10–      ing to the labels ‘unattended standard’ and ‘attended deviant’
10 standard at a sampling frequency of 1024 Hz. Offline sig-      as a proof of concept, noting that the differences in ERP were
nal processing was performed using SPM12 (http://www.fil.         maximised between these two conditions. Considering each
ion.ucl.ac.uk/spm/). Data were re-referenced to the scalp av-     image as a datapoint in a high-dimensional space, SVM gen-
erage, high-pass filtered using a Butterworth filter with cutoff  erates a hyperplane which best separates the two conditions by
frequency at 0.5 Hz, downsampled to 200 Hz and low-pass           maximising the margin between them (we use the default soft-
filtered at 40 Hz. Experimental trials were epoched with −100     margin hyper-parameter, C = 1). This hyperplane then serves
to 400 ms peri-stimulus window and baseline corrected to the      as a binary decision boundary. As part of this training process,
−100 to 0 ms pre-stimulus interval. Trials with signal ampli-     each voxel within the image is assigned a weighting, which
tudes exceeding a ± 80 μV threshold were excluded from the        represents the relative contribution of that voxel toward clas-
analysis and ERPs for each condition were obtained by aver-       sification. Predictions for new test images are then made via
aging across trials. ERPs were converted to a set of four spa-    multiplication with the weight map, returning a signed scalar
tiotemporal NIfTI images per subject, interpolating scalp data    value indicating which side of the hyperplane the image lies
into a spatial 32 × 32 matrix for each time bin (101 samples      (in this instance, positive and negative values are classified as
from −100 to 400 ms, 5 ms increments), then smoothed using        ‘standard’ and ‘deviant’, respectively). To assess the perfor-
a Gaussian filter with FWHM 8 × 8 × 8 voxels.                     mance of the model, we employed a 10-fold cross-validation
                                                                  scheme (Hastie et al. 2001) and were able to discriminate
Statistical Parametric Maps                                       between the two experimental conditions with 80.95% accu-
                                                                  racy (p = 0.001, permutation test).
Using the mass-univariate general linear modelling approach
outlined in the previous Data Properties section, we analysed        Once we have established the model can predict accurately,
these spatiotemporal images using a 2 × 2 design with surprise    we often want to know which features inform the predictions,
and attention as factors, specifying four regressors: standard    or in this case points in space and time. Although it is com-
and deviant under attended and unattended conditions. We          monplace to inspect the resulting weight maps and intuit
then computed t-contrasts across the group with a cluster         which features are driving the model performance, direct in-
forming threshold at p < 0.001 (uncorrected). As illustrated      terpretation is not straightforward (Haufe et al. 2014). As all
in Fig. 3a, there are two large clusters for the main effect of   voxels contribute to the predictions, we cannot fully compre-
surprise, peaking at 160 ms (cluster-level p = 8.76 × 10−4,       hend the interactions between them on face value. For exam-
FWE corrected) and 400 ms (cluster-level p = 6.99 × 10−4,         ple, given that the original images and the weight map both
peak-level p = 6.51 × 10−5, FWE corrected), both located in       contain signed values, a negative weight applied to a negative
fronto-central scalp regions.                                     feature has a net positive influence on the model prediction.
                                                                  Similarly, a large weight can also be applied to a small feature,
Machine Learning Weight Maps                                      or vice versa, although when the data has adequate signal-to-
                                                                  noise ratio, a large weight assignment is unlikely to be a false
Machine learning methods are being increasingly applied to        positive (Schrouff and Mourão-Miranda 2018).
neuroimaging data as a means of decoding multivariate pat-
terns of neural activity associated with a given experimental        For visualisation purposes, we devised a simple method to
condition. In this example, we used the Pattern Recognition       summarise and better understand the spatiotemporal feature
for Neuroimaging Toolbox (PRoNTo; Schrouff et al. 2013).          contributions, referred to here as an ‘importance map’.
Given a set of images in NIfTI format, individual voxels with-    Focusing on ‘standard’ predictions, we first computed the
in each image are considered features. By assigning each im-      element-wise multiplication between the mean weight map
age a label, machine learning models can be trained to predict    (averaged across folds) and the grand mean image (averaged
these labels, with model performance tested through cross-        across participants). From the resulting distribution of voxels,
validation. In contrast with the mass-univariate approach,        the image was then thresholded at the top 5% largest values, as
these multivariate techniques instead jointly consider pairwise   shown in Fig. 3b. Although we only display a subset of the
                                                                  voxels, this importance map summarises 88.79% of the total
                                                                  net contributions toward a ‘standard’ classification, with the
                                                                  remaining voxels likely suppressing noisy or irrelevant
                                                                  information.

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Neuroinform

<a id="p010-b002"></a>

<!-- p010-b002 -->
It is worth noting that the mass univariate and multivariate    −100 to 400 ms, for each channel and trial. The resulting four-
approaches, displayed in Fig. 3a and b, respectively, are con-     dimensional spectrograms (space × time × frequency) were
sistent both in terms of the temporal and spatial extent of the    then rescaled relative to the average power in the baseline
significant clusters. However, as expected, the multivariate       pre-stimulus interval, −100 to 0 ms. To obtain spatiotemporal
approach is much more sensitive than the univariate approach,      data in the time domain, the power was averaged across trials
thereby revealing a greater number and extent of clusters.         for each experimental condition, then collapsed over each of
                                                                   the frequency bands; theta, alpha, beta and low gamma (30-
Posterior Probability Maps                                         40 Hz). As the phase data are imaginary numbers, this process
                                                                   was repeated using circular averaging to obtain the phase-
Another means of analysing spatiotemporal images is through        locking values. We therefore arrive at one spatiotemporal im-
probabilistic Bayesian inference. By placing a prior assump-       age for each condition, frequency band and participant.
tion on the general effects we expect to see in the data, we can
then update the likelihood of this assumption being true, given       The data shown in Fig. 3d is an SPM of the alpha phase
the data we actually observe. Such testable assumptions can        coherence for the main effect of surprise. In order to fulfil the
range from a simple null effect (or null model that is reminis-    assumption of sparsity required by Porthole and Stormcloud,
cent of the frequentist approach in used SPMs), to more so-        the results are thresholded at 10−6, FWE corrected.
phisticated alternative assumptions (or models) about what
has generated the data. This is formally known as Bayesian         Discussion
model selection (BMS) and is particularly useful for compar-
ing computational models at the group level.                       M/EEG data can be represented volumetrically as a three-
                                                                   dimensional space-time construction. Using computational
   The input for the BMS framework is a set of spatiotemporal      modelling techniques such as statistical parametric mapping,
images for each trial, condition and participant. Conditions are   we are able to analyse the rich spatiotemporal data as a whole,
then assigned model weightings based on the hypothesised rela-     rather than selecting subsets of channels and/or time windows
tionship between them. In this example, we focus on one model      by a priori assumption regarding the effects we expect to see.
in particular proposed by Garrido et al. (2018), which suggests    The resulting images output from this modelling contain a set
that attention boosts the evoked responses to both standard and    of discrete internal clusters with an inherent smoothness.
deviant stimuli. This implies that, across the four conditions,    Although the conventional methods of M/EEG visualisation
activity evoked by unattended standard stimuli has the lowest      each have their own strengths, they are only able to present a
amplitude, attended deviant is greatest, with attended standard    subset of the data, focusing primarily on articulating one of the
and unattended deviant approximately equivalent.                   space-time components. These visualisation techniques can be
                                                                   categorised as single channel time series, topographic scalp
   At each voxel, we compute the model evidence, or the            maps and orthographic cross-sections. Single channel plots,
likelihood of the observed data from individual participants       obtained from a given point in space on the x-y plane, have a
under the assumption that the model is true. The evidence for      high temporal resolution, but little to no spatial information.
the model is then converted to a posterior probability map at      Conversely, topographic scalp maps extracted from a given
the group level, which forms the output and can be manually        time point t, have very high spatial resolution, but do not
thresholded at the discretion of the user. For more detail on the  capture temporal information. Although a sequence of scalp
methodology behind these computations, refer to Harris et al.      maps can be presented in grid format, these are often grossly
(2018) and Rosa et al. (2010). For visualisation purposes, the     downsampled, hence dramatically comprising the temporal
probability map supporting this model shown in Fig. 3c (also       resolution. Orthogonal cross-sections are able to provide high
described in Harris et al. 2018) was thresholded at 90% pos-       spatiotemporal resolution with respect to a given point (x,y,t),
terior probability.                                                but are unable to provide a full appreciation of the cluster
                                                                   shape and extent without interactive user navigation.
Time-Frequency Domain
                                                                      In this paper, we introduced Porthole and Stormcloud, a set of
The high temporal resolution of M/EEG data also facilitates        visualisation tools which enable in print and on screen visualisa-
analysis in the time-frequency domain. Event related oscilla-      tion of M/EEG statistics across the whole spatiotemporal topog-
tions are widely studied with respect to specific frequency        raphy in a more comprehensive, informative and efficient man-
bands of interest known as theta (4-7 Hz), alpha (8-12 Hz),        ner using a combination of two-dimensional scalp animation and
beta (15-25 Hz) and gamma (greater than 30 Hz). Using a            three-dimensional rendering techniques. In addition, we suggest
Morlet wavelet transformation with window length of seven          that these methods offer improved resolution of all three space-
cycles, we computed instantaneous power and phase coher-           time components and also demonstrate their intended application
ence for the ERP in the time-frequency domain. Frequencies         in the context of our own empirical work.
ranging from 4 to 40 Hz were extracted from the full epoch,

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Neuroinform

<a id="p011-b002"></a>

<!-- p011-b002 -->
Porthole centres around two-dimensional topographic scalp          three spatial components. In these instances, the question
animation, which can be described as an iterative slicing opera-      of interest is precisely where the effects of interest are
tion across the spatiotemporal volume at each individual time         localised in space. M/EEG analysis was introduced in lat-
point. However, passively watching an animation necessitates          er versions of the SPM software. In this case, the two
that the viewer retains information in working memory, which          spatial components have lower precision, whereas the
may not suffice in gaining a full appreciation of the data — they     third time component has very high resolution. Whilst
must be aware of the current time point within the epoch, the         SPM analyses are applicable to all modalities, the way
spatial effects that have occurred previously, and potentially an-    results are currently presented does not make the distinc-
ticipate the spatial effects that will occur in the future. As a      tion between them. Irrespective of modality or size of the
countermeasure, we frame the display window with a dynamic            image, spatiotemporal M/EEG images are rescaled and
timeline, colour coded by the local maxima extracted from each        presented in a static orthographic template, assuming they
scalp map. This is akin to the asterisk annotation from the single    are structural with a given ratio between components. We
channel plots shown in Fig. 1a, indicating the time windows of        argue that these legacy issues with the software call for a
statistical significance and associated level of confidence. We       revised visualisation framework which better communi-
also provide the option for user interaction to pause the animation   cates the temporal component and cluster topology whilst
sequence and navigate the volume manually. Collectively, these        also providing greater user autonomy.
methods provide high resolution in both spatial and temporal
components of the data.                                                  Whilst these tools were optimised for use with statistical
                                                                      parametric maps (SPM) and our design process was informed
   Kristensson et al. (2009) suggest that space-time cube             by the underlying properties of M/EEG neuroimaging data,
visualisation systems similar to those presented here are             we also demonstrated alternate applications with Bayesian
more effective at communicating complex spatiotemporal                posterior probability maps and feature importance maps de-
information. In that study, users answered a series of                rived from machine learning weights. In principle, we envi-
questions by interpreting spatiotemporal data from either             sion that many, if not all of these methods are transferrable to
a static two-dimensional map with time-related annota-                essentially any spatiotemporal image.
tions, or a three-dimensional space-time cube representa-
tion which could be navigated interactively. Whilst the                  The code, manual and exemplar datasets for Porthole and
two-dimensional map provided significantly lower error                Stormcloud are freely available under the Creative Commons
rate for questions involving interpretation of the whole              Attribution Non-Commercial (CC BY-NC) licence via
space at a single time point, the space-time cube resulted            GitHub at https://github.com/JeremyATaylor/Porthole.
in halved response time (down from 121 to 60 s) for more
complex questions involving the integration of informa-               Information Sharing Statement The code for Porthole and
tion across all space and time.                                       Stormcloud is available under the Creative Commons
                                                                      Attribution Non-Commercial (CC BY-NC) licence via
   Stormcloud presents the spatiotemporal data volumetrically,        GitHub at https://github.com/JeremyATaylor/Porthole. The
rendering clusters of statistical significance with a cloud-like ef-  example data used to create the figures in this paper is
fect by scaling the opacity of individual voxels according to the     available at https://github.com/JeremyATaylor/Porthole/
level of significance. As these clusters may have irregular shapes    Datasets. The raw data was originally made publicly
and distributions, rendering the topography in three dimensions       available by Harris et al. (2018) at https://figshare.com/s/
may present problems when depicting the volume from a singu-          1ef6dd4bbdd4059e3891.
lar viewpoint, as some portion of the data can be obfuscated in
the background. As such, we depict the volume in four orthog-         Acknowledgements This work was supported by the Australian
onal views using common axes and select the pair which best           Research Council Centre of Excellence for Integrative Brain Function
articulates the overall topography. We also annotate the main         (ARC Centre Grant CE140100007), a University of Queensland
clusters of interest using companion topographic scalp maps at        Fellowship (2016000071) and a Foundation Research Excellence
time points of peak statistical significance. As noted by Fuchs       Award (2016001844) to MIG. We would like to thank Tyler Hobson
and Hauser (2009), a hybrid of multiple visualisation methods         for discussions on computer graphics methods, Clare Harris for providing
applied to different subregions of the volume can be especially       data, as well as Veronika Halász, Kit Melissa Larsen, Ilvana Dzafic,
useful in providing the necessary context for correct understand-     Jessica McFadyen and Chase Sherwell for providing feedback on the
ing. Stormcloud has moderate spatial and temporal resolution for      functionality of earlier versions of the toolbox.
the volume as a whole, and high spatial resolution at the specified
time points.                                                          Compliance with Ethical Standards

<a id="p011-b003"></a>

<!-- p011-b003 -->
Historically, SPM was developed for analysing neuro-               Conflict of Interest The authors declare no competing financial
imaging modalities with true three-dimensional proper-                interests.
ties, namely PET and fMRI data, the results of which have

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
Neuroinform

<a id="p012-b002"></a>

<!-- p012-b002 -->
Appendix A

<a id="p012-b003"></a>

<!-- p012-b003 -->
Fig. 4 Graphical user interface for specifying Porthole animation parameters and metadata for annotating the display
Appendix B

<a id="p012-b004"></a>

<!-- p012-b004 -->
Fig. 5 Graphical user interface for specifying Stormcloud preferences for volume orientation and cluster annotation

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Neuroinform                                                                          Olsen, L., Werge, T., Siebner, H. R., & Garrido, M. I. (2018).
                                                                                     Altered auditory processing and effective connectivity in 22q11.2
References                                                                           deletion syndrome. Schizophrenia Research, 197, 328–336. https://
                                                                                     doi.org/10.1016/j.schres.2018.01.026.
Bach, B., Dragicevic, P., Archambault, D., Hurter, C., & Carpendale, S.
      (2016). A descriptive framework for temporal data visualizations         Litvak, V., Mattout, J., Kiebel, S., Phillips, C., Henson, R., Kilner, J.,
      based on generalized space-time cubes. Computer Graphics                       Barnes, G., Oostenveld, R., Daunizeau, J., Flandin, G., Penny, W.,
      Forum, 36(6), 36–61. https://doi.org/10.1111/cgf.12804.                        & Friston, K. (2011). EEG and MEG data analysis in SPM8.
                                                                                     Computational Intelligence and Neuroscience, 2011, 852961.
Brett, M., Penny, W. D., & Kiebel, S. J. (2004). Introduction to random              https://doi.org/10.1155/2011/852961.
      field theory. In R. S. J. Frackowiak, K. J. Friston, C. D. Frith, R. J.
      Dolan, C. J. Price, S. Zeki, et al. (Eds.), Human brain function (2nd    Näätänen, R. (1990). The role of attention in auditory information pro-
      ed., pp. 867–879). Burlington: Academic Press.                                 cessing as revealed by event-related potentials and other brain mea-
                                                                                     sures of cognitive function. Behavioral and Brain Sciences, 13(2),
Burges, C. J. C. (1998). A tutorial on support vector machines for pattern           201–233. https://doi.org/10.1017/S0140525X00078407.
      recognition. Data Mining and Knowledge Discovery, 2(2), 121–
      167. https://doi.org/10.1023/a:1009715923555.                            Olah, C., & Carter, S. (2017). Research debt. Distill. https://doi.org/10.
                                                                                     23915/distill.00005.
Christen, M., Vitacco, D. A., Huber, L., Harboe, J., Fabrikant, S. I., &
      Brugger, P. (2013). Colorful brains: 14 years of display practice in     Oostenveld, R., & Praamstra, P. (2001). The five percent electrode system
      functional neuroimaging. NeuroImage, 73, 30–39. https://doi.org/               for high-resolution EEG and ERP measurements. Clinical
      10.1016/j.neuroimage.2013.01.068.                                              Neurophysiology, 112(4), 713–719. https://doi.org/10.1016/S1388-
                                                                                     2457(00)00527-7.
Friston, K. J., Ashburner, J. T., Kiebel, S. J., Nichols, T. E., & Penny, W.
      D. (2011). Statistical parametric mapping: The analysis of function-     Poline, J., Kherif, F., Pallier, C., & Penny, W. D. (2007). Contrasts and
      al brain images. London: Academic Press.                                       classical inference. In W. D. Penny, K. J. Friston, J. T. Ashburner, S.
                                                                                     J. Kiebel, & T. E. Nichols (Eds.), Statistical parametric mapping:
Fuchs, R., & Hauser, H. (2009). Visualization of multi-Variate scientific            The analysis of functional brain images (pp. 126–139). Amsterdam:
      data. Computer Graphics Forum, 28(6), 1670–1690. https://doi.org/              Elsevier Science.
      10.1111/j.1467-8659.2009.01429.x.
                                                                               Rosa, M. J., Bestmann, S., Harrison, L., & Penny, W. (2010). Bayesian
Garrido, M. I., Teng, C. L. J., Taylor, J. A., Rowe, E. G., & Mattingley, J.         model selection maps for group studies. NeuroImage, 49(1–3), 217–
      B. (2016). Surprise responses in the human brain demonstrate sta-              224. https://doi.org/10.1016/j.neuroimage.2009.08.051.
      tistical learning under high concurrent cognitive demand. NPJ
      Science of Learning, 1, 16006. https://doi.org/10.1038/npjscilearn.      Schölkopf, B., & Smola, A. J. (2000). Learning with kernels. Cambridge,
      2016.6.                                                                        MA: The MIT Press.

<a id="p013-b002"></a>

<!-- p013-b002 -->
Garrido, M. I., Rowe, E. G., Halász, V., & Mattingley, J. B. (2018).           Schrouff, J., & Mourão-Miranda, J. (2018, June 12–14). Interpreting
      Bayesian mapping reveals that attention boosts neural responses to             weight maps in terms of cognitive or clinical neuroscience:
      predicted and unpredicted stimuli. Cerebral Cortex, 28(5), 1771–               Nonsense? In 2018 international workshop on pattern recognition
      1782. https://doi.org/10.1093/cercor/bhx087.                                   in neuroimaging (PRNI) (pp. 1–4). https://doi.org/10.1109/PRNI.
                                                                                     2018.8423944.
Hägerstraand, T. (1970). What about people in regional science? Papers
      in Regional Science, 24(1), 7–24. https://doi.org/10.1111/j.1435-        Schrouff, J., Rosa, M. J., Rondina, J. M., Marquand, A. F., Chu, C.,
      5597.1970.tb01464.x.                                                           Ashburner, J., Phillips, C., Richiardi, J., & Mourão-Miranda, J.
                                                                                     (2013). PRoNTo: Pattern recognition for neuroimaging toolbox.
Harris, C. D., Rowe, E. G., Randeniya, R., & Garrido, M. I. (2018).                  Neuroinformatics, 11(3), 319–337. https://doi.org/10.1007/s12021-
      Bayesian model selection maps for group studies using M/EEG                    013-9178-1.
      data. Frontiers in Neuroscience, 12, 598. https://doi.org/10.3389/
      fnins.2018.00598.                                                        Timmermann, C., Spriggs, M. J., Kaelen, M., Leech, R., Nutt, D. J.,
                                                                                     Moran, R. J., et al. (2017). LSD modulates effective connectivity
Hastie, T., Friedman, J., & Tibshirani, R. (2001). The elements of statis-           and neural adaptation mechanisms in an auditory oddball paradigm.
      tical learning: Data mining, inference and prediction (1st ed.). New           Neuropharmacology. https://doi.org/10.1016/j.neuropharm.2017.
      York: Springer.                                                                10.039.

<a id="p013-b003"></a>

<!-- p013-b003 -->
Haufe, S., Meinecke, F., Görgen, K., Dähne, S., Haynes, J.-D., Blankertz,      Tufte, E. R. (2001). The visual display of quantitative information (2nd
      B., & Bießmann, F. (2014). On the interpretation of weight vectors             ed.). Cheshire: Graphics Press.
      of linear models in multivariate neuroimaging. NeuroImage, 87, 96–
      110. https://doi.org/10.1016/j.neuroimage.2013.10.067.                   Worsley, K. J. (1995). Estimating the number of peaks in a random field
                                                                                     using the Hadwiger characteristic of excursion sets, with applica-
Koles, Z. J., & Paranjape, R. B. (1988). Topographic mapping of the                  tions to medical images. The Annals of Statistics, 23(2), 640–669.
      EEG: An examination of accuracy and precision. Brain
      Topography, 1(2), 87–95. https://doi.org/10.1007/BF01129173.             Worsley, K. J. (1996). The geometry of random images. Chance, 9(1),
                                                                                     27–40.
Kristensson, P. O., Dahlback, N., Anundi, D., Bjornstad, M., Gillberg, H.,
      Haraldsson, J., et al. (2009). An evaluation of space time cube rep-     Publisher’s Note Springer Nature remains neutral with regard to jurisdic-
      resentation of spatiotemporal patterns. IEEE Transactions on             tional claims in published maps and institutional affiliations.
      Visualization and Computer Graphics, 15(4), 696–702. https://doi.
      org/10.1109/TVCG.2008.194.

<a id="p013-b004"></a>

<!-- p013-b004 -->
Larsen, K. M., Mørup, M., Birknow, M. R., Fischer, E., Hulme, O.,
      Vangkilde, A., Schmock, H., Baaré, W. F. C., Didriksen, M.,
