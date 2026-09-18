# Repository instructions

## Purpose and layout

This repository contains the StochFields project website. It is authored in
GNU TeXmacs and published as static HTML through GitHub Pages.

- `src/` contains the canonical TeXmacs hierarchy. Its `programme/` and
  `people/` branches are mirrored under `docs/`.
- `docs/` contains generated HTML and publishable copies of supporting data.
- `resources/` contains CSS, images, and diagrams used by the pages.
- `plugins/notes/styles/notes.ts` and `src/stochfields.ts` define the shared
  TeXmacs document and root-page styles. Each source branch has a local
  `notes-meta.ts` package for its own navigation context.
- `notes-tools.scm` implements the page, article-index, Atom-feed, and
  bibliography export pipeline.
- `tools/` contains the byte-preserving native-file patcher, static
  regression tests, and the publication-evidence audit.
- `templates/` contains a generic, non-published TeXmacs template.

Treat `src/` as the source of truth. When a source page changes, regenerate
the corresponding files in `docs/`; do not hand-edit generated HTML unless a
task explicitly concerns the exporter itself.

## Page hierarchy

Follow the directory/package pattern used by the TeXmacs reference site:

- The root `src/main.tm` links to `programme/programme.tm`,
  `programme/publications.tm`, and `people/people.tm` as its internal children.
- Project programme content and its cited bibliography belong in
  `src/programme/`. Pages there load `notes-meta` last and use the local
  `src/programme/notes-meta.ts` package.
- General mathematical reviews live in the separate `fieldswiki` repository,
  not in this site. Do not restore review pages or navigation to their old
  `docs/programme/` paths. Until FieldsWiki has a public address, do not invent
  cross-site links or publish localhost/sibling-directory links.
- The people page belongs in `src/people/` and uses that branch's own
  `notes-meta.ts` package.
- Set `notes-main-dir` in each branch package and construct root links with
  `<merge|<notes-main-dir>|/main.tm>`. Keep sibling links relative.
- Preserve the same hierarchy under `docs/`; `tmweb-convert-dir` normally
  creates it. Remove obsolete generated pages at old paths after moving a
  source page.

Do not flatten branch pages into `src/` or put every page in the root banner.
Create another directory and local metadata package when a genuinely separate
branch needs its own package set or breadcrumb context.

## Project-only scope and cleanup

The current editorial pages are `main.tm`, `programme/programme.tm`,
`programme/publications.tm`, and `people/people.tm`. The generated
`list-articles.tm` is a site index, not another review. Update the inventory
test deliberately when adding an authorised project page.

- Keep standalone mathematical reviews, their dedicated diagrams and heroes,
  full review bibliographies, importers, generators, and manuscript fragments
  in FieldsWiki. Do not copy them back here.
- Retain scientific context needed to explain the programme and papers
  requested for the publications page. In particular, the Wilson–Itô,
  Duch–Gubinelli–Rinaldi, and Gubinelli–Meyer entries are intentional project
  bibliography content, not remnants to remove.
- Do not delete shared images or styles solely because they were also used
  by a review. Trace both native macro dependencies and HTML/CSS usage before
  removing a component. Keep the project artwork and portraits.
- Keep `src/notes.ts`, its generated copy, and the bundled notes packages;
  they are required for native TeXmacs editing. The `sf-native-*` helpers
  are dependencies of the surviving project components.
- Remove unused review-only native macros and their `tmhtml-*` renderers
  together. Remove matching unused CSS, including responsive rules. Do not
  leave copied review preambles in programme or people documents.
- A rebuild does not prune obsolete output. When removing a page, remove its
  exact generated counterpart and exclusively owned assets, then verify the
  index, feed, links, and bibliography. Preserve unrelated uncommitted changes.
- Keep recoverable backups outside the repository when cleaning local
  research artifacts. Do not modify FieldsWiki or rewrite Git history as
  part of a StochFields-only cleanup.

## Editing native TeXmacs files

Native TeXmacs `.tm`, `.ts`, and `.tm.inc` files use TeXmacs' Cork-based 8-bit
encoding, not UTF-8. Never rewrite an existing one with `apply_patch`,
`Path.read_text()`, or any other tool that decodes and re-encodes the whole
document as UTF-8. Use
`tools/patch_texmacs.py`; it reads and writes the document as bytes and
applies all replacements transactionally. It also refuses to overwrite a
file that changes while a patch is being prepared.

First locate a narrow, unique ASCII anchor with a byte-safe read-only tool:

```sh
rg -a -n 'unique ASCII text' src/programme/document.tm
```

For one exact replacement, validate it and then repeat without `--dry-run`:

```sh
python3 tools/patch_texmacs.py src/programme/document.tm \
  --replace 'old text' 'new text' --dry-run
python3 tools/patch_texmacs.py src/programme/document.tm \
  --replace 'old text' 'new text'
```

One match is required by default. If the same edit is intentionally applied
more than once, pass the exact required count with `--expect N`. A count
mismatch aborts without modifying the file.

For multiline changes or several replacements, pass a UTF-8 JSON patch file
or `-` to read one from standard input. Operations are applied in order, and
every `expected` count is checked before the file is written:

```sh
python3 tools/patch_texmacs.py src/programme/document.tm --patch changes.json --dry-run
python3 tools/patch_texmacs.py src/programme/document.tm --patch changes.json
```

The JSON format is:

```json
[
  {
    "old": "first exact fragment\nwith its TeXmacs markup",
    "new": "replacement fragment\nwith balanced markup",
    "expected": 1
  }
]
```

Patch strings use a byte notation, not a Unicode-to-Cork conversion:

- U+0000 through U+00FF map directly to bytes 0x00 through 0xFF. In JSON,
  write an existing non-ASCII Cork byte as `\u00XX`, such as `\u00f4` for
  byte `0xF4`.
- Prefer ASCII TeXmacs source spellings for symbols, following nearby markup;
  for example, use `\<alpha\>` in a `.tm` file. JSON must escape the
  backslashes as `"\\<alpha\\>"`.
- Characters above U+00FF are rejected. Do not paste Unicode mathematical
  symbols or typographic punctuation into a native `.tm` patch.

Keep replacement contexts small and unique. TeXmacs source is a serialized
tree, so preserve balanced tags and surrounding whitespace. After patching,
inspect the byte-level diff with `git diff --text` and export the document to
verify that TeXmacs still parses and renders it.

## Bibliography conventions

Use TeXmacs-native `<cite>` and `<nocite>` tags. The canonical BibTeX database
is `src/programme/stochfields-programme.bib`, limited to references cited by
the project pages, and pages render references with the native
`tm-publist` style. Prefer standard BibTeX records that TeXmacs understands;
use `@misc` for preprints rather than BibLaTeX-only `@online` records. Preserve
stable DOI and arXiv links when available.

The full review bibliography and stochastic-quantisation fragments are now
maintained in FieldsWiki. The two websites must build independently.

## Public content conventions

- The website is public. Do not mention, link to, quote, or expose proposal
  documents or other private project material. Re-express supported facts from
  public sources and cite those sources instead.
- Keep “Current project researchers” and “Core collaborators” precise and
  alphabetized by surname. Link each person's displayed name to a verified
  public institutional or personal profile. Add a separate Google Scholar link
  only when the profile can be matched confidently.
- Prefer durable primary sources for technical and biographical claims. Date
  claims whose truth may change, and do not describe active or recent work as
  timeless fact.
- Preserve the main-page StochFields logo and the programme illustrations in
  `resources/` unless a task explicitly replaces them.
- Every paper on the publications page must have at least one StochFields
  group author: use the researchers and DPhil students on the people page,
  not the wider Core collaborators list or Simons collaboration membership.
  StochFields-funded outputs additionally require an explicit StochFields or
  EP/Z534328/1 acknowledgement in the public manuscript or article. Simons
  outputs are eligible only with a group author and an explicit acknowledgement
  of the Simons Collaboration on Probabilistic Paths to Quantum Field Theory;
  do not add an empty section when none qualify. Authorship, affiliation,
  topic, or unrelated Simons support is not evidence of project funding.
  Do not attribute Simons-only works to the UKRI project; identify which
  author(s) the acknowledgement supports where stated.
  Record the exact version and acknowledgement location in
  `tools/publications-audit.md`; date publication-status checks and distinguish
  published articles, accepted papers, and preprints. Inspect the full PDF
  when arXiv HTML or search excerpts omit its funding statement.
- At the user's request, the publications page also includes a separate
  "Related work" section for foundational papers without a verified project
  acknowledgement. Keep this classification explicit, record the checked
  versions, and do not infer funding from scientific relevance. Do not
  duplicate a paper already listed under verified project support.
- Mathematical HTML is exported for MathJax so that equations remain textual
  and accessible. Do not reintroduce numbered TeXmacs formula PNGs into
  `docs/`.

## Build and verification

Run a full export after substantive source, style, bibliography, or exporter
changes:

```sh
./website.sh build
```

Use `./website.sh update` for a routine incremental export. Set `TEXMACS_BIN`
when TeXmacs is not installed in one of the macOS locations detected by the
script.

Before committing:

1. Run `python3 -m unittest discover -s tools -p 'test_*.py'`.
2. Build or update the site as appropriate.
3. Inspect `git diff --text` for source changes and `git diff --check`, while
   recognizing that TeXmacs serialization may intentionally retain trailing
   spaces after source continuations.
4. Check that internal page, anchor, image, stylesheet, and bibliography links
   resolve from the generated HTML.
5. For a structural cleanup, compare the generated editorial HTML before
   and after; unused-style removal should preserve its content and markup.
   Check that all used project macros still have native definitions and
   HTML renderers. Perform browser-based visual checks when requested.

Do not commit local scratch files, TeXmacs runtime directories, or the obsolete
numbered PNG formula exports ignored by `.gitignore`. Do commit both canonical
sources and the generated `docs/` output needed by GitHub Pages.

Store downloaded manuscripts, PDF page renders, and review research scratch
files outside this repository. The repository-local `system/`, `users/`,
`fonts/`, and `tmp/` directories are ignored TeXmacs runtime data, not
publishable assets. They may contain stale review bibliography caches; move
them to a recovery directory before clearing them, then rebuild. Do not
confuse `fonts/` with the required web fonts in `resources/fonts/`.
Never use a blanket cleanup command over the worktree.

Keep `.nojekyll`. The intended publishing branch is `gh-pages`, separate
from source work on `main`. Do not commit, push, create publishing branches,
or deploy unless the user asks.
