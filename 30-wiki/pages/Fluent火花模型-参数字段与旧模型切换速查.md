---
type: concept
title: Fluent火花模型-参数字段与旧模型切换速查
question: Fluent 火花点火模型每个火花要填哪些字段（坐标、初始半径、起始时间、持续时间、能量、火焰速度模型），数量上限与新旧模型切换的 TUI 命令是什么？
description: 查表：最多16个火花、逐个On/Off；Spark Ignition Edit 设中心、Initial Radius、Start Time、Duration、Energy、Flame Speed Model；缸内 Start Time 用曲轴转角、Duration 用秒，后续循环按式13.30；Energy 默认0，正值在Duration内均分；旧模型由 TUI spark-model 切换。
aliases: [Spark Ignition parameters, spark-model TUI, old spark model, Energy spark, Initial Radius, Flame Speed Model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §21.1
    lines: "#L75200-#L75238"
related: ["[[Fluent火花模型-启用与火花设置流程]]", "[[Fluent自燃模型-敲缸与诱导期模型选型对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent火花模型-参数字段与旧模型切换速查

> 覆盖：§21.1（#L75200-#L75238，含图 21.1 Spark Ignition 对话框、图 21.2 Spark Ignition Edit 对话框）

## 查询对象与口径

`Spark Ignition` 对话框（火花列表、On 开关）与 `Spark Ignition Edit` 对话框（单火花参数）；适用范围仅瞬态、与 Species Transport（volumetric reactions）或 Premixed Combustion（C 或 G 方程）配用（见启用流程页）#L75200-#L75202。

| 字段 / 控件 | 取值或默认 | 含义与备注 | 依据 |
|:---|:---|:---|:---|
| 火花数量上限 | **16 个** | 超出不可再加；每个火花有独立 **On** 复选框可启停 | #L75204 |
| **Spark Ignition / New Spark Model 切换** | R14.5 起 case 默认 **新火花模型** | 可在 Spark Ignition 对话框打开旧模型（turning on the Spark Ignition dialog）；TUI 命令 `define/models/species/spark-model` 可切回旧模型（也可切回） | #75202 |
| 火花中心坐标（X/Y/Z） | 用户输入 | Spark Ignition Edit 中的火花位置（以界面标签为准） | #L75206 |
| **Initial Radius** | 用户输入 | 初始火核半径 | #L75206 |
| **Start Time** | 用户输入（常规模型：秒；缸内模型：曲轴转角） | 缸内模型中以曲轴转角指定，且针对完整循环；后续循环由理论指南式 13.30 换算 | #L75226-#L75232 |
| **Duration** | 用户输入（秒） | 持续时间；缸内模型下**仍以秒计** | #L75228-#L75232 |
| **Energy** | **默认 0** | 正值为在 Duration 内均匀释放的额外能量；并非引燃混合气所必需（手册指出能量不是必须） | #L75234 |
| **Flame Speed Model** | 下拉选择 | 火花点火处的火焰速度模型选择 | #L75236 |

## 缸内模型 Start Time 规则

- Start Time 用**曲轴转角**（不是秒），Duration 用秒 #L75226-#L75232。
- Start Time 指完整循环的起点角；后续循环的起点角按理论指南式 13.30 计算（因循环持续时间可能因流场变化而变）#L75230-#L75232。
- 火花参数是否生效亦取决于燃烧模型（Species Transport 必须 volumetric reactions；预混须 C 或 G 方程）#L75200。

## 旧模型切换操作

1. 确认 case 版本：R14.5 起默认新模型；用旧模型须显式切换 #L75202。
2. GUI：进入 Spark Ignition 设置时可打开旧模型开关（Spark Ignition 对话框）；TUI：`define/models/species/spark-model` 切换，可切回新模型 #L75202。
3. 切后按旧模型对应输入界面检查各火花字段是否保留/需重填（原文仅述切换入口，不保证字段一一映射）。

## 边界

- 稳态模型无火花参数；必须先改瞬态 #L75200。
- Energy=0 仍能靠火焰速度模型引燃，不要误以为必须给正大能量 #L75234。
- 本页按原文只列 6 项 Edit 字段；GUI 中若另有附加字段以实际版本为准；勿把 Duration 的秒与 Start Time 的曲轴角混淆 #L75226-#L75236。

## 相关

- [[Fluent火花模型-启用与火花设置流程]]
- [[Fluent自燃模型-敲缸与诱导期模型选型对照]]
