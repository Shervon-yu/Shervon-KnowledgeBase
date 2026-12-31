---
type: concept
title: FluentCheckQuality-默认指标与详细级别
question: Fluent Meshing 的 Mesh → Check Quality 默认报告哪些指标，何时执行，/mesh/check-quality-level 设为 1 会额外报告什么？
description: 依据 §6.1.14：Mesh → Check Quality 在控制台打印体网格质量，应转到 solution mode 或写出 mesh/case 前执行；默认报告 orthogonal quality 与 Fluent aspect ratio；先设 /mesh/check-quality-level 为 1 还会报告 cell squish、skewness 等。
aliases: [Check Quality, /mesh/check-quality-level, Report Quality]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.14
    lines: "#L18895-#L18909"
related: ["[[Fluent网格检查-负体积零面积与右手系判据]]", "[[FluentSquish-面与单元定义公式]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[Fluent正交质量-分级表与简化关系]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCheckQuality-默认指标与详细级别

> 覆盖：《Ansys Fluent User's Guide》§6.1.14（#L18895-#L18909）

## 查询对象与口径

查询 Meshing Mode 的 `Mesh → Check Quality`：在控制台打印体网格质量，用于转入 solution mode 或写出 mesh/case 文件前评估（#L18897-#L18903）。

## 键值表

| 键 | 规则 / 取值 | 出处 |
|---|---|---|
| 建议执行时机 | 转到 solution mode 或写出 mesh/case 文件之前 | #L18897 |
| 默认报告指标 | 与 solution mode 的 `General` 任务页 `Report Quality` 按钮报告的质量对应：**orthogonal quality** 与 **Fluent aspect ratio** | #L18907、#L18909 |
| `/mesh/check-quality-level` | 在执行 `Mesh → Check Quality` **前**设为 **1** | #L18909 |
| 级别 1 的增补指标 | 在 orthogonal quality、Fluent aspect ratio 之外，还报告 **cell squish**、**skewness** 等更多质量度量 | #L18909 |

## 未定项

- 手册本段未列 `/mesh/check-quality-level` 的其他级别取值或级别 1 的完整字段清单；不要由“1”外推 0/2 的行为（#L18909）。
- `Mesh → Check Quality` 是质量报告，不等同于 `Mesh → Check` 的连通性/负体积/右手系检查；后者见 [[Fluent网格检查-负体积零面积与右手系判据]]。

## 相关

- [[Fluent网格检查-负体积零面积与右手系判据]]：Mesh Check 的检查项与异常含义。
- [[FluentSquish-面与单元定义公式]]：级别 1 增报的 squish 定义。
- [[Fluent网格偏斜度-取值分级速查]]：级别 1 增报的 skewness 分级。
- [[Fluent正交质量-分级表与简化关系]]：正交质量分级与简化换算。
- [[Ansys Fluent User's Guide]]：§6.1.14 原文。
