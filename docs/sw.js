// Keeps a copy of the app in the browser, so it opens and controls the pad without an internet connection.
// The network comes first, so a new version shows at once; the copy is for when the network does not answer.
const CACHE = 'walking-pad-v1', FILES = ['./', 'manifest.webmanifest', 'icon-192.png', 'icon-512.png'];
self.addEventListener('install', e => e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)).then(() => self.skipWaiting())));
self.addEventListener('activate', e => e.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())));
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET' || url.origin !== location.origin) return;   // GitHub, YouTube and Wikipedia are not kept
  e.respondWith(answer(e.request, e.request.mode === 'navigate' || /\/(index\.html)?$/.test(url.pathname) ? './' : url.pathname));
});
async function answer(request, key) {   // key: the page is one file, whatever is behind the question mark
  const cache = await caches.open(CACHE), copy = () => cache.match(key);
  const net = fetch(request).then(r => { if (r.ok) cache.put(key, r.clone()); return r; });
  net.catch(() => {});   // handled below, or not needed when the copy has answered
  const slow = new Promise(done => setTimeout(done, 4000, null));   // a network that hangs counts as none, if there is a copy
  try { return await Promise.race([net, slow]) || await copy() || await net; }
  catch (e) { const hit = await copy(); if (hit) return hit; throw e; }
}
