# Content Notes — BMS & Son's Website

Items to confirm with the business owner **before publishing**:

1. **Service area** — The site currently lists Keswick, Georgina, Sutton, Newmarket, Bradford, East Gwillimbury, and "nearby Ontario communities." Confirm the full service area with the business owner before publishing. (Appears on the homepage Service Area section, footer, and meta descriptions.)
2. **Testimonials** — The homepage testimonial cards are layout placeholders only. Add **verified customer reviews** (customer name, service provided, review text, star rating). Do not publish the placeholders.
3. **Privacy Policy & Terms** — `privacy.html` and `terms.html` contain template text. Have the owner (and legal counsel if desired) review and set the "Last updated" dates.
4. **Contact form backend** — The form currently opens a pre-filled email as a fallback (no server configured). Connect it to a form endpoint (e.g. Formspree, Netlify Forms, or the site host's form handler) in `js/main.js` and set the destination email address.
5. **Hero visual** — The hero features an animated rolling carousel of HVAC photo tiles (AC, furnace, lighting, water heater, HRV, fireplace, heat pump, pool heater) orbiting a thermostat dial. The tiles are defined in `index.html` (`.orbit-item` blocks) and styled in `css/styles.css` (`orbitPath` keyframes) — edit there to change items, speed (26s), or orbit size (`--rx`/`--ry`).
   - **Tile photos** live in `assets/orbit/*.jpg` (square, ~360×360). They are Creative Commons placeholder images — see **`PHOTO-CREDITS.md`** for required attribution. Best practice for launch: replace them with the company's own job photos (same paths, no code change needed), which also removes the attribution requirement.
   - Note: the "Comfort Lighting" tile is decorative; confirm the owner wants lighting represented.
8. **Services section photo cards** — In "Heating, Cooling & Everything In Between," all 12 cards show imagery with the write-up overlaid on top. 8 use real CC photos (`assets/svc/*.jpg`); 4 (**Air Conditioning, Air Exchange & HRV, Seasonal Maintenance, Emergency HVAC Repair**) use original hand-built SVG illustrations (`assets/svc/*.svg`) because no clean, license-clear, on-topic free photo could be sourced. See **`PHOTO-CREDITS.md`** for credits and how to swap any card to a real photo. Several placeholders (e.g. the Water Heaters card uses a bathroom, the Sales card a generic van, and the 4 illustrations) are best replaced with the company's own job photos when available.
6. **Domain & schema** — Once the domain is known, add `"url"` and `"image"` to the HVACBusiness JSON-LD in `index.html`, and add canonical tags. **Also update the placeholder domain `https://www.bmssons.ca/`** in `sitemap.xml` and `robots.txt` to the real domain. After publishing, submit `sitemap.xml` in Google Search Console.
   - Each service page (and About/Contact) now includes an on-page **FAQ with FAQPage JSON-LD schema** for rich results, plus a local service-area block. The FAQ accordions are driven by the existing site JS.
7. **Hours** — Schema currently advertises 24/7 availability (emergency line). Confirm regular office hours and adjust if the owner wants them displayed.

## How the site is built

- `index.html` is standalone (full homepage).
- Inner pages are generated from `_partials\header.html`, `_partials\footer.html`, and `_partials\pages\*.html`.
- After editing anything in `_partials\`, re-run `build.ps1` to regenerate the pages.
