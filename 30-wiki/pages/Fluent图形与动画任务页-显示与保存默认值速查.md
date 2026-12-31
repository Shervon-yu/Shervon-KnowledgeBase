---
type: concept
title: Fluent图形与动画任务页-显示与保存默认值速查
question: Fluent 2024 R2 的 Graphics and Animations 任务页、Animate、Save Picture 与 Display Options 有哪些默认值、可选格式和出现条件？
description: 依据 §51.18（含§51.17并入），速查 Save Picture 的 DPI 默认 75、Width/Height 默认 0、横向默认关、Animate 格式条件、Display Options 的线宽 1/Wireframe/Front Faces Transparent、Colormap 默认 decimal、默认灯光与颜色标尺规则。
aliases: [Graphics and Animations Task Page, Results Task Page, Save Picture Dialog Box, Animate Dialog Box, Display Options Dialog Box]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.17 Results Task Page
    lines: "#L154243-#L154252"
  - book: Ansys Fluent User's Guide
    section: §51.18 Graphics and Animations Task Page
    lines: "#L154253-#L156132"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent绘图任务页-XY与FFT默认值速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent图形与动画任务页-显示与保存默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.18（`#L154253-#L156132`）并含 §51.17 Results 任务页导航（`#L154243-#L154252`）。只整理图形/动画任务页可查的默认值、格式条件与行为；截图/Profile Options 等个别控件例外见文末。

## 查询对象与口径

- §51.17 Results 任务页说明 postprocessing 入口；Graphics and Animations 任务页列出可创建的 graphics、animations、scene、views、lights、colormap、annotations（`#L154243-#L154377`）。
- 本页只记录原文明确写 default 的项；下拉列表只列可选值。

## 键值表：任务页与 Animate 关键帧

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Graphics/Animations 任务页列表 | Mesh、Contours、Vectors、Pathlines、Particle Tracks；Sweep Surface、Scene Animation、Solution Animation | 通过 Set Up… 打开各自对话框 | `#L154255-#L154377` |
| Playback Mode | Play Once；Auto Repeat；Auto Reverse | Animate 播放方式 | `#L154813-#L154821` |
| Start/End Frame、Increment、Frame | 输入值 | 动画帧范围/步进/当前帧 | `#L154823-#L154849` |
| Key Frames → Add | 按钮 | 添加关键帧前须先改 frame number，防止覆盖上一个关键帧 | `#L154860-#L154875` |
| Write/Record Format | Key Frames；Picture Files；MPEG；Video（**Windows 不可用**） | 导出/记录格式；Picture Options… **仅 Picture Files 时可用** | `#L154877-#L154905` |
| Write… / Read… | 按钮 | Write 写动画/关键帧；Read 读回需当前 case/data 含相应 surfaces 等 | `#L154813-#L154905` |

## 键值表：Save Picture

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| File Format | EPS、JPEG、PPM、PostScript、TIFF、PNG、HSF、AVZ、GLB、VRML、Window Dump（Linux only） | 可用格式按原文；不同格式决定栅格/矢量 | `#L154930-#L154950` |
| Coloring | Color；Gray Scale；Monochrome | 颜色输出方式 | `#L154960-#L154970` |
| File Type | Raster：EPS/JPEG/PPM/PostScript/TIFF/PNG；Vector：EPS/PostScript/VRML | 仅某些格式支持矢量/栅格 | `#L154975-#L154990` |
| Resolution → Use Window Resolution | 选项 | 采用当前窗口分辨率；可关闭手填分辨率 | `#L154995-#L155000` |
| DPI | **默认 75** | **仅 EPS/PostScript 格式** | `#L155005-#L155010` |
| Width、Height | **默认 0** | 0 表示采用活动 graphics 窗口分辨率 | `#L155015-#L155025` |
| Landscape Orientation | **默认关闭**；开启才 landscape，否则 portrait | 页面方向 | `#L155030-#L155045` |
| White Background | 开关 | 开启时以白底保存，2D 坐标/标签为黑色 | `#L155050-#L155059` |

## 键值表：Playback / Video / Display Options / Lights / Colormap

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Video Options → Use Original Resolution | 开关 | 开启用原分辨率；关闭后 Resolution Width/Height 才可用 | `#L155145-#L155199` |
| Advanced Video Quality Options | 对话框 | 可重置视频质量为默认 | `#L155229` |
| Display Options → Line Width | **默认 1** | 线宽 | `#L155247` |
| Animation Options | 含 All 与 Wireframe | **Wireframe 默认开启** | `#L155255` |
| Front Faces Transparent | **默认关闭** | 开启后正面透明可显双侧；关闭时 slit wall 可能 bleed through | `#L155263` |
| Lighting Interpolation | Automatic；Flat；Gouraud；Phong | **Automatic 自动选最佳** | `#L155305` |
| Apply（Display Options） | 按钮 | 更新新 graphics objects；线宽/logo 等更新所有适用窗口 | `#L155331` |
| Lights 默认光 | **默认 light 1 为 dark gray，direction (1,1,1)** | 灯源默认值 | `#L155789` |
| Colormap advanced display → logarithmic scale | **默认关闭**（默认 decimal scale） | 色标刻度 | `#L155917` |
| Background Transparent | 开关 | 关闭时可指定 colormap 背景色；开启则透明 | `#L155965` |
| Periodic Instancing | 自动评估 case | 自动选 cell zones/surfaces/angle/repeats | `#L155749` |

## 未定项与边界

- 本节其余子对话框（Pathline Attributes、Views/Write Views、Mirror Planes、Camera Parameters、Colormap Editor、Annotate 等）为逐项控件说明，原文未给出可汇总的默认值，不逐图建页；若需查询具体某对话框参数，按原书 §51.18 行段。
- 既有页 [[Fluent后处理报告与图形对象已知限制]] 记录相关限制；本页不重复其内容，以互链分工。

## 相关

- [[Fluent绘图任务页-XY与FFT默认值速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Fluent后处理报告与图形对象已知限制]]
- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Ansys Fluent User's Guide]]
