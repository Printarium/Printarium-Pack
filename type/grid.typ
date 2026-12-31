#let night = color.spot("Night", rgb("#182737")).tint(100%)
#let ember = color.spot("Ember", rgb("#EB481B")).tint(100%)
#let white = cmyk(0%, 0%, 0%, 0%)
#let roman = "Libertinus Serif"

// Positions in mm from the top left. y is the top of the capital letters.
#let put(x, y, value, size, ink: night, bold: false, track: 0, face: roman,
         right: false, limit: 0) = context {
  let word(s) = box(text(value, font: face, size: s * 1mm, fill: ink,
    weight: if bold { 700 } else { 400 }, tracking: track * 1em,
    top-edge: "cap-height", bottom-edge: "baseline", ligatures: false))
  let w = measure(word(size)).width
  let k = if limit > 0 { calc.min(1, limit * 1mm / w) } else { 1 }
  place(top + left, dx: x * 1mm - if right { w * k } else { 0pt },
    dy: y * 1mm, word(size * k))
}
#let title = put.with(bold: true, track: -0.04)
#let cap(x, y, s, ..args) = put(x, y, s, 2.65, bold: true, track: 0.1, ..args)
#let rule(x, y, w, ink: night) = place(top + left, dx: x * 1mm, dy: y * 1mm,
  line(length: w * 1mm, stroke: 0.18mm + ink))
#let sheet(w, h, body) = page(width: w * 1mm, height: h * 1mm,
    margin: 0pt, fill: none, body)

#let ring(x, y, r, ink: white, weight: 0.2) = place(top + left, dx: (x - r) * 1mm,
  dy: (y - r) * 1mm, circle(radius: r * 1mm, fill: none, stroke: weight * 1mm + ink))

#let setup(lang, heading, line1, line2, font: roman) = sheet(85.6, 54)[
  #cap(5, 5, "PRINTARIUM", ink: white)
  #cap(80.6, 5, lang, ink: white, right: true)
  #rule(5, 11, 75.6, ink: white)
  #title(5, 17, heading, 6.4, face: font, limit: 48, ink: white)
  #put(5, 27, line1, 3.7, face: font, limit: 48, ink: white)
  #put(5, 33, line2, 3.7, face: font, limit: 48, ink: white)
  #rule(5, 43, 75.6, ink: white)
  #cap(5, 47, "WINDOWS    /    MACOS    /    LINUX", ink: white)
  #cap(80.6, 47, "SOURCE", ink: white, right: true)
]
