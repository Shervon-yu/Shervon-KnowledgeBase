---
type: concept
title: Fluent操作密度与修正压力定义
question: Fluent 里操作密度 ρ0 如何进入动量体积力，压力为何要重定义为 p'，单相流何时应显式指定操作密度？
description: 不采用 Boussinesq 时体积力项为 (ρ−ρ0)g，压力被重定义为 p_s'=p_s−ρ0 g x，静止流体静压 p_s'=0；默认操作密度取全计算域平均，带压力边界的自然对流应显式指定代表平均值的 ρ0；全用 Boussinesq 时不必指定。
aliases: [操作密度, operating density, 修正压力, p'重定义]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3.1.5
    lines: "#L43517-#L43537"
related: ["[[Fluent浮升力驱动流动设置流程]]", "[[FluentBoussinesq近似公式与适用限制]]", "[[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent操作密度与修正压力定义

> 覆盖：《Ansys Fluent User's Guide》§7.3（#L43409-#L43574）中的 §7.3.1.5（#L43517-#L43537）

## 定义

不用 Boussinesq 近似时，操作密度 $\rho_0$ 以 $(\rho-\rho_0)g$ 的形式出现在动量方程体积力项中；这一形式来自 Fluent 对压力的重定义（《Ansys Fluent User's Guide》§7.3.1.5 #L43519）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $p'_{s}=p_{s}-\rho_{0}gx$ | （7-68） |
| **文字式** | $\text{修正静压}_{\text{【Pa】}}=\text{静压}_{\text{【Pa】}}-\text{操作密度}_{\text{【kg/m³】}}\times\text{重力加速度分量}_{\text{【m/s²】}}\times\text{坐标}_{\text{【m】}}$ |  |

静止流体中的静压随之满足（#L43523-#L43525）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $p'_{s}=0$ | （7-69） |
| **文字式** | $\text{修正静压}_{\text{【Pa】}}=0$ |  |

式号沿用原文 Equation 7.68、7.69（#L43521、#L43525）。

## 判据/计算

- 默认：Fluent 对所有 cell 取平均计算操作密度（#L43529）。
- 带压力边界的自然对流：所指定的压力是式7.68 的重定义压力 $p'_s$；须先知 $\rho_0$ 才能由真实压力 $p_s$ 算出 $p'_s$，因此应显式指定操作密度，而不是用求解器自动平均值（#L43529）。
- 指定值应代表各处的平均值（#L43529）。
- 有时指定操作密度改善的是收敛行为而非结果：用近似 bulk density，并保证该值对域内特征温度合适（#L43531）。
- 若所有流体材料都用 Boussinesq 近似，$\rho_0$ 不出现在体积力项，无需指定（#L43533）。
- 多相流的操作密度设置见 §7.3.1.5.2（#L43535-#L43537），对应原文 Modeling Buoyancy-Driven Multiphase Flow（p.2964）。

## 适用范围与边界

- 本节是单相流操作密度设置；多相流另见多相浮力章节（见 [[Fluent多相流浮力可压与相间反应设置]]）。
- 操作密度同时影响压力入口/出口输入的压力基准（§7.3.1.4 #L43503）。

## 相关

- [[Fluent浮升力驱动流动设置流程]]
- [[FluentBoussinesq近似公式与适用限制]]
- [[Fluent多相流浮力可压与相间反应设置]]
- [[Ansys Fluent User's Guide]]
