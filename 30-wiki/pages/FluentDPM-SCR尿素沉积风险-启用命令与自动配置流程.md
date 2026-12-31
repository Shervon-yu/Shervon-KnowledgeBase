---
type: concept
title: FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程
question: Fluent 中如何通过 TUI 启用 SCR 尿素沉积风险评估，怎样指定壁面区域，启用后 Fluent 自动定义哪些报告定义、自定义场函数并开启什么采样？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，按顺序说明输入 define/models/dpm/options/scr-urea-deposition/enable-risk-analysis? yes、响应 Wall face zones 提示，以及 Fluent 自动建最大膜高/速度/热流报告定义、风险因子自定义场函数和开启数据采样的流程。
aliases: [enable-risk-analysis, SCR urea deposition risk TUI, Wall face zones, automatic solution report definitions]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84118-#L84134"
related: ["[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]", "[[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84118-#L84134`）

## 目标与完成判据

本流程用于开启 SCR 尿素沉积风险评估并完成其自动配置。**完成判据**：① TUI 命令已执行并输入需要评估的壁面区域；② Fluent 自动定义了计算最大膜高、膜速、膜热流的解报告定义；③ Fluent 自动定义了用于风险因子的自定义场函数；④ 已对这些自定义场函数开启数据采样（`#L84118-#L84134`）。

## 操作步骤

1. **输入启用命令**：在 TUI 输入 `define/models/dpm/options/scr-urea-deposition/enable-risk-analysis? yes`（`#L84118-#L84120`）。
2. **指定评估壁面区域**：按提示给出要进行风险评估的壁面区列表；原文示例提示为 `Wall face zones(l) [()]`（`#L84122-#L84124`）。
3. **核对 Fluent 自动完成的三项配置**（无需手工逐项创建，启用后自动执行）：
   - 定义适当的 solution report definitions，用于计算最大液膜高度、最大液膜速度与最大壁膜热流（`#L84126-#L84128`）；
   - 定义所需的自定义场函数（custom field functions）以计算风险因子（`#L84130`）；
   - 对自定义场函数开启数据采样（`#L84134`）。
4. **按需调整阈值与权重**：启用后可在同一 TUI 路径 `define/models/dpm/options/scr-urea-deposition` 下设置阈值与权重，见 [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]（`#L84136`）。
5. **运行瞬态计算并读取变量**：启用后应覆盖初始液膜形成后的一个或多个尿素注射周期；时间相关计算完成后，在相应后处理类别读取风险变量，见 [[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]]（`#L84064`、`#L84156`）。

## 注意

- TUI 路径、提示和自动配置项均来自原文 §24.9.15；原文未列各项自动设置的默认阈值数值（`#L84136-#L84154`）。
- 该功能的结果仅作趋势粗略指导，不是沉积预测模型（`#L84064`）。

## 相关

- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：启用时机与能力边界。
- [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]：启用后可设参数。
- [[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]]：计算完成后的变量名称与类别。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：权重所作用的公式。
