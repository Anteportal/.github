<div align="center">

<img src="assets/logo.png" alt="Anteportal Labs" width="120" />

# Anteportal Labs · 门洞工坊

**From vibe coding to vibe making.**

[English](#english) · [简体中文](#chinese)

</div>

<a name="english"></a>

## Sencillo — a desktop PCB fabrication center

Sencillo takes a board from Gerber to a soldered-ready, double-sided board on your own desk, in under 30 minutes, without the design files ever leaving the machine.

It is not a miniature industrial mill. It is a re-allocation of error sources: reaction forces are closed inside the machine structure, the XY stage only locates, and the model proposes while deterministic gates decide.

## System architecture

<picture>
  <source srcset="assets/figures/fig1-system-architecture.svg" type="image/svg+xml" />
  <img src="assets/figures/fig1-system-architecture.png" alt="Sencillo system architecture: a fixed gantry closes the milling force loop, a C-frame closes the riveting force loop, and the XY stage only locates." width="100%" />
</picture>

*Figure 1 — Two closed force loops, one locating stage. Milling reaction forces close through the fixed gantry and the baseplate; riveting reaction forces close inside the C-frame. Neither loop passes through the XY rails.*

The mill and the rivet press share one XY stage and one calibrated coordinate frame. The stage transfers the board between stations; the station offset is established after assembly and refreshed on every board change.

## Why this is hard

Desktop precision manufacturing usually fails because it is treated as a scaled-down machine tool. As the work envelope shrinks, thermal drift, fixturing error and rail deflection take a larger share of the error budget. A conventional moving-gantry or cantilever machine pushes every reaction force through the rails, so accuracy is locked to rail grade and cost grows faster than the envelope shrinks.

Sencillo starts from a different answer: **decouple the force paths.** A fixed gantry closes the milling loop through the baseplate; an independent C-frame closes the riveting loop inside itself. The XY stage carries motion only. Accuracy becomes something that can be budgeted, measured and compensated — not something bought entirely from a rail catalogue.

## What we are building

- **Dry isolation milling.** Design target of 8/8 mil (0.2 mm) trace width and spacing on FR-1, using a fully dry process.
- **In-machine through-holes.** 0.8 mm tinned hollow copper rivets, pressed in the machine, for real double-sided conductivity.
- **Constrained generation.** A natural-language request and a Gerber file converge on one schema-constrained Process IR. Five deterministic verification gates outside the model check it before any motion is generated. The model proposes; it does not design.
- **Local by default.** The default SKU works fully offline. No account, no cloud dependency, no locked consumables, no DRM. Connectivity is an optional module, off by default.
- **Human-in-the-loop by design.** Manual tool change and manual board flip are part of the 30-minute cycle, not exceptions hidden in a footnote.
- **A clear boundary.** Sencillo does not replace EDA. It fills the manufacturing and verification gap downstream of existing design tools.

## Control and data

Motion, safety interlocks and the data time base live on a deterministic controller. CAM, state-machine scheduling and the interface live on a host computer. Safety signals are wired in hardware; software can monitor them but cannot bypass them, and a host failure ends in a controlled stop rather than an uncontrolled machine.

The same hardware tick timestamps command, feedback, force, current, vibration and vision. That is what turns V1 into a ground-truth instrument rather than only a prototype: every rivet event becomes a synchronized, reproducible sample for V2.

## From intent to a soldered-ready board

<picture>
  <source srcset="assets/figures/fig2-workflow-gates.svg" type="image/svg+xml" />
  <img src="assets/figures/fig2-workflow-gates.png" alt="Sencillo workflow: natural language and Gerber compile into one Process IR, pass five deterministic gates outside the model, then run a 30-minute fabrication cycle with manual tool change and board flip." width="100%" />
</picture>

*Figure 2 — One deterministic pipeline. The model proposes; the gates decide; a rejection returns the rule, the location and the minimum fix. Manual tool change (30 s) and board flip (2.5 min) are budgeted, visible parts of the cycle.*

Two entry paths, one downstream contract. A non-specialist can describe a board in natural language; a professional can hand over Gerber directly and skip the language layer. Both converge on the same Process IR, the same gates and the same post-processor, so the language entry is never held to a looser standard than the engineering entry.

The important property is failure behaviour: an invalid proposal becomes a **rejection**, not a crash. The gates are hard-coded rules with unit tests and boundary cases, not a learned model. The same Gerber and the same rule version must produce a byte-identical process file.

## Two steps: hardware buys certainty, data buys leverage

<picture>
  <source srcset="assets/figures/fig3-v1-v2-roadmap.svg" type="image/svg+xml" />
  <img src="assets/figures/fig3-v1-v2-roadmap.png" alt="V1 physical baseline produces a ground-truth dataset, which enables V2 algorithmic cost-down and a lower BOM cost index." width="100%" />
</picture>

*Figure 3 — The order cannot be reversed. V1 buys physical certainty and produces a ground-truth dataset; V2 converts that dataset into algorithmic cost-down. The target is a materially lower BOM at the same functional specification.*

V1 is deliberately conservative: high-resolution feedback, direct force sensing and a conservative thermal strategy, so the machine works before any learned compensation exists. Its second product is the dataset — every rivet event carries synchronized force, motion, current, vibration and vision records.

V2 substitutes observable, calibratable hardware error with algorithms: vision plus encoder fusion, sparse thermal sensing with a digital twin, current-based soft force measurement, and error mapping learned from V1 records. The target BOM cost index is 100 → ≤ 60. The structural stiffness, the locking support and the hardware safety chain do not enter the cost-down list.

## Accuracy is a budget, not a claim

<picture>
  <source srcset="assets/figures/fig4-error-budget.svg" type="image/svg+xml" />
  <img src="assets/figures/fig4-error-budget.png" alt="Normalized 3-sigma error budget: thermal drift is the largest share, and the combined RSS uses 55 percent of the system budget with 45 percent margin." width="100%" />
</picture>

*Figure 4 — Normalized 3σ error budget for the 8/8 mil target. Thermal drift is the largest single term and is actively compensated. The combined RSS uses about 55% of the system budget, leaving margin for tool wear and material variation.*

The budget is split by function, then measured and compensated separately. Thermal drift and screw lead are the large but tractable terms; spindle run-out and bearing end-play are held by assembly and component selection because software cannot compensate them. The accounting is deliberately public at the normalized level; absolute tolerances and the full rule set stay in the engineering baseline. The CAM toolchain, the complete gate rule set and the generation schema are not public yet.

## V1 targets

| Dimension | Target |
| --- | --- |
| Board envelope | 100 mm × 100 mm, single- and double-sided |
| Minimum feature | 8/8 mil (0.2 mm) trace width and spacing |
| Through-holes | 0.8 mm copper rivets, in-machine press-fit |
| Closed-loop time | ≤ 30 min from Gerber to soldered-ready board |
| Operation | Fully offline by default; optional connectivity off by default |
| Boundary | No multilayer, blind/buried vias, impedance control, solder mask or legend printing |

All figures are design targets, not measured product specifications.

## Status

**Pre-prototype, as of October 2026.** Architecture and component selection are complete; the first prototype has not started. The V1 engineering baseline is V1.2. Anteportal Labs is currently a student project team, not a registered company. Customer discovery is at an early stage. This is the early public home of the project; technical documents, code and design notes will be published here as they clear internal review.

## Why the name

From Spanish *ante-* (before) and *portal* (gateway). It refers to the scribes' arcade in García Márquez's *Love in the Time of Cholera*, where people who could not write had letters written for them. We are building the same kind of gateway: from intent to a physical board, for people who do not know EDA.

## Work with us

We are looking for design partners who feel the problem firsthand:

- hardware teams that iterate on boards several times a month;
- labs and engineering groups whose design files cannot leave their premises.

If that is you, or you want to follow the build, write to **Robusr@outlook.com**.

---

<a name="chinese"></a>

## 简体中文 · 要点

**Sencillo 是一台面向 100 mm × 100 mm 单双面板的桌面级 PCB 加工中心。** Gerber 进，可焊双面板出，闭环 ≤30 分钟，设计文件全程不出本机。

- **为什么不同：** 不是把工业机床按比例缩小，而是重新分配误差源。铣削反力经固定龙门与主基板闭合，压铆反力在 C 型架内部闭合，XY 平台只负责定位，不承受加工反力。
- **做什么：** 8/8 mil 干法隔离铣削；0.8 mm 铜铆钉机内压接；默认离线运行，联网模块默认关闭。边界之外的需求显式拒绝，不静默降级。
- **AI 的角色：** 只做约束编译，不替代 EDA。自然语言或 Gerber 统一编译为 Process IR，再由模型之外的五道确定性验证门校验。模型的错误表现为“拒绝”，而不是“撞刀”。
- **两步走：** V1 用硬件买确定性，并作为真值仪采集多源同步数据；V2 用这些数据训练视觉闭环、稀疏传感与软测量，目标 BOM 成本指数 100 → ≤60。顺序不可交换，降本来自算法资产而非供应链压价。
- **精度逻辑：** 8/8 mil 误差按功能拆分、分别标定与补偿；归一化后的 RSS 约占系统预算 55%，保留刀具磨损与来料差异余量。
- **名字：** 取自西班牙语 *ante-*（在前）与 *portal*（门廊），指向《霍乱时期的爱情》中的“代笔人门廊”——让不会 EDA 的人获得造物权。
- **当前状态：** 截至 2026 年 10 月为原型前阶段，V1 工程基线 V1.2；以上均为设计目标，不是实测指标。团队为学生项目组，尚未注册公司主体。
- **合作：** 寻找每月多次迭代 PCB 的硬件团队，以及设计文件不能出域的实验室与研发组。联系 **Robusr@outlook.com**。

*English is the primary language of this page; the Chinese section is a summary of key points.*
