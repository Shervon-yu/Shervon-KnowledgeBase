---
type: concept
title: Fluent涡轮后处理-平均云图2D云图与平均XY图设置
question: Fluent Turbo Post 的平均云图、2D 云图与平均 XY 图各自显示什么量，Levels 上限、容差 Min/Max 与 Fractional Distance 的取值规则是什么？
description: §14.10.5：Averaged Contours 的 Levels 最大 100，Min/Max 是周向平均值极值而非全域极值；2D Contours 用 0–1 归一化展向坐标，近曲面 hub/shroud 可能有空洞；Averaged XY Plot 的 X 轴可选 Hub to Casing 或 Meridional，Fractional Distance 含义随 X 轴互换。
aliases: [Turbo Averaged Contours, Turbo 2D Contours, Turbo Averaged XY Plot, 涡轮平均云图, 涡轮2D云图]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.5.2–§14.10.5.5 Averaged Contours / 2D Contours / Averaged XY Plot / Global Topology
    lines: "#L61074-#L61236"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮拓扑-边界类型与闭合域要求]]", "[[Fluent涡轮后处理-涡轮面创建与周期实例化]]", "[[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮后处理-平均云图2D云图与平均XY图设置

## Turbo Post 入口

定义涡轮拓扑（§14.10.1）后，`Results → Model Specific → Turbo Post` 下提供 Report...、Averaged Contours...、2D Contours...、Averaged XY Plot... 与应用工具等入口（§14.10.5 #L60708-#L60714）。

## 1. Turbo Averaged Contours（§14.10.5.2 #L61074-#L61124）

显示沿周向平均的变量分布投影到平面上的平均云图。入口：`Results → Model Specific → Turbo Post → Averaged Contours...`。

步骤：Turbo Topology 选 **All** 或特定拓扑；`Contours of` 选变量/函数（上栏选类别、下栏选量）；`Levels` 设等值线条数；按需设 Options；点 Display。

关键参数/边界：

- **Levels 最大 100**（#L61106）。
- 各等值线幅值在对话框显示的 Min 与 Max 之间等距递增（#L61112）。
- **Min/Max 是周向平均值的极小/极大**，一般不同于同时显示的 Domain Min/Max（全域极值）；后者仅作参考（#L61114）。
- 彩色填充/线等值、值域范围、保存设置等 Options 与标准 Contours 对话框相同（#L61122-#L61124）。

## 2. Turbo 2D Contours（§14.10.5.3 #L61126-#L61170）

用于在恒定展向坐标表面显示云图并投影到平面，便于评估高度三维的表面。入口：`Results → Model Specific → Turbo Post → 2D Contours...`。

步骤：Turbo Topology 选预定义拓扑；`Normalized Spanwise Coordinates` 输入 **0 到 1** 的归一化展向坐标；`Contours of` 选变量/函数；`Levels` 设等值线数；点 Display。

关键参数/边界：

- **Levels 最大 100**；幅值在 Min/Max 间等距递增（#L61162-#L61166）。
- 若 shroud 与 hub 是曲面，靠近它们的等值面可能出现**空洞（void spaces）**，因为 Fluent 只显示平面切割表面（plane cut surface）（#L61152-#L61154）。
- Options 与标准 Contours 对话框相同（#L61168-#L61170）。

## 3. Turbo Averaged XY Plot（§14.10.5.4 #L61172-#L61224）

用于把周向平均量沿展向/子午方向画成 XY 曲线，与实验比较。入口：`Results → Model Specific → Turbo Post → Averaged XY Plot...`。

步骤：Y Axis Function 选变量/函数；Turbo Topology 选 All 或特定拓扑；X Axis Function 选 **Hub to Casing Distance** 或 **Meridional Distance**；设 Fractional Distance；可修改轴/曲线属性；点 Plot；若写文件则启用 Write to File，Plot 变为 Write...，再选文件保存（#L61197-#L61223）。

Fractional Distance 的含义取决于 X 轴选择（#L61203-#L61207）：

| X Axis Function | Fractional Distance 表示 |
|---|---|
| Hub to Casing Distance | Inlet to Outlet |
| Meridional Distance | Hub to Casing |

## 4. 全局当前拓扑（§14.10.5.5 #L61225-#L61235）

在 isosurface creation 等场景，可通过 **Turbo Options** 对话框全局设置当前拓扑：在 `Current Topology` 下拉选一个拓扑后点 OK。其他 Turbo Post 对话框通常可显式选 All 或特定拓扑。

## 适用范围与边界

- 本页只覆盖后处理图形/XY 设置；Turbo Report 的数值定义与效率公式见 [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]] 等页。
- 平均云图的 Min/Max 不能与 Domain Min/Max 混用；2D 云图近曲面 hub/shroud 空洞是显示裁切结果，不代表解在该处缺失。
- 原文 Figure 14.33 等为界面/结果截图，未给额外数值判据。

## 相关

- [[Fluent涡轮拓扑-边界类型与闭合域要求]]
- [[Fluent涡轮后处理-涡轮面创建与周期实例化]]
- [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]
- [[Ansys Fluent User's Guide]]
