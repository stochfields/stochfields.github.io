from __future__ import annotations

from html.parser import HTMLParser
from pathlib import Path
import re
import unittest


ROOT = Path(__file__).resolve().parents[1]
DOCS = ROOT / "docs"
NUMBERED_PNG = re.compile(r"(?:^|/)[^/]+-[0-9]+[.]png(?:[?#].*)?$")


class ImageSourceParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.sources: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag != "img":
            return
        source = dict(attrs).get("src")
        if source is not None:
            self.sources.append(source)


class GeneratedSiteMathTests(unittest.TestCase):
    def test_math_is_textual_and_mathjax_enabled(self) -> None:
        failures: list[str] = []
        for page in sorted(DOCS.rglob("*.html")):
            html = page.read_text(encoding="utf-8")
            parser = ImageSourceParser()
            parser.feed(html)

            raster_math = [src for src in parser.sources if NUMBERED_PNG.search(src)]
            if raster_math:
                failures.append(f"{page.relative_to(ROOT)}: {raster_math}")

            if (r"\(" in html or r"\[" in html) and "mathjax@3" not in html:
                failures.append(
                    f"{page.relative_to(ROOT)}: textual mathematics without MathJax"
                )

        self.assertEqual(failures, [], "\n".join(failures))

    def test_no_obsolete_numbered_formula_exports(self) -> None:
        leftovers = sorted(path.name for path in DOCS.glob("*-[0-9]*.png"))
        self.assertEqual(leftovers, [], f"obsolete formula images: {leftovers}")


if __name__ == "__main__":
    unittest.main()
