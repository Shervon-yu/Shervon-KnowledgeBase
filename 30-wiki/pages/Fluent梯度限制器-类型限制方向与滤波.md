---
type: concept
title: Fluent梯度限制器-类型限制方向与滤波
question: Fluent 的梯度限制器有哪些类型与限制方向（Cell to Face/To Cell/To Node），各自何时适用，Limiter Filter 能做什么、对哪些限制器不可用？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.8，给出默认 Standard 限制器、Standard/Multidimensional/Differentiable 三类型选择与 TUI、三种限制方向的等效性与适用网格、Apply Limiter Filter 的默认作用对象与不可用情形。
aliases: [梯度限制器, Gradient Limiter, slope limiter, Cell to Node Limiting, limiter filter]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.8
    lines: "#L104868-#L104907"
related: ["[[Fluent空间离散格式的选择]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent劣质网格数值处理-默认启用与修正阶次选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度限制器-类型限制方向与滤波

## 定义

梯度限制器（gradient limiter / slope limiter）在高阶重构中限制重构梯度，Fluent 默认限制器为 **Standard**（§36.8，`#L104870`）。设置位置：Advanced Solution Controls 对话框 Expert 页的 Spatial Discretization Limiter Type 下拉框，可选 Standard、Multidimensional、Differentiable（`#L104876-#104878`）；对应 TUI：`solve → set → slope-limiter-menu`，菜单选项为 default、multi-dimensional、differentiable，其中 TUI 的 default 等价于 GUI 的 Standard（`#L104880-#104884`）。

## 三种限制方向（`#L104886-#104896`）

| 限制方向 | 定义 | 适用与说明 |
|---|---|---|
| Cell to Face Limiting | 在单元面心确定重构梯度的限制值 | 默认方法（`#L104888`） |
| Cell to Cell Limiting | 沿两相邻单元质心连线的缩放线上确定限制值 | 正交网格（或单元-单元方向平行于面面积方向）上等价于默认方法；流场平滑时在偏斜网格上可比 cell-to-face 提供更少数值耗散（`#L104890`） |
| Cell to Node Limiting | 在单元顶点确定限制值 | 比默认 cell-to-face 更保守；在非结构网格上计算强梯度时改善单调性与鲁棒性；对拉伸、偏斜、高长宽比单元尤其有利（`#L104892`）；**不适用于 overset 网格**，也不适用于 multidimensional 限制器（`#L104894-#104896`） |

## Limiter Filter（限制器滤波）

- 可对 Standard 与 Differentiable 限制器启用 Apply Limiter Filter；目的是保持主流变量的高阶精度：抑制由小数值噪声引起的限制器介入，同时在真正存在间断或大梯度（激波、边界层等）时保持限制器控制；也有助于改善解的残差表观收敛（`#L104900`）。
- 开启后默认只作用于主流变量与湍流变量（`#L104902`）。
- 机制：比较局部单元变化与该流动变量的全局平均域变化；当局部变化相对全局平均变化很小时，抑制限制器介入（`#L104902`）。
- **不可用**：Multidimensional 限制器下不提供 limiter filter（`#L104904-#104906`）。

## 判据 / 选择口径

1. 默认保持 Standard + Cell to Face。
2. 网格偏斜且流场平滑 → 可考虑 Cell to Cell Limiting（正交网格上等价，偏斜网格耗散更小）。
3. 非结构网格强梯度、拉伸/偏斜/高长宽比单元 → 可考虑 Cell to Node Limiting（更保守、更稳健）；overset 或 multidimensional 下不可用。
4. 想让主流变量避开数值噪声触发的限制器介入、或改善残差表观收敛 → 对 Standard/Differentiable 开启 Apply Limiter Filter；Multidimensional 不可用。

## 适用范围与边界

- 各限制器与限制方向的详细理论见 Theory Guide 的 Gradient Limiters 章节（`#L104870`）。
- Limiter Filter 只支持 Standard 与 Differentiable，不支持 Multidimensional（`#L104904-#104906`）。
- Cell to Node 不支持 overset 网格与 Multidimensional（`#L104894-#104896`）。
- 本页仅覆盖梯度限制器；劣质网格相关校正见 [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]。

## 相关

- [[Fluent空间离散格式的选择]]
- [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
