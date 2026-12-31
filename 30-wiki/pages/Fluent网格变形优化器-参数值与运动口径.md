---
type: concept
title: Fluent网格变形优化器-参数值与运动口径
question: Fluent 网格变形优化器中参数值的单位与生效方式是什么，多个运动同时作用于一个非结构控制点时总位移如何计算？
description: 依据用户指南 §48.5，说明参数值对平移/径向是米、对旋转是度（与 case 单位无关），并分手动/workbench 与内置优化器解释用法，以及多运动位移从原始位置分别计算后求和、顺序无关。
aliases: [morpher parameter values, motion settings, multiple motions displacement]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132568-#L132650"
related: ["[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-控制点分布选型]]", "[[Fluent网格变形优化器-目标函数定义口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-参数值与运动口径

> 覆盖：《Ansys Fluent User's Guide》§48.5 Deformation/Motion Settings 页（`#L132568-#L132650`）。

## 单点断言

参数值（Parameter value）是定义运动的量级：**平移与径向运动以米为单位，旋转以度为单位，无论 case 单位如何**（`#L132568-#L132626`）。当单个非结构控制点关联多个运动时，**每个运动的合位移都从原始位置出发计算，再把各位移相加，因此运动创建顺序不影响控制点最终位置**（`#L132626-#L132650`）。

## 依据

- 可用性：Parameter Values 组只在 Optimizer 下拉为 none 或 workbench 时可编辑；内置优化器下参数值由优化器调整（`#L132568-#L132626`）。
- 参数值可为常数、表达式或输入参数；值为 0 表示对应控制点静止；Bounds... 可设每个参数 Min/Max（`#L132568-#L132626`）。
- Regular 控制点 Motion Settings...：选区域、控制点（ID 列表/鼠标探针/索引分组 i,j,k）、参数与 Translation Direction X/Y/Z；可 Read/Write ASCII；设完 Apply（`#L132626-#L132650`）。
- Unstructured 控制点 Motion Settings...：选 Parameter 后设 Type = Translation（需 Direction）或 Rotation/Radial about point/axis（需 Axis Origin 与 Axis Direction），按需选控制点，Create/Modify/Delete，可 Summary/Write（`#L132626-#L132650`）。
- 内置优化器下：参数值为各参数提供方向与范围，优化器确定幅值（`#L132650-#L132664`）。

## 适用范围与边界

- 手动/Workbench 模式下用 Deform 应用当前设置；Check 打印网格检查报告（不反映未点 Deform 的设置）；Reset 恢复原始网格（`#L132650-#L132664`）。
- 优化器收敛判据、收敛属性与 Maximum Number of Designs / Maximum Iterations per Design 见 [[Fluent网格变形优化器-优化器设置与文件默认值速查]]。

## 相关

- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：完整流程。
- [[Fluent网格变形优化器-控制点分布选型]]：Regular（仅平移）与 Unstructured（含旋转/径向）。
- [[Fluent网格变形优化器-目标函数定义口径]]：优化器为何与手动模式不同。
