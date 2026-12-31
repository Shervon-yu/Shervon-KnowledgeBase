---
type: concept
title: Fluent涡轮后处理-涡轮面创建与周期实例化
question: Fluent 中如何创建涡轮面（Turbo Surfaces）用于云图/矢量图，部分圆周模型怎样用 Periodic Instancing 周期复制显示，周向平均剖面可用于哪些表面？
description: §14.10.2/§14.10.4：涡轮面用 Iso-Surface 对话框在 Mesh 类选涡轮专用变量（如 Spanwise Coordinate）按区创建，推荐每区单独建；Periodic Instancing 在 Domain→Turbomachinery 下复制通道；开启 Turbo Models 可写周向平均剖面，类型（径向/轴向）由机器类型内部决定。
aliases: [Turbo Surfaces, Iso-Surface, Periodic Instancing, 涡轮面, 周期实例化, 周向平均剖面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.2 Contours and Vectors Visualization for Turbomachinery
    lines: "#L60520-#L60564"
  - book: Ansys Fluent User's Guide
    section: §14.10.4 Circumferential-Averaged Profile Extraction
    lines: "#L60704-#L60706"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮拓扑-边界类型与闭合域要求]]", "[[Fluent涡轮后处理-平均云图2D云图与平均XY图设置]]", "[[Fluent涡轮后处理-Fourier系数变量与相位谱设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮后处理-涡轮面创建与周期实例化

## 涡轮面创建（§14.10.2 #L60520-#60552）

涡轮后处理常在 turbo surfaces 上显示云图和速度矢量；前提是先按 §14.10.1 定义拓扑，启用在 `Mesh...` 类别下的 Turbomachinery-Specific Variables（如 Spanwise Coordinate、Meridional Coordinate 等）。

用 **Iso-Surface** 对话框创建：

1. 在 New Surface Name 输入涡轮面名称。
2. Surface of Constant 选 `Mesh...`，再选适当涡轮专用变量（例如 **Spanwise Coordinate**）。
3. From Zones 选要建面的 zone。
4. 点 **Compute**。
5. 指定 Iso-Values（或用滑块）。
6. 点 **Create**。

手册建议对**每个 zone 分别创建一个 iso-surface**，供云图或速度矢量显示（#L60552）。

## 周期实例化（§14.10.2.2 #L60554-#L60564）

只建模机器一部分时，可用 **Periodic Instancing** 绕轴复制通道以可视化涡轮机械的周期重复图样。入口：`Domain → Turbomachinery → Periodic Instancing...`。详细设置见 Mirroring and Periodic Repeats 与 Periodic Instancing Dialog Box（#L60562-#L60564）。

## 周向平均剖面提取（§14.10.4 #L60704-#L60706）

- 启用 **Turbo Models** 后，可写出周向平均剖面（circumferential-averaged profiles）。
- 可用于流动变量的表面包括 inlet、outlet、interfaces、planes、iso-surfaces、iso-clips。
- 剖面类型（radial 或 axial）由具体机器类型在内部决定；写剖面设置见 Writing Circumferential-Averaged Profiles。

## 适用范围与边界

- 涡轮面依赖拓扑变量；若未定义拓扑，`Mesh...` 下的涡轮专用变量不可用于创建涡轮面。
- Periodic Instancing 只是显示上的周期复制，不改变只模拟部分圆周的网格/流场事实；其详细限制见原手册周期实例化章节。
- 周向平均剖面的类型不由用户在本节指定，而由机器类型内部决定。
- 本页只覆盖 §14.10.2 与 §14.10.4；平均云图、二维云图、平均 XY 图见 [[Fluent涡轮后处理-平均云图2D云图与平均XY图设置]]。

## 相关

- [[Fluent涡轮拓扑-边界类型与闭合域要求]]
- [[Fluent涡轮后处理-平均云图2D云图与平均XY图设置]]
- [[Fluent涡轮后处理-Fourier系数变量与相位谱设置]]
- [[Ansys Fluent User's Guide]]
