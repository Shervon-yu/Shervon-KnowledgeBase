---
type: concept
title: Fluent对象表面网格-Join与Intersect的执行顺序与限制
question: 为什么必须先 Join 后 Intersect 并反复迭代？四边形和 Wrapper 网格做 Join 有什么限制？
description: 依据 §7.4.4，必须先 Join 后 Intersect 并迭代到无重叠/无相交：Join 会分离重叠面 zone 而可能再与第三 zone 重叠，Intersect 不分离 zone；四边形不支持，Wrapper 网格需先细划。
aliases: [先Join后Intersect, Join Iteration, 四边形不支持 Join]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.4
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-Join与Intersect参数与限制]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Fluent边界连接三操作的交线构造规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象表面网格-Join与Intersect的执行顺序与限制

> 覆盖：《Ansys Fluent User's Guide》§7.4.4（`#L21626-#L22447`）

## 单点断言

对象级连接必须**先 Join、后 Intersect，并分别迭代重复至不再产生新的重叠/相交**；Join/Intersect **不支持四边形**。

## 依据

- Join 会把两个重叠面 zones 分离开并只保留一个分离面 zone，该面可能与第三个 zone 再重叠，因此 Join 要反复执行到无重叠；Intersect 不分离面 zones，相交消除后也可能遗留新情况，需迭代至无相交（`#L22196`、`#L22230`）。
- 每次 Join/Intersect 后自动重划；需要可按参数页关闭自动重划（`#L22150-#L22156`）。
- **四边形不能 Join 也不能 Intersect**（`#L22236`）。
- 多个 mesh objects 须先 Merge 成单个对象；连接处两侧面尺寸宜相近（`#L22122`）。
- 用 Wrapper 网格做 Join：先用 High 几何恢复配合缩放过的尺寸函数生成很细网格，Join 后再用默认尺寸函数重划所有面（`#L22182`）。

## 边界

- 这里是对象级工具；§7.6 的边界网格 Join/Intersect/Stitch 属边界 zone 层级，见 [[Fluent边界连接三操作的交线构造规则]]。

## 相关

- [[Fluent对象表面网格-Join与Intersect参数与限制]]
- [[Fluent边界连接三操作的交线构造规则]]
