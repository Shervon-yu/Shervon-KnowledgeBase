---
type: concept
title: FluentMHD求解控制-方程开关源项与比例因子速查
question: Fluent MHD Model 的 Solution Control 标签能设置哪些开关、初始化按钮、松弛因子和磁场比例因子？
description: §33.3.3.5：Solution Control 标签提供 Initialize MHD（启用 DPM 时还有 Initialize DPM）、Solve MHD Equation 开关、Include Lorentz Force 与 Include Joule Heating 选项、MHD 方程松弛因子及外磁场 DC/AC 比例因子。
aliases: [MHD求解控制, Solution Control MHD, Include Lorentz Force, Include Joule Heating, B0 Scale Factor]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.3.5 Solution Controls
  lines: "#L101766-#L101778"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]", "[[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD求解控制-方程开关源项与比例因子速查

## 查询对象与口径

本页按 **MHD Model 对话框 → Solution Control 标签**逐项列出可用控件与作用（§33.3.3.5 #L101768）。控件按“初始化/求解开关/源项耦合/松弛/外场强度”分组；具体推荐取值与收敛策略见 [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]。

## 键值表：Solution Control 标签

| 控件 | 取值/行为 | 作用与说明 | 出处 |
|:---|:---|:---|:---|
| **Initialize MHD** | 按钮 | 在 Fluent 求解过程中初始化 MHD 模型；用于向已完全或部分求解的流场加入 MHD 效应，或求解中改变模型参数时 | #L101768、#L101796 |
| **Initialize DPM** | 按钮 | 仅当 Fluent case 已启用 DPM 模型时，用于初始化 MHD 模型中相关的 DPM 变量 | #L101768 |
| **Solve MHD Equation** | 可启用/禁用 | 控制是否求解 MHD 方程 | #L101776 |
| **Include Lorentz Force** | 勾选（仅 Solve MHD Equation 启用时可选） | 将 Lorentz 力源项加入流动动量方程求解 | #L101776 |
| **Include Joule Heating** | 勾选（仅 Solve MHD Equation 启用时可选） | 将 Joule 热源项加入能量方程求解 | #L101776 |
| **MHD 方程松弛因子** | 欠松弛因子数值 | 设置 MHD 方程的 under-relaxation factor | #L101776 |
| **外部磁场 DC/AC 比例因子** | 数值 | 指定并施加比例因子以调整外加 DC 和/或 AC 磁场数据的强度 | #L101778 |

## 边界与注意

- 在 `Solve MHD Equation` 未启用时，`Include Lorentz Force` 与 `Include Joule Heating` 无求解意义：手册表述为启用 MHD 方程后才可选择这两个耦合项（#L101776）。
- 初始化按钮只清 MHD 标量与大部分内存变量，外磁场数据内存保留；两条初始化按钮的分工与触发条件见 [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]。
- 比例因子用于强磁场下的渐增加载策略，见 [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]；外磁场本身的输入见 [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]
- [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[Ansys Fluent User's Guide]]
