---
type: concept
title: FluentDPM-SCR尿素沉积风险-后处理变量与类别清单
question: SCR 尿素沉积风险评估完成后，Custom Field Functions 与 SCR Urea Deposition Risk Analysis 两个类别下有哪些风险变量，它们分别对应 r_hydro、r_chem、r_total、r_vel、r_hf、r_cryst、r_sec 中的哪一个，哪些中间量可忽略？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，查表映射 8 个后处理风险变量名到式 24.29–24.35 的七个风险因子及类别，并提醒 CFF 中其余 scr-urea-depo- 前缀附加量为无意义中间量。
aliases: [scr-urea-total-deposition-risk, scr-urea-overall-hydrodynamic-deposition-risk, SCR Urea Deposition Risk Analysis, SCR urea postprocessing variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84156-#L84178"
related: ["[[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]", "[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]", "[[FluentDPM-离散相后处理功能总览]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-后处理变量与类别清单

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84156-#L84178`）

## 查询对象与口径

**时间相关计算完成后**，下列变量才可用于后处理（`#L84156`）。类别二为 **Custom Field Functions...（CFF）**；类别三为 **SCR Urea Deposition Risk Analysis...**。

## 后处理风险变量表

| 后处理类别 | 变量名 | 对应风险因子与公式 | 出处 |
|:--|:--|:--|:--|
| Custom Field Functions... | `scr-urea-overall-hydrodynamic-deposition-risk` | $r_{\mathrm{hydro}}$，水动力风险，式 24.35 | `#L84158` |
| Custom Field Functions... | `scr-urea-overall-chemistry-deposition-risk` | $r_{\mathrm{chem}}$，化学风险，式 24.34 | `#L84160` |
| Custom Field Functions... | `scr-urea-total-deposition-risk` | $r_{\mathrm{total}}$，总风险，式 24.33 | `#L84162` |
| Custom Field Functions... | `scr-urea-depo-risk-velocity-based` | $r_{\mathrm{vel}}$，速度基风险，式 24.31 | `#L84166` |
| Custom Field Functions... | `scr-urea-depo-risk-heat-flux-based` | $r_{\mathrm{hf}}$，热流基风险，式 24.32 | `#L84168` |
| SCR Urea Deposition Risk Analysis... | SCR Urea Crystallization Risk | $r_{\mathrm{cryst}}$，结晶风险，式 24.29 | `#L84170` |
| SCR Urea Deposition Risk Analysis... | SCR Urea Secondary Reactions Risk | $r_{\mathrm{sec}}$，副反应风险，式 24.30 | `#L84172` |
| SCR Urea Deposition Risk Analysis... | SCR Overall Urea Chemical Deposition Risk | $r_{\mathrm{chem}}$，化学风险，式 24.34 | `#L84176` |

## 可忽略的中间量

除上表列出的风险变量外，Custom Field Functions... 中其余以 `scr-urea-depo-` 为前缀的附加变量是**无量纲中间量，没有有意义的值，可以忽略**（`#L84178`）。

## 相关

- [[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]：如何启用并自动生成这些变量。
- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：0–1 无量纲与解释边界。
- [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]：$r_{\mathrm{hydro}}$、$r_{\mathrm{vel}}$、$r_{\mathrm{hf}}$。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：$r_{\mathrm{total}}$、$r_{\mathrm{chem}}$。
- [[FluentDPM-离散相后处理功能总览]]：§24.9 后处理总览。
