# Repository instructions

Read and follow `AGENT.md` in full; it contains the repository-wide layout,
encoding, bibliography, public-content, build, and verification rules. The
rules below add the component-markup convention for TeXmacs-authored pages.

## TeXmacs source and HTML markup

- Keep document `.tm` files semantic and readable in TeXmacs. Do not put reusable presentation structure directly in them with `html-div-class`, `html-class`, or other HTML-only tags.
- For each website component, define a named TeXmacs macro in the appropriate `.ts` style package. Its ordinary definition must give a useful editable/typeset representation inside TeXmacs.
- Define the corresponding HTML renderer as `tmhtml-<macro-name>` in the same style package. CSS classes and HTML-specific structure belong in this renderer, not in the document source.
- Choose macro arguments for content and meaning (for example `title`, `lead`, or `caption`), not for CSS implementation details. Prefer one component macro over a nest of low-level wrappers.
- Page-specific components should live in the narrowest style package used by that page. Shared components may be promoted only when more than one page needs them.
- Pages below `src/` that use shared `sf-*` components must list `stochfields` directly in their top-level style tuple, before `notes-meta`. Do not load it indirectly from a branch `notes-meta.ts`: TeXmacs resolves packages through `TEXMACS_PACKAGE_PATH`, not relative to the including package, so that arrangement leaves component tags undefined when a document is opened normally.
- An isolated raw HTML tag in a `.tm` document is acceptable only when no semantic component is warranted; keep such exceptions rare and explain them in a nearby TeXmacs source comment.
- Preserve TeXmacs universal encoding (Cork-based). Do not convert `.tm` or `.ts` files to Unicode or pass them through formatters that rewrite their encoding.
- TeXmacs caches composed style environments and does not reliably notice an external edit to an existing `.ts` file. After changing a style package outside TeXmacs, clear the cache with **Tools → Update → Styles** (or call `style-clear-cache` in a batch workflow), then reopen the affected document before judging a macro undefined. The website build already calls `style-clear-cache` for its isolated build environment.
- After changing a component or its renderer, rebuild the site and inspect both the TeXmacs source and generated HTML. Check that semantic content, links, images, CSS classes, and layout all survive the export.
