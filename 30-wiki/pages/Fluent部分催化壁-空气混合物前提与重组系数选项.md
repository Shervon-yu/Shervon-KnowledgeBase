---
type: concept
title: Fluent部分催化壁-空气混合物前提与重组系数选项
question: Fluent 部分催化壁边界对求解器与混合气有何前提，重组系数可直接输入还是选哪些热防护经验模型？
description: §17.8：部分催化壁仅用于 Density-Based 求解器，混合物须为 air-2species-nitrogen、air-5/11species-park93 或 air-11species-gupta；可直接输入 γ_N、γ_O，或用 Kolodziej、Zoby、Scott 经验模型；γ=0 非催化、1 完全催化。
aliases: [Partially Catalytic Wall, 部分催化壁, Recombination Coefficient, Kolodziej, Zoby, Scott]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.8 Partial Catalytic Boundary Condition for Walls
  lines: "#L68443-#L68510"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent高超声速预定义混合气-大气类型与物种清单]]", "[[Fluent壁面烧蚀-Ablation模型启用流程与自动动网格]]", "[[Fluent组分输运-物种数上限与超限禁用模型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分催化壁-空气混合物前提与重组系数选项

## 物理含义

- 高超声速流动中原子在壁面的复合通常占主导：扩散到壁面的原子可反射回气流，也可复合为分子（§17.8 #L68445）。
- 密度基求解器提供 **Partially Catalytic Wall** 条件模拟此现象，适用于地球大气飞行（#L68445）。
- 手册给出 O 与 N 的扩散/复合边界条件（Eq.17.7）：O2 与 N2 的法向梯度分别取 O、N 的相反数，其他组分法向梯度为 0（#L68449）。
- 重组系数 γ 定义为撞击壁面的原子中发生复合的比例：**γ=0 → 非催化壁（non-catalytic wall）**；**γ=1 → 完全催化壁（fully catalytic wall）**；**0<γ<1 → 部分催化壁**（#L68453）。

## 前提条件

必须启用**密度基求解器**，并在 Species Model 对话框的 **Mixture Material** 选择以下四种之一（§17.8 步骤1 #L68475）：

- `air-2species-nitrogen`
- `air-5species-park93`
- `air-11species-park93`
- `air-11species-gupta`

## 设置步骤

1. 对要施加部分催化条件的每个 wall，在 Wall 对话框的 **Species** 页选择 **Partially Catalytic Wall**（#L68481）。
2. 选择重组系数指定方式（#L68489-#L68503）：

| 选项 | 输入/含义 |
|---|---|
| Recombination Coefficients For General Materials | 直接输入 **Recombination Coefficient for n** 与 **Recombination Coefficient for o**，分别对应 Eq.17.7 的 γ_N 与 γ_O（#L68491-#L68493） |
| Recombination Model for Thermal Protection System | 依据航天飞机热防护系统的实验数据得到温度相关系数；可选 **Kolodziej (Air)**、**Zoby (Air)**、**Scott (Air)** 三种经验式（Eq.17.8–Eq.17.10，#L68495-#L68503） |

## 边界

- 直接输入 γ_N、γ_O 时，每个数值代表该壁面对应原子的复合比例；不把“部分催化”误当作 0.5 固定值，应据材料/热防护系统选择常数或经验式。
- 三种热防护系统经验式仅适用于空气；具体温度适用范围见 Eq.17.8–Eq.17.10 原文，本页不复写其分段系数。
- 部分催化壁是 Species 边界选项；本页不展开 Species Transport 全部设置。

## 相关

- [[Fluent高超声速预定义混合气-大气类型与物种清单]]
- [[Fluent壁面烧蚀-Ablation模型启用流程与自动动网格]]
- [[Fluent组分输运-物种数上限与超限禁用模型]]
- [[Ansys Fluent User's Guide]]
