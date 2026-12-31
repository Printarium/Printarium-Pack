// Distances in millimetres from the top left. Text sits on its cap line.
#let night = color.spot("Night", rgb("#182737"))
#let ember = color.spot("Ember", rgb("#EB481B"))
#let ink = night.tint(100%)
#let red = ember.tint(100%)
#let paper = cmyk(0%, 0%, 0%, 0%)
#let pale = night.tint(15%)

#let sheet(body, width: 148) = page(width: width * 1mm, height: 210mm,
  margin: 0pt, fill: none, body)

#let put(x, y, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, body)
#let xy(p) = (p.first() * 1mm, p.last() * 1mm)
#let poly(points, fill) = put(0, 0, polygon(..points.map(xy), fill: fill, stroke: none))
#let rule(x, y, x2, y2, color: ink, weight: 0.2) = put(x, y,
  line(end: xy((x2 - x, y2 - y)), stroke: weight * 1mm + color))
#let disc(x, y, r, color: ink) = put(x - r, y - r, circle(radius: r * 1mm, fill: color, stroke: none))
#let slab(x, y, w, h, color: ink) = put(x, y,
  rect(width: w * 1mm, height: h * 1mm, fill: color, stroke: none))

#let word(x, y, s, size, color: ink, bold: false, track: 0, right: false, limit: 0) = context {
  let run(d) = box(text(s, font: "Libertinus Serif", size: d * 1mm, fill: color,
    weight: if bold { 700 } else { 400 }, tracking: track * 1em,
    top-edge: "cap-height", bottom-edge: "baseline", ligatures: false))
  let w = measure(run(size)).width
  let scale = if limit > 0 { calc.min(1, limit * 1mm / w) } else { 1 }
  put(x - if right { w * scale / 1mm } else { 0 }, y, run(size * scale))
}
#let title = word.with(bold: true, track: -0.04)
#let cap(x, y, s, ..args) = word(x, y, s, 2.8, bold: true, track: 0.11, ..args)
#let lines(x, y, items, size: 4.55, leading: 6.25, color: ink) = {
  for (i, s) in items.enumerate() {
    word(x, y + i * leading, s, size, color: color)
  }
}

#let two(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let folio(n, section) = {
  let verso = calc.even(n)
  cap(if verso { 15 } else { 133 }, 13, section, right: not verso)
  cap(if verso { 133 } else { 15 }, 13, "PRINTARIUM   /   SOURCE EDITION", color: red, right: verso)
  rule(15, 19, 133, 19)
  let x = if verso { 30 } else { 15 }
  rule(x, 195, x + 103, 195, color: pale)
  let tick = x + (n - 1) * 103 / 31
  poly(((tick - 1.4, 193.6), (tick + 1.4, 193.6), (tick, 196.4)), red)
  title(if verso { 15 } else { 133 }, 193, two(n), 5.1, right: not verso)
}

// A compact version for figures. The full-size cover is cut in PF.
#let swallow(x, y, k, wings: red, body: ink) = {
  let path(points, fill) = poly(points.map(p => (x + k * p.first(), y + k * p.last())), fill)
  path(((8, 13), (50, 36), (37, 58)), wings)
  path(((6, 37), (32, 64), (21, 83)), wings)
  path(((21, 91), (58, 29), (81, 29), (96, 45), (74, 45), (59, 74)), body)
}
