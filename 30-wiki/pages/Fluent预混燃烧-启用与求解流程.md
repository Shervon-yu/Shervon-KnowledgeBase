---
type: concept
title: Fluent预混燃烧-启用与求解流程
question: 在 Fluent 中怎样从零启用预混燃烧模型，依次设置物性、进出口进度变量边界、初始化/局部 patch 并求解？
description: 预混燃烧五步流程：先选非 Spalart-Allmaras 湍流模型；Species Model 选 Premixed Combustion 并设 Zimont/Peters 与 C/G 方程；材料设未燃物性；进出口设进度变量 0/1；初始化后 patch 上游 0、下游 1，再求解。
aliases: [premixed combustion setup, 预混燃烧设置流程, 预混燃烧启用, 预混求解步骤]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2
    lines: "#L74248-#L74467"
related: ["[[Fluent预混燃烧-模型限制与G方程非稳态要求]]", "[[Fluent预混-火焰速度模型常数与G方程附加选项速查]]", "[[Fluent预混-未燃混合物物性设定速查]]", "[[Fluent预混-进度变量边界与初始化]]", "[[Fluent预混后处理-PremixedCombustion变量类别速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混燃烧-启用与求解流程

> 覆盖：§20.2.2–§20.2.2.2（#L74276-#L74330，另有 §20.2.3–§20.2.3.6 的步骤指引 #L74332-#L74412）

## 前提

- 选用 **Premixed Combustion** 之前，先在 Viscous Model 选一个湍流模型，且**不能是 Spalart-Allmaras**（Note 与 §20.3.2.1 同要求）#L74284-#L74286、#L74520-#L74522。
- 适用边界见 [[Fluent预混燃烧-模型限制与G方程非稳态要求]]：仅压力基、湍流亚声速爆燃，仅惰性颗粒，无 soot/NOx；G 方程仅非稳态 #L74266-#L74274。

## 总体五步

| 步骤 | 做什么 | 操作入口 | 依据 |
|:---|:---|:---|:---|
| 1 | 启用预混湍流燃烧模型并设相关参数 | Setup → Models → Species → Edit...，Model 选 **Premixed Combustion** | #L74282-#L74288 |
| 2 | 为域内未燃与已燃材料定义物性 | Setup → Materials → Create/Edit... | #L74290-#L74292 |
| 3 | 在流动入口与出口设置**进度变量**值（0 未燃 / 1 已燃） | Setup → Boundary Conditions | #L74294-#L74296 |
| 4 | 初始化流场并对进度变量做 patch | Solution → Initialization → Patch... | #L74298-#L74300 |
| 5 | 求解并后处理 | Run Calculation；Results 后处理 | #L74302 |

## 第 1 步细节：Species Model 对话框

![图20.34 预混燃烧的 Species Model 对话框](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.34%20The%20Species%20Model%20Dialog%20Box%20for%20Premixed%20Combustion.jpg)

*图 20.34：在 Species Model 中把 Model 选为 Premixed Combustion 后，对话框展开显示 Premixed Combustion Model Options（Adiabatic / Non-Adiabatic，默认 Adiabatic）与 Zone 选择等预混输入 #L74306-#L74330。*

1. Species Model 对话框 Model 选 **Premixed Combustion**；随后可在 Premixed Model 选 **C Equation** 或 **G Equation**，并在 Flame Speed Model 选 **zimont** 或 **peters** #L74318-#L74334。
2. **能量处理（Premixed Combustion Model Options）**：选 **Adiabatic（默认）**或 **Non-Adiabatic**。此选择只影响温度计算方式（Theory Guide 式 8.97 或 8.98 的差别）#L74328-#L74330。
3. 非绝热模型注意：Species Model 中输入的 **Turbulent Schmidt Number 同时用作能量方程的 Prandtl number**，因此非绝热预混时 Viscous Model 对话框不再显示 Energy Prandtl Number；进度变量与能量输运必须同扩散水平 #L74342。

## 第 2–4 步入口与要点

- 第 2 步（物性）：域内 fluid material 赋**未燃混合物**物性（含热扩散率、层流火焰速度、密度用 premixed-combustion 法则等），见 [[Fluent预混-未燃混合物物性设定速查]] #L74380-#L74396。
- 第 3 步（边界）：流动入口与出口在 Species 页设 Progress Variable：**0 = unburnt，1 = burnt**，见 [[Fluent预混-进度变量边界与初始化]] #L74398-#L74404。
- 第 4 步（初始化）：推荐先在 Solution Initialization 初始化流场，再把火焰稳定器上游 patch 成 0、下游 patch 成 1；全場初始化为 1 也可行（靠入口未燃混合物把火焰吹回稳定器）#L74406-#L74412。
- 模型常数、G 方程选项、G 方程方差选项见 [[Fluent预混-火焰速度模型常数与G方程附加选项速查]]。

## 物种浓度

若需要域内各物种浓度，手册建议：使用 Partially Premixed 模型（§20.3，可算物种）；或用外部平衡/动力学计算得到未燃与已燃混合物组成后，用自定义场函数从 $c$ 换算（见 [[Fluent预混-物种浓度自定义场函数公式]]）#L74304-#L74306。

## 验证与常见问题

- 选了密度基求解器或燃烧颗粒 → 模型限制不满足，参照限制页 #L74266-#L74272。
- 选了 Spalart-Allmaras 作为湍流模型 → 先换其他湍流模型 #L74286。
- 收敛后可在后处理变量类别 **Premixed Combustion...** 中取 Progress Variable、Damkohler Number、Turbulent Flame Speed 等；绝热/非绝热类别名差异见后处理页 #L74438-#L74442。

## 相关

- [[Fluent预混燃烧-模型限制与G方程非稳态要求]]
- [[Fluent预混-火焰速度模型常数与G方程附加选项速查]]
- [[Fluent预混-未燃混合物物性设定速查]]
- [[Fluent预混-进度变量边界与初始化]]
- [[Fluent预混后处理-PremixedCombustion变量类别速查]]
- [[Fluent非预混燃烧-模型启用与求解全流程]]
