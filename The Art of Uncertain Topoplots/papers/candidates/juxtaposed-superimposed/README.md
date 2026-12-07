# Juxtaposed vs superimposed: candidate PDFs

Full texts for the papers in `todo/juxtaposed-superimposed-literature.md` (search of
3 December 2026). They are not cited yet, so they live outside `papers/` and `refs.bib`.
The wiki indexes their PDFs like any other paper (`llm-wiki/tools/build_wiki.py` reads
every PDF under `papers/candidates/` and skips the READMEs here). When a paper is cited in
`journal.typ`, move its PDF to `papers/` under its `refs.bib` key and record its source in
`papers/README.md`; its wiki records stay as they are if the key is unchanged.

Published versions only (no preprints or submitted manuscripts). Filenames are provisional
citation keys; numbers refer to the entries in the literature note.

## Downloaded (3 December 2026)

| # | File | Version | Source |
| --- | --- | --- | --- |
| 1 | [schneider2022effective](schneider2022effective.pdf) | Publisher, CC BY 4.0 | <https://nhess.copernicus.org/articles/22/1499/2022/nhess-22-1499-2022.pdf> |
| 11 | [edwards2001visualizing](edwards2001visualizing.pdf) | Publisher (open-access journal) | <https://cartographicperspectives.org/index.php/journal/article/download/cp38-edwards-nelson/pdf> |
| 15 | [robertson2008effectiveness](robertson2008effectiveness.pdf) | Final TVCG version on the author's page (states "Manuscript received 31 March 2008; accepted 1 August 2008") | <https://faculty.cc.gatech.edu/~john.stasko/papers/infovis08-anim.pdf> |
| 6 | [senaratne2013usability](senaratne2013usability.pdf) | GeoViz 2013 extended abstract (the publication itself) | <https://bib.dbvis.de/uploadedFiles/Abstract_GeoViz2013.pdf> |

## Downloaded (7 December 2026)

| # | File | Version | Source |
| --- | --- | --- | --- |
| 10 | [leonowicz2006two](leonowicz2006two.pdf) | Publisher (journal archive; *Geografija* 42(1), 33–37) | <https://mokslozurnalai.lmaleidykla.lt/publ/1392-1096/2006/1/Geog_033_037_spalvotas.pdf> |
| 18 | [javed2010graphical](javed2010graphical.pdf) | Final TVCG version on the author's page (states "Manuscript received 31 March 2010; accepted 1 August 2010; posted online 24 October 2010") | <https://cs.au.dk/~elm/pdf/multilinevis.pdf> |
| 23 | [srinivasan2018whats](srinivasan2018whats.pdf) | Camera-ready CHI 2018 version with the ACM copyright block and DOI | <https://microsoft.com/en-us/research/uploads/prod/2018/01/paper2869-camera-ready.pdf> |
| 24 | [kraus2020assessing](kraus2020assessing.pdf) | Camera-ready CHI 2020 version with the ACM copyright block and DOI | <https://bib.dbvis.de/uploadedFiles/VRHeatmaps.pdf> |
| 17 | [ondov2019face](ondov2019face.pdf) | **Accepted version** on the author's page ("Accepted to IEEE InfoVis 2018"), 11 pages like the published article, but without the final TVCG header. Peer reviewed, not a preprint; replace with the publisher PDF if needed | <https://cs.au.dk/~elm/pdf/face2face.pdf> |

## Not obtained (three attempts each, 7 December 2026)

Each was looked up in OpenAlex, Unpaywall and a web search for an author or repository copy.

Open access, but the publisher blocks automated downloads (download in a browser):

- 7 `zhao2025evaluating`: IEEE TVCG version, CC BY, <https://doi.org/10.1109/TVCG.2025.3633830>
- 3 `retchless2016guide`: Wiley, CC BY-NC, <https://doi.org/10.1002/joc.4408>

Paywalled (needs institutional access):

- 2 `maceachren1998reliability`: <https://doi.org/10.1068/a301547> (the old GeoVISTA author link is dead)
- 4 `viard2011adjacent`: <https://doi.org/10.1016/j.cageo.2010.08.004> (the HAL copy is the submitted version)
- 5 `gerharz2009usability`: Geoinformatik 2009 proceedings, <https://cris.uni-muenster.de/portal/en/publication/24302922> (no full text linked)
- 6 `senaratne2012usability`: <https://doi.org/10.1007/978-3-642-29063-3_1>
- 8 `evans1997dynamic`: <https://doi.org/10.1016/S0098-3004(97)00011-3>
- 9 `aerts2003testing`: <https://doi.org/10.1559/152304003100011180>
- 12 `haghshenas2007weaving`: <https://doi.org/10.1109/TVCG.2007.70623>
- 13 `nadavgreenberg2008uncertainty`: <https://doi.org/10.1518/155534308X284354>
- 16 `griffin2006comparison`: <https://doi.org/10.1111/j.1467-8306.2006.00514.x>
- 19 `penaaraya2020comparison`: <https://doi.org/10.1109/TVCG.2019.2934807> (only arXiv and HAL author versions)
- 20 `brehmer2020comparative`: <https://doi.org/10.1109/TVCG.2019.2934397> (only arXiv and HAL author versions)
- 21 `lundstrom2007uncertainty`: <https://doi.org/10.1109/TVCG.2007.70518>
- 22 `xiong2022visual`: <https://doi.org/10.1109/TVCG.2021.3114823> (arXiv is a preprint; the NSF PAR copy is an accepted manuscript with "xx xxx" placeholders; the Edinburgh repository copy refuses downloads)

## Not archived

- 14 Besançon et al. 2020: only an arXiv preprint exists; no published version found.
