---
type: concept
title: Fluent参考值-各参考量对应的后处理量速查
question: Fluent 2024 R2 的 Reference Values 中每个参考量分别进入哪些后处理系数或量，Reference Zone 何时必须指定？
description: 依据 §51.10，查表列出 Area、Depth、Density、Enthalpy、Length、Pressure、Temperature、Velocity、Viscosity、Ratio of Specific Heats、Yplus for Heat Tran. Coef. 与 Reference Zone 各自服务的后处理量，并标明截图数值非默认声明。
aliases: [Reference Values, Fluent参考值表, Reference Zone, Ratio of Specific Heats, Yplus for Heat Tran. Coef.]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.10 Reference Values Task Page
    lines: "#L151382-#L151479"
  - book: Ansys Fluent User's Guide
    section: §41.13 Reference Values
    lines: "#L118158-#L118217"
related:
  - "[[Fluent参考值-边界自动取值不设定参考长度与面积]]"
  - "[[Fluent单参考系MRF设置]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参考值-各参考量对应的后处理量速查

> 覆盖《Ansys Fluent User's Guide》§51.10 Reference Values 任务页（`#L151382-#L151479`）。本页是 P-04 查表页：每个参考量进入哪些后处理量；Compute from 自动取值的边界单列在 [[Fluent参考值-边界自动取值不设定参考长度与面积]]。

## 查询对象与口径

Reference Values 用于设定归一化流场变量所用的参考量，并可指定运动区域问题中用于后处理相对速度的参考区域（`#L151384`）。Reference Zone 是后处理口径，不是边界条件输入。

## 键值表：参考量与其服务的后处理量

| 参考量 | 用于 / 影响的后处理量 | 出处 |
|:---|:---|:---|
| Area | 力系数与力矩系数 | `#L151430-#L151432` |
| Depth | 2D 单元体积 | `#L151434-#L151436` |
| Density | 参考动压 | `#L151438-#L151440` |
| Enthalpy | 总焓变化 | `#L151442-#L151444` |
| Length | 力矩系数 | `#L151448-#L151450` |
| Pressure | 压力相关力与力矩，以及压力系数 | `#L151452-#L151454` |
| Temperature | 不可压流动的熵 | `#L151456-#L151458` |
| Velocity | 参考动压（参考速度大小） | `#L151460-#L151462` |
| Viscosity | 边界雷诺数 | `#L151464-#L151466` |
| Ratio of Specific Heats | 叶轮机械效率 | `#L151468-#L151470` |
| Yplus for Heat Tran. Coef. | 以指定 Yplus 处的流体温度定义传热系数 | `#L151472-#L151474` |
| Reference Zone | 运动区域问题中用于后处理相对速度及相关量的参考区域 | `#L151476-#L151478` |

## 未定项与边界

- **Reference Zone**：下拉包含全部单元区；当存在多个运动区域时**必须选择** Reference Zone（`#L151476-#L151478`）。它只影响后处理相对速度及相关量，不改变边界条件。
- **参考压力不是操作压力**：参考压力用于压力相关力/力矩与压力系数（`#L151452-#L151454`）；它与 Operating Conditions 中操作压力的关系不在 §51.10 讨论范围，本页不展开、也不把两者等同。
- **Viscosity 口径待核**：正文写作“reference kinematic viscosity”这一表述，而任务页截图字段为 “Viscosity (kg-m-s)”，OCR 疑为动力黏度单位 kg/(m·s) 而非运动黏度；两处口径差异需对照软件界面或原文页面再核（`#L151464-#L151466`）。本页只断言它用于边界雷诺数。
- **截图数值不是默认值声明**：§51.10 配图 OCR 可见示例值 Area 1、Density 1.225、Enthalpy 0、Length 1000 mm、Pressure 0、Temperature 288.16 K、Velocity 1、Viscosity 1.7894e-05、Ratio of Specific Heats 1.4、Yplus 300（`#L151396-#L151414`）；正文未声明它们是默认值，仅作核对线索，不得写成默认断言。
- 参考动压同时取决于 Density 与 Velocity（`#L151438-#L151440`、`#L151460-#L151462`）；§51.10 未给出动压计算公式，本页不补写。

## 相关

- [[Fluent参考值-边界自动取值不设定参考长度与面积]]
- [[Fluent单参考系MRF设置]]
- [[Fluent求解模式与分析能力范围]]
- [[Ansys Fluent User's Guide]]
