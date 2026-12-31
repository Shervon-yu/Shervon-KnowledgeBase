---
type: concept
title: Fluent光照-三种插值方法与平滑着色条件
question: Fluent 的 Gouraud、Phong、Flat 三种光照插值方法有什么区别，何时不能选 Flat？
description: 对比 Gouraud（默认）、Phong、Flat 三种光照插值方法的着色效果与性能，说明平滑填充云图、填充 profile 必须不用 Flat 的条件。
aliases:
  - Gouraud
  - Phong
  - Flat lighting
  - lighting interpolation
  - 光照插值
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.2.8
    lines: "#L114084-#L114167"
related:
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent真实材质渲染-启用限制与颜色指派层级]]"
  - "[[Fluent色标-Colormap分类与刻度设置速查]]"
  - "[[Fluent图形性能-增强效果预设与FastInteractive禁用条件]]"
  - "[[Fluent光线追踪渲染-启用入口与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent光照-三种插值方法与平滑着色条件

> 覆盖：《Ansys Fluent User's Guide》§40.2.8（#L114084-#L114167）。

## 三种方法

Fluent 对显示表面着色时按顶点颜色/法线插值方式分为三种光照方法（§40.2.8，#L114084-#L114167）：

| 方法 | 插值对象 | 外观 | 性能 |
|---|---|---|---|
| **Gouraud**（默认） | 顶点颜色插值到面内各点 | 较平滑、较快，但高光不如 Phong 突出 | 快 |
| **Flat** | 每个面只用一个颜色/法线，不跨面插值 | 多面体棱角分明（faceted） | 最快 |
| **Phong** | 顶点法线也参与插值，再逐点计算光照 | 高光最真实、最平滑 | 比 Gouraud 慢 |

（§40.2.8.1–§40.2.8.2，#L114084-#L114167）

## 判据：何时不能选 Flat

- **填充等值线（filled contours）要做平滑着色**：必须使用 Gouraud 或 Phong；选 Flat 时填充等值线呈分面/阶梯状，不能得到平滑过渡（§40.2.8，#L114084-#L114167）。
- 填充 profile（filled profiles）的平滑着色与光照插值相关；同时应在光照/填充设置中选 Gouraud/Phong 而非 Flat（§40.1.3.3.3 与 §40.2.8）。
- 只要几何棱角分明、强调面片结构且在意显示速度，可选 Flat（例如网格面片显示）。
- 默认是 Gouraud；未特别需要高光真实感（如真实材质效果）时无需切 Phong。

## 与真实材质、增强效果的关系

- 真实材质渲染（§40.1.2.3）依赖 OpenGL2/DX11 与光照；High-quality 材质外观受光照方法影响（§40.2.8，#L114084-#L114167）。
- Reflections、Static/Dynamic shadows 等 Graphics Effects 由阴影/光照条件计算（§40.3.2）；关闭光照效果不影响本文的光照插值方法选择。
- 改变光照插值方法与改变增强图形效果是两套设置：前者控制着色插值，后者控制抗锯齿、反射、阴影等视觉特效（§40.3）。

## 相关

- [[Fluent真实材质渲染-启用限制与颜色指派层级]]
- [[Fluent图形性能-增强效果预设与FastInteractive禁用条件]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
