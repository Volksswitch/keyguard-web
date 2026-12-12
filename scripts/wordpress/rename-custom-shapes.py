"""Custom Openings -> Custom Shapes on volksswitch.org (Ken, 11 Dec 2026: "Rename everywhere").

Run it once, right after the app release that renames the panel (release 142), so the
website and the app change name together. Without --apply it only shows what would change.

It renames the "Custom Openings" page's TITLE but never its address (.../custom-openings/):
the app's Help menu links to that address, and changing it would break the link until a
release. In the text of each page below it replaces the words "Custom Openings"; links,
image addresses and anything else are left alone. Every page's text is saved to
%TEMP%/custom-shapes-rename/<id>.json before it is changed, and WordPress keeps its own
revisions too.

The four training pages also mention the old name, but they are made from
scripts/video/training.json, already renamed, and "sync videos" rebuilds them. The
pictures on these pages still show the old title; only a new screenshot changes those.
"""
import json, os, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import wp

PAGES = {
    23179: 'Custom Openings page (title and text)',
    24563: 'Known Issues',
    22444: 'Keyguard Designer Web App',
    21977: 'Specifying a Keyguard for a Free-form or Hybrid AAC App',
    17795: 'Keyguard hub',
}
OLD, NEW = 'Custom Openings', 'Custom Shapes'
apply = '--apply' in sys.argv
save = os.path.join(tempfile.gettempdir(), 'custom-shapes-rename')
os.makedirs(save, exist_ok=True)

for pid, what in PAGES.items():
    p = wp.call('GET', f'/wp/v2/pages/{pid}?context=edit&_fields=id,title,content,link')
    raw, title = p['content']['raw'], p['title']['raw']
    body = {}
    if OLD in raw:
        body['content'] = raw.replace(OLD, NEW)
    if OLD in title:
        body['title'] = title.replace(OLD, NEW)
    n = raw.count(OLD) + title.count(OLD)
    if not body:
        print(f'{what}: nothing to change')
        continue
    if not apply:
        print(f'{what}: {n} to rename (dry run)')
        continue
    json.dump({'title': title, 'content': raw}, open(os.path.join(save, f'{pid}.json'), 'w', encoding='utf-8'))
    wp.call('POST', f'/wp/v2/pages/{pid}', body)
    back = wp.call('GET', f'/wp/v2/pages/{pid}?context=edit&_fields=title,content,link')
    left = back['content']['raw'].count(OLD) + back['title']['raw'].count(OLD)
    if left or back['link'] != p['link']:
        raise SystemExit(f'{what}: CHECK FAILED - {left} left, address {back["link"]}')
    print(f'{what}: {n} renamed, address unchanged')
if not apply:
    print('Dry run: nothing changed. Add --apply to change the pages.')
