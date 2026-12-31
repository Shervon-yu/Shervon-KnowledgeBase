---
type: concept
title: FluentDPM-追踪数值格式与AccuracyControl
question: Fluent DPM 的四种颗粒追踪格式各是什么，Automated 自动切换高低阶格式何时可用，Accuracy Control 的 Tolerance 与 Max. Refinements 控制什么，DEM 碰撞时自动怎么设？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.1，说明 implicit（隐式欧拉无条件稳定）、trapezoidal（半隐式梯形）、analytic（力恒定解析积分）、runge-kutta（Cash-Karp 五阶）；
aliases: [tracking scheme, implicit, trapezoidal, analytic, runge-kutta, Automated, Accuracy Control, Max. Refinements]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78690-#L78787"
related: ["[[FluentDPM-追踪参数-最大步数与步长因子默认值]]", "[[FluentDPM-高分辨率追踪-子四面体与重心插值]]", "[[FluentDPM-DEM碰撞模型-设置与限制]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]", "[[FluentDPM-动态相互作用范围-大颗粒粗网格与限制]]", "[[FluentDPM-液膜高度欠松弛与DDPM堆积极限]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-追踪数值格式与AccuracyControl

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 四种颗粒追踪格式

DPM 物理由常微分方程（ODE）描述（区别于连续相 PDE），有自身数值机制；Numerics 页的 Tracking Scheme 用于运动方程积分（§24.2.7.1，`#L78692`、`#L78726-#L78742`）：

| 格式 | 算法与性质 |
|:--|:--|
| **implicit** | 对 Theory Guide 式 12.1 用隐式欧拉积分，**对所有颗粒松弛时间无条件稳定** |
| **trapezoidal** | 半隐式梯形积分 |
| **analytic** | 力在积分期间保持恒定的解析积分 |
| **runge-kutta** | Cash 与 Karp 导出的五阶 Runge-Kutta 格式 |

## Automated 自动切换高低阶

- 启用 **Automated**（Tracking Scheme Selection 组）后 Tracking Scheme 下拉禁用，High Order Scheme 与 Low Order Scheme 组可用；**仅当 Accuracy Control 启用时该选项可用**（`#L78750-#L78758`）。
- 高阶可选 **trapezoidal 或 runge-kutta**；低阶选 **implicit 或 analytic**（`#L78762-#L78764`）。
- 运行时求解器自动在数值稳定的低阶与仅在有限范围稳定的高阶之间切换：颗粒远离流体动力平衡时高阶法步长细化少、收敛快；达到平衡后高阶法效率低，切到稳定低阶法以用更大积分步长（`#L78766`）。
- 旋转颗粒运动方程（Theory Guide 式 12.195）用 Euler 隐式离散求解（`#L78772`）。

## Accuracy Control 与误差控制

- **Accuracy Control**：在给定容差内解运动方程：计算积分步误差，误差过大则减小积分步；误差在容差内则下一步增大积分步（`#L78774-#L78778`）。
- **Tolerance**：追踪过程须达到的最大相对误差；不同格式用不同误差估计：Runge-Kutta 用内嵌误差控制，其他格式把积分步结果与步长减半的两步结果比较（`#L78780-#L78782`）。
- **Max. Refinements**：单个积分步内最大步长细化次数；超过则按最后一次细化的步长积分（`#L78784-#L78786`）。

## DEM 碰撞时的自动设置

启用 DEM Collisions 时，Fluent 自动把 Tracking Scheme 设为 **implicit** 并**禁用 Accuracy Control**（`#L78770`；另见 [[FluentDPM-DEM碰撞模型-设置与限制]]）。

## 相关

- [[FluentDPM-追踪参数-最大步数与步长因子默认值]]：Length Scale 与 Step Length Factor 的默认值与配合。
- [[FluentDPM-DEM碰撞模型-设置与限制]]：DEM 的数值推荐。
- [[FluentDPM-追踪数值格式与AccuracyControl]]（本页）。
