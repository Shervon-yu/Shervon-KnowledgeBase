---
type: concept
title: FluentDPM-SCR尿素沉积风险-可调TUI参数查表
question: 启用 SCR 尿素沉积风险评估后，在 define/models/dpm/options/scr-urea-deposition 下可设置哪些结晶/副反应温度与质量分数阈值、四个权重及壁面区域参数，原文是否给出默认值？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，查表列出 SCR 风险评估的 10 个可调参数：结晶温区与最小质量分数、副反应温区与最小 HNCO 质量分数、水动力/结晶/速度基/热流基权重及 wall-face-zones；原文未列默认值。
aliases: [cryst-min-temp, cryst-min-mass-fract, seco-rx-min-hnco, hydrodynamic-risk-weight, cryst-depo-weight, wall-face-zones]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84136-#L84154"
related: ["[[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]", "[[FluentDPM-SCR尿素沉积风险-结晶风险公式]]", "[[FluentDPM-SCR尿素沉积风险-副反应风险公式]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]", "[[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-可调TUI参数查表

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84136-#L84154`）

## 查询对象与口径

启用 SCR 尿素沉积风险评估后，可在 TUI 路径 `define/models/dpm/options/scr-urea-deposition` 下设置下列参数与权重（`#L84136`）。**原文未给出任何一项的默认值或推荐取值**，本页不补值。

## 参数表

| TUI 参数 | 含义与单位 | 对应公式/作用 | 出处 |
|:--|:--|:--|:--|
| `cryst-min-temp` | 尿素结晶起始的液膜最低温度（K） | 与 `cryst-max-temp` 组成结晶温度区间 | `#L84138` |
| `cryst-max-temp` | 尿素结晶起始的液膜最高温度（K） | 同上 | `#L84138` |
| `cryst-min-mass-fract` | 尿素结晶起始的最小尿素质量分数（依文献 [149]、[133] 定义） | 标定结晶开始的浓度阈值 | `#L84140` |
| `seco-rx-min-hnco` | 液相膜上方气相 HNCO 的最小质量分数 | 式 24.30 中的 $y_{\mathrm{cell,limit}}$，用于副反应判据 | `#L84142` |
| `seco-rx-min-temp` | 副反应的液膜最低温度（K） | 式 24.30 中的 $T_{\mathrm{min}}$ | `#L84144` |
| `seco-rx-max-temp` | 副反应的液膜最高温度（K） | 式 24.30 中的 $T_{\mathrm{max}}$ | `#L84144` |
| `hydrodynamic-risk-weight` | 水动力风险权重（无量纲） | 式 24.33 中的 $w_{\mathrm{hydro}}$ | `#L84146` |
| `cryst-depo-weight` | 结晶风险权重（无量纲） | 式 24.34 中的 $w_{\mathrm{cryst}}$ | `#L84148` |
| `velocity-based-risk-weight` | 速度基风险权重（无量纲） | 式 24.35 中的 $w_{\mathrm{vel}}$ | `#L84150` |
| `heat-flux-based-risk-weight` | 热流基风险权重（无量纲） | 式 24.35 中的 $w_{h-f}$ | `#L84152` |
| `wall-face-zones` | 进行固体沉积风险预测的壁面区列表 | 指定评估范围 | `#L84154` |

## 使用提示

- 参数生效前提是该分析已启用，启用流程见 [[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]（`#L84136`）。
- 温度和质量分数的物理含义分别对应 [[FluentDPM-SCR尿素沉积风险-结晶风险公式]] 与 [[FluentDPM-SCR尿素沉积风险-副反应风险公式]]；四个权重均按原文为用户给定值（`#L84116`、`#L84146-#L84152`）。

## 相关

- [[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]：如何进入可设参数状态。
- [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]]：速度基/热流基权重如何使用。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：水动力权重与结晶权重如何使用。
