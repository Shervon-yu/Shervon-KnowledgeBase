---
type: concept
title: Fluent网格偏斜度-取值分级速查
question: Fluent 的 Skewness 取值 0、1 与大于 1 各表示什么，表 6.3 各区间对应什么单元质量，对三维网格多数单元有什么建议？
description: 依据 §6.3.3.4：Skewness 0 为等边（最佳）、1 为完全退化、>1 无效；表 6.3 按 1、0.9–<1、0.75–0.9、0.5–0.75、0.25–0.5、>0–0.25、0 六级加两端分级；三维多数单元宜 good 或更好。
aliases: [Skewness table 6.3, 表6.3, 偏斜度分级, cell quality]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Skewness 定义与表6.3）
    lines: "#L19927-#L19954"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（表6.3 与质量建议）
    lines: "#L19935-#L19972"
related: ["[[Fluent网格偏斜度-等体积公式与适用单元]]", "[[Fluent网格偏斜度-等角偏差公式与适用单元]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格偏斜度-等体积与等角定义公式及分级表"]
updated: 2026-12-31
---

# Fluent网格偏斜度-取值分级速查

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Skewness 的取值与表 6.3（#L19927-#L19972）

## 查询对象与口径

查询 Skewness 的**取值方向与质量分级**。偏斜度描述面或单元接近理想（等边/等角）的程度：**0** 为等边单元（最佳），**1** 为完全退化（degenerate），**大于 1** 无效（#L19927-#L19929、#L19952）。高偏斜面/单元可能使结果精度低于较理想单元；退化（sliver）特征是节点几乎共面（#L19952-#L19954）。

## 键值表

### 表 6.3：Skewness 取值与 Cell Quality（#L19935-#L19950）

| Skewness | Cell Quality |
|---|---|
| 1 | degenerate |
| 0.9–<1 | bad (sliver) |
| 0.75–0.9 | poor |
| 0.5–0.75 | fair |
| 0.25–0.5 | good |
| >0–0.25 | excellent |
| 0 | equilateral |

### 分级使用口径

| 键 | 规则 | 出处 |
|---|---|---|
| 3D 网格质量建议 | 多数单元应为 good 或更好；少量可落 fair；通常可能有个别 poor。poor 单元提示边界节点布置不良，整体网格质量不会优于边界网格质量 | #L19972 |
| 区间方向 | `0.9–<1` 为左闭右开（不含 1）；1 单列 degenerate，不要改写区间使其包含 1 | #L19935-#L19952 |

## 未定项

- 表 6.3 是接近理想程度的分级，不是求解器收敛判据；求解器侧阈值见 [[Fluent网格质量评价指标]]（#L19935-#L19952）。
- 两种偏斜度公式的适用方法见 [[Fluent网格偏斜度-等体积公式与适用单元]] 与 [[Fluent网格偏斜度-等角偏差公式与适用单元]]；表 6.3 对归一化等角法同样适用（#L19958-#L19962、#L19992）。

## 相关

- [[Fluent网格偏斜度-等体积公式与适用单元]]：四面体默认等体积法公式。
- [[Fluent网格偏斜度-等角偏差公式与适用单元]]：全形状归一化等角法公式。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：Face Limits 的 max<0.9/avg 0.4 口径。
- [[FluentCheckQuality-默认指标与详细级别]]：Check Quality 增报 skewness 的级别。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
