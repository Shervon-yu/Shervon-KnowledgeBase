---
type: concept
title: Fluent等值线取值-节点值与边界值口径
question: Fluent 云图/等值线中的 Node Values 与 Boundary Values 分别控制什么，哪些情形必须改用单元值或面值？
description: 说明等值线节点值/单元值与边界值的默认、组合表现，以及间断区、face-only 函数、报告一致性核对时的取值选择。
aliases:
  - Node Values
  - Boundary Values
  - 等值线节点值
  - 云图单元值
  - bnv
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.1.3.3.4
    lines: "#L112093-#L112142"
related:
  - "[[Fluent迹线导出-FieldView与EnSight格式]]"
  - "[[FluentLIC-方向不敏感与使用限制]]"
  - "[[Fluent云图与矢量图-范围显示规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent等值线取值-节点值与边界值口径

> 覆盖：《Ansys Fluent User's Guide》§40.1.3.3.4（#L112093-#L112142）。

## 定义

在 Contours 对话框的 Options 中有两个取值开关（§40.1.3.3.4，#L112093-#L112142）：

- **Node Values**：默认开启。开启时把单元中心值插值到节点显示；关闭时显示单元中心值（cell values）。
- **Boundary Values**：控制边界上的显示值是否使用边界面的值（boundary face values）。当边界值可用时，开启 Node Values 则边界变量插值到节点显示；关闭 Node Values 时显示边界面的值。边界值是否可用因变量/边界而异（相关表中以 bnv 标注）。

## 判据：何时用什么值

1. **线等值线（line contours）与 profile 轮廓**：始终使用节点值，User 无法改成单元值（#L112093-#L112142）。
2. **要看清楚尖锐变化/间断**：关闭 Node Values 用 filled contours 显示单元值。典型情形：多孔介质跳变、2D fan 边界、激波，或任何变量有间断/跃变处；开启节点值时节点平均会把间断抹平（#L112093-#L112142）。
3. **Wall Shear Stress 等 face-only 函数**：在边界 zone 表面上，即使处于“单元值”模式，显示的也是面值（face values）；面值更准确，因为该函数只在面网格上计算。若显示在后处理面（postprocessing surface）上，则在单元值模式下显示的是该面所在单元的值（#L112093-#L112142）。
4. **与报告（report）/XY 图数值对比**：为与报告一致，应开启 Boundary Values（边界条件允许的变量下边界值来自面值）；若关掉它，边界上显示的是相邻单元中心值，会与报告的口径不同（#L112093-#L112142）。
5. **同一壁面两侧耦合交界**：节点值在交界处可能略有差异（不同侧的插值/边界值来源不同），比较时应意识到或改用单元值（#L112093-#L112142）。

## 与速度边界的关系

在壁面（wall zone）上画速度云图并开启 Boundary Values 时，Fluent 显示的是用户设定的壁面速度（无滑移壁面即 0），而不是近壁第一层单元的反推速度（#L112093-#L112142）。

## 与节点值口径的平滑性

- 节点值经插值后曲线/云图通常更平滑；单元值呈阶梯状，能保留梯度陡峭处的跳变（§40.1.3.3.4，#L112093-#L112142）。
- 该口径同样适用于矢量图与迹线：矢量在每个单元中心取单元值，不受节点值插值影响；迹线的节点值/单元值开关见迹线页。

## 相关

- [[Fluent迹线导出-FieldView与EnSight格式]]
- [[Fluent云图与矢量图-范围显示规则]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
