---
type: concept
title: Fluent Web界面-结果报告OK即计算与写文件规则
question: 在 Fluent Web 界面的 Results→Reports 面板中，点 OK 会不会立即计算报告？勾选 Write to File 后会怎样？有哪些报告类型？
description: 依据用户指南 §47.3.4.5：Web 界面点对应面板的 OK 时 Fluent 即计算报告定义；启用 Write to File 后点 OK 会弹框要求输入文件名与位置并写出报告。报告类型含 Discrete Phase、Fluxes、System、Surface Integrals、Volume Integrals，另有 Profile（后加）等。
aliases: [Fluent web reports, Fluent web report OK, Fluent web Write to File, Fluent web surface integrals, Fluent web volume integrals]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3.4.5
    lines: "#L128169-#L128238"
related:
  - "[[Fluent Web界面-结果后处理与报告]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent报告定义-Average Over滑动平均口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-结果报告OK即计算与写文件规则

> 覆盖：《Ansys Fluent User's Guide》§47.3.4.5 Reports（`#L128169-#L128238`）。

## 断言一：OK 即计算，Write to File 才写文件

- Web 界面中，点对应报告面板的 **OK 时 Fluent 即计算报告定义**，不是先配置后再另点计算（Note，`#L128235-#L128237`）。
- 启用 **Write to File** 后点 OK，Fluent 弹出对话框要求输入文件名与位置，然后写出书面报告（同上）。
- 未勾选 Write to File 时，报告只计算并显示结果，不自动写文件。

## 断言二：Reports 面板覆盖的类型

`Outline → Results → Reports`，可覆盖 fluxes、forces、projected areas、surface and volume integrals 等。原文所列面板：

| 报告面板 | 主要设置/量 |
|:---|:---|
| Discrete Phase | Histogram 与 Sample Trajectories。Histogram Options 含 Auto Range、Correlation、Cumulative Curve、Diameter Statistics、Histogram Mode、Percentage、Logarithmic、Weighting；Histogram Parameters 设 Divisions；Sample Trajectories 打开属性编辑器设置离散相采样轨迹输出文件 |
| Fluxes | Mass Flow、Heat Transfer、Radiation Heat Transfer、Viscous Work |
| System | process、system、GPGPU、time statistics |
| Surface Integrals | Axes、Area Weighted Average、Vector Based Flux、Vector Flux、Vector Weighted Average、Facet Average、Facet Minimum、Facet Maximum、Flow Rate、Integral、Mass Flow Rate、Mass Weighted Average、Standard Deviation、Sum、Uniformity Index Area Weighted Average、Uniformity Index Mass Weighted Average、Vertex Average、Vertex Minimum、Vertex Maximum、Volume Flow Rate |
| Volume Integrals | Mass Average、Mass Integral、Mass、Sum、Minimum、Maximum、Volume、Volume Average、Volume Integral |

另有 Profile Reports（原文后列/项目列）及对应属性；各报告对话框细则引用标准 Fluent 的 Flux Reports p.5354、Surface Integrals p.5359、Volume Integrals p.5363、Trajectory Sample Histograms p.5367、Sample Trajectories p.5365。

## 注意

- 因为 OK 即计算，运行报告前确认求解状态与所引用表面/变量已就绪；写文件前确认路径在 Fluent 主机可见（Browse 显示 Fluent 主机远程文件系统）。
- 结果覆盖提示与空闲/批处理限制见 [[Fluent Web界面-批处理空闲超时与远程文件规则]]。
- 通用后处理报告限制见 [[Fluent后处理报告与图形对象已知限制]]；报告定义平均值口径见 [[Fluent报告定义-Average Over滑动平均口径]]。

## 相关

- [[Fluent Web界面-结果后处理与报告]]：Results 全部后处理查表页。
- [[Fluent后处理报告与图形对象已知限制]]：报告与图形对象通用限制。
- [[Fluent报告定义-Average Over滑动平均口径]]：报告定义汇总口径。
- [[Fluent Web界面-批处理空闲超时与远程文件规则]]：远程文件与覆盖提示。
- [[Ansys Fluent User's Guide]]：本页出处章。
