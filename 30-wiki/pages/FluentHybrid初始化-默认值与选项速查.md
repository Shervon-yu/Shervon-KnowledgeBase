---
type: concept
title: FluentHybrid初始化-默认值与选项速查
question: Fluent 2024 R2 的 Hybrid Initialization 对话框有哪些默认参数、可选 Initialization Options，Standard 初始化入口又有哪些控件？
description: 依据 §51.14.3、§51.14.1，查表给出 Hybrid 初始化 Number of Iterations 默认 10、Explicit Under-Relaxation Factor 默认 1、Reference Frame 默认 Absolute、湍流默认 Average Turbulent Parameters、组分默认次组分零值，以及三项初始化和 Standard 入口控件口径。
aliases: [Hybrid Initialization Dialog Box, Hybrid初始化默认值, Explicit Under-Relaxation Factor, Average Turbulent Parameters, Maintain Constant Velocity Magnitude]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.14 Solution Initialization Task Page
    lines: "#L152207-#L152476"
  - book: Ansys Fluent User's Guide
    section: §51.14.3 Hybrid Initialization Dialog Box
    lines: "#L152387-#L152423"
related:
  - "[[FluentFMG初始化-对话框默认值与密度基附加选项速查]]"
  - "[[Fluent混合初始化-默认适用与多孔介质限制]]"
  - "[[Fluent标准初始化-初值来源与重置口径]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentHybrid初始化-默认值与选项速查

> 覆盖《Ansys Fluent User's Guide》§51.14（`#L152207-#L152476`）中的 Solution Initialization 任务页、§51.14.3 Hybrid Initialization 对话框（`#L152387-#L152423`）。

## 查询对象与口径

Solution Initialization 任务页为流场变量赋值完成初始化；Initialization Method 在 Hybrid 与 Standard 之间二选一（`#L152207-#L152219`）。Hybrid 是一组边界插值方法，按域平均/插值配方自动 patch 温度、湍流、组分分数、体积分数等；Standard 用用户输入值或由区域计算的值（`#L152221-#L152233`）。本页查两处的对话框默认值与入口控件；方法适用性与多孔介质限制见 [[Fluent混合初始化-默认适用与多孔介质限制]]。

## 键值表：Hybrid Initialization 对话框

| 控件 / 分组 | 默认值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Number of Iterations | **10** | 解 Laplace 方程以初始化速度与压力的迭代次数；若初始速度/压力不理想，可增大此值后重新初始化 | `#L152439-#L152441` |
| Explicit Under-Relaxation Factor | **1** | 解 Laplace 方程时的显式欠松弛因子 | `#L152443-#L152445` |
| Reference Frame | **Absolute**（可选 Relative to Cell Zone） | 仅在运动参考系或滑移网格算例中需要选择；无运动时二者等价 | `#L152447-#L152449` |
| Turbulence Settings | **Average Turbulent Parameters（默认）** | 默认按域平均求湍流参数；取消勾选后改用局部流动参数计算湍动能、耗散率等 | `#L152469-#L152471` |
| Species Settings | 次组分质量/摩尔分数默认为 **0** | 需启用 Specify Species Parameters 才可指定；列表只包含已选的 boundary species；主组分/边界值由 boundary species 决定 | `#L152473-#L152475` |

## 键值表：Initialization Options（Hybrid 可选开关）

| 选项 | 作用 | 口径 | 出处 |
|:---|:---|:---|:---|
| Use Specified Initial Pressure on Inlets | 用入口的 Supersonic/Initialization Gauge Pressure 解压力 Laplace 方程 | 可选开关，需要时启用 | `#L152453-#L152455` |
| Use External-Aero Favorable Settings | 用速度势的线性值 patch 速度势，加速外气动收敛 | 可选开关，需要时启用 | `#L152457-#L152459` |
| Maintain Constant Velocity Magnitude | 保留速度势给出的流向，同时在全域维持恒定速度大小 | 可选开关，需要时启用 | `#L152461-#L152467` |

## 键值表：Standard 初始化入口控件

| 控件 | 口径 | 出处 |
|:---|:---|:---|
| Hybrid → More Settings... | 选中 Hybrid 后 More Settings... 才可用，点击打开 Hybrid Initialization 对话框 | `#L152289-#L152291` |
| Standard → Compute from | 下拉选择计算域（区域）；也可选 all-zones 由全域平均计算初值；初始值直接填入 Initial Values 并可修改 | `#L152227-#L152233` |
| Initialize / Reset / Patch... / FMG... / Species 等 | Initialize 初始化全域；Standard 页还提供 Reset、Patch...、FMG...、Species 等按钮 | `#L152257-#L152265` |
| Reference Frame（Standard） | 可选 Absolute 或 Relative to Cell Zone；仅运动参考系或滑移网格时需选择，无运动二者等价 | `#L152235-#L152237` |
| FMG... | 从 Standard 初始化页的 FMG... 进入 FMG 初始化设置 | `#L152259-#L152261` |

## 未定项与边界

- 本页只记录 §51.14.3 Hybrid 对话框以及 Standard 入口的控件键值；Hybrid 与 Standard 的适用对象、模型限制、收敛失败等不在本页断言范围，见 [[Fluent混合初始化-默认适用与多孔介质限制]]。
- Turbulence Settings 取消勾选后的具体局部量公式、Species Settings 的边界物种清单由软件按模型生成，原文此节未列清单，本页不补。
- FMG 对话框的键值与“Viscous Terms / Species Reactions”密度基附加选项不在 Hybrid 对话框内，归入 [[FluentFMG初始化-对话框默认值与密度基附加选项速查]]。

## 相关

- [[FluentFMG初始化-对话框默认值与密度基附加选项速查]]
- [[Fluent混合初始化-默认适用与多孔介质限制]]
- [[Fluent标准初始化-初值来源与重置口径]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Ansys Fluent User's Guide]]
