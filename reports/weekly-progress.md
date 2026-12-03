---
title: "Weekly progress"
subtitle: "What was done each week and what needs a decision"
---

Newest week first. Each week lists the main results, then the open questions for the
supervisor meeting.

## 25 Nov – 2 Dec 2026 {#w-2026-12-02}

**In short.** The manuscript is now a complete draft (all sections written), the
supplement is filled and numbered automatically, and the data were refreshed to
N = 153. With the new data no comparison with the basic topoplot is significant.

### Manuscript (journal.typ)

- **Sections written:** Measures, Statistical Analysis, Results, Discussion, Limitations,
  Abstract (about 190 words) and Conclusion (about 90 words). A week ago these were still
  TODO.
- **Statements:** funding (DFG TRR 161), competing interests, and the consent procedure
  (taken from the survey's privacy statement).
- **Design Space (§4) rewritten** with one name per design, used the same way in every
  figure and table: Basic topoplot · Adjacent plots · Bivariate corners · Bivariate range ·
  Uncertainty markers · Confidence interval plot · Hypothetical outcome plot (HOP).
  *Not committed yet (2 Dec).*
- **Figures made for print:** vector PDFs at their final size (full width or one
  column). Figure 1 (stimuli) has (a)–(f) labels and equal map sizes, and is now assembled
  outside Julia (no empty strip, HOP shown as a stack of selected frames; not committed
  yet). The participant figure has (a)–(c) labels; the ratings figure became four
  one-column panels; the time figure became two panels; task screenshots no longer show
  the instruction text.
- **Smaller changes:** American spelling, index terms, ggdist and tidybayes in Related
  Work, data numbers read from `numbers.json` (never typed by hand).

### Supplement (supplement.typ)

- **Filled:** models, Task 2 robustness, hits, completion time, ratings, codebook, data
  quality checks.
- **New Figure S1:** the codes from the formative interviews.
- **Numbered automatically:** the supplement follows the order in which the paper first
  cites it, and every "Table S…" or "Figure …" reference is filled in by the build script.

### Data and results

- **New export (1 Dec 2026):** N = 150 → 153. No earlier answers changed, and no effect
  changed direction.
- **Hits (Task 2):** Adjacent plots vs Basic topoplot, exact hits:
  OR 2.26 [0.98, 5.22], p = .06 (was p = .032 with N = 150). The paper now says that no
  comparison with the basic topoplot was significant.
- **Task 1 overall test:** p = .057, now reported as "not significant" (was "borderline").
- **Hit or miss:** runner-up hits ("neighbor hits") added as a third outcome; new section
  on center bias (most peaks lay at the edge of the head).

### Formative interviews

- New content-analysis page on the analysis site; the codes are in the supplement
  (Figure S1).

### Analysis site and audit

- New Summary page (it replaced the Publication figures page) and a new Stimuli
  preparation page.
- Figures: axis break marks on bar charts, one visualization order in every figure
  (audit V1 closed), a key for the fullest cell in the feedback-matrix legend.
- Citation audit: bibliography metadata fixed, web sources archived.

### Questions for the supervisor

1. **Abstract and Conclusion:** please read the drafts.
2. **Missing statements:** ethics (approval or exemption; committee and number), data and
   code availability (GitHub, OSF?), AI disclosure.
3. **Interview transcripts:** can they be published? Two interviewees (R7, R8) show
   figures from their own papers.
4. **Juxtaposed vs superimposed maps:** our results favor two maps side by side, as in
   Wainer & Francolini (1980), and differ from Correll et al. (2018), where one
   superimposed map did better. How strongly should the paper take a position?
5. **UnfoldMakie figures:** which go into the paper and which into the supplement?
6. **New exploratory analysis:** do the results differ by country, research field,
   self-assessed level, or software? Worth doing, and where to report it?

### Next

- Finish Figure 1 (caption, hatching note in the bivariate legends, minus signs, color
  map of the basic topoplot) and commit the 2 Dec work.
- Take a position on juxtaposed vs superimposed in Related Work, Design Space and
  Discussion.
- Structured literature review for Tables S2 and S3.
