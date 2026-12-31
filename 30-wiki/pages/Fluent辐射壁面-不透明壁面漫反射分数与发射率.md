---
type: concept
title: Fluent辐射壁面-不透明壁面漫反射分数与发射率
question: DO 与 MC 的不透明壁面在不透明设置下，Diffuse Fraction 和 Internal Emissivity 默认值及反射特性是什么？
description: 依据 §16.3.8.3.1 与 §16.3.8.4.1 的不透明壁面设置，BC Type 选 opaque；Diffuse Fraction 默认 1（全部漫反射），0 为纯镜面，介于其间为部分漫反射；Internal Emissivity 灰模型默认 1，非灰模型每个波段默认 1；DO 与 MC 均可在 Radiation/Mixed 热条件下设外部发射率与外辐射温度。
aliases: [opaque wall DO, Diffuse Fraction, 不透明壁面辐射, 壁面漫反射分数, opaque wall MC]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.3.1 Opaque Wall for the DO Model
    lines: "#L65394-#L65416"
  - book: Ansys Fluent User's Guide
    section: §16.3.8.4.1 Opaque Walls for the MC Model
    lines: "#L65492-#L65582"
related:
  - "[[FluentDO半透明外壁-热流与发射率口径]]"
  - "[[FluentMC不透明壁面-边界辐射源与极坐标分布]]"
  - "[[Fluent入口出口辐射边界-发射率与黑体温度]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射壁面-不透明壁面漫反射分数与发射率

## 单点结论

DO（及 MC）模型把壁面 Radiation 标签的 `BC Type` 设为 `opaque` 后：`Diffuse Fraction` **默认值为 1**，即反射辐射全部按漫反射处理；设为 **0** 表示纯镜面反射；介于 0 与 1 表示部分漫反射、部分镜面反射。`Internal Emissivity` 灰模型默认 **1**，非灰模型**每个波段默认 1**（§16.3.8.3.1 `#L65396-#L65406`；§16.3.8.4.1 `#L65494-#L65562`）。

## 依据与补充口径

- 选择依据：多数工业应用表面粗糙使入射辐射反射呈漫反射，可用 diffuse wall；高度抛光的反射镜/反射面适用镜面（specular）边界；玻璃窗等适用半透明边界（`#L65392`）。
- 非灰 DO 与非灰 MC 下，`Diffuse Fraction` 可按波段分别指定；非灰 DO 的 `Internal Emissivity` 按波段填常数或用边界条件参数（`#L65404-#L65406`、`#L65578`）。
- DO 不透明壁在 Thermal 选 `Radiation` 或 `Mixed` 时，可另填外部发射率与外部辐射温度（或 UDF）（`#L65408`）。
- MC 不透明壁的边界辐射源、极坐标分布等见 [[FluentMC不透明壁面-边界辐射源与极坐标分布]]；MC 双面壁的热边界条件虽在 wall 与 shadow 间复制，但所设辐照**不复制**，两侧各自独立处理（`#L65582`）。

## 边界

- 半透明壁不适用本页的"不透明壁"反射规则，见 [[FluentDO半透明外壁-热流与发射率口径]] 与 [[FluentMC半透明壁面-内外壁面的边界源与发射率口径]]。
- 不透明壁且不启用 Boundary Source 时，DO/MC 壁面默认不接受外部定向照射；外部辐射通过 Thermal 的 Radiation/Mixed 外部条件进入。

## 相关

- [[FluentDO半透明外壁-热流与发射率口径]]
- [[FluentMC不透明壁面-边界辐射源与极坐标分布]]
- [[Fluent入口出口辐射边界-发射率与黑体温度]]
