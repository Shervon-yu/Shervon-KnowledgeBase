---
type: concept
title: Fluent松弛耦合CHT-限制条件速查
question: 按条件项查表，Fluent 的 Loosely Coupled Conjugate Heat Transfer 哪些是必须满足的前提、哪些情形禁用？
description: 依据 §16.2.2.5.2，按条件项查松弛耦合 CHT：必须同时含流体与固体区且能量与流动方程开启；密度基求解器、多孔区、Mapped 网格界面、含壳导热区、已选时间平均显式热耦合或界面重构/动态网格的自适应均不可用；流固界面网格须保持不变。
aliases: [Loosely Coupled CHT 限制, 松弛耦合共轭传热条件, loosely coupled conjugate heat transfer limitations]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.2.5.2 Loosely Coupled Conjugate Heat Transfer
    lines: "#L64213-#L64235"
related:
  - "[[Fluent松弛耦合CHT-耦合方法与频率设置流程]]"
  - "[[Fluent时间平均显式热耦合-设置流程与网格分割警告]]"
  - "[[Fluent固体时间步长-自动计算公式与近似性质]]"
supersedes: []
updated: 2026-12-31
---

# Fluent松弛耦合CHT-限制条件速查

## 查询对象与口径

查询 §16.2.2.5.2 的 Loosely Coupled Conjugate Heat Transfer（松弛耦合共轭传热）**能力与限制**（`#L64213-#L64235`）。键为条件项，值为「必须 / 要求 / 不可用 / 禁用」口径。背景口径：默认全耦合（全计算域含流体与固体一起求解，每次迭代/流体时间步更新）；松弛耦合改用多域架构，仅在少数时刻解固体能量场，未解固体时把固体温度边界赋给流体域，再按耦合方法周期性同时求解（`#L64211`）。

## 键值表

| 键（条件项） | 对应值（是否允许 / 要求） | 原文依据 |
|:---|:---|:---|
| 算例同时包含流体区与固体区 | **必须** | `#L64217` |
| 能量方程与流动方程均启用 | **必须** | `#L64219` |
| 密度基求解器 | **不可用** | `#L64221` |
| 流固界面网格保持不变 | **要求**；界面做 dynamic mesh 或 automatic adaption 的重构/铺层时**不支持** | `#L64225` |
| 多孔区（porous zones） | **不可用** | `#L64227` |
| 网格界面使用 Mapped 选项 | **不可用** | `#L64229` |
| 已对一个或多个耦合壁选择时间平均显式热耦合 | **禁用**松弛耦合 CHT | `#L64231` |
| 算例含壳导热区（shell conduction zones） | **禁用** | `#L64233` |

## 未定项与边界

- **易混口径**：时间平均显式热耦合与松弛耦合 CHT 的 Time-Averaged Explicit 方法使用同一显式耦合格式；前者**每个流体时间步**都解固体域，后者只在**指定的耦合频率**解固体域（`#L64235`）。
- **未定项**：原文只列允许/禁用条件，未给出密度基、多孔区等被排除的机理说明或版本例外；本表不补猜。耦合方法与频率设置见 [[Fluent松弛耦合CHT-耦合方法与频率设置流程]]。

## 相关

- [[Fluent松弛耦合CHT-耦合方法与频率设置流程]]
- [[Fluent时间平均显式热耦合-设置流程与网格分割警告]]
- [[Fluent固体时间步长-自动计算公式与近似性质]]
