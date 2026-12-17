# The Millionaire Forward Line: KDP Production Folder

*A Small Business Owner's Field Guide to Building Real Wealth* by Lasantha Karunarathne · Published by HELAO2 (PVT) LTD · Nonfiction · 6 x 9 in

| Step | File | Status |
|---|---|---|
| 1. Blueprint | [`01-blueprint.md`](01-blueprint.md) | ✅ Done |
| 2. Amazon description + master outline (10 chapters) | [`02-master-outline.md`](02-master-outline.md) | ✅ Approved |
| 3. Front matter + Introduction | [`manuscript/00-front-matter.md`](manuscript/00-front-matter.md) | ✅ Done |
| 3. Chapter 1: The Business Is Not the Wealth | [`manuscript/chapter-01.md`](manuscript/chapter-01.md) | ✅ Done |
| 3. Chapter 2: Know Your Numbers Before They Know You | [`manuscript/chapter-02.md`](manuscript/chapter-02.md) | ✅ Done |
| 3. Chapter 3: Price Like You Plan to Stay in Business | [`manuscript/chapter-03.md`](manuscript/chapter-03.md) | ✅ Done |
| 3. Chapter 4: Cash Flow Is Oxygen | [`manuscript/chapter-04.md`](manuscript/chapter-04.md) | ✅ Done |
| 3. Chapter 5: Pay Yourself First, Then Pay the Business | [`manuscript/chapter-05.md`](manuscript/chapter-05.md) | ✅ Done |
| 3. Chapter 6: Get the Business Out of Your Head | [`manuscript/chapter-06.md`](manuscript/chapter-06.md) | ✅ Done |
| 3. Chapter 7: Grow Only What Pays You | [`manuscript/chapter-07.md`](manuscript/chapter-07.md) | ✅ Done |
| 3. Chapter 8: Debt, Risk, and the Disasters You Can See Coming | [`manuscript/chapter-08.md`](manuscript/chapter-08.md) | ✅ Done |
| 3. Chapter 9: Move Money Out of the Business and Into Real Wealth | [`manuscript/chapter-09.md`](manuscript/chapter-09.md) | ✅ Done |
| 3. Chapter 10: The Long Game | [`manuscript/chapter-10.md`](manuscript/chapter-10.md) | ✅ Done |
| 3. Back matter (review request, author bio, next steps) | [`manuscript/99-back-matter.md`](manuscript/99-back-matter.md) | ✅ Done |
| 4. Cover art and upload package | [`04-kdp-cover-and-upload-package.md`](04-kdp-cover-and-upload-package.md), [`art/final/`](art/final/) | ✅ Done |
| 5. KDP step-by-step setup | [`05-kdp-step-by-step-setup.md`](05-kdp-step-by-step-setup.md) | ✅ Done |
| 6. Paperback print files (interior PDF + full-wrap cover) | [`print/`](print/), [`art/final/cover-PAPERBACK-wrap-164p-white.pdf`](art/final/cover-PAPERBACK-wrap-164p-white.pdf), setup in section 6 of [`05-kdp-step-by-step-setup.md`](05-kdp-step-by-step-setup.md) | ✅ Done |

**Manuscript complete:** about 40,500 words (introduction, 10 chapters, front and back matter), 164 printed pages at 6 x 9 in. The whole book in one file: [`manuscript/the-millionaire-forward-line-manuscript.md`](manuscript/the-millionaire-forward-line-manuscript.md).

**Upload to KDP:** [`manuscript/the-millionaire-forward-line-KDP-ebook.docx`](manuscript/the-millionaire-forward-line-KDP-ebook.docx) as the eBook manuscript, and [`art/final/cover-FINAL-ebook.jpg`](art/final/cover-FINAL-ebook.jpg) as the cover. Every KDP screen and field is covered in [`05-kdp-step-by-step-setup.md`](05-kdp-step-by-step-setup.md).

**Paperback:** [`print/the-millionaire-forward-line-paperback-interior.pdf`](print/the-millionaire-forward-line-paperback-interior.pdf) (164 pages) as the manuscript, and [`art/final/cover-PAPERBACK-wrap-164p-white.pdf`](art/final/cover-PAPERBACK-wrap-164p-white.pdf) as the cover. Section 6 of the setup guide walks through each paperback screen.

After editing any chapter, rebuild the combined Markdown and the KDP .docx with:

```bash
manuscript/build-kdp-ebook.sh
```

To re-render the covers after changing the title, subtitle or author name in `art/src/cover.html`:

```bash
cd art/src && node render.js
```

To rebuild the paperback interior (add your ISBN once KDP assigns it), then the wrap cover sized to the new page count:

```bash
ISBN=979-8-XXXXXXXXX print/build-print.sh
```

```bash
cd art/src && node render-wrap.js white
```

**Before you publish:**
- ISBNs: not needed for the eBook (the build drops those lines). For the paperback, assign the ISBN in KDP first, then rebuild the interior with `ISBN=... print/build-print.sh` so it prints on the copyright page. The page count stays at 164, so the cover doesn't change.
- The author name is **Lasantha Karunarathne** on the title page and in the bio. Enter it in KDP's Author field exactly that way (first name `Lasantha`, last name `Karunarathne`) and use the same spelling on the cover.
- Copyright and publisher: `© 2026 HELAO2 (PVT) LTD. All rights reserved.` / `Published by HELAO2 (PVT) LTD`.
- Check **About the Author**: it says Lasantha is a founding engineer of a million-dollar company, and describes what being there from the early days taught. Edit anything that isn't accurate.
- The optional last line of **Next Steps** (a companion workbook or next book teaser): fill it in or delete it. The eBook build leaves it out either way.
- Select **Yes** for AI-generated text and images in KDP's Content step (see `04-kdp-cover-and-upload-package.md`).

**Editorial notes:**
- All example owners are composites, as the copyright page says. Money figures carry no currency symbol, so the book reads the same in any country.
- Every worked figure (margins, break-even points, loan repayments, compounding) was checked by calculation.
- Investment returns are labeled as 7% illustrations each time, never promises. Chapter 9 and the copyright page carry the not-financial-advice disclaimer.
