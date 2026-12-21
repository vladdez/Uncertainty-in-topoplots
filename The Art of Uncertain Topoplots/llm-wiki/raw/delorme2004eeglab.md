---
id: "delorme2004eeglab"
title: "EEGLAB: An Open Source Toolbox for Analysis of Single-Trial EEG Dynamics Including Independent Component Analysis"
source_file: "The Art of Uncertain Topoplots/papers/eeg/delorme2004eeglab.pdf"
source_sha256: "81b14a865f7f2d7037da8cb0e8b5087a2304f7993eb1489106db2b3f48afad26"
extraction_format: 1
---

# EEGLAB: An Open Source Toolbox for Analysis of Single-Trial EEG Dynamics Including Independent Component Analysis — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p001-b002"></a>

<!-- p001-b002 -->
EEGLAB: an open source toolbox for analysis of single-trial EEG
        dynamics including independent component analysis

<a id="p001-b003"></a>

<!-- p001-b003 -->
Arnaud Delorme, Scott Makeig

<a id="p001-b004"></a>

<!-- p001-b004 -->
Swartz Center for Computational Neuroscience, Institute for Neural Computation, University of California San
                              Diego, La Jolla CA 92093-0961; {arno,scott}@sccn.ucsd.edu

<a id="p001-b005"></a>

<!-- p001-b005 -->
Abstract: We have developed a toolbox and graphic user interface, EEGLAB, running under the cross-platform
MATLAB environment (The Mathworks, Inc.) for processing collections of single-trial and/or averaged EEG data
of any number of channels. Available functions include EEG data, channel and event information importing, data
visualization (scrolling, scalp map and dipole model plotting, plus multi-trial ERP-image plots), preprocessing
(including artifact rejection, filtering, epoch selection, and averaging), Independent Component Analysis (ICA) and
time/frequency decompositions including channel and component cross-coherence supported by bootstrap statistical
methods based on data resampling. EEGLAB functions are organized into three layers. Top-layer functions allow
users to interact with the data through the graphic interface without needing to use MATLAB syntax. Menu options
allow users to tune the behavior of EEGLAB to available memory. Middle-layer functions allow users to customize
data processing using command history and interactive ‘pop’ functions. Experienced MATLAB users can use
EEGLAB data structures and stand-alone signal processing functions to write custom and/or batch analysis scripts.
Extensive function help and tutorial information are included. A ‘plug-in’ facility allows easy incorporation of new
EEG modules into the main menu. EEGLAB is freely available (http://www.sccn.ucsd.edu/eeglab/) under the GNU
public license for noncommercial use and open source development, together with sample data, user tutorial and
extensive documentation.

<a id="p001-b006"></a>

<!-- p001-b006 -->
INTRODUCTION                                             averaging is that the single-trial EEG data time locked
                                                         to some class of experimental events consists of an
Though computing capabilities of nearly every            average ERP, whose time course and polarity is fixed
electrophysiology laboratory are now sufficient to       across the trials, plus other EEG processes whose time
allow advanced signal processing of biophysical          courses are completely unaffected by the experiment
signals including high-density electroencephalographic   events. The cortical sources of ERP features may be
(EEG) recordings, many researchers continue to rely      assumed to be spatially distinct from sources of
on amplitude and latency measures of peaks in EEG        spontaneous EEG activities. However, as we have
trial averages, termed event related potentials (ERPs).  demonstrated recently, focusing data analysis on
Historically, the response averaging method was          response averages alone ignores, first, event-related
developed under technical constraints imposed by         dynamics that do not appear in, or are poorly
hardware initially available for psychophysiological     represented in response averages, and second, ignores
experiments in 1950s and 1960s. Before digital           ongoing EEG processes that may be partially time and
computers were available, researchers had to find a      phase-locked by experimental events, thereby
way to summarize event-related activity across several   contributing portions of response averages (Delorme et
EEG trials representing brain responses to sensory       al., 2002; Makeig et al., 2002).
stimulations. For this purpose, they first used analog   In the past decades, pioneer researchers have tried to
registers to sum activity across EEG data trials. The    apply to EEG data analysis techniques developed in
first computerized response averaging computer, the      electrical engineering and information theory,
computer of average transients (CAT, ca. 1962) helped    including time/frequency analysis (Pfurtscheller and
promote the use of response averaging, called at first   Aranibar, 1979; Bressler and Freeman, 1980; Makeig,
sensory ‘evoked potentials’ (EPs) and later the sensory  1993; Neuenschwander and Varela, 1993; Tallon-
/ cognitive ‘event-related potentials’ (ERPs).           Baudry et al., 1996; Weiss and Rappelsberger, 1996)
Using the fast and low-cost digital computers now        and Independent Component Analysis (ICA) (Makeig
available, technical limitations that constrained        et al., 1996; Makeig et al., 1997; Makeig et al., 1999;
researchers to confine their EEG data analysis to        Jung et al., 2001). These techniques have revealed EEG
simple ERP measures and parametric statistics are no     processes whose dynamic characteristics are also
longer relevant. The rationale used to justify response  correlated with behavioral changes, though they cannot

<a id="p001-b007"></a>

<!-- p001-b007 -->
Delorme and Makeig                                                                                            1

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p002-b002"></a>

<!-- p002-b002 -->
FIG. 1. Sample EEGLAB session. Screen capture of an EEGLAB user session running under Linux. Users call EEGLAB functions from the
main window menus (center) via ‘pop-up’ parameter selection windows (upper left). Warnings and data processing messages are shown in the
Matlab command line window (lower left), which can also be used to call EEGLAB or other data processing functions directly.

<a id="p002-b003"></a>

<!-- p002-b003 -->
be seen in the averaged ERP. For example, short-term      2002; Makeig et al., 2002; Delorme and Makeig,
                                                          2003). In EEGLAB, all these functions are available
changes in spectral properties of the ongoing EEG in      under a common graphic interface under Matlab, a
                                                          widely used multi-platform computing environment.
specific frequency bands may be correlated with           EEGLAB extends the collection of publicly available
                                                          Matlab packages for brain imaging including SPM
cognitive processes, e.g. expectancy of a target          (Friston, 1995) and FRMLAB (Duann et al., 2002) for
                                                          functional MRI studies and Brainstorm (Baillet et al.,
stimulus (Makeig et al., 1999) and with visual            1999) for EEG/MEG source analysis.

<a id="p002-b004"></a>

<!-- p002-b004 -->
awareness (Rodriguez et al., 1999). The sufficiency of    METHODS AND RESULTS

<a id="p002-b005"></a>

<!-- p002-b005 -->
studying average ERPs has also been questioned by         1. Basic functions

<a id="p002-b006"></a>

<!-- p002-b006 -->
Makeig et al. (2002), who showed that some average        The ICA/EEG toolbox of Makeig and colleagues
                                                          (1997) included a collection of Matlab functions for
ERP peaks may result from partial synchronization of      signal processing and visualization of EEG data
                                                          including runica(), a function for automated infomax
oscillatory EEG processes to time locking events in       ICA decomposition (Makeig et al., 1997), ERP-image
                                                          plotting (Jung et al., 1999; Makeig et al., 1999), a
single data trials.                                       method of visualizing time-locked potential variations
                                                          across sets of single trials, and time-frequency
Currently, most EEG researchers still interpret their     decomposition (Makeig, 1993). By 2002, over 5,000
                                                          researchers from over 50 countries had downloaded the
data by measuring peaks in event-locked ERP               ICA/EEG toolbox. However the provided tools could
                                                          only be used for EEG analysis by knowledgeable users
averages. Free availability of more general and easy-to-

<a id="p002-b007"></a>

<!-- p002-b007 -->
use signal processing software for EEG data may

<a id="p002-b008"></a>

<!-- p002-b008 -->
encourage the wider adoption of more inclusive

<a id="p002-b009"></a>

<!-- p002-b009 -->
approaches. Our EEGLAB software toolbox for Matlab

<a id="p002-b010"></a>

<!-- p002-b010 -->
(freely              available  from

<a id="p002-b011"></a>

<!-- p002-b011 -->
http://www.sccn.ucsd.edu/eeglab/) allows processing

<a id="p002-b012"></a>

<!-- p002-b012 -->
of collections of single EEG data epochs using ICA

<a id="p002-b013"></a>

<!-- p002-b013 -->
and spectral analysis as well as data averaging

<a id="p002-b014"></a>

<!-- p002-b014 -->
techniques. Using this toolbox, we have demonstrated

<a id="p002-b015"></a>

<!-- p002-b015 -->
the advantages of combining ICA, time-frequency

<a id="p002-b016"></a>

<!-- p002-b016 -->
analysis, and multi-trial visualization in several

<a id="p002-b017"></a>

<!-- p002-b017 -->
publications (e.g., Makeig et al., 1999; Delorme et al.,

<a id="p002-b018"></a>

<!-- p002-b018 -->
Delorme and Makeig                                                                                                                        2

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p003-b002"></a>

<!-- p003-b002 -->
who were prepared to write custom data analysis            (filled square) was briefly presented at this location
scripts. EEGLAB, by contrast, includes a                   (Makeig et al., 1999). In different trial blocks, the
comprehensive graphic user interface for interactively     attended location was any one of five positions
calling and viewing results of enhanced and extended       arranged horizontally on the computer screen above a
ICA/EEG toolbox functions while further facilitating       fixation cross. The sample dataset consists of 80 3-
the development of custom analysis scripts by prepared     second EEG epochs time-locked to targets presented in
users. Fig.1. shows a screen capture of an EEGLAB          the left visual field between 3 and 1.5 degrees of visual
user session running under Linux.                          angle. Data from thirty-one scalp electrodes (referred
                                                           to the right mastoid) were sampled at 500 Hz (later
Data preprocessing. EEGLAB allows reading of data,         reduced for compactness to 125 Hz). Fig. 2 shows five
event information, and channel location files in several
different formats including binary, Matlab, ASCII,         FIG. 2. Data scrolling. The EEGLAB scrolling data review
Neuroscan, EGI, Snapmaster, European standard BDF,         function, eegplot(), allows the user to review and reject data by
and Biosemi EDF. Standard data analysis functions          visual inspection. Here, five data epochs (separated by dashed lines)
available in EEGLAB include data filtering, data epoch     are plotted at 31 electrode sites (channel names on the left). Other
extraction, baseline removal, average reference            channels in the dataset can be accessed using the vertical slider on
conversion, data resampling and extraction of data         the left. The arrow buttons (lower left) scroll horizontally through
epochs time locked to specified experimental events        the data. The user may zoom in on a selected time range and/or
from continuous or epoched data. EEGLAB also               electrode group and may change the plotting parameters using menu
includes methods allowing users to remove data             options (upper left). Values of the data point closest to the cursor are
channels, epochs, and/or components dominated by           continuously displayed at the bottom of the display. In this example,
non-neural artifacts, by accepting or rejecting visually-  two (central) data epochs have been automatically marked for
cued EEGLAB recommendations derived from signal            rejection for out-of-bounds values set by the user in the EEGLAB
processing and information measures. EEG scalp maps        data-rejection pop-up window (not shown). The rejection routine
and channel locations can be converted between             here highlights (in white) the channels containing the outlier values.
several widely-used Cartesian, polar and spherical         The user can further mark (or unmark) data epochs for rejection by
coordinate systems and then visualized in two or three     clicking on them. Pressing ‘Update Marks’ (lower right) saves the
dimensions. Continuous data and data epochs of any         accumulated rejection markings.
number of channels can also be scrolled (both
vertically and horizontally).                              sample data epochs and illustrates the capabilities of
                                                           eegplot(), the EEGLAB data scrolling function.
Data structures and events. EEGLAB uses a single
structure (‘EEG’) to store data, acquisition parameters,   2. Multi-trial visualization
events, channel locations, and epoch information as an     ERP-image plotting. The field of electrophysiological
EEGLAB dataset. This structure can also be accessed        data analysis has been dominated by analysis of one-
directly from the Matlab command line. Text files          dimensional averaged event-related potential (ERP)
containing event and epoch information can be              time series (single channel values across latencies).
imported via the EEGLAB menu. The user can also use        The ERP-image is a more general two-dimensional
the menu to import event and epoch information in any      representation of the data (single channel values within
of several file formats (Presentation, Neuroscan, ASCII    epochs across latencies) sorted in order of some
text file), or can read event marker information from      relevant measure (e.g., collection time, subject
the binary EEG data file (as in, e.g., EGI, Neuroscan,     response, amplitude or phase, etc.). Fig. 3(A) illustrates
and Snapmaster data formats). The menu then allows         the process of constructing ERP-image plots. An ERP
users to review, edit or transform the event and epoch
information. Event information can be used to extract
data epochs from continuous EEG data, select epochs
from EEG data epochs, or to sort data trials to create
ERP-image plots (Jung et al., 1999; Makeig et al.,
1999). EEGLAB also provides functions to compute
and visualize epoch and event statistics.
To illustrate the utility of EEGLAB, below we employ
a small set of EEG data trials (also available from
http://www.sccn.ucsd.edu/eeglab/) drawn from an
experiment in which the subject covertly attended a
cued location on the computer screen, responding
quickly with a thumb button press each time a target

<a id="p003-b003"></a>

<!-- p003-b003 -->
Delorme and Makeig                                         3

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p004-b002"></a>

<!-- p004-b002 -->
image is a colored rectangular image in which each            values. However, not all trial sorting orders give equal
horizontal line represents a potential time series during     insights into the brain dynamics expressed in the data.
a single experimental trial. Instead of plotting activity     It is therefore up to the user to decide which ERP
in single trials as left-to-right traces in which potential   images to study.
is encoded by the ordinate of a data trace, trials are        ERP images can also be misinterpreted. For example,
represented as horizontal lines whose changing color          using phase-sorting at one frequency (see Fig. 3(C))
values indicate the potential at each time point in the       can obscure the presence of oscillatory phenomena at
trial. Trials may be plotted in any sorting order of          other frequencies. It is important not to lose sight of the
interest, and a moving average of across adjacent single      fact that nearly all activity recorded from scalp
trials may be used to highlight trial-to-trial consistency.   electrodes is the volume conducted sum of activities
Fig. 3(B) illustrates the process of sorting the data trials  originating within a number of cortical domains.
by the subject reaction time.                                 EEGLAB uses independent component analysis (see
Some features of the visual ERP may be produced by            below) to separate out these activities under the
partial phase-resetting of ongoing EEG activities             assumption that their activities are temporally
following stimulus presentation (Makeig et al., 2002).        independent or at least more temporally independent
Fig. 3(C) illustrates a phase-sorted ERP-image plot, a        than any linear combinations of their signals.
visualization tool used to assess whether partial phase
synchronization may account for ERP features. Sorting         3. Independent component analysis (ICA)
by value or spectral amplitude in a given time window,
or by an auxiliary variable are also supported. The           A primary tool of EEGLAB is to facilitate the process
erpimage() function can also plot the response average        of applying and evaluating the results of independent
ERP, changes in signal power and inter-trial coherence        component analysis (ICA) of EEG data. ICA
(as defined below) at a selected frequency, the mean          algorithms have proven capable of isolating both
signal spectrum, and a representative scalp topography.       artifactual and neurally generated EEG sources
Although a set of event-locked data trials has just one       (Makeig et al., 1999; Jung et al., 2000) whose EEG
ERP average, the number of possible ERP images of a           contributions, across the training data, are maximally
set of trials is very large since the trials can be sorted,   independent of one another. ICA was first applied to
optionally smoothed, and imaged along any path                EEG by Makeig et al. (1996) and is now widely used in
(linear or nonlinear), through the possibly high-             the EEG research community, most often to detect and
dimensional space of trial attributes and/or event            remove stereotyped eye, muscle, and line noise

<a id="p004-b003"></a>

<!-- p004-b003 -->
FIG. 3. ERP image construction. (A) ERP-image plots are constructed by color-coding (grey bars) potential variations occurring in single-trial
epochs (black traces). (B) Vertically stacking thin color-coded horizontal bars, each representing a single trial in an event-related dataset,
produces an ERP image. Here, trials were sorted vertically according to the subject reaction-time (right curving black trace) before applying a 10-
epoch vertical moving average. The trace below the ERP image shows the ERP average of the imaged data epochs. The dot on the scalp map
(top) indicates the scalp position of the channel whose data are imaged. (C) The erpimage() function automates several methods of sorting trials.
Here, EEG phase in a given time/frequency window was used as the sorting variable. For each trial, a 10-Hz wavelet was applied to measure
oscillatory activity in a 3-cycle window centered at time 0. Trials were then sorted (top to bottom) in order of their alpha band frequency phase
values (-π to π) relative to stimulus onset and were displayed as an ERP image, again smoothed by a 10-trial moving average. The data were not
otherwise filtered. The partial inter-trial phase coherence of the data following the stimulus onset is then visible as a change in the slope of the
imaged activity wave fronts to near-vertical after 200 ms. Inter-trial phase coherence (bottom trace) shows that the distribution of alpha activity
phase across trials is non-random (i.e., is partially phase-reset) between 200 and 450 ms (dotted line in lower trace shows p=0.01), resulting in
same alpha activity appearing in the ERP average trace (top panel). The middle trace shows that mean changes in alpha power (in ‘dB’) did not
change significantly (dotted lines) during the epochs. The baseline power level at the analysis frequency (25.9 dB, relative units) is indicated for
possible comparison with other conditions.

<a id="p004-b004"></a>

<!-- p004-b004 -->
Delorme and Makeig                                            4

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p005-b002"></a>

<!-- p005-b002 -->
artifacts (Jung et al., 1999; Jung et al., 2000). The       sources in a large portion of cortex. EEG source
temporal independence assumption of ICA is readily          contributions to scalp electrode potentials depend on
understood as a basis for separating artifact sources,      source strengths and orientations as much as source
since their activities will ordinarily not be reliably      locations. The scalp projections of actual brain EEG
phase-locked to one another, given enough training          sources, therefore, are nearly always overlapping and
data. In practice, however, ICA also has proved             non-orthogonal, contrary to the assumption of PCA.
capable of separating biologically plausible brain          Indeed, because of the spatial orthogonality constraint,
sources whose activity patterns are distinctly linked to    projections of smaller principal components to the
behavioral phenomena. In fact, many of the                  scalp typically resemble checkerboard maps that could
biologically plausible sources ICA identifies in EEG        not represent coherent activity within a connected
data have scalp maps nearly fitting the projection of a     patch of cortex.
single equivalent current dipole (Jung et al., 2001;        Therefore, to find biologically plausible sources, PCA
Makeig et al., 2002), and are therefore quite compatible    must be followed by an axis rotation procedure.
with the projection to the scalp electrodes of              Previously proposed procedures, such as Promax and
synchronous local field activity within a connected         Varimax, were drawn from the factor analysis
patch of cortex.                                            literature. ICA can be viewed as a more powerful
EEGLAB contains an automated version, runica()              rotation method, though in practice ICA is usually
(Makeig, 1997), of the infomax ICA algorithm (Bell          applied to the original data without PCA pre-
and Sejnowski, 1995) with several enhancements              processing (for details, see Makeig et al., 1999). ICA
(Amari et al., 1996; Lee et al., 1999) both as a Matlab     seeks to find component time courses that are mutually
function and as a stand-alone binary C program that         independent, meaning that component cross-
allows faster and less memory-intensive computation.        correlations as well as all the higher-order moments of
The toolbox also allows the user to select any of over      the signals are zero. ICA is free to adapt to the actual
20 available ICA algorithms including JADE (Cardoso         projection patterns of EEG generators if their activity
and Souloumiac, 1993) and fixed-point ICA                   time courses are (near) independent of one another.
(Hyvarinen and Oja, 2000).                                  ICA is now being applied to many biomedical signal
Though it is not our goal here to describe ICA in detail,   processing problems including decomposing fMRI data
we will try to give some insight about its nature. In       (Duann et al., 2002b) and speech and noise separation
short, ICA finds a coordinate frame in which the data       (Park et al., 1999). Performing ICA decomposition is
projections have minimal temporal overlap. The core         most appropriate when sources are linearly mixed in
mathematical concept of ICA is to minimize the mutual       the recorded signals, without differential time delays.
information among the data projections or maximize          These assumptions are precisely met for brain (and
their joint entropy. ICA can be viewed as an alternative    non-brain) generator processes summed by volume
linear decomposition to principal component analysis        conduction in scalp EEG data. Because ICA does not
(PCA). PCA applied in the temporal domain would             attempt to maximize the variance of each component,
specifically make each successive component account         ICA components may account for more equal portions
for as much as possible of the activity uncorrelated        of the total signals than PCA components. For
with previously determined components – whereas             example, in 32-channel decompositions ICA
ICA seeks maximally independent sources.                    component activities typically account for near 0% to
This difference in goals leads to dramatic differences in   about 5% of the total signals. ICA may usefully be
their results. PCA components are both temporally and       applied to data with 128 or 256 channels, though
spatially orthogonal, a constraint unrealistic for actual   meaningful results are also possible using 32 or fewer
EEG sources, which arise in domains (spatial regions)       channels (Makeig et al., 2002).
of partially synchronous activity in electrically oriented  Some earlier studies applied ICA to collections of ERP
cortical neurons (and possibly glia). Because the           data averages (Makeig et al., 1997; Makeig et al.,
density of cortical connections is weighted towards         1999). However, this approach requires care and
local connections (<<1 cm), particularly in the network     caution in interpretation of results. To separate two or
of inhibitory cells that sustain cortical oscillations      more processes, ICA requires that their independence
(Pauluis et al., 1999), the partially synchronous           be expressed in the data. A small set of data averages
domains giving rise to EEG activity recorded on the         may not include enough conditions in the training set to
scalp should be mainly compact – though the extent          demonstrate the independence of the underlying
and density of these partially synchronous activities are   processes. If, for example, several processes are
not known. Through simple volume conduction, the            partially phase reset in similar ways, the resulting
projection of synchronous activity within nearly any        event-locked response averages may not express their
patch of cortex will be widespread on the scalp. Any        underlying functional and temporal independence. Data
electrode will therefore sum contributions of EEG           averages, by their nature, contain sums of activities

<a id="p005-b003"></a>

<!-- p005-b003 -->
Delorme and Makeig                                          5

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p006-b002"></a>

<!-- p006-b002 -->
FIG. 4. Visualizing independent components. (A) Topographical 2-D scalp maps of the nine independent components (ICs) accounting for the
most EEG variance of the 32 components returned by the ICA algorithm for the sample dataset. The component scalp map values returned by
ICA are proportional to µV (scaling is distributed between the component maps and activity time courses). From its far-frontal scalp map, IC3
appears to account for eye movement artifacts. (B) The ‘Component Properties’ display for IC3 verifies that it accounts for eye artifacts since its
activity spectrum is smoothly decreasing (bottom panel), and prominent eye movement artifacts appear in its activity ERP image (top right
panel). By removing this and other eye movement components (not shown) from the dataset, the user can remove most evidence of eye
movements from the data without removing other activity of interest (Jung et al., 2000).

<a id="p006-b003"></a>

<!-- p006-b003 -->
occurring at similar latencies relative to some class of   current distribution of EEGLAB therefore focuses on
events. When two or more sources invariably                applying ICA directly to continuous EEG data or,
contribute to a set of response averages at the same       typically, to concatenated collections single EEG data
latency, ICA, trained on these averages, may assign        trials. Fig. 4 illustrates the use of infomax ICA applied
their summed activities to a single component. Trained     to the 80 EEG epochs of the EEGLAB sample dataset.
on the unaveraged data however, ICA may use their          The lower the component index returned from runica(),
relative variability in single trials to separate them. A  the more EEG data (neural and/or artifactual) it
second problem with applying ICA to data averages is       accounts for.
that the averaging process nearly cancels out the          To determine which components are behaviorally
activity of many of the EEG sources. Thus applying         relevant and should be selected for further
ICA to the unaveraged EEG data also allows ICA to          investigation, EEGLAB allows the user to plot
separate ongoing activity of EEG sources even if they      component contributions to the raw data spectrum
are only partially phase-locked for brief time periods.    and/or to the trial-average ERP at all (or specified)
This is most useful when there are a sufficient number     channels. Fig. 5(A) shows component contributions at
of channels to fit the most active EEG and artifact        an alpha frequency to channel POz during the sample
processes.                                                 epochs. The function returns the amount contributed by
Theoretical assumptions underlying the use of ICA to       each component as a percentage of total data power.
decompose EEG data include: (1) The data must              Another EEGLAB function for estimating component
contain enough data points for the temporal                contributions to the data, depicted in Fig. 5(B), shows
independence of the underlying sources to be expressed     component contributions to the trial-average ERP in
(see Discussion). (2) No electrode activity should be a    the -500 to 1000 ms latency range. These and other
linear mixture of other electrode activities (as may       visualization functions help users to select which
occur for, e.g., average-reference data). If so, before    components to process further using ERP-image
running ICA training, EEGLAB runica() function             plotting (as described above) or using a variety of
automatically performs PCA pre-processing to reduce        spectral decomposition techniques (discussed below).
the number of data dimensions to the rank of the input
data. (3) ICA assumes that each data source is spatially   4. Time/frequency analysis
stationary throughout the training data. This restriction
may be partially relaxed in more recent ICA methods        To assess event-related spectral amplitude, phase and
(Anemüller et al., 2003). (4) ICA assumes that the         coherence perturbations in data recorded from single
distributions of activation values for each EEG source     electrodes and/or in ICA components, EEGLAB
are not precisely Gaussian. When a source distribution     employs custom spectral decomposition techniques.
is sub-Gaussian (e.g., as with line noise), the extended   Our primary measures are the baseline or epoch-mean
option of infomax ICA must be used to separate it. The     power spectrum and three event-related time/frequency

<a id="p006-b004"></a>

<!-- p006-b004 -->
Delorme and Makeig                                         6

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p007-b002"></a>

<!-- p007-b002 -->
FIG. 5. Evaluating independent component contributions. (A) An EEGLAB spectopo() plot showing the components accounting for the
largest portions of 10-Hz activity at electrode POz (middle scalp map). The figure shows the power spectrum of the selected channel (top black
trace), the activity spectra of the projection to that channel of each of the 32 components (lower traces), and the scalp power maps of the four
largest-contributing components (4, 5, 7, 10). (B) An envtopo() plot showing the envelopes (i.e., the min and max values, over all channels, at
each time point) of the five independent components making the largest potential contributions to the ERP. The black thick traces show the
envelope of the (all channel) ERP data and the thin traces, the envelopes of the depicted component contributions to the ERP.

<a id="p007-b003"></a>

<!-- p007-b003 -->
measures: (1) the event-related spectral perturbation           specified time and frequency resolution. In our
(ERSP), measuring mean event-related changes in the             experience, there are no dramatic differences between
power spectrum at a data channel or component                   these decompositions (though the number of cycles in
(Makeig, 1993), (2) inter-trial coherence (ITC                  each data window can be critical). Most often we use a
magnitude and phase, also called phase-locking factor)          version of sinusoidal wavelets in which the number of
at single channels or components, and (3) event-related         cycles is increased slowly with frequency (Fig. 6). This
cross-coherence (ERCOH, magnitude and phase)                    feature allows us to obtain better frequency resolution
between two data channels or components.                        at higher frequencies than a conventional wavelet
                                                                approach that uses constant cycle length. This method
ERSP. Plots of the baseline-normalized spectrogram or           is also better matched to the linear scale we use to
the event-related spectral perturbation (ERSP) are              visualize frequencies. To visualize power changes
increasingly used in the EEG literature to visualize            across the frequency range, we subtract the mean
mean event-related changes in spectral power over time          baseline log power spectrum from each spectral
in a broad frequency range. They generalize the                 estimate, producing the baseline-normalized ERSP.
narrow-band event-related desynchronization (ERD)               Significance of deviations from baseline power is
and synchronization (ERS) measures introduced by                assessed using a bootstrap method. A surrogate data
Pfurtscheller and colleagues (Pfurtscheller and                 distribution is constructed by selecting spectral
Aranibar, 1979).                                                estimates for each trial from randomly selected latency
Calculating an ERSP requires computing the power                windows in the specified epoch baseline (e.g., prior to
spectrum over a sliding latency window then averaging           stimulus onset), and then averaging these. Applying
across data trials. The color at each image pixel then          this process several hundred times (default: N=200)
indicates power (in dB) at a given frequency and                produces a surrogate ‘baseline’ amplitude distribution
latency relative to the time locking event. Typically,          whose specified percentiles are then taken as
                                                                significance thresholds. If sufficient pre-stimulus data
for n trials, if Fk ( f , t) is the spectral estimate of trial  are not available, the surrogate data may be drawn
                                                                from any other part or from the whole epoch. Figs.
k at frequency f and time t                                     6(A) and 6(B) show significant ERPS phenomena for
                                                                two independent EEG components.
                    1n 2
ERSP( f ,t) = ∑ Fk ( f ,t)                        (1)           ITC. Inter-Trial Coherence (ITC) is a frequency-
                    n k =1                                      domain measure of the partial or exact synchronization
                                                                of activity at a particular latency and frequency to a set
To compute Fk ( f , t) EEGLAB uses either the short-            of experimental events to which EEG data trials are
                                                                time locked. The measure was introduced by Tallon-
time Fourier transform, a sinusoidal wavelet (short-

<a id="p007-b004"></a>

<!-- p007-b004 -->
time DFT) transform, or a Slepian multitaper

<a id="p007-b005"></a>

<!-- p007-b005 -->
decomposition (Thompson, 1982) that provides a

<a id="p007-b006"></a>

<!-- p007-b006 -->
Delorme and Makeig                                              7

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p008-b002"></a>

<!-- p008-b002 -->
Baudry et al. (1996) and termed a ‘phase locking         between 0 and 1. A value of 0 (not expected in practice
factor.’ The term ‘inter-trial coherence’ refers to its  based on a finite number of epochs) represents absence
interpretation as the event-related phase coherence      of synchronization between EEG data and the time-
(ITPC) or event-related linear coherence (ITLC)          locking events; a value near 1 indicates their perfect
between recorded EEG activity and an event-phase         synchronization (i.e. near perfect EEG phase
indicator function (e.g. a Dirac or cosine function      reproducibility across trials at a given latency). In the
centered on the time locking event). Using the same      complex 2-D Cartesian coordinate frame, spectral
notation as above                                        estimates at given frequencies and times are returned as
                                                         complex vectors in the 2-D phase space. The norm and
Inter-trial phase coherence (2)is defined by             phase angle of each vector are represented by the
                                                         magnitude and phase of the spectral estimate. To
                            1 n Fk ( f , t)              compute inter-trial phase coherence (ITPC), we first
                                                         normalize the lengths of each of the trial activity
       ITPC ( f , t) = ∑                                 vectors to 1 and then compute their complex average.
                                                         Thus, only the information about the phase of the
                            n k=1 Fk ( f , t)            spectral estimate of each trial is taken into account.
                                                         For linear inter-trial coherence (ITLC), the initial
and Inter-trial linear coherence (3) by                  normalization step is omitted: the vector sum is
                                                         computed and then normalized by RMS power in the
ITLC( f , t) =         n                                 single-trial estimates. EEGLAB function erpimage()
                                                         computes ITPC at a single frequency for display
                    ∑ Fk ( f , t)                        beneath an ERP image (Fig. 3(C)); function timef()
                                                         computes color-coded ITPC or ITLC images across
                      i=1                                frequencies (not shown). As for the ERSP, ITC
                        n                                significance levels are assessed using surrogate data by
                                             2           randomly shuffling the single-trial spectral estimates
                                                         from different latency windows during the baseline
                    n∑ Fk ( f , t)                       period.
                       k=1

<a id="p008-b003"></a>

<!-- p008-b003 -->
where represents the complex norm. The most
common (and default) version is inter-trial phase
coherence (called ‘phase-locking factor’ by Tallon-
Baudry et al., (1996)). The ITC measure takes values

<a id="p008-b004"></a>

<!-- p008-b004 -->
FIG. 6. Time/frequency decompositions of independent component activities. Time/frequency decomposition was applied to the activities of
two independent EEG components using sinusoidal wavelet transforms, 3 cycles in length at the lowest frequency (6 Hz), increasing linearly
with frequency up to 9 cycles at the highest plotted frequency (35 Hz). Using this approach, it is possible to obtain reasonable time and frequency
stability at all frequencies. (A-B) Event-related spectral perturbation (ERSP) plots showing mean changes in spectral power during the epoch,
relative to a 1-s pre-stimulus baseline (plotted vertically on the left). Component IC4 shows a transient increase near 12 Hz centered at 500 ms,
while component IC9 shows a power decrease in this range following 500 ms. (C-D) Phase cross-coherence (ERPCOH) magnitude and phase
delay between the two components shown in panels A-B, zero-masked in regions in which cross-coherence magnitude was not significant
(p>0.01). The components appear to become partially synchronized above 10 Hz (coherence ≤ 0.53) during the period 400 to 1000 ms with a
phase offset near -120 degrees. Under the minimum phase assumption, this implies that high-alpha activity of IC9 tends to lead that of IC4
during this period by about 30 ms.

<a id="p008-b005"></a>

<!-- p008-b005 -->
Delorme and Makeig                                       8

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p009-b002"></a>

<!-- p009-b002 -->
ERCOH. EEGLAB function crossf() computes event-           ERCOH using the method of surrogate data by
related coherence (ERCOH) between two channel or          computing the expected ERCOH distribution using
component activities in sets of trials to determine the   randomly selected data windows from the ‘baseline’
degree of synchronization between the two activity        portion of each epoch. Different surrogate data
measures. As for ITC, both phase coherence                selection methods are used to estimate ERCOH for the
(ERPCOH) and linear coherence (ERLCOH) measures           two processes, either including or excluding any
are supported. Other phase coherence measures have        common spectral amplitude changes and/or partial
not (yet) been included in EEGLAB (e.g., Lachaux et       phase-locking related to the time-locking experimental
                                                          events. These four methods are referred to in EEGLAB
al., 1999). In EEGLAB, for two signals, a and b , and     as linear or phase coherence, with or without removal
                                                          of common ITC. The preferable method may depend
using the same notation as above                          on several factors that we do not detail here.

<a id="p009-b003"></a>

<!-- p009-b003 -->
Phase cross-coherence (4) is defined by                   5. Menu calls and script writing

<a id="p009-b004"></a>

<!-- p009-b004 -->
a,b 1 n Fka ( f , t )Fkb ( f , t )*                       The EEGLAB graphic user interface (GUI) is designed
ERPCOH ( f , t) = ∑ a                                     to allow non-experienced Matlab users to apply
                        n k=1 Fk ( f , t)Fk ( f , t)b     advanced signal processing techniques to their data.
                                                          However, more experienced users can also use the GUI
and linear cross-coherence (5) by                         to save time in writing custom and/or batch analysis
                                                          scripts in Matlab by incorporating menu shortcuts and
ERLCOH a,b ( f , t ) =   n                                EEGLAB history functions. Table I provides examples
                                                          of EEGLAB scripts of different levels of complexity.
                        ∑ Fka ( f ,t )Fkb( f , t )*       EEGLAB functions may be roughly divided into three
                                                          layers designed to increase ease-of-use for different
                        k =1                              types of users:

<a id="p009-b005"></a>

<!-- p009-b005 -->
na 2            nb 2            I. GUI-based use. Naive Matlab users may choose to
                                                          interact only with the main EEGLAB window menu,
                        ∑ Fk ( f ,t)     ∑ Fk ( f , t)    first to import data into EEGLAB (in any of several
                                                          supported formats), and then to call any of a large
                        k =1             k=1              number of available data processing and visualization
                                                          functions by selecting main-window menu items
Here, Fkb ( f , t)* is the complex conjugate of           organized under five headings: ‘File’ menu functions
Fkb ( f , t) . The magnitude of cross-coherence varies    read/save data file and data information files. ‘Edit’
                                                          menu functions allow editing a dataset, changing its
between 0 and 1, a value of 0 again indicating a          properties, reviewing and modifying its event and
complete absence of synchronization at the given          channel information structures. ‘Tools’ menu functions
frequency f in the time window centered on t, and 1       extract epochs from continuous data (or sub-epochs
indicating perfect synchronization. As for ITPC, the      from data epochs), perform frequency filtering,
normalizing factor in the ERPCOH denominator              baseline removal, and ICA, and can assist the user in
ensures that only the relative phase of the two spectral  performing semi-automated artifact data rejection
estimates at each trial is taken into account. Linear     based on a variety of statistical methods applied to
ERCOH (ERLCOH), by contrast, estimates the extent         activity in the raw electrode channels or their
of complex linear relationship between the two signals    independent components. ‘Plot’ menu functions allow
(proportional amplitudes at a fixed delay).               users to visualize the data in a variety of formats, via
                                                          (horizontally and vertically) scrolling displays or as
When ERCOH magnitude (i.e., norm of the complex-          trial (ERP), power spectrum, event-related
valued ERCOH vector) is significantly above its           time/frequency averages, etc. A large number of
expected baseline value, the phase of the ERCOH           visualization functions are dedicated to the display and
vector may indicate, under the minimum phase              review of properties of scalp data channels and
assumption, which of the two component activities         underlying independent data components. The user can
tends to lead the other at the analysis frequency. The    make use of standard Matlab capabilities to edit, print,
minimum phase assumption means that the actual            and/or save the resulting plots in a variety of formats.
phase lag is les than ±180°. Fig. 6(C) illustrates        Finally, the user can use ‘Help’ menu functions to call
significant ERPCOH synchronization between two            up documentation on EEGLAB functions and data
components. Even though independent components            structures.
were identified by ICA as being (maximally)
independent over the whole time range, they may
exhibit partial but statistically significant
synchronization, within specific event-related
time/frequency windows (Delorme et al., 2002). Here
again, crossf() can assess significance of the observed

<a id="p009-b006"></a>

<!-- p009-b006 -->
Delorme and Makeig                                        9

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p010-b002"></a>

<!-- p010-b002 -->
1. >> pop_erpimage(EEG);                                                 EEGLAB session history variable. By copying history
                                                                         commands to the Matlab command line or embedding
2. >> figure; pop_erpimage(EEG, 1, [1], [], 'Channel 1                   them in Matlab text scripts, users can easily apply
       erpimage', 10, 1);                                                actions taken during a GUI-based EEGLAB session to
                                                                         a different data set. A comprehensive help message for
3. >> erpimage(EEG.data(1,:), ones(1, EEG.trials ) *                     each of the ‘pop’ functions allows users to adapt the
       EEG.xmax * 1000, linspace( EEG.xmin * 1000,                       commands to new EEG data.
       EEG.xmax * 1000, EEG.pnts), 'Channel 1 ERP
       image', 10, 1, 'topo', {1 EEG.chanlocs }, 'erp',                  III. Custom EEGLAB scripting. More experienced
       'cbar');                                                          Matlab users can take advantage of EEGLAB functions
                                                                         and dataset structures to perform computations directly
TABLE I. Sample EEGLAB processing scripts. All scripts assume            on datasets using their own scripts that call EEGLAB
that the Matlab data structure ‘EEG’ contains the sample EEGLAB          and any other Matlab functions while referencing
dataset (described in the EEGLAB tutorial and available for              EEGLAB data structures. Since all the EEGLAB data
download). Script 1 calls the EEGLAB (‘pop’) interface function          processing functions are fully documented, they can be
that in turn calls the erpimage() processing function to compute and     used directly. Experienced users should benefit from
draw an ERP image plot (Jung et al., 1999; Makeig et al., 1999) of a     using all three modes of EEGLAB processing: GUI-
selected single-channel time record for each trial. Additional plotting  based, history-based, and autonomously scripted data
parameters can then be entered manually by the user in the resulting     analyses. Such users can take advantage of the data
pop-up window. Script 2 performs the same action, but now the            structure (‘EEG’) in which EEGLAB datasets are
ERP-image ‘pop’ function is called with specific arguments. The          stored. The GUI interface uses a single Matlab
ERP-image plot then appears directly, with no intervening ‘pop’          variable, a structure named ‘EEG’ that contains all
window. Each time the user selects an operation from the EEGLAB          dataset information and is always available at the
menu, the resulting Matlab function call (including all input            Matlab command line. This variable can easily be used
parameters) is appended to the EEGLAB session command history.           and/or modified to perform custom signal processing or
Subsequently, the user can simply copy and paste commands from           visualizations. Finally, while EEGLAB ‘pop’ functions
the command history to repeat the same actions. Thus, in Script 3,       (described above) assume that the data are stored in an
the ‘pop’ ERP-image function is bypassed and the eponymous               EEG data structure, most EEGLAB signal processing
EEGLAB data processing function, erpimage(), is called directly by       functions accept standard Matlab array arguments.
the user script referencing parameters stored in the EEG data            Thus, it is possible to bypass the EEGLAB interface
structure. The erpimage() function requires no knowledge of the          and data structures entirely, and directly apply the
EEG data structure used by EEGLAB, and can be applied to any             signal processing functions to data matrices.
user-defined data array. If the user selects the supplied default
parameters in the pop_erpimage() pop-up data entry window, the           6. Distribution, documentation and support
three scripts will all have the same effect. See the Matlab help
messages for the meaning of the pop_erpimage() and erpimage()            The EEGLAB toolbox is distributed under the GNU
function arguments (also available as HTML pages linked to the           General Public License (for details see
main EEGLAB website).                                                    http://www.gnu.org/licenses/gpl.txt). The source code,
                                                                         together with web tutorials and function description
II. EEGLAB command history. Intermediate level users                     help pages, is freely available for download from
may first use the menu to perform a series of data                       http://sccn.ucsd.edu/eeglab/. As the toolbox currently
loading, processing and visualization functions, and                     includes approximately 300 Matlab functions
then may take advantage of the EEGLAB command                            comprising 50,000 lines of Matlab code, it is not
history functions to easily produce batch scripts for                    possible to describe all of its functionality in a journal-
processing similar data sets. Every EEGLAB menu                          length paper. An extensive user tutorial explains in
item calls a Matlab function that may also be called                     detail how to import and process data using EEGLAB,
from the Matlab command line. These interactive                          including the derivation and evaluation of its
functions, called ‘pop’ functions, work in two modes.                    independent components. We also provide ‘Frequently
Called without (or in some cases with few) arguments,                    Asked Questions (FAQ)’ and ‘Known Bugs’ web
an interactive data-entry window pops up to allow                        pages, a support email (eeglab@sccn.ucsd.edu), a
input of additional parameters. Called with additional                   dedicated mailing list for software updates
arguments, ‘pop’ functions simply call the eponymous                     (eelagbnews@sccn.ucsd.edu), and a discussion mailing
data processing function, without creating a pop-up                      list (eeglablist@sccn.ucsd.edu) which currently reaches
window. For example, function pop_erpimage() calls                       over a thousand EEG researchers.
erpimage(). When a ‘pop’ function is called by the user                  Open-source EEGLAB functions are not precompiled;
by selecting a menu item in the main EEGLAB                              users can read and modify the source code of every
window, the function is called without additional
parameters, bringing up its GUI pop-up window to
allow the user to enter computation parameters. When
the processing function is called by EEGLAB, its
function call is added as a command string to the

<a id="p010-b003"></a>

<!-- p010-b003 -->
Delorme and Makeig                                                       10

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p011-b002"></a>

<!-- p011-b002 -->
function. Each EEGLAB function is also documented          amplitude at another frequency, (2) of phase
carefully using a standardized help-message format and     synchronization between frequencies, and (3) of
each function argument is described in detail with links   amplitude correlation between frequencies. We
to related functions. We have attempted to follow          welcome further open source contributions
recognized best practice in software design for            implementing other time-frequency approaches, and
developing EEGLAB. The source code of EEGLAB is            have added an EEGLAB plug-in facility to promote
extensively documented and is internally under the         and ease development of such contributions.
Linux revision control system (RCS), which allows us
to easily collaborate with remote researchers on the       Significance and statistical comparisons across
development of new functions. Matlab allows                subjects or conditions
incremental design of functions, so adding new
features to a function can be easily accomplished while    To assess significance of within-subject measures,
preserving backward compatibility. The EEGLAB              EEGLAB uses non-parametrical methods that do not
history feature also makes it easy to generate test        assume a known activity distribution. A null hypothesis
scripts that we now launch nightly to maintain             distribution, used to determine significance thresholds,
EEGLAB stability.                                          is estimated by accumulating surrogate data, shuffling
                                                           the data across latencies alone, latencies and trials, or
DISCUSSION                                                 trials alone. To compensate for multiple comparisons,
                                                           significance thresholds may need to be decreased (e.g.
We have developed EEGLAB, a complete interactive           Bonferroni, 1950; Holm, 1979). Since it is not
environment for processing EEG (or MEG) data under         reasonable to compute an unlimited amount of
Matlab, to provide both standard and advanced EEG          surrogate data to estimate very low probability
processing functions developed in our own and other        thresholds heuristically, we have implemented a
laboratories. EEGLAB is strongly oriented towards          method to fit the observed surrogate data distribution
single-trial visualization techniques, ICA and event-      using a fourth order distribution fit (Ramberg et al.,
related time/frequency analysis. Because the software      1979). This feature will be available in a near-term
was developed by and for ERP/EEG researchers, we           release of EEGLAB.
have taken care to make the data processing as             To test significance across conditions or subjects, we
transparent as possible and to allow users to tune their   either use parametrical tests or accumulated
parameters as easily as possible. We will now briefly      significance results from each subject. Our ERP
review a few limitations of EEGLAB and, because the        function pop_comperp() currently uses a t-test to
methods incorporated into EEGLAB are not yet widely        compare two conditions for several subjects. When
practiced, some limitations of ICA applied to high-        processing spectral decompositions of one channel (or
density EEG data.                                          component class) from different subjects (already been
                                                           masked for significance), our tftopo() function applies
Limitations of time/frequency decomposition                a threshold derived by simple statistics on the number
                                                           of subjects for which the spectral decomposition is
Filtering methods implemented in EEGLAB take               significant at a give time-frequency point. If not
advantage of linear filtering implemented in the Matlab    enough subjects show a significant change at the
Signal Processing toolbox. One of drawback of using        specified point, this point is considered non-significant
linear filters is that the signal roll-off at the cut-off  in the group average. This is a statistically conservative
frequency is weaker than what it would be using            approach. For further statistical assessment, raw data,
nonlinear filters. However, with linear filtering, data    ERP, or independent component weights and activity
phase information is preserved across frequencies.         can be exported as ASCII to statistical packages such
Time-frequency decomposition in EEGLAB is limited          as Statview (SAS Institute Inc.), SPSS (SPSS Inc.), or
to FFTs, multi-taper analysis, and a single type of        the Matlab Statistics Toolbox (The Mathworks, Inc.).
sinusoidal wavelet, as is standard for EEG analysis.
Other methods, for example the Hilbert method, are not     ICA Stability
currently implemented. However quantitative
comparisons show that results on EEG data using            Because the infomax ICA algorithm begins with a
Hilbert transforms do not differ dramatically from         random unmixing matrix and then randomly shuffles
applying sinusoidal wavelets (Le Van Quyen et al.,         the order of the data time points before each training
2001). Also, bi-coherence between frequencies cannot       step, the results of successive ICA decompositions may
yet be assessed within EEGLAB (e.g., von Stein and         be slightly different even when ICA is performed on
Sarnthein, 2000; Lachaux et al., 2003). We intend in       the same data. In particular, the scalp maps and activity
the future to include functions to assess                  time courses of the independent components (and their
synchronization (1) of phase at one frequency with         order), may differ slightly across runs. Therefore, we

<a id="p011-b003"></a>

<!-- p011-b003 -->
Delorme and Makeig                                         11

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p012-b002"></a>

<!-- p012-b002 -->
advise that features of the decomposition that do not         when applied high-dimensional real data. To
remain stable across decompositions of the same data          decompose EEG data, therefore, we most often use
should not be interpreted except as irresolvable ICA          infomax or extended infomax ICA. The infomax
‘uncertainty.’ Differences between decompositions             algorithm reliably finds independent components that
trained on somewhat different data subsets may have           are physiologically plausible, functionally distinct, and
additional causes. We are currently investigating the         often have spatial and functional similarities across
stability of ICA methods applied to typical datasets          data sets, sessions, and subjects (Delorme et al., 2002;
(Delorme et al., in preparation).                             Makeig et al., 2002).

<a id="p012-b003"></a>

<!-- p012-b003 -->
Difference between ICA algorithms                             Insufficient data for running ICA

<a id="p012-b004"></a>

<!-- p012-b004 -->
Which is the best ICA algorithm to use for EEG                A chief case in which ICA algorithms may not return
decomposition? From a theoretical point of view, all          reliable results is when too few data are provided to
ICA algorithms maximize independence in an                    them. ICA being a statistical method, if the
approximate sense (Lee et al., 2000), while the degree        independence of the functionally distinct EEG
to which EEG data actually fit ICA assumptions is             processes is not adequately exhibited in the data, ICA
unknown. Applied to simulated, relatively low                 cannot separate them.
dimensional data sets for which the ICA assumptions           The size of the weight matrix being the square of the
are exactly fulfilled, leading ICA algorithms (including      number of channels, a number of time points at least a
infomax, JADE, and FastICA) return near-equivalent            few times the square of the number of channels is
components. However, the physiological significance           usually needed to obtain reliable decompositions.
of any differences in the results of the same or different    These data points may be drawn from continuous data
ICA algorithms (or of different parameter choices for         or from several data epochs Of course, additional data
the various algorithms) has not been systematically           points can only improve the decomposition - when and
tested and reported - neither by us nor, as far as we         if relative stationarity of the spatial structure of the
know, by others. Therefore, different ICA                     EEG sources set can be assumed.. In our experience,
decompositions may give slightly different results, as        using short baseline-zeroed data epochs that include
has been shown for neural ensemble data (Laubach et           task-related behavior may give qualitatively more
al., 1999) and fMRI data (Duann et al., 2001; Esposito        consistent results than using longer data epochs. Using
et al., 2002). Each ICA algorithm has its own                 short epochs constrains ICA to focus on the task-
particularities. The infomax algorithm in its native          relevant portion of the data.
form can only separate sources with super-Gaussian
(i.e. peaky, thick-tailed) activity distributions. If there   Nonlinearities
are strong electrical artifacts in data, it is preferable to
use the ‘extended’ ICA option of runica() (Lee et al.,        Another case in which ICA will fail to extract all the
1999), to allow the algorithm to detect sources with          involved sources occurs when the data are not a linear
sub-gaussian activity distribution, such as line current      sum of the underlying source projections – this chiefly
artifacts and/or slow activity.                               occurs when the amplifiers become ‘railed’ at high
Whereas infomax implicitly uses a combination of              signal levels, leading to signal ‘clipping’, or when high
higher-order moments of the data to find independent          signal levels exceed the input range of the A/D
components, the JADE algorithm (Cardoso and                   converter, leading to signal ‘wrap-around.’ In either
Souloumiac, 1993) diagonalizes all the fourth-order           case, the severe nonlinearity involved will cause linear
moments explicitly. Although for low numbers of data          ICA algorithms to give spurious results, so such data
channels the JADE algorithm is fast and stable, the           epochs must be carefully rejected from the data before
memory required to manipulate all the fourth-order            running ICA.
moments becomes quite impractical with high numbers
of channels. Whereas both infomax and JADE                    Noise
algorithms find and return all the independent
components at once, the default setting of the fixed-         Finally, when the data contains many more strong
point ICA algorithm of Hyvärinen (2000) computes              spatial sources than the number of recording channels,
and returns components one by one. The order of the           the additional sources must be mixed into the output
components it returns, however cannot be known in             components. In particular, this may occur during
advance, and performing a complete decomposition is           ‘paroxysmal’ noise which may for instance be
not faster than with infomax. Also, in our experience         introduced into EEG data during strong head
(see also Esposito et al., 2002) the fixed-point ICA          movements. Else, a loose electrode may introduce a
algorithm may be more less robust than infomax ICA            large noise signal not linearly related to any of the
                                                              other electrode signals. In this case, ICA may dedicate

<a id="p012-b005"></a>

<!-- p012-b005 -->
Delorme and Makeig                                            12

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p013-b002"></a>

<!-- p013-b002 -->
a single component to the electrode noise, thus             as 64-bit processors become more available, the current
unnecessarily reducing the number of components             data space limits of operating systems and Matlab
available to separate other neural and artifact sources.    should increase, in which case the remaining problem
Therefore, we find it best to train ICA on carefully        would only be the burden of purchasing the necessary
pruned ‘clean’ data epochs, which can, however, retain      RAM.
spatially stereotyped artifact activity such as eye blinks  Current development of EEGLAB focuses on
and eye movements, repeated muscle activity, etc.           processing of large datasets (>1 Gb), semi-
                                                            automatically grouping independent component across
Processing speed                                            subjects, and component source localization. EEGLAB
                                                            will also be linked to our FMRLAB toolbox
Matlab offers a powerful environment for processing         (http://www.sccn.ucsd.edu/fmrlab) to process
biophysical data because of (1) the simplicity of its       simultaneously recording EEG and fMRI data (Duann
command line language, (2) the many Matlab functions        et al., 2002a). We also have begun working with co-
made available by The Mathworks, Inc and by                 developers to increase the range of EEGLAB functions
independent researchers, and (3) its high-level             using the ‘plug-in’ facility, whereby contributors may
visualization capabilities. However, there are two          easily contribute optional EEGLAB code that is readily
possible problems in using Matlab for processing EEG        incorporated into the EEGLAB menu. The plug-in
data. First, though ever-increasing speed of current        facility is designed so that plug-in functions can be
workstations continues to make processing time of less      used and distributed both within EEGLAB and
limiting importance for data analysis, interpreted          independently. By this mechanism we hope to
computer languages are inherently slower than               encourage the open source development of
compiled languages. Matlab has facilities for compiling     comprehensive EEG (and MEG) signal processing
and running binary versions of scripted functions, but      tools under EEGLAB.
their speed may still be suboptimal. For this reason, we
converted to C the most time consuming EEGLAB               ACKNOWLEDGEMENTS
function, runica(). Both the Matlab ICA function -
runica() - and the binary C-language ICA function -         The authors acknowledge the contributions to
binca() - can be called from the EEGLAB GUI. Under          EEGLAB and its hundreds of functions by many
Matlab v4, we observed a speed-up of about 10 for           contributors. Principal among these were Colin
binica() compared to runica(). However, under Matlab        Humphries, who wrote the topographic plotting
v6 the speed-up factor seems to be much smaller             functions and the first version of the data scrolling
(<100%). Most other EEGLAB functions are less               display function, Sigurd Enghoff, who wrote the first
compute intensive.                                          versions of the time/frequency functions and translated
                                                            the MATLAB-coded runica() infomax ICA function to
Memory requirements                                         binary, and Tzyy-Ping Jung, who contributed the first
                                                            version of the erpimage() function. The runica()
Another relative disadvantage of using Matlab to            function itself was written by one of us (SM) building
process high-density EEG data is that Matlab currently      on core ICA code contributed by Tony Bell and Te-
converts all floating-point numbers to 64-bit double-       won Lee. Several other members of the Computational
precision, thus requiring large amounts of main             Neurobiology Laboratory at The Salk Institute
memory to process large data sets. Though hopefully         contributed other functions. We gratefully
some future Matlab versions may allow the option of         acknowledge the support, collaboration and
processing data in 32-bit floating-point format, we         encouragement of Terrence Sejnowski at Salk Institute
have taken care to address this issue in EEGLAB by          throughout this research process. We thank Stefan
including various options to minimize memory usage,         Debener and anonymous reviewers for suggestions on
such as constraining EEGLAB to work on a single             this report, which was supported by the National
dataset, or computing the ‘activation’ time courses of      Institutes of Health USA and by The Swartz
independent components only as needed. However, this        Foundation.
issue remains a serious problem for large datasets:
parts of the toolbox may have to be updated to allow
very large (e.g., long 256-channel) datasets to be
analyzed within the current Linux 2GB/process limit.
One possibility is to use the Matlab MEX language, an
interface between C and Matlab that allows a wider
variety of data types including single precision.
Another possibility is to have EEGLAB load into main
memory only a part of the dataset at a time. However,

<a id="p013-b003"></a>

<!-- p013-b003 -->
Delorme and Makeig                                          13

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
Journal of Neuroscience Methods 134 (2004), 9-21

<a id="p014-b002"></a>

<!-- p014-b002 -->
References                                                           Lee TW, Girolami M, Sejnowski TJ. Independent component
                                                                        analysis using an extended infomax algorithm for mixed
Anemüller J, Sejnowski TJ, Makeig S. Complex Independent                subgaussian and supergaussian sources. Neural Comput., 1999;
                                                                        11: 417-41.
Component     Analysis           of           Frequency-Domain
                                                                     Lee TW, Girolami M, Bell AJ, Sejnowski TJ. A Unifying
Electroencephalographic Data. Neural Networks, 2003; in press.          Information-theoretic Framework for Independent Component
                                                                        Analysis. Comput. Math. Appl., 2000; 31: 1-21.
Amari S-I, Cichocki A, Yang HH. A new learning algorithm for
                                                                     Makeig S. Auditory event-related dynamics of the EEG spectrum and
blind source separation. Adv. Neural Inf. Process. Syst., 1996; 8:      effects of exposure to tones. Electroencephalogr. Clin.
                                                                        Neurophysiol., 1993; 86: 283-93.
757-63.
                                                                     Makeig S. Response: Event-related brain dynamics - unifying brain
Baillet S, Mosher JC, Leahy RM, Shattuck DW. BrainStorm: a              electrophysiology. Trends Neurosci., 2002; 25: 390.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Matlab Toolbox for the Processing of MEG and EEG Signals.            Makeig S, Bell AJ, Jung TP, Sejnowski TJ. Independent component
                                                                        analysis of electroencephalographic data. In Touretzky D, Mozer
Proceedings of the 5th Int. Conf. on Human Brain Map.,                  M, Hasselmo M, editors. Adv. Neural Inf. Process. Syst., 1996; 8:
                                                                        145-51.
Neuroimage, 1999; 9: 246.
                                                                     Makeig S, Jung TP, Bell AJ, Ghahremani D, Sejnowski TJ. Blind
Bell AJ, Sejnowski TJ. An information-maximization approach to          separation of auditory event-related brain responses into
                                                                        independent components. Proc. Natl. Acad. Sci. U.S.A., 1997; 94:
blind separation and blind deconvolution. Neural Comput., 1995;         10979-84.

<a id="p014-b004"></a>

<!-- p014-b004 -->
7: 1129-59.                                                          Makeig S, Westerfield M, Jung TP, Covington J, Townsend J,
                                                                        Sejnowski TJ, Courchesne E. Functionally independent
Bressler SL, Freeman WJ. Frequency analysis of olfactory system         components of the late positive event-related potential during
                                                                        visual spatial attention. J. Neurosci., 1999; 19: 2665-80.
EEG in cat, rabbit, and rat. Electroencephalogr. Clin.
                                                                     Makeig S, Westerfield M, Jung TP, Enghoff S, Townsend J,
Neurophysiol., 1980; 50: 19-24.                                         Courchesne E, Sejnowski TJ. Dynamic brain sources of visual
                                                                        evoked responses. Science, 2002; 295: 690-4.
Bonferroni CE. Sulle medie multiple di potenze. Bollettino
                                                                     Makeig S et al. Matlab Toolbox for analysis of electrophysiological
dell’Unione Matematica Italiana, 5 third series, 1950; 267–70.          data. http://www.cnl.salk.edu/~scott/ica.html, 1997.

<a id="p014-b005"></a>

<!-- p014-b005 -->
Cardoso J-F, Souloumiac A. Blind beamforming for non gaussian        Neuenschwander S, Varela FJ. Visually triggered neuronal
                                                                        oscillations in the pigeon: an autocorrelation study of tectal
signals. IEE-Proc.-F, 1993; 140: 362-70.                                activity. Eur. J. Neurosci., 1993; 5: 870-81.

<a id="p014-b006"></a>

<!-- p014-b006 -->
Delorme A, Makeig S, Fabre-Thorpe M, Sejnowski T. From Single-       Park H-M, Jung H-Y, Lee T-W, Lee S-Y. On Subband-Based Blind
                                                                        Signal Separation for Noisy Speech Recognition. Electronic
trials EEG to Brain Area Dynamics. Neurocomputing, 2002; 44-            Letters, 1999; 35: 2011-2.

<a id="p014-b007"></a>

<!-- p014-b007 -->
46: 1057-64.                                                         Pauluis Q, Baker SN, Olivier E. Emergent oscillations in a realistic
                                                                        network: the role of inhibition and the effect of the spatiotemporal
Delorme A, Makeig S. EEG changes accompanying learning                  distribution of the input. J. Comput. Neurosci., 1999; 6: 27-48.

<a id="p014-b008"></a>

<!-- p014-b008 -->
regulation of the 12-Hz EEG activity. IEEE Transactions on           Pfurtscheller G, Aranibar A. Evaluation of event-related
                                                                        desynchronization (ERD) preceding and following voluntary self-
Rehabilitation Engineering, 2003; 11: 133-6.                            paced movement.PG - 138-46. Electroencephalogr. Clin.
                                                                        Neurophysiol., 1979; 46.
Duann JR, Jung TP, Makeig S, Sejnowski TJ. fMRLAB: An ICA
                                                                     Ramberg JS, Dudewicz EJ, PTadikalama PR, Mykytka EF. A
Toolbox for fMRI Data Analysis. In: Human Brain Mapping,                probability distribution and its uses in fitting data. Technometrics,
                                                                        1979; 21.
2002; Sendai, Japan.
                                                                     Rodriguez E, George N, Lachaux JP, Martinerie J, Renault B, Varela
Duann JR, Jung TP, Kuo WJ, Yeh S, Makeig S, Hsieh JC, Sejnowski         FJ. Perception's shadow: long-distance synchronization of human
                                                                        brain activity. Nature, 1999; 397: 430-3.
TJ. Measuring the variability of event-related BOLD signals. In:
                                                                     Tallon-Baudry C, Bertrand O, Delpuech C, Pernier J. Stimulus
Third International Workshop on Independent Component                   specificity of phase-locked and non-phase-locked 40 Hz visual
                                                                        responses in human. J. Neurosci., 1996; 16: 4240-9.
Analysis and Signal Separation, 2001; San Diego, USA.
                                                                     Thompson DJ. Spectrum estimation and harmonic analysis. IEEE
Duann JR, Jung TP, Kuo WJ, Yeh TC, Makeig S, Hsieh JC,                  proc., 1982; 70: 1055-96.

<a id="p014-b009"></a>

<!-- p014-b009 -->
Sejnowski TJ. Single-trial variability in event-related BOLD         von Stein A, Sarnthein J. Different frequencies for different scales of
                                                                        cortical integration: from local gamma to long range alpha/theta
signals. Neuroimage, 2002b; 15: 823-35.                                 synchronization. Int J Psychophysiol, 2000; 38: 301-13.

<a id="p014-b010"></a>

<!-- p014-b010 -->
Esposito F, Formisano E, Seifritz E, Goebel R, Morrone R, Tedeschi   Weiss S, Rappelsberger P. EEG coherence within the 13-18 Hz band
                                                                        as a correlate of a distinct lexical organisation of concrete and
G, Di Salle F. Spatial independent component analysis of                abstract nouns in humans. Neurosci. Lett., 1996; 209: 17-20.

<a id="p014-b011"></a>

<!-- p014-b011 -->
functional MRI time-series: to what extent do results depend on

<a id="p014-b012"></a>

<!-- p014-b012 -->
the algorithm used? Hum. Brain Mapp., 2002; 16: 146-57.

<a id="p014-b013"></a>

<!-- p014-b013 -->
Friston KJ. Statistical parametric mapping: Ontology and current

<a id="p014-b014"></a>

<!-- p014-b014 -->
issues. J. Cereb. Blood Flow Metab., 1995; 15: 361-70.

<a id="p014-b015"></a>

<!-- p014-b015 -->
Holm S. A simple sequentially rejective multiple test procedure.

<a id="p014-b016"></a>

<!-- p014-b016 -->
Scandinavian Journal of Statistics, 1979; 6: 65-70.

<a id="p014-b017"></a>

<!-- p014-b017 -->
Hyvarinen A, Oja E. Independent component analysis: algorithms

<a id="p014-b018"></a>

<!-- p014-b018 -->
and applications. Neural Netw., 2000; 13: 411-30.

<a id="p014-b019"></a>

<!-- p014-b019 -->
Jung TP, Makeig S, Westerfield M, Townsend J, Courchesne E,

<a id="p014-b020"></a>

<!-- p014-b020 -->
Sejnowski TJ. Analyzing and Visualizing Single-trial Event-

<a id="p014-b021"></a>

<!-- p014-b021 -->
related Potentials. Adv. Neural Inf. Process. Syst., 1999; 11: 118-

<a id="p014-b022"></a>

<!-- p014-b022 -->
24.

<a id="p014-b023"></a>

<!-- p014-b023 -->
Jung TP, Makeig S, Westerfield M, Townsend J, Courchesne E,

<a id="p014-b024"></a>

<!-- p014-b024 -->
Sejnowski TJ. Analysis and visualization of single-trial event-

<a id="p014-b025"></a>

<!-- p014-b025 -->
related potentials. Hum. Brain Mapp., 2001; 14: 166-85.

<a id="p014-b026"></a>

<!-- p014-b026 -->
Jung TP, Makeig S, Humphries C, Lee TW, McKeown MJ, Iragui V,

<a id="p014-b027"></a>

<!-- p014-b027 -->
Sejnowski TJ. Removing electroencephalographic artifacts by

<a id="p014-b028"></a>

<!-- p014-b028 -->
blind source separation. Psychophysiology, 2000; 37: 163-78.

<a id="p014-b029"></a>

<!-- p014-b029 -->
Lachaux JP, Rodriguez E, Martinerie J, Varela FJ. Measuring phase

<a id="p014-b030"></a>

<!-- p014-b030 -->
synchrony in brain signals. Hum. Brain Mapp., 1999; 8: 194-208.

<a id="p014-b031"></a>

<!-- p014-b031 -->
Lachaux JP, Chavez M, Lutz A. A simple measure of correlation

<a id="p014-b032"></a>

<!-- p014-b032 -->
across time, frequency and space between continuous brain

<a id="p014-b033"></a>

<!-- p014-b033 -->
signals. J Neurosci Methods, 2003; 123: 175-88.

<a id="p014-b034"></a>

<!-- p014-b034 -->
Laubach M, Shuler M, Nicolelis MA. Independent component

<a id="p014-b035"></a>

<!-- p014-b035 -->
analyses for quantifying neuronal ensemble interactions. J.

<a id="p014-b036"></a>

<!-- p014-b036 -->
Neurosci. Methods, 1999; 94: 141-54.

<a id="p014-b037"></a>

<!-- p014-b037 -->
Le Van Quyen M, Foucher J, Lachaux J, Rodriguez E, Lutz A,

<a id="p014-b038"></a>

<!-- p014-b038 -->
Martinerie J, Varela FJ. Comparison of Hilbert transform and

<a id="p014-b039"></a>

<!-- p014-b039 -->
wavelet methods for the analysis of neuronal synchrony. J

<a id="p014-b040"></a>

<!-- p014-b040 -->
Neurosci Methods, 2001; 111: 83-98.

<a id="p014-b041"></a>

<!-- p014-b041 -->
Delorme and Makeig                                                   14
