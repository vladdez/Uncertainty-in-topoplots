# PLAN: 2D uncertainty visualization review

Started 14 Dec 2026, last updated 21 Dec. Version of 14 Dec:
[PLAN-tables-s2-s3-old-14-Dec.md](DONE/PLAN-tables-s2-s3-old-14-Dec.md).
Patterns (30 Nov), draft criteria and coding axes (1 Dec): [structured-review.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/structured-review.md).

**Numbers since 18 Dec evening** (`supp-numbers.json`): S1 2D flow chart · S2 tasks and sample
sizes · S3 task performance · S4 subjective ratings · S5 interview codes · S6 layout flow chart ·
S7 layout, performance · S8 layout, ratings. Criteria: Table S2 (R1–R6), Table S5 (C1–C5).
Sections written before 21 Dec use older numbers: there, S1–S3 = today's S2–S4 and the layout
figures S4/S5 or S5/S6 = today's S7/S8.

## The messages V1 (14 Dec, old counts)

Kept as history. Use V2: the counts below describe the figures with 18 papers.

1. **No overall winner; the best design depends on the task.** The winner changes even
   within one study (Sanyal, Gschwandtner, Sterzik). Figure S2: 25 of 41 rows were
   best at least once; 5 of 28 studies have no winner or no ranking. Done: Discussion 7.1.
   - Careful: HOPs are 4/4 in Figure S2, the only one compared more than once that always won.
     Three are 1D charts with crowd workers (Hullman, Kale); the fourth (Zhao & Berger, 2D) also
     has a task that HOPs lost. So the figure needs message 3
     next to it (now Table 1). Journal.typ:549–556 already says this for HOPs, and that
     they lost one task (the mean of a high-variance distribution, Hullman).
2. **Preference differs from performance.** Gschwandtner (gradient plots best for probabilities,
   liked least); Greis (line + CI rated best in the survey, worst in the game; only 12 players,
   no test). Not Correll & Gleicher: they did not collect preferences (their §5.1). Done:
   Discussion 7.2. Text only: Figure S2 pools accuracy, scores and ratings, so it cannot show this.
3. **The evidence comes from a different setting**, so results cannot simply be adopted for
   topoplots. Done: Table 1 and §2.4, corrected 15 Dec.
4. **Juxtaposed or superimposed: it depends on the task.** Two maps were better for reading the
   uncertainty in three of five studies; for using both at once the results are mixed. One map may make
   uncertainty harder to overlook (MacEachren, Edwards), but that rests on ratings and untested counts. Wainer and
   Correll 2018 asked opposite questions, so they do not contradict each other (you, 16 Dec).
   Evidence: Figures S5 and S6 (S4 and S5 until 17 Dec) and [table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md).
   Our participants preferred the juxtaposed designs (adjacent plots, CI map). Open: the text in the
   Discussion.
5. **Our tasks follow standard methods.** Done: Figure S1 and §2.2. Closest precedent for
   Task 2: Correll 2018 E2.

## The messages V2

Counts from the [outcomes file](../data/literature_2d_outcomes.csv). Messages 3–5 recounted on 21 Dec
(21 publications, 23 studies); messages 1 and 2 still have the counts of 18 Dec, recount them from
Figures S3 and S4. Figure numbers in this section are today's. S3 counts studies and S4 counts rating questions.

1. **The best design depends on the task.** In Figure S3, 13 of 29 visualizations (18 Dec)
   outperformed at least one alternative on a statistical test. Adjacent maps did so in
   5 of 10 studies and HOPs in 2 of 4. In Blenkinsop, adding a grayscale map or a histogram
   to the animation improved the observed scores, but the differences were untested.
   Proposed wording for the HOP paragraph in the paper
   > Participants marked correlated regions more accurately with a HOP, but reported seeing
   > large regions more often when the samples appeared side by side @zhao2026evaluating.
2. **Performance and preference should be measured separately, because they can favor
   different designs.** In Senaratne,
   participants answered more questions correctly with adjacent maps (Figure S3), yet more of
   them would use contours (Figure S4). Neither difference was tested. In Gschwandtner (1D, so
   not in the figures), gradient plots were best for judging probabilities but liked least.
3. **Topoplots are best compared with studies of continuous 2D data. This also shows our
   research gap: few of these studies tested domain-trained participants, and none tested
   topoplots.** Of the 29 publications
   in Table 1 (21 Dec), 11 used continuous 2D data. Under the current coding, five of those
   included domain-trained participants. They studied wind speed (Nadav-Greenberg),
   reservoir pressure (Viard), air pollution (Senaratne), soil (Courteille) and a medical
   simulation (Ristovski; its coding is an open case below). None of the five tested
   bivariate color maps or HOPs. None of the 29 tested EEG topoplots.
4. **Juxtaposed maps mostly work better than superimposed maps, especially for reading the
   value or the uncertainty alone. When a task needs both together, the results are mixed.**
   Significant wins in the uncertainty studies of Figure S7, two maps : one map: value 2 : 1,
   uncertainty 3 : 2, both together 1 : 2 (recounted 21 Dec with Ristovski). The six wins of two maps come from only three
   studies (MacEachren, Retchless, Schneider). Three of the five wins of one map come from Ristovski's
   ring glyphs (value 1, uncertainty 2), the other two from Viard and Correll (both together). With
   Ristovski, "mostly better" for one variable alone rests on a narrow margin: check the headline
   and the sentence in Section 4 (`journal.typ:440–442`). Ratings in Figure S8: 3 : 0 in the uncertainty
   studies (MacEachren, Courteille), 2 : 3 in the precedents (all Leonowicz). Two maps
   helped participants compare regional reliability (MacEachren) and rank regions by
   certainty against color-based designs (Retchless). Even similar search tasks gave
   different results. When participants located a specified value and uncertainty, Correll
   found higher accuracy with one map. Schneider found higher accuracy for the uncertainty
   component with separate maps than with transparency (Figure S7). Our participants
   preferred adjacent plots and the CI map, although no design clearly improved accuracy.
5. **Our study combines three established ways to evaluate uncertainty visualizations.**
   Of the 23 studies in 21 publications in Figure S2 (21 Dec), 18 used perceptual tasks, 11 collected
   ratings, five used decisions, seven (in six publications) collected qualitative feedback and two
   used probability judgments. Some studies used more than one method.
   Like Correll’s second experiment, our Task 2 asks participants to use both value and
   uncertainty when choosing a location. Our target is the highest signal-to-noise ratio.

## Steps

### Step 1. Inclusion rules R1–R6 (approved 17 Dec)

How do visualizations of uncertainty in 2D data compare on task performance and on
participants’ ratings of the visualizations? A study can contribute to either outcome or both.

Numbered as in Table S2 since 17 Dec. Old → new: R5 → R1, R1 → R2, R2 → R3, R3 → R4, R4 → R5; R6 is unchanged.

| | Criterion | Why |
|---|---|---|
| R1 | Peer-reviewed, English, full text available | Each result can be checked |
| R2 | Empirical user study measuring task performance, subjective ratings of the visualization, or both | Includes studies that report only one of the two outcomes |
| R3 | Compares two or more visual encodings from which a value and its uncertainty can be read separately | Defines the comparison. Maps of one quantity computed from both (probability of exceedance, risk) and maps of uncertainty alone fail (decision 13, you, 18 Dec) |
| R4 | Comparing the encodings is a main aim of the study | Excludes incidental comparisons |
| R5 | Reports the task or rating question, sample size, measure and results by encoding for at least one eligible outcome | Allows separate comparisons for each outcome |
| R6 | Compares displays of continuous or discrete 2D data | Limits the figures to spatial displays |

For mixed papers such as Sanyal, include only comparisons with separately reported 2D
results. Table 1 retains the broader comparison across data forms.

#### Figures for the 2D review

Done 17 Dec: S1 is the overview, S2 shows performance and S3 ratings. The layout comparisons in Figures S4 and S5 remain a separate analysis.

| Figure | What to include |
|---|---|
| Figure S1 — tasks and sample sizes | All eligible participant groups, each counted once. Mark which outcomes each group contributed. |
| Figure S2 — task performance | Accuracy, error and task scores by visualization. Keep response times separate from accuracy as in the current caption. |
| Figure S3 — subjective ratings | Preference, ease of reading, helpfulness, appeal and willingness to use the design. Keep the rating questions distinct. |

A study reporting both outcomes appears in both result figures. Count only studies that
report the relevant outcome in each denominator. A missing outcome is different from a
reported tie. Never combine performance and ratings in a single “best” count.

For example, code Senaratne’s decision accuracy under performance and willingness to use
each map under ratings. Neither comparison was tested statistically. Self-reported detection
frequency (Zhao & Berger), confidence in an answer and judgments of the mapped data are
not ratings of the visualization. Keep them separate from scored performance as well.

#### To do

- [x] 67 publications read in full against R1–R6, 21 included with 23 studies (21 Dec; 36 and 19 on
      18 Dec). Calvo 2022 is now R3 and Korporaal 2020 R5 (you, 21 Dec); Deitrick 2007 and 2012 and
      Wittenbrink 1996 were added and excluded. Log with reasons:
      [literature_2d_screening.csv](../data/literature_2d_screening.csv).
- [x] Results coded by task or rating question, with the test behind every best result:
      [literature_2d_outcomes.csv](../data/literature_2d_outcomes.csv), [evidence](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/figures-s1-s2.md).
- [x] Figures S1–S3 drawn; captions, §2.2, Table 1 and the messages updated (4a9cbe1, 28354b4, 9df7c42).
- [~] Screen the new candidates with R1–R6. The [candidate list](../data/literature_2d_candidates.csv)
      has 412 records (Figure S1, redrawn 21 Dec): 336 excluded by title and abstract, 76 full texts
      sought, 68 assessed (21 included, Silva as a further report), 5 not retrieved, 3 not yet assessed
      ([open cases](#open-screening-cases-21-dec)). §2.2 and the Table S2 caption still say 67 read in full.
      Review the 92 exclusions made on titles alone as part of the 336.
- [x] Aerts 2003, Evans 1997 and Blenkinsop 2000 screened, included and added to Table 1 (17 Dec).
- [x] R1–R6 approved on 17 Dec.
- [x] Not a systematic selection: §2.2 says "nonsystematic selection of 34 publications", and the
      caption of Table S2 gives the counts (17 Dec).
- [x] Wainer: precedent in Figure S4; taken out of Figures S1 and S2 (you, 16 Dec).
- [x] Kusumastuti was excluded under R4 because the main aim was practice and transfer (98d126f).

### Step 2. Where the gap claim comes from: structured review, option B

- [x] From a structured search with counts (option B; you, 14 Dec), not from the reviews alone.
- Kubíček & Šašinka 2011: in Table 1 and, since 17 Dec, in Figure S4 as an open dot (accuracy, not tested).
- Padilla 2017: screened and excluded under R3 (one encoding of a single field). Cited in §4 for color binning only.

#### How to make it systematic (14 Dec)

Three systematic reviews already exist: Hullman et al. 2019 (86 publications, 1987–2018,
372 evaluation paths), Kinkeldey et al. 2014 (44 geospatial user studies), Tennant &
Randall 2025 (scoping review, 40 geospatial studies). Their included studies are a
systematic base.

| | How | Effort | Claim it supports |
|---|---|---|---|
| A. Full PRISMA review | protocol, database search, two-stage screening, second screener, flow diagram | weeks | everything; a review paper of its own |
| **B. Reviews + update** (chosen) | base = included studies of the three reviews, deduplicated; update = papers citing Hullman 2019 (2019–2026, OpenAlex/Semantic Scholar); screen all with R1–R6; report counts | a few days | "of N comparative studies, x used continuous 2D data, y domain-trained participants" |
| C. Citation chaining from our 12 | references and citations, one round | 1–2 days | little more than now; depends on the seeds |

Option B in steps:
1. [x] Included-study lists from the three reviews, deduplicated (17 Dec). Kinkeldey 2017: PDF now in
       `papers/candidates/2d-review/` (751c562), its included studies not yet in the candidate list.
2. [x] Forward search: 267 records citing Hullman 2019 (OpenAlex and Semantic Scholar, 17 Dec); titles and abstracts screened by Claude.
3. [~] Screen full texts with R1–R6: 68 done (21 Dec), 3 open cases (Geshvadi, Clive,
       Zhang 2008), 5 not retrieved. Log: [screening log](../data/literature_2d_screening.csv).
4. [ ] Second screener on a random ~20%, with kappa (same person as the interview second
       coder?), or single screening reported as a limitation.
5. [ ] Code the included studies: data form, participants, data origin, task type.
6. [x] Flow chart in the supplement: Figure S1 (751c562, 18 Dec; redrawn 21 Dec, uncommitted).
       Script: [literature_2d_flow_figure.R](../scripts/literature_2d_flow_figure.R), shared drawing in
       [flow_chart.R](../scripts/flow_chart.R).

Consequences: with 40–70 included studies, Figures S1 and S2 would hardly fit one page as they are
(one row or column per study). They would show counts, and the study list becomes a
supplementary spreadsheet. Table 1 would also show counts instead of citations. Middle path: submit with the current selection labelled "not
systematic"; run B in the revision if reviewers ask.

- [x] Choose: **B** (you, 14 Dec).
- [ ] Read the three reviews yourself first (you, 14 Dec): Hullman 2019, Kinkeldey 2014,
      Tennant & Randall 2025.

#### Other reviews (web search, 14 Dec; not yet read or verified)

Rated and ordered for reading: [uncertainty-reviews.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/uncertainty-reviews.md).

Systematic, with a list of included studies, so usable as an extra base for B:
- [ ] **Kinkeldey, MacEachren, Riveiro & Schiewe 2017**, "Evaluating the effect of visually
      represented geodata uncertainty on decision-making: systematic review, lessons learned,
      and recommendations", CaGIS 44(1), 1–21, doi:10.1080/15230406.2015.1089792. The
      companion of Kinkeldey 2014 (that one: communication; this one: decision-making).
      PDF in `papers/candidates/2d-review/kinkeldey2017evaluating.pdf` (18 Dec).

Surveys of methods, not of user studies (context and background, not a corpus base):
- Potter, Rosen & Johnson 2012, taxonomy by data dimensionality (includes 2D).
- Brodlie, Osorio & Lopes 2012, review of uncertainty in data visualization (already in
  papers/ and refs.bib).
- Bonneau et al. 2014, "Overview and state-of-the-art of uncertainty visualization".
- Kamal et al. 2021, "Recent advances and challenges in uncertainty visualization: a
  survey", J. Visualization.
- Weiskopf 2022, Frontiers in Bioinformatics, doi:10.3389/fbinf.2022.793819 (Stuttgart;
  overview, explicitly not systematic).
- "Maybe, Maybe Not: A Survey on Uncertainty in Visualization", arXiv 2301.07687 (2023).
- Mason, Cook et al., "The Noisy Work of Uncertainty Visualisation Research: A Review",
  arXiv 2411.10482 (preprint; argues that reviews conflate decision support with
  preventing false conclusions; uses choropleth examples).

Heatmaps / 2D scalar fields: **no review of user studies found** (two searches). This
supports message 3. New candidate studies instead (screen with R1–R6):
- [x] Gebauer & Linsen 2019 passed screening and appears in Figures S1 and S2.
- "Colour Blinded by the Noise", arXiv 2608.17976 (2026 preprint): five choropleth methods
  (choropleth, value/variance bivariate, VSUP, overlaid and pixelated sampling). Fails R1
  (not peer-reviewed) unless published.

### Step 3. Choose the message: done, except the last steps of Figures S4 and S5

- [x] Messages chosen (14 Dec).
- [x] S2 column "closest to our Task 1 / 2 / 3": outdated, S2 is gone; Figure S1 marks our task
      types in grey.
- [x] Drop S2 and S3: yes, both (15 Dec).
- [~] **Layout figure** (message 4), Figure S4 in the supplement. Studies from
      [PLAN-juxtaposed-superimposed-uncertainty.md](PLAN-juxtaposed-superimposed-uncertainty.md),
      "Layout tests with uncertainty (in scope)", plus Correll 2018 (you, 14 Dec).
  - Verified (full text, 7 Dec): MacEachren 1998, Viard 2011, Senaratne 2012, Zhao & Berger
    2026; Correll 2018 (S3 audit).
  - [x] Table and ground truth drafted (15 Dec): `data/literature_layout.csv` and
        [table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md).
  - [x] Seven decisions at the end of that file (you, 16 Dec; Zhao & Berger not in the
        figure).
  - [x] Figure drawn, reviewed (you, 16 Dec) and placed in the supplement with caption and
        footnotes 6–10.
  - [x] Task labels (decision 7), ratings moved to Figure S5, committed (17 Dec).
  - [ ] Proofreading, citation in the paper: steps in the daily todo.
  - [x] Checked in the full text (15 Dec): Schneider 2022, Edwards & Nelson 2001,
        Retchless 2016. Seen on 15 Dec: Retchless does have an
        adjacent control (its reference category); Edwards & Nelson tested 80 students from
        geography classes with graduated circles (discrete).
  - [x] Senaratne 2013: dropped (extended abstract only; you, 14 Dec).
  - [x] Wainer: kept as a **marked precedent** with a note (two variables, not uncertainty;
        you, 14 Dec).

### Step 3b. Continuous 2D papers into Figures S1 and S2 (you, 16 Dec): done 17 Dec

Before, only one of the 11 papers in the figures had continuous 2D data like ours (Sanyal). Seven more
were in Table 1:

| Paper | Participants | To watch |
|---|---|---|
| Nadav-Greenberg 2008 | students; forecasters | two experiments, so probably two studies |
| Kubíček & Šašinka 2011 | lay, students | almost only response times, which do not count as "best" in Figure S2 |
| Viard 2011 | students, domain-trained | |
| Senaratne 2012 | domain-trained | no statistical tests; only two of its methods showed the same data |
| Retchless 2016 | lay | 8 combined styles; which rows of Figure S2? |
| Schneider 2022 | lay | lower + upper bound maps, like our CI map |
| Zhao & Berger 2026 | lay | HOP vs samples side by side, a trade-off: HOPs may no longer win every comparison |

- [x] Code task types, N and groups of participants (`literature_studies.csv`), and the
      visualizations with the best ones (`literature_visualizations.csv`), each with a quote:
      [figures-s1-s2.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/figures-s1-s2.md).
- [x] Redraw both figures: 18 papers instead of 11. Both fit on their pages.
- [x] Update the counts: §2.2 (journal.typ:232), captions of Figures S1 and S2, caption of Table 1
      ("the 11 in Figure S1 and ten more" becomes 18 and three), messages 1 and 3 above.
- [x] With R1–R5 (step 1): checked. Senaratne is borderline.
- [x] Codings that are judgments: settled on 17 Dec with filled dots (significant) and open dots (not
      significant or not tested). Reasons for each one: [figures-s1-s2.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/figures-s1-s2.md).
  - Retchless: the pattern "Squares" stands under symbol size. Viard: the map without uncertainty is red.
  - Correll: bivariate map and VSUP are filled, although only groups of designs were tested.
  - Schneider: the bound maps are best for low rates (open dot); they stand under "Intervals".
  - Zhao & Berger: the static ensemble is grey, because seeing a region is self-reported.
  - Evans' "static" map counts as a discrete bivariate map, Blenkinsop's random animation as a HOP (footnote).

### Steps 4, 4b and 5. Tables and evidence figure: closed (15 Dec)

- [x] Redesign of S2 and S3: not needed, both tables are gone.
- [x] Evidence figure: built as Figures S1 and S2. Data form, participants and data origin
      (planned in 4b) are not in them; data form and participants are in Table 1, data origin
      is only coded (archive).
- [x] Synthesis table (task × "tends to win / tends to lose"): dropped; Figure S2 shows the
      winners.

### Step 6. Write the text (me drafts, you edit)

- [x] §2.2 says in one sentence which figure shows performance and which ratings (17 Dec). Findings belong in §§7.1–7.2.
- [x] §2.4 Research Gap: message 3, table and paragraph; section rewritten as one paragraph
      (15 Dec).
- [x] §2.4: "The only study with continuous 2D data tested students" was wrong; replaced (15 Dec).
- [ ] §2.4 is provisional (you, 15 Dec): recheck it and Table 1 after reading more literature
      (step 2), especially the claims about previous controlled studies and the scope of the evidence.
- [x] Discussion 7.1 (:1092): one sentence linking the null result to message 1. Done (15 Dec).
- [x] Discussion 7.2 (:1109): one sentence with the prior examples of message 2. Done (15 Dec).
- [x] Discussion 7.2: Sterzik chose lay participants because "experts often exhibit biases
      towards familiar visualizations" (p007-b002); sentence added (15 Dec). Their own source
      for this is Dasgupta 2018, "Experts' familiarity versus optimality of visualization
      design" (not in papers/).
- [ ] Juxtaposed vs superimposed: places are listed in the daily todo. "Juxtaposed" is named
      in Section 4 (:447); "superimposed" appears only in the Abstract (:72).

### Step 7. Check and commit (me)

- [x] Figures S1 and S2 compiled and committed (1ce45da); caption footnotes (353e1dc).
- [x] Counts of Figure S2 recomputed from the CSV without Wainer (16 Dec): 40 rows, 20 at least once
      best, 5 of 20 studies without a winner, HOPs 3/3. All as stated above.
- [ ] Check every new claim against `papers/` and the wiki.
- [ ] Commit, one change per commit: the text in §7.1 and §7.2 (with the Sterzik sentence); then the
      remaining text. Done and pushed 17 Dec: Figures S1–S5, Table 1, §2.2 and §2.4.

## Status 21 Dec

Full-text screening is done except for three open cases and five reports not retrieved
(Figure S1). Silva 2020 is logged as an earlier report of Srabanti 2022 (you, 21 Dec). §2.2 reports 412 records, 67 read in full, 23 studies from 21 publications, and no
longer mentions pending screening. Gebauer & Linsen, Srabanti, Islam & Brooks, Leitner &
Buttenfield and Ristovski are in Table 1 (29 publications). **All work since cc6933b (18 Dec
18:33) is uncommitted:** screening, flow charts, Leitner coding, Table 1, §2.2, §2.4, supplement,
`refs.bib`, the layout flow chart and four new candidate PDFs. Since then only e07c3d7 (screening,
Figure S1) is committed. The six cited 2D papers now sit in `papers/studies/` and get wiki records
([restructure plan](DONE/DONE-papers-restructure.md), in progress); then every claim and citation of them is
checked against those records.

| | Shows | Carries |
|---|---|---|
| **Figure S1** | 2D flow chart: 412 found → 76 sought → 68 assessed → 21 included + 1 further report (redrawn 21 Dec) | method |
| **Table S2** | rules R1–R6 for the 2D review; 67 read in full, 21 included | method |
| **Figure S2** | task types and N of 23 studies in 21 publications; our task types grey | message 5 |
| **Figure S3** | task performance by visualization; dot counts not recounted since 18 Dec | message 1 |
| **Figure S4** | ratings of the visualizations; dot counts not recounted since 18 Dec | message 2 |
| **Table S5** | rules C1–C5 for the layout comparison | method |
| **Figure S6** | layout flow chart: 56 found → 41 sought → 39 assessed → 13 included (new 18 Dec, redrawn 21 Dec, uncommitted) | method |
| **Figure S7** | juxtaposed vs superimposed, task performance: 42 results (without times) from 12 of the 13 publications, three of them precedents | message 4 |
| **Figure S8** | juxtaposed vs superimposed, ratings: six publications, two of them precedents | messages 2 and 4 |
| **Table 1** (paper, §2.4) | data × participants of 29 publications, including all 21 in Figure S2; our study grey | message 3 |

- Figures S1–S4 and Table S2 are cited in §2.2, Table 1 in §2.4, Table S5 and Figures S7 and S8 in
  Section 4. Figure S6 is cited only in the supplement (Table S5 text).
- Wainer & Francolini: only a precedent in Figure S7, not in Figures S2–S4 or Table 1 (you, 16 and 17 Dec).
- S1: [literature_2d_flow_figure.R](../scripts/literature_2d_flow_figure.R); S6:
  [literature_layout_flow_figure.R](../scripts/literature_layout_flow_figure.R) with
  [literature_layout_candidates.csv](../data/literature_layout_candidates.csv); both draw with
  [flow_chart.R](../scripts/flow_chart.R).
- S2–S4: [literature_2d_screening.csv](../data/literature_2d_screening.csv),
  [literature_2d_outcomes.csv](../data/literature_2d_outcomes.csv),
  [literature_split_figures.R](../scripts/literature_split_figures.R); evidence in
  [figures-s1-s2.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/figures-s1-s2.md).
- Reading aid (local): [2d-papers-overview](2d-papers-overview/2d-papers-overview.pdf), content of 18 Dec;
  rebuild with `bash todo/2d-papers-overview/build-2d-papers-overview.sh`.
- S7: [literature_layout.csv](../data/literature_layout.csv),
  [literature_layout_figure.R](../scripts/literature_layout_figure.R). S8:
  [literature_ratings.csv](../data/literature_ratings.csv),
  [literature_ratings_figure.R](../scripts/literature_ratings_figure.R). Evidence for both in
  [table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md).
- Table 1: [table-1-setting.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1-setting.md). Old tables:
  [tables-s2-s3-archive.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/tables-s2-s3-archive.md), [DONE-tables-s2-s3.md](DONE/DONE-tables-s2-s3.md).

### Candidate PDFs

Since 21 Dec, `papers/candidates/2d-review/` holds only the five PDFs still open or uncited: Clive 2023,
Geshvadi 2025, Kinkeldey 2017, Silva 2020 and Zhang 2008. The 38 excluded ones are in its `excluded/`
folder; the six cited ones (Courteille, Gebauer, Islam, Leitner, Ristovski, Srabanti) moved to
`papers/studies/`. Sources and versions: [2D review README](../The%20Art%20of%20Uncertain%20Topoplots/papers/candidates/2d-review/README.md)
(changed, uncommitted). The first eight (18 Dec) covered Bannister 2021, Daron 2021, Ndlovu 2023,
Lim 2024, Chen (RelMap) 2025, Courteille 2025, Bazzurri 2026 and Miller 2026. Courteille 2025
concerns 263 users comparing soil maps. Screened and added to Figures S2, S4, S8 and Table 1 (2781ca0, 18 Dec). Courteille 2026 is a separate record.
Miller’s 30 trained participants rated nine maps that each showed one statistic.

### To decide (you)

Only open decisions are listed below. The numbers match references elsewhere in the plan.
R1–R6 and the split into separate performance and rating figures are settled (step 1).

#### Before screening and coding

| # | Decision | Recommendation | Your decision |
|---|---|---|---|
| 11 | How much independent screening can we arrange? | Have a second reader screen a random 20% and report agreement and Cohen’s κ. If one reader screens everything alone, report that limitation. | |
| 12 | How should we adapt the [coding axes A1–A6](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/structured-review.md#coding-axes-draft)? | Distinguish continuous and discrete 2D data, use the participant categories from Table 1 and record each performance measure or rating question separately. | |
| 13 | Do maps of probability or risk alone satisfy R3? | Apply the MacEachren 2012 S2 precedent consistently. Resolve Miller 2026 and Lim 2024, then check Cheong 2016 and 2019, Klockow-McClain 2020, Gulacsik 2022, Seipel & Lim 2017 and Matzen 2024 during full-text screening. | **No** (you, 18 Dec): such maps combine value and uncertainty into one number; our study is not about that. R3 reworded in Table S2, no footnote (you: papers that fail are simply removed). Miller and Lim excluded under R3 (18 Dec); the six are checked during full-text screening. |
| 14 | Finish option B before submission or during revision? | Finish the three outstanding priority checks before submission. Decide when to complete the remaining search. | **Finish all 40 before submission** (you, 18 Dec), so §2.2 no longer reports pending screening. Status 21 Dec: §2.2 no longer mentions it; 4 open cases and 5 not retrieved remain. |

#### Manuscript and commits

| # | Decision | Recommendation | Your decision |
|---|---|---|---|
| 1 | Keep the three provisional [Table 1 classifications](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1-setting.md#to-decide)? | Keep MacEachren 1998 under students, Viard 2011 under students and domain-trained, and Senaratne 2012 under domain-trained. MacEachren reports recruitment from the university community only. | |
| 3 | Commit the current additions to §§7.1–7.2, including the Sterzik sentence? | Commit separately. Keep 1D and 3D examples as background and distinguish them from findings of the 2D review. | |

Decisions 2, 4, 5, 6, 7, 8, 9 and 10 were settled on 17 Dec. They cover the commit of Table 1, the label
"nonsystematic", the text of §2.2, open dots for untested or non-significant results, the inclusion rules,
[layout task labels](DONE/DONE-figure-s3-s4-labels.md), the removal of Wainer from
Figures S1 and S2 (b371d2a) and the [second reading of the layout results](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md#new-on-17-december-2026-from-the-second-reading).

### Open screening cases (21 Dec)

Moved on 21 Dec to the [complex cases plan](PLAN-complex-paper-cases.md), with the Table 1 and layout cases:
Geshvadi, Zhang 2008, Clive (R4/R5), 67 or 68 read in full, Ristovski in Table 1. Decided there: Silva 2020
(earlier report), Clive (passes R3).

### What is next, in this order

1. [ ] **Read the reviews** (step 2). Start with [Tennant & Randall 2025](../The%20Art%20of%20Uncertain%20Topoplots/papers/uncertainty-methods/tennant2025human.pdf).
   Record each review’s search, criteria and list of included studies.
2. [?] **Set up screening and coding.** Decide on independent screening (11) and the coding axes
   A1–A6 (12). The log is `data/literature_2d_screening.csv`.
3. [~] **Complete the candidate list.** The Kinkeldey 2017 PDF is here (18 Dec): add its
   included studies and deduplicate against the [existing records](../data/literature_2d_candidates.csv).
4. [~] **Screen the remaining papers.** 68 of 76 done (21 Dec). Left: three
   [open cases](#open-screening-cases-21-dec) (Geshvadi, Clive, Zhang 2008). Not retrieved:
   Schweizer 1992, Drecki 2002, Kardos 2003, Gerharz 2009, Wray 2007. Şalap-Ayça 2021 and Leitner &
   Buttenfield 2000 were read (Leitner included and coded).
5. [ ] **Code any further eligible studies** and update Figures S1–S4, Table S2 and §2.2. Then recount
   messages 1 and 2 (V2) from Figures S3 and S4.
6. [ ] **Recheck Table 1 and §2.4.** Table 1 now has 29 publications, all 21 of Figure S2 among
   them (21 Dec). Still open: Ristovski's coding (open case) and the
   [provisional classifications](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1-setting.md#to-decide).
   Update V2 and §§7.1–7.2 when the selection changes.
7. [~] **Finish the layout comparison.** See [PLAN-juxtaposed-superimposed-uncertainty.md](PLAN-juxtaposed-superimposed-uncertainty.md):
   Peña-Araya 2020 excluded under C3 (you, 21 Dec); with Ristovski the counts in Section 4 need a look (message 4).
8. [?] **Commit the Discussion changes** (3), and the uncommitted work of 18–21 Dec, one change per commit.

### Completed 15–21 Dec

Done 18 Dec: Gebauer, Srabanti, Islam & Brooks and Courteille added (f2c8534, 2781ca0); full-text
screening of 64 publications, flow chart, 44 candidate PDFs (751c562); Ristovski coded (b3b9b91);
§2.2 search and screening, layouts defined in Section 4 (7a1cf2f). Layout flow chart drawn (uncommitted).
Done 21 Dec: Calvo, Korporaal, Deitrick 2007 and 2012 and Wittenbrink decided; Leitner coded; both flow
charts redrawn; overview moved to `todo/2d-papers-overview/`; screening and Figure S1 committed (e07c3d7).
Later: Silva logged as a further report; Zhang 2008 downloaded; Clive passes R3; excluded PDFs moved to
`excluded/`; difficult-cases PDF; `papers/` restructured into topic folders; wiki records for the six cited
2D papers started. Uncommitted.

Done 15 Dec: Figures S1 and S2, Table 1 and §2.4 (af09b17, later corrected), text for
messages 1 and 2, Sterzik sentence, caption footnotes, Table 1 with 20 papers.
Done 16 Dec: Table 1 with 21 papers, Figure S4 in the supplement, Figures S1 and S2 without Wainer.
Done 17 Dec: seven papers added to Figures S1 and S2, Figure S4 with task performance only and new
labels, Figure S5. Later that day: Figure S2 split into S2 and S3, Tables S2 and S3, Table 1 with 23 papers,
shorter captions with dot symbols. The later additions are reflected in the current status above.

## Decisions so far

- 14 Dec: messages 1, 2, 3 and 5 yes; message 4 as a separate supplement table. Participants
  coded lay · students · domain-trained (not "experts").
- 14 Dec: the message comes first, then criteria and search. 1D/2D is coded, not filtered
  (draft C3 dropped), because filtering would hide the gap.
- 15 Dec: both tables removed and archived. Figure split in two and approved.
- 15 Dec: Sterzik's six experts are their own study (S4). The VSUP row stays white.
- 15 Dec: wins/studies column added to Figure S2.
- 15 Dec: message 3 is a table with citations in the paper, not a figure (the draft figure was
  deleted); short caption with one message.
- 15 Dec: "participants", not "readers"; "domain-trained" = trained in the field of the data.
- 15 Dec: §2.4 is one short paragraph without fillers; fine for now, may change with more reading.
- 16 Dec: Wainer & Francolini only as a precedent (Figure S4), not in Figures S1 and S2.
- 16 Dec: Figure S4 shows no response times and no preferences; Zhao & Berger is not in it.
- 17 Dec: Figure S4 is only for task performance. Opinions of the map are in Figure S5. Dropped from
  both: ratings of the data (clusters, reliability), confidence, Olson's map with an explanatory note.
- 17 Dec: R1–R6 approved. R6 limits the review figures to continuous and discrete 2D data. Split Figure S2
  into separate figures for task performance and subjective ratings of the visualization.
- 17 Dec: only significant wins count in the sums, in all figures. Open dots are shown but not counted.
- 17 Dec: response time is not shown in any figure. Padilla 2017 is not in Table 1.
- 17 Dec: bivariate maps are split into "discrete" and "continuous". Bound maps stand under "Intervals".
- 17 Dec: Blenkinsop’s random animation counts as a HOP. The original 1/3 changed to 2/4 with Srabanti.
