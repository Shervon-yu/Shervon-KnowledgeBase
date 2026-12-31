---
type: concept
title: Fluent电池-内外短路电阻设置
question: Fluent 电池模型如何定义外部短路与内部短路？内短路用哪个变量、默认值是多少、有哪两种施加方式及哪种求解方法才支持？
description: 外短路：Model Options 的 Solution Options 选 Specified Resistance 并给 External Resistance。内短路强度由体积接触电阻 r_c/a 决定，存于预定义 UDM Short Circuit Resistance；默认设为极大数使 j_short=0、q_short=0 即无内短路。
aliases: [External Short-Circuit, Internal Short-Circuit, Short Circuit Resistance, C_BATTERY_SHORT_R, Patching, External Resistance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98200-#L98221"
related: ["[[Fluent电池-热滥用四方程模型与材料数据库]]", "[[Fluent电池-后处理变量-MSMD核心场与热源速查]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-内外短路电阻设置

> 覆盖：§31.2.3.7 Specifying External and Internal Short-Circuit Resistances（#L98200-#L98221）

## 外部短路

- 在 Battery Model 对话框 **Model Options** 选项卡的 Solution Options 组选 **Specified Resistance**，为 **External Resistance** 指定阻值 #L98204。

## 内部短路

- 内短路强度由体积接触电阻 `r_c/a` 决定（见 Theory Guide 的 External and Internal Electric Short-Circuit Treatment）#L98208。
- 在 Fluent 电池模型中，该值保存在预定义用户自定义内存分配 **Short Circuit Resistance** 中；修改该 UDM 值即可模拟内部短路 #L98208。
- 默认接触电阻设为极大数，使 `j_short = 0`、`q_short = 0`，即无内部短路 #L98210。

## 两种施加方式

| 方式 | 做法 | 出处 |
|:---|:---|:---:|
| Patching | 将接触电阻 Patch 到短路区；短路区可用 Region Register 对话框创建区域单元寄存器（见 Fluent User's Guide 的 Region 节） | #L98216 |
| UDF | 用 `DEFINE_ADJUST` 或 `DEFINE_ON_DEMAND` UDF，通过 UDM 宏 `C_BATTERY_SHORT_R(c,t)` 指定接触电阻；接触电阻可为位置与时间的函数 | #L98218 |

## 限制

- 内部短路模型 **仅对 MSMD 求解方法可用** #L98220；Circuit Network、CHT/FMU-CHT 及 ROM 等均不支持内短路 #L95843-#L95958、#L98220。

## 相关

- [[Fluent电池-热滥用四方程模型与材料数据库]]
- [[Fluent电池-后处理变量-MSMD核心场与热源速查]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
