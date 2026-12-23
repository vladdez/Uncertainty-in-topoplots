# Juxtaposed vs superimposed: candidate PDFs

Full texts for the papers in `todo/PLAN-juxtaposed-superimposed-uncertainty.md` (stage 2; history in `todo/DONE-juxtaposed-superimposed-literature.md`) (search of
3 December 2026). The eleven that the paper cites moved to `papers/` on 21 December 2026;
the rest are not cited, so they live outside `papers/` and `refs.bib`.
The wiki indexes their PDFs like any other paper (`llm-wiki/tools/build_wiki.py` reads
every PDF under `papers/candidates/` and skips the READMEs here). When a paper is cited in
`journal.typ`, move its PDF to `papers/` under its `refs.bib` key and record its source in
`papers/README.md`; its wiki records stay as they are if the key is unchanged.

Published versions only (no preprints or submitted manuscripts). Filenames are provisional
citation keys; numbers refer to the entries in the literature note.

Papers excluded in the screening are in `excluded/` (21 December 2026); the folder holds only full texts that were downloaded. Included papers, further reports of included studies and papers not yet assessed stay here.

Scope (7 December 2026): uncertainty visualization studies that compare juxtaposed with
superimposed displays, or with a HOP (an animation of samples). The papers in the first two
tables were checked against their full texts on 7 December 2026, except the two added on
8 December and Peña-Araya et al., added on 21 December. The papers in the last table were
first judged by their abstracts and read in full on 22 December 2026.

## Juxtaposed vs superimposed uncertainty displays

| # | File | Version | Source |
| --- | --- | --- | --- |
| 6 | [senaratne2013usability](excluded/senaratne2013usability.pdf) | GeoViz 2013 extended abstract (the publication itself) | <https://bib.dbvis.de/uploadedFiles/Abstract_GeoViz2013.pdf> |

## Useful for the paper, not a layout test

Checked against the full text, but not juxtaposed vs superimposed uncertainty studies. Each may
support a point the manuscript already makes; how to use them is still open (see the literature
note).

| # | File | Version | Source |
| --- | --- | --- | --- |
| 12 | [haghshenas2007weaving](excluded/haghshenas2007weaving.pdf) | Publisher (IEEE Xplore) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1109/TVCG.2007.70623> |
| 15 | [robertson2008effectiveness](excluded/robertson2008effectiveness.pdf) | Final TVCG version on the author's page (states "Manuscript received 31 March 2008; accepted 1 August 2008") | <https://faculty.cc.gatech.edu/~john.stasko/papers/infovis08-anim.pdf> |
| 24 | [kraus2020assessing](excluded/kraus2020assessing.pdf) | Camera-ready CHI 2020 version with the ACM copyright block and DOI | <https://bib.dbvis.de/uploadedFiles/VRHeatmaps.pdf> |
| 21 | [lundstrom2007uncertainty](excluded/lundstrom2007uncertainty.pdf) | Publisher (IEEE Xplore; *IEEE TVCG* 13(6), 1648–1655). HOP-like animation, for the paper's HOP section. Added 8 December 2026; not yet checked | Downloaded in a browser, 8 December 2026; <https://doi.org/10.1109/TVCG.2007.70518> |
| 17 | [ondov2019face](excluded/ondov2019face.pdf) | **Accepted version** on the author's page ("Accepted to IEEE InfoVis 2018"), 11 pages like the published article, but without the final TVCG header. Peer reviewed, not a preprint; replace with the publisher PDF if needed | <https://cs.au.dk/~elm/pdf/face2face.pdf> |
| – | [penaaraya2020comparison](excluded/penaaraya2020comparison.pdf) | **Author's version** on arXiv (1907.06399v2), 11 pages, as a record of the screening only; published in *IEEE TVCG* 26(1), 375–385. Excluded under C3 (21 December 2026) | Downloaded 21 December 2026 · <https://arxiv.org/abs/1907.06399v2> · <https://doi.org/10.1109/TVCG.2019.2934807> |

## Abstract exclusions read in full (22 December 2026)

The 15 papers first excluded from their abstract (basis “abstract” in
`data/literature_layout_candidates.csv`), downloaded on 22 December 2026 and screened against C1–C5 one
at a time. The rule is the first one that fails.

| File | Version | Source | Result |
| --- | --- | --- | --- |
| [besancon2020evaluation](excluded/besancon2020evaluation.pdf) | **Preprint** on arXiv (2005.00324v1), 11 pages, IEEE template with blank publication data; no published version found in Crossref or on the web (22 December 2026) | <https://arxiv.org/abs/2005.00324> | C1 |
| [griffin2006comparison](excluded/griffin2006comparison.pdf) | Publisher (*Annals AAG* 96(4), 740–753) | <https://doi.org/10.1111/j.1467-8306.2006.00514.x> | C3 |
| [javed2010graphical](excluded/javed2010graphical.pdf) | Publisher (IEEE Xplore; *IEEE TVCG* 16(6), 927–934) | <https://doi.org/10.1109/TVCG.2010.162> | C5 |
| [brehmer2020comparative](excluded/brehmer2020comparative.pdf) | Publisher (IEEE Xplore; *IEEE TVCG* 26(1), 364–374) | <https://doi.org/10.1109/TVCG.2019.2934397> | C3 |
| [srinivasan2018whats](excluded/srinivasan2018whats.pdf) | Publisher (ACM DL; CHI 2018) | <https://doi.org/10.1145/3173574.3173878> | C5 |
| [kubler2020against](excluded/kubler2020against.pdf) | Publisher (Taylor & Francis; *Annals AAG* 110(3), 661–683) | <https://doi.org/10.1080/24694452.2019.1644992> | C3 |
| [alper2013weighted](excluded/alper2013weighted.pdf) | Publisher (ACM DL; CHI 2013) | <https://doi.org/10.1145/2470654.2470724> | C3 |
| [viau2025comparison](excluded/viau2025comparison.pdf) | Publisher (SAGE; *Information Visualization* 24(3), 269–283) | <https://doi.org/10.1177/14738716251325133> | C3 |
| [srivastava2026impact](excluded/srivastava2026impact.pdf) | Publisher (ACM DL; CHI 2026), 14 pages; replaces the arXiv version 2602.00248v1 | <https://doi.org/10.1145/3772318.3790743> | C3 |
| [coninx2011visualization](excluded/coninx2011visualization.pdf) | Publisher (ACM DL; APGV 2011) | <https://doi.org/10.1145/2077451.2077462> | C3 |
| [lucchesi2017visualizing](excluded/lucchesi2017visualizing.pdf) | Publisher (Wiley; *Stat* 6) | <https://doi.org/10.1002/sta4.150> | C2 |
| [kaye2012mapping](excluded/kaye2012mapping.pdf) | Publisher, open access (*Geosci. Model Dev.* 5, 245–256) | <https://doi.org/10.5194/gmd-5-245-2012> | C2 |
| [kause2020visualizations](excluded/kause2020visualizations.pdf) | Publisher, open access (*Sustainability* 12(7), 2955) | <https://doi.org/10.3390/su12072955> | C3 |
| [lorenz2015tailoring](excluded/lorenz2015tailoring.pdf) | Publisher (*Phil. Trans. R. Soc. A* 373, 20140457) | <https://doi.org/10.1098/rsta.2014.0457> | C3 |

Not downloaded: Elmer 2012 (MSc thesis, University of Wisconsin–Madison; C1 from the abstract).

## Dropped (8 December 2026)

- 5 `gerharz2009usability`: not relevant (author's decision, 8 December 2026). Geoinformatik 2009
  proceedings, pp. 223–230, no DOI, <https://cris.uni-muenster.de/portal/en/publication/24302922>

## Removed (7 December 2026)

Out of scope after reading the full texts (no uncertainty, or an animation that is not a HOP, and
no use for the paper). PDFs deleted; wiki records for Javed and Srinivasan removed:
Javed et al. 2010, Srinivasan et al. 2018, Griffin et al. 2006, Brehmer et al. 2020,
Xiong et al. 2022. Not archived and dropped: Besançon et al. 2020 (preprint only),
Peña-Araya et al. 2020 (no full text then; author's version found and excluded on 21 December 2026, see the table).
