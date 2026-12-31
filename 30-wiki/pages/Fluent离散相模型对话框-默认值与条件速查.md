---
type: concept
title: Fluent离散相模型对话框-默认值与条件速查
question: Fluent 2024 R2 的 Discrete Phase Model 对话框在 Interaction、Tracking、Physical Models 等分组中有哪些默认值与出现条件？
description: 依据 §51.4.40，速查 DPM 瞬态每步更新颗粒源项、Max Number of Steps 默认 50000/500、Adaptive Collision Mesh Width 默认开启、Coupled Heat-Mass 默认 0.3/0.1 等。
aliases: [Discrete Phase Model Dialog Box, DPM Dialog Box, Max Number of Steps, Adaptive Collision Mesh Width, Coupled Heat-Mass]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.40 Discrete Phase Model Dialog Box
    lines: "#L140256-#L140659"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent辐射模型对话框-默认值与出现条件速查]]"
  - "[[Fluent组分模型对话框-默认值与条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent离散相模型对话框-默认值与条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4.40（`#L140256-#L140659`）。本页只查 Discrete Phase Model 对话框的默认值与条件出现项；DPM 物理模型选择、注射器类型和后处理不在本页。

## 查询对象与口径

- Discrete Phase Model 对话框包含 Interaction、Tracking、Physical Models、Options、DEM Collision、Numerics、Methods 等分组（`#L140256-#L140659`）。
- 表中“默认”仅按原文 default 字样；条件项注明“仅…时出现/可用”。

## 键值表：Interaction、Tracking 与 Physical Models

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Interaction → Particle Source Terms / Update Source Terms | **瞬态算例默认**；推荐每个 flow iteration 更新 | 每迭代步按 Eq.24.14 更新颗粒源项 | `#L140278` |
| Max Number of Steps | **默认 50,000（稳态颗粒追踪）/ 500（瞬态颗粒追踪）** | 单条颗粒轨迹积分最大时间步数 | `#L140346` |
| Specify Length Scale | 开关 | 启用后才出现 Integration Time Step | `#L140354` |
| Radiation 相关项 | 条件项 | 仅 Radiation Model 选 P-1 或 Discrete Ordinates（DO）时出现 | `#L140380` |
| Collision → Coalescence | 开关 | 仅 Stochastic Collision 启用时可用 | `#L140426` |
| Consider Children in the Same Tracking Step | 开关 | 仅 Breakup 启用或 Wall 的 Discrete Phase BC Type=wall-film 时出现 | `#L140438` |
| Adaptive Collision Mesh Width | **默认启用** | 自适应把碰撞网格宽度调为最大 parcel 直径×Edge Scale Factor | `#L140446` |
| Fixed Collision Mesh Width | 数值 | 仅在关闭 Adaptive Collision Mesh Width 时出现 | `#L140454` |
| Erosion/Accretion → Erosion Rate UDF | UDF 下拉 | 仅 Erosion/Accretion 选项启用时出现 | `#L140480` |
| Impingement Model UDF | UDF 下拉 | 选中后将覆盖 Lagrangian/Eulerian wall film 边界条件中选定的 impingement/splashing 模型 | `#L140500` |
| Film Regime UDF | UDF 下拉 | 仅 wall-film 为离散相壁面 BC 类型或启用 Eulerian Wall Film 时可用 | `#L140506` |
| Splashing Distribution UDF | UDF 下拉 | 选中覆盖原 impingement/splashing 分布设置 | `#L140510` |
| DEM Collisions 按钮 | 底部按钮 | 仅 DEM Collision model 启用时出现 | `#L140464` |

## 键值表：数值与并行方法

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Tracking Scheme | Automated 或手动选任一方案；可与 Accuracy Control 组合 | 手动下拉仅当 Automated 关闭时可选 | `#L140564` |
| Coupled Heat-Mass Solution → Mass / Heat Relaxation | **默认 Mass=0.3，Heat=0.1** | 仅启用 coupled heat-mass 时生效 | `#L140572` |
| DDPM 防颗粒堆积选项 | 开关 | 仅 DDPM 模型启用时可用 | `#L140616` |
| Methods → Shared Memory | 组选项 | 仅 Linux 平台并选 Shared Memory 时可用 | `#L140642` |
| Workpile → Number of Threads | **默认等于并行求解器指定的 compute nodes 数** | 仅 Workpile Algorithm 启用时出现 | `#L140650` |
| Methods → Hybrid | 组选项 | 仅 Methods 下拉选 Hybrid 时出现 | `#L140654` |

## 未定项与边界

- Physical Models 的喷射/破碎/碰撞/蒸发等模型各有独立参数与更细的适用条件，原文中分散在 DPM 后续章节；本页只收 §51.4.40 对话框中明确默认值/条件的行，不把模型理论并入。
- 原文没有为 Tracking Scheme 的每个下拉项声明唯一默认，本表仅写“Automated 或手动选择”的条件。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent辐射模型对话框-默认值与出现条件速查]]
- [[Fluent组分模型对话框-默认值与条件速查]]
- [[Ansys Fluent User's Guide]]
