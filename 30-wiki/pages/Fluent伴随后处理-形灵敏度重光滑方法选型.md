---
type: concept
title: Fluent伴随后处理-形灵敏度重光滑方法选型
question: Fluent 伴随的后处理中，Radial Basis Function 与 Spring 两种形灵敏度重光滑方法如何选，Smoothness 起什么作用？
description: 依据用户指南 §48.2.4，对照 RBF（默认）与 Spring（内存开销更低、Laplace 表面光滑）的做法与适用，并给出 Smoothness 降低突出局部几何特征的推荐分支。
aliases: [adjoint postprocessing RBF, adjoint spring smoothing, Smoothness]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.4
    lines: "#L130146-#L130182"
related: ["[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Fluent伴随后处理-形灵敏度正方向与最优位移]]", "[[Fluent伴随求解-形状变形的网格变形方法选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随后处理-形灵敏度重光滑方法选型

> 覆盖：《Ansys Fluent User's Guide》§48.2.4（`#L130146-#L130182`）。

## 选择任务与约束

后处理中要把形灵敏度显示得不受网格疏密影响并光滑（原始单元灵敏度除以单元体积；`#L130132-#L130134`、`#L130146-#L130182`）；约束是 Postprocess Options 里选重光滑方法并设 Smoothness（光滑度）。

## 候选×准则对照

| 候选 | 做法 | 适用/代价 |
|:--|:--|:--|
| Radial Basis Function（默认） | 直接计算并光滑表面形灵敏度 | 默认方式；光滑度在 Postprocess Options 设置（`#L130146-#L130182`） |
| Spring | 用弹簧比拟；伴随弹簧方程把内部形灵敏度反传至表面得到未光滑的物理形灵敏度，再按 Smoothness 做 Laplace 表面光滑 | 内存与计算开销更低（`#L130146-#L130182`） |

## 推荐分支

- 无特别约束时保持默认 RBF；内存/计算开销敏感时选 Spring。
- Smoothness 降低会突出局部几何特征（`#L130146-#L130182`）；读取云图前先核对 Sensitivity Orientation（`#L130146-#L130156`）。

## 验证与检查要求

- 光滑后的 Normal Surface Shape Sensitivity 累加周围节点灵敏度并经 RBF 光滑，比原始节点法向形灵敏度更准确（见 [[Fluent伴随后处理-形灵敏度正方向与最优位移]]）。
- 重光滑方法不改变灵敏度来源；灵敏度是否可信取决于流场与伴随收敛（[[Fluent伴随求解-稳定化方案]]）。

## 相关

- [[Fluent伴随后处理-形灵敏度正方向与最优位移]]：正方向与场变量口径。
- [[Fluent伴随求解-观测导数后处理与场变量]]：场变量清单。
- [[Fluent伴随求解-形状变形的网格变形方法选型]]：变形阶段的三种方法与约束方法。
