---
type: concept
title: FluentDPM-非稳态当前颗粒位置报告与样本格式
question: 非稳态颗粒追踪时如何用 Particle Tracks 的 Current Position 报告写出颗粒当前位置与状态文件（步骤、变量、Sample File Format），默认报告含哪些量，Sample File Format 多出什么列，该文件如何作为另一模拟的文件注射使用并控制注入时间？
description: 依据 Fluent 2024 R2 用户指南 §24.9.5（P-02 操作流程页）：Particle Tracks 对话框 Report Type 选 Current Position，Report to 选 File（按钮变 Write...），填 Significant Figures，点 Reporting Variables... 增改变量（同 Step by Step 四按钮）；
aliases: [Current Position report, Sample File Format, current position report unsteady tracking, flow-time column]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83298-#L83347"
related: ["[[FluentDPM-逐步行轨迹报告设置流程]]", "[[FluentDPM-非稳态与单流束轨迹显示规则]]", "[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-File注射的稳态与非稳态格式规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态当前颗粒位置报告与样本格式

> 覆盖：《Ansys Fluent User's Guide》§24.9.5（#L83298-#L83347）。页型：P-02 操作流程页。

## 目标与前提

目标：瞬态算例用非稳态追踪时，导出颗粒**当前位置与状态**报告（`#L83298-#L83300`）。前提：已完成 §24.9.1 显示轨迹的前两步（选注射、设跟踪参数）；建议一次只追踪一条颗粒流（Track Single Particle Stream）（`#L83306`）。

## 有序步骤

1. 在 Particle Tracks 对话框（Results → Graphics → Particle Tracks）按 §24.9.1 选注射与跟踪参数（`#L83306`）。
2. **Report Type（Reporting 组）选 Current Position**（原文写作 "Current Position"，小节标题作 Current Positions）（`#L83308`）。
3. **Report to 选 File**（Track 按钮变 Write...）（`#L83310`）。
4. **Significant Figures** 填有效数字位数（`#L83312`）。
5. 点击 **Reporting Variables...** 选报告变量；**选 Sample File Format 时该按钮不可用**（`#L83314-#L83316`）。对话框按钮含义：Remove（移除所选）、Default Variables（恢复默认）、Add Variable（加入所选）、Add Color by（将 Color by 变量加入报告；是带入 cell 值或自定义场函数的唯一途径）（`#L83318-#L83326`）。每变量只报告一次（`#L83328-#L83330`）。
6. **（可选）Sample File Format**：生成与颗粒采样（particle sampling）相同格式的文件（`#L83332`）。该文件：
   - 可作 **injection file** 把一批颗粒包裹（population of particle parcels）从一次模拟迁移到另一次模拟（`#L83334`）；
   - 也可用于**不同网格**的算例（`#L83334`）。
7. 点 **Write...**，在 Select File 对话框指定文件名（`#L83336`）。

## 报告内容

| 输出形式 | 内容 | 锚点 |
|:--|:--|:--|
| 默认 Current Position 报告 | 颗粒位置、速度、粒径、温度、密度、质量、parcel 内颗粒数（number in parcel），另含 Color by 所选变量；改变量后只显示所选；颗粒时间恒在第一列 | `#L83338-#L83342` |
| 文件/控制台格式 | 与稳态逐步报告相同格式；另列粒径、温度、密度、质量、parcel 内颗粒数及 Color by 变量 | `#L83342-#L83344` |
| Sample File Format | 报告文件**额外含 flow-time 列**，值为写报告时的当前模拟时间 | `#L83346` |

## 用 flow-time 控制文件注射的注入时刻

- 把 Sample File Format 文件用作另一模拟的文件注射时，可在 Set Injection Properties 中用 **Start Time** 与 **Start Flow-Time in File** 两个文件注入点属性控制颗粒注入时间（`#L83346`）。
- 原文示例：把 **Start Flow-Time in File** 设为仅比当前流动时间略小的值，颗粒包裹就会在指定的 **Start Time** 被注入域中（`#L83346`）。
- 文件注射格式规则另见 [[FluentDPM-File注射的稳态与非稳态格式规则]]。

## 相关

- [[FluentDPM-逐步行轨迹报告设置流程]]：稳态 Step by Step 对应操作。
- [[FluentDPM-轨迹采样操作与样本文件用途]]：采样文件（同格式）的生成与用途。
- [[FluentDPM-非稳态与单流束轨迹显示规则]]：非稳态显示规则。
