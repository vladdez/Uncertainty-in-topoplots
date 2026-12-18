# Juxtaposed vs superimposed: candidate PDFs

Full texts for the papers in `todo/PLAN-juxtaposed-superimposed-uncertainty.md` (stage 2; history in `todo/DONE-juxtaposed-superimposed-literature.md`) (search of
3 December 2026). They are not cited yet, so they live outside `papers/` and `refs.bib`.
The wiki indexes their PDFs like any other paper (`llm-wiki/tools/build_wiki.py` reads
every PDF under `papers/candidates/` and skips the READMEs here). When a paper is cited in
`journal.typ`, move its PDF to `papers/` under its `refs.bib` key and record its source in
`papers/README.md`; its wiki records stay as they are if the key is unchanged.

Published versions only (no preprints or submitted manuscripts). Filenames are provisional
citation keys; numbers refer to the entries in the literature note.

Scope (7 December 2026): uncertainty visualization studies that compare juxtaposed with
superimposed displays, or with a HOP (an animation of samples). Every paper below was
checked against its full text on 7 December 2026, except the two added on 8 December.

## Juxtaposed vs superimposed uncertainty displays

| # | File | Version | Source |
| --- | --- | --- | --- |
| 1 | [schneider2022effective](schneider2022effective.pdf) | Publisher, CC BY 4.0 | <https://nhess.copernicus.org/articles/22/1499/2022/nhess-22-1499-2022.pdf> |
| 2 | [maceachren1998reliability](maceachren1998reliability.pdf) | Scan of the printed journal pages (*Env. Plan. A* 30, 1547–1561); no text layer | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1068/a301547> |
| 4 | [viard2011adjacent](viard2011adjacent.pdf) | Publisher (Elsevier) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1016/j.cageo.2010.08.004> |
| 6 | [senaratne2012usability](senaratne2012usability.pdf) | Published chapter layout with Springer pagination (pp. 3–23); ResearchGate copy | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1007/978-3-642-29063-3_1> |
| 6 | [senaratne2013usability](senaratne2013usability.pdf) | GeoViz 2013 extended abstract (the publication itself) | <https://bib.dbvis.de/uploadedFiles/Abstract_GeoViz2013.pdf> |
| 7 | [zhao2026evaluating](zhao2026evaluating.pdf) | Publisher, CC BY 4.0 (*IEEE TVCG* 32(1), 188–198, 2026). Replaces the arXiv citation in the note; same text | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1109/TVCG.2025.3633830> |
| 11 | [edwards2001visualizing](edwards2001visualizing.pdf) | Publisher (open-access journal) | <https://cartographicperspectives.org/index.php/journal/article/download/cp38-edwards-nelson/pdf> |
| 3 | [retchless2016guide](retchless2016guide.pdf) | Publisher (Wiley), CC BY-NC (*Int. J. Climatol.* 36, 1143–1159). Added 8 December 2026; not yet checked against the note | Downloaded in a browser, 8 December 2026; <https://doi.org/10.1002/joc.4408> |

## Useful for the paper, not a layout test

Checked against the full text, but not juxtaposed vs superimposed uncertainty studies. Each may
support a point the manuscript already makes; how to use them is still open (see the literature
note).

| # | File | Version | Source |
| --- | --- | --- | --- |
| 8 | [evans1997dynamic](evans1997dynamic.pdf) | Scan of the publisher pages with OCR (*Comput. Geosci.* 23(4), 409–422); figures print as black boxes | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1016/S0098-3004(97)00011-3> |
| 9 | [aerts2003testing](aerts2003testing.pdf) | Publisher (Taylor & Francis) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1559/152304003100011180> |
| 12 | [haghshenas2007weaving](haghshenas2007weaving.pdf) | Publisher (IEEE Xplore) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1109/TVCG.2007.70623> |
| 13 | [nadavgreenberg2008uncertainty](nadavgreenberg2008uncertainty.pdf) | Publisher (*JCEDM* 2(1), 24–47) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1518/155534308X284354> |
| 15 | [robertson2008effectiveness](robertson2008effectiveness.pdf) | Final TVCG version on the author's page (states "Manuscript received 31 March 2008; accepted 1 August 2008") | <https://faculty.cc.gatech.edu/~john.stasko/papers/infovis08-anim.pdf> |
| 10 | [leonowicz2006two](leonowicz2006two.pdf) | Publisher (journal archive; *Geografija* 42(1), 33–37) | <https://mokslozurnalai.lmaleidykla.lt/publ/1392-1096/2006/1/Geog_033_037_spalvotas.pdf> |
| 24 | [kraus2020assessing](kraus2020assessing.pdf) | Camera-ready CHI 2020 version with the ACM copyright block and DOI | <https://bib.dbvis.de/uploadedFiles/VRHeatmaps.pdf> |
| 21 | [lundstrom2007uncertainty](lundstrom2007uncertainty.pdf) | Publisher (IEEE Xplore; *IEEE TVCG* 13(6), 1648–1655). HOP-like animation, for the paper's HOP section. Added 8 December 2026; not yet checked | Downloaded in a browser, 8 December 2026; <https://doi.org/10.1109/TVCG.2007.70518> |
| 17 | [ondov2019face](ondov2019face.pdf) | **Accepted version** on the author's page ("Accepted to IEEE InfoVis 2018"), 11 pages like the published article, but without the final TVCG header. Peer reviewed, not a preprint; replace with the publisher PDF if needed | <https://cs.au.dk/~elm/pdf/face2face.pdf> |

## Dropped (8 December 2026)

- 5 `gerharz2009usability`: not relevant (author's decision, 8 December 2026). Geoinformatik 2009
  proceedings, pp. 223–230, no DOI, <https://cris.uni-muenster.de/portal/en/publication/24302922>

## Removed (7 December 2026)

Out of scope after reading the full texts (no uncertainty, or an animation that is not a HOP, and
no use for the paper). PDFs deleted; wiki records for Javed and Srinivasan removed:
Javed et al. 2010, Srinivasan et al. 2018, Griffin et al. 2006, Brehmer et al. 2020,
Xiong et al. 2022. Not archived and dropped: Besançon et al. 2020 (preprint only),
Peña-Araya et al. 2020 (no full text).
