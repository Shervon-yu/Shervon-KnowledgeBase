---
type: concept
title: Fluent绘图任务页-XY与FFT默认值速查
question: Fluent 2024 R2 的 Plots 任务页中，Solution XY Plot、FFT 与坐标轴设置有哪些默认值、互斥行为、出现条件与保存/覆盖规则？
description: 依据 §51.19，速查 XY Plot 默认名 xy-plot-id、legacy 隐藏与显示开关、Position on X/Y 互斥、Write to File/Order Points、FFT 标题默认前缀、Axis Label 默认取函数、Window 默认 None、Axes 默认 decimal。
aliases: [Plots Task Page, Solution XY Plot, FFT Dialog Box, Axes Dialog Box, Plot Direction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.19 Plots Task Page
    lines: "#L156133-#L157294"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent图形与动画任务页-显示与保存默认值速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent绘图任务页-XY与FFT默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.19（`#L156133-#L157294`）。只收 Plots 任务页里明确写出的默认值、控件联动和条件出现项；Histogram、Profile/Interpolated Data、Cumulative Plot、FFT 的交互细节按需回查原文。

## 查询对象与口径

- Plots 任务页列出 Plots 列表；双击已有项或 Set Up… 打开对应对话框：XY Plot→Solution XY Plot、Histogram、File→Plot Data Sources、Profiles→Profile Data/Interpolated Data、FFT→Fourier Transform（`#L156145-#L156183`）。
- 原文把 global（non-persistent）与 persistent 图形对象分开；默认值仅取原文明确表述。

## 键值表：Solution XY Plot

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| legacy global/non-persistent XY plot | **默认隐藏** | 可在 File→Preferences→Graphics 开 Expose legacy non-persistent graphics 显示 | `#L156223` |
| persistent XY plot 入口 | Postprocessing→Plots→XY Plot→New... | 推荐使用 persistent；Edit… 打开 global 版（无 Name、不随 case 保存） | `#L156219-#L156227` |
| XY Plot Name | **默认 `xy-plot-id`** | 仅 solution XY plot 的 persistent 定义有 Name 字段 | `#L156235` |
| Node Values | 开关 | 关闭时为 boundary face values；开启为节点平均 | `#L156249` |
| Position on X / Position on Y | 开关，互相排斥 | 开一个会自动关另一个；两者都可关以做“flow-field function vs another” | `#L156249` |
| Write to File | 开关 | 开启时按钮变 Write…；Order Points 仅此时可用 | `#L156253-#L156257` |
| Order Points | 开关 | 按 X/Y 轴升序写数据文件 | `#L156253-#L156257` |
| Plot Direction | Default；Reverse | **Default=沿曲线长度递增；Reverse=递减** | `#L156279-#L156287` |
| Curve Length | 选择 surface | 需先选 surface；parallel 下仅当 curvilinear surface 在单一 partition 可用 | `#L156297-#L156301` |
| X/Y Axis Function | 列表 | 选要绘制的函数 | `#L156305-#L156369` |
| Save / Plot 按钮 | 按钮 | **仅 solution XY plot 定义出现 Save/Plot，替代一般 Plot 按钮** | `#L156371-#L156373` |

## 键值表：FFT

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| FFT Plot Title | **默认在输入信号原标题前加 “Spectral Analysis of”** | FFT 图标题 | `#L156703` |
| FFT Y Axis Label | **默认取 Y Axis Function 选择** | FFT 坐标轴标签 | `#L156707-#L156711` |
| FFT X Axis Label | **默认取 X Axis Function 选择** | FFT 坐标轴标签 | `#L156707-#L156711` |
| Plot/Modify Input Signal → Window | **默认 None**（不加窗）；可选 Hamming、Hanning、Bartlett、Blackman | 输入信号处理 | `#L157055-#L157077` |
| 输入信号标题/轴标签 | 默认沿用原 signal plot 的标题/轴标签 | 打开对话框时 | `#L157035-#L157045` |
| Segment Control | Samples 或 Frequency | 定义 segments；Overlap 取 0–1 | `#L157081-#L157107` |
| Set Defaults | 按钮 | 重置 X 轴范围并打开 Process the whole data | `#L157029-#L157031` |
| Write FFT to File | 开关 | 开启时 Plot FFT 按钮变 Write FFT | `#L156655-#L156657` |
| Acoustics Analysis | 开关 | 开启时计算总声压级（dB）并打印到控制台 | `#L156735-#L156741` |

## 键值表：Axes 与其它 Plots 项

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Axes → scaling | **默认 decimal scaling（logarithmic scale 默认关闭）** | 对数缩放需手动开启 | `#L157161` |
| Axes → Auto Range | 开关 | 关闭 Auto Range 才能手设 axis range（min/max） | `#L157161`、`#L157207` |
| Histogram → Add to Simulation Report | 选项 | 可把直方图加入 simulation report | `#L156443` |

## 未定项与边界

- Histogram、Profile Data、Interpolated Data、Cumulative Plot、FFT 子选项的其余参数原文未给出统一默认值，本页只收已明确者；不伪造未写默认值。
- 与 [[Fluent图形与动画任务页-显示与保存默认值速查]] 的分工：前者负责 Graphics/Animations 任务页与 Save Picture/Display Options；本页负责 Plots 任务页与 XY/FFT/Axes。

## 相关

- [[Fluent图形与动画任务页-显示与保存默认值速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Fluent后处理报告与图形对象已知限制]]
- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Ansys Fluent User's Guide]]
