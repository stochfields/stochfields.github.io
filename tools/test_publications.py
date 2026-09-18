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
EXCLUDED_SIMONS_WORKS = {
    'Bernard2026', 'DeCesareRychkov2026', 'FelderVeselovNekrasov2026',
    'XiaoXie2025', 'CoeHairerTolomeo2025',
}
RELATED_EVIDENCE = {
    'BailleulChevyrevGubinelli2023': 'https://arxiv.org/pdf/2307.11580v1',
    'DuchGubinelliRinaldi2023': 'https://arxiv.org/pdf/2303.18112v4#page=8',
}
EVIDENCE = {
    **{key: 'https://arxiv.org/pdf/' + value
       for key, value in UKRI_EVIDENCE.items()},
    **RELATED_EVIDENCE,
}
# Checked group-author evidence, separate from funding evidence. These spellings
# are ASCII in both native TeXmacs and BibTeX; verify any new names in both formats.
GROUP_AUTHOR_EVIDENCE = {
    'GubinelliLiLiOh2026': ('Massimiliano Gubinelli', 'Gubinelli, Massimiliano'),
    'GubinelliMeyer2026': ('Sarah-Jean Meyer', 'Meyer, Sarah-Jean'),
    'GrecoGubinelliLiuOh2026': ('Massimiliano Gubinelli', 'Gubinelli, Massimiliano'),
    'ChevyrevGubinelli2025': ('Massimiliano Gubinelli', 'Gubinelli, Massimiliano'),
    'BailleulChevyrevGubinelli2023': ('Massimiliano Gubinelli', 'Gubinelli, Massimiliano'),
    'DuchGubinelliRinaldi2023': ('Massimiliano Gubinelli', 'Gubinelli, Massimiliano'),
}


class PublicationTests(unittest.TestCase):
    def test_publications_hero_uses_the_shared_banner(self):
        source = (ROOT / 'src/programme/publications.tm').read_bytes()
        hero = b'stochfields-publications-hero.png'
        self.assertEqual(source.count(hero), 1)
        self.assertIn(b'<sf-wide-banner|<sf-accessible-image||<image|', source)
        self.assertLess(source.index(hero), source.index(b'<chapter*|'))
        page = Page(ROOT / 'docs/programme/publications.html')
        images = [image for image in page.images
                  if image.get('src', '').endswith(hero.decode('ascii'))]
        self.assertEqual(len(images), 1)
        self.assertEqual(images[0]['alt'], '')  # Decorative, not scientific data.
        self.assertTrue((ROOT / 'resources' / hero.decode('ascii')).is_file())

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
        for arxiv_id in ('2401.13648', '2607.09023', '2510.20716',
                         '2307.11580', '2303.18112'):
            self.assertIn('https://doi.org/10.48550/arXiv.' + arxiv_id, page.links)
        self.assertNotIn('[?]', html)
        self.assertNotIn('ouml', html)

    def test_funding_scopes_remain_separate(self):
        source = (ROOT / 'src/programme/publications.tm').read_bytes()
        ukri, rest = source.split(b'<section*|Related work>', 1)
        related = rest.split(b'<bibliography|', 1)[0]
        for key in UKRI_EVIDENCE:
            self.assertIn(b'<cite|' + key.encode() + b'>', ukri)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', related)
        for key in RELATED_EVIDENCE:
            self.assertIn(b'<cite|' + key.encode() + b'>', related)
            self.assertNotIn(b'<cite|' + key.encode() + b'>', ukri)
        page = Page(ROOT / 'docs/programme/publications.html')
        self.assertIn('related-work', page.ids)

    def test_every_listed_work_has_a_verified_group_author(self):
        self.assertEqual(set(GROUP_AUTHOR_EVIDENCE), set(EVIDENCE))
        people = (ROOT / 'src/people/people.tm').read_bytes()
        group = people.split(b'<section|Core collaborators>', 1)[0]
        names = set(re.findall(rb'<sf-person-name\|<hlink\|([^|]+)\|', group))
        bibliography = (ROOT / 'src/programme/stochfields-programme.bib').read_text()
        records = dict(re.findall(r'@\w+\{([^,]+),(.*?)(?=\n@|\Z)',
                                  bibliography, re.S))
        for key, (native_name, bib_name) in GROUP_AUTHOR_EVIDENCE.items():
            with self.subTest(key=key):
                self.assertIn(native_name.encode('ascii'), names)
                author_field = re.search(r'author\s*=\s*\{(.*?)\},',
                                         records[key], re.S).group(1)
                self.assertIn(bib_name, author_field.split(' and '))

    def test_wider_simons_works_are_excluded(self):
        for relative in ('src/programme/publications.tm',
                         'docs/programme/publications.html',
                         'src/programme/stochfields-programme.bib',
                         'docs/programme/stochfields-programme.bib'):
            content = (ROOT / relative).read_bytes()
            for key in EXCLUDED_SIMONS_WORKS:
                with self.subTest(path=relative, key=key):
                    self.assertNotIn(key.encode('ascii'), content)
        page = Page(ROOT / 'docs/programme/publications.html')
        self.assertNotIn('simons-collaboration', page.ids)
        self.assertIn('../people/people.html', page.links)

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
