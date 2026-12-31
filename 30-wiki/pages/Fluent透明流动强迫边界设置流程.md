---
type: concept
title: Fluent透明流动强迫边界设置流程
question: Fluent 透明流动强迫（TFF）边界适用于哪些求解器、流动与边界，入射波 W_in、出射波 W_out 与声压/声速/声质量通量扰动的关系是什么，如何用 profile 设置，有哪些 CFL、回流与平均流前提？
description: TFF 仅压力基瞬态可压缩（禁稳态、多相、可压缩液体），用于速度、质量流量、压力入口与压力出口；W_in=p'+zu_n'、W_out=p'−zu_n'（z=ρc），W_out 内部算、W_in 由用户 profile 指定；Acoustic Wave Model 选 Transparent Flow Forcing 并选 Incoming Wave profile；邻 cell CFL≤1。
aliases: [TFF边界, Transparent Flow Forcing, Fluent透明流动强迫]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.4
    lines: "#L48320-#L48380"
related: ["[[Fluent声学边界无反射模型选型]]", "[[Fluent阻抗边界条件设置与参数拟合流程]]", "[[Fluent通用NRBC设置流程]]", "[[FluentProfile类型与插值口径速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent透明流动强迫边界设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.7.4（#L48320-#L48380）。页型：P-02 操作流程页。

## 目标与前提

把域切小以只模拟大域一部分时，新边界的处理应与大域切片一致：入射瞬态应允许进入、出射瞬态应无反射离开；人工数值反射会显著影响预测流场，尤其当数值域特征频率与流动中物理波频匹配时（《Ansys Fluent User's Guide》#L48322）。TFF 可模拟入射波并允许出射波无反射通过；仅压力基求解器瞬态可压缩流，可用于 velocity inlet、mass-flow inlet、pressure inlet、pressure outlet（#L48324）。限制：不兼容稳态、多相、可压缩液体模型（compressible-liquid 密度法）（#L48328）。TFF 实现于非反射边界条件之上，非反射部分驱动平均流（#L48332）。

## 波关系（依据）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $W_{in}(\vec r,t)=p'+z\,u_n',\qquad W_{out}(\vec r,t)=p'-z\,u_n'$ | （无编号） |
| **文字式** | $\text{入射波强度}=\text{声压扰动}+\text{平均流阻抗}\times\text{法向声速扰动},\qquad\text{出射波强度}=\text{声压扰动}-\text{平均流阻抗}\times\text{法向声速扰动}$ |  |

z=ρc 为平均流阻抗（ρ 密度、c 声速）；出射波强度 W_out 由内部计算；入射波强度 W_in 由用户 profile 指定。入射波满足 p'=z u_n'，因此 W_in 可由任一扰动量换算（#L48334-#L48362）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | W_{in}=2p',\qquad W_{in}=2z\,u_n',\qquad W_{in}=2c\,m_n' | （无编号） |
| **文字式** | $\text{入射波强度}=2\times\text{声压扰动},\qquad\text{入射波强度}=2\times\text{平均流阻抗}\times\text{法向声速扰动},\qquad\text{入射波强度}=2\times\text{声速}\times\text{法向声质量通量扰动}$ |  |

（原文三条式单位由各自扰动决定；z=ρc，m_n' 为声质量通量扰动；声速 c 原文“where is the speed of sound”处符号空白，按上下文 c 补，#L48362 OCR 待核。）

## 有序步骤

| 步 | 操作 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | 为边界入射波强度建 profile | 可用 profile 文件（见 §7.9 Profiles）或 DEFINE_PROFILE UDF；定义波强度为位置与时间的函数；按上表由声压/声速/声质量通量扰动之一换算 W_in | #L48342-#L48362 |
| 2 | 打开目标边界 zone 的设置对话框 | Setting Cell Zone and Boundary Conditions（p.1303） | #L48364 |
| 3 | Momentum 标签 Acoustic Wave Model 选 Transparent Flow Forcing | 对话框展开 Transparent Flow Forcing Parameters | #L48366 |
| 4 | Transparent Flow Forcing Parameters 的 Incoming Wave 下拉选你的 profile | 波强度由该 profile 给定 | #L48368 |
| 5 | 设置并计算时间步 | 见下“完成判据与注意” | #L48376-#L48380 |

## 完成判据与注意

- 时间步：选择使 TFF 边界相邻 cells 的 CFL 不超过 1 的时间步长（#L48378）。
- 启 TFF 前，域内平均流应已充分建立（#L48380）。
- 切向流边界：Backflow Direction Specification Method 选 From Neighboring Cell 或 Direction Vector；Important：勿选 Normal to boundary，初始化时由通量算面速度为零，会损求解器收敛（#L48376）。
- 原文图7.9x 为对话框整页图，不引（#L48372）。
- 原文 Note 第一条：TFF 基于非反射边界条件（#L48378）。

## 相关

- [[Fluent声学边界无反射模型选型]]
- [[Fluent阻抗边界条件设置与参数拟合流程]]
- [[Fluent通用NRBC设置流程]]
- [[FluentProfile类型与插值口径速查]]
- [[Ansys Fluent User's Guide]]
