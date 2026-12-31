---
type: concept
title: Fluent高速数值HSN-启用流程与自适应专家模式
question: Fluent 的 High Speed Numerics 如何启用，默认自适应模式与专家子菜单的 Mach 档位如何选择，有哪些兼容限制？
description: §17.2：Solutions→Methods 勾选 High Speed Numerics 或 TUI；默认自适应按激波强度调整，专家子菜单以 0–5 档按 Mach 范围选，<0.7 不应用、1–4 逐级增强、5 为自适应。仅适用于可压理想气体，要求密度用 ideal-gas，可与 Roe-FDS、AUSM、CASM 配用。
aliases: [High Speed Numerics, HSN, 高速数值, Adaptive HSN, Pressure Discontinuity Sensor]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.2 High Speed Numerics
  lines: "#L68009-#L68070"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]", "[[Fluent高超声速求解推荐设置-FMG初始化与监测后处理]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高速数值HSN-启用流程与自适应专家模式

## 启用流程

1. 使用密度基求解器时，High-Speed Numerics（HSN）内置定制数值设置可稳定并加速高速流收敛（§17.2 #L68011）。
2. GUI：`Solution → Solution → Methods...`，在 Solution Methods 页勾选 **High Speed Numerics**（#L68011-#L68017）。
3. TUI：控制台输入 `solve/set/high-speed-numerics/enable? yes`（#L68043）。

## 自适应与专家模式

| 模式 | 入口 | 行为 |
|---|---|---|
| 默认自适应 | 勾选 HSN 后自动 | 数值设置随所捕捉激波强度成比例调整；适合一般激波主导问题、多个不同强度激波及相互干扰（#L68047） |
| 专家模式 | `solve/set/high-speed-numerics/expert` | 提示输入单个数字 0–5，按最表征流动的 Mach 范围选择；手册明示：Mach<0.7 不需要也不应用 HSN，改用常规求解器默认/自定义设置；Mach 1–4 采用逐级增强的稳定化；选 5 恢复默认自适应，适用流场最广（#L68049-#L68055） |

手册建议多数情况无需专家子菜单：先用默认自适应 HSN 并调整 CFL 值即可解决稳定性问题（#L68049）。

## 兼容性与边界

- 与 **Roe-FDS** 和 **AUSM** 通量格式兼容；可与 Convergence Acceleration For Stretched Meshes（CASM）有效配用（#L68057）。
- 瞬态也可用，但对激波持续传播（如移动激波阵面）或持续移动（如振荡跨声速翼型）的案例通常不需要；若激波位置先变化后稳定，可用 HSN（#L68057）。
- **不支持不可压流**：使用 HSN 必须确保密度启用 ideal gas law（#L68065-#L68067）。

## 压差传感器变量

- 启用 HSN 后可通过 `solve/set/high-speed-numerics/visualize-pressure-discontinuity-sensor? yes` 获得 **Pressure Discontinuity Sensor**（Pressure... 类别）场变量（#L68059-#L68063）。
- 该变量为二值标识：单元邻近压力间断时为 **1**，否则为 **0**；它只显示激波的最强部分，不一定覆盖完整激波系统，实际激波常比显示的长（#L68063）。

## 相关

- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]
- [[Fluent高超声速求解推荐设置-FMG初始化与监测后处理]]
- [[Ansys Fluent User's Guide]]
