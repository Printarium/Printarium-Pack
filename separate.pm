entry EN "pack.pf"
entry ZH "pack.pf"
  language = "ZH"
entry JA "pack.pf"
  language = "JA"

typst "book/type/book.typ"
  inputs ["book/type/grid.typ", "book/type/figures.typ"]
typst "book/type/cover.typ"
  inputs ["book/type/grid.typ"]
typst "type/kit.typ"
  inputs ["type/grid.typ"]
typst "type/zh.typ"
  inputs ["type/grid.typ"]
  fonts ["NotoSansSC-VF.ttf"]
typst "type/ja.typ"
  inputs ["type/grid.typ"]
  fonts ["NotoSansJP-VF.ttf"]

export sleeve from EN.sleeve
export cover from EN.cover
export body from EN.body

export card-EN from EN.pass
  bleed 3mm
  margin 1mm

export card-ZH from ZH.pass
  bleed 3mm
  margin 1mm

export card-JA from JA.pass
  bleed 3mm
  margin 1mm

export sleeve-die from EN.sleeve
  take paths

export cover-die from EN.cover
  take paths

// The three cards use the same outline.
export card-die from EN.pass
  take cut

export glue from EN.sleeve
  take glue
  format mask-pdf

export varnish from EN.cover
  take varnish
  format mask-pdf
