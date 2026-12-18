# Papers related to the layout question, but not in Figure S3

Notes from the search for [table-layout.md](table-layout.md), 3–16 December 2026. "Verified result" = read in the full text.

## HOPs

- zhao2026evaluating: not in the layout figure (decision of 16 Dec), but relevant for HOPs: the only study found
  that tests a HOP of a continuous 2D field. Already in Table 1 and refs.bib.
- lundstrom2007uncertainty: probabilistic animation (HOP-like) beat a static rendering without
  uncertainty for radiologists. Not a layout test. Read in full, 15 Dec.
  DOI 10.1109/TVCG.2007.70518 (IEEE TVCG 13(6), 1648–1655).

## Useful for the text, but not a layout test

PDFs kept in `papers/candidates/juxtaposed-superimposed/`. First ideas only. Line numbers refer to
`journal.typ` on 16 Dec 2026.

| Key | Verified result | First idea |
|---|---|---|
| robertson2008effectiveness | Animation fastest for presentation, slowest for analysis; "enjoyable and exciting" but many errors (N = 36). Overlay vs small multiples: no difference | Recommendation "HOP: talks, web pages and teaching" (l. 1151); "HOP divided participants" (l. 1116). Animates time, not samples |
| evans1997dynamic | Flicker animation of reliability no better than a static combined map in accuracy or viewing time (N = 66); some found it annoying | Primary source next to Kinkeldey for "no consistent advantage of animated over static displays" (l. 555–556). Not a HOP |
| aerts2003testing | 72% of 66 planners preferred static side-by-side maps over an automatic value/uncertainty toggle (untested); some annoyed | Same HOP paragraph, or preferences (l. 1104–1117). No objective accuracy |
| nadavgreenberg2008uncertainty | Upper-bound map alone may bias value estimates (one-sample test only); showing both bounds may counteract it. Authors chose map pairs because untrained readers struggle with bivariate maps | CI map section (l. 521–538) or bivariate paragraph (l. 457–463) |
| haghshenas2007weaving | Values in one blended color read worse than the same colors kept apart in a fine texture (N = 9, 18, 4) | Perceptual reason for "do not mix uncertainty into the voltage color scale" (l. 1130–1131). Not uncertainty data |
| leonowicz2006two | One-variable maps better for each variable's distribution; two-variable map better for their relationship (N = 128) | In Figure S3 as a precedent (16 Dec). In the text: next to Wainer and Olson (l. 461–463) |
| kraus2020assessing | Juxtaposed 2D heatmaps better for whole-map comparison; superimposed 3D better for lookup (N = 48) | Close to our Task 1. No uncertainty. Possible fit |
| ondov2019face | Overlaid vs juxtaposed charts: depends on task (about 200, MTurk) | Only if the design space names juxtaposition and superposition; then Gleicher et al. 2011 is the standard citation. Possible fit |

## Out of scope

Not used: Javed et al. 2010, Srinivasan et al. 2018, Griffin et al. 2006, Brehmer et al. 2020,
Xiong et al. 2022 (PDFs deleted), Besançon et al. 2020 (preprint only), Peña-Araya et al. 2020 (no full
text), Gerharz & Pebesma 2009 (not relevant; abstract: adjacent maps vs whitening map vs
interactive tool, N = 10).
