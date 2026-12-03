// Figure 1 (teaser): the six designs, assembled from Makie panels.
//
// make_figure1.jl (UnfoldMakie worktree) draws all six panels on one canvas, without
// panel labels, and writes each panel's box (pt, origin top left) to a JSON file.
// This file cuts the panels out of that PDF and places them on the 504 pt page, with
// the labels. Every gap is set here. Build with scripts/compose-figure1.ps1, which
// copies the panels in and writes figures/print/example_topoplots.pdf.

#let data = json("figure1/figure1_panels.json")
#let src = "figure1/figure1_panels.pdf"
#let P = data.panels

// --- Layout settings (pt) -------------------------------------------------------
#let page-width = 504pt
#let label-size = 9pt    // panel labels, Lato regular, as before
#let label-gap = 2pt     // label to panel
#let row-gap = 4pt       // row 1 to the labels of row 2

#set page(width: page-width, height: auto, margin: 0pt)
// Label boxes from ascender to descender, so "(" is not cut at the page's top edge.
#set text(font: "Lato", size: label-size, top-edge: "ascender", bottom-edge: "descender")

// One panel, cut out of the canvas PDF.
#let panel(p) = box(width: p.w * 1pt, height: p.h * 1pt, clip: true,
  place(dx: -p.x * 1pt, dy: -p.y * 1pt,
    image(src, width: data.width * 1pt, height: data.height * 1pt)))

// Columns: each as wide as its wider panel; the rest of the page width goes into
// two equal gaps. Panels are centred in their column; labels sit at the column's
// left edge.
#let col-w = range(3).map(c => calc.max(P.at(c).w, P.at(c + 3).w) * 1pt)
#let col-gap = (page-width - col-w.sum()) / 2

// One row: labels above, panels below. Within a row, panels keep their vertical
// offsets from the Makie canvas (e.g. the card stack in (f) reaches higher).
#let row(r) = {
  let ps = range(3).map(c => P.at(3 * r + c))
  let y0 = calc.min(..ps.map(p => p.y))
  grid(
    columns: col-w, column-gutter: col-gap, row-gutter: label-gap,
    ..ps.map(p => align(left, text(p.label))),
    ..ps.map(p => align(center + top, pad(top: (p.y - y0) * 1pt, panel(p)))),
  )
}

#row(0)
#v(row-gap, weak: false)
#row(1)
