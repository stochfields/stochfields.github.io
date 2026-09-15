# StochFields website

The site is authored in GNU TeXmacs and published as static HTML.  Native
sources live in `src/`; generated pages live in `docs/`.

The source tree is also the navigation hierarchy:

```text
src/
├── main.tm
├── programme/
│   ├── notes-meta.ts
│   ├── programme.tm
│   └── thematic reviews and bibliography
└── people/
    ├── notes-meta.ts
    └── people.tm
```

TeXmacs mirrors these folders under `docs/`. Each branch loads its local
`notes-meta.ts` package, which supplies `notes-main-dir` and the branch-level
header links.

## Build

Install TeXmacs, then run:

```sh
./website.sh build
```

`website.sh update` performs an incremental update.  If TeXmacs is not in one
of the usual macOS locations, set `TEXMACS_BIN` to its executable.

The bibliography follows TeXmacs' BibTeX model: pages use native `<cite>` and
`<nocite>` tags, the database is `src/programme/stochfields-review.bib`, and
references are rendered with the native `tm-publist` style.  Preprints use standard
BibTeX `@misc` records rather than BibLaTeX-only `@online` records, so TeXmacs
can compile all entries and add stable DOI or arXiv links.

## Refreshing the report-derived pages

First import the LaTeX report with TeXmacs so the output uses the universal
TeXmacs encoding.  Then split that imported document into the website pages:

```sh
python3 tools/split-texmacs-report.py imported-report.tm src
```

The splitter reads and writes ISO-8859-1 bytes deliberately.  TeXmacs' native
serialization is based on Cork encoding and must not be passed through a UTF-8
text rewrite.

The two stochastic-quantisation reviews have received additional mathematical
and editorial revision, so the splitter takes their bodies from the curated
`tools/stochastic-quantisation-*.tm.inc` fragments.  After deliberately editing
either review page in TeXmacs, refresh those fragments with:

```sh
python3 tools/sync-stochastic-review-includes.py
```

For small exact substitutions in a complete native `.tm` document, use the
repository's Cork-preserving patcher:

```sh
python3 tools/patch_texmacs.py src/programme/document.tm \
  --replace 'old text' 'new text' --dry-run
```

See `AGENT.md` for the byte-encoding rules and the full editing and
verification conventions.

## Wilson--Ito article

The illustrated Wilson--Ito page is generated from an ASCII Python template
so the circumflexed `o` is written as the correct Cork byte:

```sh
python3 tools/make-wilson-ito-page.py
./website.sh build
```

Its selected Sussex-talk artwork is kept in `resources/wilson-ito/`.
