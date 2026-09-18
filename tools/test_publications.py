"""Preserve the verified scope and version-specific publication evidence."""
from pathlib import Path
from html import unescape
import re
import unittest

from test_site_accessibility import Page

ROOT = Path(__file__).resolve().parents[1]
UKRI_EVIDENCE = {
    'GubinelliLiLiOh2026': '2505.24270v2#page=36',
    'GubinelliMeyer2026': '2401.13648v3#page=8',
    'GrecoGubinelliLiuOh2026': '2607.09023v1#page=23',
    'ChevyrevGubinelli2025': '2510.20716v2#page=67',
}
SIMONS_EVIDENCE = {
    'Bernard2026': 'https://arxiv.org/pdf/2608.11106v1#page=16',
    'DeCesareRychkov2026':
        'https://academic.oup.com/ptep/article/2026/7/073B02/8698472',
    'FelderVeselovNekrasov2026':
        'https://link.springer.com/article/10.1007/s00220-025-05522-z',
    'XiaoXie2025': 'https://arxiv.org/pdf/2511.11269v1#page=8',
    'CoeHairerTolomeo2025': 'https://arxiv.org/pdf/2510.13460v1#page=5',
}
RELATED_EVIDENCE = {
    'BailleulChevyrevGubinelli2023': 'https://arxiv.org/pdf/2307.11580v1',
    'DuchGubinelliRinaldi2023': 'https://arxiv.org/pdf/2303.18112v4#page=8',
}
EVIDENCE = {
    **{key: 'https://arxiv.org/pdf/' + value
       for key, value in UKRI_EVIDENCE.items()},
    **SIMONS_EVIDENCE,
    **RELATED_EVIDENCE,
}


class PublicationTests(unittest.TestCase):
    def test_every_listed_work_has_version_specific_evidence(self):
        source = (ROOT / 'src/programme/publications.tm').read_bytes()
        cited = set(re.findall(rb'<cite\|([^<>]+)>', source))
        self.assertEqual(cited, {key.encode('ascii') for key in EVIDENCE})
        page = Page(ROOT / 'docs/programme/publications.html')
        audit = (ROOT / 'tools/publications-audit.md').read_text()
        for key, evidence in EVIDENCE.items():
            with self.subTest(key=key):
                self.assertIn('bib-' + key, page.ids)
                self.assertIn(evidence, page.links)
                self.assertIn(evidence, audit)
                self.assertIn(key, audit)
        self.assertIn(b'EP/Z534328/1', source)
        self.assertIn(b'18 September 2026', source)
        self.assertNotIn(b'<html-div-class|', source)
        self.assertIn(b'<style|<tuple|notes|stochfields|notes-meta>>', source)

    def test_publication_status_and_doi_survive_export(self):
        html = (ROOT / 'docs/programme/publications.html').read_text()
        page = Page(ROOT / 'docs/programme/publications.html')
        self.assertIn('StochFields: published and accepted papers', html)
        self.assertIn('Accepted for publication', html)
        self.assertIn('StochFields: preprints', html)
        self.assertIn('https://doi.org/10.1007/s42543-026-00123-8', page.links)
        self.assertIn('https://doi.org/10.1093/ptep/ptag101', page.links)
        self.assertIn('https://doi.org/10.1007/s00220-025-05522-z', page.links)
        self.assertIn('Article 073B02.', html)
        self.assertNotIn('2026(7):73', html)
        for arxiv_id in ('2401.13648', '2607.09023', '2510.20716',
                         '2608.11106', '2511.11269', '2510.13460',
                         '2307.11580', '2303.18112'):
            self.assertIn('https://doi.org/10.48550/arXiv.' + arxiv_id, page.links)
        self.assertNotIn('[?]', html)
        self.assertNotIn('ouml', html)

    def test_funding_scopes_remain_separate(self):
        source = (ROOT / 'src/programme/publications.tm').read_bytes()
        ukri, rest = source.split(b'<section*|Related work>', 1)
        related, simons = rest.split(b'<section*|Simons Collaboration>', 1)
        # The bibliography following the Simons section naturally contains both.
        simons = simons.split(b'<bibliography|', 1)[0]
        for key in UKRI_EVIDENCE:
            self.assertIn(b'<cite|' + key.encode() + b'>', ukri)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', simons)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', related)
        for key in SIMONS_EVIDENCE:
            self.assertIn(b'<cite|' + key.encode() + b'>', simons)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', ukri)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', related)
        for key in RELATED_EVIDENCE:
            self.assertIn(b'<cite|' + key.encode() + b'>', related)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', ukri)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', simons)
        page = Page(ROOT / 'docs/programme/publications.html')
        self.assertIn('simons-collaboration', page.ids)
        self.assertIn('https://probabilistic-qft.org/', page.links)
        self.assertIn('related-work', page.ids)

    def test_requested_papers_are_unique_and_preserve_native_names(self):
        source = (ROOT / 'src/programme/publications.tm').read_bytes()
        for key in (*RELATED_EVIDENCE, 'GubinelliMeyer2026'):
            self.assertEqual(source.count(b'<cite|' + key.encode() + b'>'), 1)
        self.assertIn(b'Wilson--It\xf4 diffusions', source)
        self.assertIn(b'Pawe\xaa Duch', source)
        html = (ROOT / 'docs/programme/publications.html').read_text()
        self.assertIn('Wilson–Itô diffusions', unescape(html))
        self.assertIn('Paweł Duch', unescape(html))
        page = Page(ROOT / 'docs/programme/publications.html')
        for anchor in ('wilson-ito', 'duch-gubinelli-rinaldi', 'gubinelli-meyer'):
            self.assertIn(anchor, page.ids)

    def test_publications_are_reachable_from_every_branch(self):
        for path, target in (
            ('main.html', 'programme/publications.html'),
            ('programme/programme.html', './publications.html'),
            ('people/people.html', '../programme/publications.html'),
        ):
            with self.subTest(page=path):
                page = Page(ROOT / 'docs' / path)
                # TeXmacs may normalise a leading './' in relative URLs.
                self.assertIn(target.removeprefix('./'),
                              [link.removeprefix('./') for link in page.links])


if __name__ == '__main__':
    unittest.main()
