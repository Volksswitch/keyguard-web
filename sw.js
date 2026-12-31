// Service worker for Keyguard Designer PWA.
// Bump CACHE_NAME when deploying changes to any file in SHELL — the activate
// handler purges old caches so clients get the new version on next load.
const CACHE_NAME = 'keyguard-v152';

const SHELL = [
  './',                    // the bare address: a bookmark to the folder rather than
                           // to app.html. Without this it goes to the network every
                           // time, so it has no offline copy and, once the app moves,
                           // nothing of the user's comes with it.
  './app.html',
  './manifest.json',
  './icons/keyguard.svg',
  './export-worker.js',
  './heic-worker.js',
  './vendor/libheif/libheif-bundle.js',
  './openscad-wasm/openscad.js',
  './openscad-wasm/openscad.fonts.js',
  './vendor/three/build/three.module.min.js',
  './vendor/three/examples/jsm/libs/fflate.module.js',
  './vendor/three/examples/jsm/loaders/3MFLoader.js',
  './vendor/three/examples/jsm/controls/OrbitControls.js',
  './vendor/three/examples/jsm/controls/TrackballControls.js',
  './vendor/three/examples/jsm/controls/ArcballControls.js',
  './vendor/three/examples/jsm/loaders/STLLoader.js',
];

self.addEventListener('install', e => {
  e.waitUntil(
    caches.open(CACHE_NAME)
      // `cache: 'reload'` bypasses the browser's HTTP cache on the way out and
      // refreshes it on the way back. Without it a NEW cache can be filled with
      // the OLD app: GitHub Pages serves everything with a 10-minute freshness
      // window, so a client that loaded recently gets its own stale copy handed
      // back. Measured directly in the 2025 rehearsal - a cache named v2
      // containing v1's bytes, and an update that "succeeded" and changed nothing.
      .then(c => c.addAll(SHELL.map(u => new Request(u, { cache: 'reload' }))))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys()
      .then(keys => Promise.all(
        keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k))
      ))
      .then(() => self.clients.claim())
  );
});

// The app's own files, by full address, for telling them from everything else.
const SHELL_URLS = new Set(SHELL.map(u => new URL(u, self.location).href));

// Fetches one of the app's own files and stores it. Used when a stored copy is
// missing: something emptied the cache (an update on a slow connection, or the
// browser short of space), and this worker is not installed again until the next
// release, so without this the app would have no offline copy until then.
// `cache: 'reload'` for the same reason as in install. Requests for a file already
// on its way share that one download.
const inFlight = new Map();
function fetchAndKeep(url) {
  let p = inFlight.get(url);
  if (!p) {
    p = fetch(url, { cache: 'reload' }).then(async r => {
      if (r.ok) {
        try { await (await caches.open(CACHE_NAME)).put(url, r.clone()); }
        catch {}      // no room to store it: the app still gets the file
      }
      return r;
    }).finally(() => inFlight.delete(url));
    inFlight.set(url, p);
  }
  return p.then(r => r.clone());
}

// The other files that are missing too, one at a time so the page's own come first.
async function restoreShell() {
  const cache = await caches.open(CACHE_NAME);
  for (const url of SHELL_URLS) {
    if (!(await cache.match(url))) await fetchAndKeep(url);
  }
}

// Cache-first for all GET requests that match our shell; fall back to network.
// User project files come from the File System Access API (local disk) and
// never touch the network, so the service worker never intercepts them.
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET') return;
  const own = SHELL_URLS.has(e.request.url);
  const stored = caches.match(e.request);
  e.respondWith(
    stored.then(cached => cached ?? (own ? fetchAndKeep(e.request.url) : fetch(e.request)))
  );
  if (own) {
    e.waitUntil(stored.then(cached => cached ? null : restoreShell()).catch(() => {}));
  }
});
