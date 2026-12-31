---
type: concept
title: Fluent正交质量-分级表与简化关系
question: Fluent 的 Orthogonal Quality 如何由 Inverse Orthogonal Quality 换算、在哪里报告，表 6.2 各取值档对应什么单元质量？
description: 依据 §6.3.3.4：Orthogonal Quality = 1 − Inverse Orthogonal Quality，可由 Quality 选项或 General 任务页 Report Quality 报告；表 6.2 从 1（orthogonal）到 0（degenerate）按 7 档分级。
aliases: [Orthogonal Quality, Inverse Orthogonal Quality, 表6.2, 正交质量分级]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Orthogonal Quality）
    lines: "#L19882-#L19925"
related: ["[[Fluent增强正交质量-综合度量与启用要求]]", "[[FluentOrthoSkew-单元定义公式与边界规则]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent正交质量-分级表与增强定义"]
updated: 2026-12-31
---

# Fluent正交质量-分级表与简化关系

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Orthogonal Quality（#L19882-#L19925）

## 查询对象与口径

查询 Fluent 报告的正交质量**分级表与换算关系**。简化关系为 **Orthogonal Quality = 1 − Inverse Orthogonal Quality**（#L19894）；可通过 ribbon 的 `Quality` 选项或 solution mode `General` 任务页 `Report Quality` 按钮报告（#L19896）。增强定义的度量与启用要求另页见 [[Fluent增强正交质量-综合度量与启用要求]]。

## 键值表

### 换算

| 键 | 对应值/关系 | 出处 |
|---|---|---|
| Orthogonal Quality | $1-\text{Inverse Orthogonal Quality}$ | #L19894 |

### 表 6.2：Orthogonal Quality 与 Cell Quality（#L19910-#L19925）

| Orthogonal Quality 取值 | Cell Quality |
|---|---|
| 1 | orthogonal |
| 0.9–<1 | excellent |
| 0.75–0.9 | good |
| 0.5–0.75 | fair |
| 0.25–0.5 | poor |
| >0–0.25 | bad (sliver) |
| 0 | degenerate |

## 未定项

- 表 6.2 只列 0 到 1 的取值档；增强定义段落另称范围为 −1 到 1，负值区间分级未列出，不能补齐（#L19908、#L19910-#L19925）。
- Inverse Orthogonal Quality 的具体向量点积/余弦公式见 [[FluentOrthoSkew-单元定义公式与边界规则]]；不要仅凭简化关系推导增强定义的全部取值（#L19894、#L19900）。

## 相关

- [[Fluent增强正交质量-综合度量与启用要求]]：增强定义的综合度量、适用单元与启用条件。
- [[FluentOrthoSkew-单元定义公式与边界规则]]：面法向/质心向量与 Ortho Skew 公式。
- [[FluentCheckQuality-默认指标与详细级别]]：`Mesh → Check Quality` 的报告口径与详细级别。
- [[Fluent网格质量评价指标]]：求解器侧质量指标页。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 Orthogonal Quality 原文。
