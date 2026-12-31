---
type: concept
title: FluentDO半透明外壁-热流与发射率口径
question: DO 模型把壁面设为半透明后，所设热通量代表什么、内部发射率是否生效，外部入射辐射又受什么几何假设影响？
description: 依据 §16.3.8.3.2，半透明壁面的 Heat Flux 热条件只代表导热与对流部分，外部入射辐照按给定值进入、域内透射出去的量由求解计算，Internal Emissivity 被忽略；外壁直接/漫射辐照按 W/m² 输入，Beam Width 默认 1e-6，外介质折射率固定按 1，若邻接流体或固体折射率大于 1 会折射改变方向。
aliases: [DO semi-transparent wall, 半透明壁面热流口径, Beam Width 1e-6, 外部入射辐射, DO 半透明外壁]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.3.2 Semi-Transparent Walls for the DO Model
    lines: "#L65418-#L65482"
related:
  - "[[FluentDO半透明外壁-外部辐照参数设置流程]]"
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
  - "[[Fluent辐射物性-各模型需定义的系数与折射率]]"
supersedes: []
updated: 2026-12-31
---

# FluentDO半透明外壁-热流与发射率口径

## 单点结论

Wall 对话框 Radiation 标签把 `BC Type` 设为 `semi-transparent` 后：若在 Thermal 标签给定 **Heat Flux**，该热流只被视作边界通量中的**导热与对流部分**——给定辐照提供外部入射辐射通量，由域内透射到外部的辐射通量由 Fluent 在求解中计算；**Internal Emissivity 对半透明表面被忽略**（§16.3.8.3.2，`#L65464-#L65472`）。

## 外半透明壁的入射辐照输入

1. 选 `BC Type = semi-transparent`，对话框展开外部辐照输入（`#L65420`）。
2. 在 Direct 或 Diffuse Irradiation 下填入射通量，单位 **W/m²**；非灰 DO 可为每个波段填常数（`#L65430`）。
3. `Apply Direct Irradiation Parallel to the Beam` **默认勾选**——所填 Direct Irradiation 为平行光束方向的辐照通量；取消勾选则按边界法向入射通量解释（`#L65436-#L65440`；MC 同类选项见 `#L65512-#L65516`）。
4. `Beam Width` 用 Theta、Phi 张角（立体角）定义：**默认 1e-6**，适合准直光束；小于该值很可能得到零入射通量（`#L65442`）。
5. `Beam Direction` 给 (X,Y,Z) 向量，可常数、profile 或 UDF（圆/柱形辐射源有用）；实际入射方向还受所设角度离散的立体角影响，最终取入射束落入的立体角方向；非零漫反射分数会把进入的辐照按比例半球扩散（`#L65444-#L65446`）。
6. `Diffuse Fraction` 默认 **1**（全漫反射），0 为纯镜面，两者之间为部分漫反射+部分镜面；非灰 DO 可按波段设（`#L65456-#L65460`）。

## 边界与警告

- 外部介质折射率按 **1** 假定；若邻接半透明边界的流体/固体折射率 >1，给定直接辐照进入计算域的方向会因折射改变（原文图 16.31，`#L65448-#L65452`）。
- 半透明壁未提供辐照源也未给辐射性热条件（Mixed/Radiation）时，相当于向 **0 K** 辐射，求解温度可能明显偏低；应确保外部入射辐射条件正确反映环境（`#L65466`）。
- Thermal 选 Radiation 或 Mixed 时也可填外部发射率与外辐射温度；半透明壁不提供 Internal Emissivity，若需计入其影响须建固体区并让其参与辐射计算（`#L65468-#L65472`）。
- 内部（双面）半透明壁：仅需按上法设 `Diffuse Fraction`（`#L65476`）。

## 相关

- [[FluentDO半透明外壁-外部辐照参数设置流程]]
- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
- [[Fluent辐射物性-各模型需定义的系数与折射率]]
