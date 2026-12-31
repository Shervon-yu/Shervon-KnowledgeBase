---
type: concept
title: Fluent内禀FSI-结构模型支持的单元类型与多面体排除
question: Fluent 内禀 FSI 的结构模型在 2D 和 3D 中分别支持哪些单元类型，为什么不支持多面体单元，用 Fluent 网格模式生成的 hexcore 网格为何也不适用？
description: 用户指南 §28.1（P-01 单点断言，L93628-L93632）：结构模型在 2D 仅支持四边形和/或三角形单元，在 3D 仅支持六面体、四面体、楔形和/或金字塔单元，不支持多面体单元；该限制只针对固体区。用 Fluent Meshing 网格模式生成的 hexcore 网格因含少量多面体单元而不适用于结构模型。
aliases: [intrinsic FSI cell types, structural model polyhedral cells, hexcore structural mesh, 内禀FSI单元限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.1
    lines: "#L93622-#L93681"
related:
  - "[[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent网格质量评价指标]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-结构模型支持的单元类型与多面体排除

> 覆盖：《Ansys Fluent User's Guide》§28.1（#L93622-#L93681）

## 定义

Fluent 内禀 FSI 的结构求解器受单元类型限制：结构模型只支持特定的 2D/3D 单元，且该限制**仅适用于固体区（solid zones）**（《Ansys Fluent User's Guide》§28.1，#L93628）。

## 支持的单元类型（判据表）

| 维度 | 结构模型支持的单元类型 | 明确不支持 | 出处 |
|---|---|---|---|
| 2D | 四边形（quadrilateral）和/或三角形（triangular） | —（原文仅列支持项） | §28.1，#L93628 |
| 3D | 六面体（hexahedral）、四面体（tetrahedral）、楔形（wedge）和/或金字塔（pyramid） | 多面体（polyhedral） | §28.1，#L93628 |
| 限制对象 | 仅固体区（solid zones） | — | §28.1，#L93628 |

原文明确：“The structural model does not support polyhedral cells. This applies only to the solid zones.”（#L93628）。

## 网格生成方式的影响

- 若用 Fluent 的 meshing mode 生成 **hexcore** 网格，所得网格**不适用于**结构模型，因为这类网格含有少量多面体（polyhedral）单元（#L93632，Note）。
- 因此不能仅凭 hexcore 以六面体为主就认为可用于内禀 FSI；需确认固体区不含被排除的单元类型。

## 适用范围与边界

- 该单元类型限制只针对结构模型的固体区；流体区网格类型限制由其他章节规定，本页不外推（#L93628）。
- 多面体单元与 hexcore 的排除是同一原因链：结构模型不支持多面体，而 hexcore 含少量多面体，故不适用（#L93628、#L93632）。
- 除单元类型外，内禀 FSI 还限制壁面对、动网格选项、UDF、单位制与 Workbench 运行方式，见 [[Fluent内禀FSI-限制与不支持功能速查]]。

## 相关

- [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]：单向/双向、稳态/瞬态选择。
- [[Fluent内禀FSI-限制与不支持功能速查]]：其余不兼容项清单。
- [[Fluent内禀FSI-完整设置流程]]：启用结构模型与定义固体区的完整步骤。
- [[Fluent网格质量评价指标]]：网格质量与单元形态的通用评价。
- [[Ansys Fluent User's Guide]]：出处原书。
