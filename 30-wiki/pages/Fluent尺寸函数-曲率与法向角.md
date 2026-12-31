---
type: concept
title: Fluent尺寸函数-曲率与法向角
question: 曲率尺寸函数里 Normal Angle 是什么？为什么不能设得太大？
description: 依据 §7.2.1.1，曲率尺寸的 Normal Angle 是单元边允许跨越的最大角度；设得过大单元数减少但几何描述被过度拉伸；5° 到 90° 约对应 18 段。
aliases: [curvature sizing, 法向角, Normal Angle]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.1.1
    lines: "#L20580-#L20703"
related: ["[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent尺寸函数-邻近间隙与面邻近选项]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent尺寸函数-曲率与法向角

> 覆盖：《Ansys Fluent User's Guide》§7.2.1.1（`#L20580-#L20703`）

## 单点断言

**Normal Angle（法向角）**限制一条单元边在曲面上允许跨越的最大角度：角度越小，曲率处网格越细；设得过大时单元数虽减少，但曲面的几何表示被过度拉伸、误差增大。

## 依据

- 曲率尺寸函数按曲率自动细化，Normal Angle 是相邻边界面法向间允许的最大转角；Fluent 按该角度在曲率区插入分段（类同弦高控制）（`#L20592` 起）。
- 默认法向角为 **18°**（Create Defaults，`#L20864-#L20878`）。
- 文档示例：**5°→90° 约对应 18 段**的曲率离散；设得过大导致过度拉伸（`#L20652`）。
- Normal Angle 可用自动计算值也可用户指定（`#L20640-#L20658`）。

## 边界

- 曲率函数通常按 Soft 使用；与邻近/其他函数冲突规则见 [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]。
- 过小角度会使表面与体网格数量急剧上升，应结合整体单元预算权衡。

## 相关

- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]
- [[Fluent尺寸函数-邻近间隙与面邻近选项]]
- [[Fluent网格质量评价指标]]
