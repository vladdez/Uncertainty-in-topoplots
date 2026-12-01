# Project instructions

## Journal compilation

- Compile `The Art of Uncertain Topoplots/journal.typ` only through
  `scripts/compile-journal.ps1`.
- Do not invoke `typst compile` or `quarto typst compile` directly for the journal.
  The wrapper first runs `scripts/wrap-journal-prose-width.ps1`, which reflows ordinary
  manuscript prose to 92 characters, and then compiles the PDF.
- In VS Code, the default build task (`Ctrl+Shift+B`) invokes this wrapper.
- Figures: the paper's and supplement's images come from `figures/print/` (vector PDFs laid
  out at their final size, 504 pt full width or 246 pt one column). The wrapper copies every
  `image("figures/...")` from there into the journal's `figures/` folder; never edit or add
  files there by hand. Site images live in `figures/site/`; the survey screenshots the
  Figure 3 panels are cut from live in `figures/screenshots/`; flags and software logos
  (labels of the participant figure) in `figures/icons/`.
- Compile other Typst documents normally unless they receive their own wrapper.
