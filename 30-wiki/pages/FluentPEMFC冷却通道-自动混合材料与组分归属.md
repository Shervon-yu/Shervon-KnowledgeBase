---
type: concept
title: FluentPEMFC冷却通道-自动混合材料与组分归属
question: Fluent PEMFC 启用冷却通道建模后会自动创建什么混合材料，冷却液组分在哪些区域起作用？后续还需设置哪些物性和边界？
description: 依据 §32.1.6.7：启用 Enable Coolant Modeling 自动创建由氢、氧、水蒸气、冷却液与氮组成的 pem+cool-mixture 混合材料；冷却液组分只在冷却通道内质量分数为 1 且不影响其他流体区的气相；其他气相混合物的物性自动设为 ideal-gas-mixing-law，其余 coolant-liquid 物性与进/出口边界须用户补设。
aliases: [PEMFC coolant channel, pem+cool-mixture, PEMFC冷却通道建模]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.7
    lines: "#L99580-#L99596"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[FluentPEMFC后处理-UDS与UDM分配速查]]", "[[FluentPEMFC接触电阻-单侧施加与加倍规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC冷却通道-自动混合材料与组分归属

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.7（#L99580-#L99596）

## 单点断言

在 PEMFC 中启用 **Enable Coolant Modeling** 会自动创建名为 **`pem+cool-mixture`** 的混合材料，包含 **hydrogen、oxygen、water-vapor、coolant-liquid、nitrogen**；其中冷却液组分**只在冷却通道内质量分数为 1，对其他流体区的气相没有影响**，气相区其他混合物物性自动设为 **ideal-gas-mixing-law**（`#L99588-#L99590`）。

## 依据与设置步骤

1. 在 Advanced 选项卡的 Advanced Setup 选择 **Coolant Channel**；从 Zone(s) 选择一个或多个冷却通道区域；填写 **Coolant Density**（`#L99582-#L99586`）。
2. 选择 **Enable Coolant Modeling**；这会自动创建上述 `pem+cool-mixture` 材料，并触发相关物性设定（`#L99588`）。
3. 该冷却液组分的质量分数仅在冷却通道中为 1，不影响其他流体区气相；这反映在混合物组成与混合物的密度指定方法中；所有其他气相流道混合物物性自动设为 `ideal-gas-mixing-law`（`#L99590`）。
4. 用 `Create/Edit Materials` 为新的流体材料 **coolant-liquid** 设定其余材料物性（`#L99594`）。
5. 用标准边界条件对话框设置冷却通道的入口与出口条件（`#L99596`）。

## 适用范围与边界

- 本页只针对 §32.1 PEMFC 附加模块的 Advanced → Coolant Channel 设置；§32.2 的 Fuel Cell and Electrolysis 在 Advanced 中也是启用 coolant channel(s)，但其做法是改变混合物以加入原本缺失的 cooling species，并要填写密度、比热、导热系数和黏度（`#L100625-#L100647`），不可与 §32.1 自动创建 `pem+cool-mixture` 的规则混写。
- 本页不推断 `pem+cool-mixture` 其他未列出的物性默认值；原文只明确这些气相物性设为 `ideal-gas-mixing-law`，并要求用户设置 coolant-liquid 其余物性。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：PEMFC Model 选项卡各选项。
- [[FluentPEMFC后处理-UDS与UDM分配速查]]：启用冷却通道时相关 UDF/材料与后处理字段。
- [[FluentPEMFC接触电阻-单侧施加与加倍规则]]：同一 Advanced 选项卡的另一项设置。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.7。
