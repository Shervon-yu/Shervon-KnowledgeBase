---
type: concept
title: FluentEulerian相间传热模型与换热系数速查
question: Fluent Eulerian 相间传热有哪些换热系数模型，two-resistance、fixed-to-sat-temp 与零阻力各何时可用？
description: Eulerian 相间传热：换热系数选项（constant-htc、Nusselt、Gunn、Ranz-Marshall、Hughmark、Tomiyama、none、UDF、fixed-to-sat-temp）、two-resistance 与蒸发冷凝时间尺度推荐、模型限制。
aliases: ["Eulerian相间传热", "相间换热系数", "two-resistance"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.4
    lines: "#L89919-#L90767"
related: ["[[FluentEulerian模型湍流与传热设置]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian相间传热模型与换热系数速查

> 覆盖：《Ansys Fluent User's Guide》（#L89919-#L90767）。页型：P-04 查表页。

## 查询对象与口径
查询键为相间换热系数模型、使用条件与限制。

## 键值表


### 相间传热（§26.5.4，`#L89919-#L90005`）

先开启 Energy 方程，再到 Phase Interaction > Heat, Mass, Reactions > **Heat** 标签：

1. 选择 **Heat Transfer Coefficient** 关联式（Availability 视已启用模型而定）：
   - constant-htc：给常数体积传热系数。
   - nusselt-number：给 Nusselt 数，由它计算传热系数。
   - **gunn**：含颗粒相的 Eulerian 多相计算常用。
   - **ranz-marshall**：不含颗粒相的 Eulerian 多相计算常用。
   - **hughmark**：Ranz-Marshall 向更宽 Re 范围的扩展。
   - tomiyama：较低 Re 的气泡流常用。
   - none：忽略两相间传热。
   - user-defined：UDF 自定义关联式。
   - **fixed-to-sat-temp**：所有传向相界面的热量都用于传质时模拟传热，假定传质中 To-Phase 温度等于饱和温度；**仅当 Multiphase Model 的 Models 标签中 Boiling 未启用时可用**。
   - **two-resistance**：打开 Two Resistance Model 对话框，对两相分别指定传热系数关联式（也可逐相选下列子模型）：
     - **time-scale**：模拟气相-界面传热系数，假定气相通过快速蒸发/冷凝保持饱和温度；选中后自动弹出 Time Scale Model，须给正的 Return-to-Saturation Time Scale（式 14.396）；**使用蒸发-冷凝传质模型时推荐**。
     - **zero-resistance**：某相选用后该相温度等于界面温度；**不可对两相传热系数同时选 zero-resistance**。
   - **Note**（`#L90001`）：多个沸腾机制并存（如沸腾耦合非均相 PBM）时，对含沸腾传质的相对**不推荐** two-resistance 传热选项，可能得出错误解；应改用 TUI 启用的 two-resistance boiling framework（见 §26.5.9 `#L90765-#L90767`）。
2. 设热边界条件：多数边界逐相给热条件，少数边界按混合物给（详见 §26.2.11 边界条件分配）。

## 相关
- [[FluentEulerian模型湍流与传热设置]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[Ansys Fluent User's Guide]]
