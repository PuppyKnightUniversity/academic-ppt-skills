# Audience Blind-Read Verification (`Reader Check`)

Before finalizing any key slide—especially **Method, Formula, Worked Example, Experiment, or Synthesis (`Waiting & Thinking`)** slides—verify that the projected slide itself answers the audience's toughest questions *without* relying on chat history or hidden speaker notes.

## How to Run a Blind-Read Check

1. **Isolate the Projected View**: Look ONLY at the rendered slide image (or the exact two consecutive slides if they are designed as a pair). Hide speaker notes and draft explanations.
2. **Write One Failure-Exposing Question**: Target the **single most likely point of confusion** on that slide—not a trivial recall check.
3. **Trace Evidence on the Slide**: Require the answer to cite the *exact phrase, curve, legend, table cell, or formula term* visible on the slide.
4. **Diagnose & Patch Minimally**:
   - If the blind check fails, diagnose the exact root cause:
     - *Missing referent*: Audience can't tell what “它” or a toy number (`7 / 2 / 6`) represents.
     - *Missing baseline/denominator*: Audience can't distinguish two curves or two metric ratios.
     - *Over-claimed conclusion*: Claim omits the condition under which the result holds.
     - *Illegible visual*: Legend, axis label, or red callout is too small or misaligned.
   - Patch **only** the missing cue on the slide, then re-check.
   - **Stop when clear**: Once a blind reader can answer accurately from the slide alone, do **not** keep rewriting sentences just to sound "fancier."

## Diagnostic Question Templates by Slide Type

| Slide Type | Diagnostic Blind-Read Question | What the Slide Must Make Self-Evident |
| :--- | :--- | :--- |
| **Method → Experiment Pair** | Which baselines use positive samples, which use negative samples, and which uses *only* negative samples yet approaches the full methods at $k=1$? | Experimental setup states each group's exact update rule; chart legend and $k=1$ comparison are immediately readable without guessing from acronyms. |
| **Training Dynamics / Dual Metrics** | Metric A and Metric B both measure "correctness." What is the denominator of each? If 1 of 4 rollouts on a question fails, does it count in Metric B? | Distinct denominators (e.g., per-rollout vs. per-problem) are stated clearly right beside the chart. |
| **Formula & Worked Example** | What role does each highlighted number/token play in the answer? Which specific term in the formula causes Weight/Logit A to move more than B? | Each candidate's semantic role (e.g., direct answer vs. start of an alternative valid equation) is labeled beside the example; the decisive formula term is visually boxed or annotated. |
| **Mechanism Synthesis (`Waiting & Thinking`)** | Why can penalizing a wrong answer improve accuracy when it never specifies the right answer—and under what condition would this *fail*? | The mechanism (re-allocating probability mass weighted by the model's prior) AND its boundary condition (a viable solution already has non-trivial prior probability) are both visible on the slide. |
| **Weighted / Group Method Example** | Given 4 rollouts (3 failed, 1 passed), what exact role does the passing rollout play, and are the 3 failed rollouts penalized identically? | Group-level weight vs. per-sample gradient weight are clearly separated so the audience doesn't confuse a group normalization factor with uniform sample advantage. |

> **Keep prep artifacts off the slide**: Reference answers, diagnostic notes, and paper page numbers belong in speaker notes or prep docs—only the crisp missing cue belongs on the slide itself.
