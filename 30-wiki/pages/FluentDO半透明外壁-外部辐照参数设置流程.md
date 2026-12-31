---
type: howto
title: FluentDO半透明外壁-外部辐照参数设置流程
question: 在 DO 模型中把外部壁面设为半透明并施加外部直接/漫射辐照，按什么顺序设置各输入项？
description: 依据 §16.3.8.3.2，步骤为 Wall → Radiation → BC Type 选 semi-transparent → 填 Direct/Diffuse Irradiation（W/m²，非灰可逐波段）→ 确认 Apply Direct Irradiation Parallel to the Beam（默认勾选）→ 设 Beam Width（默认 1e-6）→ 给 Beam 。
aliases: [DO 半透明壁设置步骤, semi-transparent wall DO, 外部辐照设置, Beam Direction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.3.2 Semi-Transparent Walls for the DO Model
    lines: "#L65434-#L65482"
related:
  - "[[FluentDO半透明外壁-热流与发射率口径]]"
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
  - "[[FluentDO模型-角度离散与像素化设置]]"
supersedes: []
updated: 2026-12-31
---

# FluentDO半透明外壁-外部辐照参数设置流程

## 前提

已启用 DO 模型；操作对象为外部壁面（external wall）；若是内部双面壁只需设 BC Type 与 Diffuse Fraction（§16.3.8.3.2，`#L65420`、`#L65476`）。

## 步骤（外半透明壁）

1. 打开 Wall 对话框 → `Radiation` 标签 → `BC Type` 选 `semi-transparent`；对话框展开外部辐照输入（`#L65420`）。
2. 在 `Direct` 或 `Diffuse Irradiation` 下指定入射通量值，单位 W/m²；非灰 DO 可为各波段填常数 Direct 或 Diffuse Irradiation（`#L65430`）。
3. 确认 `Apply Direct Irradiation Parallel to the Beam`：默认勾选表示所填值为平行光束方向的辐照通量；取消勾选表示按边界法向的辐照通量（`#L65436-#L65440`）。
4. 设 `Beam Width`：用 Theta、Phi 张角表示的分布立体角；默认 **1e-6**（准直光束适用；更小值可能导致零入射通量）（`#L65442`）。
5. 给 `Beam Direction` 的 (X,Y,Z) 向量：可为常数、profile 或 UDF（`#L65444`）。
6. 设 `Diffuse Fraction`：反射辐射中按漫反射处理的比例，范围 0–1，默认 **1**（全漫反射），0 为纯镜面；非灰 DO 可逐波段设（`#L65456-#L65460`）。
7. 到 `Thermal` 标签给热条件：若填 Heat Flux，其只代表导热+对流部分；也可选 Radiation 或 Mixed 并设外部发射率与外辐射温度（可 UDF）（`#L65464`、`#L65468`）。
8. 检查外部辐射环境：无辐照源且无辐射性热条件时等效向 0 K 辐射，结果可能偏低（`#L65466`）。

## 完成判据

- BC Type 为 semi-transparent，Direct/Diffuse Irradiation、Beam Direction、Diffuse Fraction、Beam Width（仅 DO）均已设；External medium 折射率按 1 处理，若邻接介质 n>1 需预期折射（`#L65448`）。
- 非灰多波段时各波段辐射通量按相应黑体权重施加（仅 Solar Irradiation 链接的说明不适用于本页普通外部辐照；半透明外壁普通辐照原文仅说明可逐波段给常数）。

## 相关

- [[FluentDO半透明外壁-热流与发射率口径]]
- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
- [[FluentDO模型-角度离散与像素化设置]]
