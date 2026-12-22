# Structured review: patterns so far, criteria and coding axes

Draft of 1 December 2026. The patterns come from the former Table S3 (13 studies; [tables-s2-s3-archive.md](tables-s2-s3-archive.md)); Figures S1 and S2 now show 28 studies from 18 publications ([figures-s1-s2.md](figures-s1-s2.md)).

## What the former Table S3 showed

No single winner; the best design depends on the task. Five patterns across the 13 studies:

1. **The winner changes with the task**, even within one study (Sanyal, Gschwandtner,
   Sterzik). Full rankings are rare; many "≈" and "no clear winner".
2. **Error bars lose for probability and decisions** (Correll & Gleicher; Hullman and Kale:
   HOPs beat them; Sanyal), but do fine for reading an interval (Gschwandtner E2–E3).
3. **Distribution and outcome displays win for probability and decisions**: HOPs, quantile
   dotplots, CDFs, gradient. Our animation is a HOP.
4. **Preference differs from performance** (Gschwandtner; Correll & Gleicher) → supports
   Discussion 7.2.
5. **Maps point both ways**: Wainer (juxtaposed wins) and Correll 2018 (superimposed wins), but they
   asked opposite questions (see [table-layout.md](table-layout.md));
   MacEachren, Scholz: fuzziness most intuitive and preferred.

S3 cannot name an overall winner (tasks, data, measures and statistics differ). The lesson
is how to compare: per task, performance and preference separately, as we do.

Draft synthesis table (after the reading):

| Task                      | Tends to win                      | Tends to lose             |
|---------------------------|-----------------------------------|---------------------------|
| Read an interval or value | error bars, ambiguation           | —                         |
| Find extreme uncertainty  | depends (glyph size/color, noise) | —                         |
| Probability or decision   | HOPs, dotplots, gradient          | error bars                |
| Preference                | ambiguation, fuzziness, line + CI | often the best performers |
| Maps: two variables       | contested                         | —                         |

## Structured review

### Selection criteria (draft; confirm after reading)

Include a study only if:

- C1 empirical user study
- C2 compares two or more encodings of a value plus its uncertainty
- C3 2D/spatial data or an encoding from our design space
- C4 results per design
- C5 peer-reviewed, English, task, N and measures stated

Open: C2 wording, "plus its uncertainty" or "plus a second quantity"? The second keeps Wainer
(two census variables) without an exception; Padilla 2017 drops out either way.

### Coding axes (draft)

Code every study, then organize by design question.

| Axis                | Values                                                                  | Our designs                                               | Status (22 Dec 2026) |
|---------------------|-------------------------------------------------------------------------|-----------------------------------------------------------|----------------------|
| A1 Composition      | juxtaposed · superimposed · animated                                    | adjacent, interval triad · bivariate, markers · animation | Partly: no per-study code; follows from the encodings in Figures S3–S4 (adjacent maps = juxtaposed; Animation group and HOPs = animated; rest superimposed). Coded explicitly only in the layout review (`literature_layout.csv`, Figures S7–S8) |
| A2 Encoding         | Maps · Color · Symbols · Blur and texture · Animation · Samples · Intervals · Distributions · Text · Baseline (as in Figures S3–S4) | adjacent, bivariate (Maps) · markers (Symbols) · animation (Samples, HOP) · interval triad (Intervals, lower and upper bounds) | Done: Figures S3–S4, every compared display of the 24 studies (`compared` in `literature_2d_outcomes.csv`; groups in `scripts/literature_split_figures.R`). Adjacent maps and the Animation group also carry A1 |
| A3 Data             | 1D · 2D continuous · 2D discrete · 3D (as in Table 1)                   | 2D continuous                                             | Done: Table 1, all 22 publications (1D and 3D only outside the review, R3) |
| A4 Task             | read · find extreme · judge probability · decide · combine · preference | Task 1 ≈ compare; Task 2 ≈ combine; ratings               | Not done: only free-text `question` in `literature_2d_outcomes.csv`; overlaps A6 (probability, decision) |
| A5 Participants     | lay people · students · domain-trained (as in Table 1)                  | domain-trained (EEG researchers)                          | Done: Table 1, all 22 publications |
| A6 Measures         | perceptual task · subjective rating · open-ended feedback · expert interviews · probability judgment · decision-making (as in Figure S2) | perceptual task, subjective rating, open-ended feedback (survey); expert interviews | Done: Figure S2, all 24 studies (`type` in `literature_2d_outcomes.csv`; feedback and interview columns of `literature_2d_screening.csv`) |

Status refers to the 24 included studies (22 publications) of the 2D review. Data origin (plan, "Later")
is coded only in the archive.

Design questions: juxtaposed vs superimposed · Intervals vs Samples · static vs animated ·
preference vs performance · lay vs domain-trained participants.

A1 framework: Gleicher et al. 2011 (PDF in papers/), Javed & Elmqvist 2012.

### Source pool

The reviews' studies + the current 13 + a forward search for 2019–2026 (papers citing
Hullman 2019; TVCG/CHI/EuroVis). Experts: `gillmann2021uncertainty`.

First candidates (verify): Evans 1997, Aerts et al. 2003, Ruginski et al. 2016, Padilla et
al. 2017 (hurricanes), Coninx et al. 2011, Kale et al. 2021. Evans 1997 and Aerts 2003 were
read in the full text on 7 Dec: not layout tests, see
[layout-related-papers.md](layout-related-papers.md).
