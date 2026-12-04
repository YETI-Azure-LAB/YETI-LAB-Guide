
// Define the application cache
const CACHE_NAME = 'yeti-pwa-v1';

// Define files required for offline mode
const FILES = [
    './',
    './index.html',
    './manifest.json',
    './icon.svg'
];

// Install the service worker
self.addEventListener('install', event => {
    event.waitUntil(
        caches.open(CACHE_NAME)
            .then(cache => cache.addAll(FILES))
    );
});

// Serve content from the network or offline cache
self.addEventListener('fetch', event => {
    if (event.request.method !== 'GET') return;

    event.respondWith(
        fetch(event.request)
            .catch(() => caches.match(event.request))
    );
});
