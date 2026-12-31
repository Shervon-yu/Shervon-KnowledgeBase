---
type: concept
title: Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查
question: PDF 查表生成后，Species Model 的 Premix 页里湍流火焰速度模型（Zimont/Peters）与 FGM 的湍流-化学相互作用、方差方法各有哪些选项，默认/推荐如何选？
description: 查表：算表后选 Flame speed Model；SBES+C方程另有 RANS 长度尺度与火焰速度常数；FGM 选 Turbulence-Chemistry Interaction=Finite-Rate 或 Turbulent Flame Speed；Variance Method=transport（RANS）/algebraic（LES）/hybrid（SBES）；两者须给 c_var。
aliases: [Premix tab, turbulence-chemistry interaction FGM, variance method FGM, Finite-Rate, Turbulent Flame Speed, hybrid variance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.6
    lines: "#L75016-#L75075"
related: ["[[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]", "[[Fluent部分预混-应变层流火焰速度建模流程]]", "[[Fluent预混-火焰速度模型常数与G方程附加选项速查]]", "[[Fluent部分预混-FGM查表参数与物种上限速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查

> 覆盖：§20.3.2.6（#L75016-#L75075；图 20.46 见下）

![图20.46 Species Model 对话框 Premix 页](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.46 The Species Model Dialog Box·Premix Tab.jpg>)

图 20.46 展示 Species Model 对话框的 Premix 页：上方为 Flame speed Model 下拉，下方分列 Zimont/Peters 常数与 FGM 的 Turbulence-Chemistry Interaction、Variance Settings 组；本页参数按该布局归属 #L75022。

## 查询对象与口径

**前提**：PDF 查表已生成（Table 页 Calculate PDF Table）；之后在 Species Model → **Premix** 页指定湍流火焰速度模型选项；FGM 还可设方差方法与湍流-化学相互作用模型 #L75018。

| 组 / 参数 | 选项或作用 | 使用规则 | 依据 |
|:---|:---|:---|:---|
| **Flame speed Model** | 下拉选择计算湍流火焰速度的方法（Theory Guide: Turbulent Flame Speed Models） | 选 **zimont** 后可调 Zimont 常数（见 §20.2.3.1 对应页） | #L75028-#L75032 |
| SBES + C 方程附加：Turbulent Length Scale Constant (RANS) | RANS 区的建模常数（Theory Guide 式 8.79 的 $C_D$） | **仅当湍流模型用 SBES 且 C 方程预混模型**时可额外输入 | #L75034-#L75038 |
| SBES + C 方程附加：Turbulent Flame Speed Constant (RANS) | RANS 区的建模常数（Theory Guide 式 8.77 中的常数） | 同上，仅 SBES + C 方程 | #L75040-#L75042 |
| 选 **peters** | 可调 Peters 模型参数（见 §20.2.3.2 对应页） | 仅选 peters 时生效 | #L75044 |
| **FGM: Turbulence-Chemistry Interaction** | **Finite-Rate**：用 Theory Guide 式 8.114 由 PDF 表计算进度变量源项；**Turbulent Flame Speed**：用式 8.115 计算进度变量反应源项（见 Theory Guide: FGM Turbulent Closure） | 仅 FGM 模型出现；二选一，决定进度变量方程源项封闭 | #L75046-#L75058 |
| **FGM: Variance Settings → Variance Method** | **transport equation**（式 8.116）；**algebraic**（式 8.117）；**(SBES only) hybrid**（式 8.118） | 计算进度变量方差的方法；hybrid 仅 SBES 出现 | #L75060-#L75068 |
| hybrid 的模型分工 | 代数模型用于 $\widetilde{Y}_{c,LES}^{n}$；输运方程模型用于 $\widetilde{Y}_{c,RANS}^{n}$ | 仅 SBES 的 hybrid 选项 | #L75070 |
| Algebraic Variance Constant（$c_{var}$） | 代数方差常数（式 8.117） | **选 algebraic 或 hybrid 时必须指定** | #L75072 |
| 方差方法推荐 | **RANS → transport equation；LES → algebraic；SBES → hybrid** | 手册明确推荐三者一一对应 | #L75074 |

## 操作顺序

1. 先完成小火焰与 Table 页 PDF 查表计算 #L75018。
2. 进入 Species Model → **Premix** 页（图 20.46）#L75022-#L75024。
3. 在 Turbulent Flamelet Speed Model 组选 Flame speed Model（Zimont/Peters 等）；按需调 Zimont/Peters 常数；若 SBES + C 方程再填两个 RANS 常数 #L75028-#L75044。
4. 若用 FGM：在 Turbulence-Chemistry Interaction 选 Finite-Rate 或 Turbulent Flame Speed；在 Variance Settings 选 Variance Method；选 algebraic 或 hybrid 时填 Algebraic Variance Constant $c_{var}$ #L75046-#L75072。
5. 检查推荐匹配：RANS→transport、LES→algebraic、SBES→hybrid #L75074。

## 边界

- 本页是**查表后**的火焰传播/封闭设置；Zimont/Peters 具体常数默认值见 §20.2.3 预混页；本页不重复默认数值 #L75018、#L75032、#L75044。
- Turbulence-Chemistry Interaction 与 Variance Settings 只在 FGM 模型出现；非 FGM 部分预混/预混无此组 #L75046-#L75060。
- hybrid 仅 SBES；其他湍流模型选不到 hybrid #L75068-#L75070。
- 选 algebraic/hybrid 不填 $c_{var}$ 将缺参数 #L75072；transport 不需此常数。
- 图 20.46 中 Zimont/Peters 常数字段可能随所选模型显隐；界面实际显示以当前 Flame speed Model 为准 #L75022、#L75028-#L75044。

## 相关

- [[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]
- [[Fluent部分预混-应变层流火焰速度建模流程]]
- [[Fluent预混-火焰速度模型常数与G方程附加选项速查]]
- [[Fluent部分预混-FGM查表参数与物种上限速查]]
