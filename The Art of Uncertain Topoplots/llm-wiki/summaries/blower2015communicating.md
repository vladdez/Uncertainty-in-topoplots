---
id: "blower2015communicating"
title: "Communicating Thematic Data Quality with Web Map Services"
year: "2015"
topics: ["software tools", "geospatial uncertainty", "bivariate maps", "uncertainty visualization"]
---

# Communicating Thematic Data Quality with Web Map Services

**Citation:** Blower, Jon D. and Mas\'o, Joan and D\'iaz, Daniel and Roberts, Charles J. and Griffiths, Guy H. and Lewis, Jane P. and Yang, Xiaoyu and Pons, Xavier (2015)  
**Topics:** `software tools`, `geospatial uncertainty`, `bivariate maps`, `uncertainty visualization`  
**Drill down:** [paper index](../index/blower2015communicating.md) · [full extracted text](../raw/blower2015communicating.md)

## Why this paper matters

Describes WMS-Q, a way to send data quality through web map services, and its implementation in the open-source map server ncWMS. New styles draw a gridded value with its uncertainty in one map: contours, stippling, black shading, a bivariate color map, or confidence triangles.

## Key findings

- **User study:** No.
- **2D uncertainty visualization:** Contours of the uncertainty over the value map; stippling, denser for more uncertainty; black shading; bivariate map (brightness for the value, saturation for the uncertainty); confidence triangles that show the lower and upper bound in each small square.
- Contours, stippling, bivariate color maps and glyphs were not supported by the existing map-styling standard, so the authors propose extensions.
- The bivariate color map cites Teuling et al. (2011).

## Scope and cautions

- Software and standards paper; the displays were not compared or tested with users.
