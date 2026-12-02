---
name: research-survey-slides
description: >-
  Workflow for synthesizing single or multiple research papers into a systematic
  academic literature report and group-meeting slide deck (e.g., weekly PhD
  reading groups, topic deep-dives, multi-paper thematic series). Covers
  extracting research questions from source papers, threading multiple papers by
  condition shifts rather than fake inheritance, teaching formulas and worked
  examples clearly, designing original-figure evidence layouts, writing
  mechanism-level Waiting & Thinking syntheses, and running audience blind-read
  checks. Use when surveying, dissecting, or chaining existing papers into a
  systematic research report deck. Do not use for presenting your own research
  contributions in defenses, qualifying exams, or conference oral talks (use
  academic-ppt-craft instead).
---

# Research Survey & Multi-Paper Synthesis Slides

A systematic workflow for turning one or more papers into a deep, audience-friendly research report deck (such as weekly PhD group meetings or topic surveys). Load files under `references/` on demand rather than preloading everything upfront.

## Core Principles & Boundaries

1. **Survey Focus vs. Own-Contribution Defense**
   - Use this skill when the goal is to **dissect existing papers and synthesize a topic systematically** (e.g., chaining 3–5 papers around a shared mechanism or research question).
   - If the user is presenting **their own completed work / defense / qualifying exam**, use `academic-ppt-craft` instead (you may still borrow this skill's literature-comparison and blind-read techniques for a Related Work section).
2. **User Authority & Deliverable Separation**
   - **User-locked content always wins**: wording, emphasis, retained/deleted figures, and approved slides confirmed by the user override every general guideline below.
   - **Respect the requested deliverable stage**: if the user asks for translation first, deliver faithful translation only; if they ask for an outline first, output a slide-by-slide outline; build slides only when asked for the deck. Never blend raw translation, on-screen slide copy, and speaker notes into one undifferentiated text.
   - Separate one-off slide edits from reusable rules when iterating slide by slide.

## End-to-End Workflow

### Step 1: Thread the Research Story (Multi-Paper Synthesis)
- Read each paper's **Introduction** and key section opening paragraphs, recording four things:
  1. **What prior understanding left unresolved**
  2. **Why this question is worth asking**
  3. **How the authors isolate or distinguish competing explanations**
  4. **What concrete evidence answers the question**
- When chaining multiple papers into a systematic report, explicitly map **what question Paper $k$ leaves open → what condition/assumption Paper $k+1$ changes** (or state openly when it adds a complementary angle—**never fabricate fake algorithmic inheritance**). See [references/multi-paper-arc.md](./references/multi-paper-arc.md).
- For text-only outlines, structure each planned slide around: **Proposed Title | Research Question Carried | Original Figure or Worked Example (where to point) | Core Takeaway** (as prep notes, not literal labels printed on slides). Pure transitions do not need a forced figure.

### Step 2: Expand Each Paper with Rigorous Pedagogy
- Open every paper chapter with a structured **Takeaway** (`问题 → 方法 → 结果`), framed from the problem's background rather than a false binary rhetorical hook.
- Follow the per-slide craft playbook in [references/pedagogy-and-copy.md](./references/pedagogy-and-copy.md):
  - **Method → Experiment handoff**: State the training/inference mechanism first, then the worked example; optionally pose the resulting question at the bottom of the method slide, and start the next slide directly with the experimental comparison (do not re-ask the question).
  - **Formulas & Worked Examples**: State *where* and *with respect to what* derivatives are taken (gradient vs. update direction), point to the exact term causing the difference, and define the role of every number/candidate in the worked example. Reuse the same toy example across related papers while varying only one new condition.
  - **Experiments & Original Figures**: State what competing explanations the comparison distinguishes; keep original paper legends, axes, and headers; crop cleanly without stray `"表 1" / "式 (7)"` labels; highlight specific curves/cells with thin red boxes or arrows.
  - **Waiting & Thinking (Mechanism Synthesis)**: Rise one level above metrics—*What did the signal tell the model? Under what conditions does it hold? What fundamental trade-off is balanced?* Derive the next paper's question directly from an unresolved condition.

### Step 3: Build on Native Template & Verify Visually
- Reuse the active `.pptx` template's native visual objects (headers, typography, Takeaway frames, italic `Q: …?` prompts, blue insight boxes, yellow banners, dashed note boxes). See [references/visual-and-layout.md](./references/visual-and-layout.md).
- For OOXML patching, automated structural checks, native PowerPoint PDF export, and 2× PNG rendering, reuse the engineering pipeline and scripts bundled in `academic-ppt-craft` (`ooxml_audit.py`, `export_ppt_pdf.applescript`, `render_pdf_slides.swift`).

### Step 4: Pre-Finalization 3-Point Gate
1. **Spoken Continuity**: Read the previous slide's closing sentence → current slide's title → opening sentence aloud in sequence. Delete repeated conclusions; keep necessary subjects, actions, and comparison targets. Enforce uniform terminology across slide copy, self-drawn annotations, and speaker notes.
2. **Audience Blind-Read Test**: Run the diagnostic check in [references/reader-check.md](./references/reader-check.md) on every key slide—hiding chat history and speaker notes, verify a blind listener can answer a misunderstanding-exposing question directly from the projected slide. Distinguish direct chart observations, authors' interpretations, and unproven inferences; keep qualifiers (`当……时`, `可能`) attached to conclusions.
3. **Projection Legibility**: Inspect rendered slides at projection size—no split technical terms, no orphan 1-char/punctuation wraps, no clipped legends or stray paper index numbers. Trim secondary detail before splitting slides.

## Reference Guide (Load Only What You Need)

| File | Open when |
| :--- | :--- |
| [references/multi-paper-arc.md](./references/multi-paper-arc.md) | Designing a multi-paper survey outline, chaining 3–6 papers into one systematic report, or structuring per-paper arcs |
| [references/pedagogy-and-copy.md](./references/pedagogy-and-copy.md) | Writing Takeaways, method/formula slides, worked examples, metric explanations, or Waiting & Thinking syntheses |
| [references/reader-check.md](./references/reader-check.md) | Running blind-read comprehension checks on key method, formula, experiment, or synthesis slides |
| [references/visual-and-layout.md](./references/visual-and-layout.md) | Applying group-meeting visual grammar (Takeaway boxes, `Q:` prompts, red callouts, whitespace diagnosis) and template reuse |
