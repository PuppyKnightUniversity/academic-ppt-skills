# Template-Native OOXML Engineering

## Why Patch Directly onto an Institutional `.pptx` Template

Rebuilding an academic deck from scratch with default `python-pptx` themes loses institutional branding (slide masters, subtle background textures, header/footer typography, section progress rails, logos, and native `notesMaster`). Instead, treat the user's institutional `.pptx` archive as a clean base:

1. **Preserve Core Template Parts**: Keep `ppt/slideMasters/`, `ppt/slideLayouts/`, `ppt/theme/`, `ppt/notesMasters/`, and only the media files actually referenced by those masters/layouts or explicitly cloned cover/divider/closing slides.
2. **Strip All Stale Content**: Exclude the template's old `ppt/slides/`, `ppt/notesSlides/`, `ppt/tags/`, unused `ppt/media/`, and `ppt/changesInfos/` when repacking the output ZIP.
3. **Clean Residual Template Leaks**: Always scrub institution sub-units, previous authors' names, old dates, or placeholder footer strings from any cloned cover/divider/closing XML and master/layout XML.
4. **Rebuild Structural Manifests Cleanly**:
   - Regenerate `ppt/presentation.xml` (`<p:sldIdLst>`) and `ppt/_rels/presentation.xml.rels` so every slide ID and `rId` is contiguous and valid.
   - Regenerate `[Content_Types].xml` overrides to match the exact set of emitted slides (`slide1..N.xml`), notes slides (`notesSlide1..N.xml`), and image extensions (`.png`, `.jpg`, etc.)—never leave stale overrides pointing to deleted slides.
   - Update `docProps/app.xml` `<Slides>` and `<Notes>` counts to match `N`.

## Embedding Native PowerPoint Speaker Notes

Speaker notes belong in native OOXML `ppt/notesSlides/notesSlide{i}.xml` so they display properly in PowerPoint Presenter View and print layouts:

1. **Create `ppt/notesSlides/notesSlide{i}.xml`**:
   - Reuse standard placeholder shapes: `sldImg` (slide thumbnail), `body idx="1"` (notes text frame), and `sldNum idx="10"` (page number field).
   - Start each slide's notes with a clean timing header paragraph, e.g., `【建议时长：45秒｜累计：03:20】`, followed by one `<a:p>` per spoken paragraph (`lang="zh-CN" altLang="en-US"`).
   - XML-escape `&`, `<`, `>`, and `"` in all text runs.
2. **Create `ppt/notesSlides/_rels/notesSlide{i}.xml.rels`**:
   - `rId1` → `../notesMasters/notesMaster1.xml` (`relationships/notesMaster`)
   - `rId2` → `../slides/slide{i}.xml` (`relationships/slide`)
3. **Attach Back-Link in Each Slide's `_rels`**:
   - Strip any stale `/notesSlide` relationship from `ppt/slides/_rels/slide{i}.xml.rels` and append a fresh relationship pointing to `../notesSlides/notesSlide{i}.xml`.
4. **Register in `[Content_Types].xml`**:
   - Add `<Override PartName="/ppt/notesSlides/notesSlide{i}.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.notesSlide+xml"/>` for each slide.

## Media Extraction & Aspect-Ratio Safety

- Extract real figures at high resolution (2×–3×) from source papers/PDFs or copy embedded media directly from source `.pptx` archives.
- Always compute target picture placement using the image's **true pixel aspect ratio** (fit-inside bounding box with `align_x` / `align_y`)—never stretch or distort charts, logos, or diagrams.
- When cropping figures from multi-panel papers, verify cleanly trimmed margins with no stray figure captions or clipped axis labels.

## Automated Verification Command

Run the bundled auditor after every build:

```bash
python3 scripts/ooxml_audit.py /path/to/deck.pptx \
  --forbid-leak "旧实验室名称" "旧作者名" \
  --expect-slides 29 \
  --expect-notes
```

Then verify live PowerPoint compatibility (export PDF + read back sample notes) using `scripts/export_ppt_pdf.applescript`.

> **AppleScript Pitfall on macOS PowerPoint**: Avoid using `out` as a variable name (reserved keyword) or `min of {a, b}` (unsupported in PowerPoint's dictionary); use plain names like `resTxt`.
