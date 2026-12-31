---
type: concept
title: Fluent稳态动网格-与瞬态差异及更新流程
question: Fluent 稳态动网格（Steady-State Dynamic Mesh）与瞬态动网格有何不同，边界运动如何驱动，网格如何手动更新，哪些场景不适用？
description: 依据 Fluent 2024 R2 §13.6.11，稳态动网格边界运动须用 DEFINE_CG_MOTION UDF（dtime 默认 1，禁用 profile），需用 journal/Execute Commands 或 Run Calculation→Update Dynamic Mesh...（TUI solve→mesh-motion）手动更新；不适用缸内、隐式更新与 Events。
aliases: [Steady-State Dynamic Mesh, 稳态动网格, 稳态动网格更新, Update Dynamic Mesh, mesh-motion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.11
    lines: "#L57675-#L57748"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion]]", "[[Fluent动态区运动-类型与设置口径]]", "[[Fluent六自由度求解器-属性设置与单自由度约束]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稳态动网格-与瞬态差异及更新流程

## 单点断言

稳态动网格用于“几何形态或位置改变后只需得到新稳态解”的场合（如检查阀已到稳态位置后的流动、流固界面达稳态后的最终形态）：网格层面与瞬态完全相同，但**边界运动必须由 DEFINE_CG_MOTION UDF 驱动（瞬态用的 profile 不可用），且每次网格更新须手动执行**（§13.6.11，`#L57675-#L57748`）。

## 与瞬态的关键差异

1. **运动驱动**：只能用 CG_MOTION UDF；传给 UDF 的 dtime 默认值为 1——例如希望边界每次移动 1 mm，就在 UDF 中给速度 $1\times10^{-3}$ m/s。
2. **网格参数**：因无需担心时间插值误差，动态网格参数可与瞬态不同；若启用局部重网格，边界移动后可按扭曲准则再做额外重网格以提升质量。
3. **手动更新**：用 journal / Execute Commands，或 Run Calculation → Update Dynamic Mesh...（TUI `solve → mesh-motion`）触发网格更新；Update 后显示 min/max 体积与最大 cell/face skew。
4. **六自由度**：可能需调整伪时间步长；建议先让稳态流场收敛良好，再更新网格。
5. **不适用**：In-Cylinder、Implicit Update、Events 对话框。

## 示例（§13.6.11.1）

救援空投物体在稳态求解器中移动：UDF 每次执行 dtime=1，物体每次移动 50 mm，执行 40 次到达终位（对应原文图 13.94–13.96）。

相关：[[Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion]]、[[Fluent六自由度求解器-属性设置与单自由度约束]]、[[Fluent动态区运动-类型与设置口径]]。
