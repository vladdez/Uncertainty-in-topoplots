// Small maps at the start of each Design Space subsection (journal.typ, §4), one page
// per design, in the order of design_maps.json: basic, adjacent, corners, range,
// markers, ci, hop.
//
// make_design_maps.jl (UnfoldMakie worktree) draws the maps without legends or details
// and writes each map's box (pt, origin top left) to design_maps.json. This file cuts the
// maps out and scales them to one height. Build with scripts/compose-design-maps.ps1,
// which writes each page to figures/print/design_map_<name>.pdf.

#let data = json("design-maps/design_maps.json")

// --- Layout settings ---------------------------------------------------------------
#let map-height = 40pt   // every small map, whatever its width
#let part-gap = 3pt      // between the parts of one map (the two maps of adjacent plots)
#let key-size = 12pt     // bivariate colour grid (role "key"), width
#let key-overlap = 0.3   // share of the grid's width that reaches into the map's box

#set page(width: auto, height: auto, margin: 0pt)

// One part (a box in the source PDF), scaled by s.
#let part(m, p, s) = {
  let (pw, ph) = data.pages.at(m.file)
  box(width: p.w * s * 1pt, height: p.h * s * 1pt, clip: true,
    place(top + left, dx: -p.x * s * 1pt, dy: -p.y * s * 1pt,
      image("design-maps/" + m.file, width: pw * s * 1pt, height: ph * s * 1pt)))
}

// A map is one or more map parts, all scaled by one factor so the tallest is map-height
// high, set side by side and centred vertically. A bivariate map also has a key part,
// its colour grid, set at the bottom right; it reaches key-overlap of its width into
// the map's box (the empty corner beside the round head).
#let cut(m) = {
  let maps = m.parts.filter(p => p.role == "map")
  let keys = m.parts.filter(p => p.role == "key")
  let s = map-height / (calc.max(..maps.map(p => p.h)) * 1pt)
  let body = stack(dir: ltr, spacing: part-gap, ..maps.map(p => box(height: map-height,
    align(horizon, part(m, p, s)))))
  if keys.len() == 0 { return body }
  let k = keys.first()
  let body-w = maps.map(p => p.w * s * 1pt).sum() + part-gap * (maps.len() - 1)
  box(width: body-w + key-size * (1 - key-overlap), height: map-height, {
    place(top + left, body)
    place(bottom + right, part(m, k, key-size / (k.w * 1pt)))
  })
}

#for (i, m) in data.maps.enumerate() {
  if i > 0 { pagebreak() }
  cut(m)
}
