---
type: concept
title: Fluent宏观颗粒模型MPM-曳力模型选择
question: Fluent 宏观颗粒模型（MPM）有哪几种曳力模型，分别适合多大的颗粒，多相流中曳力用哪个速度场？
description: 列 Momentum Deficit Rate（默认）、Morsi-Alexander、Constant Cd、Size Based MA/MDR 的适用粒径与临界直径切换规则，并给相间动量交换系数、动量松弛时间、虚质量力要求与 20–30 网格精度条件。
aliases: [MPM drag, Momentum Deficit Rate, MDR, Morsi-Alexander, Size Based MA/MDR]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.4
    lines: "#L84368-#L84891"
  - book: Ansys Fluent User's Guide
    section: §25.4.2
    lines: "#L84464-#L84529"
related: ["[[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]", "[[Fluent宏观颗粒模型MPM-适用条件与限制]]", "[[Fluent宏观颗粒模型MPM-注入类型与属性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-曳力模型选择

> 覆盖：《Ansys Fluent User's Guide》§25.4（#L84368-#L84891）。页型：P-05 选型对照页。

## 定义

MPM 在 **Drag** 标签选择颗粒-流体曳力模型。手册按颗粒大小给出的选型是：**Momentum Deficit Rate（MDR）** 适合较大颗粒，**Morsi-Alexander** 适合较小颗粒，粒径跨度大时用 **Size Based MA/MDR** 按临界直径自动切换（§25.4.2，`#L84472-#L84510`）。默认模型为 MDR（`#L84474`）。

## 判据：模型选择表

| 模型 | 计算方式 / 输入 | 手册适用情形 |
|:--|:--|:--|
| Momentum Deficit Rate（默认） | 相间动量交换系数 $K_{ls}=f/\Delta t$（$f$ 为曳力函数，$\Delta t$ 为宏观颗粒时间步；OCR 符号名缺失，OCR 待核） | 隐式计算的精度取决于颗粒所占单元数；更适用于较大颗粒（`#L84474-#L84484`） |
| Morsi-Alexander | 按曳力关联式计算流体相 Reynolds 数（见下式） | 较小颗粒（`#L84486-#L84502`） |
| Constant Cd | 恒定曳力系数 | 颗粒以指定速度或指定加速度运动的场合（`#L84504-#L84506`） |
| Size Based MA/MDR | 输入 Critical Diameter；颗粒直径低于该值用 Morsi-Alexander，否则用 MDR | 单次模拟含宽范围粒径（`#L84508-#L84510`） |

## 计算式

MDR 的相间动量交换系数：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $K_{ls}=\dfrac{f}{\Delta t}$ | （25.4-1） |
| **文字式** | $\text{相间动量交换系数}=\dfrac{\text{曳力函数}}{\text{宏观颗粒时间步长}}$ |  |

式中 $f$ 为曳力函数、$\Delta t$ 为宏观颗粒时间步长；OCR 文本缺该两处符号名与单位，故文字式按手册叙述命名，符号名待核原文。

颗粒子时间步相对动量松弛时间的约束式为：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\tau_{\infty}=\dfrac{\left(\rho_p+\rho_f/2\right)d_p^{2}}{18\mu}$ | （25.4-2） |
| **文字式** | $\text{动量松弛时间}_{\infty}=\dfrac{\left(\text{颗粒密度}+\text{流体密度}/2\right)\times\text{颗粒直径}^{2}}{18\times\text{流体动力黏度}}$ |  |

$\rho_p$、$\rho_f$ 为颗粒与流体密度，$d_p$ 为颗粒直径，$\mu$ 为流体动力黏度（`#L84514-#L84516`；OCR 文本在 $\mu$ 的定义处缺字，OCR 待核）。

Morsi-Alexander 模型的流体相 Reynolds 数：手册行文为 $Re=\rho_f d_p v_{fp}/\mu_f$，其中 $\rho_f$ 流体密度、$\mu_f$ 流体黏度、$d_p$ 颗粒直径、$v_{fp}$ 离散相与流体相的相对速度（`#L84488-#L84500`）。**OCR 待核**：OCR 文本把 $v_{fp}$ 排在分式之外，实际排版次序待核原文。

## 判据：时间步与网格分辨率

- **虚质量力与子时间步**：可对 X、Y、Z 方向分别设 drag factor。drag factor 为 1 表示虚质量力在一个流动时间步内把颗粒表面所触及单元内流体的动量差拉平；因此颗粒子时间步必须远小于动量松弛时间 $\tau_{\infty}$，约为其 **四分之一**（`#L84512-#L84513`）。
- **网格分辨率**：曳力预测精度取决于颗粒表面触及的单元数；颗粒直径上至少需要 **20–30 个单元**（`#L84518`）。
- **多相流**：Multiphase 下 Drag Based On 可选 Primary Phase Velocity、Secondary Phase Velocity、Volume-Weighted Mixture Velocity（`#L84520-#L84528`）。

## 适用范围与边界

- 以上是手册针对连续相-近似球形分散颗粒的推荐口径；超出适用 $Re_p$ 与密度比时曳力精度无保证，见 [[Fluent宏观颗粒模型MPM-适用条件与限制]]。
- 使用这些曳力模型还须满足颗粒时间步不跨格的限制（§25.4.1 `#L84462`，见 [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]]）。
- 本节各子节涉及的界面均为设置对话框截图，结论仅依赖正文（`#L84474-#L84528`）。

## 相关

- [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]]：双向耦合、子时间步与初始化。
- [[Fluent宏观颗粒模型MPM-适用条件与限制]]：MPM 适用条件与一般限制。
- [[Fluent宏观颗粒模型MPM-注入类型与属性]]：注入粒径与密度。
- [[Ansys Fluent User's Guide]]：原书来源页。
