---
type: concept
title: Fluent边界连接-重划开关与重复面处置
question: 边界连接后自动重划能否关闭？接口如何重划重叠 zones？完全重复的 face zones 为何不能直接 Join？
description: 依据 §7.6.2.4：连接后自动 remesh，可用 /boundary/remesh/controls/intersect/remesh-post-intersection? no 关闭；完全重复面须先分离逐对 Join 或删重复几何，四边形先三角化。
aliases: [重划重叠边界, remesh-post-intersection, 重复面 Join]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.2.4
    lines: "#L22984-#L23002"
related: ["[[Fluent边界连接三操作的交线构造规则]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界连接-重划开关与重复面处置

> 覆盖：《Ansys Fluent User's Guide》§7.6.2.4（`#L22984-#L23002`）

## 查询对象与口径

边界连接操作后的重划行为与重复面处置（`#L22992-#L23002`）。

| 情形/需求 | 做法 | 说明 |
|:--|:--|:--|
| 连接后自动协调网格 | 默认自动重划 | 交线先按局部间距重划，再插入各个面（`#L22992`） |
| 关闭连接后重划 | `/boundary/remesh/controls/intersect/remesh-post-intersection? no` | 仅控制连接后是否自动 remesh（`#L22996-#L22998`） |
| 重叠 zones 的边提取并插交线 | `/boundary/remesh/remesh-overlapping-zones` | 从被压印的 zone 提取 edge zones 并插入交线；插入时重三角化（`#L22994`） |
| 两 zone 完全相同（完全重叠） | 先分离，再把对应交错配对后逐对 Join；或 `/boundary/check-duplicate-geom` 删除重复面 | 完全重复不能直接 Join（`#L23902`） |

## 未定项与边界

- 上述命令的完整参数表源文未列出，本页不补写。
- 仅三角边界 zones；四边形面须先三角化（`#L23896-#L23902`）。
- T 形交界等“被另一 zone 切分”的情形属于 Separate by Regions 的职责，见 [[Fluent边界分离SeparateFaceZones-六种方法与热键]]。
- [[Fluent边界连接三操作的交线构造规则]]
- [[Fluent边界面重划的边界条件与限制]]
