---
type: concept
title: Fluent劣质网格数值处理-默认启用与修正阶次选型
question: Fluent 的 poor mesh numerics 默认对哪些单元启用、0/1/2 阶局部修正各是什么、默认推荐哪一阶，什么时候改用二阶或零阶？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.21.5，劣质网格数值处理针对高偏斜、强非正交、非凸、左手面等单元；默认开启并只作用于正交质量 Q=0 的单元；局部解修正分 0/1/2 阶，默认 1 阶为精度-稳定性折中，网格仍低质但稍好可用 2 阶，均不收敛用 0 阶（最稳但精度最低，强非线性区可能高度非物理）。
aliases: [poor mesh numerics, 劣质网格数值处理, poor mesh correction, orthogonality-enhancing cell centroids, 修正阶次]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.21.5
    lines: "#L107908-#L108027"
related: ["[[Fluent翘曲面梯度修正WFGC-启用条件与两种模式]]", "[[Fluent网格质量评价指标]]", "[[Fluent残差定义与收敛判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent劣质网格数值处理-默认启用与修正阶次选型

> 页型：P-05 选型对照页（0/1/2 阶修正与是否扩大作用范围的权衡）。覆盖 §36.21.5（`#L107908-#L108027`）。

## 选择任务与约束

- **对象**：高偏斜、强非正交、非凸、含左手面的单元会降低传统 CFD 离散稳定性；poor mesh numerics 是输运方程离散的数值修正，改善算法在这些单元上的数值性质（`#L107910`）。
- **默认状态**：默认启用，且只对**正交质量（orthogonal quality）为 0** 的单元施加（`#L107910`、`#L107942`）。
- **例外**：左手面（left-handed faces）不能被 WFGC 修正，必须用 poor mesh numerics 才能稳定求解（`#L108044`）。若劣质网格除左手面外只是质量问题，可用 WFGC 并关闭 poor mesh numerics 以维持二阶精度；关闭方法 `solve/set/poor-mesh-numerics/enable?` 答 no（`#L107914`）。
- 局部修正只应作用于小比例网格单元；被标为劣质的单元比例很大时，原文强烈建议改换质量更好的网格（`#L107934`）。

## 候选 × 准则对照（局部解修正阶次）

| 阶次 | 做法 | 精度/收敛特性 | 推荐条件 |
|---|---|---|---|
| 0th order | 由周围较优质量单元的解决定坏单元的解（直接拼装）（`#L107924`） | 离散误差与网格尺寸无关；稳定性最高、精度最低；强非线性流动区可能给出高度非物理结果（`#L107930`、`#L107932`） | 前述方案都无收敛时才试（`#L107932`） |
| 1st order（默认） | 局部低阶离散，并在扩散通量中忽略部分非正交梯度贡献（`#L107926`） | 离散误差随网格加密线性下降；精度与稳定性增益之间的合理折中；三方案有收敛时最快（`#L107930`、`#L107932`、`#L107934`） | 强烈建议先用默认 1 阶（`#L107932`） |
| 2nd order | 仅改坏单元数值：由周围较优单元的梯度拼装该变量梯度向量（`#L107928`） | 误差随加密二次下降，保持对流项离散的网格收敛行为（`#L107930`、`#L107932`） | 网格稍好（仍属低质）时尝试（`#L107932`） |

- 运行代价：计算时间随被标为劣质单元的数目线性增加；三方案中 1 阶最快，0 阶与 2 阶相近（`#L107934`）。
- 切换阶次：`solve/set/poor-mesh-numerics/enable?` 提示中选择（`#L107932`）。

## 扩大作用范围与补充选项（当默认不够稳定时）

1. **正交性增强质心**：`solve/set/poor-mesh-numerics/orthogonality-enhancing-cell-centroids?`，按阈值重定位劣质单元的单元质心以提高正交性；适用所有网格类型；阈值提高可增稳健性但降精度；增强后的质量仅在 Fluent 求解模式（非网格模式）报告（`#L107936`）。
2. **按质量阈值扩展**：`solve/set/poor-mesh-numerics/cell-quality-based?` 使修正作用于正交质量 ≤0.05 的单元；阈值可用 `solve/set/poormesh-numerics/set-quality-threshold` 再调（`#L107944-#L107946`）。
3. **按梯度质量**：`solve/set/poor-mesh-numerics/gradient-quality-based?`（仅压力基求解器，不支持周期边界）；初始化后可后处理 Gradient Quality Measure（Mesh 类）诊断（`#L107948-#L107950`）。
4. **按解与单元质量**：`solve/set/poor-mesh-numerics/solution-and-quality-based?`（仅压力基）；按迭代/时间步频率判定；可后处理 Solution and Cell Quality Measure（`#L107952-#L107954`）。
5. **基于寄存器**：`solve/set/poor-mesh-numerics/register-based/` 可手动或按间隔自动标记 cell register 内的单元（`#L107956-#L108002`）；非预混/部分预混燃烧初始化或读数据时会自动创建名为 `pmn_pdf_stability_marker` 的寄存器定义，默认停用，启用可提高 PDF 表燃烧稳健性（`#L108002`）。
6. **诊断与重置命令**：`print-poor-elements-count`、`reset-poor-elements?`、`turbulence-production-term?`（在劣质单元上用 destruction 项近似 shear production，适用于 Standard/RNG/Realizable k-ε 及 Standard k-ω/BSL/SST/GEKO、Transition SST 等两方程模型）（`#L108008-#L108026`）。

## 推荐分支与验证

- 默认：保持 poor mesh numerics 开启，用默认 1 阶（`#L107910`、`#L107932`）。
- 仍收敛困难且只有少数单元坏：网格稍好试 2 阶，都不收敛试 0 阶（`#L107932`）。
- 仍有稳定性问题：依次尝试正交性增强质心、扩大质量/梯度/解质量阈值或寄存器标记（`#L107936-#L107958`）。
- 读入含损坏度量的劣质网格时控制台会给出警告，可先用网格修复工具修复；修不了的靠 poor mesh numerics 继续（`#L107916-#L107920`）。
- 验证：若大比例单元被标记修正，不要继续堆选项，换网格（`#L107934`）。

## 相关

- [[Fluent翘曲面梯度修正WFGC-启用条件与两种模式]]
- [[Fluent网格质量评价指标]]
- [[Fluent残差定义与收敛判据]]
