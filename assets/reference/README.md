# Reference content

Everything in the app's **Reference** section comes from this folder. No Dart
changes are needed to add, edit or remove content; rebuild the app to ship it.

```
assets/reference/
  folders.yaml        folder list (id, icon, order, title, description)
  items/<id>.en.md    one article per language (English is required)
  items/<id>.ar.md    optional Arabic version (falls back to English)
  images/             pictures and SVG drawings used by articles
```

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
   ---
   ```
3. Optionally add `items/my-part.ar.md` with its own `title`/`summary` and the
   translated body (`folder`, `tags`, `order` are taken from the English file).

Remove an item by deleting its files. Add a folder by adding an entry to
`folders.yaml` (icons: see `lib/features/reference/widgets/ref_icons.dart`).

## Writing the body
Normal Markdown works: `## headings`, **bold**, *italic*, `inline code`,
lists, tables, `> quotes`, `---`, links and images
(`![Resistor](images/resistor.svg)`; SVG drawings are tinted for dark mode).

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
