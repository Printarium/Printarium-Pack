entry Read "book.pf"
entry Press "sheets.pf"
entry Guide "guide.pf"
entry Window "window.pf"

typst "type/book.typ"
  inputs ["type/grid.typ", "type/figures.typ"]
typst "type/cover.typ"
  inputs ["type/grid.typ"]

export manual from Guide.manual

export cover from Read.cover
  take all
  map varnish layer "Varnish" spot "Varnish"

export body from Read.body
export sheets from Press.body
