---
type: concept
title: Fluent网格光滑与面交换-适用条件与默认参数
question: 网格质量差时该选 quality-based、Laplacian、skewness-based 三种光滑还是 face swapping，各适用什么网格与串并行、推荐程度如何，默认参数和交替使用准则是什么？
description: 依据 §6.12.17：唯一推荐 quality-based smoothing（全网格、可并行、百分比≤10%、默认迭代4）；Laplacian 与 skewness 光滑、face swapping 仅串行，后两者仅三角/四面体；skewness 阈值 2D 0.4/3D 0.8；可交替光滑与 swap。
aliases: [网格光滑选型, face swapping comparison, quality-based vs Laplacian vs skewness, improve mesh quality choice]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.17
    lines: "#L40793-#L40953"
related: ["[[Fluent网格光滑与面交换-参数与命令速查]]", "[[Fluent网格质量评价指标]]", "[[Fluent网格修改-分离融合周期与开缝的判据与容差]]", "[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格光滑与面交换-适用条件与默认参数

## 选择结论

**默认只选 quality-based smoothing**：它适用所有网格类型且串行/并行均可用；Laplacian 与 skewness-based 光滑、face swapping 限制更多且未来版本可能移除支持，只在明确需要时作为补充（`#L40799`、`#L40803`、`#L40807`）。skewness-based + face swapping 是唯一有明确交替准则的组合，且只对高偏斜单元、串行做。

## 方法对照表

| 方法 | 适用网格 | 串并行 | 推荐度/定位 | 主要参数默认 | 出处 |
|:---|:---|:---|:---|:---|:---|
| quality-based smoothing | 所有网格 | 串行+并行 | 唯一推荐；针对最低正交质量 bins | 百分比建议先小后多次、最大 10%；Number of Iterations 默认 4 | `#L40819-#L40821`、`#L40851-#L40857` |
| Laplacian smoothing | 所有网格；最适合四边形/六面体 | 仅串行 | 不推荐；节点移向邻点平均 | 迭代默认 4；松弛因子 0.0–1.0（0 不动、1 全量） | `#L40823-#L40825`、`#L40865-#L40893` |
| skewness-based smoothing | 三角、四面体 | 仅串行 | 不推荐；只改 skewness>threshold 的单元内部节点 | 迭代默认 4；threshold 默认 2D 0.4、3D 0.8 | `#L40827-#L40833`、`#L40895-#L40913` |
| face swapping | 三角、四面体 | 仅串行 | 不推荐优先于光滑；Delaunay 交换 | TUI `mesh/swap-mesh-faces`，重复到 `0 faces swapped out` | `#L40915-#L40943` |

## 怎么选（按问题）

- **只做一次通用质量改进** → quality-based smoothing；百分比过大耗 CPU，建议小百分比多次、最大 10%（`#L40843-#L40851`）。
- **需要消除高偏斜单元且网格是三角/四面体、串行** → skewness-based smoothing，可按交替准则与 face swapping 配合；但可能让平均偏斜度升高，须权衡（`#L40897`、`#L40907`）。
- **四/六面体想用 Laplacian** → 仅串行，且有负体积/边界节点被拉走/丢失聚集特征风险，必须先存 case（`#L40875-#L40887`）。
- **face swapping 单独用** → 不优先；只有做交替流程或明确想获得 constrained Delaunay 网格时才用（`#L40917-#L40935`）。

## 交替使用准则（§6.12.17 末）

1. 先做 **4 次** skewness-based 光滑：3D threshold=0.8，2D=0.4；
2. 做 face swapping 直到 swapped faces 数为 **0**；
3. 对 **3D** 网格把 threshold 降到 **0.6**，再重复 smooth/swap（`#L40945-#L40953`）。

## 完成判据

- 检查目标质量指标（正交质量/最大 skewness/负体积）改善且无新拓扑损坏；按原书建议预先保存 case；并行情况只选 quality-based。
- 参数、TUI 命令和原图引用见 [[Fluent网格光滑与面交换-参数与命令速查]]。

## 相关

- [[Fluent网格光滑与面交换-参数与命令速查]]
- [[Fluent网格质量评价指标]]
- [[Ansys Fluent User's Guide]]
