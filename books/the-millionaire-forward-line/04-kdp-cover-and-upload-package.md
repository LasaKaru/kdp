# STEP 4: KDP Cover & Upload Package

## 1. Finished Cover Art (in `art/final/`)

![Concept A, the selected cover](art/final/cover-A-forward-line-ebook.png)

| File | Use |
|---|---|
| `cover-FINAL-ebook.jpg` | **✅ Selected eBook cover. Upload this file.** Concept A, "Forward Line", as a 1600 x 2560 JPG (KDP eBook covers must be JPG or TIFF). Credited to Lasantha Karunarathne. |
| `cover-A-forward-line-ebook.png` | Concept A as a PNG: navy graph paper, one gold line climbing in steps with honest dips, ending in an arrow. It has the strongest contrast at Amazon's thumbnail size (about 100 px wide). |
| `cover-B-ledger-ebook.png` | Alternate: cream accounting-ledger paper with a red margin rule and a dark green line. A quieter, classic finance-book look. Good for A/B testing ads. |
| `cover-A-forward-line-art-textfree.png` | Text-free art for **KDP Cover Creator** (paperback). Clean space at the top and bottom for Cover Creator's title and author fonts. |
| `cover-B-ledger-art-textfree.png` | Text-free art, alternate. |

**Specs:** All covers are 1600 x 2560 px, the 1:1.6 ratio KDP recommends, RGB. KDP accepts **JPG or TIFF** for the eBook cover upload, and **JPG, PNG or TIF/TIFF** images inside Cover Creator. For print, Cover Creator needs at least 300 DPI at trim size, and it places the ISBN barcode on the back cover automatically.

**Editable source:** `art/src/cover.html` (SVG with open-licensed fonts in `art/src/fonts/`). To change the title, subtitle or author name, edit the constants at the top of the script, then re-render everything with:

```bash
cd art/src && node render.js
```

> **Paperback full wrap (ready):** `cover-PAPERBACK-wrap-164p-white.pdf` is the print-ready wrap (back, spine and front) for the 164-page interior in `print/`. It is sized for 6 x 9 in, white paper, with 0.125 in bleed: **12.619 x 9.25 in**, spine **0.369 in**. Upload it in KDP's Paperback Content step under *Upload a cover you already have*. KDP prints the ISBN barcode in the empty box at the bottom right of the back cover.
>
> | File | Use |
> |---|---|
> | `cover-PAPERBACK-wrap-164p-white.pdf` | ✅ **Upload this** as the paperback cover. |
> | `cover-PAPERBACK-wrap-164p-white-preview.png` | 300 DPI picture of the same wrap, for checking or for social posts. |
> | `cover-PAPERBACK-wrap-164p-white-GUIDES-do-not-upload.png` | Same wrap with trim (red), safe area (green), spine and fold clearance (blue) and barcode box (yellow) drawn on. For checking only. |
>
> The spine width depends on the page count and paper. If the interior changes length, or you pick cream paper, rebuild the cover (see `05-kdp-step-by-step-setup.md`, section 6). Cover Creator with `cover-A-forward-line-art-textfree.png` is still an option if you'd rather design the wrap inside KDP.

---

## 2. AI Cover-Art Prompts (text-free, 1:1.6 vertical)

Use these if you'd like a photographic or 3D version from Midjourney, DALL·E, Ideogram or Firefly. Add the title and author in Cover Creator or an image editor afterward.

**Prompt A: "The Ledger at Opening Time" (warm, photographic)**
> Overhead photograph of a small shop owner's wooden counter at early morning before opening, an open hardbound accounting ledger with handwritten columns of figures, a single line drawn in gold ink climbing across the page from bottom left to top right with small dips along the way, a heavy brass shop key and a ring of keys beside it, a cup of black coffee, a receipt spike, soft warm window light from the left, deep navy-painted wood surface, rich shadows, shallow depth of field, calm and grounded mood, large clean empty areas at the top and bottom of the frame for title typography, no readable text, no letters, no logos, no watermark, vertical 1:1.6 aspect ratio --ar 5:8

**Prompt B: "Steps Forward" (minimal 3D render)**
> Minimal studio 3D render: a row of solid matte navy blocks rising from bottom left to top right like a staircase, each block a little taller than the last, with two small steps down along the way, a thin polished gold line tracing the top edge of every block and ending in a small gold arrow at the top right, soft directional studio light, subtle reflections on a dark navy floor, deep navy gradient background, premium and understated, generous empty space at the top and bottom for typography, no text, no letters, no watermark, vertical 1:1.6 aspect ratio --ar 5:8

---

## 3. 7 Backend Search Keywords

Paste one per box in KDP's 7 keyword fields:

1. `cash flow management for entrepreneurs`
2. `how to price your services for profit`
3. `pay yourself first salary and profit plan`
4. `bookkeeping and financial literacy for founders`
5. `retirement planning for self employed`
6. `hiring delegation and systems for shop owners`
7. `debt reduction and emergency fund planning`

*(No author names, no other books' titles or trademarks, no Amazon program names such as "Kindle Unlimited" (KDP prohibits them), no subjective claims like "bestseller," and no words wasted on the title, which Amazon already indexes. All seven are under the 50-character limit.)*

---

## 4. HTML Amazon Description (paste into the KDP Description box)

```html
<b>Most small business owners don't go broke. They just work for twenty years and end up with a job they can't quit, premises they rent, and a business nobody wants to buy.</b><br><br>
You've already done the hard part. You opened the doors, made payroll through the bad months, and kept customers coming back. But busy isn't wealthy, and revenue isn't money you keep. Somewhere between the sale and your personal bank account, the money leaks away: jobs priced too low, customers who pay late, tax bills that arrive like an ambush, and a business that can't run for a week without you.<br><br>
<i>The Millionaire Forward Line</i> is a field guide for owners who want all that work to add up to something. It won't make you a millionaire by next year, and it doesn't pretend that passive income comes without effort. What it gives you is the set of operating decisions that separates owners who build real wealth from owners who just stay busy: pricing, cash flow, systems, risk, and the steady habit of moving money out of the business and into assets that grow without you.<br><br>
<b>Inside, you'll learn how to:</b>
<ul>
<li><b>Read five numbers every week</b> that tell you whether you're making money or just moving it, so you catch problems months before they reach your bank balance.</li>
<li><b>Price for profit with confidence:</b> raise prices without losing your best customers, and stop doing the work that quietly costs you money.</li>
<li><b>Set up a cash system that pays you first,</b> puts tax money aside automatically, and builds a reserve so one bad month never turns into a crisis.</li>
<li><b>Turn business profit into personal wealth outside the business,</b> so your future doesn't depend on one shop, one market, or one buyer showing up at the right time.</li>
</ul>
Every chapter ends with a practical checklist you can act on this week, whether you run a café, a repair shop, a salon, a trade business, a retail store, or a one-person consultancy.<br><br>
You don't need a big idea or a lucky break. You need a line drawn forward from today's decisions to the life you're working for.<br><br>
<b>Scroll up and get your copy to start drawing yours.</b>
```

---

## 5. KDP Title Setup Checklist

- **Title:** The Millionaire Forward Line
- **Subtitle:** A Small Business Owner's Field Guide to Building Real Wealth
- **Series:** None (standalone)
- **Author (Primary Author or Contributor):** first name `Lasantha`, last name `Karunarathne`, so it displays as **Lasantha Karunarathne**, matching the cover and title page exactly.
- **Copyright holder:** HELAO2 (PVT) LTD (copyright page: `© 2026 HELAO2 (PVT) LTD. All rights reserved.`). In KDP's rights step, choose "I own the copyright and I hold the necessary publishing rights."
- **Paperback ISBN:** `9798153539232` (free KDP ISBN, assigned). It is printed on the copyright page; KDP prints the barcode on the back cover.
- **Publisher / Imprint:** paperback **Independently published** (the imprint that comes with a free KDP ISBN). The paperback's copyright page says "Independently published", and the copyright holder stays HELAO2 (PVT) LTD on the copyright page and the back cover. The eBook has no ISBN and still says "Published by HELAO2 (PVT) LTD".
- **Final cover:** Concept A, "Forward Line", uploaded as `art/final/cover-FINAL-ebook.jpg`
- **Categories:** see `01-blueprint.md` (Small Business; Wealth Management or Budgeting & Money Management; Entrepreneurship)
- **Reading age:** Leave blank (adult nonfiction)
- **Price:** eBook $4.99 at launch, $6.99 once reviews are in (70% royalty band). Paperback $14.99 (164 pages; see `05-kdp-step-by-step-setup.md`, section 6, for the printing cost and royalty).
- **KDP Select:** Optional. Enrolling for the first 90 days puts the book in Kindle Unlimited, but the eBook must then be exclusive to Amazon for each 90-day term.
- **⚠️ AI Disclosure (mandatory):** In KDP's Content step, select **"Yes"** for **AI-generated text**. Select **"Yes"** for **AI-generated images** too: the cover was designed with AI assistance, and so will any art you make from the prompts above. Amazon requires this disclosure.
