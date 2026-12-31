#import "grid.typ": *
#set document(date: none, title: "Printarium Pack")

#sheet(152, 214)[
  #place(top + left, dx: 4mm, dy: 4mm, rect(width: 144mm, height: 206mm, fill: night))
  #cap(13, 14, "PRINTARIUM PACK", ink: white)
  #cap(139, 14, "SOURCE EDITION", ink: ember, right: true)
  #rule(13, 22, 126, ink: white)
  #ring(74, 102, 62.5, ink: ember, weight: 0.65)
  #for n in range(36) {
    let a = n * 10deg
    let r = if calc.rem(n, 9) == 0 { 66.3 } else { 65.2 }
    let x = 74 + 64 * calc.cos(a)
    let y = 102 + 64 * calc.sin(a)
    if x < 135 {
      place(top + left, dx: x * 1mm, dy: y * 1mm,
        line(end: ((r - 64) * calc.cos(a) * 1mm, (r - 64) * calc.sin(a) * 1mm),
          stroke: 0.18mm + white))
    }
  }
  #title(12, 173, "Printarium", 20, ink: white, limit: 121)
  #cap(13, 198, "USER GUIDE", ink: white)
  #cap(139, 198, "USB CARD", ink: white, right: true)
]

#sheet(152, 214)[
  #cap(13, 14, "INSIDE THE SLEEVE")
  #cap(139, 14, "SOURCE EDITION", right: true, ink: ember)
  #rule(13, 22, 126)
  #title(12, 35, "Start with the card", 13.2, limit: 126)
  #put(14, 55, "Scan the code on the back of the USB card.", 5.1)
  #put(14, 63, "Open the Printarium source on GitHub.", 5.1)
  #put(14, 71, "Turn to page 3 of the guide to get started.", 5.1)
  #for i in range(8) {
    let x = 28 + 10 * i
    let y = 104 - 3 * i
    place(top + left, dx: x * 1mm, dy: y * 1mm,
      rect(width: 28mm, height: 40mm, fill: white, stroke: night + 0.32mm))
    rule(x + 4, y + 6, 20)
    put(x + 4, y + 11, str(i + 1), 4, ink: ember, bold: true)
  }
  #title(13, 155, "Eight folded sheets", 9.4)
  #put(14, 169, "The centre spread shows how the pages pair up.", 4.6)
  #rule(13, 186, 126)
  #cap(13, 195, "GITHUB.COM / PRINTARIUM")
  #cap(139, 195, "A5", ink: ember, right: true)
]

#sheet(85.6, 54)[
  #cap(5, 5, "PRINTARIUM", ink: white)
  #cap(80.6, 5, "USB", right: true, ink: white)
  #rule(5, 11, 75.6, ink: white)
  #title(4.6, 18, "Printarium", 12.8, ink: white, limit: 74)
  #cap(5, 45, "INSTALLATION", ink: white)
  #cap(80.6, 45, "SOURCE EDITION", right: true, ink: white)
]
#setup("EN", "Install Printarium", "Scan to open the source.", "Start on page 3 of the guide.")
