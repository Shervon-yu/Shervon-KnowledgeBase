---
type: concept
title: Fluent单元区条件-多孔介质与工作条件默认值速查
question: Fluent 2024 R2 的 Cell Zone Conditions、Fluid/Solid 对话框与 Operating Conditions 对话框中有哪些默认值、出现条件与多孔设置口径？
description: 依据 §51.6，速查 Porous Formulation 默认 Superficial Velocity、多孔方向与热模型条件、Fixed Values 仅压力基、Multiphase Slope Limiter 0–2、Operating Conditions 的 gauge/绝压与重力条件。
aliases: [Cell Zone Conditions Task Page, Fluid Dialog Box, Porous Zone, Operating Conditions Dialog Box, Fluent多孔介质默认值]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.6 Cell Zone Conditions Task Page
    lines: "#L143924-#L145115"
  - book: Ansys Fluent User's Guide
    section: §51.6.1 Fluid Dialog Box
    lines: "#L144020-#L144517"
  - book: Ansys Fluent User's Guide
    section: §51.6.4 Operating Conditions Dialog Box
    lines: "#L144708-#L144791"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent材料物性-默认值与本地数据库生效规则速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[FluentOverset界面-创建与网格优先级设置流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent单元区条件-多孔介质与工作条件默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.6（`#L143924-#L145115`）中 Cell Zone Conditions 任务页、Fluid/Solid、Operating Conditions 与 Profiles 对话框的键值、默认值与条件；可压缩/多相模型理论不在此页。

## 查询对象与口径

- Cell Zone Conditions 任务页列出 zone；Phase 列仅在 VOF/Mixture/Eulerian 模型出现；Type、ID 等信息显示在列表（`#L143942-#L143982`）。
- Edit… 打开 Fluid/Solid 对话框；Copy… 复制同类型 zone 条件（`#L143950-#L143982`）。

## 键值表：区域与流体对话框总则

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Porous Formulation | **默认 Superficial Velocity**；Physical Velocity | Physical Velocity 更精确但**仅 pressure-based** 可用 | `#L143986-#L143994` |
| Fluid → Material Name | 不显示 | species transport 或 multiphase 时不显示；species 材料在 Species 中设 mixture | `#L144038-#L144044` |
| Frame Motion / Mesh Motion | 开关 | 分别用于 MRF 与 sliding mesh；Porous Zone、3D Fan Zone 等按条件启用 | `#L144050-#L144075` |
| Laminar Zone | 开关 | 仅 SA、k-ε、k-ω 类模型可关湍流产生 | `#L144060-#L144080` |
| LES Zone | tab | 仅 LES 相关模型可用 Embedded LES tab | `#L144070-#L144084` |
| Fixed Values | 开关 | **仅 pressure-based 可固定速度分量、温度、species mass fractions** | `#L144080-#L144086` |
| Participates In Radiation | 开关 | 仅 DO 辐射模型；原文一般不建议关 | `#L144090-#L144094` |
| Electrolyte | 开关 | 仅 Electrochemical；**默认所有 fluid zone 都是 electrolyte** | `#L144102` |

## 键值表：Reference Frame / Mesh Motion / 多孔

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Origin | 坐标 | 旋转轴原点；仅 3D 与 2D 非轴对称出现 | `#L144110-#L144118` |
| Direction | 坐标/向量 | 旋转轴方向；仅 3D 出现 | `#L144118-#L144122` |
| Relative Specification | absolute；relative to cell zone | 仅含 MRF 或 sliding mesh 时需指定；无 zone motion 时二者等价 | `#L144122-#L144128` |
| UDF Zone Motion | UDF 下拉 | 可用 DEFINE_ZONE_MOTION | `#L144128` |
| Porous Zone → Conical | 开关 | 仅 3D+Porous Zone 可用 | `#L144220-#L144226` |
| Conical 方向定义 | Direction-1=cone axis；Direction-2=cone 表面法向（圆柱径向）；Direction-3=周向 | 仅 Conical 启用时按此口径 | `#L144226` |
| Viscous/Inertial Resistance、Alternative Formulation、Power Law C0/C1、Porosity | 按各方向输入/选择 | 各向异性多孔阻力方向；Alternative Formulation 对 anisotropic 更稳 | `#L144230-#L144262` |
| Thermal Model | Equilibrium（填 Solid Material Name）；Non-Equilibrium（dual cell） | Non-Equilibrium 时显示 Solid Zone、Interfacial Area Density、Heat Transfer Coefficient；后二者仅 Non-Equilibrium 可填 | `#L144262-#L144286` |
| Anisotropic Species Diffusion | 开关 | 仅 species transport 可用 | `#L144290` |
| Local Coordinate System for Fixed Velocities | 开关 | 仅 3D 且 Fixed Values 开启时出现 | `#L144422` |

## 键值表：Multiphase、Solid、Operating Conditions 与 Profiles

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Compressive Scheme Slope Limiter | 范围 0–2：**0=first-order upwind；1=second-order upwind；2=compressive scheme** | Multiphase tab，多相流使用 | `#L144430` |
| Numeric Beach Treatment | 条件项 | 仅 Open Channel Flow 或 Open Channel Wave BC；Numerical Beach | `#L144438-#L144454` |
| Compute From Inlet Boundary | **默认 none** | Multiphase damping 设置；可从入口边界读取初值 | `#L144458` |
| Damping Type | 1D；2D | Two Dimensional damping 仅 2D 可用；默认 damping length 系数 2 | `#L144472-#L144502` |
| Solid → Fixed Values Temperature | 可固定 | 仅 pressure-based 可用 | `#L144558` |
| Operating Conditions → Floating Operating Pressure | 开关 | 仅 time-dependent compressible + ideal/real gas 可用 | `#L144722` |
| Operating Pressure | 数值 | 求解内部用 gauge pressure；需要绝对压力时加 operating pressure | `#L144726` |
| Reference Pressure Location | 坐标 | 仅修正 gauge field，**与后处理 Reference Values 的参考压力无关** | `#L144732-#L144736` |
| Real Gas State | **默认 Vapor**；Liquid | 仅 Cubic EOS Real Gas 可用 | `#L144744-#L144752` |
| Gravitational Acceleration | X/Y/Z | 启用 Gravity 后可填；Z 仅 3D | `#L144760-#L144770` |
| Boussinesq Parameters | 条件项 | 仅 Energy+Gravity 时可用 | `#L144774` |
| Specified Operating Density | 条件项 | 仅单相时可用 | `#L144782` |
| Operating Density Method | minimum-phase-averaged；primary-phase-averaged；mixture-averaged；user-input | 多相 operating density 方式 | `#L144786` |
| Profiles → point profile interpolation | **默认 Zeroth-order** | Apply 后生效 | `#L144850` |

## 未定项与边界

- 3D Fan Zone、Source Terms、Fixed Values 各方向子项、Profiles 写/复制等属于同节后续控件；本页只收上表可核查默认值/条件，不补造未写默认值。
- 原文 §51.6.1 中多孔各方向的 Resistance 输入均为按区域方向填值，无单一默认数值。

## 相关

- [[Fluent材料物性-默认值与本地数据库生效规则速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[FluentOverset界面-创建与网格优先级设置流程]]
- [[Ansys Fluent User's Guide]]
