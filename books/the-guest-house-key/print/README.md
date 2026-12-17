# Paperback print files

| File | What it is |
|---|---|
| **`the-guest-house-key-paperback-interior.pdf`** | ✅ **Upload as the paperback manuscript.** 110 pages, 5.5 x 8.5 in, no bleed, black & white for cream paper, all fonts embedded. |
| **`the-guest-house-key-paperback-cover.pdf`** | ✅ **Upload as the paperback cover.** Full wrap 11.525 x 8.75 in (0.125 in bleed on every side, 0.275 in spine for 110 cream pages), 600 dpi. The barcode area is left clear for KDP. |
| `the-guest-house-key-paperback-cover-preview.jpg` | Small preview of the wrap, for checking or sharing. |
| `the-guest-house-key-paperback-cover-GUIDES.png` | Preview with trim (red), safe area (green), spine (yellow) and KDP barcode area (blue) drawn on. **Never upload this one.** |

## Rebuild after edits

```bash
python3 print/build-paperback.py          # prints pages=N
python3 print/build-cover.py N cream      # N = that page count; the spine width follows it
```

If the page count changes, rebuild the cover with the new number, because the spine width changes with it.

Needs `pip install weasyprint`, pandoc, Node with Playwright, and Pillow.

## Fonts

EB Garamond (body), Playfair Display (titles) and Oswald (labels), all under the SIL Open Font License, which allows embedding in commercial books. The TTF files are in `fonts/`.
