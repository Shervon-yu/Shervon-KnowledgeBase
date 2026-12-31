---
type: concept
title: Fluent电池-经验膨胀模型参数设置
question: NTGK/ECM 模型如何启用经验电池膨胀模型用于 FSI 耦合？Swelling Model Parameters 要填什么，自定义膨胀应变 UDF 怎么挂？
description: 仅 NTGK/DCIR 或 ECM 可用。Advanced Options→Battery Swelling Model…。
aliases: [Empirical-Based Battery Swelling Model, Swelling Model Parameters, Include Swelling Effects, Customize Swelling Strain, DEFINE_BATTERY_SWELL_STRAIN]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97874-#L97909"
related: ["[[Fluent电池-膨胀FSI案例与动网格设置流程]]", "[[FluentNewmanP2D模型-膨胀与电极层取向设置]]", "[[Fluent电池-正交各向异性导热设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-经验膨胀模型参数设置

> 覆盖：§31.2.3.6.6 Using the Empirical-Based Battery Swelling Model（#L97874-#L97909）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.34%20The%20Swelling%20Model%20Parameters%20Dialog%20Box.jpg)
图31.34：Swelling Model Parameters 对话框，含 Include Swelling Effects、膨胀参数与 Customize Swelling Strain / Swelling Strain UDF 下拉框。

## 适用前提

- 仅当 E-Chemistry Model 为 **NTGK/DCIR Model** 或 **Equivalent Circuit Model** 时，经验电池膨胀模型才可用于 FSI 耦合仿真（理论见 Theory Guide 的 Empirical-Based Swelling Model）#L97876-#L97880。

## 设置步骤

1. 在 Battery Model 对话框 Advanced Options 点 **Battery Swelling Model…** #L97882。
2. 在 Swelling Model Parameters 对话框启用 **Include Swelling Effects** #L97888。
3. 指定以下参数（控件含义同 Newman P2D 的膨胀设置）#L97890-#L97900：
   - **Swell Coefficient**；
   - **Neutral Swell SOC**；
   - **Electrode Layer Orientation**（Pouch Cell / Cylindrical Cell / Rounded Prismatic Cell / UDF 的取向向量定义，见 P2D 膨胀页）。
4. 若要使用自定义膨胀模型：启用 **Customize Swelling Strain**，在 **Swelling Strain UDF** 下拉选择已编译的 `DEFINE_BATTERY_SWELL_STRAIN` 用户定义函数 #L97902。

## 注意（Note）

- 取向检测方法要求每个电池为单一 solid active zone，否则检测出的取向可能不正确 #L97906。
- 仿真使用多个电池时，所有电池取向须相同 #L97908。

## 相关

- [[Fluent电池-膨胀FSI案例与动网格设置流程]]
- [[FluentNewmanP2D模型-膨胀与电极层取向设置]]
- [[Fluent电池-正交各向异性导热设置]]
