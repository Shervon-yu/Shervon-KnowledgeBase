---
type: concept
title: FluentRapidOctree-VolumeSpecification五个选项速查
question: Rapid Octree 的 Volume Specification 有哪五种，各自圈定哪片区域、何时不可用？
description: Rapid Octree 体积指定分几何内、包围盒内、从点填充、选定材料点与全部体积区域五种；按内外流与是否需要多单元区选择。
aliases: [Rapid Octree Volume Specification, Rapid Octree 体积指定选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28489-#L28539"
related: ["[[FluentRapidOctree-边界处理方式与几何容差]]", "[[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]", "[[FluentRapidOctree-BaseLength与尺寸级别规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-VolumeSpecification五个选项速查

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28489-#L28539`）

## 查询对象与口径

- 对象：Rapid Octree 体网格划分的 Volume Specification 选项。
- 口径：按"哪片区域被划网格、输入对象类型、是否产生独立 cell zones"归纳。

| 选项 | 圈定区域 | 输入与行为 | 限制/注意 |
|:---|:---|:---|:---|
| Bound by Geometry | 内流：几何内部 | 以几何为界划网格 | — |
| Bound by Bounding Box | 外流：包围盒与几何之间 | 包围盒侧面生成 face zones，命名 `tunnel-<dom_ext>`（如 tunnel-xmax、tunnel-xmin、tunnel-ymax 等） | 仅外流 |
| Filled from Point | 给一个区域内点：内流取几何内，外流取盒与几何之间 | 从该点所在连通区域填充 | 点须确实落在目标区域 |
| Selected Material Points | 由已有体积区域生成不连续 cell zones | 需先创建或选择材料点；不要求水密几何；任何 Input Object 均可用 | 若输入几何/网格对象，每个 zone 建一个 mesh object；若为 none，全部 zone 存为 unreferenced 并删除会话中其他实体 |
| All Volumetric Regions | 按全部已有体积区域生成不连续 cell zones | 仅 Input Object 为 mesh object 且几何水密时可用；每个 cell zone 一个 mesh object | 界面型 face zone 被分隔时拆成两个并加 `-nci:<ID>`；Boundary Projection 下可加一级角度细化与 IGR |

## 未定项与边界

- 多 cell zones 只有 **Selected Material Points** 与 **All Volumetric Regions** 两条路；需要多区时不要选前三种。
- 被界面型 face zone 分隔时，各面 zone 同样拆成两个并加 `-nci:<ID>` 后缀。
- 网格生成后不要把这些自动拆分的名称当作原名去设置边界条件。

## 相关

- [[FluentRapidOctree-边界处理方式与几何容差]]
- [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]
- [[FluentRapidOctree-BaseLength与尺寸级别规则]]
