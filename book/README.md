# Printarium User Guide

[Build the guide](#build-the-guide) · [Saddle stitch](#saddle-stitch) · [Build the full pack](../README.md#build-from-source)

The guide follows one folding card from its first build to a layered print file. The second half shows how to write the card in PF, use PM to make two sizes, and arrange a booklet for saddle stitching.

| Printed pages | Contents |
| --- | --- |
| 1–3 | Contents and source files |
| 4–9 | Install from source on Windows, macOS or Linux, set up VS Code and add the Codex skill |
| 10–15 | Build the sample, measure the trim, inspect the inks and fold the model |
| 16–17 | Centre spread |
| 18–23 | Write a PF file, add a second size and mark a gloss finish |
| 24–27 | Arrange pages on sheets and fold a paper dummy |
| 28–30 | API reference for the functions used in the guide |
| 31–32 | Troubleshooting and further reading |

## Build the guide

[Install the full build of Printarium](../README.md#build-from-source) for Typst and the embedded fonts. The guide is a self-contained project. It needs no card record, extra fonts or printer profile. Run the following in `book/`, beside [Printarium.pm](Printarium.pm).

```sh
prtm check
prtm build
```

Open `build/manual.pdf` for the 36-page digital edition. To print and fold a copy, use `build/cover.pdf` and `build/sheets.pdf`.

| Entry | File under `build/` | What to open it for |
| --- | --- | --- |
| [Guide](guide.pf) | `manual.pdf` | Read on screen. The four cover pages surround the 32 numbered pages. |
| [Read](book.pf) | `cover.pdf` | Inspect both sides of the cover, its cutouts, crease and varnish. |
| [Read](book.pf) | `body.pdf` | Read the A5 pages in order or arrange your own sheets. |
| [Press](sheets.pf) | `sheets.pdf` | Print the 16 sides of eight sheets. |

To build only the digital edition, run `prtm build --export manual --out reader` and open `reader/manual.pdf`. To collect the cover and single pages together, use `prtm build --entry Read --out print.zip`.

For a preview of the cutouts, run `prtm build --entry Window --view artwork` and open `review/artwork/Window/window-001-front.pdf`.

## Saddle stitch

[sheets.pf](sheets.pf) uses `from std.binding import saddle` to load the bundled module. It passes the pages from [book.typ](type/book.typ) to `saddle.impose`. Each output page is one side of a 296 × 210 mm sheet. Print at actual size, duplex, flipping on the short edge.

| Sheet | Front, left and right | Back, left and right |
| --- | --- | --- |
| Outermost | 32 · 1 | 2 · 31 |
| Second | 30 · 3 | 4 · 29 |
| Innermost | 18 · 15 | 16 · 17 |

Fold each sheet down the middle. Nest the sheets in order, add the cover and stitch through the fold. The centre should look like this.

![Pages 16 and 17 on the inside of the innermost sheet](../docs/centre.png)

## Edit the book

[book.typ](type/book.typ) holds the text. [grid.typ](type/grid.typ) sets the page grid and type styles. [figures.typ](type/figures.typ) draws the diagrams. The outer and inner cover artwork lives in [cover.typ](type/cover.typ).

[cover.pf](cover.pf) uses the same two wing paths to cut the printed cover and to show page 1 through the cover in the digital edition. Change the circle on page 1 and rebuild to see how the wings change.
