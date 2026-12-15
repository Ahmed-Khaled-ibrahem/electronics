# Reference content

Everything in the app's **Reference** section comes from this folder. No Dart
changes are needed to add, edit or remove content; rebuild the app to ship it.

```
assets/reference/
  folders.yaml        folder list (id, icon, order, title, description)
  items/<id>.en.md    one article per language (English is required)
  items/<id>.ar.md    optional Arabic version (falls back to English)
  images/             pictures and SVG drawings used by articles
  index.json          generated: every article's frontmatter (don't edit)
```

After adding, removing or changing the frontmatter of an article, run
`dart run tool/build_content_index.dart` from the project root. The app reads
`index.json` on first open instead of every Markdown file. If you forget, the
content is still correct (files missing from the index are read directly),
only slower, and debug runs print a warning saying the index is out of date.

## Add an item
1. Create `items/my-part.en.md` (the file name before `.en.md` is the item id:
   lowercase letters, digits and `-`).
2. Start it with frontmatter:
   ```yaml
   ---
   folder: sensors          # must match an id in folders.yaml
   title: My Part
   summary: One line shown in lists and search
   tags: [sensor, i2c]      # searchable
   order: 10                # position inside the folder
   image: images/parts/my-part.jpg   # optional part photo
   ---
   ```
3. Optionally add `items/my-part.ar.md` with its own `title`/`summary` and the
   translated body (`folder`, `tags`, `order` are taken from the English file).

Part photos (`image:`) go in `images/parts/`. The photo shows at the top of
the article (tap to zoom) and as a thumbnail in lists. Until the file exists
the article shows a "Photo coming soon" placeholder (debug builds also print
the expected path), so you can declare the image first and add it later. Use
JPEG on a white background, about 900 px wide, under 150 KB.

Remove an item by deleting its files. Add a folder by adding an entry to
`folders.yaml` (icons: see `lib/core/content/widgets/ref_icons.dart`).

Folder options in `folders.yaml`:
- `section: learn` lists the folder in the app's **Learn** section instead of
  **Reference** (the default). Each section has its own home, search and
  favorites; articles of both can link to each other.
- `credit: {en, ar}` is an attribution line shown under the folder's items and
  at the end of each of its articles (and, once per distinct line, at the bottom
  of the section home). It is required for adapted content.

## Learn content
The `learn-*` folders are shortened and edited from the Arduino Documentation
(github.com/arduino/docs-content, CC BY-SA 4.0). Edits to them stay under that
license and must keep the folder's `credit` line. Their images live in
`images/learn/` (JPEG, max 900 px wide, on white); a new subfolder of
`images/` must also be listed in `pubspec.yaml`.

## Writing the body
Normal Markdown works: `## headings`, **bold**, *italic*, `inline code`,
lists, tables, `> quotes`, `---`, links (`[Blink](ref:ex-blink)` opens another
item by id) and images
(`![Resistor](images/resistor.svg)`; SVG drawings are tinted for dark mode;
PNG/JPEG/GIF are shown full width on white and open a zoom view when tapped).

Special blocks:

| Block | Content | Renders as |
|---|---|---|
| ` ```pins ` | `NAME: description` per line | pin table |
| ` ```truth ` | header `A B \| Y`, then rows `0 1 \| 1` | truth table |
| ` ```pinout ` | YAML: `name`, `package: dip\|board`, `left`, `right` lists of `"LABEL \| kind"` (top to bottom) | interactive pinout drawing |
| ` ```note ` / ` ```tip ` / ` ```warning ` | Markdown | callout box |
| ` ```cpp `, ` ```python `, … | code | code card with copy button |

Pin kinds: `power`, `ground`, `gpio`, `analog`, `pwm`, `comm`, `control`, `nc`.
For `dip` packages list pins 1..n down the left side and n+1..2n *bottom to
top* on the right, i.e. the right list starts with the highest pin number.

A broken block shows a small error card instead of breaking the page.
