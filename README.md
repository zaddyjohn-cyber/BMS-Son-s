# BMS &amp; Son's Heating and Air Conditioning — Website

Static marketing website for **BMS & Son's Heating and Air Conditioning**, a family-owned, TSSA
Certified Licensed HVAC contractor serving Keswick, Georgina, and surrounding Ontario communities.

## Stack
Plain, fast, dependency-free **HTML + CSS + vanilla JS** (no build step required to view).
Inner pages are assembled from shared partials for consistency.

## Structure
```
index.html              Homepage (standalone)
heating.html, air-conditioning.html, heat-pumps.html,
water-heaters.html, pool-spa-heaters.html, gas-fireplaces.html,
maintenance.html, emergency.html, about.html, contact.html,
privacy.html, terms.html      Generated pages (built from _partials/)
css/styles.css          All styles
js/main.js              Nav, FAQ accordions, reveal animations, section videos, form
assets/                 Images, logo, service-van composite, section videos
_partials/              Shared header/footer + per-page bodies (source for the build)
build.ps1               Regenerates the inner .html pages from _partials/
serve.ps1               Tiny local static server (PowerShell)
sitemap.xml, robots.txt SEO
CONTENT-NOTES.md        Pre-launch checklist (domain, reviews, form backend, etc.)
PHOTO-CREDITS.md        Image licenses / attributions
```

## Local preview
```powershell
powershell -ExecutionPolicy Bypass -File serve.ps1   # then open http://localhost:8741
```
Or just open `index.html` in a browser.

## Editing inner pages
Edit the matching file in `_partials/pages/`, then run `build.ps1` to regenerate the `.html` pages.
`index.html` is standalone and edited directly.

## Before publishing
See **CONTENT-NOTES.md** — set the real domain in `sitemap.xml` / `robots.txt`, wire the contact
form to a backend, confirm the service area, and review the placeholder Privacy/Terms text.
