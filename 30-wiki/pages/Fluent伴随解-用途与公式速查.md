---
type: concept
title: Fluent伴随解-用途与公式速查
question: Fluent 伴随解有哪两类用途，网格自适应的误差估计与最速下降设计修正式子及正负号口径分别是什么？
description: 依据用户指南 §48.1.6–§48.1.7，按键值速查网格自适应（式 48.44）与设计改进（式 48.46–48.47）的公式、含义与正负号口径。
aliases: [adjoint mesh adaptation, adjoint design improvement, 伴随解用途, 最速下降修正]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.1
    lines: "#L128781-#L128829"
related: ["[[Fluent伴随求解器-离散伴随原理]]", "[[Fluent伴随求解-形状变形的网格变形方法选型]]", "[[Fluent网格变形优化器-非梯度优化算法选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随解-用途与公式速查

> 覆盖：《Ansys Fluent User's Guide》§48.1.6 Solution-Based Mesh Adaptation（`#L128781-#L128805`）与 §48.1.7 Using The Data To Improve A Design（`#L128807-#L128829`）。

## 查询对象与口径

键＝伴随解的用途；值＝公式、做法与正负号含义。公式编号沿用原书；线范围见各行。

## 键值表

| 键（用途） | 对应公式与行为 |
|:--|:--|
| 基于解的网格自适应（§48.1.6） | 收敛流场的残差即离散误差 $\varepsilon$，估计为 $O(h^p)$（一阶格式 $p=1$、二阶 $p=2$）；对观测量的影响 $\delta J=-\varepsilon_i^\mu \tilde q_i^\mu$（式 48.44）；把非齐次项按当地伴随变量加权，在**伴随速度或伴随压力大**的位置加密网格（`#L128781-#L128805`） |
| 改进设计（§48.1.7） | 最速下降型修正 $\delta x_j^n=\lambda\,\partial J/\partial x_j^n$（式 48.46）给出给定 $L_2$ 范数下 $J$ 的最大变化，$\delta J=\lambda(\partial J/\partial x_j^n)^2$（式 48.47）；$\lambda$ 的正负决定增大还是减小观测量；高灵敏区意味着小改动大效果，也意味着对制造偏差更敏感（`#L128807-#L128829`） |

## 未定项与例外

- 灵敏度场用于网格变形时需先光滑，变形方法与约束见 [[Fluent伴随求解-形状变形的网格变形方法选型]]。
- 稳健设计中手册建议把灵敏度控制在可接受的小值（`#L128817-#L128829`）；原始灵敏度场噪声与拐点不直接用于移动网格。

## 相关

- [[Fluent伴随求解器-离散伴随原理]]：$\varepsilon$、$\tilde q$ 与 $J$ 的来源。
- [[Fluent伴随求解-形状变形的网格变形方法选型]]：从灵敏度场到实际网格变形。
- [[Fluent网格变形优化器-非梯度优化算法选型]]：不用灵敏度的另一类形状优化。
