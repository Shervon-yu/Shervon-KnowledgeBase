---
type: howto
title: Fluent太阳辐射-光线追踪边界条件设置流程
question: 使用 Solar Ray Tracing 时，入口/出口、不透明壁、半透明壁和多孔跃层的 Radiation 标签各要勾选和填写什么？
description: 依据 §16.3.11.5.3–16.3.11.5.4，须为外壳每一侧建界；入口/出口 Radiation 标签勾 Participates in Solar Ray Tracing（默认对全部边界启用）并填 0–1 的 Solar Transmissivity Factor（作用于直接和漫射）；
aliases: [Solar Ray Tracing boundary conditions, Participates in Solar Ray Tracing, Solar Transmissivity Factor, porous jump solar absorptivity, Direct Visible Direct IR absorptivity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.5.3 Setting Boundary Conditions for Solar Loading
    lines: "#L66290-#L66296"
  - book: Ansys Fluent User's Guide
    section: §16.3.11.5.4 Solar Ray Tracing
    lines: "#L66298-#L66394"
related:
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
  - "[[Fluent太阳辐射-光线追踪输入项与默认值]]"
  - "[[Fluent太阳辐射-光线追踪与太阳辐照选择]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-光线追踪边界条件设置流程

## 前提

- 边界对话框从 `Setup → Boundary Conditions`（或树中右键边界 → Edit...）打开（`#L66292-#L66294`）。
- 光线追踪面向几何整体：**必须包含外部围护/外壳的每一侧**，除非确信太阳辐照不会从该处进入；被排除的内部区等于移除遮挡（等价透明面）；被排除的壁不参与散射能量计算，因而得不到散射得热（`#L66300`）。

## 步骤

1. **入口/出口边界**（每个要参与太阳负荷的 inlet/exit）（`#L66302-#L66320`）：
   - 打开边界对话框（如 Velocity Inlet）→ `Radiation` 标签（图 16.52，`#L66306-#L66310`）；
   - 勾 `Participates in Solar Ray Tracing`（**默认对所有边界启用**）；取消勾选则该面被忽略、太阳射线无交互穿过，不论边界类型（`#L66312`）；
   - 填 `Solar Transmissivity Factor`（0–1）控制进入域内的太阳辐照量：从 1 降到 0.5 可把进入域内的总内能源减半；**该因子同时作用于直接与漫射太阳辐照**（`#L66314-#L66318`）；
   - OK。
2. **壁面边界**（每个参与壁）（`#L66322-#L66364`）：打开 Wall → Radiation 标签，先定义 opaque 或 semi-transparent（不透明壁不允许太阳辐射穿透；半透明壁允许一部分穿透）（`#L66324-#L66326`）。
   - 不透明壁：BC Type 选 `opaque`，在 Solar Boundary Conditions 组勾 `Participates in Solar Ray Tracing`（默认启用），输入常数 `Direct Visible` 与 `Direct IR absorptivity`；取消参与则射线无交互穿过；可见光与红外吸收定义不透明壁表面材料（`#L66328-#L66336`，图 16.53）。
   - 半透明壁：BC Type 选 `semi-transparent`，勾 `Participates in Solar Ray Tracing`，输入常数 `Direct Visible`、`Direct IR`、`Diffuse Hemispherical` 的 absorptivity 与 transmissivity（图 16.54，`#L66342`）；这些是玻璃单元物性，应由制造商提供；直接分量按法向入射基准（Fluent 按实际入射角调整）；也可查 ASHRAE Fundamentals Handbook 的 Fenestration 章（`#L66354`）。
   - **半透明耦合壁**：solar ray tracing 设置定义在 **original wall**，不在 shadow wall（`#L66352`）。
   - Fluent 自动按式 16.16 计算反射率：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mathrm{reflectivity}=1-\left(\mathrm{absorptivity}+\mathrm{transmissivity}\right)$ | （16.16） |
| **文字式** | $\text{反射率}=1-\left(\text{吸收率}+\text{透射率}\right)$ |  |

（`#L66362-#L66364`）
3. **多孔跃层边界**（Porous Jump，用于百叶/格栅/烤架等半透明部分开口；让部分太阳辐射与流体一起通过）（`#L66366-#L66394`）：
   - 打开 Porous Jump 边界对话框（图 16.55，`#L66368-#L66372`）；
   - 先定义 Face Permeability、Porous Medium Thickness、Pressure-Jump Coefficient、Thermal Contact Resistance（`#L66376`）；
   - 在 Solar Boundary Conditions 组勾 `Participates in Solar Ray Tracing`（默认启用）（`#L66380`）；
   - `Absorptivity` 组：Direct Visible 与 Direct IR 填 0–1 常数，作为直接太阳光谱可见/红外部份额的乘子；估算方法：被遮挡面积份额 × 叶片表面吸收率，例 40% 面积被百叶遮住、叶片吸收率 0.7 → 0.28（`#L66382-#L66386`）；
   - `Transmissivity` 组：Direct Visible 与 Direct IR 填 0–1 常数，作为透射乘子；估算方法：开口面积份额，例开口占 60% → 0.6（`#L66388-#L66392`）；
   - OK。

## 边界

- 对 opaque 与 semi-transparent 壁，只要取消 Participates 就按无交互透明处理（`#L66332`、`#L66342`）。
- 上述只适用于 Solar Ray Tracing；Solar Irradiation 的边界步骤见 [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]。

## 相关

- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
- [[Fluent太阳辐射-光线追踪输入项与默认值]]
- [[Fluent太阳辐射-光线追踪与太阳辐照选择]]
