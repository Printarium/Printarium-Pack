#import "grid.typ": *
#import "figures.typ": *
#set document(date: none, title: "Printarium User Guide", author: "Printarium")

#sheet[
  #folio(1, "USER GUIDE")
  #disc(54, 96, 46, color: red)
  #for i in range(4) {
    swallow(102 + 7 * i, 108 - 18 * i, 0.23 - i * 0.04, wings: ink)
  }
  #title(14, 159, "Printarium", 13)
  #word(15, 175, "User guide     /     Source edition", 5.2)
]

#guide(2, "CONTENTS", "Find your place")[
  #note(50,
    "Printarium turns a paper design into print files, dies",
    "and previews. Start with the sample folding card.",
    "You can build it before you write a line of source.")
  #for (i, row) in (
    (3, "Get the source"),
    (4, "Install on Windows, macOS or Linux"),
    (7, "Set up VS Code and Codex"),
    (10, "Build the sample card"),
    (16, "See the centre fold"),
    (18, "Write a PF file and a project"),
    (24, "Prepare artwork and booklet sheets"),
    (28, "Look up a function"),
    (31, "Find a fault or a reference"),
  ).enumerate() {
    let y = 79 + 12 * i
    rule(15, y - 4, 133, y - 4, color: pale)
    title(15, y, two(row.first()), 5.5, color: red)
    word(31, y, row.last(), 4.9)
  }
]

#guide(3, "DOWNLOAD", "Get the source")[
  #note(50,
    "Scan the QR code on the card or open the address",
    "below. Choose Code, then Download ZIP. Extract the",
    "archive to a folder you can write to.")
  #code(76, "PRINTARIUM SOURCE",
    "https://github.com/Printarium/Printarium")
  #tag(103, "CHECK THE SOURCE")
  #note(111,
    "Open the folder with Cargo.toml and Cargo.lock.",
    "In skills/printarium/assets/card.pf, look for",
    "color.black() on the inks line. It identifies the",
    "sample used throughout this guide.")
  #tag(139, "BUILD THE FULL VERSION")
  #note(147,
    "Install stable Rust and Cargo from rustup.rs. Follow",
    "page 4 on Windows or page 5 on macOS and Linux.",
    "The full build includes Typst for the booklet on page 24",
    "and the language server for VS Code.")
]

#guide(4, "INSTALL", "Windows")[
  #tag(50, "PREPARE THE BUILD TOOLS")
  #note(58,
    "If the Rust installer asks for the Visual Studio build",
    "tools, install Desktop development with C++ and a",
    "Windows SDK. Finish installing Rust.")
  #note(84,
    "In File Explorer, open the folder with Cargo.toml.",
    "Type powershell in the address bar and press Enter.")
  #code(103, "POWERSHELL",
    "cargo install --path . --locked --all-features",
    "Get-Command prtm -All",
    "prtm check skills/printarium/assets/card.pf")
  #tag(143, "CHECK THE PATH")
  #note(151,
    "Cargo normally puts prtm.exe in .cargo\\bin under",
    "your user folder. Check the first path listed above.",
    "If a different copy runs, see page 31. Once the sample",
    "passes, turn to page 6.")
]

#guide(5, "INSTALL", "macOS and Linux")[
  #tag(50, "SYSTEM TOOLS")
  #note(58,
    "Rust needs a linker. On a Mac, install the Xcode",
    "Command Line Tools. On Linux, use your system’s",
    "build tools. Run the command for your system if needed.")
  #code(82, "MACOS", "xcode-select --install")
  #code(106, "DEBIAN AND UBUNTU", "sudo apt install build-essential")
  #note(132,
    "Open a new terminal in the folder with Cargo.toml.")
  #code(144, "INSTALL AND CHECK THE SAMPLE",
    "cargo install --path . --locked --all-features",
    "command -v prtm",
    "prtm check skills/printarium/assets/card.pf")
  #note(181, "The usual path ends in /.cargo/bin/prtm. See page 31.")
]

#guide(6, "INSTALL", "A working folder")[
  #note(50,
    "Create a folder named sample. Copy card.pf and",
    "Printarium.pm from skills/printarium/assets in the",
    "source folder. Open a terminal in sample.")
  #tag(79, "SAMPLE")
  #for (i, item) in (
    ("card.pf", "Paper shape, folds and artwork"),
    ("Printarium.pm", "Named exports for this project"),
    ("build/", "Artwork and technical layers"),
    ("review/", "Proofs, plates and models"),
  ).enumerate() {
    let y = 92 + 13 * i
    rule(18, 85, 18, y + 1, color: pale)
    rule(18, y + 1, 23, y + 1, color: pale)
    word(27, y, item.first(), 4.65, bold: true, color: if i < 2 { ink } else { red })
    word(65, y, item.last(), 4.15)
  }
  #note(153,
    "The orange folders appear when you run commands.",
    "For a first build, turn to page 10. To set up an editor",
    "or a coding agent first, continue on the next page.")
]

#guide(7, "EDITOR", "VS Code")[
  #note(50,
    "Use VS Code 1.90 or later, Node.js 24 and npm.",
    "Open a terminal in editors/vscode in the source folder.")
  #code(70, "PACKAGE THE EXTENSION",
    "npm ci",
    "npm run package")
  #tag(103, "INSTALL FROM VSIX")
  #note(111,
    "In Extensions, open the view’s … menu and choose",
    "Install from VSIX… Select build/printarium.vsix in",
    "the project root. Open sample, then open card.pf.")
  #tag(139, "SELECT AN EXECUTABLE")
  #note(147,
    "The extension looks for prtm on PATH. To choose a",
    "specific copy, set printarium.executablePath to its",
    "full path in User Settings. In the Command Palette,",
    "run Printarium: Restart Language Server.")
]

#guide(8, "EDITOR", "Edit a card")[
  #note(50,
    "In a trusted workspace, hover over size in card.pf",
    "to read its signature. Change 40mm to 40 in the first",
    "line. The language server flags a unit mismatch.")
  #code(77, "RESTORE THE LENGTH BEFORE SAVING",
    "input w: Length = 40mm")
  #note(104,
    "Create trial.pf and type pfpart. Choose the snippet",
    "and press Tab to move between fields. Insert a line",
    "above the card and try pffrom to import a function.")
  #tag(132, "SNIPPETS TO TRY")
  #for (i, row) in (
    ("pfjoin", "Join two named panels with a crease."),
    ("pffor", "Generate an array over a range."),
    ("pfimport", "Import a module under an alias."),
    ("pffrom", "Select names from a module."),
    ("pmentry", "Name a PF file in the project."),
    ("pmexport", "Export a group to PDF."),
  ).enumerate() {
    word(15, 143 + 8 * i, row.first(), 4.6, bold: true)
    word(42, 143 + 8 * i, row.last(), 4.35)
  }
]

#guide(9, "CODEX", "Add the skill")[
  #note(50,
    "If you work with Codex, install the Printarium skill to",
    "give it the PF and PM references, sample card and",
    "commands for inspecting output.")
  #code(76, "FOLDER IN THE PRINTARIUM SOURCE",
    "skills/printarium")
  #note(102,
    "Copy the whole printarium folder into .codex/skills",
    "under your home directory. Create the parent folders",
    "if needed. Check the path below, then restart Codex.")
  #code(127, "FILE UNDER YOUR HOME DIRECTORY",
    ".codex/skills/printarium/SKILL.md")
  #tag(153, "TRY THIS IN THE SAMPLE FOLDER")
  #note(161,
    "“Use $printarium to make a copy of card.pf with two",
    "35 × 45 mm panels. Build the copy and show me the",
    "trim size, the ink plates and the folded model.”")
]

#guide(10, "SAMPLE", "Your first build")[
  #note(50,
    "Run the first command in the sample folder to check",
    "names, types and units in the PF file. The second",
    "command builds the card and writes the PDFs.")
  #code(76, "TERMINAL",
    "prtm check card.pf",
    "prtm build card.pf")
  #tag(108, "BUILD    /    ARTWORK")
  #word(15, 116, "card.pdf", 6, bold: true)
  #note(127,
    "The front carries two patches. The file has one page",
    "because the back of this card has no artwork.")
  #tag(149, "BUILD    /    MARKS")
  #word(15, 157, "card-marks.pdf", 6, bold: true)
  #note(168,
    "The outer rectangle cuts the card free. A vertical line",
    "through the middle marks the crease.")
]

#guide(11, "SAMPLE", "Measure the card")[
  #note(50,
    "Each panel is 40 mm wide and 50 mm tall. The strip",
    "below is drawn at actual size. The thin line marks the",
    "fold shared by both panels.")
  #for x in (34, 114) {
    rule(x, 78, x, 83)
  }
  #rule(34, 80, 114, 80)
  #cap(80, 74, "80 MM", right: true)
  #slab(34, 86, 80, 50, color: pale)
  #slab(39, 91, 30, 40)
  #slab(79, 91, 30, 40, color: red)
  #rule(74, 86, 74, 136)
  #cap(60, 110, "BLACK", color: paper, right: true)
  #cap(104, 110, "LAKE BLUE", color: paper, right: true)
  #note(150,
    "A 5 mm inset on all four edges leaves a 30 × 40 mm",
    "patch on each panel. This diagram uses the guide’s",
    "two inks. Open the print PDF to see the actual colours.")
]

#guide(12, "SAMPLE", "Read the layers")[
  #note(50,
    "Open card.pf. The two input lines set the panel size.",
    "Follow w through the file. It sets the start of the second",
    "panel as well as the width of both patches.")
  #code(76, "CARD.PF    /    REPLACE THE INKS LINE",
    "blue = color.ink(\"Lake Blue\", rgb(\"#12659A\"))",
    "inks = [color.black(), color.tint([(blue, 0.5)])]")
  #note(109,
    "The sample uses spot for full strength. Replace the",
    "inks line with these two lines. Keep the same plate",
    "name and screen colour. The tint of 0.5 halves the",
    "coverage. Save a copy as half.pf beside the original.")
  #code(144, "COMPARE THE TWO PRINTS",
    "prtm build half.pf --out half")
  #note(169,
    "Compare half/card.pdf with the first build in build/.",
    "Only the right patch changes.")
]

#guide(13, "SAMPLE", "Proof and plates")[
  #code(50, "TERMINAL",
    "prtm build card.pf --view proof",
    "prtm build card.pf --view plates")
  #tag(83, "REVIEW    /    PROOF    /    CARD")
  #note(91,
    "Open card-front.pdf for a full-size view. Compare the",
    "fold with card-tool.pdf. The crease runs between the",
    "patches without crossing either one.")
  #tag(119, "REVIEW    /    PLATES    /    CARD")
  #for i in range(2) {
    let x = 15 + i * 63
    slab(x, 129, 48, 30, color: pale)
    slab(x + 3 + 24 * i, 132, 18, 24)
    cap(x, 164, if i == 0 { "BLACK" } else { "LAKE BLUE" })
  }
  #note(175, "Each ink has its own PDF and PNG. The preview",
    "combines both inks for a quick comparison.")
]

#guide(14, "SAMPLE", "Raise the fold")[
  #code(50, "TERMINAL",
    "prtm build card.pf --view model")
  #note(77,
    "Open review/model/card/model.glb in a 3D viewer.",
    "Look along the crease. The panels meet at 90 degrees.")
  #for (i, a) in (90deg, 0deg).enumerate() {
    let x = 45 + i * 60
    rule(x - 23, 123, x, 123, weight: 1.2)
    rule(x, 123, x + 23 * calc.cos(a), 123 - 23 * calc.sin(a), color: red, weight: 1.2)
    disc(x, 123, 1.8)
    cap(x - 5, 131, if i == 0 { "90°" } else { "0°" })
  }
  #code(141, "CARD.PF    /    REPLACE THE STOCK LINE",
    "stock = form.pose(bifold(size(w, h)), [(0, 1, 0deg)])")
  #note(166,
    "Build the model again. The panels now lie flat. The",
    "crease stays in the die. Restore the original stock line.")
]

#guide(15, "SAMPLE", "One layered PDF")[
  #note(50,
    "Open Printarium.pm beside card.pf. The entry names",
    "the file. Card.card selects the card group it emits.",
    "The indented take line includes all its marks.")
  #code(76, "PRINTARIUM.PM",
    "entry Card \"card.pf\"",
    "export card from Card.card",
    "  take all")
  #code(112, "TERMINAL",
    "prtm build --out layered")
  #tag(139, "LAYERED    /    CARD.PDF")
  #note(147,
    "In the Layers panel of a PDF viewer, hide Cut and",
    "Crease to see the artwork. Switch them back on and",
    "hide Artwork to see the die. The file also identifies",
    "the cut and crease as ISO 19593-1 processing steps.",
    "Page 23 adds a finish to a similar file.")
]

#centre(true)
#centre(false)

#guide(18, "WRITE A CARD", "Two squares")[
  #note(50,
    "Create an empty folder named squares. Start square.pf",
    "with the lines below. Append the blocks on page 19 to",
    "finish the file. Use a plain text editor and straight quotes.")
  #code(77, "SQUARE.PF    /    GEOMETRY",
    "input w: Length = 30mm",
    "panels = for i in 0..2",
    "  paper.rect((i * w, 0mm), (w, w))",
    "crease = paper.join(0, 1, 90deg, mark = \"crease\")",
    "blank = form.fold(panels, [crease])")
  #note(128,
    "Indent the rectangle by two spaces. The loop makes a",
    "square for i = 0 and another for i = 1. Each square",
    "starts at (i × w, 0 mm). The next line returns to the",
    "left margin, ending the loop.")
  #note(164,
    "The two panels meet at x = 30 mm. The crease joins",
    "face 0 to face 1. Its angle sets the folded pose.")
]

#guide(19, "WRITE A CARD", "Put ink on paper")[
  #code(50, "SQUARE.PF    /    ARTWORK",
    "left = draw.fill(panels[0], color.black())",
    "ink = color.ink(\"Ember\", color.rgb(\"#EB481B\"))",
    "orange = color.tint([(ink, 1.0)])",
    "right = draw.fill(panels[1], orange)")
  #note(96,
    "A fill combines a region and a colour to make a layer.",
    "Use the panel shapes again so both fills follow any",
    "change to w. Place the two layers on the front.")
  #code(122, "SQUARE.PF    /    OUTPUT",
    "emit square = [part(blank, front = [left, right])]")
  #code(146, "TERMINAL",
    "prtm check square.pf",
    "prtm build square.pf")
  #note(177, "Open build/square.pdf. Its trim is 60 × 30 mm.")
]

#guide(20, "PF SYNTAX", "Read an expression")[
  #tag(50, "VALUES AND UNITS")
  #note(58,
    "In PF, 30 is an integer, 30mm is a length and 30deg is",
    "an angle. The expression i * w multiplies an integer by",
    "a length. The result is a length you can use in a point.")
  #tag(86, "PAIRS AND ARRAYS")
  #note(94,
    "Parentheses pair coordinates or dimensions. Square",
    "brackets hold an ordered list. panels[0] selects its first",
    "item. The range 0..2 stops before 2.")
  #tag(122, "NAMES AND ARGUMENTS")
  #note(130,
    "An input has a type and a default that a project can",
    "override. An equals sign binds a name to a value.",
    "A call can supply arguments by position or by name.")
  #code(157, "EXCERPT    /    NAMED ARGUMENT",
    "paper.join(0, 1, 90deg, mark = \"crease\")")
]

#guide(21, "PROJECT", "Two sizes, one file")[
  #note(50,
    "Save Printarium.pm next to square.pf. Card uses the",
    "default width. Only Mini overrides w. Both entries emit",
    "a group called square. Give each export its own name.")
  #code(76, "PRINTARIUM.PM",
    "entry Card \"square.pf\"",
    "entry Mini \"square.pf\"",
    "  w = 25mm",
    "export full from Card.square",
    "export tiny from Mini.square")
  #code(124, "TERMINAL    /    RUN IN SQUARES",
    "prtm check",
    "prtm build --plan --json --out both",
    "prtm build --out both")
  #note(163,
    "The plan lists files before writing them. Compare",
    "both/full.pdf at 60 × 30 mm with both/tiny.pdf at",
    "50 × 25 mm. Each export takes the artwork by default.")
]

#guide(22, "PROJECT", "Add a gloss finish")[
  #note(50,
    "Replace the last line of square.pf. Use the right panel",
    "for both the orange fill and the varnish.")
  #code(69, "SQUARE.PF    /    REPLACE THE EMIT",
    "emit square = [part(",
    "  blank",
    "  front = [left, right]",
    "  marks = [finish.varnish(panels[1])]",
    ")]")
  #code(114, "PRINTARIUM.PM    /    APPEND",
    "export gloss from Card.square",
    "  take varnish",
    "  format mask-pdf")
  #code(149, "TERMINAL", "prtm build --export gloss --out masks")
  #note(175,
    "Open masks/gloss.pdf. The black square on the right",
    "shows where the varnish covers the paper.")
]

#guide(23, "PROJECT", "Collect the layers")[
  #note(50,
    "Append another export to Printarium.pm. Use take to",
    "choose content for this file and map to name the gloss",
    "layer and its technical colour.")
  #code(77, "PRINTARIUM.PM    /    APPEND",
    "export together from Card.square",
    "  take art cut crease varnish",
    "  map varnish layer \"Gloss\" spot \"SpotUV\"")
  #code(112, "TERMINAL",
    "prtm build --export together --out layers")
  #note(139,
    "Open layers/together.pdf. Toggle Gloss and check",
    "that its mask sits over the orange square.")
  #note(162,
    "Run prtm build --out set to write all four PDFs.",
    "Use prtm build square.pf --out solo to build the",
    "design alone, with its default size and filenames.")
]

#guide(24, "BOOKLET", "Number the pages")[
  #note(50,
    "Start in a new folder named booklet-test. Save this",
    "short Typst document as book.typ. It puts a large",
    "number in the centre of each of 32 A5 pages.")
  #code(76, "BOOK.TYP",
    "#set page(width: 148mm, height: 210mm)",
    "#for n in range(1, 33) {",
    "    if n > 1 { pagebreak() }",
    "    align(center + horizon, text(size: 42pt, str(n)))",
    "}")
  #code(126, "READER.PF", "emit reader = art.pages(\"book.typ\")")
  #code(150, "TERMINAL", "prtm build reader.pf")
  #note(175, "Open build/reader.pdf and skim from 1 to 32.")
]

#guide(25, "BOOKLET", "Make the sheets")[
  #note(50,
    "Save both files beside book.typ. The reader group",
    "keeps the pages in order. The saddle module pairs",
    "them for printing on both sides of each sheet.")
  #code(76, "BOOK.PF",
    "from std.binding import saddle",
    "pages = art.pages(\"book.typ\")",
    "emit reader = pages",
    "emit sheets = saddle.impose(pages)")
  #code(116, "PRINTARIUM.PM",
    "entry Book \"book.pf\"",
    "export reader from Book.reader",
    "export sheets from Book.sheets")
  #code(150, "TERMINAL", "prtm build --out booklet")
  #note(175,
    "In booklet/, open reader.pdf and sheets.pdf side by",
    "side. Compare the first page of each file.")
]

#guide(26, "BOOKLET", "Follow the pairs")[
  #side(15, 53, 32, 1)
  #side(85, 53, 2, 31)
  #tag(93, "SHEET 1    /    OUTSIDE")
  #cap(85, 93, "SHEET 1    /    INSIDE", color: red)
  #note(106,
    "On the first sheet, page 32 sits to the left of page 1.",
    "Turn the sheet over. Page 2 backs page 1 and page 31",
    "backs page 32. Every pair adds up to 33.")
  #side(15, 136, 18, 15)
  #side(85, 136, 16, 17)
  #tag(176, "SHEET 8    /    OUTSIDE")
  #cap(85, 176, "SHEET 8    /    INSIDE", color: red)
]

#guide(27, "BOOKLET", "Fold a dummy")[
  #note(50,
    "Print sheets.pdf double-sided at actual size on stock",
    "that holds a 296 × 210 mm spread. Turn on the short",
    "edge for these landscape sheets. Leave booklet mode",
    "off in the printer dialog. The pages are already paired.")
  #tag(85, "NEST THE SHEETS")
  #note(93,
    "Fold each sheet down the middle. Set sheet 1 outside",
    "and slip sheet 2 into it. Continue up to sheet 8. Turn",
    "through the dummy. The centre should read 16 and 17,",
    "just like the wings at the centre of this guide.")
  #tag(128, "TRY YOUR OWN PDF")
  #note(136,
    "Copy a PDF of equal-size pages into the folder as",
    "text.pdf. Change the pages line and build again. The",
    "saddle module adds blank pages at the end to reach a",
    "multiple of four. The reader keeps its original length.")
  #code(169, "BOOK.PF    /    REPLACE ONE LINE",
    "pages = art.pages(\"text.pdf\")")
]

#guide(28, "API REFERENCE", "Paper and folds")[
  #note(50,
    "These signatures describe parameters, defaults and",
    "return types. For runnable source, see pages 18–19.",
    "Brackets around a type denote an array.")
  #code(76, "PAPER    /    SHAPE AND JOINT",
    "paper.rect(at: Point, size: Size): Region",
    "paper.flat(size: Size, thickness: Length = 0mm): Blank",
    "paper.join(a: Int, b: Int, angle: Angle,",
    "    mark: Text = \"\"): Joint")
  #code(118, "FORM    /    FOLDED BLANK",
    "form.fold(faces: [Region], joints: [Joint] = [],",
    "    thickness: Length = 0mm, radius: Length = 0mm): Blank")
  #code(150, "PART    /    ARTWORK AND STEPS",
    "part(blank: Blank, front: [Layer] = [],",
    "    reverse: [Layer] = [], marks: [Step] = [],",
    "    placed: [Placement] = [], checks: [Check] = []): Part")
]

#guide(29, "API REFERENCE", "Ink and finish")[
  #code(50, "COLOR    /    NAMED INK AND COVERAGE",
    "color.ink(name: Text, alternate: Color?): Ink",
    "color.tint(parts: [(Ink, Real)]): Color")
  #note(81,
    "A trailing ? indicates an optional argument. Each",
    "entry in parts pairs an ink with its tint from 0.0 to 1.0.")
  #code(101, "DRAW    /    ARTWORK",
    "draw.fill(region: Region, color: Color,",
    "    overprint: Bool = false): Layer")
  #code(132, "FINISH    /    VARNISH MASK",
    "finish.varnish(area: Region, side: Side = side.front(),",
    "    id: Text?): Step")
  #note(165,
    "Put layers in front or reverse, in drawing order from",
    "bottom to top. Put the varnish in marks. Select it",
    "with take varnish in a PM export.")
]

#guide(30, "API REFERENCE", "Pages and sheets")[
  #code(50, "ART    /    LOGICAL PAGES",
    "art.pages(file: Text): [Graphic]",
    "art.frame(size: Size, layers: [Layer]): Graphic")
  #note(82,
    "A Graphic carries a size and a layer. Use .size for the",
    "width and height together, or .layer to place the page",
    "in a drawing. A frame clips its layers to the given size.")
  #code(109, "SADDLE    /    BOOKLET IMPOSITION",
    "from std.binding import saddle",
    "saddle.order(n: Int): [(Int, Int)]",
    "saddle.pad(pages: [Graphic]): [Graphic]",
    "saddle.impose(pages: [Graphic]): [Part]",
    "saddle.impose_with_creep(pages: [Graphic],",
    "    increment: Length): [Part]")
  #note(167,
    "Order uses zero-based page indices. For creep, each",
    "successive sheet moves the two images one increment",
    "further towards the fold. The outer sheet stays fixed.")
]

#guide(31, "TROUBLESHOOTING", "Find the fault")[
  #tag(50, "COMMAND NOT FOUND")
  #note(58,
    "In a new terminal, locate prtm with the command for",
    "your system. If several copies exist, check which one",
    "comes first. Put the intended folder earlier on PATH.")
  #code(85, "POWERSHELL", "Get-Command prtm -All")
  #code(110, "ZSH OR BASH", "type -a prtm")
  #tag(136, "MISSING FILE OR WRONG SIZE")
  #note(144,
    "Check the filename extension and your current folder.",
    "For a project, run prtm check beside Printarium.pm.",
    "Read the first diagnostic and its source location. If a",
    "length has lost its unit, restore mm and check again.",
    "Use a fresh --out folder when you switch projects.")
]

#guide(32, "RESOURCES", "Keep at hand")[
  #tag(50, "COMPILER AND MANUAL")
  #word(15, 58, "github.com/Printarium/Printarium", 5.15, bold: true)
  #note(71,
    "Open docs/README.md for the manual. Follow the",
    "PF standard library for signatures or the project guide",
    "for PM exports and file formats.")
  #tag(98, "THE PACK")
  #word(15, 106, "github.com/Printarium/Printarium-Pack", 5.15, bold: true)
  #note(119,
    "Open the Pack sources to see how the cover, the book",
    "and the card fit together. Find the two windows in the",
    "cover die and the circle printed on the first page.")
  #rule(15, 149, 133, 149)
  #swallow(13, 155, 0.32)
  #cap(53, 162, "PRINTARIUM USER GUIDE")
  #word(53, 171, "Source edition     /     Night and Ember", 4.4)
]
