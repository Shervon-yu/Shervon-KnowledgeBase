---
type: concept
title: FluentPrism-ScopedPrisms与阶梯化规则
question: 对象法 Scoped Prisms 如何规避碰撞？何时采用阶梯化，用什么单元填充？为何推荐 ICEM CFD Quality？
description: 依据 §7.9.4：Scoped Prisms 先按 Gap Factor 与 Max Aspect Ratio 压缩近邻层，再对不满足 Stair Stepping Threshold 或将相交区域阶梯化（移除较高层并用金字塔与四面体过渡）；推荐 ICEM CFD Quality，因其比 Skewness 更严格。
aliases: [Scoped Prisms, Stair Stepping Threshold, 阶梯化, ICEM CFD Quality]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.4
    lines: "#L26747-#L26809"
related: ["[[FluentScopedPrisms-控件选项与限制速查]]", "[[FluentPrism-碰撞收缩与GapFactor规则]]", "[[Fluent对象体网格-不支持的操作与限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-ScopedPrisms与阶梯化规则

> 覆盖：《Ansys Fluent User's Guide》§7.9.4（`#L26747-#L26809`）

## 单点断言

Scoped Prisms（对象法）的碰撞规避分两步：**先按 Gap Factor 与 Max Aspect Ratio 压缩近邻区棱柱层；再对不满足 Stair Stepping Threshold 质量限或检测到相交的区域阶梯化——移除较高棱柱层并用金字塔与四面体作过渡填充**（`#L26801-#L26809`）。

## 依据

- 棱柱总是长入选定区域，无需单独设生长方向；计算体积区域时法向相应重定向（`#L26747-#L26753`）。
- 多个 scoped prism 控件作用在相邻 zones 时可得到阶梯式过渡层（`#L26781`）。
- 阶梯化位置列表打印到控制台（`#L26807`）；最终质量不可接受可用 Auto Node Move 配 ICEM CFD quality 改进（`#L26809`）。
- 推荐 **ICEM CFD Quality** 而非 Skewness，因为它更严格（`#L26801-#L26805`）。

## 边界

- Scoped prisms 只定义一组 zone 的控件，最终棱柱仍在 zone 级生成；不使用 Prisms 对话框全部设置和 `/mesh/prism` 全部命令（`#L26755`）。
- 对象法对多面体等的其他限制见互链页；控件选项见速查页。
- [[FluentScopedPrisms-控件选项与限制速查]]
