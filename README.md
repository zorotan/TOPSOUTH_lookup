# Price lookup app (scan a barcode/QR, see photo + prices)

Static site for GitHub Pages. No server, no build step on the host.

## Folder layout

```
index.html              the page (edit company name + currency/labels at the top)
assets/css/app.css      brand colours are the 3 variables at the top
assets/js/scan.js       scanner + lookup (no edits needed)
assets/data/products.json     generated - don't edit by hand
assets/products/*.jpg         generated photos
tools/build_products.py       turns the POS export into the two items above
update_products.bat           double-click: rebuild + commit + push
Item Listing*.xlsx            YOUR DATA. Save it here. Git-ignored, never published.
```

The Excel file goes in the **root of this folder** (next to `update_products.bat`).
Only the generated `products.json` and photos are published.

## One-time setup

1. Copy this folder, rename it (e.g. `acme-price-lookup`).
2. Edit `index.html`: company name (3 places), `LOOKUP_CONFIG` (currency, price labels). Optionally add a logo.
3. Edit the 3 colours at the top of `assets/css/app.css`.
4. Put the company's `Item Listing*.xlsx` in the folder, double-click `update_products.bat`
   (or run `py tools\build_products.py "Item Listing.xlsx"` first to check the counts without publishing).
   Needs Python + `pip install openpyxl pillow`.

## Deploy (GitHub Pages)

1. github.com -> New repository -> name it (e.g. `acme-price-lookup`), Public, no README. (Pages on free accounts needs a public repo.)
2. In this folder:
   ```
   git remote add origin https://github.com/<you>/acme-price-lookup.git
   git push -u origin main
   ```
3. Repo -> Settings -> Pages -> Source: "Deploy from a branch" -> `main` / `/ (root)` -> Save.
4. After ~1 minute it is live at `https://<you>.github.io/acme-price-lookup/`. Open it on a phone and test.

### Custom domain (optional)

1. Settings -> Pages -> Custom domain -> e.g. `price.acme.com` -> Save (this creates a `CNAME` file).
2. At the domain's DNS: subdomain -> `CNAME` record `price` -> `<you>.github.io`.
   Apex domain -> four `A` records to `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`.
3. Tick "Enforce HTTPS" once it's available. **Camera scanning only works over HTTPS.**

## Updating items later

Export a fresh Item Listing from the POS, save it in this folder, double-click `update_products.bat`.

## Things to know

- `products.json` and the photos are public to anyone who has the URL, including both prices.
  If prices are staff-only, don't use a public Pages site.
- Items without a barcode in the POS can only be found by item code (typed, or a QR that contains it).
- The build script prints how many items, how many have barcodes, how many photos are missing,
  and lists first-column values it skipped. Check these on the first run for a new company.
