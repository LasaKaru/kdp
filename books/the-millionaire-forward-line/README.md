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
| 4. Cover art and upload package | `04-kdp-cover-and-upload-package.md` | ⏳ Next |

**Manuscript complete:** about 40,500 words (introduction, 10 chapters, front and back matter), roughly 180 pages at 6 x 9 in. The whole book in one file: [`manuscript/the-millionaire-forward-line-manuscript.md`](manuscript/the-millionaire-forward-line-manuscript.md).

To rebuild the combined file after editing any chapter:

```bash
cd manuscript && { cat 00-front-matter.md; for f in chapter-*.md 99-back-matter.md; do echo; cat "$f"; done; } > the-millionaire-forward-line-manuscript.md
```

**Before you publish:**
- Replace both ISBN lines on the copyright page.
- The author name is **Lasantha Karunarathne** on the title page and in the bio. Enter it in KDP's Author field exactly that way (first name `Lasantha`, last name `Karunarathne`) and use the same spelling on the cover.
- Copyright and publisher: `© 2026 HELAO2 (PVT) LTD. All rights reserved.` / `Published by HELAO2 (PVT) LTD`.
- Check **About the Author**: it says Lasantha is a founding engineer of a million-dollar company, and describes what being there from the early days taught. Edit anything that isn't accurate.
- The optional last line of **Next Steps** (a companion workbook or next book teaser): fill it in or delete it.

**Editorial notes:**
- All example owners are composites, as the copyright page says. Money figures carry no currency symbol, so the book reads the same in any country.
- Every worked figure (margins, break-even points, loan repayments, compounding) was checked by calculation.
- Investment returns are labeled as 7% illustrations each time, never promises. Chapter 9 and the copyright page carry the not-financial-advice disclaimer.
