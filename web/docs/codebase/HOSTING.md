# Hosting the app

`web/dist` is static files. A deploy copies it to `/var/www/play` on the VPS: hashed assets first, then the files that
name them, so nobody gets an `index.html` whose assets are missing. Cloudflare sits in front, then Traefik, then nginx.
The nginx site file lives only on the server (`/etc/nginx/sites-available/internal-backend`); the API's part is
[`api/deploy/nginx/baithak-api.conf`](../../../api/deploy/nginx/baithak-api.conf).

## What nginx must do

| Path                              | `Cache-Control`                       | When the file is missing |
| --------------------------------- | ------------------------------------- | ------------------------ |
| `/assets/*`, `/workbox-<hash>.js` | `public, max-age=31536000, immutable` | 404                      |
| `/sw.js`, `/manifest.webmanifest` | `no-cache`                            | 404                      |
| icons                             | `public, max-age=86400`               | 404                      |
| everything else                   | `no-cache`                            | the app's `index.html`   |

- **A missing asset must be a 404**, never `index.html`: an old tab asking for a deleted chunk would get HTML as
  JavaScript.
- **`/sw.js` must never be cached**, or a deploy takes hours to reach phones.
- `brotli_static on` and `gzip_static on`: the build writes a `.br` and a `.gz` beside every text file over 1 KB (the
  `precompress` plugin in `vite.config.ts`).
- `add_header` in a location drops every one inherited from the server block, so each location repeats the security
  headers it needs.
- The build writes one HTML file per page (`kachuful/index.html`, …) with its own title and link preview, so the
  fallback should be `try_files $uri $uri/index.html /index.html`.

## Cloudflare (Caching → Cache Rules)

1. **`/sw.js` and `/manifest.webmanifest`:** bypass the cache.
2. **Player photos** (`GET /api/players/<id>/photo`): eligible for cache, for as long as the origin says (a year). Each
   photo's URL has its version (`?v=`), so a new photo is a new URL. Never widen this to other `/api/` paths: their
   answers are private.

## Checking it

```sh
SITE=https://play.vectanix.com
JS=$(curl -s $SITE/ | grep -o '/assets/index-[^"]*\.js' | head -1)
curl -sI -H 'Accept-Encoding: br, gzip' "$SITE$JS" | grep -iE '^(content-encoding|cache-control)'   # br, immutable
curl -sI "$SITE/sw.js" | grep -iE '^(cache-control|cf-cache-status)'                                # no-cache, DYNAMIC
curl -sI "$SITE/assets/nope.js" | head -1                                                           # 404
```
