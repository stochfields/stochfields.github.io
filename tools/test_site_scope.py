"""Keep the project site separate from the FieldsWiki review collection."""
from pathlib import Path
import re
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
PAGES = {'main', 'list-articles', 'programme/programme',
         'programme/publications', 'people/people'}


class ProjectScopeTests(unittest.TestCase):
    def test_open_research_directions_belong_on_the_programme_page(self):
        home = (ROOT / 'src/main.tm').read_bytes()
        programme = (ROOT / 'src/programme/programme.tm').read_bytes()
        self.assertNotIn(b'<section*|Open research directions>', home)
        self.assertNotIn(b'sf-research-directions', home)
        self.assertIn(b'programme/programme.tm', home)
        self.assertIn(b'<subsection|Open research directions>', programme)
        for title in (
            b'An intrinsic calculus of fields and observables.',
            b'Scale, geometry, and universality.',
            b'From local constructions to large-distance physics.',
            b'Beyond classical probability measures.',
            b'Quantitative bridges between analysis and computation.',
        ):
            self.assertNotIn(title, home)
            self.assertIn(b'<subsubsection*|' + title + b'>', programme)
        html = (ROOT / 'docs/main.html').read_text()
        self.assertNotRegex(html, r'<h[1-6][^>]*>Open research directions')

    def test_only_project_pages_are_exported(self):
        for directory, extension in [('src', '.tm'), ('docs', '.html')]:
            base = ROOT / directory
            actual = {p.relative_to(base).with_suffix('').as_posix()
                      for p in base.rglob('*' + extension)}
            self.assertEqual(actual, PAGES)

    def test_bibliography_matches_project_citations(self):
        cited = set()
        for page in (ROOT / 'src').rglob('*.tm'):
            for match in re.finditer(rb'<(?:cite|nocite)\|([^<>]+)>', page.read_bytes()):
                cited.update(key.strip() for key in match[1].split(b'|'))
        bibliography = ROOT / 'src/programme/stochfields-programme.bib'
        keys = set(re.findall(rb'(?m)^@\w+\{([^,]+),', bibliography.read_bytes()))
        self.assertEqual(keys, cited)
        self.assertEqual(bibliography.read_bytes(),
                         (ROOT / 'docs/programme/stochfields-programme.bib').read_bytes())

    def test_feed_contains_only_project_pages(self):
        feed = ET.parse(ROOT / 'docs/notes.atom')
        ns = {'a': 'http://www.w3.org/2005/Atom'}
        links = {e.get('href') for e in feed.findall('a:entry/a:link', ns)}
        self.assertEqual(links, {
            'https://stochfields.github.io/docs/programme/programme.html',
            'https://stochfields.github.io/docs/programme/publications.html',
            'https://stochfields.github.io/docs/people/people.html',
        })
