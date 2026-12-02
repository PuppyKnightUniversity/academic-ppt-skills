---
name: academic-ppt-craft
description: >-
  End-to-end workflow for crafting publication-grade academic and research
  presentations (PPTX) and calibrated human-voiced speaker scripts—covering
  conference oral talks, PhD qualifying exams, thesis proposals/defenses, and
  group/grant progress reviews. Enforces template-native OOXML engineering,
  anti-AI-slop academic visual design, strict citation and experiment
  abstraction hygiene, native PowerPoint visual verification, and natural
  time-calibrated speaker notes. Use when creating, redesigning, polishing, or
  writing speaker scripts for presentations showcasing your own research
  contributions. Do not use for multi-paper literature surveys or reading-group
  paper dissections (use research-survey-slides instead), casual marketing/sales
  pitch decks, pure HTML/web slide apps, or throwaway drafts.
---

# Academic PPT Craft

A reusable playbook for building clean, authoritative academic PPTX decks and natural, time-calibrated speaker scripts. Load files under `references/` on demand rather than preloading everything upfront.

## End-to-End Workflow

1. **Ground in Source Materials First**
   - Gather the user's institutional/reference `.pptx` template, source papers/reports (PDFs), existing figures, and any past defense decks (to match authentic speaking cadence and visual language).
   - Map the narrative arc before designing slides: **Background & Real-World Gap → Challenges → Method → Abstracted Evaluation → Future / Conclusion**. Confirm story structure and slide count with the user before heavy building.
2. **Build Template-Native PPTX (OOXML Patching)**
   - Patch directly onto the institutional template's native OOXML archive (`slideMaster`, `slideLayout`, `theme`, `notesMaster`) rather than generating generic blank-theme slides. See [references/ooxml-engineering.md](./references/ooxml-engineering.md).
   - Apply academic visual primitives, real paper figure crops, clean three-line tables, and balanced fullness. See [references/visual-design.md](./references/visual-design.md).
   - Enforce academic rigor: unified `[1][2]` citations, de-acronymed clear labels, ≤2 abstracted experiment slides per work, and strong domain grounding throughout. See [references/academic-rigor.md](./references/academic-rigor.md).
3. **Run Automated Structural Audit**
   - After every build, run [scripts/ooxml_audit.py](./scripts/ooxml_audit.py) to verify XML well-formedness, zero broken relationships, zero stale `[Content_Types].xml` entries, zero template residual leaks, and native notes integrity.
4. **Visually Verify via Native PowerPoint Rendering (Mandatory)**
   - Never trust blind code coordinates—CJK bold font metrics and line wraps behave differently in PowerPoint than in math estimates.
   - Export the `.pptx` to PDF via native Microsoft PowerPoint using [scripts/export_ppt_pdf.applescript](./scripts/export_ppt_pdf.applescript), then render target slides to 2× PNG with [scripts/render_pdf_slides.swift](./scripts/render_pdf_slides.swift) and inspect every new/modified slide visually.
   - Fix every orphan 1-char wrap, clipped caption, box collision, or awkward void, then re-verify.
   - Run a quick **blind-read self-check** on critical method/result slides: looking only at the projected slide (ignoring chat/notes), verify a listener can answer the single most likely point of confusion directly from the slide itself.
5. **Craft & Calibrate the Speaker Script (Decoupled Iteration)**
   - Respect deliverable boundaries and user authority: user-locked wording/figures always override generic rules; never mix raw translation, slide copy, and speaker notes; iterate on the spoken script in markdown/chat *before* rebuilding the PPTX on every wording tweak, and embed into native `ppt/notesSlides/notesSlide*.xml` once finalized.
   - Follow [references/speaker-script.md](./references/speaker-script.md): natural human voice, zero "报菜名" list-reciting, zero unexplained symbols aloud, zero directional figure clutter ("左图/右图"), and real-rehearsal pace calibration with a 1–1.5 min safety buffer under the time limit.
   - Re-run PowerPoint notes readback to confirm every slide's notes render cleanly in Presenter View.

## Reference Guide (Load Only What You Need)

| File | Open when |
| :--- | :--- |
| [references/ooxml-engineering.md](./references/ooxml-engineering.md) | Patching institutional `.pptx` templates, stripping leaks, or embedding native OOXML speaker notes |
| [references/visual-design.md](./references/visual-design.md) | Designing slide layouts, tables, callout boxes, typography, and eliminating generic "AI card" aesthetics |
| [references/academic-rigor.md](./references/academic-rigor.md) | Structuring slide narratives, standardizing `[1][2]` citations, de-acronyming, and abstracting experiment slides |
| [references/speaker-script.md](./references/speaker-script.md) | Drafting, tightening, humanizing, or time-calibrating oral defense/presentation scripts |

## Bundled Helper Scripts

| Script | Purpose |
| :--- | :--- |
| [scripts/ooxml_audit.py](./scripts/ooxml_audit.py) | Automated PPTX integrity audit (XML, rels, Content_Types, leak strings, forbidden terms, notes count) |
| [scripts/export_ppt_pdf.applescript](./scripts/export_ppt_pdf.applescript) | Native macOS Microsoft PowerPoint PDF export + optional slide speaker-note readback |
| [scripts/render_pdf_slides.swift](./scripts/render_pdf_slides.swift) | Zero-dependency macOS `PDFKit` + `AppKit` 2× PNG renderer for visual slide inspection |
