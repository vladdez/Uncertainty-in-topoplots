---
title: "Manuscript citation audit"
subtitle: "What the cited sources do not fully support, open findings first"
---

::: {.callout-note}
## Scope and method (17 November 2026)

Every citation-bearing sentence and table cell in `journal.typ` (Introduction through
Conclusion, including Table 1) and in supplement Tables S2 and S3 was checked against the
archived sources, following `llm-wiki/AGENTS.md`: catalog → evidence record → raw passage,
and the archived PDF wherever numbers, tables, figures or garbled extraction mattered.
Bibliography integrity (missing/unused keys, metadata vs. PDF) was checked for both files.
Earlier audits were re-checked against the current text: journal Table 1
(`claim-audits/table-1.md`), Table S2 (`claim-audits/table-2.md`) and
[Table S3](table-s3-literature-audit.md).

The three high-severity manuscript findings and the two high-severity Sanyal findings
below were re-verified directly against the PDFs (Mikheev Fig. 6, Petek Table 3,
Sanyal Table 1). Verdicts are conservative; where the archive is silent, the item is
marked *Not verifiable* rather than filled in.
:::

## Overview

27 findings are open: 17 citation claims and 10 bibliography entries. Fixed findings are on [Fixed citations](fixed-citations.md). The column *Paper text now* compares each quoted claim with the current `journal.typ` and `supplement.typ`: where the text has changed since the audit (17 Nov 2026), the finding may already be resolved.

| Verdict | What it means | Audited | Fixed | Open |
|---|---|---|---|---|
| Not supported | The source does not say this. | 6 | 6 | 0 |
| Misattributed | The claim may be right, but the cited source does not say it. | 1 | 1 | 0 |
| Overstated | The source says less than the claim. | 5 | 4 | [1](#overstated) |
| Not verifiable | No archived source to check against. | 4 | 2 | [2](#not-verifiable) |
| Supported – needs qualification | Right in substance, but scope, wording or a detail differs from the source. | 34 | 20 | [14](#needs-qualification) |
| Bibliography | Wrong or unverifiable entry in `refs.bib`. | 18 | 8 | [10](#bibliography) |
| Supported | The source says this. | 71 | — | [—](#supported) |

: {.findings-table}

## Open findings

### Overstated (1) {#overstated}

The source says less than the claim.

| ID | Part | Key(s) | Claim | Evidence | Proposed fix | Paper text now |
|---|---|---|---|---|---|---|
| B9 | Methods–Conclusion | strode2019operationalizing | "following the broader warning that blue--violet mixtures in bivariate maps can be difficult to distinguish" | [`raw/strode2019operationalizing.md#p002-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p002-b001): Strode et al. say *their Figure 1 overlay scheme* (education × income) "produces ambiguous mixtures across the blue-to-violet range that are difficult to distinguish visually". It is a specific example, not a general warning. | "…following Strode et al.'s observation that the overlay scheme in their Figure 1 produced ambiguous blue-to-violet mixtures that were difficult to distinguish @strode2019operationalizing." | **Changed since the audit: re-check** |

: {.findings-table}

### Not verifiable: source not archived (2) {#not-verifiable}

No archived source to check against.

| ID | Part | Key(s) | Claim | Evidence | Proposed fix | Paper text now |
|---|---|---|---|---|---|---|
| B18 | Methods–Conclusion | openai2026gpt56sol | "assisted by OpenAI's GPT-5.6 Sol model (`gpt-5.6-sol`)" | No archived copy of the model documentation page. | Archive the model documentation page (or a dated snapshot) and report the access date and model snapshot/version used. | **Changed since the audit: re-check** |
| B19 | Methods–Conclusion | openai2026codex | "via Codex" | No archive. The bib URL `…/api/docs/guides/code-generation` ("Code Generation: Codex") is a generic API guide and may not document the Codex agent/CLI actually used. | Cite the documentation of the Codex product or version actually used, with an access date, and archive it. | Not checked |

: {.findings-table}

### Supported – needs qualification (14) {#needs-qualification}

Right in substance, but scope, wording or a detail differs from the source.

| ID | Part | Key(s) | Claim | Evidence | Proposed fix | Paper text now |
|---|---|---|---|---|---|---|
| A3 | Intro, Related Work | gerslova2026diegr | "Although there are some software solutions for representation of uncertaint in EEG visualization" | [`raw/gerslova2026diegr.md#p041-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gerslova2026diegr.md#p041-b003), `#p042-b004` | This is a sentence fragment with a typo, and it cites "solutions" (plural) to one package. Suggested: "Some EEG software already offers basic options, for example the R package diegr, which plots lower-bound, mean and upper-bound scalp maps side by side @gerslova2026diegr, but no established visual convention exists." (Optionally also cite @pernet2011limo.) | Unchanged |
| A8 | Intro, Related Work | allen2012data | "Only about 20% of visualisations with three features represented uncertainty" | [`raw/allen2012data.md#p001-b007`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/allen2012data.md#p001-b007); Fig. 1B, PDF p. 3 | "Only 20% of audited 3D graphics (three data variables) portrayed uncertainty." (This is the earlier audit's recommendation and is still not applied.) | **Changed since the audit: re-check** |
| A11 | Intro, Related Work | yanai2021current | "numerical estimates for only 42% of relevant uncertainty sources on average; 54% … fewer than half" | [`raw/yanai2021current.md#p011-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/yanai2021current.md#p011-b002) (54% "quantified fewer than half of the uncertainty sources that we judged applicable; uncertainty scores averaged 42%"); `#p004-b002` (score = reported ÷ relevant sources) | "Papers reported (quantified) on average 42% of the uncertainty sources the reviewers judged applicable; 54% reported fewer than half." The source says "reported/quantified", not "numerical estimates", and "relevant" means judged applicable by the reviewers' coding. | Unchanged |
| A16 | Intro, Related Work | petek2026general | "Software comparison: 5 visualization tools … 18 example uncertainty visualization" | [`raw/petek2026general.md#p018-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/petek2026general.md#p018-b002) (Table 3: five tools; 18 rows are the authors' bootplot examples from their Section 5; PGoG excluded) | "Software comparison: 5 tools (Matplotlib, ggplot2, ggdist, Seaborn, ggdibbler) on the 18 example uncertainty visualizations from the authors' own method showcase." The 18 examples were chosen to demonstrate bootplot, which may favour it; also fixes the grammar of "visualization". | Unchanged |
| A18 | Intro, Related Work | petek2026general | "for 13 of these examples, all five tools required users to quantify uncertainty themselves and implement its visual encoding … (their Table 3)" | [`raw/petek2026general.md#p018-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/petek2026general.md#p018-b002); `#p018-b003` (authors: "these tools support only a limited set of uncertainty visualizations") | The count is correct. Add a scope note: "…across 18 example visualizations drawn from the authors' own method demonstration". The lead sentence ("one practical reason") is the manuscript's own inference, hedged with "may"; that is acceptable. | Unchanged |
| A23 | Intro, Related Work | maceachren1992visualizing; kinkeldey2014assess | approaches add uncertainty "to the original map, … in separate maps, or showing possible outcomes through animation" | [`raw/maceachren1992visualizing.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren1992visualizing.md#p006-b002) (map pairs; sequential presentation/toggling; bivariate maps); [`raw/kinkeldey2014assess.md#p012-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kinkeldey2014assess.md#p012-b001) (coincident/adjacent; static/dynamic = animation and/or toggling). Animating *possible realisations* is described by Brodlie: [`raw/brodlie2012review.md#p008-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/brodlie2012review.md#p008-b002) | "…adding uncertainty to the original map, displaying it in separate maps, or alternating or animating views over time, for example animating possible realisations @maceachren1992visualizing @kinkeldey2014assess @brodlie2012review." | Unchanged |
| A29 | Intro, Related Work | maceachren1992visualizing | MacEachren "proposed … hue representing the data and colour saturation indicating uncertainty" | [`raw/maceachren1992visualizing.md#p007-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren1992visualizing.md#p007-b002) (saturation "might be used … on maps in which different hues are used to represent the data values (e.g., on a land cover map)"); `#p004-b003` (for numerical data, size and value recommended) | "MacEachren later suggested that a single map could combine data and their uncertainty, for example with hue for data categories (e.g., land cover) and colour saturation for uncertainty @maceachren1992visualizing." (The hue example is categorical, so it does not transfer directly to a diverging voltage scale.) | **Changed since the audit: re-check** |
| A31 | Intro, Related Work | gerslova2026diegr | bounds "shown as separate maps alongside the estimate … may represent confidence intervals or 1 +- standard error" | [`raw/gerslova2026diegr.md#p042-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gerslova2026diegr.md#p042-b004) (three panels: CI lower, mean, CI upper); `#p019-b010` (bounds are CIs from a t approximation, bootstrap percentiles or the jackknife) | Keep the diegr sentence. Make clear that the "±1 SE" option is the authors' own generalisation, not diegr's, and write ± rather than `+-` (which Typst markup prints literally). Example: "…the bounds may represent confidence-interval limits (as in diegr) or, more generally, the estimate ± 1 standard error." | **Changed since the audit: re-check** |
| A34 | Intro, Related Work | hullman2015hypothetical; kale2019hypothetical | "most favourable results for HOPs came from one-dimensional scalar or temporal domains" | [`raw/hullman2015hypothetical.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p001-b004) (gains were on 2- and 3-variable judgments); [`raw/kale2019hypothetical.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kale2019hypothetical.md#p001-b004) (time-series trend inference) | "…came from non-spatial displays of scalar quantities or time series, including judgments about the ordering of two or three quantities and trend discrimination…". "One-dimensional" misdescribes the multi-quantity tasks where HOPs did best. | **Changed since the audit: re-check** |
| B1 | Methods–Conclusion | gwdgVoiceAI | "transcribed using Voice AI, the speech-to-text service provided through the Academic Cloud/GWDG" | [`raw/gwdgVoiceAI.md#p005-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gwdgVoiceAI.md#p005-b003) (Voice-AI is a KISSKI/GWDG transcription and captioning service running Whisper large-v3 on GWDG HPC); `#p004-b003` (in this newsletter, "Academic Cloud" appears only in the Moodle article). The archived source is GWDG-Nachrichten 07/2024 (PDF p. 1). The bib URL (docs.hpc.gwdg.de) is not archived. | "Audio recordings were transcribed using Voice-AI, GWDG's Whisper-based (large-v3) speech-to-text service @gwdgVoiceAI." Also state the transcription period, and whether transcripts were manually checked or corrected. Either cite the archived 07/2024 newsletter article or archive the documentation page the bib entry points to. | Unchanged |
| B6 | Methods–Conclusion | strode2019operationalizing, teuling2011bivariate | "adapts the corners model … using the TeulingFig3 four-corner, two-dimensional color legend" | [`raw/teuling2011bivariate.md#p003-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/teuling2011bivariate.md#p003-b003) (bivariate *diverging* colour scheme in Fig. 3), `#p005-b003` (Fig. 4c: two-step construction with a whitening kernel). "TeulingFig3" is Bernard et al.'s label, and they implemented it "as described, not as shown in the paper": [`raw/bernard2015colormaps.md#p006-b010`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/bernard2015colormaps.md#p006-b010). | "…using the four-corner bivariate diverging legend of Teuling et al. (their Fig. 3/4c; labelled TeulingFig3 by Bernard et al. @bernard2015colormaps) @teuling2011bivariate." Note that Teuling's legend was designed for two signed (diverging) variables, whereas SE is non-negative. | **Changed since the audit: re-check** |
| B13 | Methods–Conclusion | engel2013confidence | "Engel and Burton proposed an analogous three-map representation showing an estimated activation map together with its lower and upper confidence bounds" | [`raw/engel2013confidence.md#p003-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/engel2013confidence.md#p003-b002), `#p003-b003` (Method 1, Fig. 2: a *conventional thresholded* activation map plus maps of the lower and upper bounds of the voxelwise **99 %** CI). The paper presents three CI methods (`#p002-b003`). | "…proposed displaying a conventional activation map alongside maps of the lower and upper bounds of voxelwise 99% confidence intervals (their Method 1) @engel2013confidence." | **Changed since the audit: re-check** |
| B16 | Methods–Conclusion | kappenman2021erp | "three characteristic ERP topographic patterns: mismatch negativity (MMN), P3, and N170" | [`raw/kappenman2021erp.md#p001-b006`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kappenman2021erp.md#p001-b006) (ERP CORE: seven components including N170, MMN, P3); topographic maps are only in Supplementary Fig. S2, which is not archived (`#p006-b002`). | State whether the pattern pools were derived from ERP CORE data. If so: "…derived from the grand-average topographies of the ERP CORE dataset @kappenman2021erp." If not, cite it only for the component definitions. | Unchanged |
| B22 | Methods–Conclusion | sedlmair2012design | "premature design commitment (PF-20) … by conducting formative interviews" | [`raw/sedlmair2012design.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sedlmair2012design.md#p006-b002): PF-20 is "consider too few solutions and … prematurely commit"; it is avoided by a "broad consideration space", not by interviews. | "…and premature design commitment (PF-20) by comparing six alternative uncertainty encodings rather than committing to a single design." | **Changed since the audit: re-check** |

: {.findings-table}

### Bibliography (10) {#bibliography}

Some are notes rather than errors, for example a key typo that still prints correctly.

| ID | Key | Problem | Evidence (PDF page / bib field) | Proposed fix |
|---|---|---|---|---|
| BB4 | hullman2020why | The archived copy is arXiv:1908.01697v1 (5 Aug 2019) with a placeholder IEEE header. TVCG 26(1):130–139 and DOI 10.1109/TVCG.2019.2934287 can't be confirmed from the archive. Author and title match. | [`papers/hullman2020why.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/hullman2020why.pdf) p. 1 | Archive the TVCG version, or accept that venue/pages are unverified. |
| BB5 | petek2026general | The archived copy is arXiv:2508.00937v4 (1 Jul 2026). Its IEEE DOI line (10.1109/TVCG.2026.3704459) matches the bib, but vol. 32 no. 9 pp. 7819–7833 can't be checked. Authors and title match. | [`papers/petek2026general.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/petek2026general.pdf) p. 1 | Archive the published version or verify vol./pages. |
| BB6 | kay2024ggdist | The archived copy is a preprint with a placeholder IEEE header ("Manuscript received xx xxx. 201x"), so TVCG 30(1):414–424 and the DOI can't be checked. Author and title match. | [`papers/kay2024ggdist.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/kay2024ggdist.pdf) p. 1 | Archive the published version. |
| BB7 | bernard2015colormaps | The archived copy is an author LaTeX version with no venue line; SPIE VDA 2015, vol. 9397, 93970M, and DOI 10.1117/12.2079841 can't be checked. All six authors and the title match. | [`papers/bernard2015colormaps.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/bernard2015colormaps.pdf) p. 1 (pdfinfo: pdfTeX, created 2015-03-04) | Archive the SPIE version or accept the risk. |
| BB8 | brodlie2012review | The archived copy is a White Rose author version; pages 81–109 and the DOI can't be checked. Authors, title and book title match. | [`papers/brodlie2012review.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/brodlie2012review.pdf) p. 1 | None required; optionally archive the publisher version. |
| BB11 | gerslova2026diegr | Metadata match: package `diegr` v0.3.1, dated August 21, 2026, author Zdeňka Geršlová. The bib URL is the pkgdown `plot_topo_mean` page, whereas the archived file is the CRAN reference manual. | [`papers/gerslova2026diegr.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/gerslova2026diegr.pdf) p. 1 | Optional: add the CRAN URL or note that the manual is the archived source. |
| BB12 | `@preview` (both files, line 1) | Not a citation: part of `#import "@preview/ieee-vgtc:0.0.4": journal`, i.e. the Typst Universe package namespace for the IEEE VGTC template. | `journal.typ:1`, `supplement.typ:1` | No action. |
| BB13 | allen2012data (`journal.typ:86`) | Written as `@allen2012data:` with a trailing colon. Typst resolves it correctly: journal.pdf shows "reflected by [1]: they reviewed…". | `pdftotext journal.pdf` line 15 | No action (cosmetic only). |
| BB14 | blenkinsop200alternative (uncited) | Key typo ("200" instead of "2000"). Bib year 2000 is consistent. | `refs.bib:231` | Rename to `blenkinsop2000alternative` if it gets cited, and rename the PDF to match. |
| BB15 | gelman2020regression (uncited) | Key says 2020; bib `year = {2021}` matches the archived copyright page ("First published 2021", DOI 10.1017/9781139161879). Metadata is consistent; only the key is misleading. | [`handbooks/gelman2020regression.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/handbooks/gelman2020regression.pdf) copyright page | Optional key rename; no metadata change. |

: {.findings-table}

## Fixed

41 findings, each with its problem and fix on [Fixed citations](fixed-citations.md): [A2](fixed-citations.md#a2), [A4](fixed-citations.md#a4), [A17](fixed-citations.md#a17), [A36](fixed-citations.md#a36), [A41](fixed-citations.md#a41), [B5](fixed-citations.md#b5), [B7](fixed-citations.md#b7), [B8](fixed-citations.md#b8), [BB1](fixed-citations.md#bb-metadata), [BB2](fixed-citations.md#bb-metadata), [BB3](fixed-citations.md#bb-sources), [BB9](fixed-citations.md#bb-metadata), [BB10](fixed-citations.md#bb-metadata), [BB16](fixed-citations.md#bb-sources), [BB17](fixed-citations.md#bb-sources), [BB18](fixed-citations.md#bb-sources), [C2](fixed-citations.md#c2), [C3](fixed-citations.md#c3), [C7](fixed-citations.md#c7), [C10](fixed-citations.md#c10), [C12](fixed-citations.md#c12), [C17](fixed-citations.md#c17), [C19](fixed-citations.md#c19), [C21](fixed-citations.md#c21), [C22](fixed-citations.md#c22), [C24](fixed-citations.md#c24), [C26](fixed-citations.md#c26), [C27](fixed-citations.md#c27), [C28](fixed-citations.md#c28), [C29](fixed-citations.md#c29), [C31](fixed-citations.md#c31), [C32](fixed-citations.md#c32), [C35](fixed-citations.md#c35), [C37](fixed-citations.md#c37), [C40](fixed-citations.md#c40), [C41](fixed-citations.md#c41), [C43](fixed-citations.md#c43), [C45](fixed-citations.md#c45), [C48](fixed-citations.md#c48), [C50](fixed-citations.md#c50), [C51](fixed-citations.md#c51).

## Supported claims (71) {#supported}

::: {.callout-note collapse="true"}
## Show the 71 supported claims

| ID | Part | Key(s) / study | Claim | Evidence | Note |
|---|---|---|---|---|---|
| A1 | Intro, Related Work | wilke2019fundamentals | "error bars and confidence bands provide relatively direct ways to communicate uncertainty" for individual estimates and curves | [`raw/wilke2019fundamentals.md#p060-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/wilke2019fundamentals.md#p060-b002) (error bars); `#p061-b001` ("For smooth line graphs, the equivalent of an error bar is a confidence band") | — |
| A5 | Intro, Related Work | boukhelifa2009uncertainty | "persistent divide between the recognized importance of uncertainty … and its limited adoption in practice" | [`raw/boukhelifa2009uncertainty.md#p001-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/boukhelifa2009uncertainty.md#p001-b003) ("a gulf between the rhetoric … and the practice of visualization in which uncertainty is rarely seen") | — (an opinion/case-study paper, not an audit; "describe" is appropriately worded) |
| A6 | Intro, Related Work | hullman2020why | "authors generally acknowledged the value … direct uncertainty depiction was routinely omitted" | [`raw/hullman2020why.md#p001-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2020why.md#p001-b002) (90 surveyed authors + 13 interviews; "contradiction … between authors' acknowledgment of the value of depicting uncertainty and the norm of omitting direct depiction") | — (optionally "survey and interviews") |
| A7 | Intro, Related Work | allen2012data | "Publication audit: 288 articles; 1,451 figures" | [`raw/allen2012data.md#p001-b007`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/allen2012data.md#p001-b007) | — |
| A9 | Intro, Related Work | allen2012data | "three-dimensional graphics represent three data variables … flat figure using two axes and colour" | Fig. 1A, PDF p. 3 (3D example is a flat heat map: two independent-variable axes and a colour-coded dependent variable) | — |
| A10 | Intro, Related Work | yanai2021current | "Publication audit: 132 articles" | [`raw/yanai2021current.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/yanai2021current.md#p001-b004) (132 papers published in 2019, randomly selected from 100 journals) | — |
| A12 | Intro, Related Work | mikheev2024art | "Practitioner survey: 157 M/EEG practitioners who had published a paper with an ERP plot" | [`raw/mikheev2024art.md#p012-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/mikheev2024art.md#p012-b004) ("all respondents who had previously published an ERP plot (n=157)") | — (optional: "157 of 213 respondents") |
| A13 | Intro, Related Work | mikheev2024art | "Among the 157 … 40% reported not including error bars" | [`raw/mikheev2024art.md#p012-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/mikheev2024art.md#p012-b004); Fig. 11 caption `#p013-b002` (N = 157) | — (self-report; error bars are only one possible encoding) |
| A14 | Intro, Related Work | jain2026communicating | "Publication audit: 66 articles containing maps of climate-related infectious diseases in the Asia-Pacific region" | [`raw/jain2026communicating.md#p001-b005`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/jain2026communicating.md#p001-b005) (66 manuscripts, ≥1 map, climate-sensitive human disease, Asia-Pacific) | — |
| A15 | Intro, Related Work | jain2026communicating | "Only 3 of 66 (4.5%) visually integrated uncertainty …; 26 (39%) did not report uncertainty at all" | [`raw/jain2026communicating.md#p010-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/jain2026communicating.md#p010-b002) (3/66); `#p009-b002` (n = 26, 39%) | — (4.5% is the rounded value of 3/66) |
| A19 | Intro, Related Work | kay2024ggdist | GoG support "largely limited to … error bars, uncertainty bands, and density plots"; many techniques "difficult to construct" | [`raw/kay2024ggdist.md#p001-b007`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kay2024ggdist.md#p001-b007) (abstract); `#p001-b008` ("typically provide versions of error bars …, uncertainty bands …, boxplots, and density plots"; alternatives "painful" to build) | — |
| A20 | Intro, Related Work | koo2018geovisualizing | "lack of uncertainty-visualization tools in standard GIS … implement … as an ArcGIS extension" | [`raw/koo2018geovisualizing.md#p001-b007`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/koo2018geovisualizing.md#p001-b007) | — |
| A21 | Intro, Related Work | kubicek2011thematic | "despite a broad conceptual literature …, implemented tools and pilot projects remained rare" | [`raw/kubicek2011thematic.md#p002-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kubicek2011thematic.md#p002-b004) ("conceptual and theoretical base is quite wide, visualization tools and pilot projects are rare") | — |
| A22 | Intro, Related Work | gillmann2021uncertainty | "to their knowledge, no commercially available uncertainty-aware visualization technique … in medical workstations" | [`raw/gillmann2021uncertainty.md#p020-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gillmann2021uncertainty.md#p020-b002) (Sec. 7.11) | — |
| A24 | Intro, Related Work | maceachren1992visualizing; brodlie2012review | markers/glyphs: "size, colour, or opacity, can encode uncertainty" | [`raw/brodlie2012review.md#p011-b011`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/brodlie2012review.md#p011-b011), `#p012-b004` (glyph size/colour); [`raw/maceachren1992visualizing.md#p004-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren1992visualizing.md#p004-b003), `#p005-b002` (size, value, saturation, focus, "fog" transparency) | — |
| A25 | Intro, Related Work | strode2019operationalizing | bivariate colour maps show two variables "using a two-dimensional colour legend" | [`raw/strode2019operationalizing.md#p002-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p002-b001), `#p002-b002` | — |
| A26 | Intro, Related Work | meyer1975census | "U.S. Census Bureau's bivariate choropleth maps based on the 1970 Census" | [`raw/meyer1975census.md#p003-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/meyer1975census.md#p003-b003) (first cross-map: Older Americans in 1970 × year of maximum population) | — |
| A27 | Intro, Related Work | strode2019operationalizing | "combined two colour scales, making some colours hard to distinguish and match to the legend" | [`raw/strode2019operationalizing.md#p002-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p002-b001) ("confusing mixture of colors"; "considerable practice" to discriminate legend colours; mixtures "difficult to distinguish") | — |
| A28 | Intro, Related Work | wainer1980colormaps; olson1981spectrally | more errors identifying values at locations; harder correlation judgments than with two separate maps | [`raw/wainer1980colormaps.md#p011-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/wainer1980colormaps.md#p011-b001) (error rate .24 bivariate vs .08 univariate; N = 16 graduate students); [`raw/olson1981spectrally.md#p010-b005`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/olson1981spectrally.md#p010-b005), `#p012-b005` (higher correlation-judgment error for composite maps) | — (small, older samples; "early studies" is appropriately hedged) |
| A30 | Intro, Related Work | brodlie2012review; maceachren1992visualizing | adjacent/juxtaposed maps "in separate, spatially aligned views" | [`raw/brodlie2012review.md#p007-b010`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/brodlie2012review.md#p007-b010), `#p008-b002` (juxtaposition); [`raw/maceachren1992visualizing.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren1992visualizing.md#p006-b002) (map pairs side by side) | — |
| A32 | Intro, Related Work | hullman2015hypothetical | HOPs "use animation to display samples from a modelled distribution" | [`raw/hullman2015hypothetical.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p001-b004) ("animates a finite set of individual draws") | — |
| A33 | Intro, Related Work | hullman2015hypothetical | benefits task-dependent; much more accurate for two/three quantities; single-variable mixed; worse for mean of high-variance distribution | [`raw/hullman2015hypothetical.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p001-b004); `#p012-b003` (high-variance μ: HOPs higher error than error bars and violins, both padj < .001); `#p013-b005`; `#p015-b004` | — (the "ordering" tasks asked how often B > A, or how often B is the largest of three) |
| A35 | Intro, Related Work | kinkeldey2014assess | systematic review "found no consistent advantage for dynamic displays over static alternatives" | [`raw/kinkeldey2014assess.md#p011-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kinkeldey2014assess.md#p011-b002) ("little evidence that they perform better (or even as well) as more traditional static depictions") | — (the source is, if anything, stronger. "Dynamic" in that review covers animation and toggling, not HOPs specifically) |
| A37 | Intro, Related Work | correll2018task | Correll "examined whether uncertainty affected participants' choices"; a display "can change how cautiously people behave without necessarily improving their decisions" | [`raw/correll2018task.md#p008-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2018task.md#p008-b002) (VSUPs led participants to avoid highly uncertain regions but produced higher average danger, .32 vs .29, t = 2.3, p = .02) | — (the second sentence is the manuscript's synthesis, and it is consistent with Correll's result) |
| A38 | Intro, Related Work | fernandes2018uncertainty | "measured decision quality through expected payoffs" | [`raw/fernandes2018uncertainty.md#p007-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/fernandes2018uncertainty.md#p007-b002) ("Decision Metric: expected/optimal payoff") | — |
| A39 | Intro, Related Work | greis2015investigating | "Studies combining ratings with behavioral tasks, such as Greis et al." | [`raw/greis2015investigating.md#p289-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/greis2015investigating.md#p289-b002) (Likert ratings, survey N = 90); `#p292-b002` (game, N = 12, optimal-decision rates) | — (ratings and behaviour came from separate samples) |
| A40 | Intro, Related Work | kinkeldey2014assess; hullman2019pursuit | reviews "emphasize the importance of task selection and distinguishing perceptual performance from decision quality" | [`raw/kinkeldey2014assess.md#p002-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kinkeldey2014assess.md#p002-b004) (importance of user tasks; task-centred typologies); [`raw/hullman2019pursuit.md#p001-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2019pursuit.md#p001-b003) ("bias toward evaluating performance as accuracy rather than decision quality") | — |
| A42 | Intro, Related Work | pernet2011limo | scalp maps can display "test statistics or significance markers, but these do not directly show uncertainty in the estimated voltage" | [`raw/pernet2011limo.md#p008-b006`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/pernet2011limo.md#p008-b006) (Fig. 4 B2 "topographic plot of F values") | — (the "do not directly show" clause is the manuscript's inference) |
| A43 | Intro, Related Work | pernet2011limo | LIMO "calculates bootstrap confidence intervals for individual electrodes and time points"; examples show scalp maps and CI waveforms separately | [`raw/pernet2011limo.md#p005-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/pernet2011limo.md#p005-b002) ("construct robust confidence intervals for each electrode and each frame"); `#p008-b006` (Fig. 4: A1/A2 CI waveforms, B2 F-value topography) | — |
| A44 | Intro, Related Work | gerslova2026diegr | `plot_topo_mean()` "displays three scalp maps showing the lower confidence bound, mean, and upper confidence bound" | [`raw/gerslova2026diegr.md#p041-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gerslova2026diegr.md#p041-b003), `#p042-b004` ("three panels: CI lower, mean, CI upper") | — |
| A45 | Intro, Related Work | pernet2011limo; gerslova2026diegr | "Neither publication systematically evaluates how users interpret different visualization designs" | Absence claim, checked against the archived texts: `pernet2011limo` is a methods/toolbox paper (`#p001-b008`); `gerslova2026diegr` is a CRAN reference manual (`#p001-b001`). Neither contains a user study. | — (optional precision: "neither the LIMO EEG paper nor the diegr reference manual") |
| B2 | Methods–Conclusion | strode2019operationalizing, correll2018task | "inspired by the range and corners models described by Strode et al. and by Correll et al.'s Value-Suppressing Uncertainty Palettes" | [`raw/strode2019operationalizing.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p001-b004), `#p010-b002`, `#p012-b001`; [`raw/correll2018task.md#p001-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2018task.md#p001-b002) (title), `#p001-b004` | — (optional: "Trumbo's corners and range models as operationalized by Strode et al.", because Strode et al. attribute the models to Trumbo, 1981) |
| B3 | Methods–Conclusion | gerslova2026diegr | "has precedent in the three-map display provided by `diegr`" | [`raw/gerslova2026diegr.md#p041-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gerslova2026diegr.md#p041-b003), `#p042-b004` ("three panels: CI lower, mean, CI upper"; PDF pp. 41–42) | — |
| B4 | Methods–Conclusion | padilla2017binning | "study of grayscale 2D scalar fields … improved accuracy for value lookup and highest-point identification under some binning conditions, while continuous encodings were often faster" | [`raw/padilla2017binning.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/padilla2017binning.md#p001-b004) (abstract); `#p005-b010` (Highest Point: 40 m binning more accurate than continuous; overview names Highest Point and Lookup); `#p006-b010` (Lookup, lowest value: continuous less accurate than 30 m/40 m); `#p008-b012` (continuous fastest on most tasks) | — (scope is already stated correctly: grayscale elevation fields, MTurk lay participants) |
| B10 | Methods–Conclusion | strode2019operationalizing | "adapts the range model described by Strode et al." | [`raw/strode2019operationalizing.md#p012-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p012-b001) (diverging-X/sequential-Y variant, Fig. 8) | — (Strode et al. also say they could not select Trumbo-style colours that achieved both order and separation, and used value-by-alpha instead, `#p012-b001`; worth a mention if colour separation is discussed) |
| B11 | Methods–Conclusion | strode2019operationalizing | "range model is intended for analyses in which viewers examine the range of one variable within levels or categories of another" | [`raw/strode2019operationalizing.md#p003-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/strode2019operationalizing.md#p003-b001) (Table 1), `#p012-b001`, `#p012-b002` | — |
| B12 | Methods–Conclusion | gerslova2026diegr | "`plot_topo_mean()` … uses adjacent topographic maps of the mean and its lower and upper confidence bounds" | [`raw/gerslova2026diegr.md#p041-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gerslova2026diegr.md#p041-b003), `#p042-b003`, `#p042-b004` | — |
| B14 | Methods–Conclusion | maceachren1992visualizing, brodlie2012review | "Marker size is an established visual channel for quantitative uncertainty" | [`raw/maceachren1992visualizing.md#p004-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren1992visualizing.md#p004-b003) ("size and value are most appropriate for depicting uncertainty in numerical information"); [`raw/brodlie2012review.md#p011-b011`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/brodlie2012review.md#p011-b011), `#p012-b004` (glyph size used; Sanyal et al. results are task-dependent) | — (note that MacEachren's is a theoretical proposal and that he names colour saturation "arguably the most logical" variable; the curated MacEachren record is `review_required`, but the raw passage was checked directly) |
| B15 | Methods–Conclusion | hullman2015hypothetical | "adapts the hypothetical-outcome approach of Hullman et al. to spatial EEG/ERP data" | [`raw/hullman2015hypothetical.md#p001-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p001-b004) (HOPs "animates a finite set of individual draws") | — (the original evaluation covers 1D distributions of 2–3 quantities; the spatial adaptation is the authors' own. The curated record is `review_required`.) |
| B17 | Methods–Conclusion | danisch2021makie | "implemented in Julia using Makie" | [`raw/danisch2021makie.md`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/danisch2021makie.md) (PDF p. 1: "Makie.jl is a cross-platform plotting ecosystem for the Julia programming language") | — (consider also citing the topoplot implementation, e.g. the UnfoldMakie package, if one was used) |
| B20 | Methods–Conclusion | lam2012seven | "combines understanding of environments and work practices (UWP) … with controlled evaluation of user performance (UP) and user experience (UE)" | [`raw/lam2012seven.md#p001-b007`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/lam2012seven.md#p001-b007) (scenario list), `#p006-b002` (UWP methods include interviews), `#p010-b002` (UP: controlled experiments), `#p011-b002` (UE: questionnaires, interviews) | — |
| B21 | Methods–Conclusion | sedlmair2012design | "avoid premature advance … (PF-1) by conducting formative interviews … before finalizing the visualization designs" | [`raw/sedlmair2012design.md#p004-b005`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sedlmair2012design.md#p004-b005) (PF-1: "start implementing a system before talking to the domain experts"); pitfall table `#p008-b002` | — |
| B23 | Methods–Conclusion | sedlmair2012design | "not to ignore existing practices that already work well (PF-15)" | [`raw/sedlmair2012design.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sedlmair2012design.md#p006-b002) (PF-15), `#p008-b002` | — |
| B24 | Methods–Conclusion | sedlmair2012design | "did not treat subjective preference as sufficient evidence of effectiveness … PF-26" | [`raw/sedlmair2012design.md#p007-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sedlmair2012design.md#p007-b002) ("positive feedback … necessary … far from sufficient for a convincing validation (PF-26)") | — |
| B25 | Methods–Conclusion | sedlmair2012design | "should not be interpreted as a full real-world case study, consistent with … PF-25" | [`raw/sedlmair2012design.md#p007-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sedlmair2012design.md#p007-b002) (PF-25: do not claim a case study when users, tasks, or data are not real; label it a usage scenario) | — |
| C1 | Supplement S2/S3 | Wainer & Francolini 1980 | Scenario "Census two-variable maps"; Data R; "Univariate and bivariate colour maps"; PT; "Elementary map-reading error rate; response time" | [`raw/wainer1980colormaps.md#p009-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/wainer1980colormaps.md#p009-b004), `#p010-b001` (maps "supplied by Census"; two DVs response time and errors), `#p011-b001` | — |
| C4 | Supplement S2/S3 | Sanyal et al. 2009 | Abstract 1D/2D; S; four techniques; PT; N 27; "Search and counting accuracy; response time" | [`papers/sanyal2009user.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/sanyal2009user.pdf) p. 1 (abstract: generated data; 27 users; four techniques), p. 5 §4.3 (36 total, 27 in main study), p. 6 §4.8 ("response time in milliseconds was recorded for each question"), p. 8 Figs. 9b–11b. Raw text is unreadable ([`raw/sanyal2009user.md#p001-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sanyal2009user.md#p001-b003)). | — |
| C5 | Supplement S2/S3 | MacEachren et al. 2012 | E1 Series 1: 11 visual variables; E2 Series 1: fuzziness and colour value; S; PT, SR; E1 72, E2 30; "Intuitiveness ranking (1–7); comparison accuracy; response time" | [`raw/maceachren2012semiotics.md#p003-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren2012semiotics.md#p003-b003) (22 Series-1 sets, n = 72); `#p004-b002` (1–7 DVAS, RT); `#p007-b003` (30 participants; "crispness" and "color value" in Series 1; maps "abstract enough"); [`papers/maceachren2012semiotics.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/maceachren2012semiotics.pdf) p. 2 Fig. 1 (the 11 variables, including grain) | — |
| C6 | Supplement S2/S3 | Correll & Gleicher 2014 | Generic judgments; S; error bars, box plots, gradients, violins; PJ; E1 96, E2 48, E3 96 | [`raw/correll2014error.md#p004-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2014error.md#p004-b004) (polling/weather/finance frames; 240 involved = 96 + 48 + 96); `#p005-b009` (E1 96); `#p007-b009` (E2 48); `#p008-b030` (E3 96). No exclusions reported. | — |
| C8 | Supplement S2/S3 | Scholz & Lu 2014 | Texas precipitation; R; four visual variables; SR; N 37; subjective ranking | [`raw/scholz2014uncertainty.md#p004-b005`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/scholz2014uncertainty.md#p004-b005) (Texas station data 2001–2010; four variables); `#p005-b002` (72 surveyed, 12 excluded); `#p005-b004`, `#p007-b004` (37 valid rankings) | — |
| C9 | Supplement S2/S3 | Greis et al. 2015 | Farming-game scenario; 12 displays (3 text + 9 graphics); DM, SR; "Survey: 90; game: 12"; ratings and choices | [`raw/greis2015investigating.md#p286-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/greis2015investigating.md#p286-b004), `#p289-b002`, `#p289-b007` (Fig. 1 list), `#p290-b002` (Table 1), `#p290-b003` (90), `#p292-b002` (12 players; 442 of 480 rounds) | — |
| C11 | Supplement S2/S3 | Hullman et al. 2015 | Fictitious seawater; S; HOPs, error bars, violins; PJ; N 288 | [`raw/hullman2015hypothetical.md#p002-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p002-b002) (vials of sea water); `#p005-b003`; `#p012-b002` ("include all 288 subjects") | — |
| C13 | Supplement S2/S3 | Gschwandtner et al. 2016 | Abstract intervals; S; six encodings; PT, PJ, SR; N 72; errors, completion time, 5-point preferences | [`raw/gschwandtner2016visual.md#p004-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gschwandtner2016visual.md#p004-b003) (no domain); `#p005-b003` (Tasks 1–5; Task 5 is a 5-point Likert scale; time measured except for Tasks 1 and 5); `#p005-b004` (73 − 1 = 72) | — |
| C14 | Supplement S2/S3 | Correll, Moritz & Heer 2018 | Abstract heatmaps/Battleship; S; 8 E1 conditions and 4 E2 conditions; PT, DM; E1 24, E2 21; accuracy, RT, choices | [`raw/correll2018task.md#p005-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2018task.md#p005-b002) (E1 24; accuracy and RT); `#p006-b006` (Fig. 6, 8 conditions); `#p007-b008` (E2 24 recruited, 3 excluded; 2 × 2 conditions; stimuli randomly sampled) | — |
| C15 | Supplement S2/S3 | Fernandes et al. 2018 | Simulated bus arrivals; S; dotplots, CDFs, PDFs, intervals, text, baseline; DM; N 408; expected/optimal payoff, variability | [`raw/fernandes2018uncertainty.md#p004-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/fernandes2018uncertainty.md#p004-b003) (distributions generated from a model fitted to Seattle data); `#p007-b002` (408); `#p008-b002`. Minor: the PDF-interval hybrid is not named; acceptable under "PDFs". | — |
| C16 | Supplement S2/S3 | Kale et al. 2019 | Simulated jobs reports; S; HOPs, error bars, line ensembles; PT; E1 50; accuracy, JND, confidence | [`raw/kale2019hypothetical.md#p005-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kale2019hypothetical.md#p005-b003) (62 recruited → 50 analysed; generated growth/no-growth samples); `#p006-b002` (JND, confidence); `#p007-b003` (E2 displays) | — |
| C18 | Supplement S2/S3 | Kusumastuti et al. 2023 | Bivariate Gaussian; S; DM; E1 118, E2 56; accuracy, RT | [`raw/kusumastuti2023practice.md#p001-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kusumastuti2023practice.md#p001-b003); `#p006-b002` (122 − 4 = 118); `#p007-b004` (62 − 6 = 56) | — |
| C20 | Supplement S2/S3 | Sterzik et al. 2025 | Protein positional uncertainty; M; nine metaphors; E1 540, E2 793 total, E3 423, experts 6 | [`raw/sterzik2025.md#p001-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sterzik2025.md#p001-b003) (nine metaphors; 1,756 = 540 + 793 + 423; six experts); `#p008-b003` (NMR ensembles plus MD simulations; 793); `#p009-b003` (423) | — |
| C23 | Supplement S2/S3 | Wainer & Francolini 1980 | E1 errors: univariate best, bivariate faster; E2: univariate best; † on both | [`raw/wainer1980colormaps.md#p011-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/wainer1980colormaps.md#p011-b001) (errors .24 vs .08; "bivariate maps are responded to a bit more quickly"; Table 3 ANOVA, map type F = 34.9 / 7.8; E2: "univariate maps being vastly superior"; Table 6 ANOVA) | — |
| C25 | Supplement S2/S3 | Sanyal et al. 2009 | Tasks and †. E1 best (1D least: glyph size; 1D most: glyph colour and surface colour; 2D least: surface colour). E2 1D: no difference. E2 2D: surface colour best for uncertainty features, glyph size best for data features. Lower orders for 2D least, 2D uncertainty-features and 2D data-features | [`papers/sanyal2009user.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/sanyal2009user.pdf) p. 7 Table 1 (Bonferroni pairwise tests; CUF/CDF 1D "No significant difference"; 2D CDF: glyph colour and error bars both beat surface colour; glyph colour vs error bars not significant); p. 8 text ("glyph-color and surface-color performed better than glyph-size … high uncertainty") | — |
| C30 | Supplement S2/S3 | MacEachren et al. 2012 | E1/E2 task text; E1 best fuzziness, location, value; RT no winner; E2 no winner, fuzziness ≈ colour value; † | [`raw/maceachren2012semiotics.md#p003-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/maceachren2012semiotics.md#p003-b003); `#p004-b002` (Series 1 Kruskal-Wallis significant at .01; no RT difference; means > 5 for fuzziness, location, value); `#p007-b003`; `#p009-b003` ("no significant difference in accuracy or RT … two tested Series #1 symbol sets") | — |
| C33 | Supplement S2/S3 | Correll & Gleicher 2014 | E1 bars: within-bar bias; E2 text trade-off; E3 gradient ≈ violin ≈ box, bars larger predicted differences and higher confidence; † | [`raw/correll2014error.md#p006-b014`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2014error.md#p006-b014); `#p007-b011`, `#p007-b013` (91.6 vs 62.2%; more confident without visual error bars; bias mitigated only with both elements in text); `#p008-b031` (bar M = 1.65 vs 1.54/1.54/1.43; confidence 5.21 vs others n.s.) | — |
| C34 | Supplement S2/S3 | Scholz & Lu 2014 | Order fuzziness 3.35 > lightness 2.97 > transparency 2.38 > shape 1.30; † | [`raw/scholz2014uncertainty.md#p007-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/scholz2014uncertainty.md#p007-b004) (Kendall's W across 37 rankings, p ≤ .005; this test is equivalent to a Friedman test of rank differences) | — |
| C36 | Supplement S2/S3 | Greis et al. 2015 | E1 order and overall means (4.00 … 2.43); E2 69% / 8 of 12, 64% > 60% > 57%; † on E1 only | [`raw/greis2015investigating.md#p291-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/greis2015investigating.md#p291-b002) (Table 2, column O); `#p290-b004` (Friedman and Wilcoxon tests per statement); `#p292-b002` (game percentages and preferences; no test) | — |
| C38 | Supplement S2/S3 | Hullman et al. 2015 | E1 no clear winner; E2–E3 HOPs; violin ≈ error bars; † | [`raw/hullman2015hypothetical.md#p012-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/hullman2015hypothetical.md#p012-b003) (mixed one-variable results); `#p013-b005`; `#p015-b003`; [`papers/hullman2015hypothetical.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/hullman2015hypothetical.pdf) p. 13 Table 4 (only HOPs starred in rows 9–13; violin vs error bars not different) | — |
| C39 | Supplement S2/S3 | Gschwandtner et al. 2016 | E2 (ambiguation ≈ EB ≈ centred EB; gradient > acc. prob. ≈ violin); E3a; E4 gradient (acc. prob. ≈ violin); E5 preference order; † on E2–E4 | [`raw/gschwandtner2016visual.md#p007-b004`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/gschwandtner2016visual.md#p007-b004), `#p008-b003`, `#p008-b004` (acc. prob. vs violin p = .06 = inconclusive); `#p005-b004` (ANOVA/Kruskal-Wallis plus post hoc); [`papers/gschwandtner2016visual.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/gschwandtner2016visual.pdf) p. 9 Fig. 10 (≈ 0.8 ambiguation, ≈ 0.35 acc. prob., ≈ 0.1 centred EB, ≈ 0.07 EB, ≈ −0.45 violin, ≈ −0.55 gradient; no test) | — |
| C42 | Supplement S2/S3 | Correll, Moritz & Heer 2018 | E1: discrete superimposed (VSUP and traditional, both legends) tied best; juxtaposed discrete > juxtaposed continuous > continuous wedge > continuous square; † | [`raw/correll2018task.md#p005-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/correll2018task.md#p005-b002), `#p006-b015` (no legend or quantization effect among discrete superimposed maps; juxtaposition and discretization significant); [`papers/correll2018task.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/papers/correll2018task.pdf) p. 6 Fig. 7 (≈ .86/.81/.79/.76 > .56 > .50 > .43 > .39) | — |
| C44 | Supplement S2/S3 | Fernandes et al. 2018 | Task; best 50-dot dotplot; no † | [`raw/fernandes2018uncertainty.md#p008-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/fernandes2018uncertainty.md#p008-b002) ("dot50 (the best-performing condition)"); Bayesian model with credible intervals, no significance test | — |
| C46 | Supplement S2/S3 | Kale et al. 2019 | E1 HOPs > error bars; E2 regular HOPs best, no winner for confidence calibration, fast HOPs ≈ line ensemble; † | [`raw/kale2019hypothetical.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kale2019hypothetical.md#p006-b002) (JND p = .02; confidence fitness n.s.); `#p007-b003` (regular HOPs vs ensembles p = .01); `#p008-b003` (fast HOPs vs ensembles p = .13, "small and unreliable"; confidence fitness n.s.) | — |
| C47 | Supplement S2/S3 | Kusumastuti et al. 2023 | E1: two-source ellipse ≈ interlace ≈ scatter; three-source scatter ≈ ellipse > interlace. E2 three-source: ellipse > interlace ≈ scatter. Ellipse slower; no † | [`raw/kusumastuti2023practice.md#p007-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/kusumastuti2023practice.md#p007-b003) (.74/.73 vs .71; ellipse slower pre and post); `#p008-b003` (.79 vs .72/.72; ellipse slightly slower post) | — |
| C49 | Supplement S2/S3 | Sterzik et al. 2025 | Task text; E1 no clear winner; E2 noise ≈ 90%; no † | [`raw/sterzik2025.md#p008-b003`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/sterzik2025.md#p008-b003) (17 of 540 descriptions mention uncertainty, 4 for noise); `#p009-b002` (noise ≈ 90% filtered); `#p009-b003` (CIs used instead of NHST) | — |

:::

## Coverage and earlier audits

::: {.callout-note collapse="true"}
## What was not audited

Not audited as literature claims, because they carry no citation and rest on the authors' own reasoning or interview data: lines 64–69 (EEG definitions), 77 ("no established visual convention"), 91–96 (formative interviews), 107–111 and 312–319 ("to our knowledge…" novelty and research gap), and 261–264 (the overview that refers to Table S2).

Coverage notes:

- Sections with no citations yet (TODO): Measures (645), Statistical Analysis (649), Results – Task Performance / Subjective Evaluation / Qualitative Feedback (669–677), Discussion remainder (699), Limitations (703), Conclusion (707), and ethics, funding, data-availability and AI-disclosure statements (364, 544, 712–715).
- Uncited method statements that would benefit from a source, outside the archive scope:
  - line 368, "structured qualitative content-analysis approach": no methodological reference;
  - lines 407–408, "Adjacent plots, uncertainty markers, and hypothetical outcome animation were also informed by existing visualization approaches": generic, with citations given only later in each subsection;
  - lines 653–663, LLM-assisted coding: no reference to a validation or human-check procedure.


:::

::: {.callout-note collapse="true"}
## Bibliography entries checked and consistent

Checked and consistent against the archived first page/header (authors, year, title, venue, volume/issue, pages, DOI where printed):
allen2012data, boukhelifa2009uncertainty (CHI 2009 WIP, pp. 4051–4056; only the title punctuation differs slightly), correll2014error, correll2018task, danisch2021makie, engel2013confidence, gillmann2021uncertainty, greis2015investigating (LNCS 9299, pp. 256–263, DOI 10.1007/978-3-319-22723-8_21 at PDF pp. 286–293), gschwandtner2016visual, hullman2015hypothetical, hullman2019pursuit, jain2026communicating (PLOS Clim 5(7): e0000707), kale2019hypothetical, kappenman2021erp, kinkeldey2014assess, koo2018geovisualizing, kubicek2011thematic, kusumastuti2023practice, lam2012seven, maceachren1992visualizing, maceachren2012semiotics, meyer1975census (2:2, 101–117), mikheev2024art, olson1981spectrally, padilla2017binning, pernet2011limo, sanyal2009user (rendered PDF p. 1 inspected: TVCG 15(6), p. 1209, 10 pp.), scholz2014uncertainty, sedlmair2012design, sterzik2025, teuling2011bivariate, wainer1980colormaps, yanai2021current (except the rendering issue BB10).


:::

::: {.callout-note collapse="true"}
## Uncited bib entries


*Resolved 26 Nov 2026 by decision ([Fixed citations](fixed-citations.md#bb-sources)): the entries stay, because the literature wiki takes the metadata of each archived PDF from `refs.bib`; Typst prints only cited entries. `openai2026codex` is now uncited too.*

Not cited in either `journal.typ` or `supplement.typ` (`@preview` and `@fig:`/`@tab:` references excluded):

- `blenkinsop200alternative` (PDF archived; key typo, see BB14)
- `gelman2020regression` (archived under [`handbooks/`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/handbooks/))
- `kangas2023understanding` (PDF archived)
- `perrin1989spherical` (PDF archived)
- `pocock2007figures` (PDF archived)
- `ristovski2014uncertainty` (no PDF; [`papers/README.md`](../The%20Art%20of%20Uncertain%20Topoplots/papers/README.md) lists it as missing)
- `tennant2025human` (PDF archived)

The supplement uses `#bibliography("refs.bib", …)` without `full: true`, so these entries do not print.


:::

::: {.callout-note collapse="true"}
## Keys without archived source


*All archived 26 Nov 2026 under `papers/` ([Fixed citations](fixed-citations.md#bb-sources)); `anthropic2026opus55`, cited since, archived too.*

| Key | Cited where | What it supports | Verifiable? |
| --- | --- | --- | --- |
| `ehinger2018eegvis` | `journal.typ:436` | Claim that EEGVIS inspired the adjacent-plots design (B5) | No. The only archived mention ([`raw/mikheev2024art.md#p006-b002`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/mikheev2024art.md#p006-b002)) links EEGVIS to 2D colour maps. |
| `openai2026gpt56sol` | `journal.typ:655` | Identity of the LLM used for open-ended feedback coding (B18) | No (unarchived web documentation) |
| `openai2026codex` | `journal.typ:655` | Tool used to run the coding workflow (B19) | No. The URL is a generic API guide. |
| `wilke2019fundamentals` | `journal.typ:60` (Introduction, outside the Part 1 range) | "error bars and confidence bands provide relatively direct ways to communicate uncertainty" for individual estimates and curves | Yes. Archived at [`handbooks/wilke2019fundamentals.pdf`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/handbooks/wilke2019fundamentals.pdf); supported by [`raw/wilke2019fundamentals.md#p061-b001`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/raw/wilke2019fundamentals.md#p061-b001) ("For smooth line graphs, the equivalent of an error bar is a confidence band") and Ch. 16 (`#p203-b001`). Only the ISBN is wrong (BB2). |
| `@preview` | line 1 of both files | Typst package import namespace, not a citation | n/a |

Note: `gwdgVoiceAI` and `gerslova2026diegr` are archived, but as documents that differ from the bib URL (BB3, BB11). `ristovski2014uncertainty` has no archived source but is uncited.


:::

::: {.callout-note collapse="true"}
## Table 1 vs earlier audit


Earlier audit: [`claim-audits/table-1.md`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1.md) (26 Oct 2026; it located the table at lines 158–201, and it is now at lines 135–180).

| Row | Earlier recommendation / note | Status in current `journal.typ` | Re-verification |
| --- | --- | --- | --- |
| Allen | The only recommended wording change: "Only 20% of audited 3D graphics portrayed uncertainty." Keep the "3D" footnote. | **Not applied.** The cell still reads "Only about 20% of visualisations with three features represented uncertainty." Footnote kept. | Still Supported – needs qualification (A8). The Introduction now repeats the Allen claim with a *new* error ("more than three features", A4). |
| Yanai | Supported; keep the meaning "judged applicable" for "relevant". | **Wording changed** to "numerical estimates … relevant uncertainty sources". "Judged applicable" is not preserved. | Numbers still correct. "Numerical estimates" is slightly stronger than the source's "reported/quantified" (A11, Low). |
| Mikheev | Supported; flag that this is self-report, conditional on n = 157, and not an audit of figures. | **Applied in substance.** The cell states the 157 denominator and "reported". | Supported (A12, A13). |
| Jain | Supported; keep the 3/66 visual-integration and 26/66 no-reporting outcomes separate, and do not merge them with the 43. | **Applied.** The two outcomes stay distinct. | Supported (A14, A15). |
| Petek | 13/18 (72%) is a reproducible count derived from Table 3; label it as derived rather than author-reported. | **Partly applied, with a new error.** 13 (72%) is retained, and the prose (line 188) cites "their Table 3". The table cell is not labelled as a derived count. A new clause, "5 of 18 … built-in support for quantifying uncertainty", was added and is wrong: only 3/18 rows have a quantifying wrapper (✓). The "construct the visual encoding themselves" clause also leaves out that × requires the user to quantify uncertainty as well. | Not supported (A17, High). The evidence cell also needs a scope note and a grammar fix (A16). |
| General | Publication years shown in the Study column match `refs.bib`. | Still true for all five rows. | — |


:::

::: {.callout-note collapse="true"}
## Supplement Tables S2–S3: earlier corrections


###### [`claim-audits/table-2.md`](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-2.md) (29 Oct 2026)

| Earlier correction / qualification | Status in current text | Note |
|---|---|---|
| Wainer N = 16 (not 18) | **Applied** (`:124`) | E2 n = 8 is still missing; see C2. |
| Correll 2018 E2: 24 recruited / 21 analysed | **Applied** (`:200` "E2: 21") | Matches the caption's analytic-sample rule. |
| Scholz: 72 surveyed / 60 analysed / 37 valid rankings | **Superseded** | The row now covers only the preference ranking (Type SR); N 37 is correct for that scope (C8). |
| Greis: survey 90 + game 12; no dissertation counts | **Applied** (`:168`) | |
| MacEachren: pilot 31, E1 72, E2 30; encoding list overcompressed | **Applied / superseded** | Now restricted to Series 1 with all 11 variables listed; pilot correctly omitted. |
| MacEachren Data S tentative | **Resolved (applied)** | `#p007-b003`: maps were "abstract enough"; S is supported. |
| Sanyal: response time "needs checking" | **Resolved** | Verified in the PDF (p. 6 §4.8; Figs. 9b–11b). |
| Correll & Gleicher: PJ is broad; "prediction accuracy" misleading | **Not applied** | See C7. |
| Correll 2018: Data S refers to experimental stimuli | **Applied** | |
| Greis Data M "provisional, verify in P2" | **Not applied** | Still unverified in the archive; see C10. |
| Gschwandtner N = 72 after one exclusion | **Applied** | |
| Kale E1 50 of 62; E2 150 from external CSV only | **Partly applied** | E1 is correct. E2 150 is shown with no source caveat; see C17. |
| Kale: four techniques (bar HOPs, error bars, line HOPs, line ensembles) | **Superseded (acceptable compression)** | Three families listed; no factual error. |
| Hullman: completion time as a secondary measure | **Not applied** | See C12 (Low). |
| Sterzik: 1,756 is not per experiment; check "interview" wording | **Applied** | Per-experiment values shown; "qualitative expert feedback". |

###### `reports/table-s3-literature-audit.md`

| Earlier qualification / correction | Status in current text | Note |
|---|---|---|
| Wainer: accuracy and time favour different displays | **Applied** | |
| Sanyal: rankings are descriptive means, differ 1D vs 2D, no universal winner | **Partly applied; premise incorrect** | 1D/2D split applied. The paper has no per-task means, and two lower orders contradict or go beyond Table 1; see C26–C28. |
| MacEachren: no consistent iconicity accuracy effect; abstract faster | **Superseded** | The row now covers only Series 1. |
| Correll & Gleicher: bars vs symmetric alternatives, no reliable order among alternatives | **Applied, with one gap** | E1 box-plot confidence gap; see C32. |
| Scholz: only the preference task ranks encodings | **Applied** | The "mean rank" label is wrong; see C35. |
| Greis: survey and game reported separately; game n = 12 | **Applied** | The E1 task description is wrong; see C37. |
| Hullman: HOPs dominate multi-variable tasks, not one-variable; time n.s. | **Applied** | |
| Gschwandtner: task-dependent orders | **Applied** | E3b/E3c labelling and ranking; see C40–C41. |
| Correll 2018: E2 shows a change in uncertainty-sensitive choices, not a universal decision advantage | **Not applied** | The current S3 ranks VSUP best in E2; see C43 (High). |
| Fernandes: dot50 clearest; no complete lower order | **Applied** | Text60 omitted; see C45. |
| Kale: regular HOPs beat the static display; fast HOPs vs ensembles inconclusive | **Applied** | |
| Kusumastuti: practice and source number alter the order; E2 ellipse advantage follows ellipse practice | **Partly applied** | Practice is mentioned generically; the practised display is missing; see C48. |
| Sterzik: criteria favour different metaphors; lower order varies by representation | **Applied for E3, overstated for E2** | See C50–C51. |
| S2 correction: Scholz N 60 → 72/37/60 | **Superseded** | Current "N: 37" matches the narrowed SR scope. |
| S2 correction: Greis game 44 → 12 | **Applied** | |

:::
