# Human-Voiced, Time-Calibrated Speaker Script Craft

A great academic talk sounds like a confident researcher calmly explaining clear ideas—never like an AI reading a compressed paper abstract.

## 1. Decouple Script Iteration from PPTX Rebuilds

- Draft and refine the speaker script in chat and a standalone markdown file first.
- Do **not** rebuild and re-sync the `.pptx` on every single-sentence tweak unless the user asks; once the script is finalized, embed all notes natively into `ppt/notesSlides/notesSlide*.xml` in one clean pass.

## 2. Ground in the Presenter's Authentic Voice & Source Report

- If the user provides a past defense deck or written technical report, inspect both:
  - Extract their **natural speaking cadence** (oral connectors like `首先/其次/最后`, `第一/第二/第三`, measured chars/min).
  - Pull exact, rigorous scientific arguments from their written report/papers (avoid inventing inaccurate oversimplifications or overly slangy colloquialisms like "拍脑袋 / 毛病").
- Adopt a **clear, relaxed, concise** delivery: trust the slide to hold secondary visual details, and speak only the 1–2 highest-signal ideas per slide in **complete, natural spoken sentences**.

## 3. Six Hard Anti-Patterns to Eliminate

| Anti-Pattern | What Goes Wrong | What to Do Instead |
| :--- | :--- | :--- |
| **1. "报菜名" (List-Reciting)** | Reciting strings of journals (`Nature/Lancet/KDD/NeurIPS`), benchmark names (`ClinicalBench / HealthBench / MedAgentBench`), or model names aloud exhausts listeners. | Summarize at trend/category level ("包括 Nature 等顶级医学期刊和计算机顶会", "面对复杂开放难题"); let the slide display specific citations/labels. |
| **2. Unexplained Math Symbols Aloud** | Dropping undefined symbols (`ΔH`, `EAUC`, `V_q`) makes listeners pause to decode instead of hearing the takeaway. | Speak the plain intuition ("边际信息增益", "熵感知上裁剪机制"); if a chart axis shows `ΔH`, label it explicitly on the slide (`信息增益 ΔH`) rather than explaining notation orally. |
| **3. Directional Figure Clutter** | Saying "如左图所示 / 右图说明 / 左上图 / 下方" sounds mechanical and fragile on stage. | Refer directly to the conceptual evidence ("在临床预测基准上", "隐空间可视化可以看到", "多维度能力对比显示"). |
| **4. Telegraphic "摘要体" Compression** | Trying to cram every detail into a word budget creates robotic 4-char fragments ("难建模高维时序，精度落后", "工具增删免重训"). | Cut secondary details instead of cutting grammar! Speak fewer points in relaxed, complete human sentences (especially on experiment slides: ~60–90 zh per slide is plenty). |
| **5. Repetitive Filler & Transitions** | Repeating "并不意味着" 4 times or stacking "之所以…是因为…因此…因此…" sounds AI-generated. | Audit transitions across the full script; vary logical connectors naturally and delete redundant slide-opening recaps when the previous slide just handed off cleanly. |
| **6. Explaining Every Sub-Chart on Pilot Slides** | Spending 60s walking through 3 pilot charts before the Challenges slide repeats yourself and kills pacing. | Flash the pilot study slide in ~15s stating the high-level empirical observations, then spend full focus unpacking the Challenges on the next slide. |

## 4. Quantitative Time Calibration

- **Baseline Pace**: Natural Chinese academic defense delivery (including breathing, slide clicks, and pointing) typically runs **`~230–245 Chinese chars/min`** (not 280–300!).
- **Calibrate to Real Rehearsal Data**: As soon as the user reads a draft aloud once and reports their actual time $T_{\text{actual}}$, compute their exact personal rate:
  $$R_{\text{live}} = \frac{N_{\text{zh}}}{T_{\text{actual}}}$$
  and re-target total word count to leave a **1.0–1.5 minute safety buffer** under the hard limit (e.g., for a 15-min hard cap, target `~3,000–3,250 zh` ≈ `13:00–13:50` live).
- **Per-Slide Pacing Budgets**:
  - Cover / TOC / Part Dividers / Closing: `4–11s` each
  - Background / Motivation / Challenges: `45–70s` each (deep, unhurried, clear)
  - Method Overview: `30–38s` each (clean stage-by-stage walkthrough)
  - Experiment Slides: `15–25s` each (crisp high-level proof only)
  - Future Plans: `25–45s` per slide (tight domain motivation + 3-step roadmap)
- **Verify Every Build**: Run a quick script asserting zero banned acronyms/symbols/directional phrases, contiguous cumulative timestamps (`MM:SS`), and uniform per-slide speaking rates (`~220–265 zh/min`).
