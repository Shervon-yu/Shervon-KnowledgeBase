---
type: concept
title: FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径
question: Fluent 的 SCR 尿素沉积风险评估应在什么时机启用、覆盖多长时间，风险变量的量纲、取值区间与预测能力边界是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，说明 SCR 固体沉积风险评估综合热力学、已知化学路径与文献实验证据，必须在初始液膜形成后启用并覆盖一个或多个尿素注射周期；风险为 0–1 的无量纲量，只是趋势的粗略指导而非预测模型。
aliases: [SCR urea deposition risk, solids deposit formation in SCR, risk variables dimensionless]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84062-#L84064"
related: ["[[FluentDPM-SCR尿素沉积风险-结晶风险公式]]", "[[FluentDPM-SCR尿素沉积风险-副反应风险公式]]", "[[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]", "[[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]", "[[FluentDPM-离散相后处理功能总览]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（#L84062-#L84064）

## 功能与依据

Fluent 提供评估选择性催化还原（SCR）过程中固体沉积风险的功能。计算综合若干**化学风险因子**与**水动力风险因子**；这些因子基于热力学数据、已知化学路径以及文献中的实验证据（`#L84064`）。

## 启用时机与覆盖窗口

- 风险评估计算应在 SCR 设备表面**初始液膜形成之后**调用（`#L84064`）。
- 计算应覆盖**一个或多个尿素注射周期**的时间段（`#L84064`）。

## 量纲、取值与能力边界

| 项目 | 原文口径 |
|:--|:--|
| 量纲 | 无量纲（dimensionless） |
| 取值范围 | 0 到 1；0 表示无风险，1 表示最大风险 |
| 预测能力 | **不是**尿素沉积形成的预测模型；结果只应作为探索尿素沉积趋势的粗略指导 |

出处：`#L84064`。

## 相关

- [[FluentDPM-SCR尿素沉积风险-结晶风险公式]]：化学风险中的结晶风险式 24.29。
- [[FluentDPM-SCR尿素沉积风险-副反应风险公式]]：化学风险中的副反应风险式 24.30。
- [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]：速度基、热流基与水动力风险。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：总风险与化学风险加权。
- [[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]：TUI 启用及自动配置。
- [[FluentDPM-离散相后处理功能总览]]：§24.9 后处理总览。
