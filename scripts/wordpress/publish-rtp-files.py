"""Publish the ready-to-print STL files and pictures to volksswitch.org.

    python scripts/wordpress/publish-rtp-files.py            # dry run: previews, changes nothing
    python scripts/wordpress/publish-rtp-files.py --apply    # do it
    add --laser-cut for the ready-to-cut pages ("publish the ready-to-cut files")
    add --only "<tablet> - <case>" (repeatable) to publish only those cases' pages, after
    "build ... --only" rebuilt just those designs (Ken, 14 Dec 2026: SEYMAC and SUPCASE)

Trigger phrase: "publish the ready-to-print files". Run "build the ready-to-print files"
first: this publishes what that made (its build-record.json in the collection's "Keyguard
pictures" folder).

Decided by Ken, 13 Dec 2026:
  - NEW ADDRESSES. Every file is uploaded fresh with a consistent name
    (iPad-789-Fintie-P2G-6-x-10-slide-in-tabs.stl); the pages link to the new files and the
    old ones are deleted. Links to individual old files elsewhere stop working; links to the
    pages keep working.
  - Media folders "Ready to Print Keyguard Designs > <tablet> > <case>".
  - Every table cell is "STL / image", on every page.
  - The "Approx. Print Cost & Time" column is dropped, with the sentences that explained it.
  - The LTROP and LTROP-with-screen-protector "keyguard frame" columns are dropped, with
    the text about frames on those two pages. The stand files stay.
  - Old copies are deleted once the pages point at the new files: any file in the Ready to
    Print folder that no page or post links to or shows any more. Each is downloaded into the
    backup folder first. Files other pages use (the laser-cut pages show some of these
    pictures) are never deleted, because they are still linked.

HOW THE TABLES ARE MADE. Each case page's keyguard table is read: its app and layout
labels, exactly as written (footnote marks included), and its mounting-method headings.
Each row is matched to the collection's design for that tablet and case, and the table is
written again in the same look (black borders, centered, app cells spanning their rows)
with the dropped columns left out. A row with no design (Proloquo and S4Y on the iPad 10,
11 pages: "If you can obtain a screenshot") keeps its cell text. A page whose rows and the
collection's designs do not match one for one stops the run before anything changes.

REPEATABLE. scripts/wordpress/rtp-files.json records every uploaded file with a
fingerprint of its contents, so a later run uploads only files that changed and lists the
copies they replace as old copies to delete.

LASER-CUT (--laser-cut, Ken, 13 Dec 2026): the same for the four ready-to-cut case pages,
from "build the ready-to-cut files" (the collection's "Laser-cut pictures" folder): an SVG
and a picture in every cell ("SVG / image"), media folders "Ready to Laser Cut Designs >
<tablet> > <case>", file names ending "-laser-cut", its own record (rtc-files.json). These
pages never had print-cost or frame columns, so only their tables change.

ORDER (--apply): back up each page's text; upload; save each page; check every link on the
14 pages downloads and points at the design its row names; only then delete old copies.
"""
import concurrent.futures, datetime, hashlib, html, json, os, re, sys, tempfile, time, urllib.error, urllib.request

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import wp  # noqa: E402

APPLY = '--apply' in sys.argv
LASER = '--laser-cut' in sys.argv
ONLY = [sys.argv[i + 1] for i, a in enumerate(sys.argv) if a == '--only']
OD = os.environ['OneDrive']
COLLECTION = os.environ.get('RTP_NEW') or os.path.join(
    OD, '4 T-Z', 'Volksswitch', 'Keyguard', 'Keyguard Designer Web App', 'ready_to_print_designs')
RECORD = os.path.join(COLLECTION, 'Laser-cut pictures' if LASER else 'Keyguard pictures', 'build-record.json')
HERE = os.path.dirname(os.path.abspath(__file__))
STATE = os.path.join(HERE, 'rtc-files.json' if LASER else 'rtp-files.json')
OTHER_STATE = os.path.join(HERE, 'rtp-files.json' if LASER else 'rtc-files.json')
BACKUP = os.path.join(OD, '4 T-Z', 'Volksswitch', 'Keyguard', ('RTC' if LASER else 'RTP') + ' website backup ' + datetime.date.today().isoformat())
PREVIEW = os.path.join(tempfile.gettempdir(), 'rtc-publish' if LASER else 'rtp-publish')
BROWSER = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Safari/537.36'
RTP_FOLDER = 86 if LASER else 83   # ... Customizable, 3D Printable Keyguard > Ready to Laser Cut / Ready to Print Keyguard Designs
# Swept for old copies once the pages point at the new files. The laser-cut pages also showed two
# SEYMAC pictures kept in the Ready to Print folder; files any page still uses are never deleted.
SWEEP = [86, 83] if LASER else [83]
KIND, FILE_EXT, FILE_MIME = ('SVG', '.svg', 'image/svg+xml') if LASER else ('STL', '.stl', 'application/vnd.ms-pki.stl')
SUFFIX = '-laser-cut' if LASER else ''

CASE_PAGES_LC = {11421: ('iPad 7,8,9', 'Fintie'), 12810: ('iPad 7,8,9', 'Rug-Ed'), 11501: ('iPad 7,8,9', 'LTROP'),
                 11511: ('iPad 7,8,9', 'SEYMAC')}
# Designs the collection has that a page deliberately has no row for: they are left out, not an error.
# The laser-cut pages keep their 24 rows, without Proloquo and LWFL-VI (Ken, 13 Dec 2026).
LEAVE_OUT = {'proloquo', 'lwflvi'} if LASER else set()
CASE_PAGES = {
    9661: ('iPad 7,8,9', 'Fintie'), 12803: ('iPad 7,8,9', 'Rug-Ed'), 9670: ('iPad 7,8,9', 'LTROP'),
    19625: ('iPad 7,8,9', 'SP LTROP'), 9681: ('iPad 7,8,9', 'SUPCASE'), 9692: ('iPad 7,8,9', 'SEYMAC'),
    19223: ('iPad 10,11', 'ProCase'), 19210: ('iPad 10,11', 'AVAWO'), 19214: ('iPad 10,11', 'SUPCASE'),
    19208: ('iPad 10,11', 'Andnary'),
    19052: ('iPad mini 6,7', 'Fintie'), 19057: ('iPad mini 6,7', 'AVAWO'), 19061: ('iPad mini 6,7', 'SUPCASE'),
    19055: ('iPad mini 6,7', 'Andnary'),
}
TABLET_CODE = {'iPad 7,8,9': 'iPad-789', 'iPad 10,11': 'iPad-1011', 'iPad mini 6,7': 'iPad-mini-67'}


def method_of(heading):
    """A mounting-method column heading -> the build's method name; None drops the column."""
    h = html.unescape(re.sub(r'<[^>]+>', '', heading)).lower()
    if 'frame' in h or 'cost' in h:
        return None
    if 'magnet' in h:
        return 'raised tabs with magnets'
    for m in ('slide-in tabs', 'raised tabs', 'shelf'):
        if m in h:
            return m
    if 'micro' in h:
        return 'micro-suction tape'
    raise SystemExit(f'STOPPED, nothing changed: unknown mounting-method heading "{h}"')


def layout_key(s):
    """A design's app and layout, as the website's row labels and the collection's design
    names both reduce to it: "TouchChat | WP108<br>(merged) (font size 72)" and "TC WordPower
    108 (merged) - lg wnd" are both tc108mlg."""
    t = html.unescape(re.sub(r'<[^>]+>', ' ', s)).lower().replace('×', 'x').replace('*', ' ')
    t = re.sub(r'[\s ]+', ' ', t)
    mr = 'mr' if 'max rails' in t else ''
    if 'lwfl' in t:
        return 'lwflvi' if re.search(r'lwfl\W*vi', t) else 'lwfl'
    if 'proloquo' in t:
        return 'proloquo'
    if 's4y' in t:
        return 's4y'
    if 'cough' in t or re.search(r'\bqc\b', t):
        return 'cd' + ('112' if '112' in t else '60')
    if 'td snap' in t:
        return 'tds' + ('66' if '66' in t else '8x10' if re.search(r'8\s*x\s*10', t) else '30') + mr
    if 'voco' in t:
        return 'gridvoco'
    if 'grid' in t or 'super core' in t or re.search(r'\bsc\s*\d', t):
        return 'grid' + ('30' if '30' in t else '50') + mr
    if 'p2g' in t:
        return 'p2g' + ('6x10' if re.search(r'6\s*x\s*10', t) else '7x11')
    if re.search(r'\btc\b|touchchat|wordpower|\bwp\s*\d', t):
        n = re.search(r'(42|60|80|108)', t).group(1)
        return 'tc' + n + ('m' if 'merged' in t else '') + ('lg' if 'lg wnd' in t or 'font size 72' in t else '')
    raise SystemExit(f'STOPPED, nothing changed: cannot tell the app and layout of "{t}"')


def read_table(table):
    """The keyguard table as a grid: each data row's app cell, layout cell and the cell under
    each mounting-method heading (None for a dropped column)."""
    rows = re.findall(r'<tr[^>]*>(.*?)</tr>', table, re.S)
    grid = {}
    for ri, row in enumerate(rows):
        ci = 0
        for attrs, inner in re.findall(r'<td([^>]*)>(.*?)</td>', row, re.S):
            while (ri, ci) in grid:
                ci += 1
            rs = int((re.search(r'rowspan="(\d+)"', attrs) or [0, 1])[1])
            cs = int((re.search(r'colspan="(\d+)"', attrs) or [0, 1])[1])
            cell = {'html': inner.strip(), 'origin': (ri, ci)}
            for y in range(rs):
                for x in range(cs):
                    grid[(ri + y, ci + x)] = cell
            ci += cs
    ncols = max(c for _, c in grid) + 1
    heads = [grid[(1, c)]['html'] for c in range(ncols)]
    if 'AAC App' not in heads[0] or 'Layout' not in heads[1]:
        raise SystemExit('STOPPED, nothing changed: a table does not start AAC App, Layout')
    methods = [(c, method_of(heads[c]), re.sub(r'<[^>]+>', '', heads[c]).strip()) for c in range(2, ncols)]
    out = []
    for ri in range(2, len(rows)):
        out.append({'app': grid[(ri, 0)], 'layout': grid[(ri, 1)]['html'],
                    'cells': {m: grid.get((ri, c), {}).get('html', '') for c, m, _ in methods if m}})
    heading = {m: label for _, m, label in methods if m}
    return out, heading


S = 'border-style: solid; border-color: #000000; text-align: center; vertical-align: middle;'


def write_table(rows, heading, links):
    """The table again, in the same look, with only the kept columns. links[(row index,
    method)] is (stl url, png url), or absent to keep the cell's own text."""
    ms = list(heading)
    mw = round(62 / len(ms), 2)
    out = [f'<table style="width: {75 if len(ms) == 1 else 100}%; border-collapse: collapse; border-style: solid; border-color: #000000;">',
           '<tbody>', '<tr>',
           f'<td style="width: 20%; {S}" rowspan="2"><strong>AAC App</strong></td>',
           f'<td style="width: 18%; {S}" rowspan="2"><strong>Layout</strong></td>',
           f'<td style="width: 62%; {S}"' + (f' colspan="{len(ms)}"' if len(ms) > 1 else '') + '><strong>Mounting Method</strong></td>',
           '</tr>', '<tr>']
    out += [f'<td style="width: {mw}%; {S}"><strong>{heading[m]}</strong></td>' for m in ms]
    out.append('</tr>')
    i = 0
    while i < len(rows):
        span = 1
        while i + span < len(rows) and rows[i + span]['app'] is rows[i]['app']:
            span += 1
        for k in range(span):
            r = rows[i + k]
            out.append('<tr>')
            if k == 0:
                out.append(f'<td style="width: 20%; {S}"' + (f' rowspan="{span}"' if span > 1 else '') + f'>{r["app"]["html"]}</td>')
            out.append(f'<td style="width: 18%; {S}">{r["layout"]}</td>')
            for m in ms:
                got = links.get((i + k, m))
                body = (f'<a href="{got[0]}">{KIND}</a> / <a href="{got[1]}">image</a>' if got else r['cells'][m])
                out.append(f'<td style="width: {mw}%; {S}">{body}</td>')
            out.append('</tr>')
        i += span
    out += ['</tbody>', '</table>']
    return '\n'.join(out)


def fuzzy(text):
    """A pattern for a passage of the page as written, whatever kind of space separates its
    words (the pages hold non-breaking spaces where Ken typed two)."""
    return r'[\s ]*'.join(re.escape(w) for w in re.split(r'\s+', text.strip()))


IMG_LI = '<li>You can get an idea what your keyguard will look like by clicking on the "image" link in that row.</li>\n'
COST = [(fuzzy("Note that the \"Approx. Print Cost &amp; Time\" figures below only apply if you are printing the keyguard "
               "for yourself. When the case supports multiple mounting methods we've estimated the cost for the most "
               "expensive of the mounting methods. Note that"), 'Note that'),
        (fuzzy('Print Costs assume a $20 roll of filament.') + r'[\s ]*', '')]
NEW_LAYOUT_LI = [(r'(<li>Staying in the same row, click the "STL" link to download your design\.</li>)', IMG_LI + r'\1')]
FRAME_LI = (r'<li>If you\'ve chosen a keyguard design from the "keyguard frame" column.*?</li>\s*', '')
# Each (pattern, replacement) must match exactly once on its page, or nothing changes.
EDITS = {
    9661: COST, 12803: COST, 9681: COST, 9692: COST,
    9670: COST + [
        (fuzzy("We've provided designs for three different methods for mounting your keyguard: slide-in tabs, "
               "micro-suction tape, or a keyguard frame."),
         "We've provided designs for two different methods for mounting your keyguard: slide-in tabs or micro-suction tape."),
        (r'<p>If you go with a keyguard frame, the frame can be mounted.*?</p>\s*', ''),
        FRAME_LI,
        (r'<br />\*\*\*[\s ]*keyguard frame mounted with:.*?(?=</p>)', ''),
        (r'<li><a [^>]*keyguard-frame/[^>]*>keyguard frame</a></li>\s*', ''),
    ],
    19625: [
        (fuzzy("We've provided designs for two different methods for mounting your keyguard: a keyguard with a shelf "
               "or a keyguard with a keyguard frame. In both instances, you will replace the screen protector that came "
               "with the case and use micro-suction tape to attach the keyguard or frame to the tablet before insertion "
               "into the case."),
         "We've provided designs for one method for mounting your keyguard: a keyguard with a shelf. You will replace "
         "the screen protector that came with the case and use micro-suction tape to attach the keyguard to the tablet "
         "before insertion into the case."),
        (r'<table style="border-collapse: collapse; width: 100%;">\s*<tbody>\s*<tr>\s*<td[^>]*>(<a href="[^"]*LTROP-with-SP-keyguard\.png">.*?</a>)</td>.*?</table>',
         r'<p>Example keyguard:</p>\n<p>\1</p>'),
        (r'<p>If you go with a keyguard frame, the frame is printed separately.*?</p>\s*', ''),
        (fuzzy('to the back of the keyguard or keyguard frame to replicate'), 'to the back of the keyguard to replicate'),
        (fuzzy('Staying in the same row, choose a mounting method from the last two columns.') + r'[\s ]*(?=</li>)',
         'You can get an idea what your keyguard will look like by clicking on the "image" link in that row.'),
        FRAME_LI,
        (r'<br />\*\*\*[\s ]*keyguard frame:.*?(?=</p>)', ''),
    ],
    **{pid: NEW_LAYOUT_LI for pid in (19223, 19210, 19214, 19208, 19052, 19057, 19061, 19055)},
}


def web_name(design, method, ext):
    tablet, case, layout = design.split(' - ', 2)
    return re.sub(r'[^A-Za-z0-9]+', '-', f'{TABLET_CODE[tablet]} {case} {layout} {method}').strip('-') + SUFFIX + ext


def sha1(path):
    with open(path, 'rb') as f:
        return hashlib.sha1(f.read()).hexdigest()


def public(url, method='GET'):
    req = urllib.request.Request(url, headers={'User-Agent': BROWSER}, method=method)
    with urllib.request.urlopen(req, timeout=120) as r:
        return r.status, (r.read() if method == 'GET' else b'')


def addresses_used(url):
    """Every file an address on a page may stand for. WordPress shows a resized copy as
    name-300x200.png (and stores a very large picture as name-scaled.png), so the original is
    in use too. But a file's own name can end the same way, as TD-Snap-8x10.png does, so the
    address as written always counts."""
    original = re.sub(r'-\d+x\d+(\.\w+)$', r'\1', url)
    stem, ext = os.path.splitext(original)
    return {url, original, f'{stem}-scaled{ext}'}


def back_up_file(url, dest):
    """Keep a copy of a website file before it is deleted for good. Written under a temporary
    name and renamed once complete, so a file at `dest` is always a whole one; an empty one
    (left by a download that failed before 28 Dec 2026) is fetched again."""
    if os.path.exists(dest) and os.path.getsize(dest) > 0:
        return
    data = public(url)[1]
    if not data:
        raise OSError('the site sent an empty file')
    os.makedirs(os.path.dirname(dest), exist_ok=True)
    with open(dest + '.part', 'wb') as f:
        f.write(data)
    os.replace(dest + '.part', dest)


def back_up_page(folder, pid, page):
    """Keep a page's text as it was. The first copy of the day is never written over: it is the
    page before any of today's runs. A later run's differing text goes beside it, with the time."""
    dest = os.path.join(folder, f'{pid}.json')
    if os.path.exists(dest):
        try:
            with open(dest, encoding='utf-8') as f:
                if json.load(f) == page:
                    return
        except ValueError:
            pass                          # not a whole backup; it is left, and this one goes beside it
        dest = os.path.join(folder, f'{pid} {datetime.datetime.now():%H-%M-%S}.json')
    with open(dest, 'w', encoding='utf-8') as f:
        json.dump(page, f)


def in_collection(path):
    """Where a file the record names is now. The record holds addresses from the collection's own
    folder; ones written before 28 Dec 2026 hold whole addresses, wherever it was then."""
    return os.path.join(COLLECTION, re.sub(
        r'^.*[\\/](?=(?:STL files|SVG files|Keyguard pictures|Laser-cut pictures)[\\/])', '', path))


def main():
    record = json.load(open(RECORD, encoding='utf-8'))
    for r in record:                     # older records name the file "stl"
        r.setdefault('file', r.get('stl') or r.get('svg'))
        r['file'], r['png'] = in_collection(r['file']), in_collection(r['png'])
    made = {(r['design'], r['method']): r for r in record if r['ok']}
    state = json.load(open(STATE, encoding='utf-8')) if os.path.exists(STATE) else {'uploaded': {}, 'oldCopies': []}
    save_state = lambda: json.dump(state, open(STATE, 'w', encoding='utf-8'), indent=1)
    os.makedirs(os.path.join(PREVIEW, 'preview'), exist_ok=True)

    # ---- plan every page: rows matched to designs, the new table, the text edits ----
    plans = {}
    for pid, (tablet, case) in (CASE_PAGES_LC if LASER else CASE_PAGES).items():
        if ONLY and f'{tablet} - {case}' not in ONLY:
            continue
        page = wp.call('GET', f'/wp/v2/pages/{pid}?context=edit&_fields=id,title,content,link')
        raw = page['content']['raw']
        tables = [t for t in re.findall(r'<table.*?</table>', raw, re.S) if 'AAC App' in t]
        if len(tables) != 1:
            raise SystemExit(f'STOPPED, nothing changed: {len(tables)} keyguard tables on page {pid}')
        rows, heading = read_table(tables[0])
        designs = {layout_key(d.split(' - ', 2)[2]): d for (d, m) in made if d.startswith(f'{tablet} - {case} - ')}
        problems, links, need = [], {}, []
        seen = set()
        for i, r in enumerate(rows):
            label = r['app']['html'] + ' ' + r['layout']
            if 'if you can obtain a screenshot' in ' '.join(r['cells'].values()).lower():
                continue                                   # no design: the cell asks for a screenshot
            key = layout_key(label)
            d = designs.get(key)
            if not d:
                problems.append(f'row "{html.unescape(re.sub("<[^>]+>", " ", label)).strip()}" ({key}) has no design')
                continue
            seen.add(key)
            for m in heading:
                if (d, m) not in made:
                    problems.append(f'{d}: no {m} file was built')
                    continue
                links[(i, m)] = (d, m)
                need.append((d, m))
        for key, d in designs.items():
            if key not in seen and key not in LEAVE_OUT:
                problems.append(f'design "{d}" has no row on the page')
        if set(heading) != {m for (d, m) in made if d.startswith(f'{tablet} - {case} - ')}:
            problems.append(f'the page offers {sorted(heading)}, the build made {sorted({m for (d, m) in made if d.startswith(f"{tablet} - {case} - ")})}')
        new = raw
        for pat, rep in ([] if str(pid) in state.get('pagesEdited', []) else EDITS.get(pid, [])):
            n = len(re.findall(pat, new, re.S))
            if n != 1:
                problems.append(f'text edit matched {n} times, not once: {pat[:90]}')
                continue
            new = re.sub(pat, rep, new, count=1, flags=re.S)
        if problems:
            raise SystemExit(f'STOPPED, nothing changed. Page {pid} ({page["title"]["raw"]}):\n  ' + '\n  '.join(problems))
        plans[pid] = dict(page=page, raw=raw, table=tables[0], rows=rows, heading=heading, links=links, need=need, after_edits=new)
        print(f'{page["title"]["raw"]}: {len(rows)} rows, columns {list(heading)}, {len(need)} files, {len(EDITS.get(pid, []))} text edits')

    # ---- upload what is new or changed ----
    folders = {}
    urls = {}
    todo = []
    for p in plans.values():
        for d, m in p['need']:
            r = made[(d, m)]
            for local, ext, mime in ((r['file'], FILE_EXT, FILE_MIME), (r['png'], '.png', 'image/png')):
                rel = os.path.relpath(local, COLLECTION)
                have = state['uploaded'].get(rel)
                if have and have['sha1'] == sha1(local):
                    urls[local] = have['url']
                else:
                    todo.append((d, m, local, rel, ext, mime, have))
    print(f'\n{len(todo)} files to upload, {len(urls)} already on the site unchanged')
    if not APPLY:
        for p_id, p in plans.items():          # previews show placeholder addresses for new files
            links = {k: tuple(urls.get(made[v][x], f'(new {web_name(*v, e)})') for x, e in (('file', FILE_EXT), ('png', '.png')))
                     for k, v in p['links'].items()}
            content = p['after_edits'].replace(p['table'], write_table(p['rows'], p['heading'], links))
            open(os.path.join(PREVIEW, 'preview', f'{p_id}.html'), 'w', encoding='utf-8').write(
                f'<!doctype html><meta charset="utf-8"><title>{p["page"]["title"]["raw"]}</title>'
                f'<body style="font-family: sans-serif; max-width: 1000px; margin: 2em auto">'
                f'<h1>{p["page"]["title"]["raw"]}</h1>{content}</body>')
        print(f'Dry run: nothing changed. Previews of every page in {os.path.join(PREVIEW, "preview")}. Add --apply to publish.')
        return

    os.makedirs(os.path.join(BACKUP, 'pages'), exist_ok=True)
    for pid, p in plans.items():
        back_up_page(os.path.join(BACKUP, 'pages'), pid,
                     {'title': p['page']['title']['raw'], 'content': p['raw'], 'link': p['page']['link']})
    t0 = time.time()
    for n, (d, m, local, rel, ext, mime, have) in enumerate(todo, 1):
        tablet, case = d.split(' - ')[:2]
        if (tablet, case) not in folders:
            folders[(tablet, case)] = wp.media_folder(case, wp.media_folder(tablet, RTP_FOLDER))
        got = wp.upload(local, web_name(d, m, ext), mime, os.path.splitext(os.path.basename(local))[0], folders[(tablet, case)])
        if have:
            state['oldCopies'].append({'id': have['id'], 'url': have['url'], 'title': rel})
        state['uploaded'][rel] = {'id': got['id'], 'url': got['url'], 'sha1': sha1(local)}
        save_state()
        urls[local] = got['url']
        if n % 25 == 0 or n == len(todo):
            print(f'  uploaded {n}/{len(todo)}, about {round((time.time() - t0) / n * (len(todo) - n) / 60)} min left', flush=True)

    # ---- save the pages ----
    expected = {}
    for pid, p in plans.items():
        links = {k: (urls[made[v]['file']], urls[made[v]['png']]) for k, v in p['links'].items()}
        content = p['after_edits'].replace(p['table'], write_table(p['rows'], p['heading'], links))
        if content != p['raw']:
            wp.call('POST', f'/wp/v2/pages/{pid}', {'content': content})
        state.setdefault('pagesEdited', [])
        if str(pid) not in state['pagesEdited']:   # text edits are made once; a re-run only refreshes the table
            state['pagesEdited'].append(str(pid))
        save_state()
        expected[pid] = (p['page']['link'], links, p)
        print(f'  saved {p["page"]["title"]["raw"]}')

    # ---- check every link as a visitor meets it ----
    bad = []
    to_head = []
    for pid, (link, links, p) in expected.items():
        status, body = public(f'{link}?t={int(time.time())}')
        page_html = html.unescape(body.decode('utf-8', 'replace'))
        for (i, m), (stl, png) in links.items():
            d, _ = p['links'][(i, m)]
            for u, ext in ((stl, FILE_EXT), (png, '.png')):
                if u not in page_html:
                    bad.append(f'{p["page"]["title"]["raw"]}: {d} {m} link missing from the page')
                stem = os.path.splitext(web_name(d, m, ext))[0].lower()
                if not os.path.basename(u).lower().startswith(stem):
                    bad.append(f'{p["page"]["title"]["raw"]}: {d} {m} links to {u}')
                to_head.append(u)

    def head(u):
        for attempt in range(3):          # the site sometimes drops a connection; try again before calling it broken
            try:
                return u, public(u, 'HEAD')[0]
            except urllib.error.HTTPError as e:
                return u, e.code
            except Exception as e:  # noqa: BLE001
                err = str(e)
                time.sleep(5)
        return u, err
    with concurrent.futures.ThreadPoolExecutor(8) as ex:
        for u, st in ex.map(head, sorted(set(to_head))):
            if st != 200:
                bad.append(f'{u} answers {st}')
    print(f'\nChecked {len(set(to_head))} links on {len(expected)} pages: {len(bad)} problems')
    if bad:
        print('  ' + '\n  '.join(bad[:50]))
        raise SystemExit('STOPPED before deleting anything: fix the problems above and run again.')

    # ---- delete old copies: Ready to Print files no page or post uses any more ----
    live = set()
    for kind in ('pages', 'posts'):
        pg = 1
        while True:
            got = wp.call('GET', f'/wp/v2/{kind}?per_page=100&page={pg}&context=edit&status=publish,draft,private,future&_fields=content')
            for it in got:
                for u in re.findall(r'(?:href|src)="([^"]+/wp-content/uploads/[^"]+)"', it['content']['raw']):
                    live |= addresses_used(u)
            if len(got) < 100:
                break
            pg += 1
    live |= {v['url'] for v in state['uploaded'].values()}
    if os.path.exists(OTHER_STATE):      # the other collection's files are never old copies of this one
        live |= {v['url'] for v in json.load(open(OTHER_STATE, encoding='utf-8'))['uploaded'].values()}
    media = []
    for folder in SWEEP:
        pg = 1
        while True:
            got = wp.call('GET', f'/wp/v2/media?media_folder={folder}&per_page=100&page={pg}&_fields=id,source_url,title,mime_type')
            media += got
            if len(got) < 100:
                break
            pg += 1
    known = {m['id'] for m in state['oldCopies']}
    for m in media:
        if m['source_url'] not in live and m['mime_type'] != 'application/zip' and m['id'] not in known:
            state['oldCopies'].append({'id': m['id'], 'url': m['source_url'], 'title': m['title']['rendered']})
    save_state()
    os.makedirs(os.path.join(BACKUP, 'files'), exist_ok=True)
    kept = []
    for m in state['oldCopies']:
        dest = os.path.join(BACKUP, 'files', *m['url'].split('/wp-content/uploads/')[1].split('/'))
        try:
            back_up_file(m['url'], dest)
        except Exception as e:  # noqa: BLE001
            kept.append(m)
            print(f'  NOT BACKED UP, so not deleted: {m["url"]} ({e})')
    old = [m for m in state['oldCopies'] if m not in kept]
    state['oldCopies'] = old

    def save_old():
        state['oldCopies'] = old + kept
        save_state()
    wp.delete_old_copies(old, live, save_old, True)
    save_old()
    print(f'\nDone. Backups of the pages and every deleted file in {BACKUP}')


if __name__ == '__main__':
    main()
