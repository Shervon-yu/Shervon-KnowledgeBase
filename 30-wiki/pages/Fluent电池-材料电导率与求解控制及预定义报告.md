---
type: concept
title: Fluent电池-材料电导率与求解控制及预定义报告
question: 用 MSMD 电池模型时必须定义哪些材料的电导率、active 与 passive zone 各用什么指定方式？方程列表与预定义报告 battery-max-temperature/terminal-voltage/terminal-current 如何使用？
description: 必须定义 cell、tab、busbar 材料的电导率；active zone 材料通常用 defined-per-uds 分别为正/负电极给不同电导率，passive zone 材料通常用 constant。电池模型额外求解两个电势方程 Potential Phi+ 与 Potential Phi-，在 Solution→Controls→Equations… 中可启停。
aliases: [MSMD material properties, electrical conductivity, Potential Phi+, battery-max-temperature, battery-terminal-voltage, predefined report definitions]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98420-#L98451"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池模型-初始化与切换子模型重初始化]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-材料电导率与求解控制及预定义报告

> 覆盖：§31.2.6 Modifying Material Properties、§31.2.7 Solution Controls、§31.2.8 Predefined Report Definitions（#L98420-#L98451）

## 材料电导率（§31.2.6）

- 使用 MSMD 电池模型时必须定义 **cell、tab、busbar** 材料的电导率 #L98422。
- active zone 材料通常用 **defined-per-uds** 方法，分别为正极与负极指定不同电导率 #L98426。
- passive zone 材料通常用 **constant** 方法定义电导率 #L98426。

## 求解控制（§31.2.7）

- 使用电池模型时，除其他流体动力学方程外还求解两个电势方程；**Potential Phi+** 与 **Potential Phi-** 列在 Equations 对话框中，可在求解过程中启停：`Solution → Controls → Equations…` #L98430-#L98432。
- 需要时在 Advanced Solution Controls 对话框定义高级设置：`Setup → Controls → Advanced…` #L98434-#L98436。

## 预定义报告定义（§31.2.8）

| 预定义报告定义 | 含义 | 可用范围 | 出处 |
|:---|:---|:---|:---:|
| `battery-max-temperature` | 电池区域最高温度 | 所有电池模型 | #L98442 |
| `battery-terminal-voltage` | 电池端电压 | **仅 Circuit Network 与 MSMD** 求解方法 | #L98444 |
| `battery-terminal-current` | 电池端电流 | **仅 Circuit Network 与 MSMD** 求解方法 | #L98446 |

- 电池应用中端电压、端电流、电池最高温度通常最受关注，Fluent 自动创建上述三个报告定义以辅助报告求解数据 #L98440-#L98446。
- 可用这些预定义报告定义创建 report files 与 report plots（见 Creating Report Files / Creating Report Plots）#L98448。
- **注意**：这些报告定义不可 exported or copied #L98450。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[Fluent电池模型-初始化与切换子模型重初始化]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
