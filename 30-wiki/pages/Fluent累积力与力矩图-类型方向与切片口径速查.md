---
type: concept
title: Fluent累积力与力矩图-类型方向与切片口径速查
question: Fluent 的 Cumulative Plot 有哪几种类型，Direction、Number of Divisions 与统计平均选项各是什么口径？
description: 说明 Cumulative Plot 的四类输出、切片平面垂直于 Direction 且 Number of Divisions 为穿过所选壁面的切片数，以及启用 Force Statistics 后才可用平均值替代瞬时值。
aliases:
  - Cumulative Plot
  - Cumulative Force
  - Cumulative Moment
  - Cumulative Force Coefficient
  - 累积力图
  - 累积力矩图
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.13
    lines: "#L116652-#L116699"
related:
  - "[[FluentXY图与直方图-数据来源与选项速查]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent累积力与力矩图-类型方向与切片口径速查

> 覆盖：《Ansys Fluent User's Guide》§40.13（#L116652-#L116699）。页型：P-04 查表页。

## 查询对象与口径

Cumulative Plot 用于观察力与力矩（或系数）沿某一方向如何逐步累积（典型如沿车身长度），从而识别哪些区域贡献更大（§40.13，#L116652-#L116655）。

## 入口与步骤

- 入口：Results→Plots→Cumulative Plot→New...（§40.13.1，#L116656-#L116660）。
- 步骤（§40.13.1，#L116666-#L116694）：
  1. （可选）填写 Name。
  2. 在 Options 组选累积图类型（见下表）。
  3. 在 Cumulative Plot Options 组设 Direction 与 Number of Divisions。
  4. 力类指定 Force Direction；力矩类指定 Moment Center 与 Moment Axis。
  5. （可选）启用 Compute from Force Statistics，用统计平均值代替瞬时值。
  6. 选择参与作图的 Zones。
  7. 点击 Save/Plot。

## 类型与必填参数

| Options 选择 | 含义 | 需指定 |
|---|---|---|
| Cumulative Force | 累积力 | Direction、Number of Divisions、Force Direction |
| Cumulative Force Coefficient | 累积力系数 | Direction、Number of Divisions、Force Direction |
| Cumulative Moments | 累积力矩 | Direction、Number of Divisions、Moment Center、Moment Axis |
| Cumulative Moment Coefficient | 累积力矩系数 | Direction、Number of Divisions、Moment Center、Moment Axis |

（§40.13.1，#L116670-#L116688）

## Direction 与切片

- **Direction**：按 Number of Divisions 创建的平面**垂直于 Direction**（#L116684）。
- **Number of Divisions**：沿 Direction 在其选定的 Wall Zones 上切出的切片/切割数量，Fluent 在这些切分上计算累积力或力矩（#L116682、#L116686）。
- 沿该方向 Fluent 在所选曲面上做划分并计算累积量；切片穿过的是所选的 Wall Zones（#L116682、#L116686、#L116692）。

## 统计平均选项

- **Compute from Force Statistics** 仅在 Sampling Options 对话框已启用 Force Statistics 时出现/可用；勾选后用平均值而非瞬时值作图（#L116690）。

## 相关

- [[FluentXY图与直方图-数据来源与选项速查]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
