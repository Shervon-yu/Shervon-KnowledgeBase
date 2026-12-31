---
type: concept
title: Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian
question: Fluent 中 VOF、Mixture、Eulerian 各自的参考压力位置、压力插值、离散格式、Rhie-Chow 与时间项怎么设，PISO 与稳态欠松弛怎么调，Mixture 滑移欠松弛与初场怎么处理，Eulerian 的初解策略、升力/虚拟质量力启用时机、W-cycle 多重网格、各向异性曳力、参考密度与 NITA 面压力选项有哪些？
description: Fluent §26.8.2–§26.8.2.3 模型专属策略：VOF 参考压力位置、PRESTO/BFW 与非结构变体、Compressive/Geo-Reconstruct 等格式取舍、高阶 Rhie-Chow、非稳态项、PISO 与稳态欠松弛；Mixture 滑移欠松弛与初解；Eulerian 初解、升力/虚拟质量力启用时机、W-cycle、各向异性曳力、参考密度四法、NITA。
aliases: [VOF求解策略, Mixture求解策略, Eulerian求解策略, Rhie-Chow, NITA face pressure, mp-reference-density]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.8.2
    lines: "#L92793-#L93017"
  - book: Ansys Fluent User's Guide
    section: §26.8.2.1
    lines: "#L92805-#L92905"
  - book: Ansys Fluent User's Guide
    section: §26.8.2.2
    lines: "#L92907-#L92919"
  - book: Ansys Fluent User's Guide
    section: §26.8.2.3
    lines: "#L92921-#L93017"
related: ["[[Fluent多相流求解策略-耦合求解与稳定性控制]]", "[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[Fluent混合物模型设置与流型建模]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian

> 覆盖：《Ansys Fluent User's Guide》§26.8.2（#L92793-#L93017）。页型：P-05 选型对照页。

## 定义

本节为 §26.8.2 中 VOF（§26.8.2.1）、Mixture（§26.8.2.2）、Eulerian（§26.8.2.3）的模型专属求解策略；§26.8.2.4 湿蒸汽策略见 [[Fluent湿蒸汽模型设置与求解策略]]]，通用耦合与稳定性控制见 [[Fluent多相流求解策略-耦合求解与稳定性控制]]（《Ansys Fluent User's Guide》§26.8.2 `#L92793-#L93017`）。

## VOF 模型（§26.8.2.1 `#L92805-#L92905`）

- **参考压力位置**：默认在坐标原点 (0,0,0) 所在或最近的单元中心，可在 Operating Conditions 改 Reference Pressure Location；应放在**最轻流体区域**（该处压力变化小、舍入误差小；气-水系统放空气侧）。
- **压力插值**：所有 VOF 应用 body-force-weighted 或 PRESTO!；默认所有网格用**非结构变体的 PRESTO**（pre-2020 R1 对结构网格用结构变体）。TUI `solve/set/vof-numerics` 问 `Use unstructured variant of PRESTO pressure scheme? [no]`，结构网格答 yes；非结构网格自动启用，无需命令。
- **体积分数离散格式**：
  - 高纵横比、大单元尺寸跃变或高偏斜网格上的尖界面：Compressive、CICSAM 不够锐，应用 **Geo-Reconstruct**。
  - 好网格推荐 **Compressive**（显式/隐式均可用，尖界面/分散界面均适用；多数情况比 CICSAM、Modified HRIC 更准；隐式+二阶时间格式可相当尖锐）。
  - Compressive 从扩散区到锐化区按"一阶→二阶→compressive"阶梯锐化；从扩散到尖界面须谨慎避免非物理锐化——瞬态尤其，2(compressive)→0/1 可接受，0→2 可能产生非物理锐化。
  - 有蒸发-冷凝传质时界面通常扩散，建议 **QUICK、Modified HRIC 或 Phase Localized Compressive**。
  - **BGM（Blended Gradient）**：锐利但可能收敛差；此时降低 VOF 欠松弛、先用 Compressive 或 Modified HRIC 再切 BGM。
- **高阶 Rhie-Chow**：动量高阶格式可能比一阶降低稳定。① 降阶：`solve → set → numerics`，对 `disable high order Rhie-Chow flux? [no]` 答 yes；② hybrid：界面附近低阶、其余高阶（具体命令 OCR 缺失，**OCR 待核**）；不稳时也可当"稳定项"处理。
- **非稳态项**：Moving/Dynamic Mesh、MRF 默认不计入 Rhie-Chow 的非稳态项；计入有助稳定（小时间步+PRESTO 时尤甚）。TUI `solve → set → vof-numerics` 问是否强制计入非稳态项，答 yes。
- **瞬态 PISO 推荐**：速度、压力欠松弛可提到 **1**（通常稳定且收敛快）；四面体/三角形网格 PISO 压力欠松弛用 **0.7–0.8** 助稳；不稳则降欠松弛或减时间步。
- **稳态隐式 VOF**：所有欠松弛取 **0.2–0.5**。

## Mixture 模型（§26.8.2.2 `#L92907-#L92919`）

- **滑移速度欠松弛**：起步不超过 **0.2**，收敛良好后再逐步增大。
- **初始解**：例如旋流分离，可先临时关闭 Volume Fraction 与 Slip Velocity 方程（Equations 对话框取消勾选）算初流场，再开启求混合物解。

## Eulerian 模型（§26.8.2.3 `#L92921-#L93017`）

- **初解策略**：先用 Mixture（带滑移）计算再启 Eulerian 续算；或只算主相（Equations 取消 Volume Fraction 方程）再启体积分数；质量流入口初始化时 VOF 可取接近入口值；起步用小时间步；显式体积分数勿用大 Courant 起步（可小步起算再放大，或用多相专属时间步进 multiphase-specific time stepping）；自由面/尖界面推荐 **symmetric drag law**；多相专属时间步进不推荐用于可压缩流。
- **Important**：不要用未含 mixture/Eulerian 的单相解作 Eulerian 多相初场——不改善收敛反而更难。
- **可暂忽略升力/虚拟质量力**：稳态 Eulerian 起始阶段不稳时，先不算升力与虚拟质量力，开始收敛后中断、在 Phase Interaction 中定义这些力再续算。
- **W-cycle 多重网格**：填充床中极小颗粒（原文约 10，单位 OCR 不清，应为 μm，**OCR 待核**）用压力 W-cycle：Multigrid 标签 → Fixed Cycle Parameters → 提高 Pre-Sweeps、Post-Sweeps、Max Cycles；Verbosity 设 **1** 监控 AMG。
- **各向异性曳力**：先用较低各向异性比，之后降切向摩擦因子以增大；或先 symmetric 再切 anisotropic；高各向异性比时减压力/动量欠松弛。两个方向都重要的相用低各向异性比 **100–1000**；比 >1000 时更小欠松弛，Coupled 不稳可减 Courant 数。高黏度比推荐 Anisotropic Drag Method [1] + Viscosity 选项 [2]。
- **参考密度**（`solve/set/mp-reference-density`）：

| 方法 | 质量方程 | 体积方程 | 相参考密度 |
|---|---|---|---|
| 0（默认） | 体积分数质量形式 | 连续体积形式 | 相平均密度 |
| 1 | 质量形式 | 体积形式 | 相单元密度 |
| 2 | 质量形式 | 质量形式 | 1 |
| 3 | 体积形式 | 体积形式 | 相单元密度 |

  方法 0 与 1 对不可压流差别不大；方法 2 在大时间步下一般不稳、不推荐；方法 3 与 Mixture 类似、某些算例更稳。各方法均质量守恒，只影响稳定性与收敛性。
- **NITA（非迭代时间推进）**：Eulerian NITA 用 PISO（predictor/corrector 两步），面压力默认 **PRESTO**；TUI `solve/set/multiphase-numerics/nita-controls/face-pressure-options`。`body-force-weighted`：问 `enable body-force-weighted for face pressure calculation?` 答 yes。Second Order 两步：先答 no，predictor 选 Second Order (1)；仅 corrector：答 no，predictor 保持 PRESTO(0)，corrector 选 Second Order (1)。用 PRESTO 时问 `exclude transient terms in face pressure calculation? [no]`，极小时间步推荐 yes（面通量对面压力影响与时间步成反比，小步长可致数值问题）。

## 相关

- [[Fluent多相流求解策略-耦合求解与稳定性控制]]：§26.8.1 通用策略。
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]：VOF 模型设置与界面格式。
- [[Fluent混合物模型设置与流型建模]]：Mixture 模型设置。
- [[FluentEulerian模型相定义与相间作用力]]：Eulerian 相间作用力。
- [[Ansys Fluent User's Guide]]：原书来源页。
