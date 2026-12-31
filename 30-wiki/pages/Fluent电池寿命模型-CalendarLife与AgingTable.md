---
type: concept
title: Fluent电池寿命模型-CalendarLife与AgingTable
question: Fluent 电池 Life Model 中的 Calendar Time、Cycle Number、Operation Temperature 与 Calendar Life Parameters、Battery Aging Table 各如何定义？
description: Life Model 输入：Calender Time 为储存时间（式19.45，单位须与日历寿命参数一致）、Cycle Number 为已循环次数（式19.46）、Operation Temperature 为电池历史暴露平均温度（非 CFD 电池温度）。
aliases: [Life Model, Calendar Life Parameters, Battery Aging Table, Cycle Life, 容量衰减表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L95959-#L96022"
related: ["[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[Fluent电池-时间与事件排程Profile文件格式]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池寿命模型-CalendarLife与AgingTable

> 覆盖：§31.2.3.1.1 Setting the Life Model（#L95959-#96022）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.3%20The%20Calendar%20Life%20Parameters%20Dialog%20Box.jpg)
图31.3：Calendar Life Parameters 对话框，填参考温度 T0、指前因子、活化能与时间指数（对应式19.45）。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.4%20The%20Battery%20Aging%20Table%20Dialog%20Box%20-%20Cycle%20Life.jpg)
图31.4：Battery Aging Table 对话框的 Cycle Life 页，按温度层与循环数层输入容量衰减因子（或读写文本文件）。

## Life Model 输入

| 字段 | 含义 | 出处 |
|:---|:---|:---:|
| Calender Time（界面拼写） | 电池储存时间，式19.45；单位须与日历寿命参数一致 | #L95959-#L95975 |
| Cycle Number | 已循环次数，式19.46 | #L95959-#L95975 |
| Operation Temperature | 电池历史暴露的平均温度，式19.45/19.46；不是 CFD 当前电池温度 | #L95959-#L95975 |

## Calendar Life Parameters 按钮

弹出对话框输入四项：**Ref. Temperature（T0）**、**Pre-exponential Factor**、**Activation Energy**、**Exponent Value**（时间指数），对应式19.45 #L95975-#L95995。

## Battery Aging Table（Cycle Life）

- 点 **Cycle Life - Battery Aging Table…** 打开二维查表：**Temperature Levels、Cycle-Number Levels**，再输 **Values of Temperature / Values of Cycle-Number** 及各温度×循环数对对应的 **Capacity Fade** 值 #L95995-#L96022。
- 最多 **20 个温度层 × 20 个循环数层** #L95995-#L96022。
- 支持 **Write/Read** 文本文件，compact 与 plain 两种格式均可；容量衰减值会自动填入表中 #L95995-#L96022。
- 启用寿命模型后，还需在 Model Options 的 Life Model 组勾选相应开关使寿命计算生效 #L95959-#L95975。

## 边界

- Operation Temperature 不是 CFD 求解得到的电池局部温度；若错误地填成 CFD 温度则老化历史失真 #L95959-#L95975。
- Calender Time 的单位必须与 Calendar Life 参数一致，否则式19.45 量纲不符 #L95959-#L95975。
- 表中容量衰减因子以老化表值为准；未启用 Life Model 时这些输入不会影响容量 #L95959-#L95975。

## 相关

- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
- [[Fluent电池-时间与事件排程Profile文件格式]]
- [[FluentMSMD电池模型-设置流程总览]]
