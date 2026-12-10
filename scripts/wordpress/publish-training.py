"""Publish the Keyguard Designer training course to volksswitch.org, on pages nothing links to.

    python scripts/wordpress/publish-training.py                  # show what would change
    python scripts/wordpress/publish-training.py --apply          # publish every lesson that changed
    python scripts/wordpress/publish-training.py --apply t3-open-ready-to-print   # only these
    python scripts/wordpress/publish-training.py --apply --pages-only             # no uploads; refresh the pages

"sync videos" runs it (sync-videos.mjs --publish) after publish-videos.py, every time: with
the lessons it judged changed, or --pages-only. EVERY TIME, because the training pages play
the how-to videos from their uploaded addresses, and an address changes whenever
publish-videos.py uploads a video again. A training page not rebuilt after that would play
a deleted file.

The course is scripts/video/training.json (the curriculum Ken reviewed, 10 Dec 2026): routes
of stops, each an existing how-to video, a training lesson of its own, or a signpost. Each
lesson is uploaded (its .mp4 and its one-page guide) into the media folder "Customizable,
3D Printable Keyguard > Web App > Training". The course page is
/index.php/keyguard-designer-training/, with one page per route beneath it, at the route's
slug. A page that lands anywhere else stops the run.

⚠ THE PAGES ARE PUBLISHED BUT LINKED FROM NOWHERE (Ken, 10 Dec 2026: "Don't make it public yet
by pointing to it by any public page"). Anyone with the address can open them, which is how
Ken reviews them and can pass them on; new pages are not added to the site's menus by
themselves. This script never links them from anywhere, and nothing else in this project
may until Ken says so: the videos page, the manual, the app's Help menu and check-links.py's
public list all leave them out. Going public is Ken linking the course page where he wants it, and switching off the
"noindex" each page is given (below) so search engines may list it.

The lessons are never on the videos page or in the guide book (publish-videos.py reads
course.json only). Old copies are deleted at the end of a successful --apply run, checked
first the same way as the videos' (delete_old_copies in wp.py). Each lesson published is then
recorded as published for "sync videos" (sync-videos.mjs --published), in the same list as
the videos, so the next sync reports only what changed since.
"""
import html, json, os, re, subprocess, sys

from wp import ROOT, call, delete_old_copies, media_folder, upload

HERE = os.path.dirname(os.path.abspath(__file__))
LIST = os.path.join(HERE, 'training.json')
VIDEO_LIST = os.path.join(HERE, 'videos.json')
VIDEOS = os.path.join(ROOT, 'Videos')
COURSE = os.path.join(ROOT, 'scripts', 'video', 'course.json')
TRAINING = os.path.join(ROOT, 'scripts', 'video', 'training.json')
SYNC = os.path.join(ROOT, 'scripts', 'video', 'sync-videos.mjs')
WEB_APP_FOLDER = 100            # "Customizable, 3D Printable Keyguard > Web App"
SITE = 'https://volksswitch.org/index.php/'

DEFAULT = {
    '_about': ('The training lessons and pages published from scripts/video/training.json. Written by '
               'scripts/wordpress/publish-training.py; do not edit the recorded ids and addresses by hand.'),
    'mediaFolder': None,
    'page': None,
    'routes': {},
    'lessons': {},
    'oldCopies': [],
}
e = html.escape


def length(seconds):
    m, s = divmod(int(seconds), 60)
    return f'{m}:{s:02d}'


def safe_name(text):
    out = ''.join(c if c.isalnum() else '-' for c in text)
    while '--' in out:
        out = out.replace('--', '-')
    return out.strip('-')


def save(cfg):
    with open(LIST, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(cfg, f, indent=2, ensure_ascii=False)
        f.write('\n')


def para(text):
    return f'<!-- wp:paragraph -->\n<p>{text}</p>\n<!-- /wp:paragraph -->'


def heading(text, level=2):
    return (f'<!-- wp:heading {{"level":{level}}} -->\n<h{level} class="wp-block-heading">{text}</h{level}>\n'
            '<!-- /wp:heading -->')


def link(url, text, new_tab=False):
    extra = ' target="_blank" rel="noopener"' if new_tab else ''
    return f'<a href="{e(url)}"{extra}>{e(text)}</a>'


class Course:
    """Everything a page is built from: the training list, the how-to videos and where each is published."""

    def __init__(self, cfg):
        self.cfg = cfg
        self.training = json.load(open(TRAINING, encoding='utf-8'))
        self.videos = {i['id']: i for g in json.load(open(COURSE, encoding='utf-8'))['groups']
                       for i in g['items'] if i.get('id')}
        self.published = json.load(open(VIDEO_LIST, encoding='utf-8'))['videos']
        self.base = SITE + self.training['page'] + '/'
        self.lessons = {s['lesson']: s for r in self.training['routes'] for s in r['stops'] if s.get('lesson')}

    def route_url(self, route):
        return self.base + route['slug'] + '/'

    def video_link(self, vid):
        """A how-to video's number and title, linked to its watch page if it is published."""
        item = self.videos[vid]
        v = self.published.get(vid)
        text = f'{item["num"]} {item["title"]}'
        return link(v['page']['url'], text, True) if v and v.get('page') else e(text)

    def with_route_links(self, text):
        """The text of a route's "then" line, with each route it names linked to that route's page."""
        names = {}
        for r in self.training['routes']:
            names[r['name']] = r
            names[r['name'].split(' a Ready')[0]] = r          # "Tweak", for "Tweak a Ready-to-Print Design"
        pattern = re.compile('|'.join(re.escape(e(n)) for n in sorted(names, key=len, reverse=True)))
        by_escaped = {e(n): r for n, r in names.items()}
        return pattern.sub(lambda m: link(self.route_url(by_escaped[m.group(0)]), html.unescape(m.group(0))), e(text))


def player(url, n):
    return (f'<video class="kg-stop" data-stop="{n}" src="{e(url)}" controls playsinline preload="metadata" '
            'style="width:100%;max-width:960px;display:block;background:#000;"></video>')


# When a stop's video ends, the next one on the page scrolls into view and starts (a browser
# may still ask for a tap; that is the browser's rule).
NEXT_SCRIPT = ('<!-- wp:html -->\n<script>(function(){var v=[].slice.call(document.querySelectorAll("video.kg-stop"));'
               'v.forEach(function(x,i){x.addEventListener("ended",function(){var n=v[i+1];if(!n)return;'
               'n.scrollIntoView({behavior:"smooth",block:"center"});var p=n.play();if(p&&p.catch)p.catch(function(){});});});'
               '})();</script>\n<!-- /wp:html -->')


def build_route(c, route):
    out = [para(e(route['about']))]
    n = 0
    for stop in route['stops']:
        if stop.get('note'):
            out.append(para(f'<strong>{e(stop["note"])}</strong>'))
            continue
        n += 1
        if stop.get('lesson'):
            got = c.cfg['lessons'].get(stop['lesson'])
            out.append(heading(f'{n}. Lesson {e(stop["num"])}: {e(stop["title"])}', 3))
            body = [f'<p>{e(stop["learn"])}' + (f' ({length(got["seconds"])})' if got else '') + '</p>']
            if got:
                body += [player(got['video']['url'], n),
                         f'<p>{link(got["guide"]["url"], "The guide for this lesson (PDF)", True)}</p>']
            else:
                body.append('<p><em>This lesson is still being made.</em></p>')
            if stop.get('deeper'):
                body.append('<p>To go deeper: ' + ', '.join(c.video_link(d) for d in stop['deeper']) + '.</p>')
        else:
            item = c.videos[stop['video']]
            got = c.published.get(stop['video'])
            out.append(heading(f'{n}. Video {e(item["num"])}: {e(item["title"])}', 3))
            body = [f'<p>{e(stop.get("say") or item["learn"])}' + (f' ({length(got["seconds"])})' if got else '') + '</p>']
            if got:
                body += [player(got['video']['url'], n),
                         f'<p>{link(got["guide"]["url"], "The guide for this video (PDF)", True)}</p>']
            else:
                body.append('<p><em>This video is still being made.</em></p>')
        out.append('<!-- wp:html -->\n' + '\n'.join(body) + '\n<!-- /wp:html -->')
    if route.get('then'):
        out.append(heading('Where next', 3))
        out.append(para(c.with_route_links(route['then'])))
    out.append(para(link(c.base, 'All the routes in the course')))
    out.append(NEXT_SCRIPT)
    return '\n\n'.join(out)


def build_main(c):
    t = c.training
    out = [para(e(t['intro']))]
    out.append(heading('The routes'))
    rows = ''.join(f'<li><strong>{link(c.route_url(r), r["name"])}</strong>: {e(r["about"])}</li>' for r in t['routes'])
    out.append(f'<!-- wp:list {{"ordered":true}} -->\n<ol class="wp-block-list">{rows}</ol>\n<!-- /wp:list -->')
    out.append(para('Everyone starts with What Do You Have? If a ready-to-print keyguard fits, Download and Print. '
                    'If not, Foundations, then one of Tweak, Model the App, Model the Case or Start Fresh. '
                    'Every route ends with Print and Fit. Keyguards for a Caseload is for anyone who does this often.'))
    out.append(heading('When you\'re stuck'))
    rows = ''.join(f'<li>{c.video_link(v)}</li>' for v in t.get('stuck', []))
    out.append(f'<!-- wp:list -->\n<ul class="wp-block-list">{rows}</ul>\n<!-- /wp:list -->')
    return '\n\n'.join(out)


HIDDEN = {'robots_default': False, 'robots_noindex': True, 'robots_nofollow': True}


def hidden(page):
    m = page.get('aioseo_meta_data') or {}
    return all(m.get(k) == v for k, v in HIDDEN.items())


def hide(page_id, apply):
    """Keep a page out of search engines and out of the site's sitemap.

    The site's SEO plugin (All in One SEO) lists recently published pages in the sitemap
    robots.txt points search engines at (checked 10 Dec 2026: the videos and documents pages
    are in it). A page nothing links to would still be found that way, so each training page
    is marked "noindex" in that plugin's own settings, and the setting is read back."""
    page = call('GET', f'/wp/v2/pages/{page_id}?context=edit')
    if hidden(page):
        return
    print(f'  KEPT OUT OF SEARCH ENGINES{"" if apply else " (would be)"}: {page["link"]}')
    if not apply:
        return
    # Through the plugin's own route, with its own field names: the page's aioseo_meta_data
    # field reads the setting but ignores a write, and the route answers "success" to the
    # long names while changing nothing (both measured 10 Dec 2026).
    call('POST', '/aioseo/v1/post', {'id': page_id, 'default': False, 'noindex': True, 'nofollow': True})
    if not hidden(call('GET', f'/wp/v2/pages/{page_id}?context=edit')):
        raise SystemExit(f'STOPPED: page {page_id} could not be marked "noindex" in All in One SEO, so search '
                         'engines could find it. Set it by hand in the AIOSEO settings of that page, then run again.')


def put_page(cfg_entry, title, slug, parent, content, want, apply):
    """Make or update one page; returns its record. Stops if it lands anywhere but `want`.
    A new page is made as a draft and kept out of search engines BEFORE it is published."""
    if cfg_entry:
        hide(cfg_entry['id'], apply)
        current = call('GET', f'/wp/v2/pages/{cfg_entry["id"]}?context=edit')
        if current['content']['raw'].strip() == content.strip() and current['title']['raw'] == title:
            return cfg_entry
        print(f'  PAGE {"UPDATED" if apply else "would be updated"}: {title}')
        if apply:
            call('POST', f'/wp/v2/pages/{cfg_entry["id"]}', {'title': title, 'content': content})
        return cfg_entry
    found = call('GET', f'/wp/v2/pages?slug={slug}&parent={parent}&status=publish,draft,private&context=edit')
    # A draft of this name is one a run made and then stopped on before publishing it (as the
    # first run did, 10 Dec 2026, when the noindex would not stick): carry on with it. Any
    # other page there is not this script's to take over.
    if found and found[0]['status'] != 'draft':
        raise SystemExit(f'A page "{slug}" already exists (id {found[0]["id"]}) but is not in training.json. '
                         'Nothing more has been changed; look at it before going on.')
    print(f'  PAGE {"MADE" if apply else "would be made"}{" (from the draft a stopped run left)" if found else ""}: '
          f'{title}  ({want})')
    if not apply:
        return None
    if found:
        draft = call('POST', f'/wp/v2/pages/{found[0]["id"]}', {'title': title, 'content': content})
    else:
        draft = call('POST', '/wp/v2/pages', {'title': title, 'slug': slug, 'parent': parent,
                                              'status': 'draft', 'content': content})
    hide(draft['id'], apply)
    made = call('POST', f'/wp/v2/pages/{draft["id"]}', {'status': 'publish', 'slug': slug})
    entry = {'id': made['id'], 'url': made['link']}
    if made['link'] != want:
        raise SystemExit(f'The page {title} landed at {made["link"]}, not {want}. Nothing more has been changed.')
    if not hidden(call('GET', f'/wp/v2/pages/{made["id"]}?context=edit')):
        call('POST', f'/wp/v2/pages/{made["id"]}', {'status': 'draft'})
        raise SystemExit(f'STOPPED: {want} lost its "noindex" when published, so it was put back to draft.')
    return entry


def main():
    apply = '--apply' in sys.argv
    cfg = json.load(open(LIST, encoding='utf-8')) if os.path.exists(LIST) else json.loads(json.dumps(DEFAULT))
    c = Course(cfg)
    ids = [a for a in sys.argv[1:] if not a.startswith('--')]
    if not ids and '--pages-only' not in sys.argv:
        for lid in c.lessons:
            made = os.path.join(VIDEOS, f'{lid}.json')
            if os.path.exists(made) and (cfg['lessons'].get(lid) or {}).get('signature') != \
                    json.load(open(made, encoding='utf-8'))['signature']:
                ids.append(lid)
    replaced = cfg.setdefault('oldCopies', [])

    for lid in ids:
        if lid not in c.lessons:
            raise SystemExit(f'{lid} is not a lesson in training.json; nothing has been published.')
        for ext in ('mp4', 'pdf', 'json'):
            if not os.path.exists(os.path.join(VIDEOS, f'{lid}.{ext}')):
                raise SystemExit(f'Videos/{lid}.{ext} is missing; make the lesson first. Nothing has been published.')
        print(f'  {"UPDATE" if lid in cfg["lessons"] else "NEW"}  {lid}')

    if apply and ids:
        if not cfg.get('mediaFolder'):
            cfg['mediaFolder'] = media_folder('Training', WEB_APP_FOLDER)
            print(f'  MEDIA FOLDER Customizable, 3D Printable Keyguard > Web App > Training (id {cfg["mediaFolder"]})')
        for lid in ids:
            s = c.lessons[lid]
            made = json.load(open(os.path.join(VIDEOS, f'{lid}.json'), encoding='utf-8'))
            base = safe_name(f'Keyguard Designer Training {s["num"]} {s["title"]}')
            video = upload(os.path.join(VIDEOS, f'{lid}.mp4'), base + '.mp4', 'video/mp4',
                           f'Keyguard Designer training lesson {s["num"]}: {s["title"]}', cfg['mediaFolder'])
            guide = upload(os.path.join(VIDEOS, f'{lid}.pdf'), base + '-Guide.pdf', 'application/pdf',
                           f'Keyguard Designer training lesson {s["num"]} guide: {s["title"]}', cfg['mediaFolder'])
            old = cfg['lessons'].get(lid)
            if old:
                replaced += [old['video'], old['guide']]
            cfg['lessons'][lid] = {'signature': made['signature'], 'seconds': made['seconds'],
                                   'video': video, 'guide': guide}
            save(cfg)                     # an upload is recorded the moment it exists
            print(f'  UPLOADED {video["url"]}')

    t = c.training
    page = put_page(cfg.get('page'), t['pageTitle'], t['page'], 0, build_main(c), c.base, apply)
    if page:
        cfg['page'] = page
        if apply:
            save(cfg)
    if not page:
        print('  The route pages are made once the course page exists. Run with --apply.')
    else:
        for r in t['routes']:
            got = put_page(cfg['routes'].get(r['key']), r['name'], r['slug'], page['id'], build_route(c, r),
                           c.route_url(r), apply)
            if got:
                cfg['routes'][r['key']] = got
                if apply:
                    save(cfg)
    gone = set(cfg['routes']) - {r['key'] for r in t['routes']}
    for key in gone:
        print(f'  ROUTE PAGE NO LONGER IN THE COURSE, left for Ken to delete: {cfg["routes"][key]["url"]}')

    if apply:
        save(cfg)
        for lid in ids:
            subprocess.run(['node', SYNC, '--published', lid], check=True, cwd=ROOT)
    live = {u for v in cfg['lessons'].values() for u in (v['video']['url'], v['guide']['url'])}
    delete_old_copies(cfg.get('oldCopies') or [], live, lambda: save(cfg), apply)
    print(f'  Course page: {c.base}  (published, linked from nowhere)')


main()
