#!/usr/bin/env python3
"""Import the long-form stochastic-quantisation review into the website.

TeXmacs source is read and written as ISO-8859-1 so its Cork bytes survive
unchanged.  Bibliography entries are matched by DOI, arXiv identifier, or
normalised title.  Citations are rewritten to existing website keys where
possible and only genuinely missing cited entries are appended.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path


ENTRY_START = re.compile(r"(?im)^@([a-z]+)\s*([({])\s*([^,\s]+)\s*,")
DROP_FIELDS = ("abstract", "file", "keywords", "urldate")


def fail(message: str) -> None:
    raise SystemExit(message)


def bib_entries(text: str) -> dict[str, str]:
    """Return complete BibTeX entries, respecting nested braces."""

    entries: dict[str, str] = {}
    for match in ENTRY_START.finditer(text):
        opening = match.group(2)
        closing = "}" if opening == "{" else ")"
        depth = 1
        index = match.end()
        while index < len(text) and depth:
            character = text[index]
            escaped = index > 0 and text[index - 1] == "\\"
            if not escaped:
                if character == opening:
                    depth += 1
                elif character == closing:
                    depth -= 1
            index += 1
        if depth:
            fail(f"Unterminated BibTeX entry {match.group(3)}")
        entries[match.group(3)] = text[match.start():index].strip()
    return entries


def bib_field(entry: str, name: str) -> str | None:
    """Extract a braced, quoted, or bare BibTeX field value."""

    match = re.search(rf"(?im)^\s*{re.escape(name)}\s*=\s*", entry)
    if not match:
        return None
    start = match.end()
    if start >= len(entry):
        return None
    opening = entry[start]
    if opening in "{\"":
        closing = "}" if opening == "{" else "\""
        depth = 1
        index = start + 1
        while index < len(entry):
            character = entry[index]
            escaped = entry[index - 1] == "\\"
            if not escaped:
                if opening == "{" and character == opening:
                    depth += 1
                elif character == closing:
                    depth -= 1
                    if depth == 0:
                        return entry[start + 1:index]
            index += 1
        return None
    end = entry.find(",", start)
    if end < 0:
        end = len(entry)
    return entry[start:end].strip()


def normalise_identifier(value: str) -> str:
    value = value.casefold().strip()
    value = re.sub(r"^https?://(?:dx\.)?doi\.org/", "", value)
    return re.sub(r"[{}\\\s]", "", value)


def normalise_title(value: str) -> str:
    value = value.casefold()
    value = re.sub(r"\\(?:text|mathrm|mathbf|mathit|emph)\s*", "", value)
    value = re.sub(r"\\[a-z]+", "", value)
    return re.sub(r"[^a-z0-9]+", "", value)


def identity_indices(entries: dict[str, str]) -> tuple[dict[str, str], ...]:
    """Index entries by DOI, eprint, and title, retaining unique matches."""

    indices: list[dict[str, str]] = []
    for field, normalise in (
        ("doi", normalise_identifier),
        ("eprint", normalise_identifier),
        ("title", normalise_title),
    ):
        index: dict[str, str] = {}
        duplicates: set[str] = set()
        for key, entry in entries.items():
            value = bib_field(entry, field)
            if not value:
                continue
            identity = normalise(value)
            if not identity:
                continue
            if identity in index:
                duplicates.add(identity)
            else:
                index[identity] = key
        for identity in duplicates:
            index.pop(identity, None)
        indices.append(index)
    return tuple(indices)


def cited_keys(texmacs: str) -> list[str]:
    keys: list[str] = []
    seen: set[str] = set()
    for group in re.findall(r"<cite\|([^<>]+)>", texmacs):
        for key in group.split("|"):
            key = key.strip()
            if key and key not in seen:
                seen.add(key)
                keys.append(key)
    return keys


def citation_mapping(
    cited: list[str], source: dict[str, str], target: dict[str, str]
) -> dict[str, str]:
    target_indices = identity_indices(target)
    mapping: dict[str, str] = {}
    for key in cited:
        if key in target:
            mapping[key] = key
            continue
        entry = source.get(key)
        if not entry:
            fail(f"Cited key is missing from source bibliography: {key}")
        mapped = None
        for field, normalise, index in zip(
            ("doi", "eprint", "title"),
            (normalise_identifier, normalise_identifier, normalise_title),
            target_indices,
        ):
            value = bib_field(entry, field)
            if value and normalise(value) in index:
                mapped = index[normalise(value)]
                break
        mapping[key] = mapped or key
    return mapping


def rewrite_citations(texmacs: str, mapping: dict[str, str]) -> str:
    def replace(match: re.Match[str]) -> str:
        keys: list[str] = []
        for source_key in match.group(1).split("|"):
            target_key = mapping[source_key.strip()]
            if target_key not in keys:
                keys.append(target_key)
        return "<cite|" + "|".join(keys) + ">"

    return re.sub(r"<cite\|([^<>]+)>", replace, texmacs)


def rewrite_cross_references(texmacs: str, source_text: str) -> str:
    """Make numbered links robust in the headless TeXmacs exporter."""

    matches = re.findall(
        r"<associate\|(eq:[^|>]+|sec:dpd)\|<tuple\|([^|>]+)\|[^>]*>>",
        source_text,
    )
    if not matches:
        fail("Could not locate native TeXmacs equation references")
    for label, number in matches:
        if label == "sec:dpd":
            number = "1.3.2"
            texmacs = texmacs.replace(
                f"<reference|{label}>", f"<hlink|{number}|#{label}>"
            )
        else:
            texmacs = texmacs.replace(
                f"<eqref|{label}>", f"<hlink|({number})|#{label}>"
            )
    if "<eqref|" in texmacs or "<reference|" in texmacs:
        fail("Unmapped native cross-reference remains in imported review")
    return texmacs


def externalise_equation_anchors(texmacs: str) -> str:
    """Put explicit HTML anchors before labelled display equations.

    In MathJax export TeXmacs drops native labels embedded in mathematics,
    leaving imported numbered links with no HTML target.  A document-level
    ``html-attr`` anchor survives export while remaining invisible in TeXmacs.
    """

    pattern = re.compile(
        r"(?m)^(?P<indent> *)<\\(?P<tag>equation\*?)>\n"
        r"(?P<body>.*?)^(?P=indent)</(?P=tag)>",
        re.DOTALL,
    )
    seen: set[str] = set()

    def replace(match: re.Match[str]) -> str:
        block = match.group(0)
        labels = re.findall(r"<label\|(eq:[^>]+)>", block)
        if not labels:
            return block
        if len(labels) != 1:
            fail(f"Expected one equation label, found {labels!r}")

        source_label = labels[0]
        output_label = source_label
        if source_label in seen:
            if source_label != "eq:ibp-rn":
                fail(f"Unexpected duplicate equation label: {source_label}")
            output_label = "eq:fokker-planck-rn"
        seen.add(output_label)

        unlabelled = block.replace(f"<label|{source_label}>", "")
        anchor = (
            f"{match.group('indent')}<html-attr|id|{output_label}|"
            "<html-tag|a|>>"
        )
        return anchor + "\n\n" + unlabelled

    return pattern.sub(replace, texmacs)


def replace_embedded_coupling_diagram(texmacs: str) -> str:
    """Replace the imported TeXmacs drawing that HTML exports as image-1.pdf."""

    pattern = re.compile(
        r"(?ms)^  <\\equation\*>\n"
        r"    <text\|<with\|gr-mode.*?^  </equation\*>",
    )
    replacement = (
        "  <html-div-class|sf-slide-figure|"
        "<image|../resources/funaki-coupling-diagram.svg|42em|||>"
        "<html-div-class|sf-slide-caption|Funaki coupling: the regions "
        "<math|A<rsub|1>> and <math|A<rsub|2>> lie inside "
        "<math|B<rsub|1>> and <math|B<rsub|2>>, separated by a distance "
        "<math|d>.>>"
    )
    converted, count = pattern.subn(replacement, texmacs)
    if count != 1:
        fail(f"Expected one embedded coupling diagram, found {count}")
    return converted


def sanitise_entry(entry: str) -> str:
    """Remove private paths and nonessential Zotero metadata."""

    for field in DROP_FIELDS:
        entry = re.sub(
            rf"(?im)^\s*{field}\s*=\s*.*(?:,\s*)?$\n?",
            "",
            entry,
        )
    return entry.strip()


def foundation_include(source_text: str, mapping: dict[str, str]) -> str:
    try:
        start = source_text.index("  <section|The idea of Parisi and Wu>")
        end = source_text.index("  <\\bibliography", start)
    except ValueError as error:
        fail(f"Could not locate review body: {error}")

    body = source_text[start:end].strip()
    body = body.replace("<subsection|", "<subsubsection|")
    body = body.replace("<section|", "<subsection|")
    body = body.replace(
        "<subsection|Models>",
        "<subsection|Model panorama (May 2024 snapshot)>",
    )
    body = body.replace(
        "<subsubsection|Apriori estimates>",
        "<subsubsection|A priori estimates>",
    )
    for pattern, replacement in (
        (r"correlations\s+functions", "correlation functions"),
        (r"The starting point\s+the Parisi", "The starting point of the Parisi"),
        (r"Under relatively general condition,", "Under relatively general conditions,"),
        (r"by an Hilbert", "by a Hilbert"),
        (r"For sake of clarity", "For the sake of clarity"),
        (r"is the study\s+Euclidean", "is the study of Euclidean"),
        (r"faithful but coincise", "faithful but concise"),
    ):
        body = re.sub(pattern, replacement, body)
    body = rewrite_citations(body, mapping)
    body = rewrite_cross_references(body, source_text)
    body = externalise_equation_anchors(body)
    body = replace_embedded_coupling_diagram(body)

    introduction = """<section|Foundations, constructions, and techniques>

This long-form review develops the mathematical foundations of stochastic
quantisation, the scalar-field construction, alternative Euclidean-field
equations, the main analytic techniques, integration-by-parts formulae, and
the model landscape. It incorporates the May 2024 review snapshot; the
annotated section that follows records later work and updates through 2026.

"""
    return introduction + body


def main() -> None:
    if len(sys.argv) != 5:
        fail(
            "Usage: import-stochastic-quantisation-review.py "
            "SOURCE.tm SOURCE.bib OUTPUT.inc TARGET.bib"
        )
    source_tm, source_bib, output_include, target_bib = map(Path, sys.argv[1:])
    source_text = source_tm.read_bytes().decode("latin-1")
    source_entries = bib_entries(source_bib.read_text(encoding="utf-8"))
    target_text = target_bib.read_text(encoding="utf-8")
    target_entries = bib_entries(target_text)
    cited = cited_keys(source_text)
    mapping = citation_mapping(cited, source_entries, target_entries)

    output_include.write_bytes(
        foundation_include(source_text, mapping).encode("latin-1")
    )

    missing = [
        key for key in cited if mapping[key] == key and key not in target_entries
    ]
    if missing:
        imported = "\n\n% Imported from the May 2024 stochastic-quantisation review.\n\n"
        imported += "\n\n".join(sanitise_entry(source_entries[key]) for key in missing)
        target_bib.write_text(target_text.rstrip() + imported + "\n", encoding="utf-8")

    reused = sum(1 for key in cited if mapping[key] != key or key in target_entries)
    print(
        f"Integrated {len(cited)} cited sources: "
        f"{reused} reused, {len(missing)} imported."
    )


if __name__ == "__main__":
    main()
