const prefix = `studyflow:${self.registration.scope}:`;
const version = /* BUILD_VERSION */ "";
const precache = /* BUILD_ASSETS */ [];
const cacheName = prefix + version;
const scope = new URL(self.registration.scope);
const entry = new URL("index.html", scope).href;
const assets = new Set(precache.map((path) => new URL(path, scope).href));

self.addEventListener("install", (event) => {
  event.waitUntil((async () => {
    const cache = await caches.open(cacheName);
    await cache.addAll([...assets].map((url) => new Request(url, { cache: "reload" })));
    // Replace an older worker at once instead of waiting until every tab closes.
    await self.skipWaiting();
  })());
});

self.addEventListener("activate", (event) => {
  event.waitUntil((async () => {
    for (const key of await caches.keys()) {
      if (key.startsWith(prefix) && key !== cacheName) await caches.delete(key);
    }
    await self.clients.claim();
  })());
});

self.addEventListener("fetch", (event) => {
  const request = event.request;
  const url = new URL(request.url);
  if (request.method !== "GET" || url.origin !== scope.origin) return;
  if (request.headers.has("range")) return;

  const assetUrl = request.mode === "navigate" &&
    (url.pathname === scope.pathname || url.pathname === new URL(entry).pathname)
    ? entry : url.href;
  if (!assets.has(assetUrl)) return;

  // Network first, so an online visit always gets the latest release. The
  // cache only answers when the network fails, which keeps StudyFlow offline.
  event.respondWith((async () => {
    const cache = await caches.open(cacheName);
    try {
      const response = await fetch(new Request(assetUrl, { cache: "no-cache" }));
      if (response.ok) {
        await cache.put(assetUrl, response.clone());
        return response;
      }
      return (await cache.match(assetUrl)) || response;
    } catch (error) {
      const cached = await cache.match(assetUrl);
      if (cached) return cached;
      throw error;
    }
  })());
});
