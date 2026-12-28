"""The training lessons as one Word document, for reading through (Ken, 23 Dec 2026: "Lessons
only but indicate when a lesson references a how to video").

    python scripts/video/lesson_review_doc.py
        writes Videos/Keyguard Designer Training Lessons - Pictures and Narration.docx

Every training lesson (T1 to T14, from training.json, in course order). Each picture is shown
as the learner sees it, with the narration spoken over it. A blue box marks every place a
lesson sends the learner to a how-to video:

  - named in the narration: a how-to video's title (course.json) appears in what is said,
    including the "Next: ..." the renderer puts in for "{next}";
  - described in the narration without its title: the DESCRIBED table below, kept by hand.
    The builder stops if a phrase in it is no longer said, so the table can't go stale;
  - listed as "To go deeper" under the lesson on its training page (a stop's "deeper").

Nothing is rendered here. The pictures are the last render's (Videos/.frames/<id>), and the
narration is that render's subtitles (Videos/<id>.srt), so the document shows exactly what
the published lesson shows and says. Run "sync videos" first if the lessons have changed.
The document is an output (Videos/ is not tracked); never hand-edit it.
"""
import datetime
import json
import os
import re
import sys

from docx import Document
from docx.enum.text import WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
VIDEOS = os.path.join(ROOT, 'Videos')
HERE = os.path.join(ROOT, 'scripts', 'video')
OUT = os.path.join(VIDEOS, 'Keyguard Designer Training Lessons - Pictures and Narration.docx')

NAVY = RGBColor(0x1F, 0x38, 0x64)
BLUE = RGBColor(0x2E, 0x74, 0xB5)
GREY = RGBColor(0x52, 0x60, 0x6D)
BOX_FILL = 'DEEBF7'
BOX_EDGE = '2E74B5'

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


def load(name):
    with open(os.path.join(HERE, name), encoding='utf-8') as f:
        return json.load(f)


def narration(lesson_id):
    """The render's subtitles, one entry per picture, in order."""
    with open(os.path.join(VIDEOS, f'{lesson_id}.srt'), encoding='utf-8') as f:
        blocks = re.split(r'\n\s*\n', f.read().strip())
    lines = []
    for b in blocks:
        rows = b.strip().splitlines()
        lines.append(' '.join(r.strip() for r in rows[2:]))
    return lines


def shade(paragraph):
    """A light blue box with a blue bar down its left side."""
    ppr = paragraph._p.get_or_add_pPr()
    shd = OxmlElement('w:shd')
    shd.set(qn('w:val'), 'clear')
    shd.set(qn('w:color'), 'auto')
    shd.set(qn('w:fill'), BOX_FILL)
    ppr.append(shd)
    bdr = OxmlElement('w:pBdr')
    left = OxmlElement('w:left')
    left.set(qn('w:val'), 'single')
    left.set(qn('w:sz'), '24')
    left.set(qn('w:space'), '6')
    left.set(qn('w:color'), BOX_EDGE)
    bdr.append(left)
    ppr.append(bdr)
    paragraph.paragraph_format.left_indent = Inches(0.12)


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


def para(doc, text='', size=11, color=None, bold=False, italic=False, after=6, before=0):
    p = doc.add_paragraph()
    if text:
        r = p.add_run(text)
        r.font.size = Pt(size)
        r.bold = bold
        r.italic = italic
        if color is not None:
            r.font.color.rgb = color
    p.paragraph_format.space_after = Pt(after)
    p.paragraph_format.space_before = Pt(before)
    return p


def minutes(seconds):
    m, s = divmod(int(round(seconds)), 60)
    return f'{m} min {s:02d} s' if m else f'{s} s'


def main():
    training = load('training.json')
    course = load('course.json')
    videos = {v['id']: v for g in course['groups'] for v in g['items']}

    lessons = []
    for route in training['routes']:
        for stop in route['stops']:
            if 'lesson' in stop:
                lessons.append((route, stop))

    problems = []
    built = []
    for route, stop in lessons:
        lid = stop['lesson']
        frame_dir = os.path.join(VIDEOS, '.frames', lid)
        frames = sorted(f for f in os.listdir(frame_dir) if f.endswith('.png'))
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
                    for vid in vids:
                        if not any(r[0] == i + 1 and r[1] == vid for r in refs):
                            refs.append((i + 1, vid, 'described'))
        for (dl, phrase), _ in DESCRIBED.items():
            if dl == lid and not any(phrase.lower() in s.lower() for s in said):
                problems.append(f'{lid}: the narration no longer says "{phrase}" (DESCRIBED table)')
        for vid in stop.get('deeper', []):
            refs.append((None, vid, 'deeper'))
        for _, vid, _h in refs:
            if vid not in videos:
                problems.append(f'{lid}: points to {vid}, which is not a how-to video')
        with open(os.path.join(VIDEOS, f'{lid}.json'), encoding='utf-8') as f:
            meta = json.load(f)
        built.append(dict(route=route, stop=stop, frames=frames, said=said, refs=refs, meta=meta,
                          trouble=None))
    if problems:
        print('STOPPING - nothing written:')
        for p in problems:
            print('  ' + p)
        sys.exit(1)

    # The "if something goes wrong" lines are only in the lesson scripts.
    import subprocess
    dump = subprocess.run(
        ['node', '--input-type=module', '-e',
         'import {pathToFileURL} from "node:url";'
         'const out={};'
         'for (const f of process.argv.slice(1)) {'
         ' const m=(await import(pathToFileURL(f).href)).default; out[m.id]=m.trouble||[]; }'
         'console.log(JSON.stringify(out));',
         *[os.path.join(HERE, 'scripts', b['stop']['lesson'] + '.mjs') for b in built]],
        capture_output=True, text=True, encoding='utf-8', check=True)
    trouble = json.loads(dump.stdout)

    doc = Document()
    sec = doc.sections[0]
    sec.page_width, sec.page_height = Inches(8.5), Inches(11)
    for side in ('left_margin', 'right_margin'):
        setattr(sec, side, Inches(1))
    sec.top_margin = sec.bottom_margin = Inches(0.8)
    doc.styles['Normal'].font.name = 'Calibri'
    doc.styles['Normal'].font.size = Pt(11)
    page_number_footer(sec, 'Keyguard Designer training lessons: pictures and narration')

    today = datetime.date.today().strftime('%B %d, %Y').replace(' 0', ' ')
    para(doc, 'Keyguard Designer Training', 26, NAVY, bold=True, after=2)
    para(doc, 'The 14 lessons: every picture and its narration', 15, BLUE, after=4)
    para(doc, f'Made {today}, from the lessons as last made by "sync videos".', 10, GREY, after=14)
    para(doc, training['intro'], 11, after=10)
    para(doc, 'Each lesson starts on a new page. Every picture is shown as the learner sees it, '
              'ring included, with the narration spoken over it underneath. The how-to videos the '
              'course plays between lessons are not shown here.', 11, after=8)
    key = para(doc, '', after=14)
    r = key.add_run('A blue box like this one marks every place a lesson sends the learner to a '
                    'how-to video: ')
    r.font.size = Pt(10.5)
    r = key.add_run('named')
    r.bold = True
    r.font.size = Pt(10.5)
    r = key.add_run(' when the narration says the video\'s title, ')
    r.font.size = Pt(10.5)
    r = key.add_run('described')
    r.bold = True
    r.font.size = Pt(10.5)
    r = key.add_run(' when it speaks of the video without its title, and ')
    r.font.size = Pt(10.5)
    r = key.add_run('to go deeper')
    r.bold = True
    r.font.size = Pt(10.5)
    r = key.add_run(' when the training page lists it under the lesson.')
    r.font.size = Pt(10.5)
    shade(key)

    para(doc, 'The lessons', 14, NAVY, bold=True, after=0, before=4)
    para(doc, 'The numbers in brackets are the how-to videos each lesson points to.', 9.5, GREY,
         italic=True, after=2)
    last_route = None
    for b in built:
        if b['route']['key'] != last_route:
            last_route = b['route']['key']
            para(doc, b['route']['name'], 11, BLUE, bold=True, after=0, before=3)
        n = sum(1 for x in b['refs'])
        p = para(doc, '', after=0)
        p.paragraph_format.left_indent = Inches(0.2)
        r = p.add_run(f"{b['stop']['num']}  ")
        r.bold = True
        r.font.color.rgb = NAVY
        p.add_run(b['stop']['title'])
        vids = sorted({x[1] for x in b['refs']}, key=lambda v: [int(s) for s in videos[v]['num'].split('.')])
        if vids:
            r = p.add_run('   (' + ', '.join(videos[v]['num'] for v in vids) + ')')
            r.font.size = Pt(9.5)
            r.font.color.rgb = GREY

    for b in built:
        stop, route, refs = b['stop'], b['route'], b['refs']
        doc.paragraphs[-1].add_run().add_break(WD_BREAK.PAGE)
        para(doc, f"Training lesson {stop['num']}  ·  Route: {route['name']}  ·  "
                  f"{b['meta']['pictures']} pictures, {minutes(b['meta']['seconds'])}",
             9.5, GREY, after=2)
        para(doc, f"{stop['num']}  {stop['title']}", 18, NAVY, bold=True, after=4)
        p = para(doc, '', after=8)
        r = p.add_run('What you\'ll learn: ')
        r.bold = True
        p.add_run(stop['learn'])

        vids = []
        for pic, vid, how in refs:
            if vid not in vids:
                vids.append(vid)
        box = para(doc, '', 10.5, after=12)
        if vids:
            r = box.add_run('How-to videos this lesson points to')
            r.bold = True
            r.font.color.rgb = NAVY
            for vid in vids:
                ways = []
                pics = [x[0] for x in refs if x[1] == vid and x[2] == 'named']
                if pics:
                    ways.append('named in picture ' + ', '.join(map(str, pics)))
                pics = [x[0] for x in refs if x[1] == vid and x[2] == 'described']
                if pics:
                    ways.append('described in picture ' + ', '.join(map(str, pics)))
                if any(x[1] == vid and x[2] == 'deeper' for x in refs):
                    ways.append('to go deeper, on the training page')
                box.add_run().add_break()
                r = box.add_run(f"▶  {videos[vid]['num']}  {videos[vid]['title']}")
                r.font.size = Pt(10.5)
                r = box.add_run(f"  ({'; '.join(ways)})")
                r.font.size = Pt(9.5)
                r.font.color.rgb = GREY
        else:
            r = box.add_run('This lesson does not point to any how-to video.')
            r.italic = True
        shade(box)

        total = len(b['frames'])
        for i, (frame, line) in enumerate(zip(b['frames'], b['said'])):
            lab = para(doc, f'Picture {i + 1} of {total}', 9, GREY, bold=True, after=2, before=6)
            lab.paragraph_format.keep_with_next = True
            pic = doc.add_paragraph()
            pic.paragraph_format.keep_with_next = True
            pic.paragraph_format.space_after = Pt(4)
            pic.add_run().add_picture(os.path.join(VIDEOS, '.frames', stop['lesson'], frame), width=Inches(6.5))
            here = [x for x in refs if x[0] == i + 1]
            said = para(doc, line, 11, after=4 if here else 12)
            said.paragraph_format.keep_together = True
            if here:
                said.paragraph_format.keep_with_next = True
                mark = para(doc, '', 10, after=12)
                for j, (_p, vid, how) in enumerate(here):
                    if j:
                        mark.add_run().add_break()
                    r = mark.add_run(f"▶  How-to video {videos[vid]['num']}, {videos[vid]['title']}")
                    r.font.size = Pt(10)
                    r.bold = True
                    r.font.color.rgb = NAVY
                    r = mark.add_run(f'  ({how})')
                    r.font.size = Pt(9.5)
                    r.font.color.rgb = GREY
                shade(mark)

        if trouble.get(stop['lesson']):
            h = para(doc, "If something goes wrong (from the lesson's one-page guide)", 11, NAVY,
                     bold=True, after=3, before=6)
            h.paragraph_format.keep_with_next = True
            for t in trouble[stop['lesson']]:
                p = doc.add_paragraph(t, style='List Bullet')
                p.paragraph_format.space_after = Pt(2)

    doc.save(OUT)
    pictures = sum(len(b['frames']) for b in built)
    marks = sum(1 for b in built for x in b['refs'] if x[0] is not None)
    print(f'{len(built)} lessons, {pictures} pictures, {marks} how-to video mentions in the narration, '
          f'{sum(1 for b in built for x in b["refs"] if x[0] is None)} to-go-deeper links -> {OUT}')


if __name__ == '__main__':
    main()
