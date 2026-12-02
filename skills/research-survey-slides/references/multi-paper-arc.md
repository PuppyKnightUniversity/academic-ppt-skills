# Structuring a Multi-Paper Systematic Research Report

When synthesizing multiple papers (e.g., 3–6 works in a 30–50 minute PhD group meeting or literature survey), the audience should walk away with a **structured conceptual map of the field**, not a disconnected pile of paper summaries.

## 1. Designing the Cross-Paper Thread

Before outlining individual slides, organize the selected papers along a **progressive chain of conditions or assumptions**:

1. **Opening Roadmap Slide**: State the overarching theme/question and assign each paper a clear role (one crisp line per paper: what condition it studies or what lens it adds).
2. **Condition-Shift Transitions (No Fake Inheritance)**:
   - Good chain example (negative-feedback RL series):
     - **Paper 1 (Full reliable verification)**: When wrong answers can be reliably identified, what does pure negative reinforcement do compared to positive reinforcement?
     - **Paper 2 (One-sided verification)**: When we can only confirm *some* answers are wrong while passing answers are uncertain, how can we train using negative samples alone?
     - **Paper 3 (Verifier-free signal)**: When constructing update signals without checking answer correctness at all, what can negative updates still achieve?
     - **Paper 4 (Boundary & synthesis)**: Under what exact conditions do these findings hold, and how do positive and negative advantages interact?
   - **Honesty Rule**: If Paper 4 complements Paper 1 rather than extending it algorithmically, say so explicitly; if Paper 1 already tested weighted combination, never introduce Paper 4 as "the first to combine positive and negative rewards."
3. **Audience Calibration**: Skip textbook introductions of algorithms the audience already knows (e.g., standard PPO/GRPO in an RL reading group) and jump directly to *where the papers diverge*. For unfamiliar domain terms, define *what role the term plays in this specific mechanism* in one phrase.

## 2. Standard Per-Paper Narrative Arc

Adapt page count to time budget and each paper's real contribution—never force every paper into a rigid 11-slide cookie cutter:

| Stage | Goal | Key Execution Pattern |
| :--- | :--- | :--- |
| **1. Paper Cover + Takeaway** | Orient the audience in 30 seconds | Top: original paper title header crop. Bottom: structured **Takeaway** (`问题` / `方法` / `结果`) anchored in background context. |
| **2. Motivation & Problem Setting** | Prove the problem actually exists | Show *why* the assumed condition occurs in real tasks (general task rule in body text; specific failure instance annotated directly on the figure). |
| **3. Prior-Method Baseline Bridge** *(only if needed)* | Clarify what the new paper actually changes | Introduce one prior method *only* if understanding the new modification requires it—never write a textbook history, and never dismiss the prior method as useless. |
| **4. Core Method / Formula + Worked Example** | Make the mechanism transparent | Explain the sampling/update mechanism first, compare formulas side-by-side (highlighting the decisive term), then walk through a concrete toy example where every number's role is explicitly defined. |
| **5. Main & Diagnostic Experiments** | Prove the claim and explain *why* | Show main effectiveness first (full original figure/table), then training dynamics or mechanism diagnostics (separate metric denominators clearly). |
| **6. Waiting & Thinking (Synthesis & Handoff)** | Extract mechanism insight & bridge to next paper | Distill the underlying signal/trade-off + boundary conditions, then pose the unresolved question that naturally launches the next paper. |
| **7. Final Report Wrap-Up** | Close the full survey cleanly | Separate **established takeaways across all papers** from **open research questions / future directions** (e.g., two clean closing sections/slides). |

## 3. Keeping Scope Tight

- **Cut non-essential branches**: If a paper has 3 analysis sections (4.1, 4.2, 4.3) and 4.1 + 4.2 already establish the mechanism needed for the survey thread, explicitly omit 4.3 instead of cramming unreadable micro-charts.
- **Move figures to where they answer a question**: Don't dump all figures onto the first experiment slide; hold a diagnostic figure until the slide that asks *"why does this work?"*.
- **Merge natural causal corollaries onto the same slide**: When an implication (e.g., "why noisy verifier scores reinforce wrong answers during RL") follows directly from the current slide's examples without needing new plots, add a compact dashed callout box on the same slide rather than spawning a redundant slide.
