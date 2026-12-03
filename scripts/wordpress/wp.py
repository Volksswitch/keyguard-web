"""Shared WordPress REST client for the volksswitch.org scripts in this folder.

Adapted from Conversant AAC's scripts/wordpress/wp.py (October 27 2026), and it uses
Conversant's credentials file rather than a copy: .wordpress-credentials at the root of
the AI-driven AAC project (git-ignored there), holding the "Claude" editor account's
application password. One file means one place to revoke it, from that user's profile.

Two traps this file exists to absorb, so no script has to rediscover them:
  - The REST base is .../index.php/wp-json/ - the bare /wp-json/ is a 404 on this site.
  - The host's firewall (Mod_Security) answers 406 "Not Acceptable" to Python's and
    curl's default User-Agent. That reads like a permissions failure and is not one.
"""
import base64, json, os, re, time, urllib.error, urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
CONVERSANT = os.path.join(os.environ['OneDrive'], '4 T-Z', 'Volksswitch', 'AI-driven AAC')
UA = 'KeyguardDocsPublisher/1.0'

_creds = json.load(open(os.path.join(CONVERSANT, '.wordpress-credentials'), encoding='utf-8'))
API = _creds['site'].rstrip('/')
_AUTH = 'Basic ' + base64.b64encode(
    f"{_creds['username']}:{_creds['applicationPassword']}".encode()).decode()


def call(method, path, body=None, headers=None):
    h = {'Authorization': _AUTH, 'User-Agent': UA}
    if isinstance(body, (dict, list)):
        body = json.dumps(body).encode('utf-8')
        h['Content-Type'] = 'application/json'
    h.update(headers or {})
    req = urllib.request.Request(API + path, data=body, headers=h, method=method)
    try:
        with urllib.request.urlopen(req, timeout=300) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        raise SystemExit(f'WordPress refused {method} {path}: {e.code} {e.read()[:300]!r}')


def _send_file(data, filename, mime, post=None):
    """The upload itself. `post` attaches it to that post, whose date then chooses the
    uploads/<year>/<month>/ folder the file lands in; without it, this month's."""
    # ⚠ A FORM UPLOAD, NOT A RAW BODY. The host's firewall answers 406 to a raw upload
    # with a Content-Disposition header (Conversant, measured Sep 14 2026) and lets
    # multipart/form-data through.
    boundary = 'KeyguardBoundary7f3a9c'
    field = (f'--{boundary}\r\nContent-Disposition: form-data; name="post"\r\n\r\n{post}\r\n' if post else '')
    body = (f'{field}--{boundary}\r\nContent-Disposition: form-data; name="file"; '
            f'filename="{filename}"\r\nContent-Type: {mime}\r\n\r\n'
            ).encode() + data + f'\r\n--{boundary}--\r\n'.encode()
    return call('POST', '/wp/v2/media', body, {'Content-Type': f'multipart/form-data; boundary={boundary}'})


def upload(path, filename, mime, title, folder):
    """Upload a file into a media folder. Returns {'id', 'url'}."""
    with open(path, 'rb') as f:
        media = _send_file(f.read(), filename, mime)
    call('POST', f'/wp/v2/media/{media["id"]}', {'title': title, 'media_folder': [folder]})
    return {'id': media['id'], 'url': media['source_url']}


def replace_in_place(media_id, url, path, mime, title, folder):
    """Put a new file at an address that must not change, and return its new media id.

    WordPress has no "replace" a script can reach (the Enable Media Replace plugin works only
    in its own screen), but an upload attached to a post goes into the folder of that post's
    month. So: make a draft dated in the address's month, delete the old file, upload the new
    one under the same name, delete the draft. Ken, 3 Dec 2026, so that this needs nobody
    signed in; proved that day with a file nothing linked to, 1.4 seconds between the two.

    ⚠ THE ADDRESS IS IN OTHER PEOPLE'S HANDS, so nothing is deleted until a rehearsal, with
    the same file under a throwaway name, has landed in the right folder. If WordPress ever
    changes how it chooses the folder, that stops here with the real file untouched."""
    where = re.fullmatch(r'(https://.+/uploads/(\d{4})/(\d{2})/)([^/]+)', url)
    if not where:
        raise SystemExit(f'Not an uploads address, so it cannot be replaced in place: {url}')
    base, year, month, name = where.groups()
    with open(path, 'rb') as f:
        data = f.read()
    draft = call('POST', '/wp/v2/posts', {'title': f'Temporary, for replacing {name}', 'status': 'draft',
                                          'date': f'{year}-{month}-15T12:00:00'})['id']
    try:
        trial = 'zz-address-test' + os.path.splitext(name)[1]
        test = _send_file(data, trial, mime, draft)
        call('DELETE', f'/wp/v2/media/{test["id"]}?force=true')
        if test['source_url'] != base + trial:
            raise SystemExit(f'STOPPED, nothing replaced: the rehearsal landed at {test["source_url"]}, not in {base}. '
                             'Replace the file in WordPress\'s own Replace Media screen instead.')

        def holding():
            """Whatever media item is at the address now, or None."""
            found = call('GET', f'/wp/v2/media?per_page=100&search={urllib.request.quote(os.path.splitext(name)[0])}')
            return next((m for m in found if m['source_url'] == url), None)

        old = holding()
        if old and media_id and old['id'] != media_id:
            raise SystemExit(f'STOPPED, nothing replaced: {url} belongs to media item {old["id"]}, not {media_id}.')
        if not old:
            # Nothing found there. Make sure of it, or the new file would be given another name.
            try:
                urllib.request.urlopen(urllib.request.Request(f'{url}?t={int(time.time())}', headers={'User-Agent': UA}),
                                       timeout=60).close()
            except urllib.error.HTTPError as e:
                if e.code != 404:
                    raise
            else:
                raise SystemExit(f'STOPPED, nothing replaced: {url} has a file, but no media item was found for it.')
        if old:
            call('DELETE', f'/wp/v2/media/{old["id"]}?force=true')
        new, trouble = None, None
        for _ in range(4):
            try:
                new = holding()                 # a try that failed late may have arrived after all
                if new:
                    break
                got = _send_file(data, name, mime, draft)
                if got['source_url'] == url:
                    new = got
                    break
                trouble = f'it landed at {got["source_url"]}'
                call('DELETE', f'/wp/v2/media/{got["id"]}?force=true')
            except (SystemExit, OSError) as e:
                trouble = e
            time.sleep(5)
        if not new:
            raise SystemExit(f'⚠ {url} IS EMPTY NOW and must be filled: the new file would not go there ({trouble}). '
                             'Run this again at once; it carries on from here.')
        call('POST', f'/wp/v2/media/{new["id"]}', {'title': title, 'media_folder': [folder]})
        return new['id']
    finally:
        call('DELETE', f'/wp/v2/posts/{draft}?force=true')


def media_folder(name, parent):
    """The id of the media folder `name` under `parent` (0 for the top), made if missing."""
    for f in call('GET', f'/wp/v2/media_folder?per_page=100&search={urllib.request.quote(name)}'):
        if f['name'] == name and f.get('parent', 0) == parent:
            return f['id']
    return call('POST', '/wp/v2/media_folder', {'name': name, 'parent': parent})['id']


def delete_old_copies(old, live, save, apply):
    """Delete media a publish has replaced (Ken, 20 Nov 2026: old copies are deleted, not
    left for him). `old` is the list kept in the script's own .json ({'id', 'url'} and
    maybe 'title'); `live` every address the site uses now; `save()` writes the list after
    each change. Deleting media is permanent - WordPress has no trash for it - so each is
    checked first: never one in `live`, and the id must still hold the recorded address.
    One that fails a check or the delete stays on the list for the next run."""
    if not old:
        return
    name = lambda m: (m.get('title') + ' ' if m.get('title') else '') + f'(id {m["id"]}) {m["url"]}'
    if not apply:
        for m in old:
            print(f'  OLD COPY TO DELETE: {name(m)}  (run with --apply)')
        return
    for m in list(old):
        if m['url'] in live:
            print(f'  NOT DELETED, the site is using it: {name(m)}')
            old.remove(m)                 # current, so not an old copy at all
            save()
            continue
        try:
            found = call('GET', f'/wp/v2/media/{m["id"]}?context=edit')
        except SystemExit as e:
            if ' 404 ' in str(e) or 'rest_post_invalid_id' in str(e):
                print(f'  ALREADY GONE: {name(m)}')
                old.remove(m)
                save()
            else:
                print(f'  NOT DELETED, could not look it up ({e}); kept for next run: {name(m)}')
            continue
        if found.get('source_url') != m['url']:
            print(f'  NOT DELETED, id {m["id"]} now holds {found.get("source_url")}, not {m["url"]}; '
                  'kept on the list for Ken to look at')
            continue
        try:
            call('DELETE', f'/wp/v2/media/{m["id"]}?force=true')
        except SystemExit as e:
            print(f'  NOT DELETED ({e}); kept for next run: {name(m)}')
            continue
        print(f'  DELETED OLD COPY: {name(m)}')
        old.remove(m)
        save()
