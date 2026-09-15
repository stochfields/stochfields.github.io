#!/usr/bin/env python3
"""Refresh the curated stochastic-review fragments from the website pages.

TeXmacs native files use its universal (Cork-based) encoding rather than
UTF-8.  Work with bytes decoded as ISO-8859-1 so every source byte survives
the round trip unchanged.
"""

from __future__ import annotations

from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PROGRAMME = ROOT / "src" / "programme"
TOOLS = ROOT / "tools"


def extract(path: Path, start_marker: bytes, end_marker: bytes) -> bytes:
    source = path.read_bytes()
    if not source.startswith(b"<TeXmacs|"):
        raise SystemExit(f"Not a TeXmacs native document: {path}")
    try:
        start = source.index(start_marker)
        end = source.index(end_marker, start)
    except ValueError as error:
        raise SystemExit(f"Could not locate review boundary in {path}: {error}")

    lines = source[start:end].rstrip().splitlines()
    if any(line and not line.startswith(b"  ") for line in lines):
        raise SystemExit(f"Unexpected top-level indentation in {path}")
    return b"\n".join(line[2:] if line else line for line in lines) + b"\n"


def main() -> None:
    foundations = extract(
        PROGRAMME / "stochastic-quantisation.tm",
        b"  <section|Part I: Foundations, constructions, and techniques>",
        b"  <new-page>",
    )
    literature = extract(
        PROGRAMME / "stochastic-quantisation-literature.tm",
        b"  <section|Part II: Annotated review of recent work>",
        b"  <new-page>",
    )

    (TOOLS / "stochastic-quantisation-foundations.tm.inc").write_bytes(
        foundations
    )
    (TOOLS / "stochastic-quantisation-literature.tm.inc").write_bytes(literature)
    print(
        "Updated curated stochastic-review fragments "
        f"({len(foundations)} and {len(literature)} bytes)."
    )


if __name__ == "__main__":
    main()
