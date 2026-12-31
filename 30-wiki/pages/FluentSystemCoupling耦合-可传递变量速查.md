---
type: concept
title: FluentSystemCoupling耦合-可传递变量速查
question: Fluent 的 System Coupling 在壁面、单元区与多孔跳跃上各有哪些可传递变量，内部名、传递方向与量纲是什么？
description: 依据用户指南 §49.4 表 49.2–49.4，以键值表列出壁面（力、位移、温度、热流率、换热系数、近壁温度）、单元区（热流率、温度、洛伦兹力、电导率）与 porous jump（力、位移）的变量与方向。
aliases: [system coupling variables, surface force, heat flow, lorentz force, 可传递变量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.4
    lines: "#L133225-#L133355"
related: ["[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-力与位移的传递定义]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-可传递变量速查

> 覆盖：《Ansys Fluent User's Guide》§49.4 表 49.2–49.4（`#L133225-#L133355`）。

## 查询对象与口径

在 System Coupling 中按 Display Name（内部名）指定数据；方向 Input=结构→流体，Output=流体→结构（`#L133225-#L133355`）。

## 键值表：一般壁面边界（表 49.2）

| Display Name（内部名） | 方向 | Quantity Type |
|:--|:--|:--|
| force（force） | Output | Force（矢量 Fx,Fy,Fz） |
| displacement（displacement） | Input | Length（矢量 Δdx,Δdy,Δdz） |
| temperature（temperature） | Input and Output | Temperature |
| heat rate（heatrate） | Input | Heat Rate |
| heat flow（heatflow） | Input and Output | Heat Rate |
| heat transfer coefficient（heat-transfer-coefficient） | Input and Output | Heat Transfer Coefficient |
| near wall temperature（near-wall-temperature） | Output | Temperature |

## 键值表：单元区（表 49.3）

| Display Name（内部名） | 方向 | Quantity Type |
|:--|:--|:--|
| heat rate（heatrate） | Input | Heat Rate |
| temperature（temperature） | Input and Output | Temperature |
| Lorentz force（lorentz-force） | Input | Force |
| electrical conductivity（electrical-conductivity） | Output | Electrical conductivity |

## 键值表：porous jump 边界（表 49.4）

| Display Name（内部名） | 方向 | Quantity Type |
|:--|:--|:--|
| force（force） | Output | Force |
| displacement（displacement） | Input | Length |

## 未定项与例外

- 力与位移为矢量（Fx,Fy,Fz；Δdx,Δdy,Δdz）（`#L133225-#L133355`）。
- 变量可用性受 §49.1 能力限制约束；力公式见 [[FluentSystemCoupling耦合-力与位移的传递定义]]；位移增量口径见 [[FluentSystemCoupling耦合-增量位移传递口径]]。

## 相关

- [[FluentSystemCoupling耦合-支持能力与限制]]：变量背后的能力与限制。
- [[FluentSystemCoupling耦合-多孔跳跃边界力传递]]：porous jump 的力。
- [[FluentSystemCoupling耦合-Fluent侧设置要点]]：要使变量可用须开的选项。
