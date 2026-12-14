# StochFields

The [StochFields website](https://stochfields.github.io/) presents the project,
its scientific programme, funding, publications, researchers, and collaborators.
It is authored in [GNU TeXmacs](https://www.texmacs.org/) and exported as static HTML.

The mathematical introductions and literature reviews have moved to the
separate local repository **fieldswiki**, which is not yet published.

## What belongs here

- The project home page, programme, people, and papers/preprints.
- Concise scientific context and references needed by those pages.
- Project illustrations, portraits, and the styles needed to edit and export
  the site.

Standalone QFT/EQFT, constructive-QFT, stochastic-quantisation, variational,
and Wilson–Itô reviews belong in FieldsWiki, along with their expanded
bibliography, dedicated artwork, and review-generation tools. A paper listed
on the publications page is not a review: retain the requested Wilson–Itô,
Duch–Gubinelli–Rinaldi, and Gubinelli–Meyer entries.

## Preview and build

From this repository's root:

```sh
python3 -m http.server 8765 --bind 127.0.0.1
```

Open [the home page](http://localhost:8765/docs/main.html). Stop the server
with Ctrl+C. Serve the repository root, not `docs/`, because the pages also
use `resources/`. Rebuild edited pages in another terminal:

```sh
./website.sh build
python3 -m unittest discover -s tools -p 'test_*.py'
git diff --check
```

Use `./website.sh update` for incremental exports. The build requires zsh and
GNU TeXmacs and detects standard macOS installations. Otherwise set both
`TEXMACS_BIN` (the executable) and `TEXMACS_PATH` (its resource directory).

## Source layout

```text
src/
├── main.tm
├── list-articles.tm       # generated site index
├── notes.ts
├── stochfields.ts
├── programme/
│   ├── notes-meta.ts
│   ├── programme.tm
│   ├── publications.tm
│   └── stochfields-programme.bib
└── people/
    ├── notes-meta.ts
    └── people.tm
```

`docs/` contains generated pages, the article index, and the Atom feed.
`resources/` contains project illustrations, portraits, fonts, and web assets.
`plugins/notes/` supplies bundled styles and bibliography support.
`templates/` contains a generic, non-published TeXmacs article template.
`tools/` contains the byte-preserving native-file patcher, site tests, and
the publication-evidence audit. There are no review importers or generators.

The bibliography contains only sources cited on the project site. The full
literature database belongs to FieldsWiki. Native `<cite>`/`<nocite>` tags
use `tm-publist`; DOI-only display is intentional when a DOI is available.

The publications page is limited to papers with at least one author among the
group's researchers or DPhil students on the people page. StochFields outputs
require a verified acknowledgement of the project or EP/Z534328/1. Papers
supported by the Simons Collaboration on Probabilistic Paths to Quantum Field
Theory must also have a group author; wider collaboration membership alone
does not qualify. A separate "Related work" section includes selected
foundational papers without a verified project acknowledgement. Version-specific
evidence, exclusions, and the search scope are recorded in
[the publication audit](tools/publications-audit.md).

## Editing and contributing

### Art-direction booklet

The [art-direction booklet](design/stochfields-website-art-direction.pdf)
is a nine-page snapshot dated 18 September 2026, including all four website
pages, the latest homepage layout and square topic artwork, the publications
hero, and an appendix with the original logos and vector diagrams. It is a
design handoff, not an automatically updated website export.

### Source conventions

Read [AGENTS.md](AGENTS.md) and [AGENT.md](AGENT.md) first. Edit canonical
sources, never generated HTML. Native `.tm`, `.ts`, and `.tm.inc` documents
use **TeXmacs universal encoding (Cork-based), not UTF-8**. Use TeXmacs or
`tools/patch_texmacs.py` for external changes; the latter checks exact byte
matches and offers `--dry-run`. See AGENT.md for multiline patches.

Reusable markup belongs in `stochfields.ts`, with an editable native macro
and its `tmhtml-*` renderer. Keep only components needed by the project pages;
their native helper macros and shared CSS are dependencies, not disposable
review leftovers. Keep `src/notes.ts` and the bundled notes packages: they
provide definitions needed when opening documents directly in TeXmacs.
After external style edits, use **Tools → Update
→ Styles** in TeXmacs and reopen the document. The build clears its cache.

Check rendered mathematics, navigation, citations, and images after editing.
Tests check local links, accessibility, textual mathematics, and native
editing utilities, not the accuracy of claims or external sources. Verify
factual changes against public primary sources. Never commit private
proposals, correspondence, credentials, or runtime/cache files.

Use [issues](https://github.com/stochfields/stochfields.github.io/issues) for
corrections. Submit focused changes through a branch and pull request,
including sources and generated output. Do not publish without approval.

## Generated files and local scratch work

### Atom feed

The feed generator incorporates the date and metadata improvements from
[mgubi.github.io, commit 6d119d8](https://github.com/mgubi/mgubi.github.io/commit/6d119d80cb1942c5f1d5de143aafd828dbf0030b).
Clean pages use their latest Git author date; publication dates use the
earliest author date found by following renames. Dirty or new pages use
their modification time (never earlier than the latest commit for tracked
pages). Source archives without history fall back to modification time.
Use a full Git history when preparing a release.

Page enumeration explicitly traverses every source subdirectory and preserves
the complete relative path. Hidden files/directories, non-document files,
backups, and symbolic links are excluded; links cannot create loops or pull
material from outside the source tree into the feed or bibliography pass.

Entry IDs are stable across edits, and the feed's update time is the newest
article update, not the build time. Formatted TeXmacs titles and abstracts
are flattened to plain text, converted from Cork to UTF-8, and XML-escaped.
The build launcher also checks successful completion before reporting success.
The change
from timestamped IDs is a one-time migration: readers may show existing
articles once more, but subsequent edits retain their identity.

The regular test suite validates the generated feed. When a standalone
Guile 1.8 (the version TeXmacs embeds, e.g. Homebrew's `guile@1.8`) and Git
are available, it also exercises the production date helpers
with clean, dirty, staged, new, renamed, and history-free fixture pages.

### Generated output

Commit the canonical sources and their generated `docs/` output together.
The test suite checks the page inventory, bibliography scope, local links,
native component definitions, and project CSS as well as export regressions.
A successful export alone does not remove old HTML files: when retiring a
page, also remove its generated copy and check the index and Atom feed.

Keep downloaded papers, PDF renders, and research scratch files outside this
repository. The build creates ignored local TeXmacs `system/`, `users/`,
`fonts/`, and `tmp/` data; these are not website content and must not be
copied into a publishing branch. Preserve `resources/fonts/`, which holds
the actual web fonts.

`.nojekyll` is retained for GitHub Pages. The intended publication branch is
`gh-pages`; deployment is a separate, explicitly authorised step. A local
build does not publish the site.

## Separation from FieldsWiki

The split starts from commit `fbb2951`. Reviews are preserved in FieldsWiki
and remain recoverable from this repository's Git history. Review-only
component macros, editorial-date badges, paper-assessment markup, and their
unused CSS have been removed from this site's styles. Programme illustrations
and shared components still used here are retained.

The sites build independently. Do not add filesystem links to the sibling
repository. Once FieldsWiki has a confirmed public address, cross-site links
and redirects for the former review URLs can be introduced as a separate
publishing change. No FieldsWiki address is assumed yet.
