---
type: concept
title: FluentDPM-Cone注射几何参数与旋流分数
question: Fluent DPM 的 Cone 注射有哪四种释放模式，Velocity Magnitude、Cone Angle、Dispersion Angle、Swirl Fraction、方位参考向量各如何定义，哪些选项默认开启？
description: 依据 Fluent 2024 R2 用户指南 §24.3.5，说明 point/hollow/ring/solid cone 四类，Velocity Magnitude 为含旋流的总喷雾速度 v_total=v_cone+v_swirl，Cone Angle 为包含半角，hollow-cone 的 Dispersion Angle 默认 0（高斯 0 均值 ±2σ） 等。
aliases: [cone injection, point-cone, hollow-cone, ring-cone, solid-cone, Swirl Fraction, Dispersion Angle]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-Group注射的线性插值公式与单变量原则]]", "[[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]", "[[FluentDPM-雾化器注射-各模型的专有输入参数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Cone注射几何参数与旋流分数

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 四种释放模式

仅 3D 问题可定义锥形颗粒流：**point-cone、hollow-cone、ring-cone、solid-cone**；颗粒从点、圆或圆环组成的二维区域释放，由 Cone Type 下拉（Point Properties 页 Cone Injector Parameters 组）显示相应参数（§24.3.5，`#L79235-#L79251`）。几何见 Figure 24.16（`#L79253`）。

- **point**：从注射点释放 Number of Streams 个 parcel，轨迹包络成总张角 2×Cone Angle 的锥（`#L79371-#L79377`）。
- **solid**：从注射平面任意径向距离 $0\le r_p\le r_{outer}$ 释放，包络总张角 2×Cone Angle（`#L79379-#L79389`）。
- **ring**：在 $r_{inner}\le r_p\le r_{outer}$ 释放；内包络由外包络锥顶（求解器由注射点属性算得）与注射平面内半径决定（`#L79393-#L79403`）。
- **hollow**：从平面圆周固定半径 $r_p=r_{outer}$ 释放，外包络总张角 2×Cone Angle（`#L79405-#L79417`）。

## 关键参数定义

| 参数 | 定义 |
|:--|:--|
| **Position / Axis** | 喷雾锥原点坐标 / 锥轴向量 |
| **Velocity Magnitude** | 沿指定喷雾锥的颗粒流速度大小；为**总喷雾速度大小**，已含 hollow-cone 的旋流分量：$\vec{v}_{total}=\vec{v}_{cone}+\vec{v}_{swirl}$ |
| **Cone Angle** | 喷雾锥的**包含半角** |
| **Dispersion Angle** | 仅 hollow-cone 可选，**默认 0**；非零时喷雾角按均值为 0、±2 标准差的 **Gaussian 分布**围绕平均锥角散布 |
| **Radii** | hollow/ring/solid 指定 Outer Radius；ring 还须给非零 Inner Radius（颗粒沿轴以该半径分布） |
| **Swirl Fraction（仅 hollow cone）** | $SF\equiv\dfrac{\lvert\vec{v}_{swirl}\rvert}{\lvert\vec{v}_{cone}\rvert+\lvert\vec{v}_{swirl}\rvert}$；旋流方向按绕锥轴的右手定则，负值可反向 |
| **Azimuthal Start/Stop Angle** | 3D 扇区边界；相对参考向量 $\vec{n}=\vec{a}\times\hat{i}$（$\vec{a}$ 为锥轴，$\hat{i}$ 为全局 X 轴单位向量；锥轴沿 X 时 $\vec{n}$ 沿 Y） |
| **Total Flow Rate** | 耦合计算时喷雾锥内流束的总质量流量；3D 扇区须与方位扇区匹配 |

（`#L79257-#L79343`。）

## 选项与默认

- **Uniform Massflow Distribution**（solid-cone 或 ring-cone）：质量在锥截面均匀空间分布；当网格单元尺寸小于颗粒直径或其他特征尺度时尤为重要；**默认启用**（`#L79347`）。
- **Stagger Positions**：颗粒流随机空间分布，**默认禁用**（`#L79349-#L79353`）。hollow-cone 须同时给 Stagger Radius，并可用 Stagger in Injection Plane Only 把交错限制在喷雾纯径向；hollow cone 的初始位置按均值 0、±2 标准差 Gaussian 聚在锥外半径周围（`#L79351`）。
- **速度方向随机性**：point、ring、solid cone 的颗粒流速度方向分布随机；复制该注射未必得到同一位置处相同分布（`#L79355`）。
- **瞬态 vs 稳态**：瞬态计算每个时间步重算初始注射位置的空间分布（用更少 parcel 更准确代表 point/ring/solid cone）；稳态只初始化一次并在后续 DPM 迭代保持不变；注射变化或保存 case/data 时会重算——若小改注射或保存后残差与解变化，可能说明轨迹数不足以充分代表锥（`#L79357-#L79359`）。
- 可通过同一位置定义多个喷雾锥以指定已知粒径分布或锥角范围（`#L79361`）。

## 相关

- [[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]：Stagger 机理。
- [[FluentDPM-注射类型与初始条件概述]]：注射类型总览。
- [[FluentDPM-雾化器注射-各模型的专有输入参数]]：雾化器注射参数。
