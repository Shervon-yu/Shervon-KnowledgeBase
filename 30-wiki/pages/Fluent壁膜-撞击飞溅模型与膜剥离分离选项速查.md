---
type: concept
title: Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查
question: Fluent 壁膜边界上 Impingement/Splashing 模型（stanton-rutland、kuhnke、stochastic kuhnke）各有哪些工况区、需指定哪些粗糙度参数，Regime Parameters、Particle Stripping 与 Film Separation 下拉各有哪些键、对应什么公式符号？
description: 依据 Fluent 2024 R2 用户指南 §24.6.2（P-04 查表页）：stanton-rutland 默认含 stick/rebound/spread/splash 四区；kuhnke 含 spread/rebound/splash/dry splash，需 Ra（算 K_cold，式12.249）与 Rz（飞溅抛射角，式12.261）；
aliases: [stanton-rutland, kuhnke, stochastic kuhnke, Regime Parameters, Particle Stripping, Film Separation Model, Critical Shear Stress, Critical Weber Number]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81586-#L81666"
related: ["[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]", "[[Fluent拉格朗日壁膜-不兼容模型与网格限制]]", "[[Fluent壁膜-气侧边界层模型默认启用规则]]", "[[Fluent壁膜-初始化patch流程与膜质量公式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-04 查表页。

## 查询对象与口径

查询对象为 Wall 对话框 DPM 页中壁膜模型的一组离散控件/下拉选项（撞击飞溅、区域参数、膜剥离、膜分离），值取自 §24.6.2（`#L81586-#L81666`）；公式编号（式 12.x）均指 Fluent Theory Guide。原文未给出的命令名/默认值标为未定项。

## 键值表一：Impingement/Splashing Model 下拉（`#L81588-#L81600`）

| 键（模型） | 含义/工况区 | 必须指定的 DPM Wall Roughness Parameters |
|:--|:--|:--|
| **stanton-rutland（默认）** | 含 stick、rebound、spread、splash 四个区域，由撞击能量与壁温决定 | 无额外强制项 |
| **kuhnke** | 含 spread、rebound、splash、dry splash（thermal breakup）四区 | **Ra**：用于算式 12.249 的 $K_{cold}$；**Rz**：用于算式 12.261 的飞溅液滴抛射角 |
| **stochastic kuhnke** | 由 Kuhnke 模型派生，为选择性催化还原（SCR）建模调校；在临界温度转变中引入随机效应，并对蒸发飞溅区采用 "partial evaporation" 概念 | **Rz**：用于插值 "Parameter A as a Function of Wall Roughness" 中的常数，继而算式 12.267 的干壁飞溅临界 Weber 数 |

- **Number of Splash Drops**（Impingement/Splashing Parameters 组）：要模拟飞溅须指定；**值为 0 表示不使用飞溅模型**（`#L81600`）。

## 键值表二：Regime Parameters 组（`#L81604-#L81622`）

| 键 | 含义/对应 |
|:--|:--|
| **critical temperature factor** | 用式 12.210（stanton-rutland）与式 12.240（kuhnke）计算成膜流体的临界转变温度 $T_{crit}$ |
| **calibratable temperature** | 用式 12.211（stanton-rutland）与式 12.241（kuhnke）；可改善 SCR 系统预测 |
| **Upper Deposition Limit Offset**（stochastic kuhnke） | 即式 12.264 的 $\Delta T_{DL}$ |
| **Deposition Delta T**（stochastic kuhnke） | 即式 12.265 的 $\Delta T_{lim}$ |
| **Laplace Number Constant**（stochastic kuhnke） | 即式 12.266 的 $A_w$ |
| **Partial Evaporation Ratio**（stochastic kuhnke） | 液滴处于蒸发飞溅区时，撞击后立即蒸发的液相喷雾质量分数 |

## 键值表三：Film Stripping 膜剥离（`#L81624-#L81642`）

| 键 | 含义/写法 |
|:--|:--|
| **Particle Stripping** | 启用膜剥离；须在 Stripping Model Parameters 组给 **Critical Shear Stress**；超过该值时从有液膜的面上取质量 |
| **直径系数**（式 17.20 的 $\_$） | TUI：`define/models/dpm/stripping-options/diameter-coefficient` |
| **质量系数**（式 17.21 的 $\_$） | TUI：`define/models/dpm/stripping-options/mass-coefficient` |
| 适用限制 | 仅当膜只含**单一颗粒材料或单一颗粒混合物材料**时可建；**不支持燃烧颗粒类型** |

（原文式 17.20/17.21 的符号在 md 中缺失，记作未定项。）

## 键值表四：Film Separation 膜分离（`#L81644-#L81662`）

| 键 | 含义/写法 |
|:--|:--|
| **Film Separation Model** 下拉：o'rourke、foucart（**3D only**）、friedrich | 分离判据模型 |
| **Critical Weber Number** | 式 17.7 中的 $We_f$ |
| **Film Separation Angle** | 式 17.7 中的 $\theta_{critical}$ |

## 未定项与联动

- §24.6.2.1、§24.6.2.2 的 TUI 命令名与两处 TUI 提示符在原文 md 中缺失（原文图片未转文字），不补猜。
- 选 wall-film 会自动启用 DPM 对话框 Physical Models 页的 **Consider Children in the Same Tracking Step**（`#L81666`）。

## 相关

- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：这些选项在启用流程中的位置。
- [[Fluent壁膜-气侧边界层模型默认启用规则]]：气侧边界层模型。
- [[Fluent壁膜凝结-启用步骤与限制]]：膜凝结模型。
