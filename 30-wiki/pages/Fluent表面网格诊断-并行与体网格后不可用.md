---
type: concept
title: Fluent表面网格诊断-并行与体网格后不可用
question: Fluent 的 Evaluate Surface Quality 会自动标出什么，哪些表面诊断在分布式网格并行下不支持，体网格生成后该选项为何不可用及如何处理？
description: 依据 §6.3.1：Evaluate Surface Quality 在控制台打印评估摘要并自动在图形窗口标出劣质面；网格分布式时 free surfaces、multiple faces、self intersections 等表面诊断不支持并行；体网格生成后选项置灰，如之后还需表面网格可 agglomerate 或保存后读回 Fluent Meshing。
aliases: [Evaluate Surface Quality, surface diagnostics, distributed mesh, parallel diagnostics]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.1（Diagnostics 工具）
    lines: "#L19642-#L19648"
related: ["[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent并行计算与平台MPI限制]]", "[[Fluent网格与求解模式切换限制]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面网格诊断-并行与体网格后不可用

> 覆盖：《Ansys Fluent User's Guide》§6.3.1 Diagnostics 工具（#L19642-#L19648）

## 查询对象与口径

`Evaluate Surface Quality` 的诊断反馈与可用性（§6.3.1 #L19642-#L19648）。

## 键值表

| 键（查询项） | 值（手册规定） | 出处 |
|---|---|---|
| 执行后控制台输出 | 打印表面质量评估摘要（summary of the surface quality evaluation） | #L19642 |
| 执行后图形窗口反馈 | 自动以 marks 显示劣质面（poor-quality marked faces） | #L19644 |
| 分布式网格下不支持并行的表面诊断 | free surfaces、multiple faces、self intersections 等 | #L19648 |
| 表面诊断何时需要 | 生成体网格之前（体网格生成时网格会 distributed） | #L19648 |
| 体网格生成后的 `Evaluate Surface Quality` | 不再需要表面诊断，选项变灰不可用 | #L19648 |
| 之后仍需表面网格的两条路 | agglomerate 网格；或保存网格并重新读回 Fluent Meshing | #L19648 |

## 适用范围与边界

- “不支持并行”限定为网格已 distributed 时的某些表面诊断（如 free surfaces、multiple faces、self intersections 等），不是所有并行操作或所有表面质量评估项（#L19648）。
- `Evaluate Surface Quality` 置灰与体网格后网格分布式及表面诊断仅需在体网格前做有关；重新获得可做表面诊断的表面网格需 agglomerate 或保存重读（#L19648）。
- 质量报告入口见 [[FluentCheckQuality-默认指标与详细级别]]；并行一般限制见 [[Fluent并行计算与平台MPI限制]]。

## 相关

- [[FluentCheckQuality-默认指标与详细级别]]：体网格质量报告入口与详细级别。
- [[Fluent并行计算与平台MPI限制]]：Fluent 并行环境的一般限制。
- [[Fluent网格与求解模式切换限制]]：meshing 与 solution 模式间网格状态边界。
- [[Fluent网格质量评价指标]]：网格质量评价背景。
- [[Ansys Fluent User's Guide]]：§6.3.1 原文。
