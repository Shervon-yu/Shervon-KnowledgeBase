---
type: concept
title: FluentS2S信息报告-视因子与辐射量报告流程
question: 如何查看 S2S 模型里一个区到另一个区的视因子和发射辐射，并把结果输出到控制台或 .sif 文件？
description: 依据 §16.3.10.5，入口 Results → Model Specific → S2S Information...；第一步勾 View Factors 和/或 Incident Radiation；第二步在 From 与 To 列表各至少选一个 zone（可点 Boundary Types 类别全选该类）；
aliases: [S2S Information, S2S Info File, .sif, 视因子报告, view factor report Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.10.5 Reporting Radiation in the S2S Model
    lines: "#L65902-#L65922"
  - book: Ansys Fluent User's Guide
    section: §41.12 S2S Information
    lines: "#L118154-#L118157"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[Fluent辐射后处理-变量类别与符号约定]]"
  - "[[FluentS2S视角因子-GPU加速限制与CFF不支持]]"
supersedes: []
updated: 2026-12-31
---

# FluentS2S信息报告-视因子与辐射量报告流程

## 用途

S2S 模型下，可查看从一个区到任意另一个区的**视因子（view factor）**与**发射辐射**值，并在控制台或独立文件生成报告（§16.3.10.5，`#L65904`）。

## 步骤

1. 打开 `Results → Model Specific → S2S Information...`（对话框见图 16.47，`#L65908-#L65912`）。
2. 勾选关心的量：`View Factors` 和/或 `Incident Radiation`（`#L65916`）。
3. 在 `From` 与 `To` 两个列表中选择区；**每个列表至少选一个 zone**；点 `Boundary Types` 下的类别可选中该类型的全部 zone（`#L65918`）。
4. 选输出方式（`#L65920`）：
   - 控制台显示：点 `Compute`；
   - 写文件：点 `Write...`，在 Select File 对话框输入文件名，生成 `.sif` 格式的 **S2S Info File**。

## 边界

- `.sif` 是 S2S 信息文件，不是 TUI/启动脚本文件。
- 视因子本身的质量取决于角系数计算设置（射线数等），见 [[FluentS2S视角因子-GPU加速限制与CFF不支持]]。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[Fluent辐射后处理-变量类别与符号约定]]
- [[FluentS2S视角因子-GPU加速限制与CFF不支持]]
