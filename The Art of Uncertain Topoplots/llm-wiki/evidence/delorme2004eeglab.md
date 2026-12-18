---
id: "delorme2004eeglab"
title: "EEGLAB: An Open Source Toolbox for Analysis of Single-Trial EEG Dynamics Including Independent Component Analysis"
source_type: "software paper (MATLAB toolbox)"
topics: ["EEG software", "scalp maps", "implementation context"]
---

# Research evidence: EEGLAB: An Open Source Toolbox for Analysis of Single-Trial EEG Dynamics Including Independent Component Analysis

[Concise summary](../summaries/delorme2004eeglab.md) · [Paper index](../index/delorme2004eeglab.md) · [Full extracted text](../raw/delorme2004eeglab.md)

> This is a navigation and synthesis record, not primary evidence. Verify literature-review statements in the linked raw passage and inspect the archived PDF for figures, tables, equations, or extraction ambiguity.

**Source type:** software paper (MATLAB toolbox)  
**Evidence topics:** `EEG software`, `scalp maps`, `implementation context`

## Research question

- Which functions does EEGLAB offer for the analysis of single-trial EEG data? **Evidence:** [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage)

## Contributions

- Documents an open-source toolbox that joins EEG preprocessing, ICA, time/frequency analysis and visualization. **Evidence:** [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage)

## Methods

| Component | Extracted detail |
| --- | --- |
| Design | Software description with sample data. |
| Sample | Not applicable; no human-participant evaluation. |
| Conditions | MATLAB toolbox with three layers: graphic interface, pop functions and stand-alone signal-processing functions. |
| Measurements | Not applicable; documentation of software or service features. |
| Analysis | Descriptive documentation. |
| Evidence | [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage) |

## Claim-level evidence

<a id="claim-delorme-eeglab-scope"></a>

### delorme-eeglab-scope

**Type:** `descriptive_documentation`  
**Claim:** EEGLAB processes single-trial and averaged EEG data of any number of channels; it offers data import, scalp map, dipole model and ERP-image plots, artifact rejection, ICA and time/frequency decompositions, and is freely available under the GNU public license.  
**Quantitative detail:** Not applicable.  
**Evidence:** [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage); [PDF p. 10](../raw/delorme2004eeglab.md#p010-b002) (passage)


## Conclusions

- EEGLAB is meant as a common environment to which other laboratories can add functions as plug-ins. **Evidence:** [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage); [PDF p. 11](../raw/delorme2004eeglab.md#p011-b002) (passage)

## Limitations

- The article shows scalp maps but does not state how their color limits are set. It cannot support a statement about the default color scale of topoplot; use the help text or source code of the function. **Provenance:** `wiki_scope_note`. **Evidence:** [PDF p. 6](../raw/delorme2004eeglab.md#p006-b002) (passage); [PDF p. 1](../raw/delorme2004eeglab.md#p001-b005) (passage)

## Citation discipline

- Keep empirical findings, author interpretations, methodological claims, theoretical arguments, and documentation distinct.
- Do not convert `wiki_scope_note` or `source_quality_note` into an author-stated limitation.
- If a needed number is absent or extraction is ambiguous, report it as not available and inspect the archived PDF rather than infer it.
