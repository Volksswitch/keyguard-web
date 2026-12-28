"""The training course as a series of workshops, in one Word document (Ken, 23 Dec 2026: how
he would teach the course in a workshop, or a series of them).

    python scripts/video/workshop_doc.py
        reads  Volksswitch LLC\\Instruction Sessions\\Web App Training Workshops\\workshop-plan.json
        writes Keyguard Designer Training Workshops - Pictures and Narration.docx, beside it

The plan groups the course's nine routes (training.json) into sessions and says what each
session is for, what to bring, and how to run it. It lives with Ken's other workshop material,
outside this repository, because this repository is public. Every route must be in exactly
one session, in the training page's order.

Each session lists its routes' stops in order. A how-to video is one line, with its length
(and, when it was already met, the session it was met in). A training lesson is shown in
full: every picture as the learner sees it, with the narration spoken over it. A blue box
marks every place a lesson sends the learner to a how-to video:

  - named in the narration: a how-to video's title (course.json) appears in what is said,
    including the "Next: ..." the renderer puts in for "{next}";
  - described in the narration without its title: the DESCRIBED table below, kept by hand.
    The builder stops if a phrase in it is no longer said, so the table can't go stale;
  - listed as "To go deeper" under the lesson on its training page (a stop's "deeper").

Nothing is rendered here. The pictures are the last render's (Videos/.frames/<id>), and the
narration is that render's subtitles (Videos/<id>.srt), so the document shows exactly what
the published lessons show and say. Run "sync videos" first if the lessons have changed.
The document is an output; never hand-edit it.
"""
import datetime
import json
import os
import re
import subprocess
import sys

from docx import Document
from docx.enum.text import WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
VIDEOS = os.path.join(ROOT, 'Videos')
HERE = os.path.join(ROOT, 'scripts', 'video')
WORKSHOPS = os.path.join(os.environ['OneDrive'], '4 T-Z', 'Volksswitch LLC', 'Instruction Sessions',
                         'Web App Training Workshops')
PLAN = os.path.join(WORKSHOPS, 'workshop-plan.json')
OUT = os.path.join(WORKSHOPS, 'Keyguard Designer Training Workshops - Pictures and Narration.docx')

NAVY = RGBColor(0x1F, 0x38, 0x64)
BLUE = RGBColor(0x2E, 0x74, 0xB5)
GREY = RGBColor(0x52, 0x60, 0x6D)
BOX_FILL = 'DEEBF7'
BOX_EDGE = '2E74B5'
NOTE_FILL = 'F2F2F2'
NOTE_EDGE = '7F7F7F'

# Places where a lesson's narration points to how-to videos without saying their titles.
# (lesson, words it says) -> the videos meant. Checked against the narration on every build.
DESCRIBED = {
    ('t5-mounting-method', 'each have a video of their own'):
        ['7.9-clip-on-straps', '7.7-posts', '7.8-frame'],
    ('t10-model-the-app', 'The next lessons show how to measure an app'):
        ['2.2-layout-from-screenshot', '2.3-millimeters', '2.4-data-form', '2.5-pixels-or-millimeters'],
    ('t11-model-the-case', 'has a video of its own'):
        ['7.5-unequal-case-openings', '7.6-tight-cases'],
}


def load(path):
    with open(path, encoding='utf-8') as f:
        return json.load(f)


def narration(lesson_id):
    """The render's subtitles, one entry per picture, in order."""
    with open(os.path.join(VIDEOS, f'{lesson_id}.srt'), encoding='utf-8') as f:
        blocks = re.split(r'\n\s*\n', f.read().strip())
    return [' '.join(r.strip() for r in b.strip().splitlines()[2:]) for b in blocks]


def seconds_of(item_id):
    return load(os.path.join(VIDEOS, f'{item_id}.json'))['seconds']


def minutes(seconds):
    m, s = divmod(int(round(seconds)), 60)
    return f'{m} min {s:02d} s' if m else f'{s} s'


def shade(paragraph, fill=BOX_FILL, edge=BOX_EDGE):
    """A tinted box with a bar down its left side."""
    ppr = paragraph._p.get_or_add_pPr()
    shd = OxmlElement('w:shd')
    shd.set(qn('w:val'), 'clear')
    shd.set(qn('w:color'), 'auto')
    shd.set(qn('w:fill'), fill)
    ppr.append(shd)
    bdr = OxmlElement('w:pBdr')
    left = OxmlElement('w:left')
    left.set(qn('w:val'), 'single')
    left.set(qn('w:sz'), '24')
    left.set(qn('w:space'), '6')
    left.set(qn('w:color'), edge)
    bdr.append(left)
    ppr.append(bdr)
    paragraph.paragraph_format.left_indent = Inches(0.12)


def cell_fill(cell, fill):
    tcpr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement('w:shd')
    shd.set(qn('w:val'), 'clear')
    shd.set(qn('w:color'), 'auto')
    shd.set(qn('w:fill'), fill)
    tcpr.append(shd)


def page_number_footer(section, text):
    p = section.footer.paragraphs[0]
    p.text = ''
    r = p.add_run(text + '    Page ')
    r.font.size = Pt(8)
    r.font.color.rgb = GREY
    fld = OxmlElement('w:fldSimple')
    fld.set(qn('w:instr'), 'PAGE')
    run = OxmlElement('w:r')
    rpr = OxmlElement('w:rPr')
    sz = OxmlElement('w:sz')
    sz.set(qn('w:val'), '16')
    rpr.append(sz)
    t = OxmlElement('w:t')
    t.text = '1'
    run.append(rpr)
    run.append(t)
    fld.append(run)
    p._p.append(fld)


class Writer:
    def __init__(self):
        self.doc = Document()
        sec = self.doc.sections[0]
        sec.page_width, sec.page_height = Inches(8.5), Inches(11)
        sec.left_margin = sec.right_margin = Inches(1)
        sec.top_margin = sec.bottom_margin = Inches(0.8)
        self.doc.styles['Normal'].font.name = 'Calibri'
        self.doc.styles['Normal'].font.size = Pt(11)
        page_number_footer(sec, 'Keyguard Designer training as a workshop series')

    def para(self, text='', size=11, color=None, bold=False, italic=False, after=6, before=0):
        p = self.doc.add_paragraph()
        if text:
            self.run(p, text, size, color, bold, italic)
        p.paragraph_format.space_after = Pt(after)
        p.paragraph_format.space_before = Pt(before)
        return p

    @staticmethod
    def run(p, text, size=11, color=None, bold=False, italic=False):
        r = p.add_run(text)
        r.font.size = Pt(size)
        r.bold = bold
        r.italic = italic
        if color is not None:
            r.font.color.rgb = color
        return r

    def bullets(self, items, size=10.5):
        for t in items:
            p = self.doc.add_paragraph(style='List Bullet')
            self.run(p, t, size)
            p.paragraph_format.space_after = Pt(2)

    def page_break(self):
        self.doc.paragraphs[-1].add_run().add_break(WD_BREAK.PAGE)


def main():
    training = load(os.path.join(HERE, 'training.json'))
    course = load(os.path.join(HERE, 'course.json'))
    if not os.path.exists(PLAN):
        print(f'STOPPING - no workshop plan at {PLAN}')
        sys.exit(1)
    plan = load(PLAN)
    videos = {v['id']: v for g in course['groups'] for v in g['items']}
    routes = {r['key']: r for r in training['routes']}

    problems = []
    planned = [k for s in plan['sessions'] for k in s['routes']]
    if planned != [r['key'] for r in training['routes']]:
        problems.append('the plan\'s sessions must hold every route once, in the training page\'s order: '
                        f'plan has {planned}, the course has {[r["key"] for r in training["routes"]]}')

    lessons = {}
    for route in training['routes']:
        for stop in route['stops']:
            if 'video' in stop and stop['video'] not in videos:
                problems.append(f'{route["key"]}: {stop["video"]} is not a how-to video')
            if 'lesson' not in stop:
                continue
            lid = stop['lesson']
            frames = sorted(f for f in os.listdir(os.path.join(VIDEOS, '.frames', lid)) if f.endswith('.png'))
            said = narration(lid)
            if len(frames) != len(said):
                problems.append(f'{lid}: {len(frames)} pictures but {len(said)} lines of narration')
            refs = []  # (picture number or None, video id, how)
            for i, line in enumerate(said):
                low = line.lower()
                for vid, v in videos.items():
                    if v['title'].lower() in low:
                        refs.append((i + 1, vid, 'named'))
                for (dl, phrase), vids in DESCRIBED.items():
                    if dl == lid and phrase.lower() in low:
                        refs += [(i + 1, vid, 'described') for vid in vids
                                 if not any(r[0] == i + 1 and r[1] == vid for r in refs)]
            for (dl, phrase) in DESCRIBED:
                if dl == lid and not any(phrase.lower() in s.lower() for s in said):
                    problems.append(f'{lid}: the narration no longer says "{phrase}" (DESCRIBED table)')
            refs += [(None, vid, 'to go deeper') for vid in stop.get('deeper', [])]
            for _, vid, _h in refs:
                if vid not in videos:
                    problems.append(f'{lid}: points to {vid}, which is not a how-to video')
            lessons[lid] = dict(frames=frames, said=said, refs=refs, meta=load(os.path.join(VIDEOS, f'{lid}.json')))
    if problems:
        print('STOPPING - nothing written:')
        for p in problems:
            print('  ' + p)
        sys.exit(1)

    # The "if something goes wrong" lines are only in the lesson scripts.
    dump = subprocess.run(
        ['node', '--input-type=module', '-e',
         'import {pathToFileURL} from "node:url";'
         'const out={};'
         'for (const f of process.argv.slice(1)) {'
         ' const m=(await import(pathToFileURL(f).href)).default; out[m.id]=m.trouble||[]; }'
         'console.log(JSON.stringify(out));',
         *[os.path.join(HERE, 'scripts', lid + '.mjs') for lid in lessons]],
        capture_output=True, text=True, encoding='utf-8', check=True)
    trouble = json.loads(dump.stdout)

    def session_stats(s):
        ids = [st.get('lesson') or st.get('video') for k in s['routes'] for st in routes[k]['stops']
               if 'lesson' in st or 'video' in st]
        unique = list(dict.fromkeys(ids))
        n_lessons = sum(1 for i in unique if i in lessons)
        return sum(seconds_of(i) for i in unique), len(unique) - n_lessons, n_lessons

    w = Writer()
    today = datetime.date.today().strftime('%B %d, %Y').replace(' 0', ' ')
    w.para(plan['title'], 24, NAVY, bold=True, after=2)
    w.para('Every session, every stop, and every lesson picture with its narration', 14, BLUE, after=4)
    w.para(f'Made {today}, from the lessons as last made by "sync videos".', 10, GREY, after=12)
    w.para(plan['intro'], 11, after=8)
    w.para(training['intro'], 10.5, GREY, italic=True, after=10)

    table = w.doc.add_table(rows=1, cols=4)
    table.style = 'Table Grid'
    for c, h in zip(table.rows[0].cells, ('Session', 'Routes', 'Video time', 'Videos and lessons')):
        c.text = ''
        w.run(c.paragraphs[0], h, 10, NAVY, bold=True)
        cell_fill(c, BOX_FILL)
    for n, s in enumerate(plan['sessions'], 1):
        secs, nv, nl = session_stats(s)
        cells = table.add_row().cells
        cells[0].text = ''
        w.run(cells[0].paragraphs[0], f'{n}. {s["name"]}', 10, bold=True)
        cells[1].text = ''
        w.run(cells[1].paragraphs[0], ', '.join(routes[k]['name'] for k in s['routes']), 10)
        cells[2].text = ''
        w.run(cells[2].paragraphs[0], f'{round(secs / 60)} min', 10)
        cells[3].text = ''
        w.run(cells[3].paragraphs[0], f'{nv} videos, {nl} lesson{"s" if nl != 1 else ""}', 10)
    for row in table.rows:
        for c, width in zip(row.cells, (Inches(2.3), Inches(2.3), Inches(0.8), Inches(1.1))):
            c.width = width
    w.para('Video time counts each video once per session; a video met in an earlier session is '
           'counted again where it appears.', 9, GREY, italic=True, before=4, after=10)

    key = w.para('', after=6)
    w.run(key, 'How to read the stops. ', 10.5, NAVY, bold=True)
    w.run(key, 'A how-to video is one line: its number, title and length. A training lesson starts '
               'on a new page, with all its pictures. A blue box marks every place a lesson sends the '
               'learner to a how-to video: ', 10.5)
    for word, rest in (('named', ' when the narration says its title, '),
                       ('described', ' when it speaks of the video without its title, and '),
                       ('to go deeper', ' when the training page lists it under the lesson.')):
        w.run(key, word, 10.5, bold=True)
        w.run(key, rest, 10.5)
    shade(key)

    seen = {}  # video id -> session number where first listed
    for n, s in enumerate(plan['sessions'], 1):
        secs, nv, nl = session_stats(s)
        w.page_break()
        w.para(f'Session {n} of {len(plan["sessions"])}', 11, BLUE, bold=True, after=0)
        w.para(s['name'], 22, NAVY, bold=True, after=2)
        w.para(f'{", ".join(routes[k]["name"] for k in s["routes"])}  ·  about {round(secs / 60)} min of video: '
               f'{nv} how-to videos and {nl} lesson{"s" if nl != 1 else ""}', 10, GREY, after=8)
        p = w.para('', after=8)
        w.run(p, 'Goal: ', bold=True)
        w.run(p, s['goal'])
        if s['before']:
            w.para('Before the session', 12, NAVY, bold=True, after=2)
            w.bullets(s['before'])
        if s['notes']:
            w.para('Running it', 12, NAVY, bold=True, after=2, before=6)
            w.bullets(s['notes'])

        for k in s['routes']:
            route = routes[k]
            h = w.para(f'Route: {route["name"]}', 15, BLUE, bold=True, after=2, before=14)
            h.paragraph_format.keep_with_next = True
            a = w.para(route['about'], 10.5, after=6)
            a.paragraph_format.keep_with_next = True
            for stop in route['stops']:
                if 'note' in stop:
                    p = w.para(stop['note'], 10.5, GREY, italic=True, after=2, before=4)
                    p.paragraph_format.keep_with_next = True
                elif 'video' in stop:
                    v = videos[stop['video']]
                    p = w.para('', after=3)
                    p.paragraph_format.left_indent = Inches(0.2)
                    w.run(p, '▷  ', 10.5, BLUE)
                    w.run(p, f'How-to video {v["num"]}  ', 10.5, NAVY, bold=True)
                    w.run(p, v['title'], 10.5)
                    w.run(p, f'   {minutes(seconds_of(stop["video"]))}', 9.5, GREY)
                    if stop['video'] in seen:
                        where = ('earlier in this session' if seen[stop['video']] == n
                                 else f'also in Session {seen[stop["video"]]}')
                        w.run(p, f'  ({where})', 9.5, GREY, italic=True)
                    else:
                        seen[stop['video']] = n
                    if stop.get('say'):
                        p.add_run().add_break()
                        w.run(p, stop['say'], 9.5, GREY)
                else:
                    lesson_pages(w, stop, route, lessons[stop['lesson']], trouble.get(stop['lesson'], []), videos)
            if route.get('then'):
                p = w.para('', after=8, before=10)
                w.run(p, 'Where this route leads: ', 10.5, bold=True)
                w.run(p, route['then'], 10.5)
                shade(p, NOTE_FILL, NOTE_EDGE)

    # The course's help for anyone stuck, on every route.
    if training.get('stuck'):
        w.page_break()
        w.para('When someone is stuck', 18, NAVY, bold=True, after=4)
        w.para('The training page offers these on every route. In a workshop they are a handout for '
               'whoever hits a problem, at any session.', 10.5, after=6)
        for vid in training['stuck']:
            v = videos[vid]
            p = w.para('', after=3)
            p.paragraph_format.left_indent = Inches(0.2)
            w.run(p, '▷  ', 10.5, BLUE)
            w.run(p, f'How-to video {v["num"]}  ', 10.5, NAVY, bold=True)
            w.run(p, v['title'], 10.5)
            w.run(p, f'   {minutes(seconds_of(vid))}', 9.5, GREY)

    os.makedirs(WORKSHOPS, exist_ok=True)
    w.doc.save(OUT)
    pictures = sum(len(l['frames']) for l in lessons.values())
    print(f'{len(plan["sessions"])} sessions, {len(training["routes"])} routes, {len(lessons)} lessons, '
          f'{pictures} pictures -> {OUT}')


def lesson_pages(w, stop, route, lesson, trouble, videos):
    refs = lesson['refs']
    w.page_break()
    w.para(f"Training lesson {stop['num']}  ·  Route: {route['name']}  ·  "
           f"{lesson['meta']['pictures']} pictures, {minutes(lesson['meta']['seconds'])}", 9.5, GREY, after=2)
    w.para(f"{stop['num']}  {stop['title']}", 18, NAVY, bold=True, after=4)
    p = w.para('', after=8)
    w.run(p, "What you'll learn: ", bold=True)
    w.run(p, stop['learn'])

    vids = list(dict.fromkeys(r[1] for r in refs))
    box = w.para('', after=12)
    if vids:
        w.run(box, 'How-to videos this lesson points to', 10.5, NAVY, bold=True)
        for vid in vids:
            ways = []
            for how, label in (('named', 'named in picture '), ('described', 'described in picture ')):
                pics = [r[0] for r in refs if r[1] == vid and r[2] == how]
                if pics:
                    ways.append(label + ', '.join(map(str, pics)))
            if any(r[1] == vid and r[2] == 'to go deeper' for r in refs):
                ways.append('to go deeper, on the training page')
            box.add_run().add_break()
            w.run(box, f"▶  {videos[vid]['num']}  {videos[vid]['title']}", 10.5)
            w.run(box, f"  ({'; '.join(ways)})", 9.5, GREY)
    else:
        w.run(box, 'This lesson does not point to any how-to video.', 10.5, italic=True)
    shade(box)

    total = len(lesson['frames'])
    for i, (frame, line) in enumerate(zip(lesson['frames'], lesson['said'])):
        lab = w.para(f'Picture {i + 1} of {total}', 9, GREY, bold=True, after=2, before=6)
        lab.paragraph_format.keep_with_next = True
        pic = w.doc.add_paragraph()
        pic.paragraph_format.keep_with_next = True
        pic.paragraph_format.space_after = Pt(4)
        pic.add_run().add_picture(os.path.join(VIDEOS, '.frames', stop['lesson'], frame), width=Inches(6.5))
        here = [r for r in refs if r[0] == i + 1]
        said = w.para(line, 11, after=4 if here else 12)
        said.paragraph_format.keep_together = True
        if here:
            said.paragraph_format.keep_with_next = True
            mark = w.para('', after=12)
            for j, (_p, vid, how) in enumerate(here):
                if j:
                    mark.add_run().add_break()
                w.run(mark, f"▶  How-to video {videos[vid]['num']}, {videos[vid]['title']}", 10, NAVY, bold=True)
                w.run(mark, f'  ({how})', 9.5, GREY)
            shade(mark)

    if trouble:
        h = w.para("If something goes wrong (from the lesson's one-page guide)", 11, NAVY, bold=True,
                   after=3, before=6)
        h.paragraph_format.keep_with_next = True
        w.bullets(trouble, 11)


if __name__ == '__main__':
    main()
