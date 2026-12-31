---
type: concept
title: FluentDPM-Group注射的线性插值公式与单变量原则
question: Fluent DPM 的 Group 注射如何在首末点之间线性插值各流束的初始条件（公式 24.7），为什么一个 group 只应让一个初始条件变化？
description: 依据 Fluent 2024 R2 用户指南 §24.3.4，给出 φ_i=φ_1+(φ_N−φ_1)/(N−1)·(i−1)、5 流束 0.2–0.6 m 分布在 0.2/0.3/0.4/0.5/0.6 m 的算例；只应对一个初始条件给范围，否则空间分布与粒径分布同时输入会把小液滴放空间范围起点、大液滴放终点；flow rate 按每流束定义且可插值，Rosin-Rammler 时给总流率。
aliases: [group injection, linear interpolation 24.7, group 初始条件, 群组注射]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-RosinRammler分布公式与参数拟合]]", "[[FluentDPM-Cone注射几何参数与旋流分数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Group注射的线性插值公式与单变量原则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义与插值公式

Group 注射对 First Point 与 Last Point 分别定义位置、速度、角速度（启用颗粒旋转时）、直径、温度与流率；对每个初始条件 $\phi$，用首末值 $\phi_1$ 与 $\phi_N$ 在 N 条流束间线性赋值（§24.3.4，`#L79203-#L79205`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\phi_{i}=\phi_{1}+\dfrac{\phi_{N}-\phi_{1}}{N-1}\,(i-1)$ | （24.7） |
| **文字式** | $\text{第}_{i}\text{条流束的初始条件}=\text{首点值}+\dfrac{\text{末点值}-\text{首点值}}{\text{流束数}-1}\times\left(i-1\right)$ |  |

（$i=1,\dots,N$；$N$ 为 group 内流束数。）

**算例**：group 含 5 条流束、初始位置范围 0.2–0.6 m，则各流束初始位置依次为 0.2、0.3、0.4、0.5、0.6 m（`#L79207-#L79219`）。

## 单点原则：只让一个初始条件变化

一般**只应为一个初始条件提供范围**，其余条件固定；否则可能同时输入空间分布与粒径分布，导致小液滴落在空间范围起点、大液滴落在终点（`#L79221-#L79223`）。

## 流率与质量流量口径

- 指定的 flow rate **按每条颗粒流定义**，也可用式 24.7 插值；若指定 Rosin-Rammler 粒径分布，则改为指定**总流率**（`#L79225`）。
- Massless 颗粒只需给 group 的首末位置，速度由求解器取注射点处连续相速度；仅用于再注入时可给 Reinjection Time Delay；随机初始分布用 Stagger Positions 与 Stagger Radius（默认禁用）（`#L79227-#L79233`）。

## 相关

- [[FluentDPM-RosinRammler分布公式与参数拟合]]：总流率口径下的粒径分布。
- [[FluentDPM-Cone注射几何参数与旋流分数]]：group 以外的锥形注射。
- [[FluentDPM-注射类型与初始条件概述]]：注射类型总览。
