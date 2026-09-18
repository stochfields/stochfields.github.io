"""Keep project-only components complete without carrying review-only markup."""
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]
CALL = re.compile(rb'<(?:\\)?(sf-[a-z-]+)(?:\||>)')


def assignments(data):
    """Extract sf-* assignment bodies without decoding Cork-encoded source."""
    result = {}
    for match in re.finditer(rb'<assign\|((?:tmhtml-)?sf-[a-z-]+)\|', data):
        depth = 1
        for index in range(match.end(), len(data)):
            if data[index - 1:index] != b'\\':
                if data[index:index + 1] == b'<':
                    depth += 1
                elif data[index:index + 1] == b'>':
                    depth -= 1
            if depth == 0:
                result[match[1]] = data[match.end():index]
                break
        else:
            raise ValueError('Unclosed assignment: ' + repr(match[1]))
    return result


class ProjectComponentTests(unittest.TestCase):
    def test_every_native_component_is_defined_used_and_exportable(self):
        definitions = assignments((ROOT / 'src/stochfields.ts').read_bytes())
        native = {name: body for name, body in definitions.items()
                  if name.startswith(b'sf-')}
        direct = set()
        for page in (ROOT / 'src').rglob('*.tm'):
            direct.update(CALL.findall(page.read_bytes()))
        reached, pending = set(), set(direct)
        while pending:
            name = pending.pop()
            self.assertIn(name, native, 'Missing native definition: ' + repr(name))
            reached.add(name)
            pending.update(set(CALL.findall(native[name])) - reached)
        self.assertEqual(set(native), reached, 'Unused project components')
        for name in direct:
            self.assertIn(b'tmhtml-' + name, definitions,
                          'Missing HTML renderer: ' + repr(name))
        for name in definitions:
            if name.startswith(b'tmhtml-'):
                self.assertIn(name.removeprefix(b'tmhtml-'), native)
        self.assertEqual((ROOT / 'src/stochfields.ts').read_bytes(),
                         (ROOT / 'docs/stochfields.ts').read_bytes())

    def test_project_css_only_styles_surviving_components(self):
        rendered = set()
        for page in (ROOT / 'docs').rglob('*.html'):
            for classes in re.findall(r'class="([^"]+)"', page.read_text()):
                rendered.update(value for value in classes.split()
                                if value.startswith('sf-'))
        css = (ROOT / 'resources/notes-base.css').read_text()
        styled = set(re.findall(r'\.(sf-[a-z-]+)', css))
        self.assertEqual(styled - rendered, set(), 'Unused project CSS classes')

    def test_notes_style_and_bibliography_support_are_retained(self):
        source = (ROOT / 'src/notes.ts').read_bytes()
        self.assertTrue(source.startswith(b'<TeXmacs|'))
        self.assertEqual(source, (ROOT / 'docs/notes.ts').read_bytes())
        for path in ('plugins/notes/styles/notes.ts',
                     'plugins/notes/progs/bibtex/publist.scm',
                     'plugins/notes/packages/publist.ts'):
            self.assertTrue((ROOT / path).is_file(), path)

    def test_retired_review_material_is_not_restored(self):
        for name in ('assemble_qft_artwork.py',
                     'import-stochastic-quantisation-review.py',
                     'make-wilson-ito-page.py', 'split-texmacs-report.py',
                     'stochastic-quantisation-foundations.tm.inc',
                     'stochastic-quantisation-literature.tm.inc',
                     'sync-stochastic-review-includes.py'):
            self.assertFalse((ROOT / 'tools' / name).exists(), name)
        for pattern in ('qft-eqft/*', 'wilson-ito/*',
                        'stochfields-*-qft-hero.png',
                        'stochfields-qft-eqft-hero.png',
                        'stochfields-variational-method-hero.png',
                        'stochfields-stochastic-quantisation*-hero.png',
                        'stochfields-complex-langevin-thimbles-hero.png',
                        'stochfields-bibliography-hero.png',
                        'funaki-coupling-diagram.svg'):
            self.assertEqual(list((ROOT / 'resources').glob(pattern)), [], pattern)
        for branch in ('programme/programme.tm', 'people/people.tm'):
            self.assertNotIn(b'<assign|paperreview|',
                             (ROOT / 'src' / branch).read_bytes())
        self.assertFalse((ROOT / 'src/programme/stochfields-review.bib').exists())
        self.assertFalse((ROOT / 'docs/programme/stochfields-review.bib').exists())
        self.assertFalse((ROOT / 'tmp/pdfs').exists())


if __name__ == '__main__':
    unittest.main()
