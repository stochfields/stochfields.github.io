"""Homepage topics share linked headings, artwork and semantic native markup."""
from html.parser import HTMLParser
from pathlib import Path
import struct
import unittest

ROOT = Path(__file__).resolve().parents[1]


class TopicParser(HTMLParser):
    def __init__(self, html):
        super().__init__()
        self.cards = []
        self.depth = 0
        self.in_heading = False
        self.feed(html)

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == 'div':
            if attrs.get('class') == 'sf-topic-card':
                self.cards.append({'heading': '', 'links': [], 'images': []})
                self.depth = 1
            elif self.depth:
                self.depth += 1
        if not self.depth:
            return
        if tag == 'h2':
            self.in_heading = True
        if tag == 'a':
            self.cards[-1]['links'].append((attrs.get('href'), self.in_heading))
        if tag == 'img':
            self.cards[-1]['images'].append(attrs)

    def handle_endtag(self, tag):
        if tag == 'div' and self.depth:
            self.depth -= 1
        if tag == 'h2':
            self.in_heading = False

    def handle_data(self, data):
        if self.depth and self.in_heading:
            self.cards[-1]['heading'] += data


class HomeTopicTests(unittest.TestCase):
    def test_pathwise_introduction_precedes_topics_without_network_repeat(self):
        source = (ROOT / 'src/main.tm').read_bytes()
        title = b'<section*|From measures to pathwise fields>'
        self.assertEqual(source.count(title), 1)
        self.assertLess(source.index(title), source.index(b'<\\sf-home-topics>'))
        self.assertNotIn(b'<section*|Research network>', source)
        self.assertNotIn(b'<notes-link|researchers and collaborators|', source)
        html = (ROOT / 'docs/main.html').read_text()
        self.assertEqual(html.count('From measures to pathwise fields'), 1)
        self.assertLess(html.index('From measures to pathwise fields'),
                        html.index('class="sf-home-topics"'))
        self.assertIn('programme overview</a>', html)
        self.assertNotIn('Research network', html)

    def test_three_matching_cards_link_only_from_their_headings(self):
        page = TopicParser((ROOT / 'docs/main.html').read_text())
        expected = [
            ('Programme and research topics', 'programme/programme.html',
             'stochfields-programme-square.png'),
            ('People and collaborations', 'people/people.html',
             'stochfields-people-square-stylised.png'),
            ('Papers and preprints', 'programme/publications.html',
             'stochfields-publications-square.png'),
        ]
        self.assertEqual(len(page.cards), len(expected))
        for card, (title, target, artwork) in zip(page.cards, expected):
            self.assertEqual(' '.join(card['heading'].split()), title)
            self.assertEqual(card['links'], [(target, True)])
            self.assertEqual(len(card['images']), 1)
            self.assertEqual(card['images'][0]['src'], '../resources/' + artwork)
            self.assertEqual(card['images'][0]['alt'], '')
            self.assertEqual(card['images'][0]['width'], '120')

    def test_new_topic_artwork_is_square(self):
        for name in ('stochfields-programme-square.png',
                     'stochfields-people-square-stylised.png',
                     'stochfields-publications-square.png'):
            data = (ROOT / 'resources' / name).read_bytes()
            self.assertEqual(data[:8], b'\x89PNG\r\n\x1a\n')
            width, height = struct.unpack('>II', data[16:24])
            self.assertEqual(width, height)
            self.assertGreaterEqual(width, 1024)

    def test_source_uses_semantic_cards_without_repeated_footer_links(self):
        source = (ROOT / 'src/main.tm').read_bytes()
        self.assertEqual(source.count(b'<sf-home-topic|'), 3)
        self.assertNotIn(b'<html-div-class|', source)
        self.assertNotIn(b'<html-class|', source)
        self.assertNotIn(b'Meet\n  the network', source)
        self.assertNotIn(b'<section*|Papers and preprints>', source)
        self.assertEqual(source.count(b'|7.5em|||'), 3)

    def test_topic_images_use_enlarged_square_frames(self):
        css = (ROOT / 'resources/notes-base.css').read_text()
        frame = css.split('.sf-topic-artwork {', 1)[1].split('}', 1)[0]
        self.assertIn('width: 62.5%;', frame)
        self.assertIn('aspect-ratio: 1;', frame)


if __name__ == '__main__':
    unittest.main()
