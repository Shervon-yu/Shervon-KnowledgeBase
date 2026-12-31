---
type: concept
title: FluentHexcore-Cartesian与Octree选型对照
question: 生成 hexcore 时该选 Cartesian 还是 Octree：需要核心延伸到远场边界、需要尺寸场驱动或追求生成速度时分别选哪种？
description: 依据 §7.11（P-05）：需把六面体核心延伸到远场边界或做局部加密区用 Cartesian（Max Cell Length）；需尺寸控制/尺寸场驱动、生成更快且不需核心划到边界用 Octree（Min Cell Length），size field 下无需 Buffer Layers。
aliases: [Hexcore Type选型, Cartesian vs Octree, hexcore什么时候用Octree]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.11
    lines: "#L27403-#L27533"
related: ["[[FluentHexcore-两种Type与BufferPeel层默认值]]", "[[FluentHexcore-DefineExtents扩展到域边界流程]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]"]
supersedes: []
updated: 2026-12-31
---

# FluentHexcore-Cartesian与Octree选型对照

> 覆盖：《Ansys Fluent User's Guide》§7.11（`#L27403-#L27533`）

## 选择任务与约束

在生成 Hexcore 网格前，按**是否需要让六面体核心延伸到计算域边界**、**是否需要尺寸场驱动**与**生成速度**三项约束在 Cartesian 与 Octree 间选择（§7.11.1–§7.11.3，`#L27403-#L27407`、`#L27489-#L27491`）。

## 候选 × 准则

| 准则 | Cartesian | Octree |
|:--|:--|:--|
| 需要把 hexcore 一直划到边界（远场/外流） | **支持**：Cartesian 可用 Define Hexcore Extents 与 Boundary Extents（`#L27569-#L27573`） | **不支持**（`#L27521`、`#L27657-#L27661`） |
| 已有定义好的尺寸控制或计算出的 size field | 使用局部面尺寸标记与 Max Cell Length 细分 | **支持**由尺寸控制或计算出的尺寸场驱动；此时网格尺寸由 size field 决定（`#L27547-#L27549`） |
| 生成速度 | 常规 | **更快**（`#L27489`） |
| 尺寸参数 | Max Cell Length，可 Compute 自动求最优（`#L27517-#L27527`） | Min Cell Length，联动 scoped sizing 全局最小（`#L27529-#L27531`） |
| Buffer Layers | 默认 1，取 0 可能质量差（`#L27535-#L27537`） | size field 驱动时不需要 Buffer Layers（`#L27547-#L27549`） |
| Local Refinement Regions | 可用（仅 Cartesian），目前只支持可定向盒子（`#L27657-#L27661`） | 不适用 |

## 推荐分支

- **外流远场、希望核心直接长到域边界** → 选 Cartesian 并配置 Extents，见 [[FluentHexcore-DefineExtents扩展到域边界流程]]。
- **已有 sizing 或已计算 size field、追求更快生成且边界由四面体过渡兜底** → 选 Octree，并注意 Min Cell Length 与全局最小尺寸联动。
- **纯默认值冲突未裁定**：两 Type 的默认书写冲突见 [[FluentHexcore-两种Type与BufferPeel层默认值]]，实际项目请以当前版本 GUI 为准。

## 检查

- 对象体网格不支持“仅 Hexcore”等分步操作（`#L27499`）；是否允许该路线先核对本章对象体网格限制。
- 生成后检查核心与几何间隙、边界面是否存在四边形（四边形限制见 [[FluentHexcore-四边形边界与前界面延伸规则]]）。

## 相关
