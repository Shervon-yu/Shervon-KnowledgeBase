---
type: concept
title: Fluent尺寸场-计算后的锁定与缩放周期滤镜
question: 尺寸场（Size Field）计算或读入后被锁定，哪些操作会改变它、哪些操作不能做？
description: 依据 §7.2，Size Field 计算或读入后即锁定：删除/重定义尺寸函数不再影响它；可用 Scale/Periodicity 滤镜调整，周期滤镜在存在周期面时自动启用。
aliases: [Size Field 锁定, size field filters, 尺寸场缩放周期滤镜]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2
    lines: "#L20914-#L20984"
related: ["[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent网格模式周期边界的创建规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent尺寸场-计算后的锁定与缩放周期滤镜

> 覆盖：《Ansys Fluent User's Guide》§7.2（`#L20914-#L20984`）

## 单点断言

**Size Field（尺寸场）一经计算或读入即锁定**：之后删除或重新定义尺寸函数不再改变它；要改变须删掉旧尺寸场重新计算，只能整体做缩放或按周期面延展。

## 依据

- 锁定后删除/新增尺寸函数不影响已算好的尺寸场（`#L20914-#L20934`）。
- 尺寸场滤镜（Filters）：**Scale** 按比例整体缩放；**Periodicity** 把一侧尺寸场按周期映射到另一侧（`#L20936-#L20974`）。
- 若模型定义了周期面/周期边界，周期滤镜自动启用并纳入（`#L20978`）。

## 边界

- 尺寸场依赖的特征尺寸来源变化后不要期望自动更新，需重建 size field。
- 网格重划本身不隐式重划关联的边 zone；边 zone 的尺寸调整须另行处理（见 §7.6.7）。

## 相关

- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]
- [[Fluent边界网格改进-质量度量与边长交换判据]]
- [[Fluent网格模式周期边界的创建规则]]
