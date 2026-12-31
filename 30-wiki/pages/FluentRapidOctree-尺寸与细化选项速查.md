---
type: concept
title: FluentRapidOctree-尺寸与细化选项速查
question: Rapid Octree 的特征角细化、网格粗化、细化区域与自定义边界尺寸各有哪些参数和适用范围？
description: Rapid Octree 提供特征角细化、体积/表面过渡粗化、Box/Frustum 细化区域与自定义边界尺寸；各自参数、相对级别与重叠取最小级别的规则不同。
aliases: [Rapid Octree 特征角细化, Rapid Octree 细化区域与自定义尺寸]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28695-#L28779"
related: ["[[FluentRapidOctree-BaseLength与尺寸级别规则]]", "[[FluentRapidOctree-边界处理方式与几何容差]]", "[[FluentRapidOctree-VolumeSpecification五个选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-尺寸与细化选项速查

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28695-#L28779`）

## 查询对象与口径

- 对象：Rapid Octree 的尺寸加密/粗化选项；用于查参数含义、默认行为与适用边界。

| 选项 | 参数 | 作用与口径 | 适用/注意 |
|:---|:---|:---|:---|
| Feature Angle Refinement | Angle、Levels | 在相邻面相交角不超过 Angle 的边界处自动加密；Levels 相对 Surface Sizing 的 Max Size，是相对级别而非绝对边界尺寸 | 仅 Boundary Projection 可用；可对各 zone 设局部 Angular Refinement |
| Mesh Coarsening | Volume Transition Exponent | 从细到粗的过渡速率；0 过渡最快，越大越慢 | 指数越大，各中间粗化阶段的层数至少越多（原文给出的量级为 $2^{\text{exponent}}$ 层） |
| Surface Transition Layers | 层数 | 由近表面等尺寸单元向粗网格过渡时，近表面保持等尺寸的最少层数 | 与体积过渡指数配合控制粗化 |
| Refinement Regions | Box 或 Frustum；激活/绘制 | 在指定区域加密；激活后预览红色立方体显示该区域单元的 Max Size | 预览红色立方只表示最大单元尺寸，不是最终网格 |
| Custom Boundary Sizes | 表面尺寸函数 | 在 Boundary Projection 下创建局部边界尺寸函数（可含多个 face zones）：soft 尺寸覆盖全局特征角细化；curvature 尺寸可设局部角度细化 | 同一 face zone 被多个尺寸函数覆盖时，创建网格会告警并取最小 Level |

## 未定项与边界

- 多个自定义边界尺寸作用于同一 zone：不是相加也不是取最大，而是取最细（最小 Level）。
- Feature Angle Refinement 的级别基准是表面最大尺寸；Base Length 的绝对级别换算见 [[FluentRapidOctree-BaseLength与尺寸级别规则]]。
- 以上选项都不能消除特征线不捕捉与边界简化；见 [[FluentRapidOctree-边界处理方式与几何容差]]。

## 相关

- [[FluentRapidOctree-BaseLength与尺寸级别规则]]
- [[FluentRapidOctree-边界处理方式与几何容差]]
- [[FluentRapidOctree-VolumeSpecification五个选项速查]]
