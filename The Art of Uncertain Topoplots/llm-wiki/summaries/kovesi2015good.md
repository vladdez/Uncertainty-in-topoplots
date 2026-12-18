---
id: "kovesi2015good"
title: "Good Colour Maps: How to Design Them"
year: "2015"
topics: ["visualization design", "statistical graphics"]
---

# Good Colour Maps: How to Design Them

**Citation:** Kovesi, Peter (2015)  
**Topics:** `visualization design`, `statistical graphics`  
**Drill down:** [paper index](../index/kovesi2015good.md) · [full extracted text](../raw/kovesi2015good.md)

## Why this paper matters

arXiv preprint on designing perceptually uniform color maps. Uniform lightness change is the main criterion; requirements for linear, diverging, rainbow and cyclic maps are developed, and test images show flat spots. For diverging maps the reference value of the data must lie at the central entry of the map, which many packages do not guarantee.

## Key findings

- The magnitude of the incremental change in lightness should be uniform along a color map.
- Diverging maps suit data with a reference value, which a neutral color usually denotes.
- The reference value must be associated with the central entry of a diverging map; default rescaling in many packages can break this.

## Scope and cautions

- Design argument with test images; no user study of reading accuracy.
- A diverging map has a lightness reversal at its center, which can hide or create features near the reference value.
