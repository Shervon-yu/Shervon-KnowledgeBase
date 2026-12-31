---
type: concept
title: FluentMC半透明壁面-内外壁面的边界源与发射率口径
question: MC 模型中半透明壁面的 Boundary Source 在内部壁与外部壁上是否可用，内部发射率应怎样取值？
description: 依据 §16.3.8.4.2，MC 半透明内部壁面不提供 Boundary Source，只需给 Internal Emissivity 与 Diffuse Fraction；外部半透明壁自动启用 Boundary Source，可给 Direct 或 Diffuse Irradiation；
aliases: [MC semi-transparent wall, 半透明壁 MC, MC 外部半透明壁边界源, 内部半透明壁发射率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.4.2 Semi-Transparent Walls for the MC Model
    lines: "#L65584-#L65614"
related:
  - "[[FluentMC不透明壁面-边界辐射源与极坐标分布]]"
  - "[[FluentDO半透明外壁-热流与发射率口径]]"
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
supersedes: []
updated: 2026-12-31
---

# FluentMC半透明壁面-内外壁面的边界源与发射率口径

## 单点结论

MC 模型 Wall 对话框 Radiation 标签选 `BC Type = semi-transparent` 后：**内部半透明壁不提供 Boundary Source**，按不透明壁的规则填 `Internal Emissivity` 与 `Diffuse Fraction`；**外部半透明壁自动启用 Boundary Source**，按不透明壁的方法给出外部直接或漫射辐照（§16.3.8.4.2，`#L65586-#L65594`）。

## 依据与口径表

| 项目 | 内部半透明壁 | 外部半透明壁 | 出处 |
|:---|:---|:---|:---|
| Boundary Source | 不可用 | 自动启用；可选 Direct 或 Diffuse Irradiation | `#L65588-#L65594` |
| Internal Emissivity | 仅在流体-固体壁或两固体之间的壁面需要输入 | 视为 **0**（忽略） | `#L65612` |
| 外部发射率/外辐射温度 | — | Thermal 选 Radiation/Mixed 时，若给外部发射率与外辐射温度，则外部辐照按漫射处理 | `#L65600` |
| 外部介质折射率 | — | 假定为 **1** | `#L65604` |
| Heat Flux 热条件 | 所填热流只代表导热+对流部分；给定辐照为外部入射辐射通量，域内透射出去的辐射由求解计算；Internal Emissivity 对半透明面被忽略 | 同左 | `#L65606` |

## 边界与警告

- 把边界面设为半透明后，Fluent 同时计算离开与进入域内的辐射；若未提供辐照源也未设辐射性热条件（Mixed/Radiation），等效于向 0 K 辐射，算得的温度很可能低于预期，应确保外部入射辐射条件真实反映环境（`#L65610`）。
- 与 DO 半透明外壁对照：两者对 Heat Flux 与忽略 Internal Emissivity 口径一致；MC 的外半透明壁自动启用边界源，而 DO 在 Radiation 标签直接展开 Direct/Diffuse Irradiation 输入（见 [[FluentDO半透明外壁-热流与发射率口径]]）。

## 相关

- [[FluentMC不透明壁面-边界辐射源与极坐标分布]]
- [[FluentDO半透明外壁-热流与发射率口径]]
- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
