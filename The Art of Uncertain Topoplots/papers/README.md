# Reference PDFs

PDF filenames match the keys in `../refs.bib`. Since 21 December 2026 the cited PDFs are sorted
into topic folders (plan: `todo/PLAN-papers-restructure.md`):

| Folder | Holds |
| --- | --- |
| `studies/` | User studies of uncertainty or map displays: the papers behind Table 1 and Figures S2–S8 |
| `uncertainty-methods/` | Reviews, taxonomies and techniques of uncertainty and bivariate display, no user study |
| `uncertainty-tools/` | Software that shows a value and its uncertainty in 2D data (Table S2), and the user study of _Vizumap_ maps (Kuhnert et al. 2026). _diegr_ is in `eeg/`, _vsup_ (Correll et al. 2018) in `studies/` |
| `eeg/` | EEG, ERP and topoplot sources (`luck2014introduction.pdf` stays local, see `.git/info/exclude`) |
| `statistics-software/` | Statistics, R packages, plotting software and survey method |
| `design-methods/` | Visualization design and study methodology |
| `ai-tools/` | AI and transcription tools named in the disclosure |
| `centerbias/` | Sources on center bias and edge avoidance in choice. Falk 2009 is cited in "Reading the Edge of a Topoplot"; Bar-Hillel 2015 is not cited |
| `uncited/` | PDFs kept for reference that the paper does not cite (you, 21 Dec 2026); move one to its topic folder when it is cited |
| `candidates/` | Full texts from the literature searches that the paper does not cite |

## Maintenance rule

Whenever `../journal.pdf` contains a new citation, find the corresponding paper
online and add its PDF to the matching topic folder. Name the PDF after the citation key in
`../refs.bib`, record its download source below, and report the addition in chat.

## Downloaded online (6 September 2026)

| Reference | Source |
| --- | --- |
| [yanai2021current](uncertainty-methods/yanai2021current.pdf) | [Download source](https://www.esf.edu/srm/yanai/documents/Yanai_et%20al_2020_Ecosphere.pdf) |
| [pocock2007figures](uncited/pocock2007figures.pdf) | [Download source](https://link.springer.com/content/pdf/10.1186/1745-6215-8-36.pdf) |
| [kangas2023understanding](uncited/kangas2023understanding.pdf) | [Download source](https://www.silvafennica.fi/pdf/22026) |
| [danisch2021makie](statistics-software/danisch2021makie.pdf) | [Download source](https://www.theoj.org/joss-papers/joss.03349/10.21105.joss.03349.pdf) |
| [mikheev2024art](eeg/mikheev2024art.pdf) | [Download source](https://apertureneuro.org/article/116386.pdf) |
| [kappenman2021erp](eeg/kappenman2021erp.pdf) | [Download source](https://www.emilykappenman.org/wp-content/uploads/2021/07/Kappenman-et-al_2021_NeuroImage_ERP-CORE-An-open-resource-for-human-event-related-potential-research.pdf) |
| [hullman2015hypothetical](studies/hullman2015hypothetical.pdf) | [Download source](https://journals.plos.org/plosone/article/file?id=10.1371/journal.pone.0142444&type=printable) |
| [maceachren1992visualizing](uncertainty-methods/maceachren1992visualizing.pdf) | [Download source](https://cartographicperspectives.org/index.php/journal/article/download/cp13-maceachren/pdf) |
| [sanyal2009user](studies/sanyal2009user.pdf) | [Download source](https://www.sci.utah.edu/~kpotter/Library/Papers/sanyal:2009:USUV/sanyal_2009_USUV.pdf) |
| [teuling2011bivariate](uncertainty-methods/teuling2011bivariate.pdf) | [Download source](https://www.iac.ethz.ch/doc/publications/2153_ftp.pdf) |
| [jain2026communicating](uncertainty-methods/jain2026communicating.pdf) | [Download source](https://journals.plos.org/climate/article/file?id=10.1371%2Fjournal.pclm.0000707&type=printable) |
| [gillmann2021uncertainty](uncertainty-methods/gillmann2021uncertainty.pdf) | [Download source](https://diglib.eg.org/bitstreams/da095598-e780-4072-91dc-032f8ff4233b/download) |
| [hullman2020why](uncertainty-methods/hullman2020why.pdf) | [Download source](https://arxiv.org/pdf/1908.01697) |
| [kay2024ggdist](uncertainty-methods/kay2024ggdist.pdf) | [Download source](https://mucollective.northwestern.edu/files/2023-ggdist.pdf) |
| [lucchesi2021vizumap](uncertainty-tools/lucchesi2021vizumap.pdf) | [Download source](https://joss.theoj.org/papers/10.21105/joss.02409.pdf) |
| [taylor2020pixelate](uncertainty-tools/taylor2020pixelate.pdf) | [Download source](https://arxiv.org/pdf/2005.11993) |
| [ma2026reframing](uncertainty-tools/ma2026reframing.pdf) | [Download source](https://arxiv.org/pdf/2610.40258) |
| [mason2026ggdibbler](uncertainty-tools/mason2026ggdibbler.pdf) | [Download source](https://cran.r-project.org/web/packages/ggdibbler/ggdibbler.pdf) |
| [inglis2024visualisations](uncertainty-tools/inglis2024visualisations.pdf) | [Download source](https://arxiv.org/pdf/2208.08966) |
| [kuhnert2026lens](uncertainty-tools/kuhnert2026lens.pdf) | [Download source](https://arxiv.org/pdf/2612.23475) |
| [blower2015communicating](uncertainty-tools/blower2015communicating.pdf) | [Download source](https://ddd.uab.cat/pub/artpub/2015/142440/intjougeo_a2015m4v4p1965.pdf) |
| [koo2018integrating](uncertainty-tools/koo2018integrating.pdf) | [Download source](https://doi.org/10.1111/tgis.12452) |
| [pebesma2006dynamic](uncertainty-tools/pebesma2006dynamic.pdf) | [Download source](https://dspace.library.uu.nl/handle/1874/415590) |
| [petek2026general](uncertainty-tools/petek2026general.pdf) | [Download source](https://arxiv.org/pdf/2508.00937) |
| [gerslova2026diegr](eeg/gerslova2026diegr.pdf) | [Download source](https://stat.ethz.ch/CRAN/web/packages/diegr/diegr.pdf) |
| [gwdgVoiceAI](ai-tools/gwdgVoiceAI.pdf) | [Download source](https://gwdg.de/en/about-us/gwdg-news/2024/GN_07-2024_www.pdf) |

The Sanyal PDF is an annotated copy hosted at the University of Utah; it includes
highlights and has imperfect text extraction, but the rendered article is readable.

## Copied from OneDrive/Literature

- [allen2012data](eeg/allen2012data.pdf)
- [bernard2015colormaps](uncertainty-methods/bernard2015colormaps.pdf)
- [brodlie2012review](uncertainty-methods/brodlie2012review.pdf)
- [correll2018task](studies/correll2018task.pdf)
- [lam2012seven](design-methods/lam2012seven.pdf)
- [padilla2017binning](studies/padilla2017binning.pdf)
- [pernet2011limo](eeg/pernet2011limo.pdf)
- [sedlmair2012design](design-methods/sedlmair2012design.pdf)
- [sterzik2025](studies/sterzik2025.pdf)
- [strode2019operationalizing](uncertainty-methods/strode2019operationalizing.pdf)
- [wilke2019fundamentals](wilke2019fundamentals.pdf)

## Copied from Downloads

- [boukhelifa2009uncertainty](uncertainty-methods/boukhelifa2009uncertainty.pdf)
- [perrin1989spherical](eeg/perrin1989spherical.pdf)
- [taylor2020porthole](uncited/taylor2020porthole.pdf)
- [koo2018geovisualizing](uncertainty-tools/koo2018geovisualizing.pdf)
- [kubicek2011thematic](studies/kubicek2011thematic.pdf)

## Moved from candidates/ (21 December 2026)

Cited papers that were gathered in the literature searches; versions and sources as recorded
in the candidate READMEs.

| Reference | Version | Source |
| --- | --- | --- |
| [aerts2003testing](studies/aerts2003testing.pdf) | Publisher (Taylor & Francis) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1559/152304003100011180> |
| [clive2023visual](studies/clive2023visual.pdf) | Publisher (AMS, open access), 19 pages (was `candidates/2d-review/clive2023visual.pdf`) | Downloaded 18 December 2026 in the browser · <https://doi.org/10.1175/wcas-d-23-0010.1> |
| [kardos2007assessing](studies/kardos2007assessing.pdf) | Publisher (Elsevier, CEUS 31), 16 pages (was `candidates/2d-review/excluded/kardos2007assessing.pdf`) | Downloaded 18 December 2026 through the library · <https://doi.org/10.1016/j.compenvurbsys.2005.07.007> |
| [courteille2025best](studies/courteille2025best.pdf) | Publisher (Elsevier, CC BY 4.0), 15 pages (was `candidates/2d-review/courteille2025soil.pdf`) | In folder by 18 December 2026 · <https://doi.org/10.1016/j.geoderma.2025.117302> |
| [edwards2001visualizing](studies/edwards2001visualizing.pdf) | Publisher (open-access journal) | <https://cartographicperspectives.org/index.php/journal/article/download/cp38-edwards-nelson/pdf> |
| [evans1997dynamic](studies/evans1997dynamic.pdf) | Scan of the publisher pages with OCR (*Comput. Geosci.* 23(4), 409–422); figures print as black boxes | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1016/S0098-3004(97)00011-3> |
| [gebauer2019uni](studies/gebauer2019uni.pdf) | Publisher (Eurographics; TrustVis workshop 2019), 5 pages | Downloaded 17 December 2026; <https://doi.org/10.2312/trvis.20191184> |
| [islam2024visualizing](studies/islam2024visualizing.pdf) | Publisher, 16 pages | Downloaded 17 December 2026; <https://doi.org/10.2352/J.Percept.Imaging.2024.7.000403> |
| [leitner2000guidelines](studies/leitner2000guidelines.pdf) | Publisher (Taylor & Francis), 13 pages including the download cover | Downloaded 18 December 2026 through the library · <https://doi.org/10.1559/152304000783548037> |
| [leonowicz2006two](studies/leonowicz2006two.pdf) | Publisher (journal archive; *Geografija* 42(1), 33–37) | <https://mokslozurnalai.lmaleidykla.lt/publ/1392-1096/2006/1/Geog_033_037_spalvotas.pdf> |
| [maceachren1998reliability](studies/maceachren1998reliability.pdf) | Scan of the printed journal pages (*Env. Plan. A* 30, 1547–1561); no text layer | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1068/a301547> |
| [nadavgreenberg2008uncertainty](studies/nadavgreenberg2008uncertainty.pdf) | Publisher (*JCEDM* 2(1), 24–47) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1518/155534308X284354> |
| [retchless2016guide](studies/retchless2016guide.pdf) | Publisher (Wiley), CC BY-NC (*Int. J. Climatol.* 36, 1143–1159). Added 8 December 2026; not yet checked against the note | Downloaded in a browser, 8 December 2026; <https://doi.org/10.1002/joc.4408> |
| [ristovski2019uncertainty](studies/ristovski2019uncertainty.pdf) | Publisher (Elsevier, Computers & Graphics 79), 12 pages | Downloaded 18 December 2026 through the library · <https://doi.org/10.1016/j.cag.2018.12.005> |
| [schneider2022effective](studies/schneider2022effective.pdf) | Publisher, CC BY 4.0 | <https://nhess.copernicus.org/articles/22/1499/2022/nhess-22-1499-2022.pdf> |
| [senaratne2012usability](studies/senaratne2012usability.pdf) | Published chapter layout with Springer pagination (pp. 3–23); ResearchGate copy | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1007/978-3-642-29063-3_1> |
| [srabanti2022comparative](studies/srabanti2022comparative.pdf) | Publisher (MDPI, CC BY), 20 pages | Downloaded 17 December 2026; <https://doi.org/10.3390/mti6070053> |
| [viard2011adjacent](studies/viard2011adjacent.pdf) | Publisher (Elsevier) | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1016/j.cageo.2010.08.004> |
| [zhao2026evaluating](studies/zhao2026evaluating.pdf) | Publisher, CC BY 4.0 (*IEEE TVCG* 32(1), 188–198, 2026). Replaces the arXiv citation in the note; same text | Downloaded in a browser, 7 December 2026; <https://doi.org/10.1109/TVCG.2025.3633830> |

## Candidate papers (not yet cited)

`candidates/` holds full texts gathered for literature searches that the paper does not cite,
with papers excluded in the screening in each folder's `excluded/`. The wiki indexes
[candidates/juxtaposed-superimposed](candidates/juxtaposed-superimposed/README.md) and skips
[candidates/2d-review](candidates/2d-review/README.md).

## Papers still missing

No accessible standalone full-text PDF was found in the sources checked.

- `ristovski2014uncertainty`: [Uncertainty in Medical Visualization: Towards a Taxonomy](https://doi.org/10.1016/j.cag.2013.10.015). No downloadable full text was found at the publisher, institutional records, or author publication listings. The 2017 thesis in OneDrive is a different publication.

## Software and service references

These bibliography entries cite software or documentation rather than standalone papers.

- `ehinger2018eegvis`: [EEGVIS repository](https://github.com/behinger/eegvis) and [archived release](https://doi.org/10.5281/zenodo.1312813). This citation identifies software; its repository provides no standalone paper.
- `gwdgVoiceAI`: the entry cites the GWDG-Nachrichten 7/2024 article archived above (author named under "Text and Contact"); the [Voice AI documentation](https://docs.hpc.gwdg.de/services/ai-services/voice-ai/) it pointed to before 26 November 2026 is not archived.
- `gerslova2026diegr`: [plot_topo_mean documentation](https://gerslovaz.github.io/diegr/reference/plot_topo_mean.html); the matching CRAN package manual is archived above.

## Archived web pages (26 November 2026)

Printed to PDF with headless Edge (temporary profile, no header or footer). Web pages
change; these files record what the page showed on that day.

| File | Page |
| --- | --- |
| [ehinger2018eegvis](eeg/ehinger2018eegvis.pdf) | <https://github.com/behinger/eegvis> (README figure: a butterfly plot above three adjacent rows of topoplot series, one row per quantity, each with its own colour scale) |
| [ehinger2018eegvis_zenodo](uncited/ehinger2018eegvis_zenodo.pdf) | <https://zenodo.org/records/1312813> (release 0.1, 16 July 2018) |
| [openai2026gpt56sol](ai-tools/openai2026gpt56sol.pdf) | <https://developers.openai.com/api/docs/models/gpt-5.6-sol> |
| [anthropic2026opus55](ai-tools/anthropic2026opus55.pdf) | <https://platform.claude.com/docs/en/models/overview> (the entry's old URL, docs.anthropic.com/en/docs/about-claude/models, redirects here) |
| [openai2026codex](uncited/openai2026codex.pdf) | <https://developers.openai.com/codex> (the entry's URL since 26 November 2026) |
| [openai2026codex_api_guide](uncited/openai2026codex_api_guide.pdf) | <https://developers.openai.com/api/docs/guides/code-generation> (the entry's URL before 26 November 2026) |

## Statistical software (26 November 2026)

Cited in Statistical Analysis. BibTeX from R's `citation()` for the installed versions.

| File | Source |
| --- | --- |
| [rcoreteam2026r](statistics-software/rcoreteam2026r.pdf) | <https://www.r-project.org/> (homepage printed with headless Edge; R 4.6.1 was used) |
| [bates2015lme4](statistics-software/bates2015lme4.pdf) | <https://www.jstatsoft.org/article/view/v067i01/v67i01.pdf> |
| [brooks2017glmmtmb](statistics-software/brooks2017glmmtmb.pdf) | <https://journal.r-project.org/archive/2017/RJ-2017-066/RJ-2017-066.pdf> |
| [christensen2026ordinal](statistics-software/christensen2026ordinal.pdf) | <https://cran.r-project.org/web/packages/ordinal/ordinal.pdf> (reference manual, version 2026.7-26, the installed version) |
| [lenth2026emmeans](statistics-software/lenth2026emmeans.pdf) | <https://cran.r-project.org/web/packages/emmeans/emmeans.pdf> (reference manual, version 2.0.5; the analysis used 2.0.4, whose manual CRAN no longer serves) |

## Added by the user (9 December 2026)

Ehlschlaeger: cited in Limitations ("HOP transitions", "HOP outcomes") and in the HOP
animation table of the supplement. Luck (2014), also cited in Limitations ("HOP
outcomes"), is a textbook and is kept only locally, not in this repository.

| File | Source |
| --- | --- |
| [ehlschlaeger1997visualizing](uncertainty-methods/ehlschlaeger1997visualizing.pdf) | Downloaded by the user through university access (Elsevier, <https://doi.org/10.1016/S0098-3004(97)00005-8>); renamed from "Visualizing spatial data uncertainty using animation.pdf" |

## Center bias (26 December 2026)

Found for the center-bias note (`llm-wiki/claim-audits/center-bias.md`).

| File | Version | Source |
| --- | --- | --- |
| [falk2009subjective](centerbias/falk2009subjective.pdf) | Accepted manuscript, 78 pages (*JEP: Human Perception and Performance* 35(1), 203–224) | <https://openaccess.city.ac.uk/id/eprint/17790/1/XHP-Falk20070866-RR.pdf> · <https://doi.org/10.1037/0096-1523.35.1.203> |
| [barhillel2015position](centerbias/barhillel2015position.pdf) | Publisher (Sage), 15 pages (*Perspectives on Psychological Science* 10(4), 419–433) | <http://ratio.huji.ac.il/sites/default/files/publications/dp678JournalVer.pdf> (author's institute; via the Internet Archive) · <https://doi.org/10.1177/1745691615588092> |

## Missing papers found online (17 December 2026)

Cited in the manuscript, but not in this folder before.

| File | Source |
| --- | --- |
| [delorme2004eeglab](eeg/delorme2004eeglab.pdf) | <https://sccn.ucsd.edu/eeglab/download/eeglab_jnm03.pdf> (authors' version with the journal's volume and page numbers in the header) |
| [leiner2019too](statistics-software/leiner2019too.pdf) | <https://ojs.ub.uni-konstanz.de/srm/article/download/7403/6815> |
| [kovesi2015good](statistics-software/kovesi2015good.pdf) | <https://arxiv.org/pdf/1509.03700> |
| [kay2024tidybayes](statistics-software/kay2024tidybayes.pdf) | <https://cran.r-project.org/web/packages/tidybayes/tidybayes.pdf> (reference manual, version 3.0.7, the cited version) |
