# Center bias: literature to support Section 6.3 and "Participants Avoided the Edge of the Head"

> **Not verified, except two papers.** Falk et al. 2009 and Bar-Hillel 2015 were read on 26 December 2026 and are in the wiki; Falk et al. was also checked against the published article on 27 December 2026 and agrees ([Falk](../evidence/falk2009subjective.md), [Bar-Hillel](../evidence/barhillel2015position.md)). All other findings come from abstracts and secondary sources: read the paper before citing it.

Search of 7 December 2026. Every DOI was checked against Crossref. "Supports" is our synthesis, not the authors' wording.

Claims in `journal.typ` (Additional Finding: Center Bias; Participants Avoided the Edge of the Head):

- **A.** Participants avoided the edge of the head when choosing where the peak is.
- **B.** This center bias likely explains much of why exact hits were rare.
- **C.** Values at the rim are extrapolated beyond the outermost electrodes, so discounting them may
  be sensible.
- **D.** Future studies should balance target positions between the center and the rim.

## A. People avoid edges when choosing a location (closest to our click task)

| Paper | DOI | What it shows | Supports |
|---|---|---|---|
| Rubinstein, Tversky & Heller 1997, *Naive Strategies in Competitive Games* (Springer) | 10.1007/978-3-642-60495-9_30 | Hide-and-seek over 4 locations: both hiders and seekers avoided the end locations | A (searching for a hidden target, the closest analog) |
| Christenfeld 1995, *Psychological Science* | 10.1111/j.1467-9280.1995.tb00304.x | Choices from identical options (products, stalls, boxes) avoid the ends and favor the middle | A |
| Attali & Bar-Hillel 2003, *J. Educational Measurement* | 10.1111/j.1745-3984.2003.tb01099.x | Test-takers guessing in multiple choice favor middle positions, up to 3-4 to 1; wrong answers cluster in the middle | A, B (guessing under uncertainty goes to the middle, so edge targets are missed) |
| Falk, Falk & Ayton 2009, *JEP: Human Perception and Performance* | 10.1037/0096-1523.35.1.203 | **Read, published version checked.** Marks in an empty 5 × 5 grid: internal cells preferred to the margins under all instructions, barring corners in some cases. Random instructions, one mark: 92% internal (36% by chance); pp. 218–219 | A (2D and closest to our click task, but the grid shows no data) |
| Bar-Hillel 2015, *Perspectives on Psychological Science* | 10.1177/1745691615588092 | **Read.** Review of choice from simultaneous displays: edge aversion is common but depends on the task and has several causes; menus favor the edges | A (review to cite with Falk) |
| Valenzuela & Raghubir 2009, *J. Consumer Psychology* | 10.1016/j.jcps.2009.02.011 | "Center-stage effect": people believe the middle option is the best or most popular | A (weaker; beliefs about value) |

Caveat: apart from Falk et al. 2009 and the roulette data in Bar-Hillel 2015, these are 1D rows of
discrete options; ours is a 2D head. No study of edge avoidance on a map or heatmap was found.

## A, B. Spatial estimates in a circle are pulled inward

| Paper | DOI | What it shows | Supports |
|---|---|---|---|
| Huttenlocher, Hedges & Duncan 1991, *Psychological Review* | 10.1037/0033-295X.98.3.352 | Category adjustment model: remembered dot locations in a circle are biased toward category prototypes and truncated at boundaries; the less precise the memory, the stronger the bias | A, B (bias grows with uncertainty; boundary truncation pushes estimates inward) |

## A. Center bias in viewing (eye movements; supporting, not direct)

| Paper | DOI | What it shows | Supports |
|---|---|---|---|
| Tatler 2007, *Journal of Vision* | 10.1167/7.14.4 | Central fixation bias in scene viewing, largely independent of image content and task | A (looking, not choosing) |
| Bindemann 2010, *Vision Research* | 10.1016/j.visres.2010.08.016 | Early fixations go to both the scene center and the screen center | A |
| Hayes & Henderson 2019, *Attention, Perception, & Psychophysics* | 10.3758/s13414-019-01849-7 | Center bias alone predicts attention in scenes better than image salience | A |
| Matzen et al. 2018, *IEEE TVCG* | 10.1109/TVCG.2017.2743939 | **Counterpoint:** the center bias of scene-saliency models does not hold for data visualizations (charts with text) | Limits A; a topoplot is a single centered image, closer to a scene than to a chart |

## B. Position judgments in visualizations are biased

| Paper | DOI | What it shows | Supports |
|---|---|---|---|
| Xiong, Ceja, Ludwig & Franconeri 2020, *IEEE TVCG* | 10.1109/TVCG.2019.2934400 | Position, the most precise encoding, still gives systematic biases in reported average position | B (indirect: systematic, not random, location errors) |

## C. Topoplot values at the rim are less reliable

| Paper / source | DOI | What it shows | Supports |
|---|---|---|---|
| Koles & Paranjape 1988, *Brain Topography* | 10.1007/BF01129173 | Interpolated EEG maps were less precise at edge sites than at central sites. **Unconfirmed:** the PubMed abstract does not mention edge sites; full text not found (26 Dec 2026) | C, only if the full text confirms it |
| Soong et al. 1993, *Electroencephalography and Clinical Neurophysiology* | 10.1016/0013-4694(93)90018-Q | Cross-validated interpolation on a 31-electrode montage performed poorly; errors for localized components can grow almost without limit | C (interpolation at 10-20 density is unreliable) |
| Perrin et al. 1989 (already in llm-wiki) | — | Spherical splines; interpolation is a model choice | C (background) |
| MNE `plot_topomap`, `extrapolate` parameter (docs, mne.tools) | — | Software extrapolates past the outermost sensors to the head circle ("head") or only near the sensors ("local"); the choice changes the rim | C (software documentation, not a study; cite if the journal allows) |

## D. Target position affects performance

| Paper | DOI | What it shows | Supports |
|---|---|---|---|
| Carrasco et al. 1995, *Perception & Psychophysics* | 10.3758/BF03208380 | Eccentricity effect: search time and errors rise with target eccentricity | D (eccentricity from fixation, not from the stimulus center) |
| Attali & Bar-Hillel 2003 | see above | Test makers balance answer positions to remove the middle bias | D (a direct precedent for balancing target positions) |

## Suggested citations per sentence (to discuss)

- "Participants avoided the edge of the head": Falk et al. 2009; Bar-Hillel 2015.
  Christenfeld 1995 fits less well: its options were identical, and route choices favored the ends.
- "likely explains much of why exact hits were rare": Attali & Bar-Hillel 2003; Huttenlocher et al. 1991.
- "values there are extrapolated beyond the outermost electrodes": Soong et al. 1993;
  Koles & Paranjape 1988 only if the full text confirms the edge result.
- "balance target positions": Attali & Bar-Hillel 2003; Carrasco et al. 1995.

## Not found

- No study of center bias or edge avoidance when reading EEG/MEG topoplots or other scalp maps.
- No study of edge avoidance when locating peaks in heatmaps or 2D scalar fields.
