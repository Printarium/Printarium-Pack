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

profile press "profiles/RSWOP.icm"

export sleeve from EN.sleeve
  take all
  format x4 press
  map glue layer "Glue" spot "Glue"

export cover from EN.cover
  take all
  format x4 press
  map varnish layer "Varnish" spot "Varnish"

export body from EN.body
  format x4 press

export card-EN from EN.pass
  take all
  format x4 press
  bleed 3mm
  margin 1mm

export card-ZH from ZH.pass
  take all
  format x4 press
  bleed 3mm
  margin 1mm

export card-JA from JA.pass
  take all
  format x4 press
  bleed 3mm
  margin 1mm
