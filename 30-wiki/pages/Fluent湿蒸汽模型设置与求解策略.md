---
type: concept
title: Fluent湿蒸汽模型设置与求解策略
question: Fluent 湿蒸汽模型的选项、边界与初始化量、解限默认值有哪些？
description: 湿蒸汽模型启用与求解器兼容、液滴生长模型、状态方程/RGP 表、滞止条件、分区相变、边界与初始化的液态质量分数/液滴数密度、静温与湿度解限，以及收敛与 UDWSPF 专页入口。
aliases: ["湿蒸汽模型选项", "Wet Steam", "RGP表湿蒸汽"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.7
    lines: "#L92083-#L92308"
related: ["[[Fluent湿蒸汽收敛调试流程]]", "[[Fluent湿蒸汽UDWSPF编写与编译加载流程]]", "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湿蒸汽模型设置与求解策略

> 覆盖：《Ansys Fluent User's Guide》§26.7（#L92083-#L92308）。页型：P-04 查表页。

## 查询对象与口径
查询键为湿蒸汽模型选项、边界/初始化字段与上下限。

## 键值表


### 定义

湿蒸汽模型在 Multiphase Model 对话框勾 **Wet Steam** 启用，**压力基与密度基求解器均可用**（Setup → Models → Multiphase → Edit...）；与模拟汽轮机转静部件的 General Turbo Interfaces（GTI）兼容（《Ansys Fluent User's Guide》§26.7 `#L92083-#L92141`）。理论见 Theory Guide 的 Wet Steam Model。

### 模型选项（§26.7 `#L92097-#L92137`）

1. **液滴生长公式**（TUI）：`define/models/multiphase/wet-steam/set/droplet-growth-rate`；默认 **Young's formula**，可切 **Hill's formula** 并设建模参数。
2. **维里状态方程（EOS）**（TUI）：`define/models/multiphase/wet-steam/set/virial-equation`；默认 **Vukalovich**，可切 **Young**；选定后同时决定蒸汽热力学性质关联式。
3. **RGP 表替代**：可用 Real Gas Property 表定义蒸汽热力学状态与物性（制作见 Using Real Gas Property (RGP) Table Files）。载入：User-Defined → User-Defined → Read Table...，或 TUI `file/table-manager/read-rgp-file`。湿蒸汽模型**无需**从表创建 RGP 材料或把 RGP 数据嵌入 case，两选项保持默认即可（由 Table File Manager 的 Settings... 控制）。载入后绑定：`define/models/multiphase/wet-steam/set/rgp-tables`。
4. **滞止条件**：`define/models/multiphase/wet-steam/set/stagnation-conditions`（理论见 Computing Stagnation Conditions for the Wet Steam Model）。
5. **分区关闭相变**：`define/models/multiphase/wet-steam/set/zonal-phase-change`；可防多级汽轮机某阶段前出现冷凝；关闭相变的单元区域内 PBM/湿蒸汽输运方程源项在求解中置零。

### 边界、初始化与解限（§26.8.2.4 `#L93020-#L93046`）

- 启用后，入流/出流边界对话框、Solution Initialization 与 Patch 对话框出现两个场变量：**Liquid Mass Fraction**（湿度 wetness factor；干蒸汽进入时一般取 0）与 **Log10 (Droplets Per Unit Volume)**（一般取 0，表示无液滴进入）。
- **解限**：首次选湿蒸汽时提示把 **Minimum Static Temperature** 调到 **273 K**（内置蒸汽数据在 273 K 以下精度无保证；用自选物性函数时可调到数据允许值）：Solution → Controls Limits...。
- **最大湿度/液质量分数**默认 **0.1**；收敛过程中达到该限常见，最终会降到 0.1 以下。**不得超过 0.2**（模型基于低湿度假设；大于 0.1 时输运方程源项大、稳定性变差；多数喷管/汽轮机流湿度 <0.1）。修改用 TUI。

## 相关
- [[Fluent湿蒸汽收敛调试流程]]
- [[Fluent湿蒸汽UDWSPF编写与编译加载流程]]
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]
- [[Ansys Fluent User's Guide]]
