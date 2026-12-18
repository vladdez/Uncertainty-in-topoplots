---
name: caption-writing
description: Write, shorten, or audit scientific figure captions and table titles in the IEEE VIS/TVCG paper and supplement. Use for caption wording, panel explanations, and caption compliance, including requests to cut trivial or redundant details.
---

# Caption writing

Help a reader understand the displayed evidence at a glance. Use American English and the paper's terminology.

## Read the display first

Locate the requested item by label in `The Art of Uncertain Topoplots/journal.typ` or `supplement.typ`. Check the rendered page, its first mention in the text, and the actual legend, axes or headers. If a symbol or statistic is ambiguous, check the plotting code, data or methods. Flag any unresolved meaning instead of guessing.

## Write the shortest useful caption

- **Figure.** Lead with what is being compared or measured. Add only the information needed to decode the display. Often one short sentence and a reading key suffice. Explain a nonobvious mark in terms of what it measures. For multiple panels, use the displayed letters in order and explain shared elements once.
- **Table.** Start with a short, specific title. Stop there if the headings and cells explain themselves. Define an unfamiliar denominator, symbol or exception only where readers need it.
- **Avoid trivial sentences.** Cut announcements such as "This figure shows", directions such as "Read across a row", and restatements such as "The table lists the selection criteria". Delete each sentence in turn. Keep it only if removing it makes the subject or interpretation less clear, loses essential attribution, or creates a misleading claim.
- **Preserve meaning.** Retain relevant units, reference groups, direction, interval type and level, overlap, exclusions or sample definitions when the display leaves them unclear. A descriptive lead does not establish significance. Do not equate ratings with task performance or count repeated groups as distinct participants.
- **Control detail.** Skip visible values, repeated labels, methods history and discussion. Keep essential qualifiers close to their claims. Preserve necessary citations, credits and unique facts. If the caption is their only home, keep them concise or identify a suitable destination before removing them. Respect any details the author explicitly wants in the caption.

## Venue and production

For the project's IEEE VIS journal track, use the [VIS 2026 final paper instructions](https://ieeevis.org/year/2026/info/presenter-information/final-information-paper-authors/) and [VGTC journal guidelines, Caption Text](https://tc.computer.org/vgtc/publications/journal/). Check the applicable edition for a different year or venue. Distinguish paper requirements from local supplement conventions.

- Check separate numbering, 8 pt Helvetica, flush-left figure captions below figures with the “Fig.” prefix, and centered table titles above tables with the “Table” prefix. Use initial capitals for sentences and follow the venue's title capitalization guidance for titles. Let the template supply the label, number and punctuation.
- Treat brevity as an editorial preference. There is no project word quota. Check the rendered result for template or font discrepancies and report them separately. Keep formatting changes within the requested scope.

## Deliver

For a review, give the proposed caption first, with only material caveats or proposed moves. For edits, change the requested captions and preserve identifiers, citations, dynamic counts, and cross-references. Follow the project `AGENTS.md`. Build with `scripts/compile-journal.ps1` and check the rendered page for placement, wrapping and references.

## Examples from this project

- **Table title** — “Selection Criteria for Studies of Uncertainty Visualization in 2D Data”
- **Figure key** — “Dots mark the tasks each group completed. Shading identifies tasks used in our study. Groups can contribute to several task totals but count once toward the participant total.”
- **Statistical key** — “Bars show Dunnett-adjusted 95% confidence intervals for differences from the basic topoplot.”

These illustrate individual choices. Use only details supported by the target display.
