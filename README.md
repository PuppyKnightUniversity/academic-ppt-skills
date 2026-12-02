<div align="center">

<img src="assets/banner.svg" alt="Academic PPT Skills Banner" width="100%" />

<br />

[![Skills](https://img.shields.io/badge/Agent%20Skills-2%20Complementary%20Playbooks-E11D48?style=for-the-badge)](skills/)
[![Compatible](https://img.shields.io/badge/Works%20With-Antigravity%20%7C%20Claude%20Code%20%7C%20Codex%20%7C%20Cursor-2563EB?style=for-the-badge)](#-一键安装)
[![Format](https://img.shields.io/badge/Standard-SKILL.md%20Progressive%20Disclosure-059669?style=for-the-badge)](#-架构与目录树)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)

<p>
  <strong>两套经过真实顶会答辩、博士资格考试与每周博士组会反复打磨的学术 PPT Agent Skills。</strong><br />
  告别 AI 廉价模板感、告别盲写排版错位、告别照稿“报菜名”，让 AI 真正交付<strong>可直接上台投影的学术汇报与人话讲稿</strong>。
</p>

<p>
  <a href="#-实拍对比案例修改前-vs-修改后">实拍对比</a> ·
  <a href="#-为什么需要这套技能">痛点对比</a> ·
  <a href="#-一键安装">一键安装</a> ·
  <a href="#-两套技能清晰分工">双技能分工</a> ·
  <a href="#-端到端闭环工作流">工作流</a> ·
  <a href="#-内置工程验证工具链">验证脚本</a> ·
  <a href="#-开箱示例提示词">示例 Prompt</a>
</p>

</div>

---

## 🎯 为什么需要这套技能？

普通大模型生成的 PPT 往往一眼就能看出“AI 味”，上台答辩或组会汇报几乎不可用。这套技能沉淀了数十轮真实学术汇报迭代的工程与表达规范，精准消灭学术 PPT 的五大顽疾：

| 常见 AI 生成 PPT 顽疾 | ✨ Academic PPT Skills 的工程级解法 |
| :--- | :--- |
| **廉价“AI 卡片感”**：默认空白模板、粉红圆角胶囊、花哨渐变、满屏漂浮小框 | **机构原模板 OOXML 无损修补**，严格复用母版/主题/导览栏；克制双色、平直学术蓝块、原生三线表与无框高清原图 |
| **盲写坐标频频翻车**：文字折出孤字、表头换行挤压、图注与页码打架 | **macOS 原生 PowerPoint 导出 PDF + 2× Retina PNG 视觉闭环核查**，改完即看真实投影效果 |
| **学术规范漏洞百出**：引用格式混用、内部缩写满屏、实验堆 4 页小数流水账 | 全套统一 **`[1][2]` 原文核验引用**、去内部缩写、**每项工作 ≤2 页结论先行实验**、零模板残留自动审计 |
| **多篇论文调研成“报流水账”**：硬编算法继承关系、公式算例听众一头雾水 | **按条件变化串联多篇论文**、单变量控制算例教学、正文讲通则+图内红注讲特例、**听众盲读核查法（Reader Check）** |
| **讲稿像机器人念摘要**：疯狂“报菜名”、口播未定义符号 `ΔH` 和“左图右图”、严重超时 | **先顺稿再原生写入 `notesSlide*.xml`**；零报菜名、零方位词、零电报句，按**真实试讲语速校准**并留足 1–1.5 分钟缓冲 |

---

## 🎬 实拍对比案例：修改前 vs. 修改后

### `academic-ppt-craft` · 真实博士资格考试 PPT 迭代实拍（v1 AI 初版 → 终版）

以下三组均取自**真实博士资格考试汇报 PPT 的迭代历程**（已仅保留公开基准与文献综述页），经由原生 OOXML 修补 + [`ooxml_audit.py`](skills/academic-ppt-craft/scripts/ooxml_audit.py) + **macOS 原生 Microsoft PowerPoint**（[`export_ppt_pdf.applescript`](skills/academic-ppt-craft/scripts/export_ppt_pdf.applescript) + [`render_pdf_slides.swift`](skills/academic-ppt-craft/scripts/render_pdf_slides.swift)）逐页视觉闭环打磨：

#### 案例 1：空洞圆角卡片 & 孤字折行 → 机构原母版 + 3 篇顶刊实证原图

<img src="assets/case_01_real_challenges.png" alt="Real Case 1: Empty rounded cards to institutional template with top-venue figures" width="100%" />

**🎙️ 同页演讲者备注（PowerPoint 原生 Presenter View）修改前后对比：**

<table>
  <thead>
    <tr>
      <th width="46%">❌ 修改前（普通 AI 讲稿：报菜名 + 方位词 + 生硬念基准名）</th>
      <th width="54%">✅ 修改后（本技能原生写入 <code>notesSlide</code> · 实测 60 秒人话口播）</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>“如左图 ClinicalBench 所示，大模型 F1 只有 5%–36%，传统模型 64%–71%；如中图 HealthBench Hard 所示，o3 只有 0.32，GPT-4o 只有 0.00，这并不意味着大模型具备推理能力；如右图 MedAgentBench 所示，Easy 1 步、Medium 2 步、Hard ≥3 步降到 18%–33%……”</td>
      <td>“这后三个环节对应着三层递进挑战。第一，患者状态理解不足。大模型基于自然语言预训练，归纳偏置与高维时序的电子病历存在差异，难以充分建模病情变化。在临床预测基准上，大模型直接预测大幅落后于传统专业模型。第二，专业推理策略学习与持续演化不足。面对复杂开放的临床难题，前沿模型得分依然很低。第三，长程工具调用不足。多步依赖下一步出错就会影响后续求解，当任务达到三步及以上时，工具调用成功率会从 87% 以上骤降到 18% 到 33%。”</td>
    </tr>
  </tbody>
</table>

#### 案例 2：盲写坐标文字压盖穿框 → PowerPoint 视觉闭环精修 + 统一 `[1]–[6]` 矩阵

<img src="assets/case_02_real_overlap_fix.png" alt="Real Case 2: Text overlap and box overflow fixed via native PowerPoint visual loop" width="100%" />

#### 案例 3：油腻 AI 漫画 & 散乱圆角框 → 学术扁平矢量插图 + 迭代闭环流程

<img src="assets/case_03_real_motivation.png" alt="Real Case 3: Generic AI comic replaced with flat academic vector clinical loop" width="100%" />

---

### `research-survey-slides` · 博士组会论文串讲实拍范例（DeepSeekMath / GRPO）

<img src="assets/case_04_survey_grpo.png" alt="Case 4: research-survey-slides Before vs After (DeepSeekMath GRPO)" width="100%" />

---

## ⚡ 一键安装

支持 **Antigravity**、**Claude Code**、**Codex**、**Cursor** 及任何遵循 `SKILL.md` 规范的 AI 编程/办公 Agent。

### 方式一：单行命令一键安装（推荐）

自动检测本机已安装的 Agent 目录（默认安装到 Antigravity 全局技能目录 `~/.gemini/config/skills/`）：

```bash
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash
```

指定目标 Agent 或仅安装到当前项目：

```bash
# 仅安装到 Antigravity 全局 (~/.gemini/config/skills/)
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --antigravity

# 安装到 Claude Code 全局 (~/.claude/skills/)
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --claude

# 安装到 Codex 全局 (~/.codex/skills/)
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --codex

# 仅安装到当前工作区 (./.agents/skills/)
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --project

# 一次性同步到本机全部 Agent 目录
curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --all
```

### 方式二：使用 `npx skills` CLI 安装

```bash
npx skills add PuppyKnightUniversity/academic-ppt-skills
```

### 方式三：作为 Antigravity Plugin 整体克隆安装

仓库根目录已内置标准 [`plugin.json`](plugin.json)，可直接作为独立插件启用或一键开关：

```bash
git clone https://github.com/PuppyKnightUniversity/academic-ppt-skills.git ~/.gemini/config/plugins/academic-ppt-skills
```

---

## 🧭 两套技能清晰分工

汇报**“自己的研究贡献”**与梳理**“他人的系列论文”**是截然不同的叙事逻辑。本仓库将二者拆分为边界清晰、按需自动触发的互补双技能，同时共享底层 OOXML 与 PowerPoint 视觉验证工具链：

<table>
  <thead>
    <tr>
      <th width="24%">技能名称</th>
      <th width="28%">自动触发场景</th>
      <th width="48%">核心能力与内置规范</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><code>academic-ppt-craft</code></strong><br /><sub>个人研究成果汇报与答辩</sub></td>
      <td>
        • 博士资格考试 / 开题 / 毕业答辩<br />
        • 顶会 Oral / Spotlight 报告<br />
        • 课题进展 / 基金项目评审
      </td>
      <td>
        • <strong>模板原生 OOXML 修补</strong>：保母版与主题、清模板残留、原生嵌入演讲者备注<br />
        • <strong>去 AI 味学术视觉</strong>：平直重点块、原生三线表、真图最大化、零孤字折行<br />
        • <strong>学术内容纪律</strong>：先导观察→挑战→方法顺畅链条、统一 <code>[1][2]</code> 引用、≤2 页抽象实验<br />
        • <strong>人话计时讲稿</strong>：先顺稿后写入、零报菜名/方位词/未定义符号、实测语速校准
      </td>
    </tr>
    <tr>
      <td><strong><code>research-survey-slides</code></strong><br /><sub>论文精读与多篇组会串讲</sub></td>
      <td>
        • 每周博士组会论文分享<br />
        • 多篇主题论文系统调研报告<br />
        • 单篇硬核方法与公式精读
      </td>
      <td>
        • <strong>多篇条件演进串线</strong>：按“遗留问题 → 改变条件/补充视角”组织报告，不编造假继承<br />
        • <strong>硬核教学与算例法</strong>：Takeaway 先背景后提问、机制先于例子、单变量对照算例、显式分母标注<br />
        • <strong>机制级 Waiting &amp; Thinking</strong>：跳出报分，提炼信号机制、成立边界与核心权衡<br />
        • <strong>听众盲读核查法（Reader Check）</strong>：遮住备注单页试读，用防误解题精准补缺
      </td>
    </tr>
  </tbody>
</table>

---

## 🔄 端到端闭环工作流

```mermaid
flowchart LR
    A["1. 原文与模板锚定<br/>论文PDF · 书面报告 · 机构PPTX模板"] --> B{"任务类型自动路由"}
    B -->|"本人研究答辩 / Oral"| C["academic-ppt-craft<br/>问题权重 · ≤2页抽象实验 · 统一引用"]
    B -->|"多篇论文组会调研"| D["research-survey-slides<br/>条件演进串线 · 公式算例 · Waiting & Thinking"]
    C --> E["2. 原生 OOXML 构建<br/>保母版修补 · 原图等比裁剪"]
    D --> E
    E --> F["3. 自动结构与隐私审计<br/>ooxml_audit.py"]
    F --> G["4. PowerPoint 真实渲染<br/>导出 PDF → 2× PNG 视觉核查 + 盲读测试"]
    G -->|"发现折行 / 遮挡 / 误读"| E
    G -->|"页面 spotless"| H["5. 人话计时讲稿闭环<br/>先顺稿校准语速 → 原生写入 notesSlide XML"]
```

---

## 🛠️ 内置工程验证工具链

位于 `skills/academic-ppt-craft/scripts/`，两套技能共享调用，开箱即用、零重型 Python 第三方库依赖：

1. **`ooxml_audit.py`** — 一键校验 PPTX 底层完整性与内容纪律（XML 语法、关系断链、冗余 `Content_Types`、模板残留词、演讲者备注字数与预计时长）：
   ```bash
   python3 skills/academic-ppt-craft/scripts/ooxml_audit.py deck.pptx \
     --expect-slides 29 \
     --expect-notes \
     --forbid-leak "旧实验室名" \
     --forbid-note-term "左图" "右图" "ΔH"
   ```
   ```text
   === OOXML AUDIT SUMMARY ===
   Slides:        29
   Notes slides:  29 (spoken body: 3290 zh chars, ~14.0 min @ 235 zh/min)
   XML checked:   164 files
   STATUS: ALL CHECKS PASSED!
   ```
2. **`export_ppt_pdf.applescript`** — 调用 macOS 原生 Microsoft PowerPoint 导出高保真 PDF（避免 LibreOffice 渲染中文字体走样），并支持直接回读指定页演讲者备注验证 Presenter View。
3. **`render_pdf_slides.swift`** — 零依赖调用 macOS 原生 `PDFKit + AppKit`，按页码或区间批量渲染 2× Retina PNG，供 Agent 逐页视觉核查排版细节。

---

## 📁 架构与目录树

遵循 **Progressive Disclosure（渐进式披露）** 规范：主 `SKILL.md` 保持精简，详细方法论按模块拆分到 `references/`，Agent 仅在需要时按需加载，不浪费上下文 Token。

```text
academic-ppt-skills/
├── README.md
├── LICENSE
├── plugin.json                                   # 支持 Antigravity 插件式加载
├── install.sh                                    # 跨 Agent 一键安装脚本
├── assets/
│   ├── banner.svg                                # 暗色学术风 SVG Banner
│   ├── logo.svg
│   ├── case_01_real_challenges.png               # 真实案例 1：三大挑战（空洞卡片 → 顶刊实证）
│   ├── case_02_real_overlap_fix.png              # 真实案例 2：压盖翻车 → 视觉闭环精修矩阵
│   ├── case_03_real_motivation.png               # 真实案例 3：AI 漫画 → 学术扁平矢量闭环
│   └── case_04_survey_grpo.png                   # 组会案例：DeepSeekMath / GRPO 算例教学
└── skills/
    ├── academic-ppt-craft/                       # 本人研究成果汇报 & 答辩技能
    │   ├── SKILL.md
    │   ├── references/
    │   │   ├── ooxml-engineering.md              # 模板原生 OOXML 修补与备注嵌入
    │   │   ├── visual-design.md                  # 去 AI 味视觉原语与排版美学
    │   │   ├── academic-rigor.md                 # 引用统一、去缩写、实验抽象与叙事
    │   │   └── speaker-script.md                 # 人话讲稿与真实语速校准
    │   └── scripts/
    │       ├── ooxml_audit.py                    # PPTX 自动化结构与内容审计
    │       ├── export_ppt_pdf.applescript        # PowerPoint 原生导出 PDF + 备注回读
    │       └── render_pdf_slides.swift           # 零依赖 macOS 2× PNG 渲染器
    └── research-survey-slides/                   # 单篇精读 & 多篇组会文献调研技能
        ├── SKILL.md
        └── references/
            ├── multi-paper-arc.md                # 多篇论文条件演进串讲架构
            ├── pedagogy-and-copy.md              # Takeaway、公式算例与 Waiting & Thinking 范例
            ├── reader-check.md                   # 听众盲读核查法（Reader Check）
            └── visual-and-layout.md              # 组会视觉语法与留白诊断
```

---

## 💬 开箱示例提示词

安装完成后，开启新对话直接这样提需求即可自动触发对应技能：

- **制作个人答辩 / 博资考 / 顶会 Oral PPT（触发 `academic-ppt-craft`）**
  > “这是我的学校 PPT 模板 `template.pptx`、两篇论文 PDF 和书面报告，请先给我规划一份 15 分钟博士资格考试报告的大纲。确认后再基于原模板制作 PPT，通过 PowerPoint 渲染逐页检查排版，最后帮我写一份自然口语、14 分钟左右的演讲者备注。”
- **制作多篇论文博士组会调研报告（触发 `research-survey-slides`）**
  > “请把这 4 篇关于负优势 RLVR 的论文串成一份 45 分钟的周六组会调研报告。先不要急着画 PPT，按‘遗留问题 → 条件变化’给我一份逐页大纲，重点用原图和同一组算例讲清方法差异，每篇末尾带机制级 Waiting & Thinking。”
- **精修已有 PPT 与讲稿**
  > “帮我检查这份 PPT：统一全套引用为 `[1][2]` 格式、去掉廉价圆角框、把每项工作的实验压缩到 2 页以内，并按 235 字/分钟的语速把讲稿压到 13.5 分钟，去掉所有‘左图右图’和报菜名。”

---

## 🤝 贡献与许可

欢迎提交 Issue 或 PR 补充更多学术场景的排版原语、跨平台渲染适配或讲稿范例。本项目基于 [MIT License](LICENSE) 开源，可自由分享与二次定制。
