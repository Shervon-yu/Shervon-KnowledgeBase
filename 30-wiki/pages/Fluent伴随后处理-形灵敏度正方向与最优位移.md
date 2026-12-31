---
type: concept
title: Fluent伴随后处理-形灵敏度正方向与最优位移
question: Fluent 伴随后处理中 Normal Shape Sensitivity、Normal Surface Shape Sensitivity 与 Optimal Displacement 的正方向如何约定，怎样观察更准确？
description: 依据用户指南 §48.2.4，给出法向形灵敏度与最优位移“正号指向流域内、负号向外”的口径，Normal Surface Shape Sensitivity 累加节点并经 RBF 光滑，原始单元形灵敏度建议除以单元体积观察。
aliases: [normal shape sensitivity, optimal displacement sign, 形灵敏度正方向]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.4
    lines: "#L130132-#L130134"
related: ["[[Fluent伴随后处理-形灵敏度重光滑方法选型]]", "[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Fluent伴随求解-形状变形的网格变形方法选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随后处理-形灵敏度正方向与最优位移

> 覆盖：《Ansys Fluent User's Guide》§48.2.4（`#L130132-#L130134`、`#L130242-#L130266`）。

## 单点断言

Fluent 伴随后处理中 **Normal Shape Sensitivity** 是形灵敏度的法向分量（去掉面内分量），**正号指向流域内、负号指向流域外**；**Normal Optimal Displacement**（及 Optimal Displacement X/Y/Z）为 Design Tool 求得的最优位移，只作用于变形控制体积内壁面，**正号指向流动域内、负号向外**（`#L130242-#L130256`）。

## 依据

- 离散伴随原始解是每单元一个值；建议把单元灵敏度除以单元体积来观察，得到不受网格疏密影响的视图（`#L130132-#L130134`）。
- **Normal Surface Shape Sensitivity** 累加周围节点灵敏度，比原始节点法向形灵敏度更准确，并经 RBF 光滑（光滑度在 Postprocess Options 设置）（`#L130246-#L130248`）。
- 节点形灵敏度用于变形；单元形灵敏度分量等于各节点灵敏度按单元取平均后除以单元体积，边界内外都计算（`#L130258-#L130266`）。
- 解读箭头/云图前先核对 Sensitivity Orientation 与 Plotting 设置（`#L130146-#L130156`）；形灵敏度高也意味着对加工偏差敏感（`#L128817-#L128829`）。

## 适用范围与边界

- 后处理重光滑方法（RBF 默认 / Spring 低开销）见 [[Fluent伴随后处理-形灵敏度重光滑方法选型]]；全部场变量与向量场见 [[Fluent伴随求解-观测导数后处理与场变量]]。
- 本页仅给正方向与显示口径；用形灵敏度驱动网格变形见 [[Fluent伴随求解-形状变形的网格变形方法选型]]。

## 相关

- [[Fluent伴随后处理-形灵敏度重光滑方法选型]]：Smoothness 与 RBF/Spring 的选择。
- [[Fluent伴随求解-观测导数后处理与场变量]]：Shape Sensitivity、Boundary 灵敏度等键值表。
- [[Fluent伴随后处理-Adjoint Reporting标量报告流程]]：边界灵敏度数值报告。
