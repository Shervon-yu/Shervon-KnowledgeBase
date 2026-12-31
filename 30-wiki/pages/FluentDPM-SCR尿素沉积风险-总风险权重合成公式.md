---
type: concept
title: FluentDPM-SCR尿素沉积风险-总风险权重合成公式
question: Fluent 的 SCR 总风险如何由水动力风险与化学风险按式 24.33 加权合成，化学风险如何由结晶风险与副反应风险按式 24.34 合成，这些权重由谁给定？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，说明总风险 r_total=w_hydro·r_hydro+(1-w_hydro)·r_chem，化学风险 r_chem=w_cryst·r_cryst+(1-w_cryst)·r_sec；w_hydro、w_cryst、w_vel、w_h-f 均为用户给定。
aliases: [r_total, r_chem, Equation 24.33, Equation 24.34, total SCR deposition risk weighting]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84106-#L84116"
related: ["[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-结晶风险公式]]", "[[FluentDPM-SCR尿素沉积风险-副反应风险公式]]", "[[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]", "[[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-总风险权重合成公式

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84106-#L84116`）

## 结论

Fluent 在时段 $t_0$ 到 $t_1$ 上平均并施加适当权重后计算**总风险** $r_{\mathrm{total}}$。最高层由水动力风险 $r_{\mathrm{hydro}}$ 与化学风险 $r_{\mathrm{chem}}$ 按 $w_{\mathrm{hydro}}$ 加权；化学风险内部再由结晶风险 $r_{\mathrm{cryst}}$ 与副反应风险 $r_{\mathrm{sec}}$ 按 $w_{\mathrm{cryst}}$ 加权（`#L84106-#L84112`）。

## 公式一：总风险（式 24.33）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{total}}=w_{\mathrm{hydro}}\,r_{\mathrm{hydro}}+\left(1-w_{\mathrm{hydro}}\right)r_{\mathrm{chem}}$ | （24.33） |
| **文字式** | $\text{总风险}=\text{水动力权重}\times\text{水动力风险}+\left(1-\text{水动力权重}\right)\times\text{化学风险}$ |  |

出处：`#L84108`。

## 公式二：化学风险（式 24.34）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{chem}}=w_{\mathrm{cryst}}\,r_{\mathrm{cryst}}+\left(1-w_{\mathrm{cryst}}\right)r_{\mathrm{sec}}$ | （24.34） |
| **文字式** | $\text{化学风险}=\text{结晶权重}\times\text{结晶风险}+\left(1-\text{结晶权重}\right)\times\text{副反应风险}$ |  |

出处：`#L84112`。

## 权重与子风险

- 原文明确 $w_{\mathrm{hydro}}$、$w_{\mathrm{cryst}}$、$w_{\mathrm{vel}}$、$w_{h-f}$ 均为**用户给定值**（`#L84116`）。对应 TUI 参数见 [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]。
- $r_{\mathrm{cryst}}$ 定义见 [[FluentDPM-SCR尿素沉积风险-结晶风险公式]]；$r_{\mathrm{sec}}$ 定义见 [[FluentDPM-SCR尿素沉积风险-副反应风险公式]]。
- $r_{\mathrm{hydro}}$ 由归一化膜高、膜速、膜热流及膜高 RMS 脉动项构成（式 24.35），定义见 [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]（`#L84114`）。

## 使用边界

风险变量均为 0–1 的无量纲量，0 为无风险、1 为最大风险；该计算不是尿素沉积的预测模型，结果只能粗略指导趋势（`#L84064`）。

## 相关

- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：启用窗口与解释边界。
- [[FluentDPM-SCR尿素沉积风险-结晶风险公式]]：$r_{\mathrm{cryst}}$。
- [[FluentDPM-SCR尿素沉积风险-副反应风险公式]]：$r_{\mathrm{sec}}$。
- [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]：$r_{\mathrm{hydro}}$、$w_{h-f}$、$w_{\mathrm{vel}}$。
- [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]：权重参数名与作用。
