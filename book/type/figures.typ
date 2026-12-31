#import "grid.typ": *

#let guide(n, section, heading, body) = sheet({
  folio(n, section)
  title(14, 30, heading, 11.8, limit: 119)
  body
})

#let note(y, ..rows) = lines(15, y, rows.pos(), size: 4.35, leading: 6.2)
#let tag(y, label) = cap(15, y, label, color: red)
#let code(y, label, ..rows) = {
  tag(y, label)
  slab(15, y + 6, 118, 6 + 6 * rows.pos().len(), color: night.tint(6%))
  for (i, s) in rows.pos().enumerate() {
    word(19, y + 11 + 6 * i, s, 4.15, limit: 110)
  }
}

#let side(x, y, a, b) = {
  slab(x, y, 24, 34, color: pale)
  slab(x + 24, y, 24, 34, color: ember.tint(18%))
  rule(x + 24, y, x + 24, y + 34, weight: 0.4)
  title(x + 4, y + 23, str(a), 9)
  title(x + 44, y + 23, str(b), 9, color: red, right: true)
}

// The fold at x = 148 on page 16 meets x = 0 on page 17.
#let centre(left) = sheet({
  let flip = if left { -1 } else { 1 }
  let x = if left { 148 } else { 0 }
  cap(15, 13, if left { "THE CENTRE" } else { "FOLD" }, color: red)
  cap(133, 13, if left { "16" } else { "17" }, right: true)
  rule(15, 19, 133, 19)
  let edge(i) = (x + flip * (135 - 8 * i - i * i * 0.7), 35 + 14 * i)
  for i in range(7) {
    let c = if calc.odd(i) { night.tint((i + 3) * 10%) } else { red }
    poly(((x, 74 + 9 * i), edge(i), edge(i + 1), (x, 144)), c)
  }
  poly(((x, 55), (x + flip * 19, 126), (x + flip * 26, 168), (x, 144)), ink)
  title(15, 181, if left { "Pages 16 and 17" } else { "share one sheet." }, 12, limit: 117)
})
