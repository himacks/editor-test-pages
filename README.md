# editor-test-pages

A collection of single-file fixtures, each one a different rich-text editor
seeded with the same atomization test content. Used as a manual test surface
for the replacement engine's atom segmentation rules — verifying that the
extractor carves "safely replaceable units" the same way across the editor
universe we care about.

## Run

```sh
./serve.sh           # http://localhost:8080
./serve.sh 9000      # custom port
```

No build step, no `node_modules`. Editor libraries load from CDN.

## Fixtures

Each fixture:

- Loads its editor library from CDN (esm.sh or jsdelivr)
- Seeds the editor with the same rich-text content shape (see below)
- Sets `window.editorReady = true` after init for future automation

| Path                      | Editor                                       |
| ------------------------- | -------------------------------------------- |
| `editors/native/`         | Plain `contenteditable` + `<textarea>` + `<input>` |
| `editors/quill/`          | Quill v2 (Snow theme)                        |
| `editors/prosemirror/`    | ProseMirror with schema-basic, lists, tables |
| `editors/lexical/`        | Lexical with rich text, lists, tables        |
| `editors/ckeditor5/`      | CKEditor 5 Classic build                     |
| `editors/slate/`          | Slate + React (no tables — see fixture note) |

## Seed content (the atomization battery)

Every fixture loads the same shape, adapted to each editor's capabilities:

- H1 title and H2 section headings (one atom each)
- Two paragraphs with mixed inline formatting — bold, italic, inline code,
  inline link (testing "inline formatting does not split atoms")
- A bulleted list with nesting (one atom per `<li>`, innermost block wins)
- A numbered list with inline emphasis inside items
- A 3-column table with header + 3 data rows (one atom per cell; included
  where the editor supports tables without heavy plugin work)
- A blockquote (one atom)
- A paragraph with `<br>`-separated lines (one atom; `<br>` doesn't split)

The intent is: pull this page up in Chrome with the selection-project
extension loaded, use `captureSelection()` and `replaySelection()` to verify
behavior, and run the atomization extractor against the editing host.

## Adding a fixture

Each fixture is a self-contained `index.html`. Keep it under ~250 lines,
load deps from CDN, expose `window.editorReady = true` after init. Match
the shell pattern in any existing fixture for consistency.
