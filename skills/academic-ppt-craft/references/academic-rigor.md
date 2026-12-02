# Academic Content Rigor & Narrative Hygiene

## 1. Story Structure Before Slide Design

A strong research presentation (especially qualifying exams, defenses, and multi-work talks) succeeds or fails on **logical momentum**:

- **Problem-First Weighting**: Spend the majority of your narrative capital (~55–65% of talk time) on **Background, Real-World Gap, Limitations of Prior Work, and Concrete Challenges** so the audience genuinely cares before seeing your method.
- **Empirical Observation → Challenges → Method**:
  - When a work includes a pilot study or empirical observations, place the **Pilot Study BEFORE the Challenges** (briefly flash the empirical evidence in ~15–20s → unpack the distilled Challenges in full clarity → immediately answer them with the Method).
  - Putting a detailed pilot study *between* Challenges and Method breaks momentum and forces you to repeat the same points twice.
- **Domain Grounding Across ALL Sections (Especially Future Plans)**:
  - Never let future research plans drift into generic ML methodology ("we use vector steering / tool prototypes").
  - Explicitly state (a) why the **target domain** demands this capability, (b) how it builds directly on the capabilities established by your prior works, and (c) what domain-specific evaluation closes the thesis loop.

## 2. Citation Standardization (100% Uniformity)

Nothing looks sloppier in an academic deck than mixing `(Smith et al., 2024)`, `ICML'25`, and `[1]` across different slides.

- **Single Convention Everywhere**: Use numbered bracket markers `[1]`, `[2]` in-text on EVERY citing slide.
- **Per-Slide Footer Strip**: Place a quiet, aligned muted-gray footer (`~8pt`) at the bottom of each citing slide listing every cited paper in exact format:
  `[1] Exact Paper Title, Venue Year.   [2] Exact Paper Title, Venue Year.`
- **Verify Verbatim**: Always confirm exact paper titles and conference/journal venues directly from the source PDFs or authoritative search—never rely on memory or abbreviated nicknames.
- **Venue Mentions for Your Own Works**: Show publication/submission status (e.g., `AAAI 2026 Oral` / `ICLR 2027 Under Review`) cleanly once on that work's divider slide, without spamming it on every content slide.

## 3. De-Acronyming & Audience-First Naming

- **Avoid Internal Method Nicknames**: Unless a method name is already famous in the field, avoid plastering custom paper acronyms across headers, tables, and body prose. Replace them with **self-explanatory descriptive phrases** (e.g., "动态病例图搜索" / "专家引导强化学习" / "本文方法"). Retain original paper acronyms only inside unedited screenshot legends.
- **Translate Jargon into Domain-Intuitive Terms**: Beware literal English-to-Chinese translations that baffle listeners (e.g., translating *Cohort Awareness* literally as "群体意识" sounds sociological; use "相似患者群体建模" instead).
- **Avoid Over-Claiming or Mischaracterizing Benchmarks**: State precisely why existing benchmarks fail (e.g., "简单选择题与问答同真实环境脱轨") without inventing inaccurate assumptions.

## 4. Abstracted Experiment Slides (≤2 Slides per Work)

Resist the temptation to dump 4 slides of tables and recite decimals:

- **Cap at 2 Slides per Work**:
  - **Slide A (Effectiveness & Ablation)**: Main comparison table/chart + Ablation study, explicitly mapped 1-to-1 to the Challenges stated earlier.
  - **Slide B (Mechanism Validation & Generalization)**: Intuitive visualizations (latent separation, radar comparisons, perturbation robustness, cross-domain/cross-institution transfer).
- **Conclusion-First Bullets**: State *what the result proves* ("跨基座稳定提升、三项设计缺一不可", "学到的是可迁移语义推理而非死记位置") rather than writing paragraphs reciting `81.29% vs 69.99%`.
- **Keep Slide & Script 100% Aligned**: Whenever a wording correction is made to a core claim in the speaker script (e.g., changing a concept name or benchmark critique), check the corresponding slide text immediately so the slide and spoken narration never contradict each other.
