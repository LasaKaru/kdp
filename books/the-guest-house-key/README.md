# The Guest House Key: KDP Production Folder

*A Psychological Thriller* by L.K. Vale · Published by HELAO2 (PVT) LTD · The Wrackline Files, Book 1

| Step | File | Status |
|---|---|---|
| 1. Blueprint | [`01-blueprint.md`](01-blueprint.md) | ✅ Done |
| 2. Master outline (15 chapters) | [`02-master-outline.md`](02-master-outline.md) | ✅ Approved (with as-drafted notes) |
| 3. Front matter | [`manuscript/00-front-matter.md`](manuscript/00-front-matter.md) | ✅ Done |
| 3. Chapter 1: Low Tide | [`manuscript/chapter-01.md`](manuscript/chapter-01.md) | ✅ Done |
| 3. Chapter 2: Nobody Crossed the Bar | [`manuscript/chapter-02.md`](manuscript/chapter-02.md) | ✅ Done |
| 3. Chapter 3: Seaglass | [`manuscript/chapter-03.md`](manuscript/chapter-03.md) | ✅ Done |
| 3. Chapter 4: What Time She Drowned | [`manuscript/chapter-04.md`](manuscript/chapter-04.md) | ✅ Done |
| 3. Chapter 5: The Log | [`manuscript/chapter-05.md`](manuscript/chapter-05.md) | ✅ Done |
| 3. Chapter 6: Two in the Morning | [`manuscript/chapter-06.md`](manuscript/chapter-06.md) | ✅ Done |
| 3. Chapter 7: The Calder Memorial Wing | [`manuscript/chapter-07.md`](manuscript/chapter-07.md) | ✅ Done |
| 3. Chapter 8: Slack Water (midpoint) | [`manuscript/chapter-08.md`](manuscript/chapter-08.md) | ✅ Done |
| 3. Chapter 9: Cut Off | [`manuscript/chapter-09.md`](manuscript/chapter-09.md) | ✅ Done |
| 3. Chapter 10: Recently Deleted | [`manuscript/chapter-10.md`](manuscript/chapter-10.md) | ✅ Done |
| 3. Chapter 11: Fresh Water | [`manuscript/chapter-11.md`](manuscript/chapter-11.md) | ✅ Done |
| 3. Chapter 12: The Cistern | [`manuscript/chapter-12.md`](manuscript/chapter-12.md) | ✅ Done |
| 3. Chapter 13: The Guest House Key | [`manuscript/chapter-13.md`](manuscript/chapter-13.md) | ✅ Done |
| 3. Chapter 14: Live View | [`manuscript/chapter-14.md`](manuscript/chapter-14.md) | ✅ Done |
| 3. Chapter 15: High Water Mark | [`manuscript/chapter-15.md`](manuscript/chapter-15.md) | ✅ Done |
| 3. Back matter (review request, author bio, Book 2 teaser) | [`manuscript/99-back-matter.md`](manuscript/99-back-matter.md) | ✅ Done |
| 3. Back matter | — | ⏳ At the end |
| 4. Cover art and upload package | [`04-kdp-cover-and-upload-package.md`](04-kdp-cover-and-upload-package.md), [`art/final/`](art/final/) | ✅ Delivered early |

**Manuscript complete:** about 26,900 words (15 chapters plus front and back matter). That's roughly 120–130 pages at 5.5 x 8.5 in.

**Upload to KDP (recommended):** Upload [`manuscript/the-guest-house-key-KDP-ebook.docx`](manuscript/the-guest-house-key-KDP-ebook.docx) directly as the eBook manuscript. It uses Heading 1 chapters, real page breaks, no headers, footers or page numbers, and a real Word Table of Contents field (what KDP's TOC check looks for). Rebuild it with `manuscript/build-kdp-ebook.sh`. Every KDP screen and field is covered in [`05-kdp-step-by-step-setup.md`](05-kdp-step-by-step-setup.md).

**Paperback:** upload [`print/the-guest-house-key-paperback-interior.pdf`](print/the-guest-house-key-paperback-interior.pdf) (110 pages, 5.5x8.5 in, cream) and [`print/the-guest-house-key-paperback-cover.pdf`](print/the-guest-house-key-paperback-cover.pdf) (full wrap, 0.275 in spine). ISBN 9798153111254, imprint Independently published. Every paperback screen is covered in [`06-kdp-paperback-setup.md`](06-kdp-paperback-setup.md), and rebuilding is covered in [`print/README.md`](print/README.md).

**Kindle Create import:** Open [`manuscript/the-guest-house-key-kindle-create.docx`](manuscript/the-guest-house-key-kindle-create.docx) in Kindle Create. It's generated from the combined Markdown with a page break before every chapter, centered scene breaks, and `Heading 2` chapter titles that Kindle Create detects automatically.

To regenerate it after edits:

```bash
cd manuscript && pandoc the-guest-house-key-manuscript.md -t docx --lua-filter=kindle-pagebreaks.lua -o the-guest-house-key-kindle-create.docx
```

**Before you publish:**
- Paperback ISBN 9798153111254 is printed on the paperback copyright page. The eBook needs no ISBN.
- The author name is **L.K. Vale** everywhere: cover, title page, and KDP. Enter it in KDP's Author field exactly as `L.K. Vale` (first name `L.K.`, last name `Vale`) so it matches the cover.
- The copyright belongs to the company: `© 2026 HELAO2 (PVT) LTD. All rights reserved.` HELAO2 (PVT) LTD is also the publisher. The bio doesn't name a location.
- Upload `art/final/cover-FINAL-ebook.jpg` as the eBook cover. KDP requires JPG or TIFF.
- Select **Yes** for AI-generated text and images in KDP's Content step (see `04-kdp-cover-and-upload-package.md`).
