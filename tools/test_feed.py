"""Atom regressions using production Scheme enumeration and date helpers.

Guile is optional for Scheme fixtures; generated-feed checks use only Python.
The production generator runs inside TeXmacs, whose embedded Guile is 1.8, so
the fixtures target a standalone Guile 1.8 and supply the TeXmacs boot macros
the helpers rely on.
"""
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from urllib.parse import urlsplit
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
NS = {'a': 'http://www.w3.org/2005/Atom'}
GUILE = shutil.which('guile')
HELPERS = ('(read-lines command-lines git-lines numeric-lines git-dirty? '
           'article-dates feed-xml-escape notes-directory-entries notes-texmacs-paths)')
# Mirrors progs/kernel/boot/abbrevs.scm, which TeXmacs loads before any plugin.
TEXMACS_PRELUDE = """
(define-macro (when cond? . body) `(if ,cond? (begin ,@body)))
(define-macro (unless cond? . body) `(if (not ,cond?) (begin ,@body)))
(define-macro (with var val . body)
  (if (or (pair? var) (null? var))
      `(apply (lambda ,var ,@body) ,val)
      `(let ((,var ,val)) ,@body)))
"""
FIRST, LAST, DIRTY = 1600000000, 1610000000, 1620000000

def guile_env(**extra):
    """Let Guile 1.8 find its SRFI shared libraries outside the default path."""
    env = dict(os.environ, **extra)
    lib = str(Path(GUILE).resolve().parents[1] / 'lib')
    env['LTDL_LIBRARY_PATH'] = os.pathsep.join(
        filter(None, (lib, env.get('LTDL_LIBRARY_PATH'))))
    return env


def run_scheme(expression, repo):
    """Evaluate the real filesystem/date helpers without TeXmacs-only APIs."""
    script = TEXMACS_PRELUDE + f"""
(use-modules (ice-9 popen) (ice-9 rdelim) (srfi srfi-1) (srfi srfi-13))
(call-with-input-file {json.dumps(str(ROOT / 'notes-tools.scm'))}
  (lambda (port)
    (let loop ((form (read port)))
      (unless (eof-object? form)
        (when (and (pair? form) (eq? (car form) 'define)
                   (pair? (cadr form)) (memq (caadr form) '{HELPERS}))
          (eval form (current-module)))
        (loop (read port))))))
(write {expression})
"""
    result = subprocess.run([GUILE, '-c', script],
                            env=guile_env(NOTES=str(repo)),
                            check=True, capture_output=True, text=True,
                            timeout=15)
    return result.stdout.strip()


@unittest.skipUnless(GUILE, 'Enumeration fixtures require Guile')
class FileEnumerationTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix='nested feed ')
        self.addCleanup(self.tmp.cleanup)
        self.repo = Path(self.tmp.name)
        self.source = self.repo / 'source tree'
        self.source.mkdir()

    def add_file(self, name):
        path = self.source / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(b'fixture\n')
        return path

    def paths(self):
        expression = (f'(string-join (notes-texmacs-paths '
                      f'{json.dumps(str(self.source))}) "\\n")')
        # Guile 1.8 writes newlines inside strings literally; JSON must allow them.
        result = json.loads(run_scheme(expression, self.repo), strict=False)
        return [str(Path(path).relative_to(self.source))
                for path in result.splitlines()]

    def test_root_and_arbitrarily_nested_pages_keep_full_paths(self):
        expected = ['root.tm', 'branch/main.tm', 'branch/root.tm',
                    'branch/two/topic.tm', 'branch/two/three/topic.tm',
                    "space's branch/deep/leaf.tm", 'directory.tm/child.tm']
        for name in reversed(expected):
            self.add_file(name)
        self.assertEqual(sorted(self.paths()), sorted(expected))
        self.assertEqual(self.paths(), self.paths())

    def test_skips_hidden_entries_non_documents_and_backups_at_every_depth(self):
        for name in ['.hidden.tm', '.cache/secret.tm', 'branch/.drafts/draft.tm',
                     'branch/.hidden.tm', 'branch/page.tm~', 'branch/page.tm#',
                     'branch/page.ts', 'branch/page.html']:
            self.add_file(name)
        self.add_file('branch/deep/public.tm')
        self.assertEqual(self.paths(), ['branch/deep/public.tm'])

    def test_symlinks_cannot_loop_duplicate_or_escape_the_source_tree(self):
        page = self.add_file('branch/deep/page.tm')
        outside = self.repo / 'outside'
        outside.mkdir()
        (outside / 'private.tm').write_bytes(b'outside\n')
        (self.source / 'branch/loop').symlink_to(self.source, target_is_directory=True)
        (self.source / 'external').symlink_to(outside, target_is_directory=True)
        (self.source / 'duplicate.tm').symlink_to(page)
        (self.source / 'broken.tm').symlink_to(self.repo / 'missing.tm')
        self.assertEqual(self.paths(), ['branch/deep/page.tm'])

    def test_empty_directories_return_no_pages(self):
        (self.source / 'one/two/three').mkdir(parents=True)
        self.assertEqual(self.paths(), [])



@unittest.skipUnless(GUILE and shutil.which('git'), 'Date fixtures require Guile and Git')
class ArticleDateTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix='feed repo ')
        self.addCleanup(self.tmp.cleanup)
        self.repo = Path(self.tmp.name)
        self.file = self.repo / "src/reviews/a space's $(literal).tm"
        self.file.parent.mkdir(parents=True)
        self.git('init', '-q')
        self.git('config', 'user.email', 'feed-test@example.invalid')
        self.git('config', 'user.name', 'Feed Test')
        self.file.write_bytes(b'first\n')
        self.commit(FIRST)
        self.file.write_bytes(b'second\n')
        self.commit(LAST)

    def git(self, *args, **kwargs):
        return subprocess.run(['git', '-C', str(self.repo), *args], check=True,
                              capture_output=True, text=True, **kwargs)

    def commit(self, timestamp):
        self.git('add', '--', str(self.file.relative_to(self.repo)))
        env = dict(os.environ, GIT_AUTHOR_DATE=f'{timestamp} +0000',
                   GIT_COMMITTER_DATE=f'{timestamp} +0000')
        self.git('commit', '-qm', 'Fixture content', env=env)

    def scheme(self, expression):
        return run_scheme(expression, self.repo)

    def dates(self):
        expression = (f'(article-dates {json.dumps(str(self.file))} '
                      f'{json.dumps(str(self.file.relative_to(self.repo)))})')
        return tuple(map(int, self.scheme(expression).strip('()').split()))

    def test_xml_metacharacters_are_escaped_once(self):
        escaped = self.scheme('(feed-xml-escape "A&B < C > D; literal &amp;")')
        self.assertEqual(json.loads(escaped),
                         'A&amp;B &lt; C &gt; D; literal &amp;amp;')

    def test_checkout_or_touch_does_not_change_clean_dates(self):
        os.utime(self.file, (DIRTY, DIRTY))
        self.assertEqual(self.dates(), (LAST, FIRST))

    def test_unstaged_content_uses_mtime(self):
        self.file.write_bytes(b'working change\n')
        os.utime(self.file, (DIRTY, DIRTY))
        self.assertEqual(self.dates(), (DIRTY, FIRST))

    def test_staged_content_uses_mtime(self):
        self.file.write_bytes(b'staged change\n')
        self.git('add', '--', str(self.file.relative_to(self.repo)))
        os.utime(self.file, (DIRTY, DIRTY))
        self.assertEqual(self.dates(), (DIRTY, FIRST))

    def test_dirty_old_mtime_does_not_predate_last_commit(self):
        self.file.write_bytes(b'restored old file\n')
        os.utime(self.file, (FIRST - 1, FIRST - 1))
        self.assertEqual(self.dates(), (LAST, FIRST))

    def test_new_untracked_page_uses_mtime_for_both_dates(self):
        self.file = self.file.with_name('new.tm')
        self.file.write_bytes(b'new\n')
        os.utime(self.file, (DIRTY, DIRTY))
        self.assertEqual(self.dates(), (DIRTY, DIRTY))

    def test_rename_follows_publication_history(self):
        renamed = self.file.with_name('renamed.tm')
        self.git('mv', '--', str(self.file.relative_to(self.repo)),
                 str(renamed.relative_to(self.repo)))
        self.file = renamed
        self.commit(DIRTY)
        os.utime(self.file, (DIRTY + 100, DIRTY + 100))
        self.assertEqual(self.dates(), (DIRTY, FIRST))

    def test_source_archive_without_git_history_uses_mtime(self):
        # Temporarily hide only the fixture's own Git metadata.
        (self.repo / '.git').rename(self.repo / 'fixture-git')
        os.utime(self.file, (DIRTY, DIRTY))
        self.assertEqual(self.dates(), (DIRTY, DIRTY))


class GeneratedFeedTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.feed = ET.parse(ROOT / 'docs/notes.atom').getroot()
        cls.entries = cls.feed.findall('a:entry', NS)

    def test_stable_unique_absolute_ids(self):
        identifiers = [self.feed.findtext('a:id', namespaces=NS)]
        for entry in self.entries:
            ident = entry.findtext('a:id', namespaces=NS)
            self.assertTrue(ident.endswith('.tm'), ident)
            identifiers.append(ident)
        self.assertEqual(len(identifiers), len(set(identifiers)))
        for ident in identifiers:
            self.assertIn(urlsplit(ident).scheme, ('tag', 'urn'))

    def test_dates_are_ordered_and_feed_tracks_content(self):
        self.assertTrue(self.entries)
        dates = []
        for entry in self.entries:
            updated = entry.findtext('a:updated', namespaces=NS)
            published = entry.findtext('a:published', namespaces=NS)
            for date in (updated, published):
                self.assertRegex(date, r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z$')
            self.assertLessEqual(published, updated)
            dates.append(updated)
        self.assertEqual(dates, sorted(dates, reverse=True))
        self.assertEqual(self.feed.findtext('a:updated', namespaces=NS), max(dates))
        for date in set(dates):
            ids = [entry.findtext('a:id', namespaces=NS)
                   for entry in self.entries
                   if entry.findtext('a:updated', namespaces=NS) == date]
            self.assertEqual(ids, sorted(ids))

    def test_metadata_is_plain_text_with_valid_encoding(self):
        for entry in self.entries:
            for name in ('title', 'summary'):
                node = entry.find('a:' + name, NS)
                if node is not None:
                    self.assertEqual(len(node), 0, ET.tostring(node))
                    self.assertTrue(node.text.strip())
                    self.assertNotIn('\ufffd', node.text)

    def test_every_entry_points_to_generated_page(self):
        for entry in self.entries:
            href = entry.find('a:link', NS).get('href')
            path = urlsplit(href).path.split('/docs/', 1)[-1]
            self.assertTrue((ROOT / 'docs' / path).is_file(), href)


if __name__ == '__main__':
    unittest.main()
