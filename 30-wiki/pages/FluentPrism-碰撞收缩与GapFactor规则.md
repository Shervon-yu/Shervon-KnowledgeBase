---
type: concept
title: FluentPrism-碰撞收缩与GapFactor规则
question: 棱柱层将碰撞时，Allow Shrinkage、Keep First Layer Offsets、Gap Factor、Allow Ignore、Max Aspect Ratio、Max Shrink Factor 各是什么？默认与作用范围如何？
description: 依据 §7.9.3.1.4：Allow Shrinkage 默认启用，通过调近邻层高避免相交；Gap Factor=n 保留 n×该节点最大底边长度的间隙；偏移高度只在将相交区域缩放；Allow Ignore 忽略近邻区生长；可用 Max Aspect Ratio/Max Shrink Factor 控制调整。
aliases: [Allow Shrinkage, Gap Factor, Keep First Layer Offsets, Allow Ignore, 棱柱碰撞收缩]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.3.1.4
    lines: "#L26431-#L26467"
related: ["[[FluentPrism-ScopedPrisms与阶梯化规则]]", "[[FluentPrism-保持正交性的参数与风险]]", "[[FluentPrism-生成的新Zone命名与默认类型]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-碰撞收缩与GapFactor规则

> 覆盖：《Ansys Fluent User's Guide》§7.9.3.1.4（`#L26431-#L26467`）

## 查询对象与口径

近邻区棱柱层将相交时的生长控制（`#L26431-#L26467`）。

| 选项 | 作用 |
|:--|:--|
| **Allow Shrinkage（默认启用）** | 允许调整近邻区棱柱层高度以避免相交（`#L26431-#L26435`） |
| **Keep First Layer Offsets** | 相交时保持原始首层偏移高度，只缩放其余层的偏移高度（`#L26455`） |
| **Gap Factor** | 保留间隙 = **n × 该节点最大底边长度**；n=1 即间隙等于最大底边长（`#L26435`） |
| **Allow Ignore** | 忽略近邻区的棱柱生长，该区按给定 shrink factor 确定；其余区照常生长；被忽略面汇入 `wall-#:ignore` 等（`#L26431-#L26437`、`#L26455-#L26467`） |
| Max Aspect Ratio / Max Shrink Factor | 控制层高调整的幅度（`#L26467`） |

## 作用范围与边界

- 偏移高度**只在预测将发生棱柱层相交的区域被缩放**，其余区域仍按指定参数生成（`#L26435`）。
- Gap Factor 只在预测到相交区域起作用。
- Allow Ignore 后邻区空腔需按金字塔/四面体或后续网格流程补；Scoped Prisms（对象法）有独立的层压缩+阶梯化两步，见互链页。
- [[FluentPrism网格生成问题排查树]]
- [[FluentPrism-保持正交性的参数与风险]]
