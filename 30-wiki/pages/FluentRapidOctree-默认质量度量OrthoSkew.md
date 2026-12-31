---
type: concept
title: FluentRapidOctree-默认质量度量OrthoSkew
question: Fluent 使用 Rapid Octree mesher 时，默认的网格质量度量改成什么？
description: 依据 §6.3.3.4：使用 Rapid Octree mesher 时，质量度量默认改为 ortho skew（Ortho Skew）。
aliases: [Rapid Octree, ortho skew default, Octree mesher quality]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Rapid Octree）
    lines: "#L20136-#L20136"
related: ["[[FluentOrthoSkew-单元定义公式与边界规则]]", "[[FluentOrthoSkew-面定义公式]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["FluentOrthoSkew-单元与面公式及边界忽略规则"]
updated: 2026-12-31
---

# FluentRapidOctree-默认质量度量OrthoSkew

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4（#L20136）

## 单点断言

使用 **Rapid Octree mesher** 时，质量度量默认改为 **ortho skew（Ortho Skew）**（§6.3.3.4 #L20136）。

## 依据

- 原文该段仅说明 Rapid Octree 的默认质量度量切换为 ortho skew（#L20136）。
- Ortho Skew 的单元公式/汇总/边界规则见 [[FluentOrthoSkew-单元定义公式与边界规则]]；面的逐边公式见 [[FluentOrthoSkew-面定义公式]]（#L20090-#L20136）。

## 适用范围与边界

- 该默认切换只针对原文点名的 Rapid Octree mesher；不要外推到其他 mesher 或所有质量报告（#L20136）。
- 原文本段未给切换后的阈值或分档；质量报告的一般默认指标（orthogonal quality、Fluent aspect ratio）须按各自入口判断，见 [[FluentCheckQuality-默认指标与详细级别]]（#L18907-#L18909）。

## 相关

- [[FluentOrthoSkew-单元定义公式与边界规则]]：单元 Ortho Skew 定义与规则。
- [[FluentOrthoSkew-面定义公式]]：面 Ortho Skew 定义。
- [[FluentCheckQuality-默认指标与详细级别]]：Check Quality 的报告级别。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
