---
type: concept
title: Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提
question: Fluent 欧拉壁膜采用 Momentum Equation 时，Spreading Term 与 Surface Tension 项分别在哪些力项被选中后才可选，它们各自代表什么物理作用？
description: 用户指南 §29.3（P-01 单点断言，L94160-L94166）：膜动量方程方法下，Spreading Term（式 17.2 的 P_h 项）仅在同时选中 Pressure Gradient 与 Gravity Term 时可用，作用是逆膜厚梯度铺展；Surface Tension（P_σ 项）仅在选中 Pressure Gradient 时可用。
aliases: [Spreading Term, Surface Tension term wall film, P_h, P_sigma, Momentum Equation EWF]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.3
    lines: "#L94082-#L94281"
related:
  - "[[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]"
  - "[[Fluent欧拉壁膜-求解控制参数与时间步速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提

> 覆盖：《Ansys Fluent User's Guide》§29.3（#L94082-#L94281）

## 定义

当 EWF 的 Solve Momentum 启用且 Momentum Options 选 **Momentum Equation** 时，可选取计入膜动量方程（Theory Guide 式 17.2）的各项（《Ansys Fluent User's Guide》§29.3，#L94138-#L94166）。其中两个高阶项有额外启用前提：

| 力项 | 式 17.2 中符号 | 物理作用 | 启用前提 | 出处 |
|---|---|---|---|---|
| Spreading Term（铺展项） | $P_h$（右端项） | 负责铺展；逆膜厚梯度方向加速液膜，使液膜流向厚度更低的区域 | **仅当 Pressure Gradient 与 Gravity Term 都选中时可用** | §29.3，#L94160-#L94162 |
| Surface Tension（表面张力项） | $P_\sigma$ | 表面张力对膜流动的作用项 | **仅当 Pressure Gradient 选中时可用** | §29.3，#L94164-#L94166 |

## 做法与判据

- 若要选 Spreading Term，必须先同时勾选 Pressure Gradient 与 Gravity Force（Gravity Term）；只选其中一项时该 Spread 项不可用（#L94162）。
- 若要选 Surface Tension，必须先勾选 Pressure Gradient（#L94166）。
- 基础三项 Gravity Force、Surface Shear Force、Pressure Gradient 的物理含义分别见 [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]。
- 若选 Analytical Solution（由外流剪切与重力直接求膜速度），不求解动量方程，也不存在这些 Momentum Equation 项的选择（#L94140）。

## 适用范围与边界

- 两个依赖关系只在 Momentum Equation 方法下有实际意义；Analytical Solution 是另一条膜速度求法（#L94140、#L94146）。
- Spreading Term 需要 Pressure Gradient 与 Gravity Term **两者同时**，而 Surface Tension 只需要 Pressure Gradient；不要把 Spreading Term 的条件误套到 Surface Tension（#L94162、#L94166）。
- 启用 Surface Tension 时，Solution Method and Control 标签还会出现 Curvature Smoothing 选项及 Smoothing Level/Factor（#L94316）；接触角部分润湿另见 [[Fluent欧拉壁膜-相变模型与接触角参数速查]]。

## 相关

- [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]：Momentum Options 全部力项与求解选项总表。
- [[Fluent欧拉壁膜-求解控制参数与时间步速查]]：Coupled Solution 与 Curvature Smoothing。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：膜壁边界与 Surface Contact 入口。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：接触角参数与相变模型。
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]：多相背景。
- [[Ansys Fluent User's Guide]]：出处原书。
