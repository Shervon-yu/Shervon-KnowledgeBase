---
type: concept
title: Fluent增强正交质量-综合度量与启用要求
question: Fluent 的增强正交质量（Enhanced Orthogonal Quality）综合哪些度量、最适合评价什么单元，用什么命令启用，取值范围和有效单元条件是什么？
description: 依据 §6.3.3.4：增强正交质量综合面正交性、局部边处形状不良度量与各面法向变化，最适于薄 prism 单元；report/enhanced-orthogonal-quality? 启用且生成/写出文件时须启用；原文称范围约 −1 到 1、理想近 1、有效单元要求 >0。
aliases: [Enhanced Orthogonal Quality, report/enhanced-orthogonal-quality, thin prism cells]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Orthogonal Quality 增强定义）
    lines: "#L19898-#L19908"
related: ["[[Fluent正交质量-分级表与简化关系]]", "[[FluentOrthoSkew-单元定义公式与边界规则]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent正交质量-分级表与增强定义"]
updated: 2026-12-31
---

# Fluent增强正交质量-综合度量与启用要求

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Orthogonal Quality 的增强定义部分（#L19898-#L19908）

## 单点断言

Enhanced Orthogonal Quality 是把面正交性、局部边处单元形状不良度量与各面法向变化综合起来的**增强正交质量定义**，对评价**薄 prism 单元（thin prism cells）最佳**；它不是仅由简单 `1 − Inverse Orthogonal Quality` 关系就能替代的单一向量比（§6.3.3.4 #L19894、#L19900、#L19906）。

## 依据

- **综合的三类度量**（#L19900、#L19906）：
  1. 面相对于“单元质心→面质心”向量与“单元质心→相邻单元质心”向量的正交性；
  2. 检测局部边处单元形状不良（如 twisting、concavity）的度量；
  3. 可由该单元各面构造出的面之间法向变化（variation of normals）。
- **启用命令**：文本命令 `report/enhanced-orthogonal-quality?` 启用增强定义（#L19900）。
- **生成/写出时要求**：生成与写出文件数据时必须确保已启用增强正交质量度量（#L19902）。
- **取值范围与有效单元**：原文称范围从 **−1 到 1**，理想条件下接近 **1**；有效单元要求质量 **> 0**（#L19908）。

## 适用范围与边界

- 原文 L19908 称范围 −1 到 1，但紧随的表 6.2 只给 0 到 1 的取值档；负值区分级未给出，不补齐（#L19908、#L19910-#L19925）。
- 增强定义须在**生成和写出网格数据时**已启用；仅在查看时切换命令不能视为对已有文件质量的事后重算（#L19902）。
- 0 为 degenerate；有效单元需 >0。常规分级表与简化关系见 [[Fluent正交质量-分级表与简化关系]]；Inverse 的具体向量公式见 [[FluentOrthoSkew-单元定义公式与边界规则]]。

## 相关

- [[Fluent正交质量-分级表与简化关系]]：Orthogonal Quality = 1 − Inverse 与表 6.2。
- [[FluentOrthoSkew-单元定义公式与边界规则]]：面法向/质心向量与 Ortho Skew 公式。
- [[FluentCheckQuality-默认指标与详细级别]]：质量报告入口与默认指标。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
