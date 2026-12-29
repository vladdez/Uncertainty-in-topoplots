---
title: "Requested changes"
subtitle: "Figure changes requested during the review that were not findings of the Wilke review"
---

Changes you asked for while the figures were reviewed. They have no V number because the
[Wilke review](figures-wilke.md) did not list them; review findings that were fixed are
on [Fixed figures](fixed-figures.md). Newest first; each entry shows the figure before and
after.

| | Change | Figure | Changed on |
|--|------------------|----|----|
| [Done]{.badge .status-resolved} | [R22. Figure S2 (tasks in earlier studies): methods sorted by their totals](#r22) | Supplement Figure S2 | 29 Dec 2026 |
| [Done]{.badge .status-resolved} | [R21. Figure 8 (open-ended feedback): one bar per participant](#r21) | Paper Figure 8, Open-ended feedback, Summary | 27 Dec 2026 |
| [Done]{.badge .status-resolved} | [R20. Figure S11 (posterior predictive check): gap between the panels](#r20) | Supplement Figure S11 | 25 Dec 2026 |
| [Done]{.badge .status-resolved} | [R19. Figure S12 (expected ratings): four panels in one row](#r19) | Supplement Figure S12 | 25 Dec 2026 |
| [Done]{.badge .status-resolved} | [R18. Figure 7 (ratings): four panels in one row](#r18) | Paper Figure 7 | 25 Dec 2026 |
| [Done]{.badge .status-resolved} | [R17. Figure S1 (interview codes): labels as sentences, interview units recoded](#r17) | Supplement Figure S1, Interviews | 14 Dec 2026 |
| [Done]{.badge .status-resolved} | [R16. Figure S4 (posterior predictive check): "exact hits", smaller gaps, no corner mark](#r16) | Supplement Figure S4, Task 2 | 9 Dec 2026 |
| [Done]{.badge .status-resolved} | [R15. Figure S1 (interview codes): one mark, count bars, question first](#r15) | Supplement Figure S1, Interviews | 9 Dec 2026 |
| [Done]{.badge .status-resolved} | [R14. Figure 1 (paper teaser): bivariate colours on the symmetric legend range in (b) and (c)](#r14) | Paper Figure 1 | 9 Dec 2026 |
| [Done]{.badge .status-resolved} | [R13. Figure 1 (paper teaser): "Mean" label on the top map in (e)](#r13) | Paper Figure 1 | 8 Dec 2026 |
| [Done]{.badge .status-resolved} | [R12. Participant figure (paper Figure 2c): Brainstorm logo on white](#r12) | Sample, paper Figure 2 | 8 Dec 2026 |
| [Done]{.badge .status-resolved} | [R11. Figure 1 (paper teaser): larger maps in (e)](#r11) | Paper Figure 1 | 4 Dec 2026 |
| [Done]{.badge .status-resolved} | [R10. Figure 1 (paper teaser): thinner head outlines and contour lines](#r10) | Paper Figure 1 | 4 Dec 2026 |
| [Done]{.badge .status-resolved} | [R9. Figure 3b (Task 2 screenshot): mouse pointer, wider panel, closer grid, thicker grid lines](#r9) | Paper Figure 3 | 4 Dec 2026 |
| [Done]{.badge .status-resolved} | [R8. Figure 1 (paper teaser): hatching key, minus signs, legend text](#r8) | Paper Figure 1 | 3 Dec 2026 |
| [Done]{.badge .status-resolved} | [R7. Figure 1 (paper teaser): assembled in Typst, design names, HOP frames](#r7) | Paper Figure 1 | 2 Dec 2026 |
| [Done]{.badge .status-resolved} | [R6. Compact participant figure: own axis range per panel](#r6) | Sample, Figures page | 25 Nov 2026 |
| [Done]{.badge .status-resolved} | [R1. Figure 1 (paper teaser): Lato, print width, labels, map size](#r1) | Paper Figure 1 | 25 Nov 2026 |
| [Done]{.badge .status-resolved} | [R2. Hit/miss key legends cut off](#r2) | Hit or miss (Makie) | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R3. Compact participant figure as the main figure](#r3) | Sample | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R4. Feedback figures: line spacing in axis labels](#r4) | Feedback | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R5. Proportional-odds figure: text sizes and Lato](#r5) | Subjective | 24 Nov 2026 |

: {.findings-table}

## R22. Figure S2 (tasks in earlier studies): methods sorted by their totals {#r22}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S2 (`scripts/literature_split_figures.R`) · **Changed:** 29 Dec 2026
:::

**Request.** Order the methods by their totals, from most to least used.

**Change.**

- The order is now perceptual task (18), subjective rating (13), open-ended feedback (8), decision-making (6),
  expert interviews (3), probability judgment (3). The script sorts the columns by the totals.
- The gray columns (methods used in our study) are no longer one block, because decision-making stands
  between them.
- The number of participants who gave open-ended feedback in our study is still 71, as in the paper text. The script now
  reads this number directly; the one it used before counts only comments on a specific design (69).
- No dot changed.

::: {layout-ncol=2}
![Before](img/figure-s2-order-before.png){fig-alt="Figure S2 before: columns perceptual task, subjective rating, open-ended feedback, expert interviews, probability judgment, decision-making"}

![After](img/figure-s2-order-after.png){fig-alt="Figure S2 after: columns perceptual task, subjective rating, open-ended feedback, decision-making, expert interviews, probability judgment"}
:::

## R21. Figure 8 (open-ended feedback): one bar per participant {#r21}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 8 (`pages/feedback.qmd`, `make_a305_bars`) · **Changed:** 27 Dec 2026
:::

**Request.** Make the figure compact; it took almost half a page.

**Change.**

- Each cell is one line with one bar per participant, sorted and coloured from −2 (dark brown) to
  +2 (dark green). Before, each cell had five rows of dots on the colour of the median.
- The number after the bars is how many participants commented.
- The figure is 3.1 inches high instead of 4.6.
- All 16 themes are shown. The rule for cells with one or two participants
  ([V35](fixed-figures.md#v35)) is no longer needed, because no median is shown. "Space on the
  page", which that rule left out, is back.
- The caption is shorter. The rule that comments on bivariate maps in general count for both
  bivariate designs moved to a footnote in Section 6.5.
- The codes did not change. The earlier matrix stays on the
  [feedback page](https://vladdez.github.io/Uncertainty-in-topoplots/pages/feedback.html) as a tab.

::: {layout-ncol=2}
![Before](img/figure8-compact-before.png){fig-alt="Figure 8 before: matrix of 15 themes by seven visualizations, with cells coloured by the median and five rows of dots in each cell"}

![After](img/figure8-compact-after.png){fig-alt="Figure 8 after: table of 16 themes by seven visualizations, with one line of coloured bars and a count in each cell"}
:::

## R20. Figure S11 (posterior predictive check): gap between the panels {#r20}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S11 (`pages/task2.qmd`, `make_task2_peak_ppc_figure`) ·
**Changed:** 25 Dec 2026
:::

**Request.** The two panels were too close to each other: their x axes nearly met at the "//" mark.

**Change.** The share panel has 26 pt of space on its right. The code already set a gap, but the
print margins overwrote it. The axis labels have real minus signs
([V47](fixed-figures.md#v47)). The figure height and the values did not change.

::: {layout-ncol=2}
![Before](img/figure-s11-gap-before.png){fig-alt="Figure S11 before: the x axes of the two panels nearly touch at the double slash"}

![After](img/figure-s11-gap-after.png){fig-alt="Figure S11 after: a clear gap between the share panel and the difference panel"}
:::

## R19. Figure S12 (expected ratings): four panels in one row {#r19}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S12 (`pages/subjective.qmd`) · **Changed:** 25 Dec 2026
:::

**Request.** The same layout as Figure 7 ([R18](#r18)), with the panel titles aligned. The spacing fixes of the same day are in
[V46](fixed-figures.md#v46) and are part of the picture below.

**Change.**

- The four items stand side by side at full page width, with the visualization names once on the
  left. The figure is 194 pt high instead of 345 pt.
- The panels are lettered (a)–(d), and all titles take two lines, so they line up.
- The verbal anchors of the scale ("very unhelpful", "very helpful") take two lines, because
  "very unappealing" and "very appealing" would collide on one line.
- The value labels sit slightly higher, so they do not touch the points.
- The values did not change. The website keeps the 2 × 2 version.

::: {layout-ncol=2}
![Before](img/figure-s12-one-row-before.png){fig-alt="Figure S12 before: expected ratings of four items in a 2 by 2 grid, with visualization names on the left of each row"}

![After](img/figure-s12-one-row-after.png){fig-alt="Figure S12 after: the four items in one row, with aligned two-line titles and two-line scale anchors"}
:::

## R18. Figure 7 (ratings): four panels in one row {#r18}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 7 (`pages/subjective.qmd`) · **Changed:** 25 Dec 2026
:::

**Request.** Fit the figure in one row. The 2 × 2 grid was tall, and every panel repeated the
visualization names.

**Change.**

- The four items stand side by side at full page width. The visualization names appear once, on
  the left, and one axis caption is centred under the row.
- All panels share the same axis (−2 to +2). Text stays at 8 pt, tick and value labels at 7 pt.
- The figure is one PDF (`figures/print/likert_contrast_figure.pdf`) instead of four panels
  assembled in Typst, so the panel titles are now in Lato. The four panel PDFs were removed.
- All panel titles take two lines, so they line up.
- "Uncertainty markers" is written out, as in the text; "Unc. markers" was tried and gave each
  panel only about 4% more width.
- The picture below includes the fixes of the Wilke review of the same day
  ([V46](fixed-figures.md#v46), [V47](fixed-figures.md#v47)).
- The values did not change. The website keeps the 2 × 2 version.

::: {layout-ncol=2}
![Before](img/figure7-one-row-before.png){fig-alt="Figure 7 before: four rating panels in a 2 by 2 grid, each with its own visualization names"}

![After](img/figure7-one-row-after.png){fig-alt="Figure 7 after: the four rating panels in one row, with the visualization names once on the left and one shared axis caption"}
:::

## R17. Figure S1 (interview codes): labels as sentences, interview units recoded {#r17}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S1 (`pages/interviews.qmd`; labels in
`data/interviews/interview_figure_labels.csv`, codes in
`data/interviews/interview_codebook.csv`) · **Changed:** 10 and 14 Dec 2026
:::

**Request.** Several labels were unclear ("Individual data", "Levels of variability"), R1
appeared both as "shown" and "not shown", and "Uncertainty on topoplots would… Help" did not
say what it would help with. On 14 Dec each row was checked against its coded units and,
where needed, the transcripts.

**Change (10 Dec).**

- Each row reads as one sentence: the category is the start ("In their work they use…"),
  the code completes it ("Topoplots"). These are display labels only; the codebook keeps
  its names.
- R9's hierarchical bootstrap moved from *Levels of variability* to *Spread and precision*;
  Levels of variability (n = 2) leaves the figure.
- Uncertainty on other EEG plots is coded as *Always shown* (4), *Shown inconsistently* (2)
  or *Never shown* (2), so each participant has one answer.
- "Uncertainty on topoplots is helpful…" shows the reasons only: robustness (5), scientific
  norms (3), clinical decisions (2). The caption gives the 8 of 9 who said yes.
- The two 2-participant rows are the only exceptions to the n ≥ 3 rule.

**Change (14 Dec).**

- The question behind "Uncertainty is…" was Q3 ("what methods come to mind?"), so it reads
  "To quantify uncertainty, they use…": spread around an estimate, significance tests,
  single-participant plots, or "Nothing: the term is unfamiliar".
- R1 left *Localization and interpretation* (now "Localization of brain activity", n = 4):
  R1's unit warns that topoplots do not show brain areas, so it became the caveat code
  *Caveat: limits of localization*.
- R6's Aesthetics quote is the Q6 sentence "they're also beautiful—pleasant to look at"
  instead of an answer to the ideal-topoplot question; the row reads "Making results look
  appealing".
- *Good defaults and ease* was two ideas held by different people: *Ease of use* (R1, R5)
  and *Better defaults* (R9). Both rows leave the figure (n = 2 and 1).
- R7's cluster-outline unit is an idea, not current practice: it moved from significance
  marking to *Masking or graying out* under the ideas question (n unchanged).
- Labels said more or less than the units: "Approximated by significance masks or
  markers" (R1 and R8 say masking is not uncertainty), "The feature is unavailable or
  turned off by default" (R2 and R9 are about defaults), "To locate abnormal brain areas
  in patients", "An appropriate colormap" (R8 is about the colormap type), "Faithful
  interpolation and projection".

::: {layout-ncol=2}
![Before](img/figure-s1-labels-before.png){fig-alt="Figure S1 before: category names such as What uncertainty means to them, codes such as Individual data and Levels of variability, R1 in both Shown and Not shown"}

![After](img/figure-s1-final-after.png){fig-alt="Figure S1 final: sentence stems such as To quantify uncertainty, they use… completed by codes such as Single-participant plots; Localization of brain activity with four participants; no row for good defaults; the reasons under Uncertainty on topoplots is helpful…"}
:::

## R16. Figure S4 (posterior predictive check): "exact hits", smaller gaps, no corner mark {#r16}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S4 (`pages/task2.qmd`, `make_task2_peak_ppc_figure`) ·
**Changed:** 9 Dec 2026
:::

**Request.** "Exact-peak responses" was unclear; the gaps above and below the legend were
too big; the "//" mark in the lower-left corner looked strange.

**Change.** The panel title, the supplement text and the caption say "exact hits" (clicks on
the region with the true peak), the term of the paper. The caption adds that a red dot lies
outside the simulated interval, so the model does not reproduce that value; it is not a
significant difference. The legend sits right under the axis labels, without a bottom
margin, and the figure is 2.6 instead of 2.9 in high. The left "//" mark is gone; the one at
the right end of the share axis stays.

::: {layout-ncol=2}
![Before](img/figure-s4-ppc-before.png){fig-alt="Figure S4 before: exact-peak responses, large gaps around the legend, slashes in the lower-left corner"}

![After](img/figure-s4-ppc-after.png){fig-alt="Figure S4 after: exact hits, legend close to the axis, no slashes in the corner"}
:::

## R15. Figure S1 (interview codes): one mark, count bars, question first {#r15}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** supplement Figure S1 (`pages/interviews.qmd`, `make_interview_code_matrix`) ·
**Changed:** 9 Dec 2026
:::

**Request.** Remove the legend and the three kinds of mark (filled dot: mentioned
spontaneously; open dot: after a prompt; cross: rejected reason). All dots black.

**Change.** In the print figure every counted mention is a black dot, prompted or not. The
crosses are left out: rejected reasons were never counted, so the dots in a row now add up
to the number after the code. The caption was shortened to match. The count moved from the end of each code label to a bar column
right of the dots, with the number at the end of each bar, and the figure reads from left to
right: question (category), answers (codes), dots, bars. The interviews page shows
the same figure as its first tab ("As in the supplement"); the other tabs keep the three
marks.

::: {layout-ncol=2}
![Before](img/figure-s1-interview-codes-before.png){fig-alt="Figure S1 before: filled dots, open dots and crosses with a legend at the top"}

![After](img/figure-s1-interview-codes-after.png){fig-alt="Figure S1 after: categories on the left, black dots only, count bars on the right, no legend"}
:::

## R14. Figure 1 (paper teaser): bivariate colours on the symmetric legend range in (b) and (c) {#r14}

::: {.finding-meta .sev-moderate .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie) · **Changed:** 9 Dec 2026
:::

**Request.** In (b) Bivariate corners and (c) Bivariate range, the legend labels and the map
colours used two different voltage ranges. The labels (−7.6 / 0.0 / 7.6 µV) follow the
symmetric rule of the scalar maps: ± the larger absolute value of the 1st and 99th
percentiles of the electrode voltages. The colours used the 0.5–99.5% range of the voltages
instead, which is not symmetric (about −5.9 to +7.7 µV in this example). Every colour column
was therefore shifted towards positive values: the column labelled 0.0 held −0.5 to +2.3 µV,
and the column labelled −7.6 held everything below −3.2 µV.

**Change.** The bivariate colours now use the same symmetric range as their legend, so 0 µV
is the centre of the middle column, as in (a) and (d). Code: `normalize_bivariate`
(`overrider_bivariate.jl`) uses a fixed range when one is passed, and
`plot_bivariate_corner!` / `plot_bivariate_range!` (`individual_uncert.jl`) pass their
legend's range. This is the default for every future bivariate plot. In Figure 1 only (b)
and (c) change; (a) and (d)–(f) are pixel-identical. The strongest negatives now fall in the
second column, as in (a), whose voltage map does not reach its darkest blue either; the
hatched "not in map" cells move slightly.

**For the paper.** Participants saw the shifted colours, so Figure 1 now differs from the
stimuli in (b) and (c) (decided on 9 Dec 2026). The offset in the stimuli belongs in
Methods or Limitations.

::: {layout-ncol=2}
![Before](img/figure1-09dec-bivariate-before.png){fig-alt="Figure 1 before: bivariate colours in (b) and (c) on the 0.5–99.5% voltage range, shifted against the legend"}

![After](img/figure1-09dec-bivariate-after.png){fig-alt="Figure 1 after: bivariate colours in (b) and (c) on the symmetric legend range"}
:::

## R13. Figure 1 (paper teaser): "Mean" label on the top map in (e) {#r13}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie) · **Changed:** 8 Dec 2026
:::

**Request.** The top map in (e) had no label saying it is the mean, while the two lower
maps are labelled "Mean − Std Error" and "Mean + Std Error" (from the Wilke check of
Figure 1). **Change.** A "Mean" label under the top map, in the font, size and colour of
the lower maps' labels and at the same distance from its head. It sits in the free space
between the two lower heads, so no panel moves and the figure keeps its size (504 × 195
pt). The small Design Space maps hide it. Figure 1 only; the stimuli are unchanged.

::: {layout-ncol=2}
![Before](img/figure1-08dec-mean-before.png){fig-alt="Figure 1 before: top map in (e) without a label"}

![After](img/figure1-08dec-mean-after.png){fig-alt="Figure 1 after: top map in (e) labelled Mean"}
:::

## R12. Participant figure (paper Figure 2c): Brainstorm logo on white {#r12}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** compact participant figure, paper Figure 2c (`pages/sample.qmd`) · **Changed:** 8 Dec 2026
:::

**Request.** Keep the yellow Brainstorm lettering but make its background white. **Change.**
New logo file `figures/icons/software_logos/brainstorm_text_white.png`: the splash
screen's dark blue replaced by white, the lettering unchanged (its anti-aliased edges
un-mixed from the blue, so no blue fringe remains). The original `brainstorm_text.png`
is kept. The lettering is paler on white than on blue.

::: {layout-ncol=2}
![Before](img/brainstorm-logo-before.png){fig-alt="Software panel before: Brainstorm lettering on a dark blue box"}

![After](img/brainstorm-logo-after.png){fig-alt="Software panel after: Brainstorm lettering on white"}
:::

## R11. Figure 1 (paper teaser): larger maps in (e) {#r11}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie) · **Changed:** 4 Dec 2026
:::

**Request.** The three maps of the confidence interval plot in (e) were small next to
the other panels; make them slightly larger without the heads colliding or sitting too
close. **Change.** The (e) maps have a fixed size, and the heads are 37.2 pt wide instead
of 32.6 pt (14% larger). The heads do not touch: 10 pt between the top head and each lower
head (was 13.8 pt), 39.5 pt between the two lower heads, so their labels keep their room.
The figure is 3 pt taller (195 pt); the paper still has 11 pages. Figure 1 only; the
stimuli are unchanged.

::: {layout-ncol=2}
![Before](img/figure1-04dec-e-before.png){fig-alt="Figure 1 before: smaller maps in (e)"}

![After](img/figure1-04dec-e-after.png){fig-alt="Figure 1 after: (e) maps 14% larger, heads not touching"}
:::

## R10. Figure 1 (paper teaser): thinner head outlines and contour lines {#r10}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie) · **Changed:** 4 Dec 2026
:::

**Request.** The lines in Figure 1 were too thick (all of them except the marker rings).
**Change.** Head outlines, ears and noses (all twelve heads) from 0.84 pt to 0.5 pt;
contour lines in (b), (c), (e) and (f) from 0.28 pt to 0.2 pt. The marker rings in (d)
keep their widths, which show the standard error, as do the hatching, the bivariate
legend grid and the frames in (f). Figure 1 only (`f1_thin_lines!`); the stimuli are
unchanged.

::: {layout-ncol=2}
![Before](img/figure1-04dec-lines-before.png){fig-alt="Figure 1 before: head outlines 0.84 pt, contour lines 0.28 pt"}

![After](img/figure1-04dec-lines-after.png){fig-alt="Figure 1 after: head outlines 0.5 pt, contour lines 0.2 pt"}
:::

## R9. Figure 3b (Task 2 screenshot): mouse pointer, wider panel, closer grid, thicker grid lines {#r9}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 3b (`figures/print/example_task2_panel.pdf`, `journal.typ`) · **Changed:** 4 Dec 2026
:::

**Request.** Figure 3b showed the response grid with one region greyed out, but nothing
showed that participants answer by clicking a region; (b) left a large white space under
it; the grid stood far from the maps; and the grid looked low-resolution. **Change.**

- A mouse pointer (white arrow with a black outline, about 11 pt tall in the paper) is
  drawn on the panel, its tip on the selected grey region.
- The two panels' widths follow their shapes (columns 1.676 : 2.167 instead of 1 : 1), so
  both are equally tall and (b) has no white space under it; (b) is about 20% larger.
- The grid was moved left: 4 pt from the colour bar label instead of 13 pt.
- The grid was vector all along, but its lines were hairlines (borders 0.16 pt in the
  paper), which viewers draw jagged and print nearly invisible. Borders are now about
  0.4 pt and the head outline about 0.6 pt.

All are edits of the cropped panel PDF (vector; the maps keep their resolution). The
survey screenshot has none of them, so re-cutting the panel from the screenshot undoes
them (noted in a comment above the figure in `journal.typ`).

::: {layout-ncol=2}
![Before](img/figure3b-cursor-before.png){fig-alt="Figure 3b before 4 Dec 2026: no pointer, wide gap before the grid, hairline grid"}

![After](img/figure3b-cursor-after.png){fig-alt="Figure 3b after: pointer on the selected region, grid closer to the maps, thicker grid lines"}
:::

## R8. Figure 1 (paper teaser): hatching key, minus signs, legend text {#r8}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, `individual_uncert.jl`, UnfoldMakie) · **Changed:** 3 Dec 2026
:::

**Request.** In (b) and (c), some legend cells were hatched, but nothing said what the
hatching means. Negative numbers used a hyphen (-7.6) instead of a minus sign; the
"Std Error" and "Voltage [µV]" titles of the (b)/(c) legends were 7 pt, the other titles
8 pt; in the (d) size legend, "4.4" touched its ring. **Change.** A key above the (b) and
(c) legends: one hatched cell labeled "not in map" (the hatched color combinations do not
occur anywhere on the map). Real minus signs (−) in all tick labels and in
"Mean − Std Error". The (b)/(c) legend titles are 8 pt. Each row of the (d) size legend is
now as wide as the largest ring, so every value sits clear of its own ring. These are
options for Figure 1 only; the study stimuli are unchanged.

::: {layout-ncol=2}
![Before](img/figure1-03dec-before.png){fig-alt="Figure 1 before 3 Dec 2026: hatched legend cells without a key, hyphens as minus signs"}

![After](img/figure1-03dec-after.png){fig-alt="Figure 1 after: hatching key 'not in map', minus signs, 8 pt legend titles"}
:::

## R7. Figure 1 (paper teaser): assembled in Typst, design names, HOP frames {#r7}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie; `figures/compose/figure1.typ`) · **Changed:** 2 Dec 2026
:::

**Request.** The Makie layout left an empty strip at the bottom and empty space right of
(c); (f) showed a single frame of the hypothetical outcome plot labeled "Std Error"; the
panel titles did not match the design names in the text. **Change.** Julia now draws the
six panels without labels and writes each panel's box; `scripts/compose-figure1.ps1`
assembles them in Typst on the 504 pt page with the labels (panels centered in their
columns, no empty strip). Panel titles use the paper's names (Adjacent plots,
Uncertainty markers, Confidence interval plot, Hypothetical outcome plot). (f) shows a
stack of three numbered frames with player controls, labeled "Selected frames".

::: {layout-ncol=2}
![Before](img/figure1-02dec-start.png){fig-alt="Figure 1 at the start of 2 Dec 2026, before"}

![After](img/figure1-02dec-after.png){fig-alt="Figure 1 assembled in Typst with the new design names and HOP frames, after"}
:::

**Original vs now.** The first version in git (22 Oct 2026, `d906640`, the same image as
R1's first "before") next to the current figure. Between them: Lato at the print width,
labels and map sizes (R1, 24–25 Nov), (a)–(f) part labels and matching SE labels
(1 Dec), this entry, and the hatching key and typography (R8, 3 Dec).

::: {layout-ncol=2}
![Original (22 Oct 2026)](img/figure1-teaser-before.png){fig-alt="Figure 1 as first committed on 22 Oct 2026"}

![Now (3 Dec 2026)](img/figure1-03dec-after.png){fig-alt="Figure 1 now, with the hatching key (R8)"}
:::

## R6. Compact participant figure: own axis range per panel {#r6}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** compact participant figure (Sample, Figures page, print PDF) · **Changed:** 25 Nov 2026
:::

**Request.** The country panel wasted most of its width on a 0–100% axis (largest bar
24%). **Change.** Country (B) now ends at 40% and software (C) at 75% (largest bar 63%);
panel A keeps 0–100%. The panels answer different questions (country sums to 100%,
software allows several answers), so a shared axis gave no comparison worth the space.
The caption states the two ranges. Also applies to the text-label tab.

::: {layout-ncol=2}
![Before](img/participant-compact-axes-before.png){fig-alt="Compact participant figure with 0-100% axes, before"}

![After](img/participant-compact-axes-after.png){fig-alt="Compact participant figure with own axis ranges, after"}
:::

## R1. Figure 1 (paper teaser): Lato, print width, labels, map size {#r1}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** paper Figure 1 (`make_figure1.jl`, UnfoldMakie) · **Changed:** 24–25 Nov 2026 · Three passes, newest first
:::

**Third pass (25 Nov 2026):** the second pass made room for the lifted labels
by adding vertical space, which shrank the maps in row 2 (D and F) and pushed the
three heads in E into each other. The original spacing is back, so the maps have
their original size and E its original spacing. The labels now take no layout space:
row 1's labels sit in the top margin, row 2's in the empty band below row 1's colour
bars, still on one line per row and clear of the noses and electrode markers.

::: {layout-ncol=2}
![Before](img/figure1-label-collision-after.png){fig-alt="Figure 1 before the map-size fix"}

![After](img/figure1-map-size-after.png){fig-alt="Figure 1 after the map-size fix"}
:::

**Second pass (25 Nov 2026):** panel labels on one line per row (anchored to
the top of each panel's slot) and lifted clear of the topoplots ("A. Adjacent" no
longer touches the nose, "D. Marker size change" clears the electrode markers); more
space between the marker legend and the head and between each value and the next
marker; standard-error values with one decimal (2.0 … 4.4) in the legend and on the
colour bar, whose 4.4 end tick was missing.

::: {layout-ncol=2}
![Before](img/figure1-label-collision-before.png){fig-alt="Figure 1 before the label fix"}

![After](img/figure1-label-collision-after.png){fig-alt="Figure 1 after the label fix"}
:::

**First pass (24 Nov 2026):** regenerated in Lato at the print width (504 pt,
7–9 pt text) by a separate driver, `make_figure1.jl`, from the same data (P3, subject
8, 129 ms, condition 1; checked against all four colour bars of the old figure).

::: {layout-ncol=2}
![Before](img/figure1-teaser-before.png){fig-alt="Figure 1 teaser, before"}

![After](img/figure1-teaser-after.png){fig-alt="Figure 1 teaser, after"}
:::

## R2. Hit/miss key legends cut off {#r2}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** hit/miss print PDFs (Makie) · **Changed:** 24 Nov 2026
:::

**Hit/miss key legends** (Makie print PDFs): the "Share of responses" labels were cut
off at the bottom; now complete.

::: {layout-ncol=2}
![Before](img/task2-hits-misses-pattern-by-vistype-before.png){fig-alt="Hit/miss pattern grid, before"}

![After](img/task2-hits-misses-pattern-by-vistype-after.png){fig-alt="Hit/miss pattern grid, after"}
:::

## R3. Compact participant figure as the main figure {#r3}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** compact participant figure (Sample, Figures page) · **Changed:** 24 Nov 2026
:::

**Compact participant figure:** print PDF at full width; now the main participant
figure on the Figures page.

::: {layout-ncol=2}
![Before](img/participant-compact-before.png){fig-alt="Compact participant figure, before"}

![After](img/participant-compact-after.png){fig-alt="Compact participant figure, after"}
:::

## R4. Feedback figures: line spacing in axis labels {#r4}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** feedback intensity figures · **Changed:** 24 Nov 2026
:::

**Feedback figures:** two-line axis labels with normal line spacing (showtext drew the
gap about 1.9 times too wide).

::: {layout-ncol=2}
![Before](img/feedback-line-gap-before.png){fig-alt="Feedback intensity figure, before"}

![After](img/feedback-line-gap-after.png){fig-alt="Feedback intensity figure, after"}
:::

## R5. Proportional-odds figure: text sizes and Lato {#r5}

::: {.finding-meta .sev-low .status-resolved}
**Figure:** proportional-odds figure (Subjective) · **Changed:** 24 Nov 2026
:::

**Proportional-odds figure** (Subjective page): text rebalanced for the display size,
Lato via `plot_theme()`.

::: {layout-ncol=2}
![Before](img/likert-po-before.png){fig-alt="Proportional-odds figure, before"}

![After](img/likert-po-after.png){fig-alt="Proportional-odds figure, after"}
:::
