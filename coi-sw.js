// Threads for the History generator (owner, 2026-12-18). GitHub Pages can't send the two headers that make a page cross-origin isolated,
// which browsers require before a page may share memory between threads (SharedArrayBuffer). This service worker adds them to the page
// itself as it loads; index.html registers it and reloads once. Other requests pass straight through.
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", e => e.waitUntil(self.clients.claim()));
self.addEventListener("fetch", e => {
  const r = e.request; if (r.mode !== "navigate") return;
  e.respondWith(fetch(r).then(res => {
    if (!res || !res.ok && res.status !== 304) return res;
    const h = new Headers(res.headers); h.set("Cross-Origin-Opener-Policy", "same-origin"); h.set("Cross-Origin-Embedder-Policy", "require-corp");
    return new Response(res.body, {status: res.status, statusText: res.statusText, headers: h});
  }));
});
