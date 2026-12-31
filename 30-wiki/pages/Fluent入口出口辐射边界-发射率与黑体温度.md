---
type: concept
title: Fluent入口出口辐射边界-发射率与黑体温度
question: 进出口边界的 Internal Emissivity 默认多少，何时需要设 Black Body Temperature，哪些模型不支持这两个选项？
description: 依据 §16.3.8.1，辐射激活时各进出口边界的 Internal Emissivity 默认 1、可用 UDF，非灰 P-1/DO/MC 所有波段共用该常数，Rosseland 不提供该条件；默认 External Black Body Temperature Method 为 Boundary Temperature，
aliases: [Internal Emissivity 默认值, Black Body Temperature, External Black Body Temperature Method, 进出口辐射边界, 黑体温度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.1 Inlet and Outlet Boundary Conditions
    lines: "#L65316-#L65370"
related:
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
  - "[[FluentDTRMP1S2SRosseland壁面-辐射边界条件]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent入口出口辐射边界-发射率与黑体温度

## 查询对象与参数速查

入口/出口边界（如 Pressure Inlet、Velocity Inlet、Pressure Outlet）对话框的 Radiation 相关设置，前提是辐射已启用（§16.3.8.1，`#L65316-#L65370`）。

| 参数/选项 | 默认值 | 规则与可用性 | 出处 |
|:---|:---|:---|:---|
| `Internal Emissivity` | 所有边界类型均为 **1** | 可填常数或 `DEFINE_PROFILE` UDF；非灰 P-1、DO、MC 下该常数用于**所有波段**；**Rosseland 模型不可用** | `#L65320-#L65326` |
| `External Black Body Temperature Method` | `Boundary Temperature` | 辐射与对流使用同一温度时保持默认 | `#L65338` |
| `Specified External Temperature` → `Black Body Temperature` | — | 为辐射另设边界温度（如入口 1000 K、外侧壁 2000 K 时辐射按 2000 K、对流按实际入口温度）；**Rosseland 不可用** | `#L65330-#L65342` |
| DO/MC 的 `BC Type` | — | `opaque`：按发射率与黑体温度处理；`transparent`：外部辐照直接透射入相邻流体，不被反射/吸收/折射，域内入射到该边界也镜面透射 | `#L65346-#L65362` |

## 使用边界

- 对较冷的外壁（如入口 1500 K、外壁 250 K）直接用外壁温度作为辐射边界温度可能误导：入口邻近区域的高温辐射通常占主导，实际有效辐射边界温度往往接近入口温度，应在 250–1500 K 之间取值，取决于外部几何与气体光学厚度（`#L65332`）。
- `transparent` 边界的光束宽度定义同外部半透明壁；外部辐照束按 DO 的 Beam Width and Direction for External Irradiation Beam 定义（`#L65356`）。

## 相关

- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
- [[FluentDTRMP1S2SRosseland壁面-辐射边界条件]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
