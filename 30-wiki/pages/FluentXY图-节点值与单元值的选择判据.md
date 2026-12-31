---
type: concept
title: FluentXY图-节点值与单元值的选择判据
question: Fluent 解数据 XY 图中 Node Values 默认如何取值，何时必须关掉它来显示单元值？
description: 解数据 XY 图默认开启 Node Values 显示插值到节点的值；遇多孔介质、2D fan、激波等间断时必须关掉它以显示单元值，并说明 face-only 函数在边界面的特例。
aliases:
  - XY Plot Node Values
  - plot/setboundary-val-off
  - 节点值 单元值 XY图
  - Boundary Values XY plot
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.11.2.2.2
    lines: "#L115827-#L115833"
related:
  - "[[FluentXY图与直方图-数据来源与选项速查]]"
  - "[[Fluent累积力与力矩图-类型方向与切片口径速查]]"
  - "[[Fluent等值线取值-节点值与边界值口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentXY图-节点值与单元值的选择判据

> 覆盖：《Ansys Fluent User's Guide》§40.11.2.2.2（#L115827-#L115833）。页型：P-01 断言页。

## 断言

**想看清多孔介质、2D fan 边界、激波等间断时，XY 图必须关闭 Node Values（改用单元值）**；否则节点平均会把间断抹平，图上显示不出跳变（§40.11.2.2.2，#L115833）。

## 取值规则

- **默认**：Node Values 开启，XY 图显示插值到节点的值；边界处只要可得到边界值也按边界值显示（§40.11.2.2.2，#L115829）。
- **关闭 Node Values**：显示单元中心值；节点平均曲线通常比单元值曲线更光滑（§40.11.2.2.2，#L115829）。
- **想在边界显示单元中心值而非边界面值**：设 TUI `plot/setboundary-val-off` 为 yes，再关闭 Node Values（§40.11.2.2.2，#L115829）。
- **face-only 函数的特例**：Wall Shear Stress 这类函数在边界 zone 面的"cell values"实际上就是面值（face-only 函数在面上而非单元上计算，面值更准确）；在内部后处理曲面上，cell values 显示的是所在单元内的值（§40.11.2.2.2，#L115831）。

## 判据

| 情形 | 选择 | 原因 |
|---|---|---|
| 常规光滑解曲线、要看节点平均的平滑趋势 | Node Values 开 | 插值到节点，曲线更光滑（#L115829） |
| 多孔介质、2D fan 边界、激波等间断/跳变 | Node Values 关（单元值） | 节点平均会把间断抹平（#L115833） |
| 边界上要严格显示单元中心值 | `plot/setboundary-val-off` yes + Node Values 关 | 默认会显示边界值（#L115829） |
| Wall Shear Stress 等 face-only 量在边界 zone 面上 | 用 cell values 即可 | 边界面上显示的实为更准确的面值（#L115831） |

## 与等值线取值的对照

等值线的 Node Values / Boundary Values 组合口径与本页规则相近但入口不同，见 [[Fluent等值线取值-节点值与边界值口径]]。

## 相关

- [[Fluent等值线取值-节点值与边界值口径]]
- [[FluentXY图与直方图-数据来源与选项速查]]
