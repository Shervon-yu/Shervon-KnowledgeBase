---
type: concept
title: FluentVBM启用条件-仅3D并行且不支持多相无黏
question: Fluent VBM 通过什么命令或对话框启用，要求哪些网格、求解模式与物理模型前提，哪些流动模型会阻止启用？
description: §18.5：VBM 可由 VBM Rotor Inputs 对话框或 TUI `define/models/virtual-blade-model/enable?` 启用；仅 3D 与 Parallel 模式可用，Serial 选项已弃用；必须先设置/读入有效 Fluent case 或 mesh 文件；与多相流及无黏流不兼容，若其中任一激活，Fluent 阻止启用并警告。
aliases: [Enable VBM, VBM compatibility, VBM 启用, virtual-blade-model/enable]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.5 Enabling the VBM
  lines: "#L69074-#L69091"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]", "[[Fluent求解模式与分析能力范围]]", "[[Fluent多相流模型设置流程与体积分数格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM启用条件-仅3D并行且不支持多相无黏

## 启用入口

- Fluent VBM 可通过 **VBM Rotor Inputs 对话框**或文本用户界面（TUI）启用（§18.5 #L69076）。
- Fluent Console 中启用命令：`define/models/virtual-blade-model/enable?`（#L69078）。

## 硬性前提

- **仅支持三维（3D）与并行（Parallel）模式**；Serial 选项已弃用（deprecated）（#L69082-#L69084）。
- 必须先设置或读入一个有效的 Ansys Fluent **case 文件或 mesh 文件**，VBM 才能启用（#L69086）。

## 不兼容模型

- VBM 当前兼容性有限：**不能用于多相流（multiphase）或无黏流（inviscid）**（#L69090）。
- 若多相流或无黏流中任一已激活，Fluent 会阻止 VBM 启用，并在 Console 或弹窗中显示警告消息（#L69090）。
- 因此启用 VBM 前应确认求解器为 3D 并行、已读入 case/mesh、且多相与无黏均未启用。

## 相关

- [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]
- [[Fluent求解模式与分析能力范围]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
