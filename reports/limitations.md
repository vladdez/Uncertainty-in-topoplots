---
title: "Limitations"
subtitle: "The limitations reported in the paper, with the checks behind them"
---

This page collects the limitations of the study, as listed in the paper's Limitations
section, with the checks behind them. Only what cannot be changed any more is listed here: the study
has been run. Seven of them are flaws in the stimuli themselves: participants saw them, so
they can only be reported.

## Overview

| Limitation | Designs | How bad | Where |
|---|---|---|---|
| **Setting.** Self-selected online sample, own screens, controlled tasks, no training. | All | General | Paper |
| **Stimuli.** 30 sampled ERP topographies; most peaks lay on the rim of the head. | All | General | Paper |
| **Standard error of the stimuli.** SE in ERP CORE's reference, not the maps'; for MMN the two SEs were subtracted. | All showing SE (P3, MMN) | Low: realism only | [Below](#se-of-stimuli) |
| **Ratings.** Designs always listed in the same order, basic topoplot last. | All | Moderate | Paper |
| **Corner palette.** Rated for black backgrounds; our stimuli were on white. | Bivariate corners | Low | Paper |
| **Marker scale.** Ring size scaled per map: SE varies 2.1-fold, rings 4-fold. | Marker size | Moderate | [Below](#marker-scale) |
| **Bivariate colour range.** Colours shifted against their legend labels. | Bivariate corners, Bivariate range | Moderate | [Below](#bivariate-colour-range) |
| **Colour vision.** With deuteranopia, the corners palette loses the sign of the voltage. | Bivariate corners | Moderate | [Below](#colour-vision) |
| **HOP transitions.** Crossfades without pauses; mixed frames show only 0.71–0.87 SE of spread. | HOP | Low–moderate | Paper, Table S14 |
| **HOP outcomes.** Random deviations independent at each electrode, so outcomes look patchy. | HOP | Moderate | [Below](#hop-outcomes) |
| **Exploratory analyses.** The centre-bias analysis was not planned. | All | General | Paper |

## Bivariate colour range

**Problem.** In the two bivariate designs, the legend labels the voltage axis with a range
symmetric around zero (here −7.6 / 0.0 / 7.6 µV), as the scalar maps do. The map colours,
though, used the 0.5–99.5% range of each stimulus's voltages, which is not symmetric. Every
colour column was therefore shifted towards the side with the larger peak, and the column
labelled 0.0 did not always contain 0 µV.

![Scalar maps (top) use the symmetric range, so 0 µV is the middle of the colour bar. The old bivariate colours (bottom) used the data range: the five columns are shifted, and the column labelled 0.0 holds −0.5 to +2.3 µV (Figure 1 stimulus, P3 8).](img/limitations-bivariate-range-scheme.png){fig-alt="Two colour bars over a voltage axis with a dotted line at 0 µV. Top: ten bins from −7.6 to +7.6, centred on 0. Bottom: five columns from −5.9 to +7.7, labelled −7.6, 0.0 and 7.6 under the first, middle and last column; 0 µV lies near the left edge of the middle column."}

**How large, over all 30 stimuli** (script `bivariate_offsets.jl` in the UnfoldMakie
worktree):

| Measure | Result |
|---|---|
| Shift of the colours against the legend, median | **0.29 columns** |
| Maximum | 0.56 columns (MMN 19) |
| Shift > ¼ column / > ½ column | 17 / 3 of 30 |
| 0 µV not in the column labelled 0.0 | **7 of 30** |
| By pattern (median, max) | N170 0.39, 0.51 · MMN 0.28, 0.56 · P3 0.21, 0.47 |
| Standard-error axis (corners) | at most 0.15 rows, negligible |

The direction follows the pattern: all N170 stimuli shift towards positive values (larger
positive peak), so zero-voltage areas took the first negative colour; some P3 stimuli shift
the other way.

**What was done** ([R14](requested-changes.md#r14)). The plotting code now colours bivariate maps on the legend's symmetric
range, and Figure 1 (b) and (c) show the corrected colours, as do the small maps in
Section 4 since 15 Dec 2026 ([V37](fixed-figures.md#v37)). The stimuli keep the offset.
Neither bivariate design differed significantly from the basic topoplot in Task 1 or
Task 2, but the offset may have added to the difficulty participants reported in matching
colours to the legend, and to the lower ratings of these designs.

![Before: Figure 1 (b) and (c), colours on the 0.5–99.5% voltage range, as in the stimuli.](img/figure1-09dec-bivariate-bc-before.png){fig-alt="Figure 1 panels (b) Bivariate corners and (c) Bivariate range before the fix, coloured on the data range."}

![After: colours on the symmetric legend range.](img/figure1-09dec-bivariate-bc-after.png){fig-alt="Figure 1 panels (b) Bivariate corners and (c) Bivariate range after the fix, coloured on the symmetric legend range."}

<details>
<summary>Offset for every stimulus</summary>

Shift = centre of the old colours minus centre of the legend; middle column = voltages
coloured as "0.0".

| Stimulus | Voltage range | Legend | Shift µV | Shift columns | Middle column |
|---|---|---|---|---|---|
| MMN 1 | −2.49 to 2.50 | ±2.48 | −0.03 | −0.03 | −0.52 to +0.46 |
| MMN 2 | −2.34 to 3.00 | ±2.93 | +0.32 | +0.27 | −0.21 to +0.85 |
| MMN 11 | −1.95 to 2.18 | ±2.10 | +0.10 | +0.12 | −0.31 to +0.51 |
| MMN 15 | −3.14 to 2.44 | ±2.84 | −0.32 | −0.28 | −0.85 to +0.21 |
| MMN 16 | −1.83 to 2.04 | ±1.88 | +0.10 | +0.13 | −0.28 to +0.47 |
| MMN 19 | −0.97 to 1.72 | ±1.52 | +0.34 | +0.56 | +0.09 to +0.60 |
| MMN 20 | −1.63 to 2.39 | ±2.07 | +0.31 | +0.38 | −0.07 to +0.70 |
| MMN 26 | −1.10 to 1.84 | ±1.80 | +0.36 | +0.50 | +0.07 to +0.65 |
| MMN 29 | −1.99 to 1.62 | ±1.71 | −0.15 | −0.21 | −0.49 to +0.20 |
| MMN 30 | −3.57 to 5.75 | ±4.79 | +0.87 | +0.45 | −0.02 to +1.75 |
| N170 6 | −8.43 to 9.03 | ±8.88 | +0.29 | +0.08 | −1.45 to +2.02 |
| N170 7 | −10.13 to 9.51 | ±10.13 | −0.34 | −0.08 | −2.30 to +1.62 |
| N170 8 | −7.34 to 10.84 | ±10.47 | +1.66 | +0.40 | −0.14 to +3.46 |
| N170 10 | −4.47 to 5.22 | ±4.99 | +0.37 | +0.18 | −0.58 to +1.32 |
| N170 12 | −9.00 to 12.47 | ±12.34 | +1.73 | +0.35 | −0.40 to +3.87 |
| N170 15 | −6.80 to 9.94 | ±9.81 | +1.54 | +0.39 | −0.12 to +3.21 |
| N170 16 | −10.95 to 16.96 | ±16.21 | +2.91 | +0.45 | +0.18 to +5.65 |
| N170 24 | −9.32 to 15.13 | ±14.22 | +2.70 | +0.48 | +0.31 to +5.10 |
| N170 26 | −12.41 to 20.51 | ±20.15 | +4.00 | +0.50 | +0.73 to +7.26 |
| N170 27 | −7.29 to 12.24 | ±11.58 | +2.34 | +0.51 | +0.43 to +4.26 |
| P3 4 | −13.43 to 8.42 | ±13.32 | −2.51 | −0.47 | −4.68 to −0.34 |
| P3 7 | −13.22 to 10.94 | ±12.96 | −1.20 | −0.23 | −3.57 to +1.18 |
| P3 8 (Figure 1) | −5.95 to 7.84 | ±7.62 | +0.91 | +0.30 | −0.46 to +2.27 |
| P3 10 | −4.30 to 4.10 | ±4.28 | −0.10 | −0.06 | −0.94 to +0.74 |
| P3 12 | −9.18 to 8.26 | ±8.45 | −0.30 | −0.09 | −2.00 to +1.41 |
| P3 13 | −5.51 to 6.58 | ±6.33 | +0.49 | +0.19 | −0.70 to +1.68 |
| P3 16 | −9.50 to 10.61 | ±10.37 | +0.53 | +0.13 | −1.47 to +2.52 |
| P3 19 | −8.35 to 5.30 | ±7.02 | −1.22 | −0.43 | −2.51 to +0.08 |
| P3 20 | −6.91 to 5.19 | ±6.49 | −0.77 | −0.30 | −1.95 to +0.42 |
| P3 24 | −7.20 to 6.94 | ±6.86 | −0.17 | −0.06 | −1.54 to +1.20 |

</details>

## Colour vision

**Problem.** With red–green colour blindness (deuteranopia), the corners palette loses the
sign of the voltage: the colours for strong negative and strong positive voltage become
nearly identical. About 8% of men have a colour-vision deficiency, most often red–green
(Wilke 2019, ch. 19). Only the corners palette is affected:

| Palette | Used in | Normal vision | Deuteranopia | Verdict |
|---|---|---|---|---|
| **Corners** (TeulingFig3) | Bivariate corners | 17–62 | **5–26** | **Fails** |
| Range (blue ↔ orange) | Bivariate range | 7–45 | 6–54 | Fine |
| RdBu (blue ↔ red) | All other voltage maps | 12–46 | 11–49 | Fine |
| Viridis | Adjacent SE map | 100 (ends) | 81 | Fine |

CIEDE2000 colour differences between negative and positive colours of the same strength
(minimum–maximum), simulated with Colors.jl.

**Why.** Finding a four-corner palette that works on topoplots at all was very difficult, so
we did not invest further time in colour-vision deficiency. The palette was kept to match
the stimuli; the paper reports it.

## HOP outcomes

**Problem.** Each HOP outcome was the mean map plus SE × a random number at every electrode,
drawn independently (`plot_HOP!`). The size of the deviation at each electrode came from the
data (ERP CORE's standard error), but its pattern did not: in real EEG, when one electrode is
too high, its neighbours tend to be too high as well. Independent deviations give outcomes
with small local patches that real data would not show.

**How a correct HOP looks.** The single trials behind each stimulus are public (ERP CORE
on OSF, the same folder our code reads). For the Figure 1 stimulus (P3, subject 8,
27 trials after artifact rejection), resampling the trials with replacement and averaging
them gives bootstrap outcomes. The kept trials reproduce the stimulus mean and SE exactly.

![Top: the first three outcomes of the survey's HOP (outcome 1 is the GIF's first frame). Bottom: three bootstrap outcomes from the single trials. Same stimulus, same colour scale (±10.9 µV, the survey's). The bootstrap outcomes keep the broad pattern of the mean; ours break it into patches.](img/limitations-hop-outcomes-bootstrap.png){fig-alt="Two rows of four topoplots on one blue-to-red colour scale. Each row starts with the same mean map, a positive central-parietal peak. Top row, three survey outcomes: patchy maps with strong red and blue spots at single electrodes. Bottom row, three bootstrap outcomes: smooth maps close to the mean, with the central-parietal peak in every one."}

| Measure (2,000 bootstrap resamples) | Bootstrap over trials | Our HOP |
|---|---|---|
| Correlation of deviations between nearest-neighbour electrodes, median (range) | **0.62** (0.03–0.89) | 0 by construction |
| Spread at each electrode / stimulus SE, original reference | 1.00 (0.98–1.01) | 1 |
| Spread at each electrode / stimulus SE, average reference (as the maps) | **0.47** (0.29–0.97) | 1 |

**A second difference, found with this check.** The maps show average-referenced voltages,
but the SE is ERPLAB's standard error in ERP CORE's original reference. Average referencing
removes the part of the noise that all electrodes share, so the average-referenced voltages
of this stimulus are about half as uncertain as the SE says (median 0.47). Our HOP therefore
also varied about twice as much as the bootstrap. This concerns every design that shows the
SE, not only the HOP; it is now checked for all 30 stimuli and reported in the paper (see
[Standard error of the stimuli](#se-of-stimuli)).

![SE of the Figure 1 stimulus (P3, subject 8, 27 trials), on one colour scale. Left: the SE participants saw, in ERP CORE's reference (2.0–4.4 µV). Right: the SE recomputed from the same trials after average referencing each trial (0.9–3.6 µV), the reference of the voltage maps. Median ratio right / left: 0.47 (0.29–0.98).](img/limitations-se-reference-maps.png){fig-alt="Two topoplots of the standard error on one viridis scale from 0 to 4.4 µV. Left, the SE shown in the survey: mostly green to yellow, highest at the front and at the right back. Right, the SE after average referencing: mostly dark blue, about half as large, with only the right back spot still high."}

**What was done.** The paper reports the patches (Limitations, "HOP outcomes"). Since
15 Dec 2026, Figure 1f and the small HOP map show bootstrap outcomes
([V36](fixed-figures.md#v36)). Script:
`hop_bootstrap_comparison.jl` in the UnfoldMakie worktree (downloads the trials from OSF);
the SE maps: `se_reference_maps.jl`, next to it.

## Marker scale

**Problem.** In the marker-size design, ring size was scaled per map, from its
smallest to its largest SE. The same ring size could therefore stand for different SEs in
different stimuli. The scaling also exaggerated differences: in Figure 1d, SE varies
2.1-fold, but the largest ring is four times as wide as the smallest.

The code sets the ring diameter to 10 + 30 × (SE − min) / (max − min) pixels and its line
width to a quarter of the diameter. The smallest SE of every map therefore gets a 10-pixel
ring and the largest a 40-pixel ring, whatever the two SEs are, and the line thickens with
the ring. A ring proportional to SE would grow only as much as the SE does:

![Ring sizes for the five SEs of the Figure 1 legend (2.0–4.4 µV, the stimulus's smallest and largest SE are 2.04 and 4.36 µV). Top: as in the stimuli. Bottom: diameter proportional to SE with a fixed line width, same largest ring.](img/limitations-marker-scale.png){fig-alt="Two rows of five black rings above the SE values 2.0, 2.6, 3.2, 3.8 and 4.4 µV. Top row, as in the stimuli: the rings grow from very small with a thin line to four times as wide with a very thick line. Bottom row, proportional to SE: the rings grow about twofold and keep the same thin line."}

**What was done.** Reported in the paper. Illustration: `scripts/audit_marker_scale.py`.

## Standard error of the stimuli {#se-of-stimuli}

**Problem.** The maps show average-referenced voltages, but the SE beside them came from
ERP CORE's averaged ERPs (ERPLAB's `binerror`), in ERP CORE's own reference: the average of
all 33 sites for N170, and the average of P9 and P10 for P3 and MMN (Kappenman et al. 2021,
p. 4). Our code re-referenced only the mean (`rereferencing.jl`). Average referencing
removes the noise that all electrodes share, so the SE of average-referenced voltages is
smaller. For MMN, the SE of the difference wave (deviant − standard) was also computed as
se1 − se2 instead of √(se1² + se2²). The plotting code was corrected on 30 Nov 2026
(UnfoldMakie 0c52b3e), but the survey stimuli were made before and keep both errors.

Every use of the SE is affected:

| Where | What it does with the SE |
|---|---|
| Adjacent plots | SE map |
| Bivariate corners, Bivariate range | SE axis of the colours |
| Marker size | ring size |
| CI map | mean − SE and mean + SE maps |
| HOP | size of each outcome's deviation |
| Task 2 answer key | region scores from \|mean\| / SE |

**How large, over all 30 stimuli.** The SE was recomputed from ERP CORE's single trials
after average referencing each trial. In all 30 stimuli, the trials reproduce the stimulus
mean and SE exactly, and the SE that participants saw reproduces the Task 2 answer key.

| Pattern | ERP CORE reference | Correct SE / shown SE (median per stimulus) | Peak region changed |
|---|---|---|---|
| N170 (10) | average of all 33 sites | 0.97–1.00 (correct) | 0 of 10 |
| P3 (10) | P9/P10 | 0.47–0.74 (SE about 1.5× too large) | 5 of 10 |
| MMN (10) | P9/P10, and se1 − se2 | 1.55–2.21 (SE about 1.8× too small) | 3 of 10 |

For MMN, the average reference alone would make the SE smaller, but the se1 − se2 error
outweighs it, so the MMN maps showed too little uncertainty. The peak changes in 8 of 30
stimuli; in MMN 15 and 16 the old peak is a near tie (score 0.98). P3 10 kept only 6 trials
after artifact rejection, so its SE is itself very noisy.

::: {.callout-note collapse="true" title="All 30 stimuli"}
SE ratio: median over electrodes (range). Peak: Task 2 region with the highest SNR; tied regions are separated by "/",
and a tie that includes the shown peak does not count as a change. Rank: rank of the shown peak under the correct SE, with
its rescaled score. ρ: Spearman correlation of the 64 region scores under the two SEs. Trials after artifact rejection;
for MMN, deviant + standard.

| Stimulus | Trials | Correct SE / shown SE | Peak, shown SE | Peak, correct SE | Peak changed | Rank of shown peak (score) | ρ |
|---|---|---|---|---|---|---|---|
| MMN 1 | 185 + 552 | 1.92 (1.43–2.61) | R32 | R13/R15 | **Yes** | 7 (0.83) | 0.91 |
| MMN 2 | 161 + 468 | 1.78 (1.43–2.95) | R64 | R64 | No | 1 (1.00) | 0.83 |
| MMN 11 | 195 + 572 | 2.13 (1.45–3.08) | R63 | R63 | No | 1 (1.00) | 0.90 |
| MMN 15 | 194 + 568 | 2.13 (1.39–3.94) | R60 | R14 | **Yes** | 2 (0.98) | 0.85 |
| MMN 16 | 194 + 575 | 1.82 (1.35–2.44) | R64 | R31 | **Yes** | 2 (0.98) | 0.95 |
| MMN 19 | 200 + 584 | 1.69 (1.10–2.73) | R41 | R41 | No | 1 (1.00) | 0.96 |
| MMN 20 | 189 + 554 | 1.67 (1.17–2.80) | R41 | R41 | No | 1 (1.00) | 0.92 |
| MMN 26 | 200 + 584 | 1.60 (1.24–3.31) | R55 | R48/R55 | No | 1 (1.00) | 0.81 |
| MMN 29 | 184 + 531 | 2.21 (1.64–3.23) | R64 | R64 | No | 1 (1.00) | 0.92 |
| MMN 30 | 145 + 465 | 1.55 (0.93–2.17) | R41 | R41 | No | 1 (1.00) | 0.92 |
| N170 6 | 57 | 0.99 (0.90–1.05) | R60 | R60 | No | 1 (1.00) | 0.99 |
| N170 7 | 76 | 1.00 (0.93–1.05) | R53 | R15/R20/R53 | No | 1 (1.00) | 1.00 |
| N170 8 | 69 | 0.99 (0.84–1.07) | R51 | R51 | No | 1 (1.00) | 0.99 |
| N170 10 | 59 | 0.98 (0.85–1.10) | R01 | R01 | No | 1 (1.00) | 0.99 |
| N170 12 | 66 | 0.97 (0.87–1.09) | R64 | R64 | No | 1 (1.00) | 0.99 |
| N170 15 | 66 | 0.99 (0.87–1.09) | R56 | R56 | No | 1 (1.00) | 0.99 |
| N170 16 | 77 | 0.99 (0.91–1.06) | R61 | R61 | No | 1 (1.00) | 0.99 |
| N170 24 | 62 | 0.98 (0.88–1.08) | R56 | R56 | No | 1 (1.00) | 0.99 |
| N170 26 | 77 | 1.00 (0.89–1.06) | R61 | R61 | No | 1 (1.00) | 0.98 |
| N170 27 | 59 | 0.98 (0.87–1.08) | R56 | R56 | No | 1 (1.00) | 0.99 |
| P3 4 | 29 | 0.69 (0.41–1.37) | R62 | R30 | **Yes** | 10 (0.64) | 0.81 |
| P3 7 | 34 | 0.68 (0.44–1.05) | R63 | R63 | No | 1 (1.00) | 0.94 |
| P3 8 | 27 | 0.47 (0.29–0.98) | R45/R51 | R45 | No | 1 (1.00) | 0.86 |
| P3 10 | 6 | 0.57 (0.18–1.32) | R32 | R40 | **Yes** | 9 (0.48) | 0.78 |
| P3 12 | 29 | 0.67 (0.46–1.13) | R41 | R41 | No | 1 (1.00) | 0.91 |
| P3 13 | 29 | 0.54 (0.30–0.98) | R60 | R41 | **Yes** | 6 (0.84) | 0.89 |
| P3 16 | 39 | 0.69 (0.43–1.37) | R32 | R40 | **Yes** | 9 (0.70) | 0.94 |
| P3 19 | 38 | 0.68 (0.44–0.95) | R41 | R41 | No | 1 (1.00) | 0.95 |
| P3 20 | 38 | 0.62 (0.45–1.27) | R64 | R44 | **Yes** | 31 (0.48) | 0.81 |
| P3 24 | 33 | 0.74 (0.44–1.31) | R43 | R43 | No | 1 (1.00) | 0.91 |
:::

**Why the results stand.** Task 2 asked for the region with the highest SNR of the map
shown, and the answer key is exactly that, so detection scores and hit classes are right for
the task as defined. Every design showed the same SE for a stimulus, so the error cannot
favour one design. Task 1 uses the voltage pattern, which is correct, and the ratings compare
designs on the same stimuli. What the error affects is realism: for P3 and MMN, part of the
uncertainty pattern that participants judged came from the reference, not the data.

**What was done.**

- Paper: Limitations, "Standard error of the stimuli" (short version).
- Supplement: section "Standard error of the stimuli" with Table S10, one row per ERP pattern. Until 28 Dec 2026 it
  had one row per stimulus; that table is now above.
- Script: `se_reference_check.jl` in the UnfoldMakie worktree (downloads the single trials
  from OSF; output `figures/limitations/se_reference_check.csv`).

## Checked, not limitations {#checked}

These were checked on 9 Dec 2026 and are not flaws.

**Latency of the maps.** The code's `timepoint` is a sample number. ERP CORE's single-trial
files give 256 Hz and an epoch from −199.2 ms for all three patterns:

| Pattern | Sample | Latency | ERP CORE recommended window | In window? |
|---|---|---|---|---|
| MMN | 96 | 172 ms | 125–225 ms | Yes |
| N170 | 105 | 207 ms | 110–150 ms | No |
| P3 | 129 | 301 ms | 300–600 ms | Yes, at the start |

Windows from Kappenman et al. 2021, Table 2. The N170 latency was chosen on purpose. The
paper names the patterns but states no latency.

**Own colour scale per stimulus.** Legend numbers change from stimulus to stimulus. This
shows each pattern at full contrast, and Task 1 asked only about the shape of the pattern.
It was not described in the paper; it now is ([F33](fixed.md#f33)).

**Wider ranges of the CI map (±9.7 µV) and the HOP (±10.9 µV).** Both are read by comparing
their maps or frames, which needs one scale for all of them, with zero in the middle. The
wider range is needed, or the mean + SE map would be capped.

**Different ranges between designs.** Each trial showed one design on its own page, so
participants never compared designs side by side. Only readers of Figure 1 see the
difference.

**Capping beyond the 1st and 99th percentiles.** Affects only the most extreme parts of a
map.
