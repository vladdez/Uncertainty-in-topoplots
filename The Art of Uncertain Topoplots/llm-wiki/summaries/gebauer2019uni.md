---
id: "gebauer2019uni"
title: "Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles"
year: "2019"
topics: ["uncertainty visualization", "empirical evaluation", "climate and ecology", "animation", "sample-based visualization"]
---

# Uni- and Multi-modal Uncertainty Visualization in 2D Scalar Field Ensembles

**Citation:** Eike Gebauer and Lars Linsen (2019)  
**Topics:** `uncertainty visualization`, `empirical evaluation`, `climate and ecology`, `animation`, `sample-based visualization`  
**Drill down:** [paper index](../index/gebauer2019uni.md) · [full extracted text](../raw/gebauer2019uni.md)

## Why this paper matters

Compares two single-view displays of the mean and standard deviation of a 2D scalar-field ensemble (climate simulation, 10 runs): a colored heightfield after Sanyal et al. (2009), with mean as height and standard deviation as color, and the circular 2D glyphs of Ristovski et al. (2019), whose inner circle, ring and outside show mean minus SD, mean and mean plus SD in one color map. It then extends both to multi-modal distributions fitted by a Gaussian mixture: an animated heightfield that cycles through the modes, a pie-chart glyph and an isotropic concentric-ring glyph. The same 15 participants without uncertainty-visualization experience did both within-subject experiments (six tasks each: localize, read, compare). Errors, task completion time and 5-step Likert confidence were tested with Wilcoxon/ANOVA or Friedman tests. Uni-modal: mean errors did not differ except comparison (heightfield better), standard-deviation errors were higher with glyphs on all three tasks, confidence was higher with glyphs and time did not differ. Multi-modal: no error differences; glyphs gave higher confidence and shorter times than the animated heightfield.

## Key findings

- Uni-modal mean tasks: no significant error difference for localizing the largest mean (p = 0.76) or reading the mean (p = 0.40); for choosing the larger of two means the heightfield had significantly lower error (p = 0.0016).
- Uni-modal standard-deviation tasks: errors were significantly higher with the 2D glyphs on all three tasks (localize p = 0.019, read p = 0.000005, compare p = 0.0016). The authors attribute this to the glyph showing SD only as a difference between two colors.
- Uni-modal confidence, averaged over tasks, was significantly higher with the glyphs (p = 0.009); task completion time did not differ (p = 0.71).
- Multi-modal: errors of the animated heightfield, pie-chart glyph and ring glyph did not differ (p-values 0.19 to 0.95). Average confidence (p = 0.00000003) and completion time (p = 0.00002) favoured the glyphs; post hoc, the heightfield differed from each glyph, and the two glyphs did not differ.

## Scope and cautions

- Fifteen participants did both experiments; no means, spreads, effect sizes, trial counts or per-task test choices are reported, and the six uni-modal error tests are not corrected for multiplicity. Both displays show mean and SD in one view, so no juxtaposed condition was tested; the heightfield also differs from the glyphs in needing 3D interaction. The conclusion calls the uni-modal displays 'generally equal' although four of six error tests favoured the heightfield.
