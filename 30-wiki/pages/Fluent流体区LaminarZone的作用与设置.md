---
type: concept
title: Fluent流体区LaminarZone的作用与设置
question: Fluent 的 Laminar Zone 选项关掉的是什么，默认是否保留湍流黏度，怎么改，哪些模型不能用？
description: Laminar Zone 在指定 fluid zone 关闭湍流模拟：默认令湍流黏度 μt=0 并禁用湍流产生项，但湍流量仍输运通过该区；TUI 问答答 no 可只关 production 而保留 μt；除 LES 外所有湍流模型适用，常用于翼型转捩后层流区建模。
aliases: [Laminar Zone, 层流区选项, 关闭湍流模拟]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.1.1.4
    lines: "#L41571-#L41577"
related: ["[[Fluent单元区材料输入与求解方程范围]]", "[[Fluent单元区与边界条件设置流程]]", "[[Fluent固体区ZoneMotion选项与限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent流体区LaminarZone的作用与设置

> 覆盖：《Ansys Fluent User's Guide》§7.2.1.1.4（#L41571-#L41577），节属 §7.2（#L41501-#L43408）

## 定义

计算湍流时可以在指定 fluid zone 内“关闭”湍流建模：在 Fluid 对话框中打开 Laminar Zone 选项（《Ansys Fluent User's Guide》§7.2.1.1.4 #L41573）。

用途：已知某区域为层流时（例：已知翼型转捩点位置，可在层流 cell zone 与湍流 cell zone 交界处建层流/湍流过渡边界，用该功能模拟翼型上的湍流转捩）（#L41573）。

## 判据/计算

| 设置 | 行为 | 出处 |
|:---|:---|:---|
| 默认（勾选 Laminar Zone） | 湍流黏度 $\mu_t$ 设为 0，并禁用该 fluid zone 内的 turbulence production | #L41575 |
| 默认下湍流量是否输运 | 仍输运通过该 zone，但其对流体混合与动量的影响被忽略 | #L41575 |
| 保留非零 $\mu_t$ | 用文本命令 `define/boundary-conditions/fluid`，对“Set Turbulent Viscosity to zero within laminar zone?”答 `no`：Fluent 仅把湍流输运方程中的 production 项设为 0，保留非零 $\mu_t$ | #L41575 |
| 适用的湍流模型 | 所有湍流模型，LES（Large Eddy Simulation）除外 | #L41577 |

## 适用范围与边界

- Laminar Zone 与多孔介质中的湍流抑制共用同一选项（§7.2.3.5 #L41971）。
- 只影响该 zone 的湍流建模，不改变流体材料输入或流动方程是否求解（§7.2.1 #L41531、#L41535）。
- 文本命令交互的提示语原文见 #L41575。

## 相关

- [[Fluent单元区材料输入与求解方程范围]]
- [[Fluent单元区与边界条件设置流程]]
- [[Fluent固体区ZoneMotion选项与限制速查]]
- [[Ansys Fluent User's Guide]]
