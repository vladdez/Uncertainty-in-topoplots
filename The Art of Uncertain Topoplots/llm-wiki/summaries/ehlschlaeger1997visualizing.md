---
id: "ehlschlaeger1997visualizing"
title: "Visualizing Spatial Data Uncertainty Using Animation"
year: "1997"
topics: ["uncertainty visualization", "sample-based visualization", "animation", "geospatial uncertainty"]
---

# Visualizing Spatial Data Uncertainty Using Animation

**Citation:** Ehlschlaeger, Charles R. and Shortridge, Ashton M. and Goodchild, Michael F. (1997)  
**Topics:** `uncertainty visualization`, `sample-based visualization`, `animation`, `geospatial uncertainty`  
**Drill down:** [paper index](../index/ehlschlaeger1997visualizing.md) · [full extracted text](../raw/ehlschlaeger1997visualizing.md)

## Why this paper matters

Methodological paper on animating simulated realizations of an uncertain elevation surface (DEM uncertainty and least-cost routes). It argues that linearly interpolated in-between frames have lower variance and wrong spatial autocorrelation, and introduces a cosine/sine interpolation that keeps every in-between frame a valid realization.

## Key findings

- Linear interpolation between independent realizations keeps the mean but lowers the variance and distorts the spatial autocorrelation of the in-between images (authors' argument, no numbers given).
- Weights cos(i pi/2) and sin(i pi/2) on standardized realizations keep mean 0 and SD 1, so each in-between image is itself a realization (Eq. 8-9).
- Transitions are argued to let viewers see the magnitude and pattern of differences between realizations; no user data.

## Scope and cautions

- One demonstration case without a user study; perceptual claims are the authors' judgment.
