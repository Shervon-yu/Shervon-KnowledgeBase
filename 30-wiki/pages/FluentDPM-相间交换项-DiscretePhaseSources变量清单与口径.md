---
type: concept
title: FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径
question: Fluent 后处理中 Discrete Phase Sources 类别下有哪些 DPM 相间交换项变量，它们何时更新与显示，在二维与轴对称算例中按什么单元深度报告？
description: 依据 Fluent 2024 R2 用户指南 §24.9.6（P-04 查表页），列出 Discrete Phase Sources 类别的 13 类变量：质量源、XYZ 动量源、旋流动量源、湍动能源、湍耗散源、显焓源、焓源、燃尽、蒸发/脱挥发、组分源、混合分数源及其二次源、惰性源；仅耦合计算时更新显示，轨迹追踪不影响；按每单元速率报告，2D 用单位深度，2D 轴对称用 1 rad 参考深度。
aliases: [Discrete Phase Sources, DPM Mass Source, DPM Momentum Source, DPM Enthalpy Source, interphase exchange terms, DPM 源项变量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83348-#L83385"
related: ["[[FluentDPM-离散相后处理功能总览]]", "[[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]", "[[FluentDPM-连续相相互作用与源项更新]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径

> 覆盖：《Ansys Fluent User's Guide》§24.9.6（#L83348-#L83385）。页型：P-04 查表页。

## 用途与入口

Fluent 在每个控制体积中报告相间动量、热量与质量交换的大小；这些变量位于后处理对话框变量下拉列表的 **Discrete Phase Sources...** 类别，可画云图、剖面等（`#L83350`）。各变量的定义见 Field Function Definitions（p.4201）（`#L83380`）。

## 变量清单（`#L83352-#L83378`）

| 变量名（原文） | 含义 | 锚点 |
|:--|:--|:--|
| DPM Mass Source | 质量源 | `#L83352` |
| DPM X,Y,Z Momentum Source | X、Y、Z 动量源 | `#L83354` |
| DPM Swirl Momentum Source | 旋流动量源 | `#L83356` |
| DPM Turbulent Kinetic Energy Source | 湍动能源 | `#L83358` |
| DPM Turbulent Dissipation Source | 湍耗散源 | `#L83360` |
| DPM Sensible Enthalpy Source | 显焓源 | `#L83362` |
| DPM Enthalpy Source | 焓源 | `#L83364` |
| DPM Burnout | 燃尽 | `#L83366` |
| DPM Evaporation/Devolatilization | 蒸发/脱挥发 | `#L83370` |
| DPM (species) Source | 组分源 | `#L83372` |
| DPM Mixture Fraction Source | 混合分数源 | `#L83374` |
| DPM Mixture Fraction Secondary Source | 混合分数二次源 | `#L83376` |
| DPM Inert Source | 惰性源 | `#L83378` |

## 更新与报告口径

- **更新条件**：这些交换项只在**耦合计算**执行时更新并显示；显示与报告颗粒轨迹（§24.9.1、§24.9.3）**不会改变**这些交换项的值（`#L83382`）。
- **报告单位**：按**每个单元内发生的速率**报告；2D 算例采用单位单元深度，2D 轴对称算例采用 **1 radian** 的参考单元深度（`#L83384`）。
- **边界**：若只需查看轨迹本身而非相间交换，应采用轨迹显示/统计，而不是期望这些变量变化（`#L83382`）。

## 相关

- [[FluentDPM-离散相后处理功能总览]]：§24.9 后处理功能总入口。
- [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]：Discrete Phase Variables 类别变量。
- [[FluentDPM-连续相相互作用与源项更新]]：源项的物理计算背景。
