---
type: concept
title: Fluent迹线导出-FieldView与EnSight格式
question: Fluent 迹线数据导出到文件时可选哪三种 Type，各自的文件内容、格式与 EnSight 命名要求是什么？
description: 汇总迹线 Write to File 的 Standard、Geometry、EnSight 三种导出的扩展名、内容与适用条件，重点说明 EnSight 的命名与同目录文件要求。
aliases:
  - 迹线导出
  - Write to File pathlines
  - FIELDVIEW .fvp
  - EnSight .encas
  - .ibl 几何
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.1.5.2.12
    lines: "#L112617-#L112693"
related:
  - "[[Fluent等值线取值-节点值与边界值口径]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent迹线导出-FieldView与EnSight格式

> 覆盖：《Ansys Fluent User's Guide》§40.1.5.2.12（#L112617-#L112693）。

## 定义与入口

Pathlines 对话框勾选 **Write to File** 并执行 Pulse/Display 后，可把当前显示的迹线写到文件；在 **Type** 下拉中选择三种格式之一。也可通过 TUI `display → path-lines → write-to-files` 完成（§40.1.5.2.12，#L112617-#L112693）。

## 三种导出格式对照

| Type | 扩展名/别名 | 写出的内容 | 关键约束 |
|---|---|---|---|
| **Standard** | FIELDVIEW `.fvp` | 稳态轨迹写 ASCII、瞬态写 BINARY；每轨迹含按颜色着色的标量（color-by scalar）与 particle_id 两个变量 | 文本/二进制由稳态/瞬态自动决定；给第三方 FIELDVIEW 读取用 |
| **Geometry** | `.ibl` | GAMBIT 几何格式的迹线曲线（`begin curve` … 逐点坐标） | 仅几何曲线，不含流场变量 |
| **EnSight** | `.mpg`（坐标）+ `.mscl`（标量）+ `.encas` 案例文件（新名 `<root>.new.encas`） | 每个时间步的坐标与所选标量；需要已有 EnSight Case Gold 文件 | EnSight Encas File Name 必须指向已有 case；名称规则见下 |

（§40.1.5.2.12，#L112617-#L112693）

## EnSight 导出规则

- EnSight 导出生成 `.mpg`（每时间步节点坐标）、`.mscl`（标量）以及新的 case 文件，新 case 文件名规则为 **原文件名插入 `.new`**：例如 `test.encas` → `test.new.encas`（#L112617-#L112693）。
- 导出前需要已有 EnSight Case Gold 文件；在对话框填 **EnSight Encas File Name**，并可设 **Time Steps For EnSight Export**（导出覆盖的时间步）（#L112617-#L112693）。
- 若只导出一个（或少数）时间步，EnSight 读取时按写出的时间步集合显示；要完整动画需导出全部相关时间步（#L112617-#L112693）。

## 适用范围与边界

- 该导出写的是**当前显示时的迹线数据**：受 Pathlines 对话框的 Style Steps、Path Skip、Coarsen、Relative Pathlines 等影响（这些选项决定迹线采样点）；不是全流场数据（#L112617-#L112693）。
- 稳态用 ASCII、瞬态用 BINARY 是 Standard 格式的固定行为，下游工具必须能读对应编码（#L112617-#L112693）。
- XY Plot 开启时 Pathlines 的定义不能用于 Scene，但 Write to File 导出本身与 Scene 无必然关系。

## 相关

- [[Fluent等值线取值-节点值与边界值口径]]
- [[Fluent后处理数据导出-各格式选项与限制]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
