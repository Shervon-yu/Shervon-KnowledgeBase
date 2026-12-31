---
type: concept
title: Fluent时间推进-固定自适应与UDF方法选型
question: Fluent 2024 R2 瞬态计算的 Time Advancement 中，Fixed、Adaptive、User-Defined Function 三种类型及各自 Method 如何按需求选择？
description: 依据 §51.16.1，按选择任务对照 Fixed（User-Specified/Period-Based/Frequency-Based）、Adaptive（CFL-Based/Error-Based/Multiphase-Specific）与 UDF（DEFINE_DELTAT）的适用需求与限制，并给出按需求直选的分支。
aliases: [Time Advancement, Fluent Time Stepping Type, Adaptive Method, CFL-Based, Error-Based, Multiphase-Specific, Fixed Time Stepping]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.16 Run Calculation Task Page
    lines: "#L153161-#L154242"
  - book: Ansys Fluent User's Guide
    section: §51.16.1 Time Advancement (Run Calculation Task Page)
    lines: "#L153263-#L153315"
related:
  - "[[Fluent自适应时间步-控件默认值与运行约束速查]]"
  - "[[Fluent自适应时间步-初始时间步长区间约束]]"
  - "[[Fluent多相自适应时间步长-物理约束公式体系]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent时间推进-固定自适应与UDF方法选型

> 覆盖《Ansys Fluent User's Guide》§51.16（`#L153161-#L154242`）中的 Run Calculation → Time Advancement 段（`#L153263-#L153315`）。本页只回答“按什么需求选哪种 Type 与 Method”；各数值默认值与启动约束分别见 [[Fluent自适应时间步-控件默认值与运行约束速查]]、[[Fluent自适应时间步-初始时间步长区间约束]]。

## 选择任务与约束

- Time Advancement 仅在瞬态流动计算（transient flow calculations）时出现（`#L153265`）。
- **先选 Type，再选 Method**：Type 决定 Method 下拉列表中可选的项（`#L153267-#L153269`）。
- 三种 Type：Fixed、Adaptive、User-Defined Function（UDF）（`#L153271-#L153283`）。
- Fixed 的三种 Method 要求 Type=Fixed；Adaptive 的三种 Method 要求 Type=Adaptive；UDF 无子 Method，直接选 UDF（`#L153289-#L153315`、`#L153375-#L153377`）。

## 候选 × 准则对照

| Type | Method | 何时选它（适用需求） | 关键限制 / 口径 | 出处 |
|:---|:---|:---|:---|:---|
| Fixed | User-Specified | 要用固定时间步长（等于指定 Time Step Size） | 步长不再随求解改变 | `#L153271-#L153273`、`#L153289-#L153291` |
| Fixed | Period-Based | 以指定周期（秒）为基准定步长与步数 | 仅 Fixed 下可选 | `#L153293-#L153295` |
| Fixed | Frequency-Based | 以指定频率（Hz）为基准定步长与步数 | 仅 Fixed 下可选 | `#L153297-#L153299` |
| Adaptive | CFL-Based | 需步长随求解修改以满足 Courant–Friedrichs–Lewy 条件 | 使用指定的 Courant Number；属于 Adaptive 类型 | `#L153277-#L153279`、`#L153301-#L153303` |
| Adaptive | Error-Based | 需按时间积分截断误差控制步长 | 使用指定的 Error Tolerance；属于 Adaptive 类型 | `#L153277-#L153279`、`#L153305-#L153307` |
| Adaptive | Multiphase-Specific | 多相界面流需按界面单元 Global Courant Number 调步长 | 适用所有用隐式或显式体积分数格式的多相模型，**湿蒸汽模型除外**；VOF 还包含基于物理与移动网格 Courant 数的附加约束 | `#L153309-#L153315` |
| User-Defined Function | （无子 Method） | 时间步长由用户 UDF 定义 | 必须用 `DEFINE_DELTAT` 宏；从 User-Defined Time Step Size 下拉列出可用 UDF | `#L153281-#L153283`、`#L153375-#L153377` |

## 推荐分支（按需求直选）

以下分支是把上表“适用需求”落到选择动作，不是额外的性能经验：

1. 步长固定、由用户直接给值 → **Fixed → User-Specified**（`#L153289-#L153291`）。
2. 步长固定、由周期（秒）驱动 → **Fixed → Period-Based**（`#L153293-#L153295`）。
3. 步长固定、由频率（Hz）驱动 → **Fixed → Frequency-Based**（`#L153297-#L153299`）。
4. 步长要随求解自适应、以 CFL 为目标 → **Adaptive → CFL-Based**（`#L153301-#L153303`）。
5. 步长要随求解自适应、以截断误差为目标 → **Adaptive → Error-Based**（`#L153305-#L153307`）。
6. 多相（隐式/显式体积分数、非湿蒸汽）且要按界面单元 Global Courant Number 控步长 → **Adaptive → Multiphase-Specific**；VOF 的物理约束与移动网格约束随之生效（`#L153309-#L153315`）。
7. 步长由现有 `DEFINE_DELTAT` UDF 决定 → **User-Defined Function**（`#L153281-#L153283`）。

## 验证要求

- 选定后确认 Method 下拉中的实际选项与上表一致（Type 决定可选 Method，`#L153269`）。
- Adaptive 方案继续核对：Courant Number 默认 1、Error Tolerance 默认 0.01、Global Courant Number 默认 2，以及时间步上下限、步长变化因子和 VOF 附加约束，见 [[Fluent自适应时间步-控件默认值与运行约束速查]]。
- Adaptive 的启动步长必须落在最小/最大时间步长之间，选值口径见 [[Fluent自适应时间步-初始时间步长区间约束]]。
- Multiphase 的物理时间尺度公式、推荐 Courant 取值与有效全局 Courant 数口径见 [[Fluent多相自适应时间步长-物理约束公式体系]]。

## 相关

- [[Fluent自适应时间步-控件默认值与运行约束速查]]
- [[Fluent自适应时间步-初始时间步长区间约束]]
- [[Fluent多相自适应时间步长-物理约束公式体系]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Ansys Fluent User's Guide]]
