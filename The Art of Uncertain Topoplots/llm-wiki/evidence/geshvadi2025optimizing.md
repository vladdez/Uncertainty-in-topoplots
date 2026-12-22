---
id: "geshvadi2025optimizing"
title: "Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection"
source_type: "software system paper with a qualitative demonstration survey and a small game-based user study (within-subjects, without vs with visualization)"
topics: ["medical imaging uncertainty", "preference", "expertise", "decision quality", "implementation context"]
---

# Research evidence: Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection

[Concise summary](../summaries/geshvadi2025optimizing.md) · [Paper index](../index/geshvadi2025optimizing.md) · [Full extracted text](../raw/geshvadi2025optimizing.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software system paper with a qualitative demonstration survey and a small game-based user study (within-subjects, without vs with visualization)  
**Evidence topics:** `medical imaging uncertainty`, `preference`, `expertise`, `decision quality`, `implementation context`

## Research question

- How can the spatial distribution of image-registration uncertainty be shown to neurosurgeons during tumor resection, and does showing it change resection decisions in a simulated task? **Evidence:** [PDF p. 1](../raw/geshvadi2025optimizing.md#p001-b006) (passage); [PDF p. 2](../raw/geshvadi2025optimizing.md#p002-b002) (passage)

## Contributions

- The authors present UVisExplore, an open-source 3D Slicer module with classic and two new uncertainty visualization paradigms (tumor-based and surgeon-centric), and introduce a game that simulates tumor resection under registration uncertainty to evaluate visualizations before surgery. **Evidence:** [PDF p. 1](../raw/geshvadi2025optimizing.md#p001-b006) (passage); [PDF p. 2](../raw/geshvadi2025optimizing.md#p002-b002) (passage); [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b009) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Two evaluations. Study 1 (qualitative): iterative design with two neurosurgeons (informal interviews, questionnaires, think-aloud), then a demonstration of the module to 15 subjects, who filled in an online survey on how useful and intuitive each method and feature was, their preferred methods or combinations, and suggestions. Study 2 (game): a 5-min tutorial (mode order randomized), a time-limited training level in which players see the ground-truth error and their scores and choose a visualization combination, and a challenge level without scores or ground truth, played first without and then with the chosen visualization on the same data set. A researcher recorded comments and choices. |
| Sample | Study 1: 15 subjects (one neurosurgeon, one medical doctor, three senior image-guided neurosurgery researchers, ten junior researchers with computational and/or pre-medical backgrounds). Study 2: 9 players (five neurosurgeons, one MD without neurosurgery training, three computer scientists). Recruitment not reported. IRB approval at Brigham and Women's Hospital. |
| Conditions | Registration uncertainty: the spatially varying uncertainty (in mm) of the position of image content after deformable registration. Displays: color overlay (red high, green low), binary threshold map, overlay shown only above a threshold (Fig. 3); Gaussian blur, white noise, transparency (Fig. 4); tumor-based minimum and maximum offset boundaries around the tumor outline, with a 3D view of offset surfaces in the module (Fig. 5); surgeon-centric modes at the instrument tip: uncertainty in millimeters, resizable cursor, local color overlay (Fig. 6), auditory warnings, flicker. Game data: 2D axial post-contrast T1 slices from ReMIND; uncertainty map from Perlin noise weighted near the tumor, scaled to a maximum of 4 mm, zero outside the brain; true error = uncertainty times another Perlin noise in [0, 1]. Number of slices or cases per player not reported. |
| Measurements | Study 1: survey ratings of usefulness and intuitiveness, preferred methods, open comments. Study 2: chosen visualization combination; positive points per true tumor pixel erased and negative points per healthy pixel erased in each challenge run; final score as a weighted sum (weights not reported); comments and post-game interviews; whether neurosurgeons would use the chosen technique in the operating room. |
| Analysis | Descriptive only: percentages of subjects and players, per-player scores in Table 2. No statistical tests, no effect sizes. |
| Evidence | [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b009) (passage); [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b010) (passage); [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b002) (passage); [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b003) (passage); [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b006) (passage); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b004) (passage); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b005) (passage); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b007) (passage) |

## Claim-level evidence

<a id="claim-geshvadi-visualization-categories"></a>

### geshvadi-visualization-categories

**Type:** `descriptive_documentation`  
**Claim:** UVisExplore offers four categories of uncertainty visualization: classic color overlays and image-filter methods, and two new paradigms. Tumor-based methods draw minimum and maximum offset boundaries around the tumor outline, like error bars. Surgeon-centric methods show uncertainty only at the tip of the surgical instrument: as a number in millimeters, a resizable cursor, a local color overlay, auditory warnings or flicker.  
**Quantitative detail:** Four categories; overlay variants: color, binary threshold, threshold-limited overlay; filters: blur, noise, transparency; four surgeon-centric modes.  
**Evidence:** [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b009) (passage); [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b002) (passage); [Fig. 3, PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b002) (figure); [Fig. 4, PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b003) (figure); [Fig. 5, PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b004) (figure); [Fig. 6, PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b006) (figure)
<a id="claim-geshvadi-game-2d-slices"></a>

### geshvadi-game-2d-slices

**Type:** `descriptive_documentation`  
**Claim:** The game used 2D axial slices of post-contrast T1 MRI with manually delineated tumors from the ReMIND dataset. Because true registration error is unknown in clinical data, deformation and uncertainty were simulated with Perlin noise, concentrated near the tumor and zero outside the brain. Each data set is a triplet: the registered image, the uncertainty map and the true error map.  
**Quantitative detail:** Maximum displacement 4 mm; true error = uncertainty upper bound times a second Perlin noise normalized to [0, 1].  
**Evidence:** [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b003) (passage); [Fig. 7, PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b002) (figure)
<a id="claim-geshvadi-game-design"></a>

### geshvadi-game-design

**Type:** `methodological_claim`  
**Claim:** Players erase tumor with the mouse: they gain points for each true tumor pixel and lose points for each healthy pixel. In training they see the true error and their scores and choose a visualization combination, which is then fixed. In the challenge level they see neither, and resect the same data first without and then with their chosen visualization.  
**Quantitative detail:** Final score is a weighted sum with larger weights for negative points; the weights are not reported. Best possible score: 404 positive, 0 negative.  
**Evidence:** [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b003) (passage); [Fig. 8, PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b002) (figure); [Fig. 9, PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b004) (figure); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b005) (passage); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b007) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b007) (passage)
<a id="claim-geshvadi-survey-tumor-based-preferred"></a>

### geshvadi-survey-tumor-based-preferred

**Type:** `empirical_finding`  
**Claim:** In the demonstration survey, tumor-based visualizations were selected as the most intuitive, and 53% of subjects named tumor-based methods as useful. The neurosurgeon said the most helpful method depends on the surgical phase and asked for a customizable tool.  
**Quantitative detail:** n = 15; 53% (about 8 of 15) for usefulness. Ratings for the other methods are not reported.  
**Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b003) (passage); [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b010) (passage)
<a id="claim-geshvadi-game-choices"></a>

### geshvadi-game-choices

**Type:** `empirical_finding`  
**Claim:** After training, 8 of 9 players chose a combination that included tumor-based modes and 8 of 9 one that included the surgeon-centric text mode. All five neurosurgeons chose tumor-based plus text mode, one of them also a color overlay. No player chose filtering, flicker or audio modes; players found it hard to set useful thresholds for them. Four of five neurosurgeons said they would use their chosen technique in the operating room.  
**Quantitative detail:** Table 1: P1 CO + SCTM; P2 CO + TB; P3 SCTM + TB; P4 SCCO + SCTM + TB; P5 CO + SCTM + TB; P6-P9 SCTM + TB. Reported as 88% (8/9) for both modes, 77% (7/9) explored several techniques, 80% (4/5) would use it.  
**Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b004) (passage); [Table 1, PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b002) (table)
<a id="claim-geshvadi-game-scores"></a>

### geshvadi-game-scores

**Type:** `empirical_finding`  
**Claim:** The authors report that all non-neurosurgeons had fewer negative points with uncertainty visualization, and that results were mixed for neurosurgeons: only 40% improved their overall score and 40% reduced their negative points. Scores are per player; no test was run.  
**Quantitative detail:** Table 2, negative points without -> with visualization: P1 -22 -> -11, P2 -18 -> -1, P3 -84 -> -48, P4 0 -> 0, P5 -24 -> -12, P6 -33 -> -35, P7 -26 -> -3, P8 -23 -> -31, P9 -6 -> -6. Positive points: P1 259 -> 259, P2 279 -> 237, P3 347 -> 318, P4 156 -> 169, P5 163 -> 176, P6 315 -> 294, P7 262 -> 206, P8 284 -> 297, P9 264 -> 274. Values read from the PDF table; the raw extraction misplaces the last column.  
**Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b002) (passage); [Table 2, PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b001) (table); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b003) (passage)
<a id="claim-geshvadi-neurosurgeons-ignored-map"></a>

### geshvadi-neurosurgeons-ignored-map

**Type:** `empirical_finding`  
**Claim:** In post-game interviews, two neurosurgeons said they ignored the uncertainty visualization and relied on anatomy. A third dismissed the uncertainty map because it did not fit their experience: they expected brain shift to follow gravity and uncertainty to be higher inside the tumor.  
**Quantitative detail:** 3 of 5 neurosurgeons.  
**Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b003) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b008) (passage)
<a id="claim-geshvadi-novel-techniques-effective"></a>

### geshvadi-novel-techniques-effective

**Type:** `author_interpretation`  
**Claim:** The authors read the neurosurgeons' choice of tumor-based and text modes as showing the effectiveness of their new techniques, and conclude that uncertainty visualization helped non-surgeons but was less helpful to neurosurgeons.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b004) (passage)
<a id="claim-geshvadi-game-evaluation-argument"></a>

### geshvadi-game-evaluation-argument

**Type:** `methodological_claim`  
**Claim:** The authors argue that games are a controlled, low-stress way to evaluate uncertainty visualization before testing in the operating room, where there is little time for iterative exploration.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 3](../raw/geshvadi2025optimizing.md#p003-b012) (passage); [PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b005) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b008) (passage)


## Conclusions

- UVisExplore and the game helped narrow the candidate visualizations to tumor-based and surgeon-centric text modes for testing during surgery. Visualization helped non-surgeons in the game; results for neurosurgeons were mixed. Next steps: anatomically realistic deformations, cost functions for critical regions, a 3D version of the game, and evaluation in real surgery. **Evidence:** [PDF p. 1](../raw/geshvadi2025optimizing.md#p001-b006) (passage); [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b004) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b008) (passage)

## Limitations

- Neurosurgeons were not involved in selecting cases or deformation models; some simulated deformations were not physically realistic (in one case the brain shifted against gravity), so some neurosurgeons mistrusted the visualization. **Provenance:** `authors`. **Evidence:** [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b008) (passage)
- A 2D game model cannot capture the complexity of brain tumor surgery: infiltrative tumor margins and a multifactorial brain shift that develops over time. **Provenance:** `authors`. **Evidence:** [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b009) (passage)
- Encodings are not compared with each other in the game: each player used a self-chosen combination of displays, compared only with no visualization, always in the order without then with (practice and order confounded). Samples are very small (15 and 9), there are no statistical tests, the score weights and the number of data sets per player are not reported, and Study 1 reports ratings only for tumor-based methods. The uncertainty is about position (how far image content and the tumor outline may be displaced), not about a data value. The 3D view (Fig. 5C) only demonstrates the module; all game data are 2D slices. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b005) (passage); [PDF p. 6](../raw/geshvadi2025optimizing.md#p006-b007) (passage); [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b002) (passage); [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b003) (passage); [PDF p. 5](../raw/geshvadi2025optimizing.md#p005-b003) (passage); [PDF p. 4](../raw/geshvadi2025optimizing.md#p004-b004) (passage)
- Internal inconsistencies: the text says all non-neurosurgeons had fewer negative points with visualization, but in Table 2 participant 4 has 0 negative points in both runs. The abstract says surgeons preferred surgeon-centric approaches, while the results stress that all neurosurgeons chose tumor-based plus text mode. Percentages for 9 players are printed as 88% and 77% (8/9 = 89%, 7/9 = 78%). The abstract counts six clinicians, the evaluation five neurosurgeons and one MD. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b002) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b003) (passage); [PDF p. 1](../raw/geshvadi2025optimizing.md#p001-b006) (passage); [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b004) (passage)
- The raw extraction interleaves the two columns on most pages and misplaces the last column of Table 2 (with-visualization negative points); the values in the claims were read from the PDF table on printed p. 1756. Table 1 is merged with the results text but its rows are readable. **Provenance:** `source_quality_note`. **Evidence:** [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b002) (passage); [PDF p. 8](../raw/geshvadi2025optimizing.md#p008-b003) (passage); [PDF p. 7](../raw/geshvadi2025optimizing.md#p007-b002) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
