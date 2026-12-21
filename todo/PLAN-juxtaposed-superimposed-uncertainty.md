# PLAN: Juxtaposed vs superimposed uncertainty displays

Started 7 Dec 2026. Follows [DONE-juxtaposed-superimposed-literature.md](DONE/DONE-juxtaposed-superimposed-literature.md)
(search of 3 Dec 2026, 24 papers from abstracts and reviews; kept as history).

Last updated 21 Dec 2026.

## Where it stands (21 Dec)

Numbers since 18 Dec evening: search and screening **Figure S6** (new), task performance
**Figure S7**, ratings **Figure S8**; criteria C1–C5 in Table S5. (18 Dec: S5 and S6; 17 Dec: S4 and
S5; before: S3 and S4.)

**Search, now with a flow chart** (Figure S6, drawn 18 Dec, redrawn 21 Dec, uncommitted): 56 records
in [literature_layout_candidates.csv](../data/literature_layout_candidates.csv) (40 from the web
search of 3 Dec, 14 already cited, 2 from the 2D review). 15 excluded by abstract, 41 full texts
sought, 2 not retrieved (Gerharz 2009, Kunz 2011), 0 not yet assessed, 39 assessed,
26 excluded, **13 included**. Peña-Araya 2020 was read in its arXiv version and excluded under C3
(you, 21 Dec). Ristovski 2019 and Courteille 2025 came from the 2D review.

Figure S7 shows task performance in 12 of the 13 publications (Courteille has ratings only): 42
results without response times, three precedents among the papers. Figure S8 shows ratings from six
publications, two of them precedents. Significant results (rows), juxtaposed : superimposed, uncertainty
studies of Figure S7: value 2 : 1, uncertainty 3 : 2, both 1 : 2 (18 Dec, before Ristovski: 2 : 0,
3 : 0, 1 : 2). All three new wins of one map are Ristovski's ring glyphs. Figure S8: uncertainty
studies 3 : 0, precedents 2 : 3 (all Leonowicz); Ristovski's rating is descriptive and not counted.
The paper cites Table S5 and Figures S7 and S8 in Section 4 (`journal.typ:439–442`): "Juxtaposed maps
were more often better for reading the value or the uncertainty alone, superimposed maps when a task
needed both." Still true with Ristovski, but by a smaller margin.

- Results, quotes and all decisions: [table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md). It is the
  version to use. The section "Verified results" below is from 7 Dec and kept as history.
- Data: [literature_layout.csv](../data/literature_layout.csv) (48 results from 12 papers; response
  times are in the data but not in the figure) and
  [literature_ratings.csv](../data/literature_ratings.csv).
- Scripts: [literature_layout_figure.R](../scripts/literature_layout_figure.R),
  [literature_ratings_figure.R](../scripts/literature_ratings_figure.R),
  [literature_layout_flow_figure.R](../scripts/literature_layout_flow_figure.R) (draws with
  [flow_chart.R](../scripts/flow_chart.R)).

**Left to do** (steps in the [daily todo](21-Dec-2026.md)):

1. [x] Task labels: decided 17 Dec ([list](DONE/DONE-figure-s3-s4-labels.md)).
2. [~] Figures S7 and S8: captions rewritten, sums checked and S8 split into two sections (17 Dec);
   Ristovski added (b3b9b91, 18 Dec). One more look at the printed page is left. The dots of
   Figure S7 were read a second time (by Claude, 17 Dec) and corrected; those of Figure S8 were not.
3. [x] Search and screening: Figure S6 and the candidate list (18 Dec), redrawn 21 Dec.
4. [x] Peña-Araya 2020 excluded under C3 (you, 21 Dec); Figure S6 redrawn.
5. [~] Cited in the paper, Section 4 (18 Dec). Check that sentence against the new counts. Still to do:
   the position in the Discussion (7.2 and 7.4). Commit 7a1cf2f says "earlier layout studies in the
   Discussion", but the Discussion (`journal.typ:1108–1184`) has no layout text yet; it is all in Section 4.
6. [?] Decide how to use the papers under "Useful for the text" in the wiki file below. Two of the eight are in use:
   Nadav-Greenberg 2008 (Table 1) and Leonowicz 2006 (Figures S7 and S8).
7. [ ] Lundström 2007 and Gleicher 2011 into refs.bib, only if the text cites them.
8. [?] Commit the flow chart (script, candidate list, figure, supplement); uncommitted since 18 Dec. Comes
   after the four restructure commits (see the [daily todo](21-Dec-2026.md), A3).
9. [x] Ristovski and Courteille have wiki records (21 Dec); their rows were checked against them. C3 now reads
   “the same kind of data” (Ristovski; footnote in Table S5). Open cases (Courteille's map size, Ristovski's
   two images, the Section 4 sentence): [complex cases plan](PLAN-complex-paper-cases.md), cases 6 and 7.

**For the Discussion** (17 Dec, Ristovski and Courteille added 21 Dec), significant differences,
two maps : one map:

| | Two maps | One map |
|---|---|---|
| Read the value | 2 | 1 (Ristovski) |
| Read the uncertainty | 5 | 2 (both Ristovski) |
| Use both together | 1 | 2 |
| Precedents, read both variables | 4 | 3 |
| Ratings, uncertainty studies | 3 (MacEachren 2, Courteille 1) | 0 |
| Ratings, precedents | 2 | 3 (all Leonowicz) |

- This table counts comparisons, the counts above count rows; hence 5 here and 3 there.
- The 5 comes from three results: MacEachren's and Retchless' each stand in two rows. MacEachren's is one joint test.
- Ristovski: ring glyphs on one image beat two images for reading the probability and the uncertainty
  at a point and for ordering points by uncertainty (12 participants, 4 of them simulation experts).
- Correll's win for one map comes from discrete colors. With continuous colors, one map did worse than two (not tested).
- Schneider's lower and upper bound maps, like our CI map, were best where a place could turn out worse than
  forecast (87.6% vs 26.7% for adjacent maps; no direct test).

Not in the figures, but it speaks for one map: with two maps, people rated the data as more reliable
(MacEachren 1998). The authors think uncertainty is harder to ignore on the same map.

## What the studies say

See "Short answer" in [table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md).

## Why this matters (you, 30 Nov 2026)

The paper should take a position. Our results side with juxtaposition (adjacent plots and the CI map
preferred, bivariate maps rated less helpful). The Abstract and the Conclusion say so, the
Discussion does not yet.

Two studies are often set against each other. Wainer & Francolini 1980: two maps beat one bivariate
map (errors 3.0% vs 8.6%; the paper's .08 and .24 are transformed values). Correll et al. 2018 E1:
superimposed beat juxtaposed (58% vs 51% correct, 24 MTurk workers). They "asked opposite questions",
not "disagree" (you, 16 Dec): Wainer gave a place and asked for the values, Correll gave the values
and asked for the place. Whether the Discussion needs this pair is decided when it is written.

In refs.bib (16 Dec): all papers of Figure S4, Kubíček & Šašinka, Zhao & Berger, Nadav-Greenberg. Not
yet: Lundström 2007, Gleicher 2011 and six of the eight "useful" papers.

## What we are looking for

A **layout test**: a user study that compares how a value and its uncertainty are arranged.

- **Juxtaposed:** value and uncertainty in separate maps side by side (our adjacent plots, CI map).
- **Superimposed:** both in one map (our bivariate maps, uncertainty markers).
- **HOP:** an animation of samples from the uncertainty. Animations of time, or toggles between the
  value map and the uncertainty map, do not count.

The display must show **uncertainty**. Comparisons of two ordinary variables do not count.

## Progress (3 – 16 Dec 2026)

- [x] Search (3 Dec): 24 candidate papers.
- [x] Full texts obtained for 19 of 24.
- [x] Full texts read and checked against the old note (7 Dec): 12 papers. Many claims from
      abstracts or Kinkeldey et al. 2014 were wrong or overstated; the corrected results are below.
- [x] Scope narrowed: 15 papers out (no uncertainty, not a HOP, or no layout comparison).
      8 of them kept as useful for the paper in other ways.
- [x] PDFs renamed to citation keys; README in `papers/candidates/juxtaposed-superimposed/` updated.
- [x] Javed and Srinivasan removed from the wiki metadata.
- [x] Full texts obtained 8 Dec: retchless2016guide.pdf, lundstrom2007uncertainty.pdf (in the
  candidates folder; read 15 Dec).
  Gerharz & Pebesma 2009 dropped (8 Dec: not relevant; also no DOI, only in the Geoinformatik 2009
  proceedings, pp. 223–230).
- [x] Checked in the full text (15 Dec): Schneider 2022, Edwards & Nelson 2001, Retchless 2016.
      Correction: "symbol-based best" (Edwards & Nelson) is only a trend in the scored test.
- [x] New layout test found (15 Dec): Kubíček & Šašinka 2011, already in `papers/` and refs.bib.
      Stays in the layout table and is in Table 1 of the paper (you, 16 Dec).
- [x] Olson 1981 and Leonowicz 2006: marked precedents next to Wainer (you, 16 Dec).
- [x] Lundström 2007 read (15 Dec): HOP-like animation vs no uncertainty, 12 physicians. Not a layout test.
- [x] Senaratne 2013 dropped (14 Dec): extended abstract only (adjacent maps vs contouring,
      symbols, interactive tools; N = 48).
- [x] These layout tests, plus Correll 2018 and Wainer (marked precedent), go into the supplement
      on their own (14 Dec); since 16 Dec as Figure S4, not a table; see [PLAN-2d-uncertainty-review.md](PLAN-2d-uncertainty-review.md).
- [x] 8 new PDFs ingested into the wiki (7 Dec): maceachren1998reliability, viard2011adjacent,
      senaratne2012usability, zhao2026evaluating, evans1997dynamic, aerts2003testing,
      haghshenas2007weaving, nadavgreenberg2008uncertainty. Build and validate pass (76 records).
- [x] Candidates folder and README committed (2c22c6b, 8 Dec).
- [x] Papers for `refs.bib`: eight came in with Table 1 (15 Dec), Leonowicz 2006 with Figure S4
      (16 Dec).
- [x] Seven decisions made; figure drawn, reviewed and placed in the supplement (you, 16 Dec).
- What is open: see "Where it stands" at the top.

## Layout tests with uncertainty (in scope)

Checked = full text read on 7 Dec 2026 or on the date given. "In S7" = in Figure S7 (column called
"In S4" until 21 Dec). Correll et al. 2018 (checked in the S3 audit) and the precedents Wainer, Olson
and Leonowicz are in the figure too. The full list of 13 is in
[literature_layout_candidates.csv](../data/literature_layout_candidates.csv) ("include").

| Key | Data | Compared | N | Verified result | Checked | In S7 |
|---|---|---|---|---|---|---|
| maceachren1998reliability | Choropleth, binary reliability | Map pairs vs texture overlay vs color merger (within subjects) | 84 | See below | Yes | Yes |
| viard2011adjacent | 2.5D pressure surface | Adjacent vs combined (transparency pattern) vs no uncertainty (between) | 123 | See below | Yes | Yes |
| senaratne2012usability | PM10 raster | Adjacent maps vs contour overlay (same data), plus other methods | 81 | See below | Yes | Yes |
| zhao2026evaluating | 2D scalar fields | Small multiples of samples vs HOP | 88 | See below | Yes | No, samples vs HOP |
| schneider2022effective | Forecast raster | Adjacent vs transparency vs lower/upper bound maps vs none | 884 | Adjacent best for reading uncertainty; bounds the only design that made people expect "surprises" | Yes, 15 Dec | Yes |
| edwards2001visualizing | Graduated circles | Uncertainty in the symbol vs in the legend (diagram, statements) | 80 | Value reading unaffected; symbols noticed more often, but not significantly better in the scored test | Yes, 15 Dec | Yes |
| retchless2016guide | Global raster | 8 combined styles vs adjacent maps | 274 | Adjacent most accurate; better than all 5 color styles for ranking by certainty, same as the 3 patterns | Yes, 15 Dec | Yes |
| kubicek2011thematic | Interpolated raster | Two maps vs whitening | 104 | Whitening faster for uncertainty and for both at once; two maps slightly more often correct (no test) | Yes, 15 Dec | Yes, accuracy only (17 Dec) |
| ristovski2019uncertainty | 2D slices of a medical simulation | Two images vs ring glyphs on one image | 12 | Glyphs better for reading probability and uncertainty at a point and for ordering by uncertainty (tested) | Yes, 18 Dec (2D review) | Yes (b3b9b91) |
| courteille2025best | Soil maps | Adjacent maps vs grey dots on the map | 263 | Ratings only: adjacent maps rated higher (tested) | Yes, 18 Dec (2D review) | No, Figure S8 only |

### Verified results (7 Dec, history)

- **MacEachren, Brewer & Pickle 1998.** Adding reliability did not harm reading the rates, in any
  method. The color merger made people see fewer clusters (F = 3.43, p = .035). Map pairs were best
  for comparing and finding unreliable regions (χ² = 8.94, p = .011), but weak for single areas when the data
  map was quarter-page and the reliability map even smaller (64%; corrected 16 Dec). Map pairs and texture overlay were rated equally pleasant and easy, both above
  the color merger. Map pairs were rated as depicting the rates more reliably than the texture
  overlay. No response times.
  Correction: the old note said adjacent maps were preferred; they tied with the texture overlay.
- **Viard, Caumon & Lévy 2011.** Simple comparison: adjacent and combined displays did not differ.
  Complex ranking: adjacent maps were less accurate (mean mismatch 2.60 vs 1.00; p = .0043). The
  combined display only matched the no-uncertainty baseline (0.59); it did not beat it. Paper prints,
  one item per question, no times, no preferences.
- **Senaratne et al. 2012.** Adjacent maps were answered correctly slightly more often than the contour
  overlay in every domain (about 91–100% vs 67–87%). Contouring was preferred over adjacent maps in
  every expert domain; adjacent maps were the second choice. Descriptive only, no statistical tests.
  Correction: the old note said adjacent maps were preferred.
- **Zhao & Berger 2026** (IEEE TVCG 32(1), 188–198; same text as arXiv 2507.17997). The authors call
  their animation a HOP. Small multiples gave more self-reported detections of a correlated region,
  for large regions only. The HOP located the region more accurately (IoU). A trade-off, not a win.
  Caveats: detection is self-reported; the two conditions showed different samples.

## Related papers

Moved to the wiki on 17 Dec: papers on HOPs, papers useful for the text but not a layout test, and
papers out of scope: [layout-related-papers.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/layout-related-papers.md).
