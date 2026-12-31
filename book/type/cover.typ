#import "grid.typ": *
#set document(date: none, title: "Printarium User Guide / Cover")

// Exterior. The right panel receives the die and varnish in PF.
#sheet(width: 296)[
  #cap(16, 15, "PRINTARIUM")
  #cap(132, 15, "USER GUIDE", right: true)
  #rule(16, 22, 132, 22)
  #for i in range(6) {
    let x = 16 + i * 13
    poly(((x, 50), (x + 49, 76), (x + 34, 102)), night.tint((i + 1) * 15%))
  }
  #title(15.5, 128, "Where is the orange?", 9.4)
  #lines(16, 143, (
    "Close the book. Look at the wings.",
    "Open it again and watch where the colour goes.",
  ))
  #rule(16, 182, 132, 182)
  #cap(16, 190, "A5     /     32 PAGES     /     2 INKS")
  #cap(164, 15, "PRINTARIUM PACK")
  #cap(280, 15, "SOURCE EDITION", right: true)
  #rule(164, 22, 280, 22)
  #title(163, 165, "Printarium", 19.5, limit: 117)
  #word(164, 185, "User guide", 5.7)
]

// Inside front on the left. The two apertures occupy x = 76 to 120 mm.
#sheet(width: 296)[
  #cap(16, 15, "ON THE COVER")
  #rule(16, 22, 132, 22)
  #title(15, 33, "Look through.", 12.8)
  #lines(16, 64, (
    "Both wings are cut",
    "from this cover.",
    "The orange ink is",
    "on page one.",
  ))
  #lines(16, 97, (
    "Hold the cover",
    "against the light.",
    "Then lay it back",
    "on the first page.",
  ))
  #rule(16, 182, 132, 182)
  #cap(16, 190, "TWO WINDOWS")
  #cap(132, 190, "ONE CREASE", right: true)
  #cap(164, 15, "QUICK REFERENCE")
  #rule(164, 22, 280, 22)
  #title(163, 33, "At the terminal", 12.8)
  #for (i, row) in (
    ("Check the file", "prtm check card.pf"),
    ("List the proposed output", "prtm build card.pf --plan --json"),
    ("Write a ZIP archive", "prtm build card.pf --out card.zip"),
    ("Show the ink plates", "prtm build card.pf --view plates"),
    ("Build the project in this folder", "prtm build"),
  ).enumerate() {
    cap(164, 59 + 24 * i, upper(row.first()), color: red)
    word(164, 66 + 24 * i, row.last(), 5.3)
  }
  #rule(164, 182, 280, 182)
  #cap(164, 190, "PRINTARIUM")
  #cap(280, 190, "SOURCE EDITION", right: true)
]
