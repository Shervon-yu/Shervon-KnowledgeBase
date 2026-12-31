---
type: concept
title: FluentDPM-节点基平均-核函数与默认项
question: Fluent DPM 启用 Node Based Averaging 后哪些颗粒量被节点平均、四种平均核是什么、Gaussian Factor 默认多少，Average DPM Source Terms 与 Average in Each Integration Step 默认是否开启？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.4，说明节点基平均把 DPM parcel 效应分配到与被轨迹相交单元共享至少一个网格节点的邻单元以降低网格依赖性；作用于颗粒速度、温度、体积分数与 DPM 浓度，Average DPM Source Terms 默认同时启用；
aliases: [Node Based Averaging, averaging kernel, Gaussian Factor, Average DPM Source Terms, Average in Each Integration Step]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78814-#L78840"
related: ["[[FluentDPM-节点基平均与源项线性化]]", "[[FluentDPM-连续相相互作用与源项更新]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]", "[[FluentDPM-动态相互作用范围-大颗粒粗网格与限制]]", "[[FluentDPM-液膜高度欠松弛与DDPM堆积极限]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-节点基平均-核函数与默认项

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义与效果

默认情况下，某 DPM parcel 的效应只施加到其轨迹穿过的单元；启用 **Enable Node Based Averaging**（Numerics 页）后，parcel 效应还分配给与轨迹相交单元**至少共享一个网格节点**的邻单元，使效应在邻域内更平滑分布，从而降低 DPM 模拟对网格的依赖性（§24.2.7.4，`#L78816`）。对非 DDPM 情形，启用 Linearize Source Terms 时该选项不可用（`#L78818`）。

## 被平均的量与默认开关

- 节点基平均作用于：**颗粒速度、颗粒温度、颗粒体积分数、DPM 浓度**；默认同时启用 **Average DPM Source Terms**，即源项也做节点平均（`#L78820`）。
- DDPM 时出现 **Average DDPM Variables**，为离散相特有变量（如 DDPM 颗粒曳力）做节点平均；启用 Contour Plots for DPM Variables 时这些量也做节点平均（`#L78824`）。
- **Average in Each Integration Step**：若发现通量报告中注入与离开域的颗粒质量流量不一致，宜启用；该选项增加计算时间，**默认不启用**（`#L78826`）。

## 平均核（Averaging Kernel）

启用节点基平均后还须选择 Averaging Kernel 以把颗粒数据累积到网格节点并重新分配给有限体积单元；核在 Kernel Settings 组指定（`#L78828`）：

- **nodes-per-cell**
- **shortest-distance**
- **inverse-distance**
- **gaussian**：须另指定 **Gaussian Factor**（决定高斯分布宽度），**默认 1**（`#L78830-#L78838`）。

## 相关

- [[FluentDPM-节点基平均与源项线性化]]：与源项线性化的互斥关系。
- [[FluentDPM-连续相相互作用与源项更新]]：DPM 源项如何施加到流场。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：颗粒体积分数与源项概念。
