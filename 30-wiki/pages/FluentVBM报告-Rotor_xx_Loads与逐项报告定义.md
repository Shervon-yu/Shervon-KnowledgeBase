---
type: concept
title: FluentVBM报告-Rotor_xx_Loads与逐项报告定义
question: Fluent VBM 默认写出什么载荷文件，可通过哪些 VBM 报告类型监测旋翼全局量，多报告同时输出与读入 data 后桨距更新有何注意事项？
description: §18.8：VBM 默认每 rotor 写 Rotor_xx_Loads.csv，并可用 VBM Report 定义推力、功率、扭矩、滚转/俯仰力矩与力等报告，Output Type 可选 Coefficient；多报告须逐项定义。读入 data 打印的新桨距不会自动写回 VBM 设置，须手动更新。
aliases: [Rotor_xx_Loads.csv, VBM Report, Rotor Thrust, Rotor Power, VBM Global Outputs]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.8 VBM Monitoring and Report Definition
  lines: "#L69235-#L69271"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]", "[[FluentVBM旋翼输入-默认参数与保存口径]]", "[[FluentVBM场变量-15项单元变量清单]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM报告-Rotor_xx_Loads与逐项报告定义

## 默认全局输出文件

- 默认情况下，VBM 为每个旋翼 `xx` 写出 **`Rotor_xx_Loads.csv`**，报告 VBM 的全局输出（§18.8 #L69237）。
- 全局输出包括旋翼盘上的**力、力矩与功率**，定义见 Table 18.3，并考虑 Fig 18.1 的局部坐标（#L69237）。
- 局部量口径：`x'、y'、z'` 为局部坐标，facet cell 半径为局部量；面元上时间平均力分量为 `F_x'、F_y'、F_z'`，`F_t` 为面元切向力；`V_t = RΩ` 为旋翼速度，`A_d = πR²` 为盘面积，R 为半径、Ω 为旋翼转速（#L69237）。

## VBM 报告定义入口与类型

- 可对任一旋翼用 VBM report definitions 在求解过程中 monitoring、printing、writing 和/或 plotting 这些全局输出（#L69237）。
- 路径：**`Solution → Reports → Definitions New... → VBM Report → Rotor...`**（#L69223）。
- 在 VBM Report Definition 对话框可选报告类型包括：**Rotor Thrust...、Rotor Power...、Rotor Torque...、Rotor Roll-Moment...、Rotor Pitch-Moment...、Rotor Xp-Force...、Rotor Yp-Force...** 等（#L69244-#L69252）。
- 如有需要，可将 **Output Type** 设为 **Coefficient**（#L69252）。

## Table 18.3 输出类型与单位

| Output Type | 单位 |
|---|---|
| Xp-force | N |
| Yp-force | N |
| Thrust | N |
| Roll-moment | N·m |
| Pitch-moment | N·m |
| Torque | N·m |
| Power | W |

说明：Table 18.3 中 Definition - Quantity 与 Definition - Coefficient 两列的表达式在源 Markdown 中为空白，故本页只记录可核的输出类型与单位，不重建系数公式（#L69256-#L69266）。

## 两条使用注意

- **多报告输出**：若打算让多个 report definitions 同时打印到 Console、写入文件或在 Graphics 窗口绘图，必须**逐个分别定义 VBM reports**（#L69254）。这可监测收敛并记录时间历程。
- **读入 data 后桨距不自动更新**：读入 Fluent data 文件时，配平计算得到的新 collective/cyclic pitches 会打印到 Console，但**不会更新 VBM setup**；要继续用新总距/周期桨距计算，必须手动更新 VBM setup（#L69268-#L69270）。

## 相关

- [[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]
- [[FluentVBM旋翼输入-默认参数与保存口径]]
- [[FluentVBM场变量-15项单元变量清单]]
- [[Ansys Fluent User's Guide]]
