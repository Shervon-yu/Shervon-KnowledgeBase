---
type: concept
title: Fluent火花模型-启用与火花设置流程
question: 怎样在 Fluent 中启用火花点火模型、选择新旧火花模型、添加/编辑/启停火花并设置火花能量与缸内曲轴转角起点？
description: 操作流程：火花模型仅瞬态，配 Species Transport（须体积反应）或预混 C/G 方程；R14.5 起默认新模型，旧模型可切换；最多 16 个火花可逐个 On/Off；Spark Ignition Edit 设中心、初始半径、起始时间、持续时间、能量、火焰速度模型；缸内起始时间为曲轴转角、Duration 为秒，后续循环按式13.30；Energy 默认0，正值为额外能量。
aliases: [Spark Ignition, 火花点火模型启用, Spark Ignition Edit, new spark model, 缸内火花起点]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §21.1
    lines: "#L75194-#L75261"
related: ["[[Fluent火花模型-参数字段与旧模型切换速查]]", "[[Fluent自燃模型-敲缸与诱导期模型选型对照]]", "[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent缝隙模型-crev.out数据文件格式与后处理速查]]", "[[Fluent缝隙模型-环组几何设置与求解流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent火花模型-启用与火花设置流程

> 覆盖：§21.1 Using the Spark Model（#L75194-#75261）

## 前提与适用范围

- **仅瞬态公式（transient formulation）可用**火花模型 #L75200。
- 可与以下燃烧模型配用 #L75200：
  - **Species Transport** 模型且启用**体积反应（volumetric reactions）**；
  - **Premixed Combustion** 模型且使用 **C 方程或 G 方程**。
- 从 **R14.5** 起 case 文件使用**新火花模型**；仍可改用旧模型（见参数速查页的切换方式）#L75202。
- 做汽油机/内燃机缸内燃烧时须启用 In-Cylinder 动网格与相应燃烧模型，见后面曲轴转角说明 #L75226-#L75232。

## 操作步骤

1. **启用燃烧模型**：按 §20.2 预混燃烧或 §8 组分输运设定 Species Transport（volumetric reactions）或 Premixed Combustion（C/G 方程）#L75200、#L74248。
2. **打开 Spark Ignition 对话框**：在相应模型设置中进入 Spark Ignition（新模型）/需要时用旧模型（切回旧模型的入口同见参数速查页）#L75202。
3. **逐个定义火花**：最多可定义 **16 个火花（sparks）**；对话框中每个火花旁有 **On** 复选框可单独启用/停用 #L75204。
4. **编辑火花**：选中火花后进入 **Spark Ignition Edit** 对话框，设定火花中心坐标、初始半径、起始时间、持续时间、能量、火焰速度模型等（各字段含义、单位与缸内特殊规则见 [[Fluent火花模型-参数字段与旧模型切换速查]]）#L75206-#L75238。
5. **缸内模型特别注意起始时间**：缸内模型下 Start Time 以**曲轴转角（crank angle）**指定而非以秒；**Duration 仍以秒计**；Start Time 针对**完整循环**，后续循环按理论指南式 13.30 换算（见参数速查页）#L75226-#L75232。
6. **能量设置**：Energy 默认 **0**；设为正值表示在指定 Duration 内均匀释放的**额外能量**；手册说明能量并非点燃混合气所必需（点火由模型按火焰速度自行传播），默认 0 即可 #L75234。
7. **选择火焰速度模型**：在 Flame Speed Model 下拉中选合适模型（如常数/UDF/其他修正火焰速度模型；具体选项名以界面为准）#L75236。
8. **运行瞬态求解**：按 §29 设置时间步与迭代，启动瞬态计算，观察火花引燃与火焰传播 #L75200。

## 边界与常见错误

- 稳态公式下不可用火花模型，必须切瞬态 #L75200。
- 用 Species Transport 但未启体积反应（只做非预混/PDF 或表面反应）不满足条件 #L75200。
- 缸内模型仍按“秒”理解 Start Time 是错的：Start Time 是曲轴角，Duration 是秒；后续循环还须用式 13.30 复核 #L75226-#L75232。
- 火花数超过 16 个不允许 #L75204。
- 旧 spark 模型与新 spark 模型在 R14.5 及以后默认不同；打开旧版 case 若不切换可能看似“火花不生效”，须确认当前启用的模型入口 #L75202。

## 相关

- [[Fluent火花模型-参数字段与旧模型切换速查]]
- [[Fluent自燃模型-敲缸与诱导期模型选型对照]]
- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent缝隙模型-crev.out数据文件格式与后处理速查]]
