# antolab

Astro static site. `npm run build` produces fully static HTML — projects are
fetched from the GitHub proxy at **build time** (not client-side), so the
site is crawlable and buildable requires network access to
`api.antolab.net`. If that proxy is unreachable during a build, the
Projects section falls back to an empty state rather than failing the
build.

The GitHub Activity widget on the homepage is intentionally still
client-side — it's a "live" feed and isn't meaningful for SEO.

## Manual post-build / setup steps

- `public/data.json` and `public/icons.json` are dropped in after build to
  power the `/sites` homelab list dynamically — not part of this repo.
- `public/favicon.ico` and `public/og-default.png` (used as the default
  Open Graph image) need to be added manually — not yet created.
- `astro.config.mjs` sets `site: 'https://antolab.net'` — update this if
  the domain changes, since it's used to build canonical/OG URLs.

## SEO

- Per-page `<meta description>`, canonical URL, Open Graph and Twitter
  card tags via `BaseLayout` props.
- `@astrojs/sitemap` auto-generates `sitemap-index.xml` from static
  routes; referenced from `public/robots.txt`.
- Each page has exactly one `<h1>`.
