# Watch as You Scroll — photo site

A self-contained storytelling photography site. Every photo gets a title, a story,
descriptive alt text, and its own page — built for SEO.

## What's in the folder

```
D:\Photo Catlouge EXP\
├── Birds\                 ← drop bird photos here
├── Everyday and Streets\  ← drop street/everyday photos here
├── Update Site.bat        ← double-click this to rebuild after adding photos
├── _site\                 ← THE WEBSITE — open index.html, or upload this folder
│   ├── index.html         ← homepage (all photos)
│   ├── birds.html         ← bird collection
│   ├── streets.html       ← everyday & streets collection
│   ├── story\             ← one page per photo, each with its story
│   ├── images\            ← optimised web copies (auto-generated)
│   ├── sitemap.xml        ← for Google
│   ├── image-sitemap.xml
│   └── robots.txt
├── _tools\                ← the build machinery (don't delete)
└── _scan.json             ← temporary EXIF scan (safe to delete)
```

## How it works

1. **Add photos** — just copy them into `Birds\` or `Everyday and Streets\`
   (any sub-folder works too). JPG/JPEG/PNG/WebP all supported.
2. **Double-click `Update Site.bat`** — it re-scans the whole folder, reads each
   photo's EXIF (camera, lens, date), writes a story, generates optimised web
   images, and rebuilds every page.
3. **Open `_site\index.html`** — your new photo is on the site, with its own
   story page, alt text, and sitemap entry.

That's it. The whole `_site\` folder is the website: you can upload it as-is to
GitHub Pages, Netlify, Vercel, Cloudflare Pages, or any static host.

## SEO

- One page per photo: `_site/story/<photo-slug>.html`
- Unique `<title>`, meta description, canonical URL, and alt text per image
- Open Graph + Twitter cards on every page
- JSON-LD structured data (`CollectionPage`, `ImageObject`)
- `sitemap.xml` + `image-sitemap.xml` + `robots.txt`
- Responsive, lazy-loaded images

## Notes

- Photos are auto-optimised to a max width of 1600px (thumbnails 500px) so the
  site stays fast. Your original files are never modified.
- Each photo page shows the camera, lens and settings read from the photo's EXIF
  (where the file has them) plus a one-line "how it was made" note.
- New photos get an automatic title + story from the collection; you can edit
  `_tools\process_photos.py` to tweak the wording.
- To put the site live, change `SITE_URL` at the top of `_tools\build_site.py`
  to your real domain, re-run `Update Site.bat`, then upload `_site\`.
