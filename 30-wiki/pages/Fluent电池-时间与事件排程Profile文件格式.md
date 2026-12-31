---
type: concept
title: Fluent电池-时间与事件排程Profile文件格式
question: Fluent 电池的 Profile Types（Time-Scheduled、Event-Scheduled）文件怎么写？各列含义、负荷类型与触发条件编码是什么？
description: 电池电负荷可用 Time-Scheduled 或 Event-Scheduled 文件动态切换；Time-Scheduled 三列（时间、值、类型0–4）；Event-Scheduled 五列（类型、值、触发条件码1–8、条件值、Stop flag 0/1）；另可 Table Data 做快充二维查表（温度×DOD 的充电电流）；时间表能改写为事件表，反之不行。
aliases: [Profile Types, Time-Scheduled, Event-Scheduled, Forwarding condition, Electric load type, Fast Charging Table]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L96023-#L96240"
related: ["[[Fluent电池寿命模型-CalendarLife与AgingTable]]", "[[Fluent电池查表-插值方法与表文件格式]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-时间与事件排程Profile文件格式

> 覆盖：§31.2.3.1.2 Specifying a Profile or Data Table（#L96023-#L96240）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.5%20The%20Fast%20Charging%20Data%20Table%20Dialog%20Box.jpg)
图31.5：Fast Charging Data Table 对话框，用于按平均 DOD 与温度输入快充电流二维表。

## Profile Types 总览

电池电负荷可用 **Time-Scheduled**、**Event-Scheduled**、**Table Data** 或 **UDF**（DEFINE_BATTERY_ELOAD_PROFILE）定义；前两者为随运行时间/事件动态切换类型的文本文件（.dat 或 .txt ASCII）#L96023-#L96050。

## Time-Scheduled 三列

列：**Time、Electric load value、Electric load type**。类型码：0=C-rate、1=Current、2=Voltage、3=Power、4=External electric resistance；放电为正、充电为负；输入恒用 SI 单位；求解器线性插值，突变处应加密时间间隔 #L96040-#L96095。

| Time (s) | Value | Type | 含义 |
|:---:|:---:|:---:|:---|
| 0 | 15 | 1 | 15 A 放电 |
| 500 | 15 | 1 | 切换到下一个事件 |
| 500.1 | 60 | 3 | 60 W 放电 |
| 1000 | 60 | 3 | — |
| 1000.1 | -1 | 0 | 1 C 恒流充电 |
| 1500 | -1 | 0 | 结束 |

## Event-Scheduled 五列

列：**Electric load type、Electric load value、Forwarding condition、Forwarding condition value、Stop flag**。类型码 0–4 同上；Stop flag：0=继续下一事件行、1=结束 #L96095-#L96160。

| Forwarding condition 码 | 触发条件 | 含义 | 出处 |
|:---:|:---|:---|:---:|
| 1 | Time > FC_Value | 到达指定时间 | #L96110-#L96145 |
| 2 | I < FC_Value | 放电电流降到下限 | #L96110-#L96145 |
| 3 | I > FC_Value | 充电电流升到上限 | #L96110-#L96145 |
| 4 | V < FC_Value | 系统电压低于下限 | #L96110-#L96145 |
| 5 | V > FC_Value | 系统电压高于上限 | #L96110-#L96145 |
| 6 | P < FC_Value | 放电功率低于下限 | #L96110-#L96145 |
| 7 | P > FC_Value | 充电功率高于上限 | #L96110-#L96145 |
| 8 | Time Duration > FC_Value | 当前事件已持续超过给定时间 | #L96110-#L96145 |

示例（1C 放电至 3.5 V → 静置 300 s → −15 A 充电至 4.1 V → 4.1 V 恒压至电流 > −1 A 结束）：`0 1 4 3.5 0` → `0 0 8 300 0` → `1 -15 5 4.1 0` → `2 4.1 3 -1 1` #L96140-#L96160。

- **转换关系**：任何 Time-Scheduled 文件都能改写为 Event-Scheduled；反之 Event-Scheduled 不能改写为 Time-Scheduled #L96160-#L96175。

## Table Data：快充二维表

- 把充电电流表为 **Average DOD × Temperature** 的函数；先在 Temperature Method 选一个或多个温度 report definitions，点 **Fast Charging Table…** 输入 Temperature Levels、DOD Levels、Values of Temperature、Values of DOD 与各对 Current Magnitude #L96175-#L96220。
- 求解器对所选各温度查表并取**最小充电电流** #L96175-#L96220。
- 表格文件格式见 [[Fluent电池查表-插值方法与表文件格式]]。

## 边界

- 时进表可改写为事件表，事件表不能反向改写 #L96160-#L96175。
- 文件单位一律 SI，负电流/负值表示充电；正功率表示放电还是充电按类型码语义使用（电压/功率正值对应放电） #L96040-#L96095。
- UDF profile 需编译 DEFINE_BATTERY_ELOAD_PROFILE #L96023-#L96040。

## 相关

- [[Fluent电池寿命模型-CalendarLife与AgingTable]]
- [[Fluent电池查表-插值方法与表文件格式]]
- [[FluentMSMD电池模型-设置流程总览]]
