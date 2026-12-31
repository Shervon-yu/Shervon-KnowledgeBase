---
type: concept
title: Fluent四面体Sliver手动改善-默认阈值
question: Fluent Tet Improve 的 Slivers 标签各手动操作默认的偏斜度阈值和二面角/特征角阈值是多少，哪些操作未给默认值？
description: 依据 §6.1.4.2：边界 Sliver 平滑默认偏斜度 0.985、边界最小二面角 10°、特征角 30°；内部平滑与折叠默认 0.985；边界交换默认偏斜度 0.95、面间最小二面角 10°；两种 Refining 未列默认阈值。
aliases: [Tet Improve, Slivers, Smoothing Boundary Slivers, Swapping Boundary Slivers, Collapsing Slivers]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.4
    lines: "#L18253-#L18313"
related: ["[[FluentImprove网格-修改接受准则]]", "[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]", "[[Fluent二面角-仅适用面且范围0到180]]", "[[Fluent边界单元质量-四面体最大偏斜度下界]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent四面体Sliver手动改善-默认阈值

> 覆盖：《Ansys Fluent User's Guide》§6.1.4（#L18253-#L18313）

## 查询对象与口径

查询 `Tet Improve` 对话框 `Slivers` 标签的**手动 sliver 移除操作**及其默认阈值。Sliver 通常指扁平四面体单元；图 6.3 示顶部节点沿箭头路径移至末端时形成退化四面体（#L18255-#L18263）。手册在 sliver 移除语境也把该词用于各类形状不良的单元（#L18265）。

![图6.3 四面体 sliver 的形成：顶部节点沿箭头路径移动至末端时单元退化为扁平四面体](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图6.3%20Sliver%20Formation.jpg)

*图 6.3：四面体顶部节点沿虚线路径朝箭头移动，接近末端时得到的单元为退化四面体（sliver）（#L18257、#L18263）。*

## 键值表

| 键：手动操作 | 规则要点 | 默认阈值 | 出处 |
|---|---|---|---|
| Smoothing Boundary Slivers | 平滑至少有一个节点在边界上的 sliver 节点；只要周围单元偏斜度改善就重定位；特征上的节点可平滑但不投影回原几何；分支点（>2 feature edges）与端点（1 feature edge）固定 | skewness **0.985**；边界 faces 间 minimum dihedral angle **10°**；feature angle **30°** | #L18283 |
| Smoothing Interior Slivers | 平滑偏斜度超阈值的 sliver 上的非边界节点 | skewness **0.985** | #L18287 |
| Swapping Boundary Slivers | 对含两个边界面（原文 flat boundary cell）的扁平单元，通过移动边界把单元移出所在 zone，会轻微改变几何；另一侧有 live zone 时单元可移到另一 zone | skewness **0.95**；faces 间 minimum dihedral angle **10°** | #L18291-#L18295 |
| Collapsing Slivers | 尝试沿偏斜 sliver 单元任一条边向相邻单元折叠 | skewness **0.985** | #L18307 |
| Refining Boundary Slivers | 尝试增大边界 sliver 体积以成合法四面体；按边界含一个/两个面情形切分对面边并平滑新节点 | 原文未列默认阈值 | #L18299 |
| Refining Interior Slivers | 在 sliver 质心处或附近放节点，再交换/平滑改善偏斜度 | 原文未列默认阈值 | #L18303 |

## 未定项

- Refining Boundary Slivers 与 Refining Interior Slivers 的默认阈值原文未给，不补造（#L18299、#L18303）。
- 自动移除不走此手动表：Tet 对话框 `Refinement` 标签的 `Remove Slivers` 或 `Improve` 见 [[FluentImprove网格-修改接受准则]]（#L18273-#L18275）。
- 若边界不是 two-sided wall，可先对含 sliver 的面 zone 执行 `/boundary/slit-boundary-face` 再做 sliver 移除；多个 sliver 可能叠置，需多次操作（#L18311-#L18313）。
- 边界交换会轻微改变几何并可能把单元转到另一 live zone；CHT 等两侧都重要时须先判定哪侧较不关键（#L18291）。

## 相关

- [[FluentImprove网格-修改接受准则]]：自动 Improve 的修改接受准则。
- [[Fluent边界网格改进-质量度量与边长交换判据]]：边界网格改进的边交换/平滑判据。
- [[Fluent网格偏斜度-取值分级速查]]：偏斜度取值分级。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.1.4 原文。
