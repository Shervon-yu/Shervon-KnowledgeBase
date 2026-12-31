---
type: concept
title: FluentSpalartAllmaras模型设置选项速查
question: 在 Fluent 的 Viscous Model 对话框中选择 Spalart-Allmaras 模型后，可以设置哪些选项，各自的含义是什么？
description: 用户指南 §15.4：选择 SA 模型后可用选项为 vorticity-based production、strain/vorticity-based production、viscous heating（密度基求解器始终启用）与 curvature correction。本页按选项键速查，并给出与生产项/曲率修正/粘性加热专题页的衔接。
aliases: [Spalart-Allmaras setup, SA model options, vorticity-based production, strain/vorticity-based production, SA viscous heating, SA curvature correction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.4
    lines: "#L61945-#L61962"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentDES底层RANS模型与默认Cdes常数速查]]", "[[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSpalartAllmaras模型设置选项速查

> 覆盖：《Ansys Fluent User's Guide》§15.4（#L61945-#61962）

## 定义

选择 Spalart-Allmaras（SA）单方程模型后，Viscous Model 对话框提供的选项集合见 §15.4（`#L61947`–`#L61955`）。本页是按键速查；各选项的通用含义与可用模型见 §15.16 公共选项页。

## P-04 选项速查

| 选项 / 键 | 取值 / 默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| Production | **vorticity-based production** 或 **strain/vorticity-based production** 二选一 | 决定 SA 方程生产项用涡量还是应变/涡量组合度量；对应理论指南 §4.2.1 的涡量与应变/涡量生产项 | `#L61949`–`#L61951` |
| Viscous Heating | 复选框；**密度基求解器始终启用** | 粘性耗散加热效应；压力基默认关闭（见 §15.16.1） | `#L61953` |
| Curvature Correction | 复选框；系数 CCURV 可常数/表达式/UDF | 对 SA 的涡粘度施加曲率修正；启用后后处理出现 f_r（见公共选项页） | `#L61955` |

## 边界与注意

- SA 是单方程模型，**不提供** k、ε、ω 相关选项；入口只需给定修正湍流粘度 ν~（见 [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]）。
- **壁面粗糙度**不能与 Stress-Omega/Stress-BSL RSM 等组合；SA 本身不在禁用清单的模型之列，但 LES、Transition k-kl-ω、EWT ε 模型等不可用（见 [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]）。
- SA 是 DES 的底层 RANS 模型之一（DES-SA 的 Cdes 默认 0.65），见 [[FluentDES底层RANS模型与默认Cdes常数速查]]。
- 图中 SA 对话框外观属 UI 截图，不引用。

## 相关

- [[Ansys Fluent User's Guide]]：§15.4 原文。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：选项通用含义与默认。
- [[FluentDES底层RANS模型与默认Cdes常数速查]]：DES-SA。
- [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]：SA 与粗糙壁面。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：模型启用总流程。
- [[Fluent湍流模型选择要点]]：是否选 SA。
