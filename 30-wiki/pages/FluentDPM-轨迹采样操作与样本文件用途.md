---
type: concept
title: FluentDPM-轨迹采样操作与样本文件用途
question: 在 Fluent 中如何对颗粒轨迹采样（Sample Trajectories 对话框），采样文件命名与排序有何规则，非稳态如何开始/停止与追加，接口面采样为何产生三个文件，样本文件有哪些用途？
description: 依据 Fluent 2024 R2 用户指南 §24.9.10（P-02 操作流程页，sources #L83768-#L83812）：Results→Reports→Discrete Phase→Sample Edit...；
aliases: [Sample Trajectories, Sample Edit, Sort Sample Files, Append Files, .dpm sample file]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83768-#L83812"
  - book: Ansys Fluent User's Guide
    section: §41.11 Discrete Phase
    lines: "#L118150-#L118153"
related: ["[[FluentDPM-样本直方图-加权变量与显示选项]]", "[[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]", "[[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]", "[[FluentDPM-File注射的稳态与非稳态格式规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-轨迹采样操作与样本文件用途

> 覆盖：《Ansys Fluent User's Guide》§24.9.10（#L83768-#L83812）。页型：P-02 操作流程页。

## 入口

**Results → Reports → Discrete Phase → Sample Edit...**（Sample Trajectories 对话框；界面图 24.69 在 md 中有文件名，可参看原文）（`#L83770`）。

## 操作步骤

1. **Release From Injections**：选择要采样的注射（`#L83776`）。
2. **选择采样面**：Boundaries（边界）、3D Planes（三维平面）或 2D Lines（二维线）（`#L83776`）。
3. **样本排序**：若样本文件将用作**非稳态注射文件**，选择 **Sort Sample Files**；排序规则：稳态——先按注射、再按 particle ID；非稳态——严格按模拟时间（样本文件第 13 列 flow-time）排序（`#L83778`）。
4. **计算/开始**：点 **Compute**；非稳态时按钮变为 **Start/Stop**（`#L83790`）。
5. **非稳态写入**：点 **Start** 打开文件并写表头，随计算推进时间步更新轨迹并写入；点 **Stop** 关闭文件结束（`#L83792`）。
6. **追加**：随机轨道追踪时可重复计算；启用 **Append Files** 后新采样追加到同一文件（`#L83794`）。
7. **累积侵蚀/积聚率**：启用 **Accumulate Erosion/Accretion Rates** 可累积（`#L83796`）。

## 命名、格式与接口特例

| 项 | 规则 | 锚点 |
|:--|:--|:--|
| 文件名 | 面名 + `.dpm` | `#L83786` |
| 输出格式 | 与 file 注射同格式（分稳态/非稳态）；可由 UDF `DEFINE_DPM_OUTPUT` 经 Output 下拉控制 | `#L83798-#L83800` |
| 接口面采样 | 网格 interface 的面 zone 被采样时，会同时在接口两侧 zone 采样并写出 **3 个文件**：各 interface zone 上游遇到颗粒的文件 + 跨越接口对的完整集合 | `#L83788` |

## 样本文件的用途

- 作为 **file 注射**的输入文件（包括非稳态样本文件经 Sort 后使用）（`#L83778`、`#L83798`）。
- 后处理：读入后绘制概率分布的直方图（[[FluentDPM-样本直方图-加权变量与显示选项]]）、做样本数据归并（[[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]）、生成采样面等值线（[[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]）。
- 样本记录在颗粒穿过采样面时生成；每个采样面生成一个采样文件（接口特例除外）（`#L83774-#L83786`）。

## 相关

- [[FluentDPM-样本直方图-加权变量与显示选项]]：直方图对话框与加权。
- [[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]：归约样本文件。
- [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]：采样面等值线。
- [[FluentDPM-File注射的稳态与非稳态格式规则]]：样本文件作为注射输入的格式。
