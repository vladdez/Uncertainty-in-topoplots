---
id: "zhao2026evaluating"
title: "Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions"
year: "2026"
topics: ["sample-based visualization", "uncertainty visualization", "empirical evaluation"]
---

# Evaluating Judgment of Spatial Correlation in Visual Displays of Scalar Field Distributions

**Citation:** Yayan Zhao and Matthew Berger (2026)  
**Topics:** `sample-based visualization`, `uncertainty visualization`, `empirical evaluation`  
**Drill down:** [paper index](../index/zhao2026evaluating.md) · [full extracted text](../raw/zhao2026evaluating.md)

## Why this paper matters

Crowdsourced study (N = 88, Prolific) of whether people can find a strongly correlated region in a distribution of color-mapped 2D scalar fields (Gaussian-process draws with an elliptical correlated target). Visualization type (animation of samples, which the authors treat as a hypothetical outcome plot, vs a 2 x 5 small-multiples grid) and color scale (Viridis vs Blues) were between-subjects; correlation strength, background length scale and target size were within-subjects (40 trials). Participants reported how often they saw the region (a percentage for animation, an image count for small multiples) and then brushed it on a blank canvas. Animation showed 30 fields, each twice, at 6 fps for 10 s; small multiples showed 10 fields for 10 s, so the conditions had different data. Published open access (CC BY 4.0); the arXiv preprint 2507.17997v1 has the same body text.

## Key findings

- Self-reported detection: small multiples gave higher reported frequencies than animation only for the larger target (0.175); there was no difference for the smaller target (0.1). Every trial contained a target, so this is not a hit/false-alarm measure.
- Localization: brushed regions matched the target better (IoU) with animation than with small multiples; the small-multiples error was mainly translation, with no visualization effect on size or rotation.
- Color: Viridis raised reported detection over Blues only at low correlation strengths (1.5 and 2) and led participants to underestimate region size, while Blues led to overestimation.
- No response time or preference was measured; viewing time was fixed at 10 s in both conditions.

## Scope and cautions

- Animation and small multiples showed different numbers of samples (30 shown twice vs 10), detection was a self-report in different formats (percentage vs count) with a target present in every trial, stimuli were synthetic elliptical regions, and the paper is internally inconsistent about whether the small-multiples detection advantage is strongest at high or low discriminability.
