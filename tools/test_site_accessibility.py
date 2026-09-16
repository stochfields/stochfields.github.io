"""Static regressions for the TeXmacs HTML export (no browser required)."""
from html.parser import HTMLParser
from pathlib import Path
import unittest
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]


class Page(HTMLParser):
    def __init__(self, path):
        super().__init__()
        self.ids, self.links, self.headings, self.images = [], [], [], []
        self.title = ''
        self.in_title = False
        self.feed(path.read_text(encoding='utf-8'))

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if 'id' in attrs:
            self.ids.append(attrs['id'])
        for attribute in ('href', 'src'):
            if attrs.get(attribute):
                self.links.append(attrs[attribute])
        if tag == 'img':
            self.images.append(attrs)
        if tag in ('h1', 'h2', 'h3', 'h4', 'h5', 'h6'):
            self.headings.append(int(tag[1]))
        if tag == 'title':
            self.in_title = True

    def handle_endtag(self, tag):
        if tag == 'title':
            self.in_title = False

    def handle_data(self, data):
        if self.in_title:
            self.title += data


class SiteAccessibilityTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pages = {p.resolve(): Page(p) for p in (ROOT / 'docs').rglob('*.html')}

    def test_image_alternatives_and_heading_hierarchy(self):
        for path, page in self.pages.items():
            with self.subTest(page=path.name):
                # Empty alt is intentional for decorative artwork and portraits.
                self.assertTrue(all('alt' in image for image in page.images))
                self.assertEqual(page.headings.count(1), 1)
                self.assertEqual(page.headings[0], 1)
                for previous, current in zip(page.headings, page.headings[1:]):
                    self.assertLessEqual(current, previous + 1)

    def test_editorial_pages_have_distinct_titles(self):
        pages = [p for path, p in self.pages.items()
                 if path.name not in ('template.html', 'list-articles.html')]
        self.assertEqual(len({p.title for p in pages}), len(pages))
        self.assertTrue(all('StochFields' in p.title and p.title != 'StochFields'
                            for p in pages))

    def test_local_links_and_unique_anchors(self):
        for path, page in self.pages.items():
            with self.subTest(page=path.name):
                self.assertEqual(len(page.ids), len(set(page.ids)))
                for link in page.links:
                    url = urlsplit(link)
                    if url.scheme or url.netloc:
                        continue
                    if url.path.startswith('/'):
                        target = (ROOT / unquote(url.path).lstrip('/')).resolve()
                    else:
                        target = (path.parent / unquote(url.path)).resolve() if url.path else path
                    self.assertTrue(target.exists(), link)
                    if url.fragment and target in self.pages:
                        self.assertIn(unquote(url.fragment), self.pages[target].ids, link)

    def test_article_identifiers_survive_bibliography_export(self):
        bibliography = (ROOT / 'docs/programme/bibliography.html').read_text()
        self.assertIn('Article e6', bibliography)
        self.assertIn('Article 073B01', bibliography)
        self.assertIn('Article 054508', bibliography)


if __name__ == '__main__':
    unittest.main()
