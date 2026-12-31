---
type: concept
title: Fluent稀薄气体部分滑移-Knudsen区间与启用条件
question: 稀薄气体壁面部分滑移的 Knudsen 数区间与壁面处理如何划分，如何在 Fluent 启用及有哪些求解器/流态限制？
description: §17.6：按 Knudsen 数 Kn=λ/L，Kn<0.01 连续介质用无滑移；0.01<Kn<0.2 过渡区用部分滑移；Kn>0.2 自由分子流连续假设失效。Fluent 用密度基求解器的 Knudsen 数计算器评估；Wall 的 Shear Condition 选 Partial Slip for Rarefied Gases 并填动量适应系数；仅密度基层流可用。
aliases: [Partial Slip, 部分滑移, Knudsen Number, Kn, Momentum Accommodation Coefficient, Maxwell Model]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.6 Partial Slip for Rarefied Gases
  lines: "#L68379-#L68416"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent稀薄气体温度跳跃-自动启用与壁面限制]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent求解模式与分析能力范围]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稀薄气体部分滑移-Knudsen区间与启用条件

## 物理背景与定义

- 稀薄区有限摩擦不足以让气体颗粒完全黏附于固壁，壁面出现切向滑移速度，可用 Maxwell 模型描述；滑移速度与切向剪切应力、平均自由程 λ 和动量适应系数 σ 相关（Eq.17.3，#L68381-#L68389）。
- 平均自由程 λ 由粘度 μ、密度 ρ、气体常数 R 与温度 T 表示（Eq.17.4，#L68387）。
- **Knudsen 数**定义为平均自由程与物理特征长度之比：Kn=λ/L（#L68393）。

## Knudsen 数区间与壁面处理

手册引用 Anderson 的三区分类（#L68395-#L68399）：

| Knudsen 数范围 | 流区 | 壁面边界处理 |
|---:|---|---|
| Kn<0.01 | Continuum（连续介质） | No-slip wall（无滑移壁面） |
| 0.01<Kn<0.2 | Transitional（过渡区） | Partial-slip wall（部分滑移壁面） |
| Kn>0.2 | Free molecular（自由分子流） | Continuum hypothesis violated（连续介质假设失效） |

## 启用方法与限制

1. 密度基求解器提供 Knudsen 数计算器：基于特征物理长度以及来流边界上的面积平均流动量计算 Kn，TUI 为 `/define/boundary-conditions/knudsen-number-calculator`（#L68401-#L68403）。
2. 在 Wall 对话框的 **Shear Condition** 选 **Partial Slip for Rarefied Gases**，并在 **Momentum Accommodation Coefficient** 输入 σ 的值（#L68405）。
3. **限制**：部分滑移边界仅在使用**密度基求解器**且为**层流**时可用（#L68407-#L68409）。

## 相关

- [[Fluent稀薄气体温度跳跃-自动启用与壁面限制]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Ansys Fluent User's Guide]]
