---
type: concept
title: Fluent参数化研究报告-单点与参数化报告
question: Fluent 参数化研究的设计点报告与参数化报告各有哪些章节、设置项与入口？单点报告在更新前保存设置的要求是什么？
description: 依据用户指南 §46.8：Design Point Report 为单个 DP 生成，Parametric Report 汇总所有 DP；速查两类报告的访问入口、报告章节/设置项、生成/查看/导出入口，以及单点设置须在更新前保存、参数化报告命名表达式排除输入参数等规则的所在页。
aliases: [Fluent Design Point Report, Fluent Parametric Report, Simulation Report parametric study]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.8
    lines: "#L126319-#L126620"
related:
  - "[[Fluent参数化研究-设计点报告设置须早于更新]]"
  - "[[Fluent参数化研究-参数化报告条件格式与命名表达式]]"
  - "[[Fluent参数化研究-报告图像滑块与导出交互差异]]"
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究报告-单点与参数化报告

> 覆盖：《Ansys Fluent User's Guide》§46.8 Simulation Reports（`#L126319-#L126620`），含 §46.8.1 Design Point Reports 与 §46.8.2 Parametric Report。本页为两类报告的结构/章节速查；具体断言拆至各 P-01 页。

## 查询对象与口径

| 报告类型 | 定义 | 入口 |
|:---|:---|:---|
| Design Point Report（单点报告） | 为 Base DP 或某个设计点单独生成的报告；每个 DP 可有自己的报告设置与结果 | 双击 Outline 的 `Design Point Report Settings`；Parametric Ribbon → Simulation Report → Design Point Report Settings（Base DP 显示为 Base Design Point Report Settings；§46.8.1.1） |
| Parametric Report（参数化报告） | 汇总整个研究所有设计点的报告，含设计点表、跨点图形对比与参数化曲线 | 双击 Outline 的 `Parametric Report`；Ribbon → Simulation Report → Parametric Report（§46.8.2.1） |

Outline 的 `Current Report` 下拉可在 `Design Point Settings` 与 `Parametric Report` 间切换。

## 控件与条目速查表：报告章节/设置项

| 类别 | 单点报告（§46.8.1.2） | 参数化报告（§46.8.2.2） |
|:---|:---:|:---:|
| Layout Settings（tabs / tabular columns） | ✓ | ✓ |
| Image Settings（视图方向/分辨率） | ✓ | ✓ |
| Theme Settings（Use Dark Theme） | — | ✓ |
| Header（Analyst/Date；可选 Company、Logo 文件、URL、Phone、Fax、Address、Description） | ✓ | ✓ |
| System Information | ✓ | — |
| Geometry and Mesh（Mesh Size、Mesh Quality、Orthogonal Quality） | ✓ | — |
| Simulation Setup / Base Case Simulation Setup（Solver Settings；Physics：Models、Material Properties、Cell Zone Conditions、Boundary Conditions、Reference Values） | ✓（可勾 Show Only Modified Settings） | ✓（Base Case Simulation Setup） |
| Run Information（可含 Include License Usage） | ✓ | — |
| Solution Status | ✓ | — |
| Named Expressions（Definition、Value、Unit、Used In、Description 可选；默认全选） | ✓（含被用作输入参数的表达式） | ✓（**不含**被用作输入参数的表达式） |
| Report Definitions | ✓ | — |
| Design Point Table（条件格式：Solid/Gradient，Color By Z-Score/Value Range/Magnitude；Color 红绿蓝） | — | ✓ |
| Image Slider View Settings（standard/comparison/both） | — | ✓ |
| Plots / Mesh / Contours / Vectors / Pathlines / LICs / XY Plots / Histograms / FFT / Scenes / Animations / custom views | ✓（可设 Layout 与 View，默认 isometric，可 Preview View） | ✓（列 Named Expressions、Mesh、Contours、Vectors、Pathlines、LICs、XY Plots、Scenes、custom views 等；可设 View/Preview View） |
| Parametric Plots Layout Settings | — | ✓ |

## 操作入口

| 动作 | 入口/规则 |
|:---|:---|
| 保存单点报告设置 | Design Point Report Settings → `Save Settings`；Options 可恢复默认；**必须早于相关设计点更新**（详见 [[Fluent参数化研究-设计点报告设置须早于更新]]） |
| 生成 | `Generate`：在图形窗口旁新标签页生成；更新设计点时 Fluent 自动为每个 DP 生成各自报告 |
| 查看 | `View`；`Current Report` 下拉选某设计点 |
| 导出 | `Export`：PDF 或独立 HTML |
| 深色主题 | 参数化报告 `Use Dark Theme`：深色背景白字；结果图保持捕获时外观；若 Fluent 本身用 Dark theme 偏好，该选项默认开启 |

## 未定项

- 原文未逐项说明参数化报告是否包含 Animations/Histograms/FFT；快查表按原文列表标注，不额外推断。

## 相关

- [[Fluent参数化研究-设计点报告设置须早于更新]]：报告设置保存时序。
- [[Fluent参数化研究-参数化报告条件格式与命名表达式]]：条件格式分支与命名表达式包含差异。
- [[Fluent参数化研究-报告图像滑块与导出交互差异]]：滑块、Pan/Probe/Grid/Pin 互斥、HTML/PPT/PDF 交互差异。
- [[Fluent参数化研究-更新流程与数据初始化]]：报告数据捕获时机。
- [[Ansys Fluent User's Guide]]：本页出处章。
