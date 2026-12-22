---
id: "geshvadi2025optimizing"
title: "Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection"
year: "2025"
topics: ["uncertainty visualization", "medical visualization", "empirical evaluation", "software tools", "decision making"]
---

# Optimizing Registration Uncertainty Visualization to Support Intraoperative Decision-Making during Brain Tumor Resection

**Citation:** Mahsa Geshvadi, Reuben Dorent, Colin Galvin, Laura Rigolo, Nazim Haouchine, Tina Kapur, Steve Pieper, Mark Vangel, William M. Wells, Alexandra J. Golby, Daniel Haehn and Sarah Frisken (2025)  
**Topics:** `uncertainty visualization`, `medical visualization`, `empirical evaluation`, `software tools`, `decision making`  
**Drill down:** [paper index](../index/geshvadi2025optimizing.md) · [full extracted text](../raw/geshvadi2025optimizing.md)

## Why this paper matters

Presents UVisExplore, a 3D Slicer module for showing the spatial distribution of registration uncertainty during brain tumor surgery, and a game to evaluate it. The module offers classic color overlays and image filters (blur, noise, transparency) and two new paradigms: tumor-based offset boundaries around the tumor outline and surgeon-centric displays at the instrument tip (uncertainty in millimeters, a resizable cursor, a local color overlay, sound, flicker). Study 1: 15 subjects (one neurosurgeon, one MD, 13 researchers) saw a demonstration and rated in an online survey how useful and intuitive the methods were; 53% named tumor-based methods as useful. Study 2: 9 players (5 neurosurgeons, 1 MD, 3 computer scientists) resected tumor on 2D axial MRI slices with simulated registration error (Perlin noise, up to 4 mm), first without and then with the visualization combination each had chosen in training. Scores are given per player; non-surgeons had fewer negative points with visualization (one had none in either run), neurosurgeons showed mixed results. No statistical tests.

## Key findings

- In the module survey (n = 15), tumor-based visualizations were selected as the most intuitive, and 53% named tumor-based methods as useful. Ratings for the other methods are not reported.
- After the training level, 8 of 9 players chose a combination including tumor-based modes and 8 of 9 one including the surgeon-centric text mode (reported as 88%); all five neurosurgeons chose tumor-based plus text mode. Nobody chose filtering, flicker or audio modes.
- Each player ran the challenge level once without and once with their own chosen combination, on the same slice. The authors report fewer negative points with visualization for all non-neurosurgeons, but Table 2 shows participant 4 with 0 negative points in both runs.
- For neurosurgeons, only 40% improved their overall score and 40% reduced their negative points. Two said they ignored the visualization; one dismissed the simulated uncertainty map as anatomically implausible.
- No statistical tests, no comparison between encodings: each player used one self-chosen combination, compared only with no visualization.

## Scope and cautions

- Very small samples (15 and 9). Study 1 reports ratings only for tumor-based methods. In Study 2 each player chose their own display combination, so performance is not tied to one encoding; scores are descriptive, the weights of the final score are not reported, and run order (without, then with) is confounded with practice. The simulated deformations were sometimes physically implausible, which led some neurosurgeons to ignore the visualization.
