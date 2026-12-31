---
type: concept
title: Fluent压力基设置-方程求解顺序与动量修正形式
question: 压力基求解器的方程求解顺序（equation-ordering）在哪设置、有哪些可选值、哪类流动推荐 optimized-for-volumetric-expansion，动量离散的 correction form 默认是否启用、有何好处、如何关闭？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.3.5–§36.3.6：说明压力基方程求解顺序 equation-ordering 的两选项与适用范围（多相不可用），以及动量离散 correction form 默认启用、五点好处与关闭命令。
aliases: [Equation Order, equation-ordering, Correction Form of Momentum Discretization, correction-form, 方程求解顺序, 动量修正形式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.3.5
    lines: "#L104226-#L104233"
  - book: Ansys Fluent User's Guide
    section: §36.3.6
    lines: "#L104234-#L104257"
related: ["[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent非迭代时间推进NITA的设置与兼容性]]", "[[Fluent求解器导言-压力基与密度基及算法选型]]", "[[Fluent梯度限制器-类型限制方向与滤波]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent压力基设置-方程求解顺序与动量修正形式

## 查询对象与口径

两个压力基求解器设置（均针对 pressure-based solver）：方程求解顺序（仅影响瞬态收敛速度，§36.3.5）与动量离散的 correction form（默认开启，§36.3.6）。入口均为 TUI：`solve → set → ...`。

## 键值表

| 键 / 设置 | 取值 | 作用 / 说明 | 出处 |
|---|---|---|---|
| `solve → set → equation-ordering` | standard（默认） | 对应 Theory Guide 图 23.7（迭代时间推进，分离式）与图 23.8（非迭代时间推进）的方程顺序 | `#L104226-#L104230` |
| 同上 | optimized-for-volumetric-expansion | 推荐用于密度强烈依赖热效应、化学组成等的流动（如燃烧模拟） | `#L104230` |
| 可用范围 | 仅瞬态、压力基 | 启用多相模型（multiphase model enabled）时该文本命令不可用 | `#L104232` |
| `solve → set → advanced → correction-form` | 默认启用修正形式 | 默认即使用离散动量方程的 correction form（Theory Guide: Correction Form Discretization of the Momentum Equations） | `#L104234-#L104236` |
| 关闭修正形式 | 该 TUI 命令 | 关闭后失去下列好处；原文 Note：未来版本将不能关闭 correction form，该命令会被移除 | `#L104252-#L104256` |

**correction form 的好处（§36.3.6）**：

- 在累加源项时避免浮点误差积累，使含大源项的方程数值上更稳健（`#L104238-#L104240`）。
- 让更多模拟可用单精度执行（`#L104242`）。
- 提高压力基 coupled 求解器的稳健性（`#L104244`）。
- 提高压力基 coupled 求解器的速度（`#L104246`）。
- 与密度基 coupled 求解器更一致（`#L104248`）。

## 未定项与例外

- 原文未列出 optimized-for-volumetric-expansion 的具体方程顺序清单（需查 Theory Guide 对应章节）。
- 原文对 correction form 未给出定量收益数字（如提速百分比）。

## 相关

- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent非迭代时间推进NITA的设置与兼容性]]
- [[Fluent求解器导言-压力基与密度基及算法选型]]
- [[Fluent梯度限制器-类型限制方向与滤波]]
