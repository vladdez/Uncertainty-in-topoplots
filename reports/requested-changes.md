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
| [Done]{.badge .status-resolved} | [R8. Figure 1 (paper teaser): hatching key, minus signs, legend text](#r8) | Paper Figure 1 | 3 Dec 2026 |
| [Done]{.badge .status-resolved} | [R7. Figure 1 (paper teaser): assembled in Typst, design names, HOP frames](#r7) | Paper Figure 1 | 2 Dec 2026 |
| [Done]{.badge .status-resolved} | [R6. Compact participant figure: own axis range per panel](#r6) | Sample, Figures page | 25 Nov 2026 |
| [Done]{.badge .status-resolved} | [R1. Figure 1 (paper teaser): Lato, print width, labels, map size](#r1) | Paper Figure 1 | 25 Nov 2026 |
| [Done]{.badge .status-resolved} | [R2. Hit/miss key legends cut off](#r2) | Hit or miss (Makie) | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R3. Compact participant figure as the main figure](#r3) | Sample | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R4. Feedback figures: line spacing in axis labels](#r4) | Feedback | 24 Nov 2026 |
| [Done]{.badge .status-resolved} | [R5. Proportional-odds figure: text sizes and Lato](#r5) | Subjective | 24 Nov 2026 |

: {.findings-table}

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
