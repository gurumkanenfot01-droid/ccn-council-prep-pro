const CACHE_NAME = "ccn-prep-shell-v5";
// Images, fonts and built app files, kept separately so they survive deploys.
const RUNTIME_CACHE = "ccn-prep-runtime-v1";
const RUNTIME_MAX_ENTRIES = 400;
const APP_SHELL = ["/", "/manifest.json", "/icons/icon-192.png", "/icons/icon-512.png"];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(APP_SHELL))
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(
        keys.filter((key) => key !== CACHE_NAME && key !== RUNTIME_CACHE).map((key) => caches.delete(key))
      )
    )
  );
  self.clients.claim();
});

self.addEventListener("push", (event) => {
  let payload = { title: "CCN Council Prep Pro", body: "You have a new update." };
  try {
    if (event.data) payload = { ...payload, ...event.data.json() };
  } catch (e) {
    if (event.data) payload.body = event.data.text();
  }
  event.waitUntil(
    self.registration.showNotification(payload.title, {
      body: payload.body,
      icon: "/icons/icon-192.png",
      badge: "/icons/icon-192.png",
      data: { url: payload.url || "/" },
    })
  );
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const url = event.notification.data?.url || "/";
  event.waitUntil(
    self.clients.matchAll({ type: "window", includeUncontrolled: true }).then((clients) => {
      for (const client of clients) {
        if ("focus" in client) {
          // Open the linked page (e.g. today's question) in the app that is already open.
          if (url !== "/" && "navigate" in client) return client.navigate(url).then((c) => (c || client).focus()).catch(() => client.focus());
          return client.focus();
        }
      }
      if (self.clients.openWindow) return self.clients.openWindow(url);
    })
  );
});

// Network with a time limit: on a weak connection, waiting minutes for the
// network made the app look broken even though a saved copy was available.
function networkWithTimeout(request, ms, cacheName) {
  return new Promise((resolve, reject) => {
    let settled = false;
    const timer = setTimeout(() => {
      caches.match(request).then((hit) => {
        if (hit && !settled) { settled = true; resolve(hit); }
      });
    }, ms);
    fetch(request)
      .then((response) => {
        if (response.ok) {
          const clone = response.clone();
          caches.open(cacheName).then((cache) => cache.put(request, clone));
        }
        clearTimeout(timer);
        if (!settled) { settled = true; resolve(response); }
      })
      .catch((err) => {
        clearTimeout(timer);
        if (settled) return;
        caches.match(request).then((hit) => {
          settled = true;
          if (hit) resolve(hit);
          else if (request.mode === "navigate") caches.match("/").then((home) => (home ? resolve(home) : reject(err)));
          else reject(err);
        });
      });
  });
}

async function trimRuntimeCache() {
  const cache = await caches.open(RUNTIME_CACHE);
  const keys = await cache.keys();
  for (let i = 0; i < keys.length - RUNTIME_MAX_ENTRIES; i++) await cache.delete(keys[i]);
}

// Saved copy first (instant on a weak connection); otherwise fetch and save it.
// With `revalidate`, a saved copy is also refreshed in the background.
async function cacheFirst(request, revalidate) {
  const cache = await caches.open(RUNTIME_CACHE);
  const hit = await cache.match(request);
  const update = fetch(request).then((response) => {
    if (response.ok || response.type === "opaque") {
      cache.put(request, response.clone()).then(trimRuntimeCache);
    }
    return response;
  });
  if (hit) {
    if (revalidate) update.catch(() => {});
    return hit;
  }
  return update;
}

self.addEventListener("fetch", (event) => {
  const request = event.request;
  if (request.method !== "GET") return;

  // Never cache Supabase requests (auth/session state and live data) — the app
  // keeps its own offline copy of those.
  if (request.url.includes(".supabase.co")) return;

  const url = new URL(request.url);

  // Google Fonts: rarely change, cache-first.
  if (url.hostname === "fonts.googleapis.com" || url.hostname === "fonts.gstatic.com") {
    event.respondWith(cacheFirst(request, url.hostname === "fonts.googleapis.com"));
    return;
  }
  if (url.origin !== self.location.origin) return;

  // Built files have a content hash in their name and never change: cache-first.
  if (url.pathname.startsWith("/assets/")) {
    event.respondWith(cacheFirst(request, false));
    return;
  }
  // Lesson, OSCE and viva pictures and icons: show the saved copy at once, refresh quietly.
  if (/^\/(learning|osce|viva|icons|founder|legal)\//.test(url.pathname) || /\.(png|jpe?g|webp|svg|gif)$/i.test(url.pathname)) {
    event.respondWith(cacheFirst(request, true));
    return;
  }

  // Pages and everything else: network-first so a new deploy shows straight
  // away, but fall back to the saved copy after 4 seconds on a slow connection.
  event.respondWith(networkWithTimeout(request, 4000, CACHE_NAME));
});
