---
type: concept
title: Fluent欧拉壁膜-后处理变量与启用条件速查
question: Fluent 欧拉壁膜（EWF）后处理有哪些 Film 变量，各变量在哪个选项启用时才可用，Film Mass Flow Rate 与 Film Heat Transfer Rate 在哪个报告对话框及哪两条 TUI 命令中获得？
description: 用户指南 §29.7：EWF 后处理变量按启用条件分类速查（基础量，能量/标量/动量/密度，DPM，分离剥离，相变，相积聚与 VOF 耦合），并给出 Flux Reports 选项与两条 TUI 命令。
aliases: [Film Thickness, Film Coverage, Film Weber Number, Film Mass Flow Rate, film-heat-transfer, 欧拉壁膜后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.7
    lines: "#L94610-#L94719"
related:
  - "[[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-与VOF耦合的启用流程]]"
  - "[[Fluent欧拉壁膜-能量通量报告仅计外边界传热]]"
  - "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]"
  - "[[Fluent瞬态统计与通量报告口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-后处理变量与启用条件速查

> 覆盖：《Ansys Fluent User's Guide》§29.7（#L94610-#L94719）

## 定义

启用欧拉壁膜（EWF）模型后，会提供一组额外的壁膜后处理变量；每个变量是否可用取决于相应的模型选项或耦合功能是否启用（《Ansys Fluent User's Guide》§29.7，#L94612-#L94696）。同时 Flux Reports 对话框在启用 EWF 时提供液膜质量流量与传热率报告（#L94698-#L94702）。

## 后处理变量与启用条件表

| 启用条件 | 可用变量（原文名） |
|---|---|
| 启用 EWF 后始终可用 | Film Thickness；Film Mass；Film X-Velocity、Film Y-Velocity、Film Z-Velocity；Film Velocity Magnitude；Film Surface X-Velocity、Film Surface Y-Velocity、Film Surface Z-Velocity；Film Surface Velocity Magnitude；Film Effective Pressure；Film Courant Number；Film Weber Number；Film Outflow Mass（#L94614-#L94650、#L94674） |
| Solve Energy 启用 | Film Temperature；Film Surface Temperature（#L94618、#L94638） |
| Solve Scalar 启用 | Film Passive Scalar（#L94640） |
| 壁膜材料密度为非常数（non-constant） | Film Density（#L94642） |
| Solve Momentum 启用 | Film Coverage（#L94646） |
| Particle Stripping 启用 | Film Stripped Mass；Film Stripped Diam（#L94652-#L94654） |
| DPM Coupling 启用 | Film DPM Mass Source；Film DPM X-Momentum Source；Film DPM Y-Momentum Source；Film DPM Z-Momentum Source（#L94656、#L94660-#L94664） |
| DPM Coupling 且 Solve Energy 启用 | Film DPM Energy Source（#L94658） |
| Edge Separation 启用 | Film Separated Mass；Film Separated Diam；Film Separation Rate（#L94666-#L94670） |
| Phase Change 启用 | Film Phase Change Rate（#L94672） |
| Phase Accretion 启用 | Film Secondary Phase Mass；Film Secondary Phase Collection Coef（#L94676-#L94678） |
| VOF Coupling 启用 | Film VOF Equivalent Thickness；Film Total Equivalent Thickness；Film Volume Fraction；Film Total Equivalent Volume Fraction；Film Height Fraction；Film Total Equivalent Height Fraction；Film VOF Mass Exchange；Film VOF Exchanged Mass（#L94680-#L94696） |

## 通量报告

| 项目 | 规则 | 出处 |
|---|---|---|
| Flux Reports 中可选项 | 启用 EWF 后，Flux Reports 对话框提供 **Film Mass Flow Rate** 与 **Film Heat Transfer Rate** 选项 | §29.7，#L94702 |
| TUI 命令 | 质量流量：`report/fluxes/film-mass-flow`；传热率：`report/fluxes/film-heat-transfer` | §29.7，#L94710-#L94712 |
| TUI 提示 | 提示输入要生成报告的边界 face zone IDs，并询问是否把报告值保存到文件；Fluent 在控制台打印报告或写入指定文件 | §29.7，#L94714 |
| 能量口径 Note | 能量通量报告只计通过外部边界的传热率，**不考虑气液界面传热、相变传热或液膜-DPM 相互作用传热** | §29.7，#L94704-#L94706 |

## 适用范围与边界

- 表中“始终可用”指启用 EWF 后不依赖额外开关；带条件的变量需对应开关启用后才出现（#L94618-#L94696）。
- 能量口径限制只针对 Film Heat Transfer Rate 能量通量报告；质量流量报告与 TUI 提示仍按上表执行（#L94706、#L94710-#L94714）。详见 [[Fluent欧拉壁膜-能量通量报告仅计外边界传热]]。
- 原文未给出所有变量的单位与场函数公式，指向 Field Function Definitions；本页不补造（#L94612）。

## 相关

- [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]：后处理是总流程第 7 步。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：边界/初始条件与变量的关系。
- [[Fluent欧拉壁膜-与VOF耦合的启用流程]]：VOF Coupling 启用步骤及新增变量。
- [[Fluent欧拉壁膜-能量通量报告仅计外边界传热]]：能量通量报告口径的单点页。
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]：VOF 多相背景。
- [[Fluent瞬态统计与通量报告口径]]：通用通量报告口径。
- [[Ansys Fluent User's Guide]]：出处原书。
