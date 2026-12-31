# Printarium Pack

An A5 guide, a USB card and a sleeve with a round window. The swallow’s wings are cut through the cover. Their orange comes from the circle on page 1.

[Build from source](#build-from-source) · [Print files](#print-files) · [Assembly](#assembly) · [Build the 36-page guide](book/README.md#build-the-guide)

![The sleeve, the guide and both sides of the USB card](docs/pack.png)

## Build from source

Use a [Printarium source tree](https://github.com/Printarium/Printarium) that supports `Text`, `part(…)` and `instance(key, part, …)`. Use the [matching source tag](https://github.com/Printarium/Printarium/tree/v0.1.0) to reproduce this edition. Its sample in `skills/printarium/assets/card.pf` uses `color.black()` on the inks line.

With stable Rust and a system linker installed, run this beside Printarium’s `Cargo.toml`.

```sh
cargo install --path . --locked --all-features
```

This builds `prtm` with Typst and the fonts for the English edition. In **Printarium Pack**, beside [Printarium.pm](Printarium.pm), check the project and build the English pack.

```sh
prtm check
prtm build --entry EN --record id.json --out EN.zip
```

If the check rejects `Text` or `part`, check which `prtm` is first on your `PATH`. Different builds can report the same version.

The archive contains `sleeve.pdf`, `cover.pdf`, `body.pdf` and `card-EN.pdf`. Open `cover.pdf`. Page 1 shows the outside, with the front cover on the right. Hide **Artwork** to see where to cut the wings, crease the spine and varnish the body of the swallow. Page 2 shows the inside.

The QR code links to the Printarium source. To change its destination, edit `ticket` in [id.json](id.json) and run `prtm build --export card-EN --record id.json --out card-proof`. On the reverse of `card-proof/card-EN.pdf`, the 22 × 22 mm QR frame sits 5 mm from the right edge and has a 1 mm white border.

### Three card editions

[pack.pf](pack.pf) assembles the pieces. The `EN` entry supplies the sleeve, cover and English book block for all three editions. The instructions on the reverse of the card change with the language.

| Entry | Card text | Additional font |
| --- | --- | --- |
| `EN` | [English](type/kit.typ) | — |
| `ZH` | [简体中文](type/zh.typ) | `NotoSansSC-VF.ttf` |
| `JA` | [日本語](type/ja.typ) | `NotoSansJP-VF.ttf` |

For all three editions, set `PRINTARIUM_FONTS` to the absolute path of the directory containing both font files. On Windows it defaults to the system Fonts directory. The first command lists the proposed files. The second writes all six PDFs to `build/`.

```sh
prtm build --record id.json --plan --json
prtm build --record id.json
```

### Print files

| File | Trim (mm) | Contents |
| --- | --- | --- |
| `sleeve.pdf` | 152 × 453.65 | Cut · Crease · Glue |
| `cover.pdf` | 296 × 210 | Cut · Crease · Varnish on the outside |
| `body.pdf` | 148 × 210 | 32 pages in reading order |
| `card-EN.pdf` | 85.6 × 54 | English · Cut |
| `card-ZH.pdf` | 85.6 × 54 | Simplified Chinese · Cut |
| `card-JA.pdf` | 85.6 × 54 | Japanese · Cut |

[Printarium.pm](Printarium.pm) produces native PDFs. For a layered PDF/X-4 archive with the same six filenames, place the CMYK output profile at `profiles/RSWOP.icm` or update the `profile` declaration in [press.pm](press.pm) to point to your own file. The fonts and profile are local inputs.

```sh
prtm build press.pm --record id.json --out layered.zip
```

For separate artwork, dies and masks, use [separate.pm](separate.pm). This project needs the same fonts and no ICC profile.

```sh
prtm build separate.pm --record id.json --out separate.zip
```

The archive contains eleven PDFs. The six artwork files use the names above. The three dies are `sleeve-die.pdf`, `cover-die.pdf` and `card-die.pdf`. The cards share the same outline. In `glue.pdf` and `varnish.pdf`, black indicates full coverage. Each card artwork file includes 3 mm of bleed and a further 1 mm of margin.

## Assembly

1. Cut the two windows in the cover. Apply varnish to the swallow and crease the cover at 148 mm.
2. [Build the guide](book/README.md#build-the-guide) and print `book/build/sheets.pdf` on eight sheets. [Fold and nest them](book/README.md#saddle-stitch) with pages 16 and 17 at the centre. Wrap the cover around them and stitch through the fold.
3. Cut the sleeve, including the 120 mm window and both finger notches. Fold the four creases to 90°. Attach the tab under the front panel along the **Glue** strip.
4. Place the card behind the guide. Slide both into the sleeve with the swallow facing the window.

![The cut cover closed over the orange circle, then lifted away from page 1](docs/window.png)

```sh
prtm build --entry Closed --view model --record id.json
prtm build --entry EN --view plates --record id.json
```

Open `review/model/Closed/model.glb` to inspect the assembled pack. [closed.pf](closed.pf) uses a 2.6 mm book block. Set `thickness` to the thickness of your bound copy. The plate previews in `review/plates/EN/` show the **Night** and **Ember** inks separately.

## Edit the design

| To change | Open |
| --- | --- |
| Sleeve dimensions, creases, glue strip or card outline | [case.pf](case.pf) |
| Printed faces and placement of the QR code | [type/kit.typ](type/kit.typ) and [case.pf](case.pf) |
| Cover windows and varnish | [book/cover.pf](book/cover.pf) |
| Chapters, diagrams and page order | [book/](book/README.md) |
| Parts in each edition | [pack.pf](pack.pf) and [Printarium.pm](Printarium.pm) |
