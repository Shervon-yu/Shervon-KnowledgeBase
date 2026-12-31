---
type: concept
title: Fluent电池-UserDefined电化学模型输入参数
question: Fluent 电池 User-Defined E-Chem Model 在 Model Parameters 页需输入哪些参数？自定义子模型如何挂接？
description: 选 User-defined E-Model 后，User-Defined E-Chem Model Parameters 组仅三项输入：Number of Memories per Cell（每个计算单元需保存的子模型参数个数）、Initial SOC、Reference Capacity（电池容量 Ah）。
aliases: [User-Defined E-Chem Model, Number of Memories per Cell, User-defined Echem Parameters]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97073-#L97092"
related: ["[[Fluent电池-UDF挂接与AdvancedOptions功能入口]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-UserDefined电化学模型输入参数

> 覆盖：§31.2.3.4.6 Input for the User-Defined E-Model（#L97073-#L97092）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3383_1890.jpg)
整页截图：User-Defined E-Chem Model 的 Model Parameters 页（原图整页图-p3383_1890），列出 User-Defined E-Chem Model Parameters 组的三项输入。

## 参数表

| 参数 | 含义 | 出处 |
|:---|:---|:---:|
| Number of Memories per Cell | 仿真期间每个计算单元需保存的子模型参数个数（即每单元 UDM 记忆数） | #L97079-#L97081 |
| Initial SOC | 电池初始荷电状态值 | #L97083-#L97085 |
| Reference Capacity | 电池容量（单位 Ah） | #L97089-#L97091 |

## 前提与边界

- 仅当 Model Options 的 E-Chemistry Models 选择 **User-defined E-Model** 时才显示本参数组 #L97073-#L97077；该子模型要求在 `cae_user.c` 中提供 `user_defined_echem_model()` 函数 #L95890-#L95958。
- Number of Memories per Cell 决定每单元需持久化的子模型状态数，设小了子模型无法保存足够的内部状态 #L97079-#L97081。

## 相关

- [[Fluent电池-UDF挂接与AdvancedOptions功能入口]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
- [[FluentMSMD电池模型-设置流程总览]]
