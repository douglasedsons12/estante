// Service worker: deixa o site instalável e abre mesmo sem internet (com os últimos dados salvos no aparelho).
const CACHE = 'estante-v17';
const BASE = ['./', 'index.html', 'manifest.webmanifest', 'icones/icon-192.png', 'icones/icon-512.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(BASE)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET' || url.origin !== location.origin) return; // banco e login sempre direto na internet
  // Páginas e código: tenta a internet primeiro (pega a versão nova); capas: usa o que já está guardado.
  const cacheFirst = url.pathname.includes('/capas/') || url.pathname.includes('/icones/');
  e.respondWith(cacheFirst
    ? caches.match(e.request).then(r => r || fetch(e.request).then(res => { const cp = res.clone(); caches.open(CACHE).then(c => c.put(e.request, cp)); return res; }))
    : fetch(e.request, { cache: 'no-cache' }).then(res => { const cp = res.clone(); caches.open(CACHE).then(c => c.put(e.request, cp)); return res; }).catch(() => caches.match(e.request))
  );
});
