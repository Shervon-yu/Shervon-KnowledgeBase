---
type: howto
title: Fluent太阳辐射-模型启用与太阳计算器设置流程
question: 在 Radiation Model 对话框中启用太阳负荷、填写太阳参数并用 Solar Calculator 计算太阳方向与辐照的步骤是什么？
description: 依据 §16.3.11.5.2，入口 Setup → Models → Radiation Edit...；先选 Solar Ray Tracing（可独立或联合辐射模型）或先选 DO/MC 再选 Solar Irradiation；非灰 DO/MC 波段未覆盖全日光谱时控制台会提示覆盖率；
aliases: [Solar load setup Fluent, Solar Calculator 步骤, Time Steps Per Solar Load Update, Spectral Fraction 公式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.5.2 Setting Up the Solar Load Model
    lines: "#L66166-#L66288"
related:
  - "[[Fluent太阳辐射-光线追踪与太阳辐照选择]]"
  - "[[Fluent太阳辐射-光线追踪边界条件设置流程]]"
  - "[[Fluent太阳辐射-TUI专用命令与后处理变量]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-模型启用与太阳计算器设置流程

## 前提

- 太阳负荷**仅 3D 求解器可用**，稳态/非稳态均可（`#L66198`）。
- 稳态时太阳负荷在初始化时计算；若想先无太阳求解再加太阳负荷，须经 TUI 启用模型（`#L66168`）。任何时候都可用 `sol-on-demand` 按需重算（`#L66172`）。瞬态需额外设 `Time Steps Per Solar Load Update`，Fluent 按该频率重算太阳位置与辐照并更新太阳负荷（`#L66174`）。并行设置与计算步骤与串行相同（`#L66178`）。

## 步骤

1. 打开 `Setup → Models → Radiation Edit...`（`#L66190`）。
2. 启用太阳负荷（`#L66188`、`#L66208-#L66216`）：
   - Solar Ray Tracing：直接在 Solar Load 下勾选 `Solar Ray Tracing`（可独立或配合辐射模型）；
   - Solar Irradiation：先选 `Discrete Ordinates (DO)` 或 `Monte Carlo (MC)`，再在 Solar Load 下勾 `Solar Irradiation`。
3. 非灰波段检查：非灰 DO/MC 若所设波段不覆盖全日光谱，控制台输出覆盖百分比，建议覆盖全日光谱；非灰 MC 只设一个波段时 Fluent 自动覆盖全日光谱（`#L66224-#L66226`）。
4. 定义太阳参数（`#L66228-#L66244`）：
   - 输入 Sun Direction Vector 的 X、Y、Z 分量，或勾 `Use Direction Computed from Solar Calculator`（`#L66232`）；
   - `Direct Solar Irradiation`：填常数、选 solar calculator 计算值，或挂 `DEFINE_SOLAR_INTENSITY` 用户自定义（**仅编译型 UDF，不能解释型**）；瞬态还可选随时间变化的分段线性/多项式 profile（`#L66236`）；
   - `Diffuse Solar Irradiation`：**仅 DO 模型需要**；同样可常数/calculator/编译型 UDF，瞬态可剖面（`#L66238`）；
   - 用 Solar Ray Tracing 时还须填 `Spectral Fraction`（可见光占入射太阳辐射的比例，式 16.15）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mathrm{Spectral\ Fraction}=\dfrac{V}{V+IR}$ | （16.15） |
| **文字式** | $\mathrm{光谱分数}=\dfrac{\text{可见光入射太阳辐照量}}{\text{可见光入射太阳辐照量}+\text{红外入射太阳辐照量}}$ |  |

其中 $V$ 为可见光入射太阳辐射、$V+IR$ 为可见光+红外总入射辐射（`#L66240-#L66244`）。

5. 用 Solar Calculator 计算太阳光束方向与辐照（`#L66246-#L66286`）：
   - 在 Radiation Model 对话框点 `Solar Calculator...` 打开对话框（图 16.51，`#L66248-#L66254`）；
   - Global Position：Longitude（度，负数西半球、正数东半球）、Latitude（$-90^\circ$ 南极 到 $90^\circ$ 北极，$0^\circ$ 赤道）、Timezone（相对 GMT 的整数小时）；**三个 Global Position 参数都必须指定**（`#L66256-#L66266`）；
   - Date and Time：Day 与 Month（整数）；Hour（整数，24 小时制）与 Minute（整数或浮点）；例：本地 12:01:30 a.m. → Hour 0、Minute 1.5；4:17 p.m. → Hour 16、Minute 17（`#L66268-#L66274`）；
   - Mesh Orientation：CFD 网格坐标系下的 North 与 East 方向向量（`#L66278`）；
   - Solar Irradiation Method：默认 `Fair Weather Conditions`（`#L66280`）；
   - Sunshine Fraction（默认值原文该处缺失，见输入项页）；点 `Apply`，输出参数在控制台报告（`#L66282-#L66286`）。
6. 瞬态：在 Update Parameters 下填 `Time Steps Per Solar Load Update`，指示求解器在非稳态过程的指定流动时间间隔更新太阳负荷数据（`#L66288`）。

## 边界

- 稳态初始化算太阳负荷；瞬态更新频率不等于辐射模型更新频率（§16.3.9.6）。
- 参数填完后尚需按边界类型设置参与条件，见 [[Fluent太阳辐射-光线追踪边界条件设置流程]] 与 [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]。

## 相关

- [[Fluent太阳辐射-光线追踪与太阳辐照选择]]
- [[Fluent太阳辐射-光线追踪边界条件设置流程]]
- [[Fluent太阳辐射-TUI专用命令与后处理变量]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
