---
type: concept
title: FluentDPM-颗粒汇总与侵蚀率累积操作
question: 在 Fluent 中如何用 Particle Summary 对话框统计所选注射的域内颗粒数量、质量与平均直径（怎样用通配符筛选注射），又如何通过多次 Compute 累积多条注射的侵蚀率与积聚率，为何这些速率不能显示为节点值？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15（P-02 操作流程页，#L84032-#L84060）：Results→Reports→Discrete Phase→Summary Edit... 打开 Particle Summary 对话框，Injections 列表支持通配符（如 drop* 匹配 drop 开头） 等。
aliases: [Particle Summary, Summary Edit, Accumulate Erosion/Accretion Rates, 颗粒汇总, 侵蚀率累积]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L84032-#L84060"
related: ["[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-离散相后处理功能总览]]", "[[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒汇总与侵蚀率累积操作

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（#L84032-#L84060）。页型：P-02 操作流程页。

## 目标

对域内当前颗粒报告数量、质量与平均直径；并在多次轨迹计算间累积壁面侵蚀率与积聚率（`#L84032`、`#L84054`）。

## 一、域内颗粒汇总

1. **Results → Reports → Discrete Phase → Summary Edit...** 打开 **Particle Summary** 对话框（界面图 24.73 在 md 中有文件名）（`#L84034`）。
2. 在 **Injections** 列表选择一条或多条注射；列表下的 **Filter Text** 支持通配符（例：`drop*` 匹配所有以 drop 开头的注射名）（`#L84036`）。
3. 点 **Summary**，控制台显示所选注射在域内现有颗粒的数量、质量与平均直径（`#L84038`、`#L84032`）。

## 二、侵蚀率与积聚率的多注射累积

1. 在 **Sample Trajectories** 对话框（§24.9.10）先选择**一条**注射并点 **Compute** 计算其轨迹（`#L84040` 附近、`#L84054`）。
2. 启用 **Accumulate Erosion/Accretion Rates**（`#L84054`）。
3. 取消前一条注射的选择，选下一条注射，再次 **Compute**；每次 Compute 都会把该注射的贡献累积到壁面速率中（`#L84056`）。

## 边界

- **仅 wall face 面定义**：侵蚀率与积聚率只在 wall 面（face）上定义，**不能以节点值显示**（`#L84058`）。
- 累积依赖按顺序多次 Compute；若中途清除累积或改变选注射方式，结果不再等同于全部注射之和（原文只述累积做法）。
- 变量名清单见 [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]（DPM Erosion Rate 各模型、DPM Accretion Rate 自动可用）。

## 相关

- [[FluentDPM-轨迹采样操作与样本文件用途]]：Sample Trajectories 对话框。
- [[FluentDPM-离散相后处理功能总览]]：§24.9 总入口。
- [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]：侵蚀/积聚率变量。
