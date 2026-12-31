---
type: concept
title: Fluent色标-Colormap分类与刻度设置速查
question: Fluent 的 colormap 有哪些命名类型，色标的显示、隐藏、刻度字体与数值格式在哪里设置？
description: 查表页：列出 Fluent 预定义 colormap 的类型与命名族、默认颜色方向、快速编辑、隐藏/显示及 Preferences 中色标刻度设置项。
aliases:
  - colormap
  - 色标
  - Colormap Dialog
  - Colorbar
  - Predefined Colormaps
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.2.7
    lines: "#L113457-#L114083"
related:
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Fluent云图与矢量图-范围显示规则]]"
  - "[[Fluent光照-三种插值方法与平滑着色条件]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent色标-Colormap分类与刻度设置速查

> 覆盖：《Ansys Fluent User's Guide》§40.2.7（#L113457-#L114083）。

## 定义与默认

- 色标（colormap）给图形对象把标量值映射到颜色；默认色标从最小值 **blue** 到最大值 **red**；提供预定义色标和自定义色标（§40.2.7，#L113457-#L114083）。
- 色标可在图形窗口中通过拖动移动、拖动边角调整大小；色标位置不随图形对象/场景保存（在 scene 中可移动/缩放色标以统一多对象外观）（#L113457-#L114083）。
- 色标对话框（Colormap Dialog）可设颜色范围、大小、类型、数值格式、精度等；双击色标可打开 Quick-Edit 面板，离开该字段后保存（含范围）（#L113457-#L114083）。
- 隐藏色标：鼠标悬停色标右上角出现 `X`，点击隐藏；恢复：在图形窗口右键 → Show Colormap（#L113457-#L114083）。

## 色标类型命名速查

| 类型 | 特征（按原文描述） |
|---|---|
| Diverging | 灰度上中心亮、两端暗，用于偏离中值的对称数据 |
| Field | 按变量推荐的场色标（推荐） |
| Flow-feature-N-bright-peaks | 流场特征色标，含 N 个亮峰 |
| Fringes | 条纹/干涉色样式 |
| Highlights | 多处高亮（9 个高亮 → 10 个级别） |
| Sequential | 顺序色标（灰度上由暗到亮，单方向） |
| Split | 两个或多个色标在 midpoint 上下拼接 |
| Stacked | 3 个色标堆叠，中心灰度，在 midpoint 有分界线 |
| Striped | 条纹 |
| Symmetric | 对称色标 |
| Value | 范围内彩色、范围外单色 |

（§40.2.7.1，#L113457-#L114083；原文按各类型给出示意图，此处为文字摘要。）

## 预定义色标

预定义色标列表按名称给出（含系列化渐变与不同亮度/高亮变体）。原文可辨识的命名族开头包括：`aero`、`bgr`、`bgr-modern`、`bgr-modern-highlights`、`bgr-pale`、`bgr-pink`、`blue`、`blue-highlights`、`blue-light` 等；并非全部名称都在可读文本中完整保留，使用时应以 Colormap Dialog 的 Predefined 列表为准（§40.2.7，#L113457-#L114083）。

## 设置项位置

- **Preferences → Colormap Settings**：色标字体、字号、位置、数值格式与精度（#L113457-#L114083）。
- **Quick-Edit 面板**（双击色标）：改颜色方案后离开字段保存，范围亦保存（#L113457-#L114083）。
- **图形对象的 Colormap Dialog**：提供更多选项（如自定义颜色、范围、刻度格式等）；从色标对话框打开的 Quick-Edit 与完整对话框选项不同（#L113457-#L114083）。
- 灰度打印：把彩色图片另存为灰度色彩映射，或使用灰度 colormap 生成灰度图（#L113457-#L114083）。

## 适用范围与边界

- 本页只查 Colormap 的显示与设置；颜色范围（Global/Auto Range/Clip to Range）的判定属于云图与矢量图范围规则，不在此页重复。
- 在场景中可对每个对象单独用 Colormap Options... 缩放色标；场景内色标位置由场景保存（见场景页）。

## 相关

- [[Fluent云图与矢量图-范围显示规则]]
- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent光照-三种插值方法与平滑着色条件]]
