# Research Survey Pedagogy & Writing Patterns

Concrete before-and-after craft patterns distilled from real PhD group-meeting slide revisions. Study *why* each revision works, then write fresh copy from the new paper's actual arguments (never copy-paste templates by swapping method names).

## 1. Takeaway Framing: Context Before Question

- **Don't create false binary hooks**:
  - *Weak*: “推理表现的提升，来自奖励答对，还是惩罚答错？” (forces an A-or-B framing when the paper studies how each signal independently affects behavior).
  - *Strong*: First establish the baseline fact (“RLVR 训练同时包含正样本强化和负样本强化两类信号”), then ask the true research question (“这两种学习方式会如何改变模型行为，又如何影响泛化性？”), then state how the authors isolate them and what each yields.
- **Lift the research question one level above the motivating example**:
  - *Weak*: Opening a Takeaway with “一条失败的公开测试就能证明程序有错” makes listeners think the paper is about software testing.
  - *Strong*: State the general phenomenon in the Takeaway (“很多场景下很难判定一条轨迹一定正确，却很容易判定它一定出错——能否只用可靠的负样本更新？”), and put the concrete unit-test example on the next Motivation slide.
- **Let the Takeaway's "Method" directly answer its "Question"**:
  - Clearly define how each category of sample is handled (e.g., “对查出有错的回答降低生成概率；对通过检查的回答视为无标签样本，不作为正确示范”). Leave detailed weighting formulas and edge cases for the Method slides.

## 2. Mechanism First, Concrete Example Second

- **Explain the process before pointing at a toy problem**:
  - *Weak*: “模型对同一道苹果题采样了 4 条回答：前两条算出 4 个苹果……” (listeners don't yet know why 4 rollouts were sampled or what the split demonstrates).
  - *Strong*: “在组采样过程中，LLM 对同一题多次采样，产生 reward 为 1 的正确 rollouts 和 reward 为 0 的错误 rollouts。” Now the 4 rollouts in the figure immediately make sense.
- **Body text = general class of task; figure short-note = specific instance in this chart**:
  - Put the general principle in body text (“代码生成中只要一个单元测试失败即可判错，但通过全部测试仍不能证明正确”), and float a tiny red callout directly on the code figure (`把 < 写成了 ≤`).
  - *Mask-the-figure test*: Cover the figure—can a listener still tell from the body text why this task has one-sided verification? Uncover the figure—does the red annotation instantly locate the concrete bug?

## 3. Smooth Method → Experiment Handoff

- Put a focused transition question at the bottom of the Method slide *only after* the audience understands what changed (“那么，这两种信号各自扮演什么角色、如何影响模型行为？”).
- Start the next slide directly with **how each group is trained and compared**—use concrete actions (“只用正确回答更新 / 只用错误回答更新 / 同时使用正确和错误回答更新”), never vague filler like “综合利用两类反馈”.
- State the surprising contrast in one crisp sentence (“只用错误回答训练，Pass@k 整体优于 Base model，Pass@1 也接近同时用两类回答的方法”).
- Separate **what happened** (effectiveness slide) from **why it happened** (dynamics/gradient slides).

## 4. Metric & Denominator Hygiene

- Whenever two curves or metrics look similar at a glance, **explicitly state their denominators side by side** and preserve crisp plain distinctions once clear (e.g., “前者统计的是回答，后者统计的是题目”—never replace a crystal-clear sentence with vague academic padding like “二者从不同维度刻画训练表现”).
- Do not over-claim proxy metrics: if large-$k$ `Pass@k` is confounded by base accuracy, do not present it as a direct measurement of diversity without accompanying entropy or mechanism evidence.

## 5. Formulas & Worked Examples

- **Clarify every mathematical object upfront**: State *at which generation step* and *with respect to which variable* the derivative is taken, and whether you are showing the gradient or the actual update direction (`-∇`).
- **Side-by-side comparison**: Place two methods' formulas left and right; highlight *which exact term* controls the difference, and attach short callouts directly to the numerator and denominator (e.g., “分子是当前概率，分母是固定参考概率；‘罚得轻’指梯度权重变小”).
- **Define every number in a worked example**:
  - *Failure mode*: “强化『7』时压低『2』；压低『6』时『7』和『2』都会上升” → Audience asks: *“7、2、6 分别代表什么？！”*
  - *Fix*: Explicitly define each candidate right beside the figure (“直接报总价：7 美元对，6 美元错；先列式：2×2+1×3=7，框出的 2 是另一条正确算式的开头”). When listeners are confused by an example, explain the **roles of objects**, don't re-read the formula.
- **One-Variable Toy Continuity**: Across consecutive steps or related papers, reuse the *exact same* toy numbers and change **only one variable** (e.g., fix reference probability at 9% and vary current probability from 9% to 1%, or keep a 4%-probability token fixed and add the new condition “now we know the full trajectory answered correctly”). Never conflate a teaching number with a paper threshold.
- **Attribute rules accurately**: Don't attribute sampling-rule behavior (e.g., “no negative update when zero rollouts fail”) to the gradient formula itself.

## 6. Waiting & Thinking (Mechanism Synthesis)

A true synthesis slide must step **one level above the data**:
- Ask: *(a) What information did the training signal actually convey to the model? (b) Under what exact conditions does this explain the observed gains? (c) What core trade-off is being negotiated?*
- **Keep qualifiers intact**: Never delete “当备选中已有可行解法时” or turn “可能提高” into an unconditional guarantee just to sound punchier.
- **Quality test**: If your synthesis sentence just repeats model names, datasets, and scores—or could be copy-pasted unchanged onto a different paper—rewrite it.
- End with the **specific unresolved condition** that motivates the next paper in the survey.
