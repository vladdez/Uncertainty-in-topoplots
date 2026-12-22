---
id: "geshvadi2025optimizing"
title: "Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection"
year: "2025"
keywords: ["registration uncertainty", "brain shift", "neuronavigation", "tumor resection", "MRI slices", "3D Slicer", "UVisExplore", "color overlay", "image filtering", "blur", "noise", "transparency", "tumor-based offset boundaries", "surgeon-centric display", "numerical uncertainty in millimeters", "serious game", "Perlin noise simulation", "neurosurgeons", "user preference", "think-aloud"]
topics: ["uncertainty visualization", "medical visualization", "empirical evaluation", "software tools", "decision making"]
---

# Index: Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection

[Concise summary](../summaries/geshvadi2025optimizing.md) · [Detailed research evidence](../evidence/geshvadi2025optimizing.md) · [Full extracted text](../raw/geshvadi2025optimizing.md)

## Metadata

| Field | Value |
| --- | --- |
| Authors | Mahsa Geshvadi, Reuben Dorent, Colin Galvin, Laura Rigolo, Nazim Haouchine, Tina Kapur, Steve Pieper, Mark Vangel, William M. Wells, Alexandra J. Golby, Daniel Haehn and Sarah Frisken |
| Year | 2025 |
| Type | article |
| Venue | International Journal of Computer Assisted Radiology and Surgery, vol. 20, pp. 1749-1757 |
| DOI | [10.1007/s11548-025-03407-z](https://doi.org/10.1007/s11548-025-03407-z) |
| Source key | geshvadi2025optimizing |
| Source file | [archived PDF](../../papers/candidates/2d-review/excluded/geshvadi2025optimizing.pdf) |

## Search terms

**Topics:** [`uncertainty visualization`](../catalog/topics.md#uncertainty-visualization), [`medical visualization`](../catalog/topics.md#medical-visualization), [`empirical evaluation`](../catalog/topics.md#empirical-evaluation), [`software tools`](../catalog/topics.md#software-tools), [`decision making`](../catalog/topics.md#decision-making)  
**Keywords:** `registration uncertainty`, `brain shift`, `neuronavigation`, `tumor resection`, `MRI slices`, `3D Slicer`, `UVisExplore`, `color overlay`, `image filtering`, `blur`, `noise`, `transparency`, `tumor-based offset boundaries`, `surgeon-centric display`, `numerical uncertainty in millimeters`, `serious game`, `Perlin noise simulation`, `neurosurgeons`, `user preference`, `think-aloud`

## Evidence-linked findings

- UVisExplore offers four visualization categories: classic color overlay and image-filter methods, and the new tumor-based and surgeon-centric methods. ([source passage](../raw/geshvadi2025optimizing.md#p003-b009))
- Fifteen subjects saw a demonstration of the module and rated in an online survey how useful and intuitive the methods and features were. ([source passage](../raw/geshvadi2025optimizing.md#p003-b010))
- The game used 2D axial slices of post-contrast T1 MRI from the ReMIND dataset with simulated deformation and uncertainty from Perlin noise. ([source passage](../raw/geshvadi2025optimizing.md#p005-b003))
- Players resected tumor twice on the same slice, first without and then with their chosen uncertainty visualization. ([source passage](../raw/geshvadi2025optimizing.md#p006-b005))
- Tumor-based visualizations were selected as the most intuitive, and 53% of the survey subjects named tumor-based methods as useful. ([source passage](../raw/geshvadi2025optimizing.md#p007-b003))
- All neurosurgeons chose a combination of tumor-based and text modes; no player chose filtering, flicker or audio modes. ([source passage](../raw/geshvadi2025optimizing.md#p007-b004))
- Non-neurosurgeons were reported to have fewer negative points with visualization; for neurosurgeons, only 40% improved their overall score and 40% their negative points. ([source passage](../raw/geshvadi2025optimizing.md#p007-b002))
- The authors name the 2D game model and simulated deformations that were not physically realistic as limitations and plan a 3D version. ([source passage](../raw/geshvadi2025optimizing.md#p008-b008))

## Passage map

- **Abstract** — Purpose, UVisExplore, game-based evaluation, 9 players, preference for surgeon-centric and numerical displays. Printed p. 1749. ([raw](../raw/geshvadi2025optimizing.md#p001-b006))
- **Introduction and contributions** — Brain shift, registration to intraoperative MRI, cameras or ultrasound, need to show spatially varying registration uncertainty; three contributions. Printed pp. 1749-1750. ([raw](../raw/geshvadi2025optimizing.md#p001-b008))
- **Visualization module and methods** — 3D Slicer module; color overlay (Fig. 3), image filters (Fig. 4), tumor-based offset boundaries (Fig. 5), surgeon-centric modes (Fig. 6). Printed pp. 1750-1752. ([raw](../raw/geshvadi2025optimizing.md#p003-b009))
- **Qualitative evaluation (Study 1)** — Iterative design with two neurosurgeons, think-aloud; demonstration and online survey with 15 subjects. Printed p. 1751. ([raw](../raw/geshvadi2025optimizing.md#p003-b010))
- **Game: data, object and scoring** — ReMIND 2D axial slices, Perlin-noise deformation and uncertainty (max 4 mm), image triplet, pixel-wise positive and negative points (Figs. 7, 8). Printed pp. 1752-1753. ([raw](../raw/geshvadi2025optimizing.md#p005-b003))
- **Gameplay and evaluation (Study 2)** — Tutorial, training level with ground truth and scores (Fig. 9), challenge level without then with visualization (Fig. 10); 9 players. Printed pp. 1753-1754. ([raw](../raw/geshvadi2025optimizing.md#p006-b007))
- **Results** — Survey results, players' selected combinations (Table 1), scores (Table 2), post-game interviews. Printed p. 1755. ([raw](../raw/geshvadi2025optimizing.md#p007-b002))
- **Discussion, limitations and future work** — Neurosurgeons prefer tumor-based and text modes; implausible simulation; 2D game model; plans for a 3D game and surgical testing. Printed pp. 1755-1756. ([raw](../raw/geshvadi2025optimizing.md#p008-b008))

## Related papers

- [hullman2019pursuit](../summaries/hullman2019pursuit.md) — Cited for the need to evaluate uncertainty visualizations under realistic conditions.
- [lundstrom2007uncertainty](../summaries/lundstrom2007uncertainty.md) — Cited because the surgeon-centric methods are similar to its sensitivity lens.
- [gillmann2021uncertainty](../summaries/gillmann2021uncertainty.md) — Cited as a survey of general methods for uncertainty visualization in medical imaging.

