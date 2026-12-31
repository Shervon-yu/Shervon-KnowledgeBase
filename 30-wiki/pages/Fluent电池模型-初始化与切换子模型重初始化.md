---
type: concept
title: Fluent电池模型-初始化与切换子模型重初始化
question: Fluent 电池模型有哪两种初始化方式，何时应使用 Battery Model 对话框的 Init 只初始化电池模型，以及切换子模型时有什么强制要求？
description: 两种初始化：从 Solution Initialization 初始化流场时电池模型一并初始化；或点 Battery Model 对话框的 Init 独立初始化电池模型、其他流场变量保持不变。若想冻结流场并换另一个电池模型计算电池场，用第二种。从一个电池子模型切换到另一个时，必须重新初始化电池模型；不想重初始化流场时用 Init 按钮即可。
aliases: [Initializing the Battery Model, Battery Model Init, re-initialize battery model, 电池模型初始化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98410-#L98419"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池-材料电导率与求解控制及预定义报告]]", "[[FluentMSMD电池模型-BatteryModel对话框结构]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池模型-初始化与切换子模型重初始化

> 覆盖：§31.2.5 Initializing the Battery Model（#L98410-#L98419）

## 两种初始化方式

| 方式 | 操作 | 影响范围 | 何时用 | 出处 |
|:---|:---|:---|:---|:---:|
| 随流场初始化 | 在 Solution Initialization 任务页初始化流场 | 电池模型同时被初始化 | 全新开始流场与电池 | #L98414 |
| 仅初始化电池 | 点 Battery Model 对话框的 **Init** | 只初始化电池模型，其他流场变量不变 | 冻结流场、换电池模型只算电池场 | #L98416 |

## 切换子模型的强制要求

- 从一个电池子模型切换到另一个时，**必须重新初始化电池模型** #L98418。
- 若不想重新初始化流场，Battery Model 对话框的 **Init** 按钮即可方便地只重初始化电池模型 #L98418。
- 忘记重初始化会沿用旧子模型留下的场，导致结果不可信 #L98418。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[Fluent电池-材料电导率与求解控制及预定义报告]]
- [[FluentMSMD电池模型-BatteryModel对话框结构]]
