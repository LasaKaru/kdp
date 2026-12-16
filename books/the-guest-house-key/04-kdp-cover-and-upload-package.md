# STEP 4 — KDP Cover & Upload Package *(art delivered early by request)*

## 1. Finished Cover Art (in `art/final/`)

| File | Use |
|---|---|
| `cover-FINAL-ebook.jpg` | **✅ Selected cover. Upload this file.** Concept B as a 1600x2560 JPG (KDP eBook covers must be JPG or TIFF), credited to L.K. Vale. |
| `cover-B-keyhole-lens-ebook.png` | **Recommended eBook cover.** It reads best at thumbnail size: one bold image, and a title you can read at 90px wide. |
| `cover-A-waterline-ebook.png` | Alternate eBook cover (moodier and more cinematic). Good for A/B testing ads. |
| `cover-B-keyhole-lens-art-textfree.png` | Text-free art for **KDP Cover Creator** (paperback). It leaves clean space at the top and bottom for Cover Creator's fonts. |
| `cover-A-waterline-art-textfree.png` | Text-free art, alternate. |
| `promo-social-1080x1350.png` | Facebook, Instagram and BookTok promo graphic (4:5). |
| `interior-chapter-ornament-1500x300.png` | Chapter-opener ornament (5 in wide @ 300 DPI, transparent). Insert it under each `##` heading in Kindle Create or Word. |
| `interior-scene-break-600x150.png` | Scene-break glyph to replace `* * *` in the paperback interior. |
| `interior-camlog-ch01-1500x150.png` | Optional styled "camera status" plate for chapter openers. Re-render with `ornaments.html?type=camlog&text=...` for each chapter. |

**Specs:** All covers are 1600 × 2560 px (the 1:1.6 ratio KDP recommends), in RGB PNG format. KDP accepts **JPG or TIFF** for eBook covers, and **JPG, PNG or TIF/TIFF** images inside Cover Creator. If you want JPG, convert in any image editor at 90%+ quality. For print, Cover Creator needs at least 300 DPI at trim size, and it places the ISBN barcode on the back cover automatically.

**Editable source:** `art/src/cover.html` (vector SVG and real fonts). Re-render everything with `node art/src/render.js` to change the title, pen name or tagline in seconds.

> **Paperback full wrap:** The manuscript is finished at about 26,900 words, which comes to roughly 120–130 pages at 5.5 x 8.5 in on cream paper. Upload the formatted interior first, so KDP knows the exact page count and spine width, then build the wrap in Cover Creator with the text-free art.

---

## 2. AI Cover-Art Prompts (text-free, 1:1.6 vertical)

Use these if you'd like a photoreal version from Midjourney, DALL·E, Ideogram or Firefly.

**Prompt A — "Waterline" (cinematic photoreal)**
> Moody cinematic photograph at night: a small weathered gray-shingled cottage alone on a granite bluff above a black ocean on the coast of Maine, curtains drawn tight across its single window, one tiny pinprick of cold blue light glowing behind the curtains like a camera status light, moonlight breaking through torn clouds, silver moon path on the water, low sea mist, split-level composition with the lower fifth of the frame underwater in murky teal-green with drifting particles and faint light rays, an old brass skeleton key resting on the seabed, desaturated navy and slate palette with one blue accent, film grain, wide empty sky at top and calm dark water at bottom for typography, no text, no letters, no watermark, vertical 1:1.6 aspect ratio --ar 5:8

**Prompt B — "The Keyhole Is a Lens" (graphic, high-concept)**
> Macro photograph of an antique tarnished brass keyhole escutcheon with verdigris, mounted on storm-weathered blue-gray painted wooden boards; inside the keyhole, instead of darkness, a glossy black camera lens stares out, ringed with a glowing solid-blue status light, tiny warm reflection of a lit bedroom window in the glass; a single thin trail of seawater runs down from the keyhole, ending in a droplet; a salt-crusted high-water stain line crosses the boards near the bottom; dramatic cold side light, deep shadows, hyper-detailed texture, minimalist centered composition, large clean empty areas at top and bottom for title typography, no text, no letters, no watermark, vertical 1:1.6 aspect ratio --ar 5:8

---

## 3. 7 Backend Search Keywords

Paste one per box in KDP's 7 keyword fields:

1. `psychological thriller with twist ending`
2. `domestic suspense new wife secrets`
3. `husband first wife drowned mystery`
4. `hidden camera stalker thriller`
5. `isolated island house small town secrets`
6. `unreliable narrator suspense novel`
7. `dark marriage secrets twisty page turner`

*(No author names, no Amazon program names such as "Kindle Unlimited" or "KDP Select" (KDP prohibits them), no subjective claims like "bestseller," and no words already in the title. All seven are under the 50-character limit.)*

---

## 4. HTML Amazon Description (paste into the KDP Description box)

```html
<b>THE FIRST WIFE DROWNED. THE CAMERA NEVER STOPPED RECORDING.</b><br><br>
Wrackline House stands alone on a tidal island off the coast of Maine. Twice a day, the sea swallows the only road to the mainland. Three years ago, Owen Strand's first wife walked into that sea and never came back.<br><br>
At least, that's the story everyone in Calder Harbor tells.<br><br>
Thea Strand is a new bride who wants a new start. Then, on her first morning, she finds an old brass key on the bedroom windowsill. It opens the guest house her husband keeps locked. Inside, behind a dusty curtain, a hidden camera is pointed straight at their bed.<br><br>
And its light just turned blue. Someone is watching the feed. <b>Right now.</b><br><br>
<ul>
<li><b>A town that got rich off one woman's death,</b> where every witness gives a different time for when Marin drowned.</li>
<li><b>A husband who swears he slept through it all,</b> and slips out of bed at 2 a.m.</li>
<li><b>A sister-in-law who's the only one brave enough to say Marin's name,</b> and the only friend Thea has left.</li>
<li><b>And a wife with a secret of her own.</b> Thea didn't come to Wrackline by accident. Three years ago, she was the last person Marin Calder ever spoke to.</li>
</ul>
<i>If something happens to me tonight, it won't be the sea.</i><br><br>
A slow-burn domestic thriller with an isolated estate, a small town full of liars, and a twist you'll want to reread from page one.<br><br>
<b>Scroll up and tap Read Now, and check your windows before you go to sleep.</b>
```

---

## 5. KDP Title Setup Checklist

- **Title:** The Guest House Key
- **Subtitle:** A Psychological Thriller
- **Series:** The Wrackline Files, Book 1
- **Author (Primary Author or Contributor):** first name `L.K.`, last name `Vale`, so it displays as **L.K. Vale**. Keep the periods and the space before Vale so it matches the cover and title page exactly.
- **Copyright holder:** HELAO2 (PVT) LTD (copyright page: `© 2026 HELAO2 (PVT) LTD. All rights reserved.`). In KDP's rights step, choose "I own the copyright and I hold the necessary publishing rights."
- **Publisher / Imprint:** HELAO2 (PVT) LTD (paperback: enter it in the Imprint field if you use your own ISBN; with a free KDP ISBN, Amazon lists the publisher as "Independently published")
- **Final cover:** Concept B, "The Keyhole Is a Lens", uploaded as `art/final/cover-FINAL-ebook.jpg`
- **Categories:** see `01-blueprint.md`
- **Age/Grade:** Adult (18+)
- **KDP Select (Kindle Unlimited):** Enroll
- **⚠️ AI Disclosure (mandatory):** In KDP's Content step, select **"Yes"** for **AI-generated text**. Select **"Yes"** for **AI-generated images** too: the covers and ornaments were designed with AI assistance, and so will any art you make from the prompts above. Amazon requires this disclosure.
