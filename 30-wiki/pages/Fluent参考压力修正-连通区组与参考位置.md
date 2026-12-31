---
type: concept
title: Fluent参考压力修正-连通区组与参考位置
question: Fluent 如何在无压力边界的封闭域中把表压场锚定到参考压力单元，连通区组如何划分，参考位置与旧版 case 如何设置？
description: 依据 §8.15，说明参考压力单元默认在 (0,0,0) 最近单元，每次迭代后从整个表压场减去其压力；连通组判定边界类型、2020 R2 前旧方法 TUI 切换及 patch 压力后的影响。
aliases: [参考压力, reference pressure, 参考压力位置, 表压漂移, reference-pressure-method]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.15
    lines: "#L51746-#L51777"
related: ["[[Fluent操作压力-按密度关系与马赫数选取]]", "[[Fluent区域补丁-Patch不改迭代计数与补丁对象]]", "[[Fluent操作密度与修正压力定义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent参考压力修正-连通区组与参考位置

## 核心口径

对**不涉及任何压力边界**的不可压流或（稳态）可压缩流 cell zone/zone 组，Fluent 在每次迭代后用**参考压力位置所在或最近的单元**的压力减去整个表压场，使该单元表压恒为 0，避免表压场“漂浮”（§8.15，`#L51746-#L51777`）。该参考压力单元是**单元**而非节点。

## 连通区组（默认方法，Release 2020 R2 起）

- Fluent 识别**连通（connected）与断开（disconnected）**流体区：两个 zone 之间流体可通过 **interior、fan、porous-jump、radiator、rans-les-interface、overset** 边界或**共享 mesh interface** 即为连通（`#L51760-#L51761`）。
- **每组连通区各用一个唯一参考压力单元**，并各减一个值；某组存在压力边界**不影响**其他组仍做压力修正；右侧带压力出口的组不调整（示例 Fig 8.38：两个 lid-driven 封闭腔各成一组被修正，带 pressure outlet 的通道组不修正）（`#L51762-#L51766`）。
- 参考压力位置默认 **(0,0,0)**；可在 **Setup → Cell Zone Conditions → Operating Conditions…** 改 **Reference Pressure Location (X,Y,Z)**，如放到绝对静压已知点以与实验对比（`#L51768-#L51772`）。
- TUI `define → operating-conditions → used-ref-pressure-location` 打印各参考压力单元中心坐标、形成组数、将作压力修正的组数以及各组 cell zone IDs（`#L51774-#L51776`）。

## 旧版 case 与 patch 注意

- 2020 R2 之前的默认方法假定所有 cell zone 连通（全 case 只用一个参考压力单元），且存在压力边界时任何位置都不做压力修正。旧 release 建的 case 可执行 TUI `define → operating-conditions → reference-pressure-method 2` 改用连通/断开区组方法，以获得最准确静压（`#L51774-#L51777`）。
- **patch 压力注意**：对不可压流或稳态可压缩流 patch 压力场后，任何封闭域都会减去参考压力，因此压力场会偏离用户指定值（`#L51753`）。

## 边界提示

- 出处：[[Ansys Fluent User's Guide]] §8.15；相关操作压力见 [[Fluent操作压力-按密度关系与马赫数选取]]。
