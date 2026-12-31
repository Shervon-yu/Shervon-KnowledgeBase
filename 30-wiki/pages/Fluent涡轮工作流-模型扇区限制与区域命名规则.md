---
type: concept
title: Fluent涡轮工作流-模型扇区限制与区域命名规则
question: Fluent 涡轮工作流创建 CFD 模型时扇区数如何限制与估算，创建后区域名称会怎样变化？
description: §14.1.6：Apply Sector Number Restriction 把建模扇区数限制为实际叶片数的因子；Estimate Number of Sectors 可按旋转轴与两周期面夹角估算；创建后区域名追加扇区号，即使单扇区亦是如此（如 passage_01）。
aliases: [Create CFD Model, Apply Sector Number Restriction, Estimate Number of Sectors, 扇区数限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.1（整节）
    lines: "#L57775-#L58431"
  - book: Ansys Fluent User's Guide
    section: §14.1.6 Creating the CFD Model
    lines: "#L58113-#L58155"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]", "[[Fluent涡轮组件-叶排行数范围与TipGap默认规则]]", "[[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮工作流-模型扇区限制与区域命名规则

## 定义

`Create CFD Model` 根据前面各任务的输入正式生成涡轮机械的三维 CFD 模型，并在图形窗口预览；需目视确认模型构建正确（§14.1.6 #L58113-#L58115）。

## 参数与规则

- **Axis of Rotation**：指定生成模型所用旋转轴（#L58121）。
- **Apply Sector Number Restriction**：决定是否限制建模叶片扇区数；启用后模型叶片扇区数只能是实际叶片数的因子（#L58123）。
- **Estimate Number of Sectors**：按导入几何、旋转轴与两个周期面之间的夹角估算扇区数（#L58125-#L58131）。估算值可能不同于 Describe Component 中先前填写值；若不同，应持久化相应修改并回到 `Describe Component` 更正（#L58129-#L58131）。
- **Number Sectors in 360**：360° 整圈几何的叶片扇区数（#L58133）。
- **# Blades Per Sector**：给定扇区中的叶片数（#L58135）。
- **# Sectors to Model** 与每行 **Angle Offset**：指定每行建模的通道数/扇区数和绕指定轴的角度偏移，可按需只建小部分、大切块或整台机器（#L58137）。
- 输入任一值后图形窗口出现预览，但不一定已更新任务；点击 **Create CFD Model** 才应用（#L58139-#L58143）。

## 区域命名与编辑

- 任务更新后，**所有区域名称追加扇区号**，即使只有一个扇区也如此，例如 `passage` 变为 `passage_01`、`passage_02`（#L58145-#L58147）。
- 若需修改，点击 **Revert and Edit**（不是普通 Edit），改后 **Update** 或 **Cancel**（#L58149）。
- 若已完成 `Define Turbo Regions and Zones`，之后又需要编辑 `Map Regions`，必须先对 `Create CFD Model` 执行 **Revert and Edit**（#L58151-#L58153；亦见 §14.1.5 #L58107-#L58109）。

## 适用范围与边界

- 本页针对 `Create CFD Model` 的扇区限制/估算与命名；`Associate Mesh` 中按行名/行号改 cell/face zone 名是另一套命名规则（§14.1.4 #L58021-#L58031），不要与本任务的扇区号后缀混淆。
- 估算值来自导入网格的几何信息，可能与组件描述阶段填写的叶片数不一致；手册要求以持久化后的一致性为准（#L58129-#L58131）。

## 相关

- [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]
- [[Fluent涡轮组件-叶排行数范围与TipGap默认规则]]
- [[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]
- [[Ansys Fluent User's Guide]]
