---
type: concept
title: Fluent自适应时间步-控件默认值与运行约束速查
question: Fluent 自适应时间步（CFL-Based、Error-Based、Multiphase-Specific）相关控件有哪些默认值、取值口径与运行限制？
description: 依据 §51.16.1，查表给出 Courant Number 默认 1、Error Tolerance 默认 0.01、Global Courant Number 默认 2、Moving Mesh Courant Number 默认 1、Reporting Interval 默认 1 及上下限、步长变化因子、VOF 约束等口径。
aliases: [Adaptive Time Stepping defaults, Fluent自适应时间步默认值, Error Tolerance, Global Courant Number, Step Change Factor]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.16 Run Calculation Task Page
    lines: "#L153161-#L154242"
  - book: Ansys Fluent User's Guide
    section: §51.16.1 Time Advancement (Run Calculation Task Page)
    lines: "#L153263-#L153721"
related:
  - "[[Fluent时间推进-固定自适应与UDF方法选型]]"
  - "[[Fluent自适应时间步-初始时间步长区间约束]]"
  - "[[Fluent多相自适应时间步长-物理约束公式体系]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Fluent残差定义与收敛判据]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent自适应时间步-控件默认值与运行约束速查

> 覆盖《Ansys Fluent User's Guide》§51.16 中 Time Advancement 与 Adaptive Time Stepping 相关控件（`#L153263-#L153721`）。本页是 P-04 查表页：默认值、取值口径与出现条件；选型判断见 [[Fluent时间推进-固定自适应与UDF方法选型]]，启动步长约束见 [[Fluent自适应时间步-初始时间步长区间约束]]。

## 查询对象与口径

控件位于 Run Calculation → Time Advancement（Adaptive 或 UDF 类型时相关）及 Settings... 打开的 Adaptive Time Stepping Dialog Box（`#L153407-#L153413`）。下文“默认值”只指原文明确写出的默认值；用户设上下限的项不给默认值。

## 键值表：自适应方法参数

| 控件 | 默认值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Courant Number（CFL-Based） | **1** | 供 CFL-Based 时间步进使用的 Courant 数 | `#L153363-#L153365` |
| Error Tolerance（Error-Based） | **0.01**（多数算例可接受） | 计算截断误差与之比较的阈值；**增大** → 时间步变大、精度降低；**减小** → 时间步变小、精度提高但计算更耗时 | `#L153367-#L153369` |
| Global Courant Number（Multiphase-Specific） | **2** | 供多相特定时间步进使用的全局 Courant 数 | `#L153371-#L153373` |
| Time Step Size Update Interval | 整数步数（无默认声明） | 每隔多少个时间步更新一次自适应步长 | `#L153407-#L153409` |
| Setting...（按钮） | — | 打开 Adaptive Time Stepping Dialog Box 进一步设置 | `#L153411-#L153413` |

## 键值表：上下限与步长变化因子（Adaptive Time Stepping 对话框）

| 控件 | 默认值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Minimum / Maximum Time Step Size | 用户设定 | 允许的时间步长上下限 | `#L153703-#L153705` |
| Minimum / Maximum Step Change Factor | 用户设定 | 限制每步步长变化幅度，使高频噪声下的步长更平滑；**步长变化因子**口径：CFL-Based 与 Multiphase-Specific 为“当前步 / 上一步”；Error-Based 为“指定容限 / 计算截断误差” | `#L153709-#L153711` |
| Moving Mesh Courant Number | **1** | 仅在 VOF 模型、启用 Moving Mesh CFL Constraint 时可用；且仅 Frame Motion、Mesh Motion 或 Dynamic Mesh 算例可用 | `#L153713-#L153717` |
| Physics Based Constraint（开关） | — | VOF only；启用后把粘性、声学、重力、表面张力等时间尺度计入步长估计 | `#L153719-#L153721` |

## 键值表：运行与输出控件（Adaptive / 隐式瞬态）

| 控件 | 默认值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Duration Specification Method | — | 仅 Adaptive 或 UDF 类型可用；可选 total time、total number of time steps、incremental time、incremental number of time steps；**total** 计入已经求解的时间/步数并据此停止，**incremental** 不论此前已算多少再推进指定量 | `#L153317-#L153319` |
| Time Step Size | — | 物理时间步长的大小（Fixed 类型下直接使用） | `#L153357-#L153359` |
| Number of Fixed Time Steps | — | 在步长开始变化前，按 Initial Time Step Size 执行的固定大小时间步数 | `#L153379-#L153381` |
| Max Iterations/Time Step | — | 仅隐式非稳态：每个时间步内最大内迭代次数；收敛判据提前满足则进入下一时间步 | `#L153387-#L153389` |
| Reporting Interval | **1** | 每多少个时间步打印/绘制残差监控，同时决定多久检查一次收敛；**只影响残差的收敛检查，不影响 report definitions 的收敛检查** | `#L153391-#L153401` |
| Profile Update Interval | — | 每隔多少次迭代更新边界 profile 的 UDF；同时控制命名表达式值的更新频率 | `#L153403-#L153405` |
| Extrapolate Variables（Options） | — | 预测下一时间步的解变量值，作为当前时间步内迭代的初始猜测 | `#L153419-#L153421` |
| Specify Solid Time Step Size | — | 仅瞬态、域内存在固体区且能量方程开启时可用；启用后可给固体区单独指定或自动计算固体时间步长，用较大的固体时间步长可降低收敛问题风险 | `#L153427-#L153439` |

## 未定项与边界

- Adaptive 仅瞬态计算出现；UDF 必须使用 `DEFINE_DELTAT`（`#L153281-#L153283`）。
- Multiphase-Specific 基于界面单元 Global Courant Number：对流时间尺度估计适用于使用隐式/显式体积分数格式的多相模型，**湿蒸汽模型除外**；VOF 还包含物理约束与移动网格 Courant 约束（`#L153309-#L153315`）。
- Moving Mesh Courant Number 与 Physics Based Constraint 仅在 VOF 模型下出现；前者还要求启用 Moving Mesh CFL Constraint 且算例属于 Frame Motion / Mesh Motion / Dynamic Mesh（`#L153713-#L153721`）。
- Minimum/Maximum Time Step Size 与 Minimum/Maximum Step Change Factor 是用户设定项，原文此处未给默认数值，不要套用多相特定时间步长章节的推荐值。
- 初始步长的硬约束与沿用规则单列在 [[Fluent自适应时间步-初始时间步长区间约束]]；多相时间尺度的公式与推荐 Courant 范围见 [[Fluent多相自适应时间步长-物理约束公式体系]]。

## 相关

- [[Fluent时间推进-固定自适应与UDF方法选型]]
- [[Fluent自适应时间步-初始时间步长区间约束]]
- [[Fluent多相自适应时间步长-物理约束公式体系]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Fluent残差定义与收敛判据]]
- [[Ansys Fluent User's Guide]]
