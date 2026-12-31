---
type: concept
title: Fluent边界连接三操作的交线构造规则
question: Intersect、Join、Stitch 三种边界连接分别沿交线、重叠区还是自由边工作？应如何按几何情形选择？
description: 依据 §7.6.2.4：Intersect 沿两三角边界的相交线连接，Join 合并两个重叠三角边界，Stitch 只沿自由边按容差投影闭合；仅适用于三角边界 zones。
aliases: [Intersect Join Stitch 区别, 边界连接选型, stitch边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.2.4
    lines: "#L22918-#L22998"
related: ["[[Fluent边界连接-重划开关与重复面处置]]", "[[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界连接三操作的交线构造规则

> 覆盖：《Ansys Fluent User's Guide》§7.6.2.4（`#L22918-#L22998`）

## 选择任务与约束

三种操作都在网格模式边界层面对**三角边界 zones** 操作（`#L22888`、`#L22918`）；对象级 Join/Intersect 见互链页，两者不可混淆。

## 候选 × 准则

| 准则 | Intersect | Join | Stitch |
|:--|:--|:--|:--|
| 作用对象 | 两个相交的三角边界 zones | 两个相互重叠的三角边界 zones | 沿自由边相接的边界 |
| 关键条件 | 存在相交线；可多对 zones、尺寸可不同；有间隙时给容差 | 存在重叠区；Tolerance 可连小间隙 | 只能沿自由边；容差内用最近点投影闭合 |
| 结果 | 在交线处连接两 zones | 重叠区合并，边界协调成一张面；合成形状由 Intersect Tri Zone 中所选 zone 决定 | 自由边闭合连接 |
| 容差口径 | 相对或绝对 Tolerance；小于容差者都算相交 | 相对/绝对 Tolerance | 容差内投影 |

（`#L22918-#L22968`）

## 推荐分支与检查

- 两边界**相交**（含尺寸不一的多个面）→ Intersect，必要时 Refine 改善交界面附近网格（`#L22938-#L22968`）。
- 两边界**重叠** → Join；先检查是否完全重叠（见重划与重复面处置页）。
- 只沿自由边需要缝合的间隙 → Stitch；容差须足够小，避免扭曲几何（`#L22968`）。
- 操作后会自动重划，见 [[Fluent边界连接-重划开关与重复面处置]]。
- 仅三角面；四边形须先三角化（§7.6.9，`#L23896-#L23902`）。
- [[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]
