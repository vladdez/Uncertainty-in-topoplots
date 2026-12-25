# Reviews of uncertainty visualization

> **Not verified.** Reviews marked "web" were found by web search; only the abstract or a search snippet was seen. Do not cite from this file: read the paper first.

Started 14 December 2026. These reviews are the starting point for a structured review of user studies; its rules are in [structured-review.md](structured-review.md).

Status (updated 22 Dec 2026):

- **PDF + wiki**: the PDF is in `papers/`, and the wiki has its text (in `raw/`, with a summary),
  so it can be searched and quoted with page links.
- **PDF only**: the PDF is in `papers/`, but the wiki has no text of it; read and quote it from
  the PDF itself.
- **web**: not downloaded; found by web search on 14 Dec, only the abstract or a search
  snippet seen, **not verified**.

"Studies screened": the review's list of studies is in the
[candidate list](../../../data/literature_2d_candidates.csv) of the 2D review (§2.2: four
reviews, 426 records). "New": in none of the other three reviews.

## Scoring

Three criteria, 0–3 points each; total out of 9.

- **Recency (R)**: 2023 or later = 3 · 2019–2022 = 2 · 2014–2018 = 1 · before 2014 = 0.
- **Fit with our problem (F)**: user studies comparing uncertainty designs on maps or 2D
  fields = 3 · user studies of uncertainty visualization in general = 2 · methods survey
  that covers 2D/scalar fields or a neighbouring domain = 1 · neither = 0.
- **Use as a corpus for B (B)**: systematic, with a list of included studies = 3 · a
  partial or non-systematic list of evaluations = 2 · cites studies only in passing = 1 ·
  no evaluated studies = 0.

## Ranking

| # | Review | Year | Kind | R | F | B | Total | Status | Studies screened | Use |
|---|---|---|---|:-:|:-:|:-:|:-:|---|---|---|
| 1 | Tennant & Randall, "Human Performance and Perception of Uncertainty Visualizations in Geospatial Applications: A Scoping Review", IEEE TVCG 31(10) | 2025 | scoping review, 40 human-participant studies | 3 | 3 | 3 | **9** | PDF + wiki | 40 studies | corpus base; performance vs preference (message 2) |
| 2 | Kinkeldey, MacEachren & Schiewe, "How to Assess Visual Communication of Uncertainty? A Systematic Review of Geospatial Uncertainty Visualisation User Studies", Cartographic J. | 2014 | systematic review, 44 user studies | 1 | 3 | 3 | **7** | PDF + wiki | 34 studies | corpus base; task typology (messages 1, 5) |
| 3 | Kinkeldey, MacEachren, Riveiro & Schiewe, "Evaluating the effect of visually represented geodata uncertainty on decision-making: systematic review, lessons learned, and recommendations", CaGIS 44(1), doi:10.1080/15230406.2015.1089792 | 2017 (online 2015) | systematic review, decision-making | 1 | 3 | 3 | **7** | PDF only | 34 publications (13 new) | corpus base; decision tasks, close to our Task 2; layout and task categories read 22 Dec ([structured-review.md](structured-review.md)) |
| 4 | Hullman, Qiao, Correll, Kale & Kay, "In Pursuit of Error: A Survey of Uncertainty Visualization Evaluation", IEEE TVCG 25(1) | 2019 | systematic survey, 86 publications (1987–2018), 372 evaluation paths | 2 | 2 | 3 | **7** | PDF + wiki | 86 publications | corpus base (all domains, mostly 1D); evaluation methods (message 5) |
| 5 | Mason, Cook et al., "The Noisy Work of Uncertainty Visualisation Research: A Review", arXiv 2411.10482 (v4 2026) | 2024–2026 | conceptual review, preprint | 3 | 1 | 1 | 5 | web | — | argument: reviews mix "support decisions" with "prevent false conclusions"; choropleth examples |
| 6 | "Maybe, Maybe Not: A Survey on Uncertainty in Visualization", arXiv 2301.07687 | 2023 | methods survey, preprint | 3 | 1 | 1 | 5 | web; authors not checked | — | background only |
| 7 | Gillmann, Saur, Wischgoll & Scheuermann, "Uncertainty-aware Visualization in Medical Imaging: A Survey", EuroVis STAR | 2021 | methods survey, medical imaging | 2 | 1 | 1 | 4 | PDF + wiki | — | closest domain to EEG; background, not a corpus |
| 8 | Kamal et al., "Recent advances and challenges in uncertainty visualization: a survey", J. Visualization, doi:10.1007/s12650-021-00755-1 | 2021 | methods survey | 2 | 1 | 1 | 4 | web; content not seen | — | background only |
| 9 | Weiskopf, "Uncertainty Visualization: Concepts, Methods, and Applications in Biological Data Visualization", Frontiers in Bioinformatics, doi:10.3389/fbinf.2022.793819 | 2022 | overview, says it is not systematic | 2 | 1 | 0 | 3 | web (open access) | — | concepts; Stuttgart |
| 10 | Bonneau et al., "Overview and State-of-the-Art of Uncertainty Visualization" | 2014 | methods survey, scientific visualization | 1 | 1 | 0 | 2 | web | — | scalar-field methods, background |
| 11 | Potter, Rosen & Johnson, "From Quantification to Visualization: A Taxonomy of Uncertainty Visualization Approaches" | 2012 | taxonomy by data dimensionality | 0 | 1 | 0 | 1 | web | — | data-form categories (1D/2D/3D) for the figure |
| 12 | Brodlie, Osorio & Lopes, "A Review of Uncertainty in Data Visualization" | 2012 | methods review | 0 | 1 | 0 | 1 | PDF + wiki, in refs.bib | — | already cited; background |

Ties are ordered by Fit, then Recency.

## Reading order

1. **Tennant & Randall 2025**: the most recent, closest to our problem, systematic.
2. **Kinkeldey 2017** (PDF obtained) and **Kinkeldey 2014**. Read both together;
   their corpora overlap with each other and with Tennant.
3. **Hullman 2019**: the widest corpus (all domains, up to 2018), and the source for the
   evaluation methods (message 5). Its studies are mostly 1D, which is itself message 3.
4. Only if time: Mason et al. (argument), Gillmann (medical domain).
   The rest are methods surveys, not evaluations; skip them for the structured review.

Status 22 Dec: the study lists of 1–4 are screened (2D review); the reading itself is still open
(2D review plan, §3). While reading 1–4, note for each: the search (databases, years, terms), the inclusion
criteria (compare with R1–R5), and where the list of included studies is (table,
appendix, supplement).

## Gaps

- **Heatmaps / 2D scalar fields: no review of user studies found** (two web searches,
  14 Dec). Evidence for message 3. The closest are geospatial (rows 1–3), which are mostly
  choropleth and point maps, not smooth fields.
- **Expert or domain-trained readers**: no review focused on them found.
- Covered years: Hullman 1987–2018 ([p. 1](../raw/hullman2019pursuit.md#page-001)); Kinkeldey 2014
  from the early 1990s ([p. 3](../raw/kinkeldey2014assess.md#page-003)); Tennant searched
  November 2021 to June 2022, updated January 2024 ([p. 2](../raw/tennant2025human.md#page-002)).
  Filled on 17 Dec by a forward search (267 records citing Hullman 2019) and a search of the
  last 5 years (5 records).

## Candidate studies found on the way

| Study | Year | What | Decision (R1–R6, [screening log](../../../data/literature_2d_screening.csv)) |
|---|---|---|---|
| Gebauer & Linsen, "Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles", EuroVis TrustVis | 2019 | 2D scalar-field ensembles; colored height fields and 2D glyphs; user experiments | included: TrustVis 2019 was peer-reviewed (R1 met) |
| "Colour Blinded by the Noise", arXiv 2608.17976 | 2026 | five choropleth methods: choropleth, value/variance bivariate, VSUP, overlaid and pixelated sampling | excluded, R1 (preprint); check again before submission |
| Zhao & Berger, IEEE TVCG 32(1) | 2026 | 2D scalar fields: small multiples vs HOP | included |

## Sources

- [Hullman et al. 2019](https://idl.uw.edu/papers/uncertainty-eval-survey)
- [Kinkeldey et al. 2014 (HCU)](https://repos.hcu-hamburg.de/bitstream/hcu/758/1/How%20to%20Assess%20Visual%20Communication%20of%20Uncertainty%20A%20Systematic%20Review%20of%20Geospatial%20Uncertainty%20Visualisation%20User%20Studies.pdf)
- [Kinkeldey et al. 2017 (HAW Hamburg)](https://reposit.haw-hamburg.de/handle/20.500.12738/13450)
- [Mason et al., arXiv 2411.10482](https://arxiv.org/abs/2411.10482)
- [Maybe, Maybe Not, arXiv 2301.07687](https://arxiv.org/pdf/2301.07687)
- [Kamal et al. 2021](https://unpaywall.org/10.1007%2FS12650-021-00755-1)
- [Weiskopf 2022](https://www.frontiersin.org/articles/10.3389/fbinf.2022.793819/full)
- [Bonneau et al. 2014](https://sdm.lbl.gov/sdav/images/publications/Bon2014a/Overview-Uncertainty-Visualization-2015.pdf)
- [Potter et al. 2012](https://www.sci.utah.edu/~kpotter/publications/potter-2012-FQTV.pdf)
- [Gebauer & Linsen 2019](https://diglib.eg.org/handle/10.2312/trvis20191184)
- [Colour Blinded by the Noise](https://arxiv.org/pdf/2608.17976)
