# Group-Meeting Visual Grammar & Layout Diagnosis

When building research-survey / PhD group-meeting decks, preserve the active lab/institutional template's native design language rather than inventing mismatched styles.

## 1. Reuse Native Template Objects by Functional Role

Inspect the user's reference `.pptx` template first and map each functional slide type to its native components (copying fonts, colors, padding, and grouping faithfully):

| Slide Function | Visual Grammar | Practical Guidelines |
| :--- | :--- | :--- |
| **Paper Cover + Takeaway** | Top: original paper title/author header crop. Bottom: light-gray rounded container + bold accent `Takeaway` badge + 3 concise blocks (`问题 / 方法 / 结果`). | Keep Takeaway scannable at projection distance; do not cram detailed formulas here. |
| **Single-Finding Big Plot** | Full original paper figure + crisp thin red focus boxes (no fill) + short inline callouts + highlight takeaway banner. | Keep original axes, legends, and headers intact; strip paper indices like `Figure 3` / `表 1` / `式 (7)` from crop edges. |
| **Multi-Finding Figure / Table** | Left: complete original figure or table. Right: 2–3 structured takeaways with thin red boxes or small arrows pointing to the exact curves, regions, or cells. | Add a small dashed note box *only* if a technical condition is strictly required to read the plot; otherwise leave clean space. |
| **Three Sub-Figures** | Horizontal strip left-to-right with concise interpretations aligned directly beneath each sub-figure; red arrows point strictly to the discussed segment. | Prioritize readable sub-figure aspect ratio; shrink or trim prose before crushing charts. |
| **On-Slide Question (`Q:`) vs. Insight Box** | Reserve **left-aligned, borderless italic `Q: ……？`** for regular analytical questions that orient the reader toward a comparison; reserve **soft blue boxes** for distilled conclusions/insights (and yellow transition strips only when explicitly used for Method → Experiment handoffs). | Consistent visual semantics let listeners tell at a glance whether a line is a question, an observation, or an insight. |
| **Formula Comparison** | Two methods placed strictly side-by-side (`Left` vs. `Right`) with matching term highlights and direct pointer arrows tying numerator/denominator terms to plain-language labels. | Never stack a giant equation on top and an unlinked paragraph underneath—attach annotations directly to the terms they explain. |

## 2. Diagnosing Empty-Looking Slides (Without Padding)

When a slide feels visually empty, **never** pad it by repeating the same conclusion twice or adding decorative AI icons. Instead, ask: **what two objects does the listener need to compare side-by-side?**

- **Disconnected Formula & Explanation**: Space often looks awkward when a formula floats above a separate explanation block. Pull short annotations directly onto the formula with matching boxes/arrows pointing to the exact terms.
- **Worked-Example Contrast**: Place the baseline state and the single-variable changed state side by side, holding every other condition constant so the audience visually sees the causal shift.
- **Clean Contrast Needs No Filler**: If an original figure and concise takeaways already let the audience compare cleanly, leave healthy breathing room.

## 3. Shared Engineering & Visual Verification Pipeline

When assembling editable `.pptx` decks for a research survey, follow the exact OOXML engineering and visual verification workflow from the sibling `academic-ppt-craft` skill:
- Patch directly onto the native template archive (`../../academic-ppt-craft/references/ooxml-engineering.md`).
- Run `../../academic-ppt-craft/scripts/ooxml_audit.py` to verify XML, rels, `Content_Types`, and zero residual template leaks.
- Export PDF via native Microsoft PowerPoint (`../../academic-ppt-craft/scripts/export_ppt_pdf.applescript`) and render 2× PNGs (`../../academic-ppt-craft/scripts/render_pdf_slides.swift`) to inspect every key slide at projection scale (checking legends, red boxes, arrows, terminology consistency, and zero orphan 1-char wraps).
