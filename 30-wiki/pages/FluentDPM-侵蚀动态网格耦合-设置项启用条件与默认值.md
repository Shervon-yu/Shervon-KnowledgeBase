---
type: concept
title: FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值
question: Fluent 侵蚀-动态网格耦合设置中，侵蚀模型、壁材密度、平滑步数、自动动网格、节点位移上限、时间步、侵蚀总时间、流动迭代数、运行中 DPM 与自动保存各有哪些可选值、默认值或启用条件？
description: 依据 Fluent 2024 R2 用户指南 §24.5，查表汇总侵蚀设置、动态网格设置和运行控件：finnie 默认、壁材密度 2719 kg/m³、自动动态网格默认开启、变步长默认、节点位移默认 10%，并标明原文未给出的默认项。
aliases: [finnie, generic-model, mclaury, oka, dnv, Wall Material Density 2719, Enable Automatic Dynamic Mesh Setup, Maximum Node Movement, variable-time-step]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.5
    lines: "#L81346-#L81478"
related: ["[[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]", "[[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]", "[[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]", "[[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值

> 覆盖：《Ansys Fluent User's Guide》§24.5（#L81346-#L81478）

## 查询对象与口径

查询对象为 Erosion Dynamic Mesh Coupling Setup 对话框（Setup → Models → Discrete Phase → Erosion Dynamic Mesh Edit...）中的侵蚀、动态网格、运行、自动保存与报告控件。**原文未明确给出的默认值一律标为“未给出”，不按经验补值**（`#L81346`）。

## 一、侵蚀设置（Erosion Settings）

| 设置项 | 可选值 / 默认值 | 行为或启用条件 | 出处 |
|:--|:--|:--|:--|
| Enable Erosion Dynamic Mesh Coupling | 勾选手动启用 | 勾选后启用侵蚀-动态网格耦合 | `#L81346-#L81348` |
| Reference Erosion Model | **finnie（默认）**、generic-model、mclaury、oka、dnv；仅 udf | 若用 `DEFINE_DPM_EROSION` UDF 指定侵蚀/结垢率，其余模型不可用，只出现 udf | `#L81356-#L81372` |
| Wall Material Density | 默认 **2719 kg/m³**（铝） | 所有参与壁面假定采用同一壁材密度，可按实际材料修改 | `#L81374` |
| Include Abrasive Erosion Effects | 仅特定稠密流可用 | 仅用于含分散颗粒相的稠密流，计入磨粒侵蚀与壁面屏蔽效应 | `#L81376` |

## 二、动态网格设置（Dynamic Mesh Settings）

| 设置项 | 可选值 / 默认值 | 行为或启用条件 | 出处 |
|:--|:--|:--|:--|
| # of Smoothing Steps | 取非零值启用；默认值原文未给出 | 对动网格模块中的壁面侵蚀率做平滑；推荐启用，颗粒数少时可用大于 1 的步数；网格每方向加密 2 倍时颗粒数须增 4 倍以上 | `#L81382` |
| Enable Automatic Dynamic Mesh Setup | **默认开启** | 自动启用 Dynamic Mesh 与 smoothing、remeshing；为每个参与耦合的 zone 建 User-Defined 动态区，由 Fluent 的 erosion 网格运动 UDF 驱动。自动默认未必最优；要修改动网格设置须先关闭本项，否则修改被覆盖 | `#L81386`、`#L81404` |
| Participating Walls | 手动选择壁面 | 选因侵蚀而变形的壁面；流固耦合中选**流体侧**而非固体侧 | `#L81406` |
| 自动设置的附加前提 | 无独立取值 | 调参前应熟悉 Deform Adjacent Boundary Layer with Zone 与 Feature Detection；若流固区移动壁面还须为固体区创建使用 radial basis function smoothing 的变形区 | `#L81404` |

## 三、运行控件（Run Erosion-Dynamic Mesh Simulation）

| 设置项 | 可选值 / 默认值 | 行为或启用条件 | 出处 |
|:--|:--|:--|:--|
| Mesh Motion Time Setup | fixed-time-step / **variable-time-step（默认）** | fixed-time-step 指定常数 Time Step；variable-time-step 由动态网格求解器按下面的参数自动确定步长 | `#L81416-#L81418` |
| Maximum Node Movement (% of Wall Face Length Scale) | 默认 **10%** | 每网格步允许的最大单元变形占壁面面特征长度的百分数。10% 是保守可接受值；20–30% 甚至更高在多数情形适用，可加速但过大时会丢失侵蚀率变化（每步内假定侵蚀率恒定），需试凑 | `#L81422-#L81430` |
| Minimum Time Step Size / Maximum Time Step Size | 用户给定上下限；默认数值原文未给出 | 想用动网格模块计算的步长时把 Maximum 设大；迭代中求解器按最大节点位移逐步增大步长至上限，并在控制台与 Time Step 字段报告所用步长 | `#L81426-#L81434` |
| Total Time of Erosion | 秒（用户给定）；默认值未给出 | 模拟达到该侵蚀总时间时终止 | `#L81436` |
| Iterations per Flow Simulation | 用户给定；默认值未给出 | 两次网格变形步之间的流动迭代数，须足以让流场收敛 | `#L81438` |
| Solve DPM during Flow Simulation | 启用 Interaction with Continuous Phase 时可用；默认值未给出 | 让流动计算期间按 DPM Iteration Interval 定期追踪颗粒，以加强气固耦合；未启用时流动计算后追踪一次 | `#L81440-#L81442`、`#L81484` |

## 四、自动保存与报告

| 设置项 | 可选值 / 默认值 | 行为或启用条件 | 出处 |
|:--|:--|:--|:--|
| Autosave Files | 用户给定保存频率；默认值未给出 | 自动保存 case 与 data，文件名附 `@time=flow time` | `#L81444` |
| Autosave Graphics | Save Plots Every + Select Graphics... 选择 mesh/contour/vector；默认值未给出 | 按频率保存图形为 PNG，文件名附 `@time=flow time`；Select Graphics... 仅在流场初始化后可用 | `#L81446-#L81460` |
| Automatic Mesh Deformation Report | 自动创建 `max-accumulated-deformation` 报告定义与报告图（`-pset`） | 自动绘制所有变形壁面上累积变形最大值随运行的变化 | `#L81462-#L81474` |
| Run... | 按钮 | 在设置完成并设定 Total Time of Erosion 后启动专用耦合运行 | `#L81476`、`#L81480` |

## 未给出默认值的项目

原文对 # of Smoothing Steps、Time Step Size 上下限的具体数值、Total Time of Erosion、Iterations per Flow Simulation、Solve DPM during Flow Simulation、Autosave Files/Graphics 未列出默认值；实际算例应按流动与侵蚀时间尺度设定并验证收敛（`#L81416-#L81448`）。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]：上述设置在第几步生效。
- [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]：节点位移上限为何影响侵蚀率精度。
- [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]：Reference Erosion Model 背后的模型参数。
- [[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]：启动后的循环与结果读取。
