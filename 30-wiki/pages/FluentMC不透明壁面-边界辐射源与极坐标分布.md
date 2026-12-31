---
type: concept
title: FluentMC不透明壁面-边界辐射源与极坐标分布
question: MC 模型不透明壁面的 Boundary Source、Direct Irradiation、Beam Direction、Polar Distribution Function、Reference Direction、Diffuse Fraction 等控件各取什么值、对应什么行为？
description: 依据 §16.3.8.4.1，按控件速查 MC 不透明壁的辐射源：BC Type=opaque；Boundary Source 勾选后可填 Direct Irradiation（W/m²，可逐波段）、Beam Direction（各向同性源设 0,0,0）；Polar Distribution Function 用 Expression 或 Table；Diffuse Fraction 默认 1。
aliases: [Boundary Source MC, Polar Distribution Function, MC 壁面光源, 极坐标分布辐射源, PolarAngle]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.4.1 Opaque Walls for the MC Model
    lines: "#L65494-#L65582"
related:
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
  - "[[FluentMC半透明壁面-内外壁面的边界源与发射率口径]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# FluentMC不透明壁面-边界辐射源与极坐标分布

## 查询对象与口径

查询 §16.3.8.4.1 中 MC 模型不透明壁面（Wall → Radiation 标签，`BC Type = opaque`，`#L65494`）在勾选 `Boundary Source` 后各辐射源控件的取值、写法与对应行为（`#L65502`）。表中物理量按 Fluent 原文字段名；辐照通量单位为 W/m²。

## 键值表

| 键（控件/字段） | 取值 / 写法 | 对应行为 / 含义 | 出处 |
|:---|:---|:---|:---|
| Radiation → BC Type | opaque | 指定为 MC 的不透明壁面，才能按下列字段设边界辐射源 | `#L65494` |
| Boundary Source | 勾选 / 不勾选 | 勾选后该不透明壁按指定特性充当辐射源（如光源）；不勾选时无下列源输入 | `#L65502` |
| Direct Irradiation | 数值，单位 W/m²；非灰 MC 可逐波段填常数 | 直射辐照通量 | `#L65504` |
| Beam Direction | (X,Y,Z) 向量；**各向同性源填 0,0,0** | 定义平行光束方向 | `#L65506` |
| 多波段漫射源替代写法（Direct Sources 全为 0 时） | 将各波段 Diffuse Sources 复制到对应波段 Direct Sources，方向向量设 (0,0,0) | 在所有波段把漫射源按 Direct Source 口径建模 | `#L65510` |
| Apply Direct Irradiation Parallel to the Beam | 勾选（默认）/ 取消 | 勾选：所填 Direct Irradiation 解释为平行光束方向的辐照通量；取消：按边界法向通量解释 | `#L65512-#L65516` |
| Polar Distribution Function | 勾选 / 不勾选 | 方向强度随方向变化但绕给定方向旋转对称（如 LED）时启用，用 Expression 或 Table 给分布 | `#L65522-#L65524` |
| Polar Distribution Function → Expression | 写 `PolarAngle` 的表达式；可 `Write...` 存 CSV、`Plot...` 画极坐标图 | Fluent 在 0–90° 间取 **100 个角度**求值形成（极角，相对强度）数据对 | `#L65526-#L65528` |
| Polar Distribution Function → Table | 手动输入或读 CSV；Number of Data Pairs 最少 **2** 对；**必须含 0°** 的相对强度；所有角度 0–90°；Relative Intensity 典型 0–1 但不强制；相对强度 0 表示该方向无辐射；可用 Read/Write/Plot | 逐点给定（极角，相对强度）分布 | `#L65542-#L65550` |
| Reference Direction | (X,Y,Z) 向量 | 极坐标分布函数的中心方向 | `#L65558` |
| Apply Irradiation About the Reference Direction | 勾选（默认）/ 取消 | 勾选：所填 Direct Irradiation 解释为平行参考方向的通量；取消：按边界法向解释 | `#L65558-#L65560` |
| Internal Emissivity | 灰模型一个值；非灰模型每波段一个值 | 内部发射率 | `#L65562` |
| 外壁外部发射率 / 外部辐射温度（可选） | Thermal 为 Radiation/Mixed 且为外壁时可填 | 外部发射率与外辐射温度 | `#L65570` |
| Diffuse Fraction | 默认 **1**（全漫反射）；0 为纯镜面；0–1 之间为部分漫反射/部分镜面；非灰 MC 可逐波段设 | 反射辐射中按漫反射处理的比例 | `#L65578` |

## 未定项与边界

- **未定项**：原文只给出极坐标 Table 的 Relative Intensity 典型值 0–1（不强制）与最少 2 对、必须含 0°，未给出 PolarAngle 表达式示例的完整默认值；原文行段以所述为准。
- 双面壁热边界条件在 wall 与 shadow 间复制，但**所设辐照不复制**，两侧须分别处理（`#L65582`）。
- 半透明 MC 壁面的 Boundary Source 规则不同：内部半透明壁无此选项、外部半透明壁自动启用，见 [[FluentMC半透明壁面-内外壁面的边界源与发射率口径]]。
- 不透明壁面漫反射分数与发射率的一般口径见 [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]。

## 相关

- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
- [[FluentMC半透明壁面-内外壁面的边界源与发射率口径]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
