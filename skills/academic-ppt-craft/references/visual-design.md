# Anti-AI-Slop Academic Visual Design

Academic defense and conference audiences immediately spot—and distrust—generic "AI-generated" slide aesthetics (pastel rounded pills, neon gradients, heavy drop shadows, floating tiny cards in a sea of whitespace). Aim for crisp, understated, publication-grade authority.

## Core Visual Primitives

1. **Color Discipline (Max 2 Accents + Neutrals)**
   - Match the institutional template's primary accent (e.g., deep crimson `#8B0012` or deep navy `#002060`) for section titles, key phrases, and critical numbers.
   - Pair with crisp neutrals: near-black text (`#000000` / `#222222`), muted gray citations (`#595959` / `#666666`), light gray header/card fills (`#EBEBEB` / `#F6F6F6`), and white canvas containers.
   - **Never** use hot-pink/salmon rounded badges, rainbow category pills, or gaudy gradient fills.
2. **Authentic Academic Callout Boxes**
   - **Top Takeaway Banner**: Full-width thin-bordered rectangle (`1.5pt` steel-navy or dark line, transparent or subtle fill) directly below the slide title, stating the slide's single thesis in bold (`17–18.5pt`) with 2–3 highlighted key phrases. *Skip top banners on experiment slides if they compete with dense tables/plots.*
   - **Stage / Conclusion Blocks**: Use crisp straight rectangles with light gray fill (`#EBEBEB` + `1.5–1.75pt` black border) or **borderless soft sky-blue highlights** (`#B4D8FF` at ~74% opacity with `#002060` bold navy text), paired with white dashed-border containers (`dash="dash"`, `#444444` `1.25pt`).
   - **Bottom Anchoring Bar**: On slides with an upper visual + right-hand summary cards, add a full-width crimson-bordered white takeaway bar at the bottom to anchor the layout and eliminate awkward lower voids.
3. **Academic Three-Line Tables**
   - Use native OOXML tables (not screenshot tables when clean re-typesetting improves readability): bold `1.5pt` top/bottom horizontal borders, `0.75pt` inner row dividers, **zero vertical lines**, light gray header shading, and bold accent color strictly for the best/highlighted metrics.
4. **Borderless Real Figures, Maximized**
   - Place cropped paper plots and architecture diagrams **borderless directly on the slide canvas**—avoid wrapping clean white-background figures inside redundant gray boxes.
   - Maximize figure width/height first, then allocate concise, high-signal text around them.

## Typography & Fullness Rules

- **Readable Room-Scale Fonts**:
  - Top takeaway banner: `17.5–18.5pt` bold
  - Body bullets & summary cards: `16.5–18.5pt` (never shrink body prose to `11–12pt` just to cram more words)
  - Table cells: `11.5–13pt`
  - Bottom academic citation footer: `7.8–8.5pt` muted gray
- **Zero Orphan Wraps**: Watch closely for single-character CJK orphan wraps (a lone `"。"` or 1–2 chars dangling on a new line) and tighten wording by 2–4 chars or nudge font size by `0.4–0.6pt` so every block ends cleanly.
- **No Empty Oceans**: Avoid layouts where the bottom 25–30% of the slide is blank white space. Either enlarge the primary figure, switch to a clean 2-band horizontal split, or add a structured takeaway bar.

## Mandatory Visual Inspection Checklist

After exporting via PowerPoint (`scripts/export_ppt_pdf.applescript`) and rendering PNGs (`scripts/render_pdf_slides.swift`), inspect EVERY modified slide for:
- [ ] Single-line titles & headers (no unintended 2-line wrap in card headers or table cells)
- [ ] Zero text clipping or overlap with dashed dividers, footers, or slide numbers
- [ ] Balanced whitespace (no empty oceans, no cramped collisions)
- [ ] Crisp figure legibility (axis labels and legends readable at slide scale)
- [ ] Exact visual consistency across sibling slides (e.g., all challenge slides or experiment slides share one unified visual grammar)
