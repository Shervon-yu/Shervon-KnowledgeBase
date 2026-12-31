---
type: concept
title: FluentLIC-方向不敏感与使用限制
question: Fluent 的线积分卷积（LIC）显示为什么看不出流动方向，使用前必须满足什么前提、有哪些限制？
description: 说明 LIC 的纹理定义与方向盲区、只能在平面表面上显示的前提、mouse-probe 不可用，以及 LICs 对话框的启用入口与主要设置。
aliases:
  - LIC
  - Line Integral Convolutions
  - 线积分卷积
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.1.6
    lines: "#L112713-#L112768"
related:
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent等值线取值-节点值与边界值口径]]"
  - "[[Fluent云图与矢量图-范围显示规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentLIC-方向不敏感与使用限制

> 覆盖：《Ansys Fluent User's Guide》§40.1.6（#L112713-#L112768）。

## 定义

LIC（Line Integral Convolutions，线积分卷积）把纹理映射到表面后，用矢量场对纹理沿流线做卷积/模糊，得到类似“高浓度烟雾”的致密流线纹理；标准 LIC 在表面上生成各向同性的稠密纹理，用来观察表面流线的走向（§40.1.6，#L112713-#L112768）。

## 方向盲区（判据）

- LIC **只显示流线，不显示方向**：从左向右流动与从右向左流动看起来完全相同（#L112713-#L112768）。
- 因此：当几何形状或已知边界条件本身能指示流动方向时，LIC 才足以判断方向；若需要独立判定方向，应配合矢量图/迹线（带箭头）或其他方向性显示，不能只凭 LIC 纹理（#L112713-#L112768）。

## 前提与限制

1. **必须先创建平面表面（plane surface）**：LIC 只能画在平面上；在 LICs 对话框的 Plane Surfaces 列表中选已有平面，或点 New Plane... 新建（#L112713-#L112768）。
2. **mouse-probe 不可用于 LIC 显示**：鼠标悬停探测取值功能不适用（#L112713-#L112768）。
3. 速度矢量可选 velocity 或 relative velocity；标量着色可选场变量（#L112713-#L112768）。
4. 颜色范围有 Global / Local / Custom 三种模式（与云图的范围模式不同，LIC 对话框直接给这三项）（#L112713-#L112768）。
5. Texture Size 滑块控制纹理分辨率（单位像素，通常数百像素量级）（#L112713-#L112768）。

## 入口与主要设置

`Results → Graphics → LICs → New...` 打开 LICs 对话框（§40.1.6，#L112713-#L112768）：

1. 可选 Name（命名定义，便于保存/复用）。
2. **Color by** 选择用于着色的场变量。
3. **Vectors of** 选 velocity 或 relative velocity。
4. **Plane Surfaces** 选择已有平面表面，或 New Plane... 新建平面。
5. 选范围模式（Global/Local/Custom）并按需设 Min/Max。
6. 调 **Texture Size**。
7. Display 显示，Save 保存定义。

（#L112713-#L112768）

## 相关

- [[Fluent图形显示对象-持久与非持久及刷新规则]]
- [[Fluent等值线取值-节点值与边界值口径]]
- [[Fluent云图与矢量图-范围显示规则]]
