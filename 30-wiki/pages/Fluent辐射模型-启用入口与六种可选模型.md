---
type: concept
title: Fluent辐射模型-启用入口与六种可选模型
question: 在 Fluent 中从哪里启用辐射传热、可选哪六种模型，启用时能量方程和 3D 太阳负荷选项会怎样？
description: 依据 §16.3.1，入口为 Setup → Models → Radiation Edit...，可选 Rosseland、P1、DTRM、S2S、Discrete Ordinates、Monte Carlo 六种；启用任一辐射模型会自动开启能量方程；Rosseland 仅限压力基，P1/DTRM/S2S/DO/MC 展开额外参数，3D 才出现太阳负荷选项；彻底关闭须选 Off。
aliases: [Radiation Model 对话框, 启用辐射模型, Radiation Edit, 辐射模型六种, Rosseland P1 DTRM S2S DO MC]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3 Modeling Radiation
    lines: "#L64734-#L66581"
  - book: Ansys Fluent User's Guide
    section: §16.3.1 Using the Radiation Models
    lines: "#L64764-#L64808"
related:
  - "[[Fluent非灰辐射-波段数默认值与等效截止波长]]"
  - "[[FluentDO模型-角度离散与像素化设置]]"
  - "[[FluentDO能量耦合-光学厚度阈值与作用]]"
  - "[[Fluent辐射物性-各模型需定义的系数与折射率]]"
  - "[[Fluent加速DO辐射-适用限制与一阶迎风约束]]"
  - "[[Fluent传热-三种机理与能量方程变体]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射模型-启用入口与六种可选模型

## 单点结论

在 `Setup → Models → Radiation Edit...` 的 Radiation Model 对话框 `Model` 下，**一次只选一种**辐射模型：Rosseland、P1、Discrete Transfer（DTRM）、Surface to Surface（S2S）、Discrete Ordinates（DO）或 Monte Carlo（MC）；启用任一模型时 Fluent **自动开启能量方程**，无需另行勾选（§16.3.1，`#L64766-#L64770`、`#L64786`）。

## 判据与差异

| 情形 | 行为/约束 | 出处 |
|:---|:---|:---|
| 求解器限制 | Rosseland **只能**与压力基求解器同用 | `#L64778` |
| 对话框参数 | Rosseland 不展开额外参数；P-1、DTRM、S2S、DO、MC 会展开各自的附加参数 | `#L64782` |
| 维度 | 仅 3D 算例在辐射设置下方出现太阳负荷（Solar Load）选项 | `#L64782` |
| 与能量方程 | 辐射模型激活时每次迭代都把辐射通量计入能量方程求解 | `#L64784` |
| 关闭模型 | 完全关闭必须在 Radiation Model 对话框选 `Off`（仅不选其他模型不等价） | `#L64784` |

## 总体设置顺序（七步）

1. 选上述辐射模型（`#L64768`）。
2. 设相应模型参数：P-1 非灰波段；DTRM 射线追踪；S2S 簇与视因子；DO 角度离散、可选 DO/Energy Coupling 与非灰；MC 目标历史数与非灰（`#L64788-#L64798`）。
3. 定义材料辐射物性（`#L64800`）。
4. 定义辐射边界条件（`#L64802`）。
5. 设求解控制参数（DTRM、DO、MC、S2S、P-1；Rosseland 无专属求解参数）（`#L64804`、`#L65640`）。
6. 运行计算（`#L64806`）。
7. 后处理辐射量（`#L64808`）。

## 边界

- 各模型参数与边界条件的详细页：[[Fluent非灰辐射-波段数默认值与等效截止波长]]、[[FluentDO模型-角度离散与像素化设置]]、[[FluentDO能量耦合-光学厚度阈值与作用]]、[[Fluent辐射物性-各模型需定义的系数与折射率]]。
- 理论公式见 Theory Guide 的 Modeling Radiation，本页只记录 UG 设置口径。

## 相关

- [[Fluent非灰辐射-波段数默认值与等效截止波长]]
- [[FluentDO模型-角度离散与像素化设置]]
- [[FluentDO能量耦合-光学厚度阈值与作用]]
- [[Fluent辐射物性-各模型需定义的系数与折射率]]
- [[Fluent加速DO辐射-适用限制与一阶迎风约束]]
- [[Fluent传热-三种机理与能量方程变体]]
