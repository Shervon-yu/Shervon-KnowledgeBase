---
type: concept
title: FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式
question: 侵蚀-动态网格耦合为何称为准稳态方法，式 24.13 如何由壁面比侵蚀率、网格运动时间步长与壁材密度决定单个壁面的网格位移？
description: 依据 Fluent 2024 R2 用户指南 §24.5，解释侵蚀-动网格采用准稳态：每时间步流动与颗粒侵蚀按稳态求解、网格位置按物理时间步更新，并用式 24.13 计算单个壁面的位移 Δx_face=ER_face·Δt_MM/ρ_wm。
aliases: [quasi-steady erosion dynamic mesh, Equation 24.13, specific erosion rate density, wall material density]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.5
    lines: "#L81288-#L81304"
related: ["[[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]", "[[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]", "[[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]", "[[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式

> 覆盖：《Ansys Fluent User's Guide》§24.5（#L81288-#L81304）

## 准稳态含义

颗粒侵蚀使壁面缓慢变形。Fluent 的侵蚀动网格模型按**准稳态方法**实现：每个流动时间步中，流动与颗粒侵蚀都按**稳态**求解，而网格位置由动态网格模块按**物理时间步长**推进（`#L81290-#L81292`）。因此它捕捉的是侵蚀逐渐改变壁面形状的准稳态过程，而不是同时解析流动与侵蚀的瞬态过程（`#L81340`）。

## 单面网格位移公式（式 24.13）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta x_{\mathrm{face}}=\dfrac{ER_{\mathrm{face}}\,\Delta t_{\mathrm{MM}}}{\rho_{\mathrm{wm}}}$ | （24.13） |
| **文字式** | $\text{壁面网格位移}_{\text{【m】}}=\dfrac{\text{壁面单面比侵蚀率密度}_{\text{【kg/(m}^2\text{·s)】}}\times\text{网格运动时间步长}_{\text{【s】}}}{\text{壁材密度}_{\text{【kg/m}^3\text{】}}}$ |  |

- $\Delta x_{\mathrm{face}}$：单个壁面的网格位移（`#L81294`）。
- $ER_{\mathrm{face}}$：wall face specific erosion rate density（壁面单面比侵蚀率密度），由侵蚀模型计算（`#L81298`）。
- $\Delta t_{\mathrm{MM}}$：mesh motion time step size（网格运动时间步长）（`#L81300`）。
- $\rho_{\mathrm{wm}}$：wall material density（壁材密度）（`#L81304`）。

## 机理与使用边界

- 单个壁面每步位移与该面比侵蚀率密度及网格运动时间步长成正比，与壁材密度成反比：在同样侵蚀率和时间步下，壁材密度越小，面内法向位移越大（式 24.13，`#L81294-#L81304`）。
- 准稳态假设要求每步内侵蚀率变化可由足够小的时间步/节点位移上限控制；Maximum Node Movement 过大时会在一个时间步内假定侵蚀率恒定，从而丢失部分侵蚀率变化（见 [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]）。
- 因为流动按稳态推进，原文在限制节明确该耦合**仅可用于稳态流**，并且只能由专用入口启动，见 [[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]（`#L81340-#L81342`）。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]：从准备到后处理的操作顺序。
- [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]：步长、节点位移上限与壁材密度设置。
- [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]：计算 $ER_{\mathrm{face}}$ 的侵蚀模型。
- [[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]：稳态与专用入口限制。
