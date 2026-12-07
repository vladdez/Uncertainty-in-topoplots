---
id: "ondov2019face"
title: "Face to Face: Evaluating Visual Comparison"
year: "2019"
topics: ["empirical evaluation", "visualization design", "statistical graphics"]
---

# Face to Face: Evaluating Visual Comparison

**Citation:** Brian Ondov, Nicole Jardine, Niklas Elmqvist, and Steven Franconeri (2019)  
**Topics:** `empirical evaluation`, `visualization design`, `statistical graphics`  
**Drill down:** [paper index](../index/ondov2019face.md) · [full extracted text](../raw/ondov2019face.md)

## Why this paper matters

Four crowdsourced graphical-perception experiments (50 Mechanical Turk workers each, 200 in total) compare five arrangements for comparing two data series: stacked and adjacent small multiples, mirror-symmetric small multiples, overlaid (superposed) charts, and animated transitions between the two series. A staircase procedure measured the smallest data difference each arrangement needed for reliable performance in a biggest-change task (bar, slope, donut charts) and a most-correlated-pair task (bar charts). Animation was best for finding the biggest change in bar and donut charts but not in slope charts (where overlaid was best) and gave no benefit for correlation; the authors conclude that no simple arrangement guideline emerged. A qualitative case study with two microbiome scientists in Krona complements the experiments.

## Key findings

- For the biggest-change (MAXDELTA) task, animated transitions needed the smallest differences in bar and donut charts (bar: animated vs overlaid t(46)=3.42, p=.001), but overlaid slopes outperformed animated slopes (t(45)=10.13, p<.001).
- For the correlation task with bar charts, animation gave no benefit; mirrored small multiples were best and the arrangement effect was smaller (F(3.22,144.95)=6.50, ηp²=0.13 vs 0.69 for bars in MAXDELTA).
- In bar-chart MAXDELTA, stacked and adjacent small multiples hit the difficulty floor (final-trial accuracy 57% and 61%; maximum titer reached on 28% and 15% of trials), so their true performance could not be quantified.
- Mirror-symmetric small multiples beat standard small multiples for bar charts in both tasks, but not for slope or donut charts.
- The authors state that the results do not yield simple guidelines naming a best arrangement for a task.

## Scope and cautions

- Only two data series, three chart types, two low-level tasks, highly controlled synthetic data, and brief fixed exposures (1.5 s; 3 s for static correlation charts); the authors note low-level difficulty may not translate to sensemaking and that animation may not scale beyond a few charts.
- The archived PDF is the accepted InfoVis 2018 version, not the final TVCG layout; the two-column extraction is heavily interleaved.
