---
type: concept
title: Fluent可压缩液体Tait方程-参数与可用求解器
question: 可压缩液体密度方法用哪条状态方程，需要输入哪些参数，在什么求解器与材料组合下可用？
description: 依据 §8.3.4，说明 Tait 方程 ρ/ρ0 与体积模量的关系、六个输入量、密度指数推荐值 1、密度比限值，以及仅压力基可用等适用限制。
aliases: [可压缩液体, Tait方程, compressible-liquid, 液体可压缩性]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.3.4
    lines: "#L50090-#L50199"
related: ["[[Fluent密度模型选型-按流态与密度关系]]", "[[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]", "[[Fluent操作压力-按密度关系与马赫数选取]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent可压缩液体Tait方程-参数与可用求解器

## 方程口径（§8.3.4，`#L50090-#L50149`）

可压缩液体用 **Tait 状态方程**描述等温下密度与压力的非线性关系，也用于减小动网格/运动网格（尤其流固相互作用）中的非物理压力尖峰：

- $p=a+b\rho^{\,n}$（8.7）；简化形式 $\left(\dfrac{\rho}{\rho_0}\right)^{n}=\dfrac{K}{K_0}$（8.8），$K=K_0+n\,\Delta p$（8.9），$\Delta p=p-p_0$（8.10）。
- 声速 $c=\sqrt{K/\rho}$（8.12）；启用后可后处理声速（多相模型按所选模型在 mixture/相层级可用）。
- 密度比限值：$\rho_{r,min}<\rho/\rho_0<\rho_{r,max}$（8.11），$\rho_{r,min}$ 对应 $p<p_0$，$\rho_{r,max}$ 对应 $p>p_0$。

## 输入项（§8.3.4.1，`#L50150-#L50193`）

在 Create/Edit Materials 的 Density 选 **compressible-liquid**，在 Compressible Liquid 对话框输入：**Reference Pressure**（绝对参考压力 $p_0$）、**Reference Density**（$\rho_0$，参考压力下密度）、**Reference Bulk Modulus**（$K_0$）、**Density Exponent**（$n$）、**Maximum Density Ratio Limit**（$\rho_{r,max}$）、**Minimum Density Ratio Limit**（$\rho_{r,min}$）。

要点：Fluent 会按文献自动填部分材料的输入值，无数据则填 0，**必须自行核实**；自动填充时密度指数默认值接近 water-liquid；$n$ 一般靠密度、压力、体积模量、声速数据标定，**未知时推荐取 1**（密度与压力线性关系）。

TUI：`define → materials → change-create`，change Density? 设 yes，new method [constant] 输 `compressible-liquid`。

## 可用性限制（§8.3.4.2，`#L50194-#L50199`）

- 可用于 fluid 材料，或密度方法为 **volume-weighted-mixing-law** 的 mixture 材料组分；单相与多相均可用。
- **不可用于密度基求解器**。
- 出处：[[Ansys Fluent User's Guide]] §8.3.4；选型见 [[Fluent密度模型选型-按流态与密度关系]]。
