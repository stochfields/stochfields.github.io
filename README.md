# StochFields website

The [StochFields website](https://stochfields.github.io/) is a shared resource
on stochastic analysis and quantum field theory: introductions, thematic
literature reviews, worked examples, and open research directions. It is
authored in [GNU TeXmacs](https://www.texmacs.org/) and published as static HTML
through GitHub Pages.

Contributions are welcome, from correcting one paragraph to developing a new
topic. Useful starting points include clarifying assumptions, adding an
example, explaining a paper, checking a reference, or improving a diagram.
You do not need to be familiar with the whole site to help.

## Join the discussion

Use a [GitHub issue](https://github.com/stochfields/stochfields.github.io/issues)
to suggest a topic, report a problem, or discuss a substantial change before
starting. Contact the maintainer with your GitHub username if you need
contributor access. Without write access, you can fork the repository and
submit a pull request from your fork. Reading and cloning the public
repository does not require contributor access.

Before editing, read [AGENTS.md](AGENTS.md) and [AGENT.md](AGENT.md). They
describe the source layout, encoding, bibliography, and verification rules
for both human contributors and AI assistants.

## Clone and preview locally

For a preview, you only need Git, Python 3, and a browser; TeXmacs is needed
only when rebuilding edited pages. In a terminal, run:

```sh
git clone https://github.com/stochfields/stochfields.github.io.git
cd stochfields.github.io
python3 -m http.server 8765 --bind 127.0.0.1
```

Open [the local home page](http://localhost:8765/docs/main.html) or
[the programme page](http://localhost:8765/docs/programme/programme.html).
Keep the terminal running while browsing and press **Ctrl+C** to stop the
server. If port 8765 is occupied, choose another port and change the browser
address accordingly.

Run the server from the repository root, not from `docs/`: the pages also use
assets under `resources/`. Binding to `127.0.0.1` keeps the preview local to
your machine. The server serves existing files; it does not rebuild TeXmacs
sources or reload the browser automatically.

## Find the right source

Native sources live in `src/`; generated pages live in `docs/`. **Edit the
sources, not the generated HTML.**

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

- `src/programme/stochfields-review.bib`: shared bibliography database.
- `resources/`: images, vector artwork, and CSS.
- `src/stochfields.ts`: shared semantic website components.
- `plugins/notes/`: bundled TeXmacs styles and bibliography support.
- `notes-tools.scm`: export, bibliography, index, and feed generation.
- `tools/`: encoding-safe editing helpers and page-generation utilities.

## Edit with TeXmacs

1. Create a branch for a focused contribution:

   ```sh
   git switch -c your-name/topic
   ```

2. Install GNU TeXmacs and open the relevant `.tm` file under `src/`.
   Edit prose and mathematics using the native editor, then save the document.
   Keep the existing document styles and navigation structure.
3. If editing a page with a supporting template or fragment, follow the
   [special workflows below](#special-page-workflows) as well.
4. Rebuild and inspect the result in your browser before submitting it.

The documents use custom styles and the bundled `notes` plugin. If a normal
TeXmacs session reports missing styles or displays raw component tags, do not
delete the tags or replace the document style to suppress the problem.
Ask the maintainer for help configuring the package search paths for your
installation and the relevant source branch. The build script uses a
repository-local TeXmacs configuration.

After an external edit to a style package, use **Tools → Update → Styles**
and reopen the document. The export script clears its style cache itself.

### Preserve native encoding

Native `.tm`, `.ts`, and `.tm.inc` files use **TeXmacs universal encoding,
based on Cork—not UTF-8**. Do not pass them through a general-purpose text
formatter or a script that decodes and rewrites the whole file as Unicode.
This warning applies equally to AI-generated edits.

For exact substitutions outside the TeXmacs editor, use the byte-preserving
helper. For example, replacing the illustrative path and text below:

```sh
python3 tools/patch_texmacs.py src/programme/document.tm \
  --replace 'old text' 'new text' --dry-run
python3 tools/patch_texmacs.py src/programme/document.tm \
  --replace 'old text' 'new text'
```

The dry run checks the match without writing. The helper requires one match
by default and aborts on a mismatch. See [AGENT.md](AGENT.md) for multiline
JSON patches, native symbol syntax, and byte notation. Latin-1 byte mapping
in these helpers is a preservation technique, not a claim that TeXmacs text
is ordinary Latin-1.

## Build and check your changes

From the repository root, in a second terminal if the preview server is
running, use:

```sh
./website.sh build
```

Then refresh the browser. Use `./website.sh update` for routine incremental
exports; use a full `build` after substantive source, bibliography, style, or
exporter changes. Building updates `docs/` and may also refresh native
bibliographies, the article index, and the Atom feed.

The script requires `zsh` and currently auto-detects macOS TeXmacs locations.
For another installation, set **both** `TEXMACS_BIN` (the executable) and
`TEXMACS_PATH` (its TeXmacs resource directory). Replace these placeholders
with actual paths:

```sh
TEXMACS_BIN=/path/to/texmacs \
TEXMACS_PATH=/path/to/share/TeXmacs \
./website.sh build
```

Other platforms may need additional setup; this is not a platform-independent
installer. If a build fails, include your operating system, TeXmacs version,
command, and relevant error output in an issue. Check that the output was
actually updated rather than relying on an old browser preview.

Before submitting:

```sh
python3 -m unittest discover -s tools -p 'test_*.py'
git diff --check
git diff --text
git status --short
```

The unit tests check editing utilities, textual mathematics, local links and
anchors, page titles, heading hierarchy, image alternatives, and selected
bibliography identifiers. They do not verify mathematical correctness or
external links. Also inspect the changed pages visually: equations, images,
navigation, citation anchors, and bibliography links. Check your contribution
against primary sources, including hypotheses and parameter ranges.
TeXmacs serialization can retain intentional trailing spaces; investigate
warnings without reformatting native files wholesale.

For image descriptions, wrap the native image in
`<sf-accessible-image|description|<image|...>>`. Describe the mathematical
relationship shown; use an empty description only for decorative artwork or
portraits whose names are already adjacent. Keep equations available as text
in the surrounding discussion. Give each page a distinct `html-title` in its
initial settings and use consecutive heading levels. Long reviews use the
shared `sf-contents` component with links to native labels.

TeXmacs interprets bibliography page fields numerically. For article identifiers
such as `e6`, `073B01`, or identifiers with leading zeros, use a standard
BibTeX note such as `note = {Article e6}` rather than `pages`, and check the
rendered bibliography after export.

## Mathematics, references, and public material

Aim for clear exposition that distinguishes proved results, conjectures,
heuristics, and research goals. State important assumptions and limitations,
and date claims about the current state of the literature.

The bibliography follows TeXmacs' BibTeX model: pages use native `<cite>` and
`<nocite>` tags, the database is `src/programme/stochfields-review.bib`, and
references are rendered with the native `tm-publist` style.  Preprints use standard
BibTeX `@misc` records rather than BibLaTeX-only `@online` records, so TeXmacs
can compile all entries and add stable DOI or arXiv links.

Verify titles, authors, identifiers, and the actual results of cited papers.
Prefer public primary sources and avoid adding duplicate bibliography
records. Keep mathematics as native TeXmacs mathematics so that exported
formulas remain accessible through MathJax.

Everything committed here may be published. Do not include or link private
proposals, confidential correspondence, credentials, or other private project
material. Discuss unpublished contributions with the maintainer before
including them. Only add artwork or other material that can be shared publicly
with the appropriate permission and attribution.

## Working with an AI assistant

An assistant can help revise exposition, organise literature, develop
examples, or prepare focused edits. You remain responsible for the
mathematics and the final contribution. Give it a bounded task and ask it to
read the repository instructions before touching files.

A useful starting prompt is:

> Read AGENTS.md and AGENT.md in full. Help me revise [page/topic] with the
> following scope: [specific change]. Preserve TeXmacs universal encoding;
> use tools/patch_texmacs.py for external edits to native files, never a UTF-8
> rewrite. Work on canonical sources, preserve unrelated changes, and follow
> any page-specific generation workflow. Verify claims and citations against
> public primary sources. Do not add private material. Rebuild and inspect
> the affected pages, and report what you checked and any remaining
> uncertainty. Do not commit or push unless I ask.

Review the diff yourself. Do not accept invented citations, plausible-looking
proofs, or claims that numerical convergence establishes correctness.
Do not upload private material to a model service without authorisation.

## Submit a pull request

Keep contributions small enough to review and explain their mathematical or
editorial purpose. Stage the specific files you intend to include, along
with their generated output and any required bibliography or fragment
updates. Do not blindly stage scratch files or TeXmacs runtime data.

For example, for a programme-page edit:

```sh
git add src/programme/programme.tm docs/programme/programme.html
git diff --cached --stat
git diff --cached --check
git commit -m "Clarify the programme research directions"
git push -u origin your-name/topic
```

The example stages only two files; inspect `git status` and stage other
relevant generated changes explicitly. Replace the branch and commit message
with your own. Pushing requires GitHub authentication and write access to
the destination repository.

If you do not have write access, fork the repository on GitHub and clone your
fork instead of the original URL in the quick start. Push your branch to your
fork, then open a pull request against `stochfields/stochfields.github.io`'s
`main` branch. With contributor access, push your branch to this repository
and open a pull request there; avoid pushing directly to `main`.

In the pull request, summarise what changed, cite any new sources, describe
your checks, and flag unresolved questions. If you cannot build locally,
say so explicitly and ask for help with the export rather than editing HTML
by hand. A suggested correction submitted as an issue is also welcome.

## Special page workflows

### Stochastic-quantisation reviews

The two stochastic-quantisation reviews use curated Cork-encoded fragments
in `tools/stochastic-quantisation-*.tm.inc`. After deliberately editing either
review page in TeXmacs, synchronise those fragments before rebuilding:

```sh
python3 tools/sync-stochastic-review-includes.py
./website.sh build
```

Include the corresponding fragment changes in your pull request so that a
later regeneration does not lose your edits.

### Report import (maintainer workflow)

This is not a routine editing step: the splitter can replace existing pages.
Coordinate with the maintainer before using it, and review its full diff.
Only use material cleared for public use; do not copy a private report into
the repository. First import the LaTeX material with TeXmacs so the output
uses native encoding, then split the imported document:

```sh
python3 tools/split-texmacs-report.py imported-report.tm src
```

The splitter reads and writes ISO-8859-1 bytes deliberately.  TeXmacs' native
serialization is based on Cork encoding and must not be passed through a UTF-8
text rewrite.

The splitter takes the two revised stochastic-quantisation review bodies
from the curated fragments mentioned above.

### Wilson--Ito article

The illustrated Wilson--Ito page is generated from an ASCII Python template
so the circumflexed `o` is written as the correct Cork byte:

```sh
python3 tools/make-wilson-ito-page.py
./website.sh build
```

When changing this page, keep `tools/make-wilson-ito-page.py` consistent with
the intended content. Running it overwrites the generated native page, so
review any direct page edits before regenerating.

Its selected Sussex-talk artwork is kept in `resources/wilson-ito/`.
