---
type: concept
title: Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置
question: Fluent 的 Fuel Cell and Electrolysis 模型允许用什么类型的区域模拟电流收集器？用流体区或固体区时各有什么自动处理与必须激活的设置，UDS Diffusivity 应设为什么？
description: 依据 §32.2.7：UDS 方程已不限于流体区，收集器可用固体、流体或多孔介质区模拟；用流体区时 Fluent 自动令速度为零并切断组分输运；用固体区时须在固体区激活 UDS-0 电势求解并指定电导率；UDS Diffusivity 必须设 user-defined cond::fuelcells，不得用 defined-per-uds。
aliases: [Fuel Cell current collectors, 燃料电池电流收集器模拟, cond::fuelcells, UDS扩散率设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.7
    lines: "#L100727-#L100745"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]", "[[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]", "[[FluentUDF与表达式已知限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置

> 覆盖：《Ansys Fluent User's Guide》§32.2.7（#L100727-#L100745）

## 单点断言

在 Fuel Cell and Electrolysis 模型中，电流收集器可以用**固体区、流体区或多孔介质区**模拟；若用**流体区**模拟固体收集器，Fluent 会自动把速度置零并切掉进入这些区的组分输运；若用**固体区**，则必须在这些固体区中激活电势 **UDS-0** 的求解并指定固体材料电导率；此外 **UDS Diffusivity 必须设为 user-defined（`cond::fuelcells`），不得使用 `defined-per-uds`**（`#L100729-#L100741`）。

## 依据与规则

- 过去 UDS 方程只能在流体区求解，该限制现已取消，因此收集器既可作固体区也可作流体区（`#L100729`）。
- 用固体区作收集器的一个优点：组分方程的收敛不会被收集器内可能存在的偏斜网格拖累（`#L100729`）。
- 若用流体区模拟固体收集器：Fluent 自动把速度设为零，并切断流入这些区的组分输运（`#L100733`）。
- 若用固体区：需要在固体区激活电势 UDS-0 的求解；固体材料的 Electrical Conductivity 在 `Create/Edit Materials` 中赋值（`#L100733`）。
- **Important**：UDS Diffusivity 应设为 user-defined（`cond::fuelcells`）；不要用 `defined-per-uds`（`#L100741`）。
- 收集器也可模拟为多孔介质区，以允许收集器内存在质量与动量输运（`#L100745`）。

## 适用范围与边界

- 本页是 §32.2 Fuel Cell and Electrolysis 模型的规定；§32.1 PEMFC 附加模块在启用各向异性电导率时反而要求 `defined-per-uds`（见 PEMFC 各向异性电导率页），两者不可混用。
- “用固体区时必须激活 UDS-0”属于该模块；不要据此推断所有固体区的所有 UDS 都自动求解。
- 原文未规定收集器电导率的具体数值或孔隙率默认值；本页不补造。

## 相关

- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：Model 选项卡选项与适用条件。
- [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]：UDS-0 电势与电流密度 UDM 的编号。
- [[FluentUDF与表达式已知限制]]：UDF 与 user-defined 扩散率的通用边界。
- [[Ansys Fluent User's Guide]]：原书 §32.2.7。
